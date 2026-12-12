Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109062;
	b=39Ad8eMZYRlBg7378OWlHo7puZ0mKikDSqscegg8i8UNxQDpJQIufqhu2EGu4RpcZk6f
	 DzpHqm7ewQhnl85ULxe1gjyTF0fJBt9P34Lw0xofsDs5teZxTAkBjepqpT/LU8GEXpqH+
	 H3yQs8wusLnXNtkONOBWBfpDzCTkMW+COGfg0l5rm+ftQM5SZQvdY8+nTTuUJLId9FiIP
	 mnfhQMKuqhS84S3pvJDmqYzZJsLcFLQcI/SRKXZIrY5t9Zdm1V89CpoNSaLS4pSBWYYRE
	 MwMyHJGrIFYIz91DXYATewME3B9KsZnnS1xeib4Oxx7fFY8bgLPUmUukYIzkBuRNAlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109062;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZjEszwEyrH9RwCXtAcVKzJoya20PJfsauU3Ta7eHZPE=;
	b=Ox4NRvNkniX93TiJtiiIVba4dR4NMxLX/2ftE8HL2QZjrl75hDWhx7HIwGRLXltjlmLU
	 jXklr9DnfSqbPzNoGiMnSbVpi29Jc7zlnmOuG5P0kK86xH2YbmPSDY1O+qREkEYtmRU4G
	 OFkiSwwKIJaChTz6H70jaVNA7ksduQvboeJPRciar49utsfLbZRHz7JRtNLr10ryMKL46
	 M4IJJRt4pLdslCma4cCKVAUSbJzYH9nFwqDYha9ovsbd3MU6r3d4p6K2gMfhIt19dL+UP
	 10XiCm5w6PnCQUUxJtdhVaeZKYgT3rQky4bipYgtPSYxGK/Whnt1kTmViQC5kCkOXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=hI8uH31M;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2C4606A31D
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=hI8uH31M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=ZjEszwEyrH9RwCXtAcVKzJoya20PJfsauU3Ta7eHZPE=; b=hI8uH31MwlLTMtBp/PEWLsdcD2
	bdkZAr6DqXso+wf0N9IAHOQs57os6If2MmXtzCuMNBNPAByQ4b4jSvo3ANQJ/SSH5NpEOOuhlQ+Q5
	irhQYbBuIwXrAvkgx1W9ohNFIHcEHkJAN9Rh4+Y7/z5rKCPyBMwmjQMzTwyGa8KxWU30=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA0-0025QI-0A
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:40 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 01/18] wifi: mt76: mt7925: wake a ROC sender only for the grant of its own token
Date: Sat, 12 Dec 2026 21:57:21 +0100
Message-ID: <20261212205738.3482172-1-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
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

A late grant of an older ROC request can pass the token test of the
grant handler before its sender times out, and set phy->roc_grant after
the next request cleared it. mt7925_set_roc() and mt7925_set_mlo_roc()
then return before the firmware granted their request.

Do the token test and the update of the grant flag under a lock that
each new request and each clear of the ROC bit take as well.

Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  1 +
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 60 +++++++++++++++----
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   |  9 ++-
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  1 +
 4 files changed, 57 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index 262c26c035d6..b4089c04a0cb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -332,6 +332,7 @@ int mt7925_register_device(struct mt792x_dev *dev)
 	INIT_WORK(&dev->phy.roc_work, mt7925_roc_work);
 	timer_setup(&dev->phy.roc_timer, mt792x_roc_timer, 0);
 	init_waitqueue_head(&dev->phy.roc_wait);
+	spin_lock_init(&dev->phy.roc_lock);
 
 	dev->pm.idle_timeout = MT792x_PM_TIMEOUT;
 	dev->pm.stats.last_wake_event = jiffies;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 756b412617c8..2060d92db6e6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -576,11 +576,33 @@ static void mt7925_roc_abort_all(struct mt792x_phy *phy, u8 token, u8 bss_idx)
 	}
 }
 
+static bool mt7925_roc_clear(struct mt792x_phy *phy)
+{
+	bool active;
+
+	spin_lock_bh(&phy->roc_lock);
+	active = test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state);
+	spin_unlock_bh(&phy->roc_lock);
+
+	return active;
+}
+
+static bool mt7925_roc_granted(struct mt792x_phy *phy)
+{
+	bool granted;
+
+	spin_lock_bh(&phy->roc_lock);
+	granted = phy->roc_grant;
+	spin_unlock_bh(&phy->roc_lock);
+
+	return granted;
+}
+
 void mt7925_roc_abort_sync(struct mt792x_dev *dev)
 {
 	struct mt792x_phy *phy = &dev->phy;
 
-	if (!test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state))
+	if (!mt7925_roc_clear(phy))
 		return;
 
 	timer_delete_sync(&phy->roc_timer);
@@ -595,14 +617,18 @@ void mt7925_roc_work(struct work_struct *work)
 {
 	struct mt792x_phy *phy;
 	u8 token, bss_idx;
+	bool active;
 
 	phy = (struct mt792x_phy *)container_of(work, struct mt792x_phy,
 						roc_work);
 
+	spin_lock_bh(&phy->roc_lock);
 	token = phy->roc_token_id;
 	bss_idx = phy->roc_bss_idx;
+	active = test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state);
+	spin_unlock_bh(&phy->roc_lock);
 
-	if (!test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state))
+	if (!active)
 		return;
 
 	/* Before the abort round trip, so that no mgmt_tx joins the dead ROC */
@@ -622,7 +648,7 @@ static int mt7925_abort_roc(struct mt792x_phy *phy,
 	cancel_work_sync(&phy->roc_work);
 
 	mt792x_mutex_acquire(phy->dev);
-	if (test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state))
+	if (mt7925_roc_clear(phy))
 		err = mt7925_mcu_abort_roc(phy, mconf->mt76.idx,
 					   phy->roc_token_id);
 	mt792x_mutex_release(phy->dev);
@@ -642,7 +668,7 @@ static void mt7925_roc_stale_reclaim(struct mt792x_phy *phy)
 	timer_delete_sync(&phy->roc_timer);
 	cancel_work(&phy->roc_work);
 
-	if (!test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state))
+	if (!mt7925_roc_clear(phy))
 		return;
 
 	mt7925_roc_abort_all(phy, token, phy->roc_bss_idx);
@@ -662,22 +688,27 @@ static int mt7925_set_roc(struct mt792x_phy *phy,
 
 	mt7925_roc_stale_reclaim(phy);
 
-	if (test_and_set_bit(MT76_STATE_ROC, &phy->mt76->state))
+	spin_lock_bh(&phy->roc_lock);
+	if (test_and_set_bit(MT76_STATE_ROC, &phy->mt76->state)) {
+		spin_unlock_bh(&phy->roc_lock);
 		return -EBUSY;
+	}
 
 	token = ++phy->roc_token_id;
 	phy->roc_bss_idx = mconf->mt76.idx;
 	phy->roc_grant = false;
 	phy->roc_notify = type == MT7925_ROC_REQ_ROC;
+	spin_unlock_bh(&phy->roc_lock);
 
 	err = mt7925_mcu_set_roc(phy, mconf, chan, duration, type, token);
 	if (err < 0) {
-		clear_bit(MT76_STATE_ROC, &phy->mt76->state);
+		mt7925_roc_clear(phy);
 		goto out;
 	}
 
-	if (!wait_event_timeout(phy->roc_wait, phy->roc_grant, 4 * HZ)) {
-		clear_bit(MT76_STATE_ROC, &phy->mt76->state);
+	if (!wait_event_timeout(phy->roc_wait,
+				mt7925_roc_granted(phy), 4 * HZ)) {
+		mt7925_roc_clear(phy);
 		timer_delete_sync(&phy->roc_timer);
 		mt7925_mcu_abort_roc(phy, mconf->mt76.idx, phy->roc_token_id);
 		err = -ETIMEDOUT;
@@ -694,22 +725,27 @@ static int mt7925_set_mlo_roc(struct mt792x_phy *phy,
 	int err;
 	u8 token;
 
-	if (WARN_ON_ONCE(test_and_set_bit(MT76_STATE_ROC, &phy->mt76->state)))
+	spin_lock_bh(&phy->roc_lock);
+	if (WARN_ON_ONCE(test_and_set_bit(MT76_STATE_ROC, &phy->mt76->state))) {
+		spin_unlock_bh(&phy->roc_lock);
 		return -EBUSY;
+	}
 
 	token = ++phy->roc_token_id;
 	phy->roc_bss_idx = mconf->mt76.idx;
 	phy->roc_grant = false;
 	phy->roc_notify = false;
+	spin_unlock_bh(&phy->roc_lock);
 
 	err = mt7925_mcu_set_mlo_roc(phy, mconf, sel_links, 5, token);
 	if (err < 0) {
-		clear_bit(MT76_STATE_ROC, &phy->mt76->state);
+		mt7925_roc_clear(phy);
 		goto out;
 	}
 
-	if (!wait_event_timeout(phy->roc_wait, phy->roc_grant, 4 * HZ)) {
-		clear_bit(MT76_STATE_ROC, &phy->mt76->state);
+	if (!wait_event_timeout(phy->roc_wait,
+				mt7925_roc_granted(phy), 4 * HZ)) {
+		mt7925_roc_clear(phy);
 		timer_delete_sync(&phy->roc_timer);
 		mt7925_mcu_abort_roc(phy, mconf->mt76.idx, phy->roc_token_id);
 		err = -ETIMEDOUT;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 0554de4bd6fe..aa88a3137e0e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -419,11 +419,14 @@ static void mt7925_mcu_roc_handle_grant(struct mt792x_dev *dev,
 
 	duration = le32_to_cpu(grant->max_interval);
 
+	spin_lock_bh(&dev->phy.roc_lock);
 	if (grant->tokenid != dev->phy.roc_token_id ||
-	    !test_bit(MT76_STATE_ROC, &dev->phy.mt76->state))
+	    !test_bit(MT76_STATE_ROC, &dev->phy.mt76->state)) {
+		spin_unlock_bh(&dev->phy.roc_lock);
 		return;
+	}
 
-	/* timer_pending() signals the grant to mt7925_set_roc() and the TX path */
+	/* timer_pending() signals the grant to the TX path */
 	mod_timer(&dev->phy.roc_timer,
 		  jiffies + msecs_to_jiffies(duration));
 
@@ -435,6 +438,8 @@ static void mt7925_mcu_roc_handle_grant(struct mt792x_dev *dev,
 						IEEE80211_IFACE_ITER_RESUME_ALL,
 						mt7925_mcu_roc_iter, grant);
 	dev->phy.roc_grant = true;
+	spin_unlock_bh(&dev->phy.roc_lock);
+
 	wake_up(&dev->phy.roc_wait);
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 6b71cf628e3a..e378be409d58 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -326,6 +326,7 @@ struct mt792x_phy {
 	struct work_struct roc_work;
 	struct timer_list roc_timer;
 	wait_queue_head_t roc_wait;
+	spinlock_t roc_lock; /* mt7925: changes of the ROC state */
 	u8 roc_token_id;
 	bool roc_grant;
 	bool roc_notify; /* mac80211 expects the expiry of this ROC */
-- 
2.47.3

