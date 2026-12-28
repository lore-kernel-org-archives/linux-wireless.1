Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425579;
	b=VMfGF8bmCt36wz0/xWWwQ66vso3/lzL/IP0RsA6UYsgRgvRMzTlgLIgyNJuRIXZkvrtt
	 s2DFrCPWaD+mhgnzonnYe3cKpXtLzWJByI5upCYPaq6BFB8QD+d4F2p8vBkdUkY4DJG5B
	 6ST/lhn7LmsgZk0+PYCi7k+ZT85Pviikix5ksVY4mKHCIFcgwDEIRCy0m0GDiDf/cvAfQ
	 qlDFgu2LeN5+lDHWI8w2K0hAXJH481E1Qg9WIHinIE47WHMOMFMQ4vTKEQuGkdIjH31dw
	 QuHmvTsPTuoVg2WNnXE9+BIXvmR9V9Ikx6BdWPSpx1TKxQjw5ejvghZzVhcrHhSfPEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425579;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RRnIGs5KUou2RlNCK8S2D35GrG5f6qmZSLcCrW2JZhg=;
	b=41ffUU1qfYLmbXa5z4shTNHJCgjmnmXpVPH3LRZ71AT1FupBsrLeZtbIemSXRe6mrAKn
	 +HPSYuArd4EqA1rvBptcnnbAQB/4sK1YRUlz+PCbEN6WSEpcszdSNmQGnV9g8y6mb/SwQ
	 GeMkw42TjnQIwHEYZfWxPwJdf3PK2r2smTuB+Z6A2mdOIIY+HkYGhf8MIPJxNuh5s/RzI
	 X363NAnlDcvZm7rJg0wUC/Y1gOcVh4XXaCfAVMphWc98eYL+mdjSkq6ud31ZzMDNsY/mg
	 dYdJO1hdNTqc2oRI1PRC5nzSWglHrhb6xHARNQ5vmH6mruyquvm7YYTZ1bLoo0xkYXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=XKT1D3oz;
	arc=none smtp.remote-ip=95.215.58.51
Received: from out-51.mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F58606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 02:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=XKT1D3oz
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mhN3s1kg1ycCntaCx/rPlD+dyjgwjbsj7HBuG03omkU=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798425576; v=1; x=1799030376;
 b=XKT1D3ozS5dZiJ0n+eE87V7PeCm0Vs9hKb3KXiOsLmkEzX8GBiPt6J1h4FeT5Mmfh0bKTN9L
 7OHvm8acqX/aTsQwhTAeaDqpLoVHAbYBM+miVb6gUNfEbFrYtRYFtvJXf/8uIFvhZi9PaxiEQ3m
 H76nb5MybUyk0m5QRXOJ3PRMf8Ax+iT0nSO5ndOvKICywpsroV+JO3WI5M6rGUcaKJTiP/veOyC
 JbXHhDBLSgw4Gh2tHrsA2Gf7wRnQf3t+o3iuZNzwpWeY6vZ7hjUZUimv+HdGAcO5JOckjunD5/e
 2yOEyqOGTYnIqRmW83a++0sCd72/fLykxTpmqCWqo1BEg==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 67348df7f43c2f25;
	Mon, 28 Dec 2026 02:39:36 +0000
X-Mizu-Trace-ID: 67348df7f43c2f25
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	Zhi-Jun You <hujy652@gmail.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH mt76 v2 1/2] wifi: mt76: mt7925: let the firmware handle TX block ack
Date: Sun, 27 Dec 2026 19:39:22 -0700
Message-ID: <20261228023923.88006-2-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228023923.88006-1-lucid_duck@justthetip.ca>
References: <20261228023923.88006-1-lucid_duck@justthetip.ca>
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

Firmware 20261126 sets up block ack with the AP by itself. The driver
doesn't know that and has mac80211 set it up too. mac80211 never gets
the AP's answer, gives up after a second and tries again every 15
seconds. Throughput drops each time.

Leave it to the firmware when the firmware says it does it. MT7925 has
a flag for this in its start-up reply. The flag has no public name, I
found it by comparing firmware versions, so the first block ack event
from the firmware counts too.

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
 drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h |  2 ++
 drivers/net/wireless/mediatek/mt76/mt7925/mac.c      | 10 ++++++----
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c      | 11 +++++++++++
 drivers/net/wireless/mediatek/mt76/mt792x.h          |  1 +
 4 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index df79dbf61745..e50b7311c471 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -1107,6 +1107,7 @@ enum {
 	MCU_UNI_EVENT_ROC = 0x27,
 	MCU_UNI_EVENT_MBMC = 0x28,
 	MCU_UNI_EVENT_BSS_IS_ABSENCE = 0x29,
+	MCU_UNI_EVENT_BA_OFFLOAD = 0x2c,
 	MCU_UNI_EVENT_TX_DONE = 0x2d,
 	MCU_UNI_EVENT_THERMAL = 0x35,
 	MCU_UNI_EVENT_RSSI_MONITOR = 0x41,
@@ -1505,6 +1506,7 @@ enum {
 	MT_NIC_CAP_CHIP_CAP = 0x20,
 	MT_NIC_CAP_EML_CAP = 0x22,
 	MT_NIC_CAP_VEFUSE_INFO = 0x44,
+	MT_NIC_CAP_BA_OFFLOAD = 0x48,
 };
 
 #define UNI_WOW_DETECT_TYPE_MAGIC		BIT(0)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 2c53360af8e8..aa1cfad1a213 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -1019,7 +1019,8 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 }
 EXPORT_SYMBOL_GPL(mt7925_mac_write_txwi);
 
-static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
+static void mt7925_tx_check_aggr(struct mt792x_dev *dev,
+				 struct ieee80211_sta *sta, struct sk_buff *skb,
 				 struct mt76_wcid *wcid)
 {
 	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
@@ -1028,7 +1029,7 @@ static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
 	bool is_8023;
 	u16 fc, tid;
 
-	if (!sta)
+	if (!sta || dev->fw_ba_offload)
 		return;
 
 	link_sta = rcu_dereference(sta->link[wcid->link_id]);
@@ -1438,7 +1439,7 @@ void mt7925_txwi_free(struct mt792x_dev *dev, struct mt76_txwi_cache *t,
 	txwi = (__le32 *)mt76_get_txwi_ptr(mdev, t);
 	if (sta) {
 		if (likely(t->skb->protocol != cpu_to_be16(ETH_P_PAE)))
-			mt7925_tx_check_aggr(sta, t->skb, wcid);
+			mt7925_tx_check_aggr(dev, sta, t->skb, wcid);
 
 		wcid_idx = wcid->idx;
 	} else {
@@ -1897,7 +1898,8 @@ void mt7925_usb_sdio_tx_complete_skb(struct mt76_dev *mdev,
 	sta = wcid_to_sta(wcid);
 
 	if (sta && likely(e->skb->protocol != cpu_to_be16(ETH_P_PAE)))
-		mt7925_tx_check_aggr(sta, e->skb, wcid);
+		mt7925_tx_check_aggr(container_of(mdev, struct mt792x_dev, mt76),
+				     sta, e->skb, wcid);
 	rcu_read_unlock();
 
 	skb_pull(e->skb, headroom);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 7e64d05df5ea..7c9928a78af6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -983,6 +983,13 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
 	case MCU_UNI_EVENT_TX_DONE:
 		mt7925_mcu_tx_done_event(dev, skb);
 		break;
+	case MCU_UNI_EVENT_BA_OFFLOAD:
+		/* The firmware negotiates block ack itself and keeps the
+		 * peer's block ack frames, so a TX session started by mac80211
+		 * would replace the firmware's at the peer and then time out.
+		 */
+		dev->fw_ba_offload = true;
+		break;
 	case MCU_UNI_EVENT_BSS_BEACON_LOSS:
 		mt7925_mcu_connection_loss_event(dev, skb);
 		break;
@@ -1666,6 +1673,10 @@ mt7925_mcu_get_nic_capability(struct mt792x_dev *dev)
 		case MT_NIC_CAP_EML_CAP:
 			mt7925_mcu_parse_eml_cap(dev, tlv->data, data_len);
 			break;
+		case MT_NIC_CAP_BA_OFFLOAD:
+			if (is_mt7925(&dev->mt76) && data_len && tlv->data[0])
+				dev->fw_ba_offload = true;
+			break;
 		case MT_NIC_CAP_VEFUSE_INFO: {
 			struct mt7925_vefuse_cap *cap;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 724539a60031..8607ea379af2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -451,6 +451,7 @@ struct mt792x_dev {
 	bool hif_resumed:1;
 	bool regd_change:1;
 	bool skip_wpdma_reinit:1;
+	bool fw_ba_offload;
 	wait_queue_head_t wait;
 
 	struct work_struct init_work;

base-commit: 238127baf88779c7d6c4656baca0882affd8276d
-- 
2.56.1

