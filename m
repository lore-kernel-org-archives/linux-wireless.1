Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919141;
	b=MdvyCvZS5czlmTs+P1oAFCLi7eEQJnXAjZgkXv+HuhnQ4Rm/N6wgBdzvGsyh5qtzo0Pv
	 LFTr3O0GDsdvZOORqfgnumJHU6J1kERz+ZAHGg4wBIyEWb2YZPntMpb7PTbjJwomUxRHd
	 8ig1DeAgozo5FCr7Wk4G4Xllwc/sDdNjtdyey7V7yXdbLj13mgjb/PPd2X/bhbd5PKHje
	 Ax9p4PeAk1gSWAh1GBqSF/Q34qu9eNAVBhJmoEX+jfsxntJ+HPU8GkqQJmvJD47N9gGdA
	 ezucPMIN5h0pYTHPKVNYcUlEbdrokpzn9Hzsn8HqbO6T4ZTtcglGA6tCRvkQgkwtqUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=szi+rr82d/tUGAQKEOOIY5tLNEq4dZZd4CTqLlO13jM=;
	b=ADbp9nBiH6vosGDNlqA+6nfbt11/e+Lnfv4tmnM0fDOeSxJwq6w9Mbs+Nuk5+YsYcwGe
	 8b+/PEPmB3a2lmJRCqiLbLpsadWnNMFBTiqHm8ZaTKdR57WXfFybvLLbt4Qhy7oHzUpyQ
	 BHZw4BMKJXJmgFncNt4yy0o7SQIC39vGceF2S7q9r9vNlldLaPajF1y6cM3Sn0yNPPO7B
	 1dtzR9IXfuZjEXmTc/0HHUu+9Xr8drIrusaLUCOOSeLMJaH5ELOzUFmda63Ec1p5qfNMx
	 tRwQlgujoOBjaZw+MWHT8BWcK6L73TwiU6TA2p1zAAGiq6QWoOSMH1+S/dCSIdXUyFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4ft5rx6;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A856606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A856606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4ft5rx6
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so8450585e9.3
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919139; x=1797523939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=szi+rr82d/tUGAQKEOOIY5tLNEq4dZZd4CTqLlO13jM=;
        b=X4ft5rx6d12nK+c2XR/P6zajK3wjClTW7zKbLLgrjGVOU0gM+V/6/eX/jm586SaVcy
         AGxZWkEwGXn6zX4mrPQqayA4k4QN92yliviuPBhhJA+2QRszLC5BMeDaksQAjHqW7r1w
         ccNJsntsdOO/U14xCTJrvpYSUlUwmEPuspyeB/loYy6qGazo3PAazDBKi7x15wjkZ+OD
         wtHUs9KrCASKEBa3HY1yOV9CKiZhC6EwBwpLdrHSSS4Mhae2nKYdo76MNH8SyWaPsxHU
         g7oKtiuFSzBOg3FUv02Nhoo8EPZRmSsLhId1Diw3LwNisHk+CF0frBq9H3UBR1/gCY2z
         i9Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919139; x=1797523939;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szi+rr82d/tUGAQKEOOIY5tLNEq4dZZd4CTqLlO13jM=;
        b=ZK/TG0e7ONQlhJ1/f5OM/c8VXOk05VGOitHAvtSZCGl62k6tAR8MzVuTZx/w6I+w2u
         BjWR+iKzy91Xd/su6/XxLjLTi6nnuhgiPYqqHJoB0QD+ROAjoBOPIyzfqJC91EQiu0j3
         6EcIMn3qbyg0xt6Oh9o+3bOi0/FYzALRqb5hZYn/tBQjh+dsN5A2Br6SAqjgx+ce5YUf
         tWJdO21B76FRrkMTp2kQpEHJ/BQOB9Nt/Yyy4UEOg3N9kbrFbAfzvQLHu1Bm08vj+mca
         C/o7n8V7yvbM6UHQCC5s8seJcSh9AaVcTzGwLjU9NIp0J0OqGNZwPkzBABKMhtiBcMIL
         1fwg==
X-Forwarded-Encrypted: i=1; AL+hErF7zm12mTyh740NR/Zu/oK/+VDlYbqcfJ6CEQMNQxsuP1X6pcdsxbibqD6dNleeNGMAHdEiseq71MKhfMvlZA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8312pS46hqYnybT/swTnLO6D4/5V/MlGBBdtXaSGiYmEFZmmVd
	CbqhbL8SoHQqTzB97MMGKmZaBfxCz4bg7ABh2ttXfsxADm7uzRMCEMio
X-Gm-Gg: AZFdTZf5J9cWaMNGQFiZwGXwrqiDkU6KZ9d/AhOAUdU7HQzJniIefdHXphlLOQgOs8a
	T4inZ0ZRAsjzAykVlT2Zx5NGDPdKueTEHWwOd7JKYijtWv+ricb9uhNfRH10tpgXDzSLUM2igFP
	75AnAKjkpFThsHOfSM0Ti0u3L41AqdXwl6V45GQDVUtzN2t50aIs0Ag8lOgCv2Q1CgwXWdaT5HM
	HUH1+tHOqEXNO0lAbR9tS1y3AsmAat+pI8skcsocTvurg4NAyV2Bj0PYwo9KXbt7xJmbqqk4ZUX
	c+hj/zREdl47bVfDzSNhq/MKKZQjO8Nplmnkf4mdvYOVw2ziUfNAdSTbcV5cLQsW4Lb1raTh7fO
	Xaz+t6cDA3pBZv8sFMJ8DJyF3GuDqW4tV8/HHSZK3UMX7ZBhO8iceNZCmbFzhzP0SQd0jfrFbj+
	sHpZLKtNSCexxmatwuNwKaz8H7L23y5JlC0hnxV4ps1RhRQ34zu77h63D7qhQG0+QfSpyOV0gU4
	xfQKR1C7k/y0lLolq2ZdP8LXGY7oZ5+jsABb+M/AdIdBAwytl3hOakMrBmiWBxguyxY7GsmOjXh
	Yf3yXlY2xwmhnZSxnm3dERIaDjq0ZkV0wc69J55ZIxnaOCX54s5hMteJ
X-Received: by 2002:a05:600c:4f84:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc24335d44mr23537195e9.0.1796919139364;
        Thu, 10 Dec 2026 08:12:19 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b7508sm59461645e9.8.2026.12.10.08.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:18 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v5 3/9] wifi: rtl8xxxu: handle rate control per station for 8188e
Date: Thu, 10 Dec 2026 17:12:08 +0100
Message-ID: <20261210161214.3325378-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210161214.3325378-1-mehmet.fide@gmail.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Georg Müller <georgmueller@gmx.net>

Move member ra_info from struct rtl8xxxu_priv to struct
rtl8xxxu_sta_info. This allows having different rate control settings
per connected station in AP mode.

The type 2 TX report has one item per mac id, and each station takes
the item of its own mac id. The last report time written to the chip
covers all stations, so it moves to struct rtl8xxxu_priv. Data frames
without a station, which an AP sends to group addresses, go out at
1 Mbit/s like the management frames.

Signed-off-by: Georg Müller <georgmueller@gmx.net>
[mehmet: ra_info in struct rtl8xxxu_sta_info instead of an array
 indexed by mac id (Ping-Ke); group addressed data at 1 Mbit/s]
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v5: ra_info in struct rtl8xxxu_sta_info instead of an array indexed by
    mac id, initialised in sta_add, and each station takes its own item of
    the TX report (Ping-Ke); group addressed data at 1 Mbit/s instead of
    the rate of mac id 0, which sent broadcasts at MCS 7

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 152 ++++++++++--------
 drivers/net/wireless/realtek/rtl8xxxu/core.c  |  21 ++-
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  |   4 +-
 3 files changed, 105 insertions(+), 72 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index 13a140f7814c..d18f29301f22 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1468,9 +1468,9 @@ static void rtl8188e_reset_ra_counter(struct rtl8xxxu_ra_info *ra)
 	ra->nsc_down = (n_threshold_high[rate_id] + n_threshold_low[rate_id]) >> 1;
 }
 
-static void rtl8188e_rate_decision(struct rtl8xxxu_ra_info *ra)
+static void rtl8188e_rate_decision(struct rtl8xxxu_priv *priv,
+				   struct rtl8xxxu_ra_info *ra)
 {
-	struct rtl8xxxu_priv *priv = container_of(ra, struct rtl8xxxu_priv, ra_info);
 	const u8 *retry_penalty_idx_0;
 	const u8 *retry_penalty_idx_1;
 	const u8 *retry_penalty_up_idx;
@@ -1664,75 +1664,96 @@ static void rtl8188e_power_training_decision(struct rtl8xxxu_ra_info *ra)
 	ra->pt_stage = temp_stage;
 }
 
+struct rtl8188e_tx_rpt {
+	struct rtl8xxxu_priv *priv;
+	u8 *rpt;
+	u32 items;
+	u64 macid_valid;
+	u16 min_rpt_time;
+};
+
+static void rtl8188e_handle_ra_tx_report_sta(void *data,
+					     struct ieee80211_sta *sta)
+{
+	struct rtl8xxxu_sta_info *sta_info =
+		(struct rtl8xxxu_sta_info *)sta->drv_priv;
+	struct rtl8xxxu_ra_info *ra = &sta_info->ra_info;
+	struct rtl8188e_tx_rpt *tx_rpt = data;
+	struct rtl8xxxu_priv *priv = tx_rpt->priv;
+	struct device *dev = &priv->udev->dev;
+	u8 macid = sta_info->macid;
+	bool valid = false;
+	u8 *rpt;
+
+	if (macid >= tx_rpt->items)
+		return;
+
+	if (macid < 64)
+		valid = tx_rpt->macid_valid & BIT_ULL(macid);
+
+	rpt = tx_rpt->rpt + macid * TX_RPT2_ITEM_SIZE;
+
+	if (valid) {
+		ra->retry[0] = le16_to_cpu(*(__le16 *)rpt);
+		ra->retry[1] = rpt[2];
+		ra->retry[2] = rpt[3];
+		ra->retry[3] = rpt[4];
+		ra->retry[4] = rpt[5];
+		ra->drop = rpt[6];
+		ra->total = ra->retry[0] + ra->retry[1] + ra->retry[2] +
+			    ra->retry[3] + ra->retry[4] + ra->drop;
+
+		if (ra->total > 0) {
+			if (ra->ra_stage < 5)
+				rtl8188e_rate_decision(priv, ra);
+			else if (ra->ra_stage == 5)
+				rtl8188e_power_training_try_state(ra);
+			else /* ra->ra_stage == 6 */
+				rtl8188e_power_training_decision(ra);
+
+			if (ra->ra_stage <= 5)
+				ra->ra_stage++;
+			else
+				ra->ra_stage = 0;
+		}
+	}
+
+	dev_dbg(dev, "%s:  macid: %d valid: %d retry: %d %d %d %d %d drop: %d\n",
+		__func__, macid, valid,
+		ra->retry[0], ra->retry[1], ra->retry[2],
+		ra->retry[3], ra->retry[4], ra->drop);
+
+	if (tx_rpt->min_rpt_time > ra->rpt_time)
+		tx_rpt->min_rpt_time = ra->rpt_time;
+}
+
 void rtl8188e_handle_ra_tx_report2(struct rtl8xxxu_priv *priv, struct sk_buff *skb)
 {
 	u32 *_rx_desc = (u32 *)(skb->data - sizeof(struct rtl8xxxu_rxdesc16));
 	struct rtl8xxxu_rxdesc16 *rx_desc = (struct rtl8xxxu_rxdesc16 *)_rx_desc;
 	struct device *dev = &priv->udev->dev;
-	struct rtl8xxxu_ra_info *ra = &priv->ra_info;
 	u32 tx_rpt_len = rx_desc->pktlen & 0x3ff;
-	u32 items = tx_rpt_len / TX_RPT2_ITEM_SIZE;
-	u64 macid_valid = ((u64)_rx_desc[5] << 32) | _rx_desc[4];
-	u32 macid;
-	u8 *rpt = skb->data;
-	bool valid;
-	u16 min_rpt_time = 0x927c;
-
-	dev_dbg(dev, "%s: len: %d items: %d\n", __func__, tx_rpt_len, items);
-
-	/* We only use macid 0, so only the first item is relevant.
-	 * AP mode will use more of them if it's ever implemented.
-	 */
-	if (!priv->vifs[0] || priv->vifs[0]->type == NL80211_IFTYPE_STATION)
-		items = 1;
-
-	for (macid = 0; macid < items; macid++) {
-		valid = false;
-
-		if (macid < 64)
-			valid = macid_valid & BIT(macid);
-
-		if (valid) {
-			ra->retry[0] = le16_to_cpu(*(__le16 *)rpt);
-			ra->retry[1] = rpt[2];
-			ra->retry[2] = rpt[3];
-			ra->retry[3] = rpt[4];
-			ra->retry[4] = rpt[5];
-			ra->drop = rpt[6];
-			ra->total = ra->retry[0] + ra->retry[1] + ra->retry[2] +
-				    ra->retry[3] + ra->retry[4] + ra->drop;
-
-			if (ra->total > 0) {
-				if (ra->ra_stage < 5)
-					rtl8188e_rate_decision(ra);
-				else if (ra->ra_stage == 5)
-					rtl8188e_power_training_try_state(ra);
-				else /* ra->ra_stage == 6 */
-					rtl8188e_power_training_decision(ra);
-
-				if (ra->ra_stage <= 5)
-					ra->ra_stage++;
-				else
-					ra->ra_stage = 0;
-			}
-		} else if (macid == 0) {
-			dev_warn(dev, "%s: TX report item 0 not valid\n", __func__);
-		}
+	struct rtl8188e_tx_rpt tx_rpt = {
+		.priv = priv,
+		.rpt = skb->data,
+		.items = tx_rpt_len / TX_RPT2_ITEM_SIZE,
+		.macid_valid = ((u64)_rx_desc[5] << 32) | _rx_desc[4],
+		.min_rpt_time = 0x927c,
+	};
 
-		dev_dbg(dev, "%s:  valid: %d retry: %d %d %d %d %d drop: %d\n",
-			__func__, valid,
-			ra->retry[0], ra->retry[1], ra->retry[2],
-			ra->retry[3], ra->retry[4], ra->drop);
+	dev_dbg(dev, "%s: len: %d items: %d\n", __func__, tx_rpt_len,
+		tx_rpt.items);
 
-		if (min_rpt_time > ra->rpt_time)
-			min_rpt_time = ra->rpt_time;
+	if (tx_rpt.items && !(tx_rpt.macid_valid & BIT(0)))
+		dev_warn(dev, "%s: TX report item 0 not valid\n", __func__);
 
-		rpt += TX_RPT2_ITEM_SIZE;
-	}
+	ieee80211_iterate_stations_atomic(priv->hw,
+					  rtl8188e_handle_ra_tx_report_sta,
+					  &tx_rpt);
 
-	if (min_rpt_time != ra->pre_min_rpt_time) {
-		rtl8xxxu_write16(priv, REG_TX_REPORT_TIME, min_rpt_time);
-		ra->pre_min_rpt_time = min_rpt_time;
+	if (tx_rpt.min_rpt_time != priv->pre_min_rpt_time) {
+		rtl8xxxu_write16(priv, REG_TX_REPORT_TIME, tx_rpt.min_rpt_time);
+		priv->pre_min_rpt_time = tx_rpt.min_rpt_time;
 	}
 }
 
@@ -1781,7 +1802,9 @@ rtl8188e_update_rate_mask(struct rtl8xxxu_priv *priv,
 			  u32 ramask, u8 rateid, int sgi, int txbw_40mhz,
 			  struct ieee80211_sta *sta)
 {
-	struct rtl8xxxu_ra_info *ra = &priv->ra_info;
+	struct rtl8xxxu_sta_info *sta_info =
+		(struct rtl8xxxu_sta_info *)sta->drv_priv;
+	struct rtl8xxxu_ra_info *ra = &sta_info->ra_info;
 
 	ra->rate_id = rateid;
 	ra->rate_mask = ramask;
@@ -1793,7 +1816,10 @@ rtl8188e_update_rate_mask(struct rtl8xxxu_priv *priv,
 static void rtl8188e_ra_set_rssi(struct rtl8xxxu_priv *priv,
 				 struct ieee80211_sta *sta, u8 rssi)
 {
-	priv->ra_info.rssi_sta_ra = rssi;
+	struct rtl8xxxu_sta_info *sta_info =
+		(struct rtl8xxxu_sta_info *)sta->drv_priv;
+
+	sta_info->ra_info.rssi_sta_ra = rssi;
 }
 
 void rtl8188e_ra_info_init_all(struct rtl8xxxu_ra_info *ra)
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index d1a7a7046eb7..900c0cd22fe9 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -4444,9 +4444,6 @@ static int rtl8xxxu_init_device(struct ieee80211_hw *hw)
 		priv->cfo_tracking.crystal_cap = priv->default_crystal_cap;
 	}
 
-	if (priv->rtl_chip == RTL8188E)
-		rtl8188e_ra_info_init_all(&priv->ra_info);
-
 	set_bit(RTL8XXXU_BC_MC_MACID, priv->mac_id_map);
 	set_bit(RTL8XXXU_BC_MC_MACID1, priv->mac_id_map);
 
@@ -5557,17 +5554,25 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
-	struct rtl8xxxu_ra_info *ra = &priv->ra_info;
+	struct rtl8xxxu_ra_info *ra = NULL;
+	u8 pt_stage = 0;
 	u32 rate = 0;
 	u16 seq_number;
 
+	if (sta)
+		ra = &((struct rtl8xxxu_sta_info *)sta->drv_priv)->ra_info;
+
 	seq_number = IEEE80211_SEQ_TO_SN(le16_to_cpu(hdr->seq_ctrl));
 
 	if (ieee80211_is_data(hdr->frame_control)) {
-		rate = ra->decision_rate;
+		if (ra) {
+			rate = ra->decision_rate;
+			pt_stage = ra->pt_stage;
+		}
 		tx_desc->txdw5 = cpu_to_le32(rate);
 		tx_desc->txdw4 |= cpu_to_le32(TXDESC32_USE_DRIVER_RATE);
-		tx_desc->txdw4 |= le32_encode_bits(ra->pt_stage, TXDESC32_PT_STAGE_MASK);
+		tx_desc->txdw4 |= le32_encode_bits(pt_stage,
+						   TXDESC32_PT_STAGE_MASK);
 		/* Data/RTS rate FB limit */
 		tx_desc->txdw5 |= cpu_to_le32(0x0001ff00);
 	}
@@ -5606,7 +5611,7 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 	if (short_preamble)
 		tx_desc->txdw4 |= cpu_to_le32(TXDESC32_SHORT_PREAMBLE);
 
-	if (sgi && ra->rate_sgi)
+	if (sgi && ra && ra->rate_sgi)
 		tx_desc->txdw5 |= cpu_to_le32(TXDESC32_SHORT_GI);
 
 	/*
@@ -7745,6 +7750,8 @@ static int rtl8xxxu_sta_add(struct ieee80211_hw *hw,
 
 	mutex_lock(&priv->sta_mutex);
 	ewma_rssi_init(&sta_info->avg_rssi);
+	if (priv->rtl_chip == RTL8188E)
+		rtl8188e_ra_info_init_all(&sta_info->ra_info);
 	if (vif->type == NL80211_IFTYPE_AP) {
 		sta_info->rssi_level = RTL8XXXU_RATR_STA_INIT;
 		sta_info->macid = rtl8xxxu_acquire_macid(priv);
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index dcfa22b0475c..dbbfb78226d4 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1756,7 +1756,6 @@ struct rtl8xxxu_ra_info {
 	u16 retry[5];
 	u16 drop;
 	u16 rpt_time;
-	u16 pre_min_rpt_time;
 	u8 ra_waiting_counter;
 	u8 ra_pending_counter;
 	u8 ra_drop_after_down;
@@ -1925,8 +1924,8 @@ struct rtl8xxxu_priv {
 	struct rtl8xxxu_btcoex bt_coex;
 	struct rtl8xxxu_ra_report ra_report;
 	struct rtl8xxxu_cfo_tracking cfo_tracking;
-	struct rtl8xxxu_ra_info ra_info; /* 8188e specific */
 	u8 dynamic_tx_rpt_timing_counter; /* 8188e specific */
+	u16 pre_min_rpt_time; /* 8188e specific */
 
 	bool led_registered;
 	char led_name[32];
@@ -1945,6 +1944,7 @@ struct rtl8xxxu_sta_info {
 	struct ewma_rssi avg_rssi;
 	u8 rssi_level;
 	DECLARE_BITMAP(tx_aggr_started, IEEE80211_NUM_TIDS);
+	struct rtl8xxxu_ra_info ra_info; /* 8188e specific */
 };
 
 struct rtl8xxxu_vif {
-- 
2.56.0

