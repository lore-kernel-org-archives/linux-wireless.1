Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349946;
	b=QrLhAOdYdsjQLCgZLLhwtWTtk65oHLaoS/+AuCYDTZRBCTfesHIloonobRRVAdfzvksH
	 bjU2j/VsjK89MR7Q9R8AWaE3ySuqk8ix4mrUxpHoII+KqcNnP1nnZu9d4K+xf3SvXsI1U
	 aENo/hO9+7HxtCG/NJ4HnB0Ze4YYFkm80RtA5QFwszyhbZAoALl3GOyR9f7gGYRp1g+Ek
	 1QGmBl0RBmhCmqkWG/Et4lHkomFtFQY1yPZE/hTbJqVGHjG0Z9VNwjtc1y2jyT13yhha9
	 UOXK9pxc8inww83yJlkQ/j7CMkyAKta1Ltx6OOkXjjiRN9RwjHJT8yUo6aGBdj0blIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349946;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=98Nt5poFT3JAocX5TwIIIbp18nSMsB5/aFhy0aT5JuI=;
	b=UBr5ntdKpMzrPLVMDTTqRjSiwxoUJmpJ3cEMdMR6/Y8gdEEK8VAGoe6o0ySipkS/7wE0
	 KBszZIO8jK1OJyjXLQiPgS5QjaJhSeNW6nbMaCVjtaB7OvgOsAMsSq71U/79ducqMKuEC
	 eEhd/Ul4+79mnteZks39MzRjSVh5Tnnp0JY7gFpKYOYBoOZTC45v6kQ1Kk/NKnpDi1cDN
	 AVLP7un88bEi9UY7w8Jbgdn3BfWZbOyA4H2L8cs0uo/e2FxPh5c1vRzGg6w2z7SVmoU4Z
	 fuHCNwemWzANAoCU1UeyGtHU/XmQSModuo0MZnTvySIIcFtTZwtzHn3bWwDLYE6ey8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=hrhWwd8e;
	arc=none smtp.remote-ip=95.215.58.50
Received: from mta1.migadu.com (out-50.mta1.migadu.com [95.215.58.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5EC606A32C
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 02:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5EC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=hrhWwd8e
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SE5klNCi2G0dHFc+qGP7Ep+IiGxtv4MDfnT8F7Gj07k=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796349944; v=1; x=1796954744;
 b=hrhWwd8edfjwuxRkDwiWW9ZR3bdefXGA+3Xm2s8kXts9IKN85LGvc/5d9SSfnsOPSVdFYQwJ
 z/7fFtJM8F9Ro4/pfIjssnWXa9C4SbpkpHN9pEg/0lJN+OcHbn0vqMDik8QzI+RsY+Rq4ZX8JKS
 UgYKRcoCjTrYB7yu+VXda8CU93fa3GbfHf9Dsfe976ZUMTWX49FTbYSYOK7dQ5EARbq043L9m6u
 BO7itfVq74sjfoOhv/4v2zSxe3b7xE0fhhi2QXt7YDZOe2kfV3IGxFx7a/O32cooTMgOur9QrNJ
 RRm1YSxqbTlC1IRXMr6+xT6awBixlhfSGaZd6e/oLV6PA==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7b6e82a44a32ebdf;
	Fri, 04 Dec 2026 02:05:44 +0000
X-Mizu-Trace-ID: 7b6e82a44a32ebdf
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH wireless 1/2] wifi: mt76: mt7925: let the firmware handle TX block ack
Date: Thu,  3 Dec 2026 19:05:17 -0700
Message-ID: <20261204020518.10166-2-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204020518.10166-1-lucid_duck@justthetip.ca>
References: <20261204020518.10166-1-lucid_duck@justthetip.ca>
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

Firmware 20261126 sets up block ack sessions itself. The driver still
has mac80211 start its own TX session, which replaces the firmware's
at the AP. The AP's reply never reaches mac80211, so mac80211 gives up
after a second and tears the session down. It tries again every 15
seconds, and throughput drops each time.

Stop starting TX sessions once the firmware sends its first block ack
report. The 15 second dips are gone on a Netgear A9000.

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
 drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h |  1 +
 drivers/net/wireless/mediatek/mt76/mt7925/mac.c      | 10 ++++++----
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c      |  7 +++++++
 drivers/net/wireless/mediatek/mt76/mt792x.h          |  1 +
 4 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index 2ced2a526fb9..b178999996f1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -1103,6 +1103,7 @@ enum {
 	MCU_UNI_EVENT_ROC = 0x27,
 	MCU_UNI_EVENT_MBMC = 0x28,
 	MCU_UNI_EVENT_BSS_IS_ABSENCE = 0x29,
+	MCU_UNI_EVENT_BA_OFFLOAD = 0x2c,
 	MCU_UNI_EVENT_TX_DONE = 0x2d,
 	MCU_UNI_EVENT_THERMAL = 0x35,
 	MCU_UNI_EVENT_RSSI_MONITOR = 0x41,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 6d5abedcd507..2714a995ee37 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -946,7 +946,8 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 }
 EXPORT_SYMBOL_GPL(mt7925_mac_write_txwi);
 
-static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
+static void mt7925_tx_check_aggr(struct mt792x_dev *dev,
+				 struct ieee80211_sta *sta, struct sk_buff *skb,
 				 struct mt76_wcid *wcid)
 {
 	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
@@ -955,7 +956,7 @@ static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
 	bool is_8023;
 	u16 fc, tid;
 
-	if (!sta)
+	if (!sta || dev->fw_ba_offload)
 		return;
 
 	link_sta = rcu_dereference(sta->link[wcid->link_id]);
@@ -1365,7 +1366,7 @@ void mt7925_txwi_free(struct mt792x_dev *dev, struct mt76_txwi_cache *t,
 	txwi = (__le32 *)mt76_get_txwi_ptr(mdev, t);
 	if (sta) {
 		if (likely(t->skb->protocol != cpu_to_be16(ETH_P_PAE)))
-			mt7925_tx_check_aggr(sta, t->skb, wcid);
+			mt7925_tx_check_aggr(dev, sta, t->skb, wcid);
 
 		wcid_idx = wcid->idx;
 	} else {
@@ -1821,7 +1822,8 @@ void mt7925_usb_sdio_tx_complete_skb(struct mt76_dev *mdev,
 	sta = wcid_to_sta(wcid);
 
 	if (sta && likely(e->skb->protocol != cpu_to_be16(ETH_P_PAE)))
-		mt7925_tx_check_aggr(sta, e->skb, wcid);
+		mt7925_tx_check_aggr(container_of(mdev, struct mt792x_dev, mt76),
+				     sta, e->skb, wcid);
 	rcu_read_unlock();
 
 	skb_pull(e->skb, headroom);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index f01172f01984..b7413da2a2d1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -751,6 +751,13 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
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
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index b6de25eccc43..23c308ffcb15 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -393,6 +393,7 @@ struct mt792x_dev {
 	bool hif_resumed:1;
 	bool regd_change:1;
 	bool skip_wpdma_reinit:1;
+	bool fw_ba_offload;
 	wait_queue_head_t wait;
 
 	struct work_struct init_work;
-- 
2.56.1

