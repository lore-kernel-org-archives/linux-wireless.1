Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109065;
	b=ef7zncEx8GQrXuBelFhkgaFGoRlQpDbnXP1EROph62uAtGEx7KS3oZuBlBqZOD8p2hLq
	 sBDH2XJlqJdZLyisvjA4XNpKZKZaZAQIiDc5yS+Q5oYKWwJh0q6u1VueVFHpkKgGgih+B
	 LsAYC1pZyQlbm5L4v/NeArcwZH/nkRINJ8a0UTMy0UpmG3wWg7TyLkkCwAsn1mI87+fYf
	 s3nezMc2j2F4IaDg5ORgoCD2rAhja8eCztPZxaO8bAV4t6J2p3ZQeL0Pwl0RUGd/4l75q
	 0T1QJnv8YZu1Ypt1lxRRhHtj9SFkCVT85LES5yoOmRWz3r1jtNBBdBjLPE6YZJrG6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109065;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gWTBUNJiGgIrKg7cDACvcKAEorWgK6uPYn0KYxpmirg=;
	b=DNC56475/BBX5pnxG3/2zVqlOWaDf28L9HOxZdtzc/l33h1C3M0ozTix55LHqfMBJcsp
	 3z2BL9Z9pDWBY7unk2VAX4YKKyXKPYgHUEFNRMul2VnACBodezqLlEJCLo30Ftekus90J
	 +frtrHtRX0s+jiSH2dIzjeLvSC8fFq15VAcxX6AusjmJhx9CG3JKqWeVpkG0K+zLdqHf2
	 csrK6PdEY161c31ZHAiYSxuH7YLz9qhKQ+1nZs/wbVNIVPYoM+yl9T26vuiRqZp8HcHvs
	 zXmw1pyBViNu0eXEzwDVDDmHc1RSlKKjAiA/RazbIVP8I8yLJ8MHyqGVY2BQA75ocoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=bOzdFkAl;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E92C60A2601
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E92C60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=bOzdFkAl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=gWTBUNJiGgIrKg7cDACvcKAEorWgK6uPYn0KYxpmirg=; b=bOzdFkAlaim5p3nNXT2SrxSLZM
	jnSiHHGGmjylZbSQ9kwDFA1YAwIxgPw2jM0D4v7B/AED367q6z8Lg8VwEpSz/T1JTYHayYJPOT6HX
	uyupv/66C3ddD0yA0KY/x7QspHKJvfKotEF9HCAIFXkh0DZeBl/PIoR4Z4svevQZmi/I=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA0-0025QI-0i
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:40 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 02/18] wifi: mt76: mt7925: report each ROC expiry once, abort it under the mutex
Date: Sat, 12 Dec 2026 21:57:22 +0100
Message-ID: <20261212205738.3482172-2-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212205738.3482172-1-nbd@nbd.name>
References: <20261212205738.3482172-1-nbd@nbd.name>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mt7925_roc_work() clears MT76_STATE_ROC before it takes the mutex to
abort an expired request. A request sent in that window finds no ROC
outstanding while the firmware still holds the old token, so it is never
granted, and the link add of mt7925_change_vif_links() fails after 4 s.
This happens when mac80211 activates the links of an MLO station right
after the grant of the previous MLO request.

Keep the bit set until the abort under the mutex, and let
mt7925_set_mlo_roc() reclaim an expired request first, like
mt7925_set_roc(). Record at the grant which token still owes its expiry
report, so that the work or the reclaim reports it exactly once.

Also stop the expiry report for a JOIN or MLO request. mac80211 did not
start these, and the report would end its next ROC.

Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  1 +
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 96 ++++++++++++-------
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   |  3 +
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  1 +
 4 files changed, 67 insertions(+), 34 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index b4089c04a0cb..86ac2635c91f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -333,6 +333,7 @@ int mt7925_register_device(struct mt792x_dev *dev)
 	timer_setup(&dev->phy.roc_timer, mt792x_roc_timer, 0);
 	init_waitqueue_head(&dev->phy.roc_wait);
 	spin_lock_init(&dev->phy.roc_lock);
+	dev->phy.roc_expiry_token = -1;
 
 	dev->pm.idle_timeout = MT792x_PM_TIMEOUT;
 	dev->pm.stats.last_wake_event = jiffies;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 2060d92db6e6..c0e2b4f27ab9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -582,6 +582,7 @@ static bool mt7925_roc_clear(struct mt792x_phy *phy)
 
 	spin_lock_bh(&phy->roc_lock);
 	active = test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state);
+	phy->roc_expiry_token = -1;
 	spin_unlock_bh(&phy->roc_lock);
 
 	return active;
@@ -613,32 +614,6 @@ void mt7925_roc_abort_sync(struct mt792x_dev *dev)
 }
 EXPORT_SYMBOL_GPL(mt7925_roc_abort_sync);
 
-void mt7925_roc_work(struct work_struct *work)
-{
-	struct mt792x_phy *phy;
-	u8 token, bss_idx;
-	bool active;
-
-	phy = (struct mt792x_phy *)container_of(work, struct mt792x_phy,
-						roc_work);
-
-	spin_lock_bh(&phy->roc_lock);
-	token = phy->roc_token_id;
-	bss_idx = phy->roc_bss_idx;
-	active = test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state);
-	spin_unlock_bh(&phy->roc_lock);
-
-	if (!active)
-		return;
-
-	/* Before the abort round trip, so that no mgmt_tx joins the dead ROC */
-	ieee80211_remain_on_channel_expired(phy->mt76->hw);
-
-	mt792x_mutex_acquire(phy->dev);
-	mt7925_roc_abort_all(phy, token, bss_idx);
-	mt792x_mutex_release(phy->dev);
-}
-
 static int mt7925_abort_roc(struct mt792x_phy *phy,
 			    struct mt792x_bss_conf *mconf)
 {
@@ -659,24 +634,73 @@ static int mt7925_abort_roc(struct mt792x_phy *phy,
 /* Callers hold the mutex that mt7925_roc_work() takes, so no cancel_work_sync() */
 static void mt7925_roc_stale_reclaim(struct mt792x_phy *phy)
 {
-	u8 token = phy->roc_token_id;
+	bool expired, notify = false;
+	u8 token, bss_idx;
 
-	if (!test_bit(MT76_STATE_ROC, &phy->mt76->state) ||
-	    timer_pending(&phy->roc_timer))
+	spin_lock_bh(&phy->roc_lock);
+	token = phy->roc_token_id;
+	bss_idx = phy->roc_bss_idx;
+	expired = test_bit(MT76_STATE_ROC, &phy->mt76->state) &&
+		  !timer_pending(&phy->roc_timer);
+	if (expired) {
+		clear_bit(MT76_STATE_ROC, &phy->mt76->state);
+		notify = phy->roc_expiry_token == token;
+		phy->roc_expiry_token = -1;
+	}
+	spin_unlock_bh(&phy->roc_lock);
+
+	if (!expired)
 		return;
 
 	timer_delete_sync(&phy->roc_timer);
 	cancel_work(&phy->roc_work);
 
-	if (!mt7925_roc_clear(phy))
-		return;
+	mt7925_roc_abort_all(phy, token, bss_idx);
 
-	mt7925_roc_abort_all(phy, token, phy->roc_bss_idx);
-
-	if (phy->roc_notify)
+	if (notify)
 		ieee80211_remain_on_channel_expired(phy->mt76->hw);
 }
 
+void mt7925_roc_work(struct work_struct *work)
+{
+	struct mt792x_phy *phy;
+	bool abort = false;
+	u8 bss_idx = 0;
+	int token;
+
+	phy = (struct mt792x_phy *)container_of(work, struct mt792x_phy,
+						roc_work);
+
+	spin_lock_bh(&phy->roc_lock);
+	token = phy->roc_expiry_token;
+	if (token == phy->roc_token_id &&
+	    test_bit(MT76_STATE_ROC, &phy->mt76->state) &&
+	    !timer_pending(&phy->roc_timer))
+		phy->roc_expiry_token = -1;
+	else
+		token = -1;
+	spin_unlock_bh(&phy->roc_lock);
+
+	/* Before the abort round trip, so that no mgmt_tx joins the dead ROC */
+	if (token >= 0)
+		ieee80211_remain_on_channel_expired(phy->mt76->hw);
+
+	mt792x_mutex_acquire(phy->dev);
+	spin_lock_bh(&phy->roc_lock);
+	if (token == phy->roc_token_id &&
+	    test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state)) {
+		bss_idx = phy->roc_bss_idx;
+		abort = true;
+	}
+	spin_unlock_bh(&phy->roc_lock);
+
+	if (abort)
+		mt7925_roc_abort_all(phy, token, bss_idx);
+	else
+		mt7925_roc_stale_reclaim(phy);
+	mt792x_mutex_release(phy->dev);
+}
+
 static int mt7925_set_roc(struct mt792x_phy *phy,
 			  struct mt792x_bss_conf *mconf,
 			  struct ieee80211_channel *chan,
@@ -697,6 +721,7 @@ static int mt7925_set_roc(struct mt792x_phy *phy,
 	token = ++phy->roc_token_id;
 	phy->roc_bss_idx = mconf->mt76.idx;
 	phy->roc_grant = false;
+	phy->roc_expiry_token = -1;
 	phy->roc_notify = type == MT7925_ROC_REQ_ROC;
 	spin_unlock_bh(&phy->roc_lock);
 
@@ -725,6 +750,8 @@ static int mt7925_set_mlo_roc(struct mt792x_phy *phy,
 	int err;
 	u8 token;
 
+	mt7925_roc_stale_reclaim(phy);
+
 	spin_lock_bh(&phy->roc_lock);
 	if (WARN_ON_ONCE(test_and_set_bit(MT76_STATE_ROC, &phy->mt76->state))) {
 		spin_unlock_bh(&phy->roc_lock);
@@ -734,6 +761,7 @@ static int mt7925_set_mlo_roc(struct mt792x_phy *phy,
 	token = ++phy->roc_token_id;
 	phy->roc_bss_idx = mconf->mt76.idx;
 	phy->roc_grant = false;
+	phy->roc_expiry_token = -1;
 	phy->roc_notify = false;
 	spin_unlock_bh(&phy->roc_lock);
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index aa88a3137e0e..af2a53e8197f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -429,6 +429,9 @@ static void mt7925_mcu_roc_handle_grant(struct mt792x_dev *dev,
 	/* timer_pending() signals the grant to the TX path */
 	mod_timer(&dev->phy.roc_timer,
 		  jiffies + msecs_to_jiffies(duration));
+	if (!dev->phy.roc_grant)
+		dev->phy.roc_expiry_token = dev->phy.roc_notify ?
+					    grant->tokenid : -1;
 
 	if (grant->reqtype == MT7925_ROC_REQ_ROC)
 		ieee80211_ready_on_channel(hw);
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index e378be409d58..45166cda9d9f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -330,6 +330,7 @@ struct mt792x_phy {
 	u8 roc_token_id;
 	bool roc_grant;
 	bool roc_notify; /* mac80211 expects the expiry of this ROC */
+	int roc_expiry_token; /* mac80211 ROC token still owed its expiry, or -1 */
 	u8 roc_bss_idx;
 };
 
-- 
2.47.3

