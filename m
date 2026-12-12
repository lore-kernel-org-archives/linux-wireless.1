Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109062;
	b=0RepZyrcHr7+6eGbiYEkCCRTdJ53DtLeKa+26WCjS2wbWkxi4GVjVVdL6cuH+QqkBfFa
	 sBt1Kz8BdXobE4XZjdPzkHV/3HcSfEkOd/CRsI55FiXA1toSGyHRr9Orym+hTQU78wYCD
	 qiL+ObfoR4y4C/aag0wcPme6BS90QHrNmWp+/gzWsxNSgHJey7kba44h+WrQ4LTiT7p8N
	 30TcLLWfVD1mHtbTIyoHxVMRpJPVz6cADRksPGF4OOrutXrYz7EkbDtSYVeszzFASCNgd
	 /bqHTFSgeNUa4ddyMWjC66mcWLQMIKoj6XBGdg4c+CGkWmqPp35vcAedriQkBubYSAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109062;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zllIyOzOXOlP1N86If1AZK2PeLo4gbqTSLboUs98aSw=;
	b=YYfVZcVH6w0zJEDfFjZZkoMi3hcT6Al/o6R7P8CPGaKvfdcBMsMdG4OSlJ7HJMn4cYZg
	 BIwxCDucY+1LdYKOIgPfs0nw8cpo0GRrFaMzN1Ujb6jK2nyl+rFif1jUHSFxEiPRXddME
	 ykblnpL2OcSy2qnrJyYwQq06IgjJ6q/8qifj7GjG58Qiwi1efyJ1DjThkLR2mmSawXQrq
	 1btJjGIE0LZwTsnP3RrO5gaivPkeZHivVNFMiUHN328iGe+hJUyPY6zTVupa6G3crobJ4
	 WPW+r1xcrxk64o/u47b9S/UjGd/lUHnghT15yFMBqOOdqXAKlcTG5JkMGUgMjwcc4qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=DgW6PE05;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605C5606A325
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605C5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=DgW6PE05
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=zllIyOzOXOlP1N86If1AZK2PeLo4gbqTSLboUs98aSw=; b=DgW6PE05vJ7yWsofQhSvr+l2mr
	OllQ0j+5qgo0Ij5+Nsb8ReFZHfDUwYDzJ3lQ8Aa9rdZfGz7W9/wN1hkhuQ+djNXS6Daztizr6W8ww
	Q/aknQoi4Wj0PP5XqKou69S5voTNKICIGXNDOo9cEqhjLgKZkFpy5hrJ7mY13DAIgMLE=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA0-0025QI-2z
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:41 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 06/18] wifi: mt76: mt7915: hold a TWT station to the frame limit of WA
Date: Sat, 12 Dec 2026 21:57:26 +0100
Message-ID: <20261212205738.3482172-6-nbd@nbd.name>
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

At a TWT agreement add, WM sends a PS sync event with state 1 and the
limit 0x80, or 8 while three or more stations use TWT. The WA firmware
of mt7986 and mt7981 then drops each host frame of the station above
that limit in flight. mt7915_mcu_rx_ps_sync() ignores the limit, so a
TWT station loses frames under load.

Hold the frames in flight of the station at that limit until WA clears
its state: at the delete of the last TWT flow, a PS leave, an accepted
STA_REC_BASIC and an L1 recovery.

Frames already in the DMA ring at the add can still drop, and tokens
that WA never reports free leak the count. mt7916 takes the limit with
no read of its firmware.

Also name the field of the event after its use.

Fixes: 99ad32a4ca3a ("mt76: mt7915: add support for MT7986")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 .../net/wireless/mediatek/mt76/mt7915/mac.c   |  7 ++++--
 .../net/wireless/mediatek/mt76/mt7915/mcu.c   | 22 ++++++++++++++-----
 .../net/wireless/mediatek/mt76/mt7915/mcu.h   |  8 +++----
 .../net/wireless/mediatek/mt76/mt7915/mmio.c  |  3 ++-
 4 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index 20b2c6f98e9e..0ca5b36af159 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -1525,8 +1525,11 @@ mt7915_mac_reset_sta_ps(struct mt7915_dev *dev)
 	for (i = 0; i < ARRAY_SIZE(dev->mt76.wcid); i++) {
 		struct mt76_wcid *wcid = mt76_wcid_ptr(dev, i);
 
-		if (!wcid_to_sta(wcid) ||
-		    !test_bit(MT_WCID_FLAG_PS, &wcid->flags))
+		if (!wcid_to_sta(wcid))
+			continue;
+
+		mt76_wcid_tx_limit_set(&dev->mt76, wcid, 0);
+		if (!test_bit(MT_WCID_FLAG_PS, &wcid->flags))
 			continue;
 
 		mt7915_mac_sta_ps_transition(dev, wcid, false);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
index 74c632a27c12..de2d4100d2de 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
@@ -429,7 +429,7 @@ mt7915_mcu_rx_ps_sync(struct mt7915_dev *dev, struct sk_buff *skb)
 	struct mt7915_mcu_ps_notify_v2 *p2 = (void *)skb->data;
 	struct mt7915_mcu_ps_notify *p = (void *)skb->data;
 	struct mt76_wcid *wcid;
-	u16 wcid_idx, path;
+	u16 wcid_idx, limit;
 	bool v2, ps;
 
 	/* the mt7986 and mt7981 firmware send the longer v2 layout */
@@ -442,23 +442,27 @@ mt7915_mcu_rx_ps_sync(struct mt7915_dev *dev, struct sk_buff *skb)
 		wcid_idx = le16_to_cpu(p2->wtbl_lower) |
 			   (le16_to_cpu(p2->wtbl_higher) << 8);
 		ps = p2->ps_bit;
-		path = le16_to_cpu(p2->path);
+		limit = le16_to_cpu(p2->limit);
 	} else {
 		wcid_idx = p->wtbl_lower | (p->wtbl_higher << 8);
 		ps = p->ps_bit;
-		path = p->path;
+		limit = p->limit;
 	}
 
 	wcid = mt76_wcid_ptr(dev, wcid_idx);
 	if (!wcid || !wcid_to_sta(wcid))
 		return;
 
-	if (path == MT7915_PS_SYNC_TWT || path == MT7915_PS_SYNC_TWT_MANY) {
+	if (limit == MT7915_PS_LIMIT_TWT || limit == MT7915_PS_LIMIT_TWT_MANY) {
+		if (v2)
+			mt76_wcid_tx_limit_set(&dev->mt76, wcid, ps ? limit : 0);
 		if (ps)
 			mt7915_mac_sta_ps_transition(dev, wcid, false);
 		return;
 	}
 
+	if (!ps)
+		mt76_wcid_tx_limit_set(&dev->mt76, wcid, 0);
 	mt7915_mac_sta_ps_transition(dev, wcid, ps);
 }
 
@@ -1895,8 +1899,14 @@ int mt7915_mcu_add_sta(struct mt7915_dev *dev, struct ieee80211_vif *vif,
 		return ret;
 	}
 
-	return mt76_mcu_skb_send_msg(&dev->mt76, skb,
-				     MCU_EXT_CMD(STA_REC_UPDATE), true);
+	ret = mt76_mcu_skb_send_msg(&dev->mt76, skb,
+				    MCU_EXT_CMD(STA_REC_UPDATE), true);
+	if (ret)
+		return ret;
+
+	mt76_wcid_tx_limit_set(&dev->mt76, &msta->wcid, 0);
+
+	return 0;
 }
 
 int mt7915_mcu_wed_enable_rx_stats(struct mt7915_dev *dev)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.h
index 175136dfafff..7432d369edd5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.h
@@ -65,7 +65,7 @@ struct mt7915_mcu_ps_notify {
 	u8 wtbl_lower;
 	u8 ps_bit;
 	u8 wtbl_higher;
-	u8 path;
+	u8 limit;
 } __packed;
 
 struct mt7915_mcu_ps_notify_v2 {
@@ -73,14 +73,14 @@ struct mt7915_mcu_ps_notify_v2 {
 
 	__le16 wtbl_lower;
 	__le16 wtbl_higher;
-	__le16 path;
+	__le16 limit;
 	u8 ps_bit;
 	u8 rsv;
 } __packed;
 
 enum {
-	MT7915_PS_SYNC_TWT_MANY = 0x08,
-	MT7915_PS_SYNC_TWT = 0x80,
+	MT7915_PS_LIMIT_TWT_MANY = 0x08,
+	MT7915_PS_LIMIT_TWT = 0x80,
 };
 
 struct mt7915_mcu_rdd_report {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mmio.c b/drivers/net/wireless/mediatek/mt76/mt7915/mmio.c
index 28377c964843..c22943d9d4b8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mmio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mmio.c
@@ -922,7 +922,8 @@ struct mt7915_dev *mt7915_mmio_probe(struct device *pdev,
 		.txwi_size = MT_TXD_SIZE + sizeof(struct mt76_connac_fw_txp),
 		.drv_flags = MT_DRV_TXWI_NO_FREE | MT_DRV_HW_MGMT_TXQ |
 			     MT_DRV_AMSDU_OFFLOAD |
-			     MT_DRV_HW_PS_BUFFERING,
+			     MT_DRV_HW_PS_BUFFERING |
+			     MT_DRV_TX_INFLIGHT_LIMIT,
 		.survey_flags = SURVEY_INFO_TIME_TX |
 				SURVEY_INFO_TIME_RX |
 				SURVEY_INFO_TIME_BSS_RX,
-- 
2.47.3

