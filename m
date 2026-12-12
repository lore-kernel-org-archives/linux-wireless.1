Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109063;
	b=p9Arp45cNCnLksyNvYC4L80gu77Juvhm0IHY86BeCp4nSGsfhl0HwPJmYkHcujsHzCiu
	 SDG5DA8ZnV+GlEBC/qxmQFi2UQuMKTxkuqMUZ639Tp4i6vRZA1n1XxFptYSw6/RvryeoJ
	 GALyDMd+TtxhUOV6ZcTxLavSu6eCh8FgbHkFXXr30RXUbNdMpGjt4HjBsky/hBsytQ4vi
	 sN9OFH0oRUkK3Bmcr5LIqq9k2VGNyK6BzCWaWXkzO6NPszDlQgmo37dk/139nsZPsnHrP
	 u2c6BvPPGTx6T29TkisNYX8FuVWWPb4kLa6kRRE8N7wGkmegAJFlbk3I8SsfNquLFGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109063;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y6WhYFdM2qwggOaLPS7Xisy0UuFo5zTlpc9Es9hyFNY=;
	b=cWn1aCejPu8FC1jwj/u8ozQpR3851rBTUUUawf5afROe8mVmDfaTdbChvnmUaQ0o1HJ4
	 fq80Y6fhryPTQaApLBQueX3nVCdTl4pb4g2pGtWrwXWMmkqcYjCFdBXnULbjSUz+0WnpQ
	 hmELa5J2VKJE1TTGW3laU8mGJk8ZFpcPBIORYgPMZsvS9buWs0dGL4hOyBjUjqV9VDWjE
	 GGfw34cdPyArHue0qDOlUZ13iqjqe6jpN4zgWpEpopDOaunPCk3ieHXAkVfu++5nmh9um
	 kAUHJ3ch/PLke8qQ+w3T2L+xzpQNcFAG2tjPRvm7h0bne7JxTzs0Pf0Dm3hD6rzW0ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=U6otqYEg;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD80606A32D
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD80606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=U6otqYEg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Y6WhYFdM2qwggOaLPS7Xisy0UuFo5zTlpc9Es9hyFNY=; b=U6otqYEgEZZMvN339zx2nglLVP
	wEEz1FJqMojRNABt2YUsGLLQSQkVCSK1vGcd81d3BOO4/IMv3QelT9P8laEzGu6jqjn1qSMhu3+1s
	UZwGoRoHlZosyAKfLIlNkWcpXjSUiWM5F+hBipz75FWQ8+dg/dA3+roiVkiziihcuhRA=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA1-0025QI-1P
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:41 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 09/18] wifi: mt76: mt7996: hold an MLD in power save only while all links doze
Date: Sat, 12 Dec 2026 21:57:29 +0100
Message-ID: <20261212205738.3482172-9-nbd@nbd.name>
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

mt7996 tracks the power save state of each link of an MLD, but the TXQs
of the station run on its deflink wcid. While the deflink dozes and
another link is awake, the whole station is held in power save,
although the awake link could take its frames.

Hold the station only while all its links doze, as the firmware does
when it reports a PS enter for an MLD. Set MT_DRV_TX_INFLIGHT_LIMIT, so
that mt76 counts the frames in flight that the limit of a dozing
station applies to.

Fixes: 2d16caccd278 ("wifi: mt76: mt7996: handle UNI PS sync events")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 .../net/wireless/mediatek/mt76/mt7996/mac.c   | 30 +++++++++++++++++--
 .../net/wireless/mediatek/mt76/mt7996/main.c  |  2 ++
 .../net/wireless/mediatek/mt76/mt7996/mmio.c  |  3 +-
 .../wireless/mediatek/mt76/mt7996/mt7996.h    |  1 +
 4 files changed, 32 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 906f3a4cfc98..ae41d573e99e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -2519,13 +2519,37 @@ mt7996_mac_reset_sta_iter(void *data, struct ieee80211_sta *sta)
 		mt7996_mac_sta_remove_link(dev, sta, i, true);
 }
 
+void mt7996_mac_sta_ps_update(struct mt7996_dev *dev, struct mt7996_sta *msta)
+{
+	bool dozing = false;
+	unsigned int link_id;
+
+	rcu_read_lock();
+	for (link_id = 0; link_id < ARRAY_SIZE(msta->link); link_id++) {
+		struct mt7996_sta_link *msta_link;
+
+		msta_link = rcu_dereference(msta->link[link_id]);
+		if (!msta_link)
+			continue;
+
+		dozing = test_bit(MT_WCID_FLAG_PS, &msta_link->wcid.flags);
+		if (!dozing)
+			break;
+	}
+	rcu_read_unlock();
+
+	mt76_wcid_tx_limit_set(&dev->mt76, &msta->deflink.wcid,
+			       dozing ? MT_PS_TX_LIMIT : 0);
+}
+
 void mt7996_mac_sta_ps_set(struct mt7996_dev *dev, struct mt76_wcid *wcid,
 			   bool ps)
 {
+	struct mt7996_sta_link *msta_link;
+
+	msta_link = container_of(wcid, struct mt7996_sta_link, wcid);
 	mt76_sta_ps_transition(&dev->mt76, wcid, ps);
-	if (wcid == mt76_wcid_primary(wcid))
-		mt76_wcid_tx_limit_set(&dev->mt76, wcid,
-				       ps ? MT_PS_TX_LIMIT : 0);
+	mt7996_mac_sta_ps_update(dev, msta_link->sta);
 }
 
 static void
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 8c1cd1c71fd3..38053cb2d91c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -1431,6 +1431,7 @@ mt7996_mac_sta_init_link(struct mt7996_dev *dev,
 
 	rcu_assign_pointer(dev->mt76.wcid[idx], &msta_link->wcid);
 	mt76_wcid_init(&msta_link->wcid, phy->mt76->band_idx);
+	mt7996_mac_sta_ps_update(dev, msta);
 
 	return 0;
 }
@@ -1449,6 +1450,7 @@ void mt7996_mac_sta_remove_link(struct mt7996_dev *dev,
 	if (flush) {
 		rcu_assign_pointer(msta->link[link_id], NULL);
 		rcu_assign_pointer(dev->mt76.wcid[msta_link->wcid.idx], NULL);
+		mt7996_mac_sta_ps_update(dev, msta);
 	}
 
 	spin_lock_bh(&dev->mt76.sta_poll_lock);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
index fbfbb96a742f..a6051b0caa02 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
@@ -839,7 +839,8 @@ struct mt7996_dev *mt7996_mmio_probe(struct device *pdev,
 		.drv_flags = MT_DRV_TXWI_NO_FREE |
 			     MT_DRV_AMSDU_OFFLOAD |
 			     MT_DRV_HW_MGMT_TXQ |
-			     MT_DRV_HW_PS_BUFFERING,
+			     MT_DRV_HW_PS_BUFFERING |
+			     MT_DRV_TX_INFLIGHT_LIMIT,
 		.survey_flags = SURVEY_INFO_TIME_TX |
 				SURVEY_INFO_TIME_RX |
 				SURVEY_INFO_TIME_BSS_RX,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index 524fb6ceacce..5b4d7d22caa5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -953,6 +953,7 @@ void mt7996_mac_work(struct work_struct *work);
 void mt7996_mac_reset_work(struct work_struct *work);
 void mt7996_mac_dump_work(struct work_struct *work);
 void mt7996_mac_sta_rc_work(struct work_struct *work);
+void mt7996_mac_sta_ps_update(struct mt7996_dev *dev, struct mt7996_sta *msta);
 void mt7996_mac_sta_ps_set(struct mt7996_dev *dev, struct mt76_wcid *wcid,
 			   bool ps);
 void mt7996_mac_update_stats(struct mt7996_phy *phy);
-- 
2.47.3

