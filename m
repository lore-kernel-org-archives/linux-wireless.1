Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321579;
	b=4tfKODS080aqi2Y0VIHRibg+vyGGgBG4moGNDZtJ4titCjcV6YKrbKBAXRcFHY5gpecl
	 Kl16b2l6v2sRCV2KJtsP5sV9y8KGxGW6C2tsL26Zth+EWR1xbzdquvPgQNWlTNi6mhugi
	 2bHbTD9WpuTqFMFBZlAYT9Txlgn4tLreFDJiv0Dz4rURyR9zBYcO1a1MZ1aU21Dt7WNtB
	 jnjKb5/im5bVjI2BhVv+F/2vV64jECA65oM8OEQv3SC3VOv8uvHKtEUu4ZXIvLdcvlXy2
	 JBH7BVJHKznn7cJtARdacsD7OKLdqhsTJzIMoWrK5vdBrfDa+RzP1FjFLZDCYxskExg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kQFuLoOc++wktEzPad0/WO5IbC1WVLJ7EdDXsg8Cj+A=;
	b=rvkDG0XDPIIoq7DmKEUIAuRCJEp0r5y4ArNAR0hJ3grkX1ADmHDT/Hwg7/wVu2NJAbYI
	 vQam8FjlpTU69kC17FJsI0xgpmNdLTUNxWnSbC6nQXlUIxsPrU1pzHmtiEwT73oVRh5LM
	 Bvz3LWXbuZfE9wqdHnH7qaO5GlP5/x6sncNlxM96XeaLKZHFKvM4yqHPBW1FxH+7vwss1
	 wBuSOPrpNQglIGqKxeOEfmzCF8HV3b+CgQmVfqqfyMFUHNjrbnuLT7bvuiF2pVcocC1oA
	 aEO/x0pgve/XquHkEmd4E/Bly1SISUJsjlklje6jA+CWUxJYhn9vHVevU3UPmbqdoog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItXfI5rO;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8901D606A33B
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8901D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItXfI5rO
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so38914235e9.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321578; x=1798926378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQFuLoOc++wktEzPad0/WO5IbC1WVLJ7EdDXsg8Cj+A=;
        b=ItXfI5rOm2irL/Jk91xwriD8OomkKIDgePKLMGqaAamXufsxQqbMR+6abdjlMCVCWX
         4KKcomXjmCbHBi2bb+poVEUToqhZ8G7Phb+Vmevr16eefCxz7rsgoF7+6GosOG/WsdlA
         gNrsX66FjgNGwUEa9pzlHzvapJrqP9lXp77kIJxhn5AHCdGGjJOWFEAtKnTGPEIkLJzt
         sPeamfKh5swUCg/qJNEBNPMvFkGPfnFfLu/xV0A4IXp95sW84JTFYc2EvdMFbbYi2v8T
         /tNOljoYrtZhtf0zyW0fs5fwQPAXepRpq4y0nZ57GMTaV0a8L+GL07kcWbfX3QuzUHLW
         DKTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321578; x=1798926378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQFuLoOc++wktEzPad0/WO5IbC1WVLJ7EdDXsg8Cj+A=;
        b=1HYR+NbfrBnpbpIXDFlzvvv8hc9JhRQDUktszUusa5Hzwg+SV1NEQvYJMdSbhmyPdQ
         MD3avFCsmhXJ5sPZz7Hv+Wmiw5kFpxHPibxvbJuWGAT89yNRafWzH9u4BFCDqYs8Fkqd
         Pds6J08wO0LjJfQsuYUQYSzSmki3JAaC2A3POpWL6fcHvUmyiGiB70KZoaXIxlfcbQjc
         tpe/5imVDspA/XMCEtcah2SMmtIgAynIxvPChpMektdO5iayiFvD55WUFPDo0CNb69n2
         QZgPQ5dcdUibR2y8De4Ileg4QWbTMHRkDaL6W0Gz8eDQ62jC9meyxg0RIY3hM3UWh/gT
         Jujw==
X-Gm-Message-State: AB4q+uFAvVMvl6A3KdThVAem1ibQlw2GKAn6uZ66p8Z9s9Y4J6jY9VsA
	3C9bJGlPFi2xsGJ2TY+JQXHGi7c1hApK7sMp/2o/TSFvfvV0Q1LNXeifapL0c5TuflhdVEJx
X-Gm-Gg: AZFdTZfKcXYaPQI4MLZwPcMIa3cZjw3RKTncYbxSDrJxP5++/AQkpBSXV3OxAH4E+z2
	gb5CmwyIrUm9ylkym97h1pcQ0UKw2Oeu9ixdgRD0NEPyL/cYiXB+xIOjymwOeR/gnmxNdM6RkQ3
	Kf+gm+z49SsZm36UxbPwCGc7j+lP5Ns3EN4XGJsP4mKdUdqKfOu8b6cIoX1IFzS5s6ZfGlReLXp
	06CudzsRf20UDAlDHhWajXpPkrjxtj8HeBThS3AVEtfieMJ0u2AbVk38WPxxjOHyb3EqlgNM8Gd
	ARbRK5ska9ajIrGdQ6AR93A6Y5m6InblZXHblCKG998qGbyHcvH//4biQKMH9PrzbFVAySFyKbD
	Mx5C6MpXw4xlSr2jBsExH/mYF1yvYdlH/olL+bmXzcbXWrs+cS4JIQ3M9kbkHFsRsLDDBwxfk86
	ttmJvwcOIPj4B9c09YTYgJMBbk4oUmR6ulpxicjx5i/00ia21Kzq/3xTXGX7kzSP5/YAWBSbiqj
	o+ToAjakQQG/T+l7BVy9S+JBuIarAvMWWOSb+MszybwgaypmWDYHRc0xF9hJ4os7lv+06mStz1N
	UoMUh4sXAL033LBAmUbzUFXri7HAhUQiYAVLplKlSxwXcisnZ9gG9wrG74vLxg1255UhnK3ov5F
	dYIdWTfHtZqQxac+FroCU0EG9UAU=
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr247373875e9.5.1798321577825;
        Sat, 26 Dec 2026 13:46:17 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm662760845e9.3.2026.12.26.13.46.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:46:17 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 09/13] wifi: rtw88: allow chip-specific TX/RX descriptors and report handling
Date: Sat, 26 Dec 2026 22:45:59 +0100
Message-ID: <20261226214603.244693-8-alx.linux.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226214549.244656-1-alx.linux.dev@gmail.com>
References: <20261226214549.244656-1-alx.linux.dev@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Add fill_txdesc, query_rx_desc, and rx_rpt_handle callbacks to
struct rtw_chip_ops and rpt_sel to struct rtw_rx_pkt_stat for legacy
chips that use different TX/RX descriptor layouts or report selection
modes.

Factor the standard RX descriptor decoding into
rtw_rx_query_rx_desc_common() so rtw_rx_query_rx_desc() keeps its
shared validation and indentation.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/main.h | 12 +++++++
 drivers/net/wireless/realtek/rtw88/rx.c   | 27 ++++++++++------
 drivers/net/wireless/realtek/rtw88/sdio.c |  7 ++++-
 drivers/net/wireless/realtek/rtw88/tx.c   | 38 +++++++++++++++--------
 drivers/net/wireless/realtek/rtw88/tx.h   |  1 +
 5 files changed, 62 insertions(+), 23 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index 789134103460..08849f73088a 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -657,6 +657,7 @@ struct rtw_rx_pkt_stat {
 	u8 mac_id;
 	u8 cam_id;
 	u8 ppdu_cnt;
+	u8 rpt_sel;
 	u32 tsf_low;
 	s8 rx_power[RTW_RF_PATH_MAX];
 	u8 rssi;
@@ -920,7 +921,18 @@ struct rtw_chip_ops {
 	void (*config_txrx_mode)(struct rtw_dev *rtwdev, u8 tx_path,
 				 u8 rx_path, bool is_tx2_path);
 	void (*led_set)(struct led_classdev *led, enum led_brightness brightness);
+	void (*fill_txdesc)(struct rtw_dev *rtwdev,
+			    struct rtw_tx_pkt_info *pkt_info,
+			    struct sk_buff *skb);
+	void (*query_rx_desc)(struct rtw_dev *rtwdev, void *rx_desc8,
+			      struct rtw_rx_pkt_stat *pkt_stat);
 	/* for USB/SDIO only */
+	/*
+	 * Called with MMC host claimed when handling chip-specific RX/TX
+	 * reports instead of standard C2H; always consumes @skb.
+	 */
+	void (*rx_rpt_handle)(struct rtw_dev *rtwdev, struct sk_buff *skb,
+			      u32 pkt_offset, u8 rpt_sel);
 	void (*fill_txdesc_checksum)(struct rtw_dev *rtwdev,
 				     struct rtw_tx_pkt_info *pkt_info,
 				     u8 *txdesc);
diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
index fde21c840ac0..e17827d68fe5 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/realtek/rtw88/rx.c
@@ -264,17 +264,10 @@ static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
 	}
 }
 
-int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
-			 struct rtw_rx_pkt_stat *pkt_stat,
-			 struct ieee80211_rx_status *rx_status)
+static void rtw_rx_query_rx_desc_common(struct rtw_rx_desc *rx_desc,
+					struct rtw_rx_pkt_stat *pkt_stat)
 {
-	u32 desc_sz = rtwdev->chip->rx_pkt_desc_sz;
-	struct rtw_rx_desc *rx_desc = rx_desc8;
-	struct ieee80211_hdr *hdr;
 	u32 enc_type, swdec;
-	void *phy_status;
-
-	memset(pkt_stat, 0, sizeof(*pkt_stat));
 
 	pkt_stat->pkt_len = le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_PKT_LEN);
 	pkt_stat->crc_err = le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_CRC32);
@@ -297,6 +290,22 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 	pkt_stat->bw = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_BW);
 
 	pkt_stat->tsf_low = le32_get_bits(rx_desc->w5, RTW_RX_DESC_W5_TSFL);
+}
+
+int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
+			 struct rtw_rx_pkt_stat *pkt_stat,
+			 struct ieee80211_rx_status *rx_status)
+{
+	u32 desc_sz = rtwdev->chip->rx_pkt_desc_sz;
+	struct ieee80211_hdr *hdr;
+	void *phy_status;
+
+	memset(pkt_stat, 0, sizeof(*pkt_stat));
+
+	if (rtwdev->chip->ops->query_rx_desc)
+		rtwdev->chip->ops->query_rx_desc(rtwdev, rx_desc8, pkt_stat);
+	else
+		rtw_rx_query_rx_desc_common(rx_desc8, pkt_stat);
 
 	if (unlikely(pkt_stat->rate >= DESC_RATE_MAX))
 		return -EINVAL;
diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index 40cd0c8d72ad..44740b30392f 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -1424,7 +1424,12 @@ static void rtw_sdio_rx_skb(struct rtw_dev *rtwdev, struct sk_buff *skb,
 {
 	if (pkt_stat->is_c2h) {
 		skb_put(skb, pkt_stat->pkt_len + pkt_offset);
-		rtw_fw_c2h_cmd_rx_irqsafe(rtwdev, pkt_offset, skb);
+		if (rtwdev->chip->ops->rx_rpt_handle)
+			rtwdev->chip->ops->rx_rpt_handle(rtwdev, skb,
+							 pkt_offset,
+							 pkt_stat->rpt_sel);
+		else
+			rtw_fw_c2h_cmd_rx_irqsafe(rtwdev, pkt_offset, skb);
 		return;
 	}
 
diff --git a/drivers/net/wireless/realtek/rtw88/tx.c b/drivers/net/wireless/realtek/rtw88/tx.c
index b2d800535d0e..58f057acb52d 100644
--- a/drivers/net/wireless/realtek/rtw88/tx.c
+++ b/drivers/net/wireless/realtek/rtw88/tx.c
@@ -40,6 +40,11 @@ void rtw_tx_fill_tx_desc(struct rtw_dev *rtwdev,
 	struct rtw_tx_desc *tx_desc = (struct rtw_tx_desc *)skb->data;
 	bool more_data = false;
 
+	if (rtwdev->chip->ops->fill_txdesc) {
+		rtwdev->chip->ops->fill_txdesc(rtwdev, pkt_info, skb);
+		return;
+	}
+
 	if (pkt_info->qsel == TX_DESC_QSEL_HIGH)
 		more_data = true;
 
@@ -249,15 +254,31 @@ static void rtw_tx_report_tx_status(struct rtw_dev *rtwdev,
 	ieee80211_tx_status_irqsafe(rtwdev->hw, skb);
 }
 
-void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src)
+void rtw_tx_report_ack(struct rtw_dev *rtwdev, u8 sn, bool acked)
 {
 	struct rtw_tx_report *tx_report = &rtwdev->tx_report;
-	struct rtw_c2h_cmd *c2h;
 	struct sk_buff *cur, *tmp;
 	unsigned long flags;
-	u8 sn, st;
 	u8 *n;
 
+	spin_lock_irqsave(&tx_report->q_lock, flags);
+	skb_queue_walk_safe(&tx_report->queue, cur, tmp) {
+		n = (u8 *)IEEE80211_SKB_CB(cur)->status.status_driver_data;
+		if (*n == sn) {
+			__skb_unlink(cur, &tx_report->queue);
+			rtw_tx_report_tx_status(rtwdev, cur, acked);
+			break;
+		}
+	}
+	spin_unlock_irqrestore(&tx_report->q_lock, flags);
+}
+EXPORT_SYMBOL(rtw_tx_report_ack);
+
+void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src)
+{
+	struct rtw_c2h_cmd *c2h;
+	u8 sn, st;
+
 	c2h = get_c2h_from_skb(skb);
 
 	if (src == C2H_CCX_TX_RPT) {
@@ -268,16 +289,7 @@ void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src)
 		st = GET_CCX_REPORT_STATUS_V1(c2h->payload);
 	}
 
-	spin_lock_irqsave(&tx_report->q_lock, flags);
-	skb_queue_walk_safe(&tx_report->queue, cur, tmp) {
-		n = (u8 *)IEEE80211_SKB_CB(cur)->status.status_driver_data;
-		if (*n == sn) {
-			__skb_unlink(cur, &tx_report->queue);
-			rtw_tx_report_tx_status(rtwdev, cur, st == 0);
-			break;
-		}
-	}
-	spin_unlock_irqrestore(&tx_report->q_lock, flags);
+	rtw_tx_report_ack(rtwdev, sn, st == 0);
 }
 
 static u8 rtw_get_mgmt_rate(struct rtw_dev *rtwdev, struct sk_buff *skb,
diff --git a/drivers/net/wireless/realtek/rtw88/tx.h b/drivers/net/wireless/realtek/rtw88/tx.h
index f5f14d2610a7..8ebf046eb702 100644
--- a/drivers/net/wireless/realtek/rtw88/tx.h
+++ b/drivers/net/wireless/realtek/rtw88/tx.h
@@ -103,6 +103,7 @@ void rtw_tx_fill_tx_desc(struct rtw_dev *rtwdev,
 			 struct rtw_tx_pkt_info *pkt_info, struct sk_buff *skb);
 void rtw_tx_report_purge(struct rtw_dev *rtwdev);
 void rtw_tx_report_enqueue(struct rtw_dev *rtwdev, struct sk_buff *skb, u8 sn);
+void rtw_tx_report_ack(struct rtw_dev *rtwdev, u8 sn, bool acked);
 void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src);
 void rtw_tx_rsvd_page_pkt_info_update(struct rtw_dev *rtwdev,
 				      struct rtw_tx_pkt_info *pkt_info,
-- 
2.56.1

