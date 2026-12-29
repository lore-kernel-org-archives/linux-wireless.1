Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570976;
	b=OE9qQBtQ6QQ64RXGD7k+dKCcq1a0qxzOIRp1VlO541Wy0ae52xk/8AKoOMXI2cT8l/Yl
	 fiRYboEJ6UFPzSy84L/PbAhzWRCbw40BdlrPChmngwicyyKxAcOeg/0Wbl8gfyHDIRTYr
	 RHhiOYYnI6bo87m/w/0I0TPT1zLYfARSU0tluOQWD9Fsqs1G6Z5gtqI78x0qrN9T96JUu
	 dxe+GYwEI286wYrr0m3/r37zq4Mq1yjcSiUTSJzuGMJaiVMoKxFJaUluhThyHcYkoREl4
	 AErROcQw41NIOB8rc2uxC48Baw1KSE4EmLZ2/KEgQW4ToM26RPkHYs6M4mMZReCFLVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DNkkV7zZDekXJ50pj2suC+a0jrVHB+bAv1iJuyUyH7Y=;
	b=M5CZuzVWsxvuVxj08IEmg8tvZp5dsxtk6oXld8JkV3+aD9MhEK2dTu0DcneD41xoCCmt
	 FuJVGx8VZOlCg5taT8hmYRTjjVkkTe/ClWBKObQDXewMGB4lGiqNo90UKaXlw4SgryMz8
	 b3pd6RvkkByA+5yImhO3M8oVO8jk7qc8ck4WUziuXYsAcHw4rMn1IZfZaPdH3Kvi+r3ZJ
	 D71s3/PXfabth3MeKKo/YXdmJD9xrfyLz5xGDnl1u9+CVlBgCOIrGnrrOwgmXghufzLd6
	 7F1xLGfJH/nK+hzHlZqVnszboTN8fpcPLkoVazM+UfJLn6sq/y8yupiIYzFMPGUm/+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBSAyZsN;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123B4606A685
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 123B4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBSAyZsN
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef23c94113so4089769f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570974; x=1799175774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DNkkV7zZDekXJ50pj2suC+a0jrVHB+bAv1iJuyUyH7Y=;
        b=UBSAyZsNigqa4ivakL+FZyyGOYUBR2/VrZ+8vk+1arpEEI/Y74Mqd5cdkrMFY2t0D8
         aOVQcCa/zWqXpmRyEQKt47uwL/1sZ0Ju4or90dcxxs1u2jwN1geQ6At13QkKQGpIOaqQ
         X3KVyjCqzGwdjK6b1o0JfTghXkCIPbB+XGsp+o6xVrPfTAfNbIsXQ2u2pODQ3p2kwfqZ
         iIB1vR4T/GFnUgzr/3lnziXwOcr8pm0aEDkeaqBYQCu914W0GMWv/ScrFATJYPL4Yox/
         ZLqUDxUR7h/HopXe2NxgNDlwFZb3NZiN8RgFto1G6t/YpZaRyIKVGFZPeT86W/PB1O09
         aN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570974; x=1799175774;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DNkkV7zZDekXJ50pj2suC+a0jrVHB+bAv1iJuyUyH7Y=;
        b=bbUSGqNoZU/2Wj62F9Giy+K3XW/cjjIYBcsis25otGVZ9GA7iyZ0wvRqFzSn/K5vgt
         Iib7Mmpn+ruVw8Vvf3N/l30MdoGoI6SL7Xvdpc+xC0av//vtJSh+Z4iCHbj5ux/7zpLh
         hPkhVBHYcT8LRA+vxpRlK1RXXeVOYZ72hhafkcTRjpAlTo8/sw/qPDopOOiMg6nmaBkU
         OFN2CB31WlPNBXPvI6ej/LtqPqSrZHahtva/ycgcIP0qHTEhbda5cBOj/IAEmYqTHY72
         GDSaF5EqSil8ey9euGdAE20pQeFNnDlMsBp5HoV9PFc1z52Px7wk/bMvQIi33CA4q34V
         eIOQ==
X-Forwarded-Encrypted: i=1; AL+hErE9tPgsEj4Ly+SVrnXyfpFKD6cD/TkvcugSgbtPHK/z5wmaRlomkktYNSgj1SeqZ6ZDgxDbSgcM/fV0ZXlYHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbMuk3LbxpJySLA6h5jTLn8a/pEHEF8wMPgw/QP59CJnsI4D8y
	05XgaWAa+JOrZ1QVXPriSxqH5Kv7821tcUHXDs+PJQ9m/jCB8ex1+3o9
X-Gm-Gg: AZFdTZdsm4vL5h+V1XEhprRbwQOf9+VWAbR9vP2ca1CIzd+EWz1fhzk6zZgS8zk0JVk
	kJ7DSQ5iQA9HlzPqtY+8Ujrb+kTPAO26QP1Aqk6z2DRfWz0AG2mdMSM2ZksWN9MdZtgxC9XWUke
	4HrpCw2ZDliACNk6uCyhn6I2f8ZVCTLSveDbCeP6uhwSwIFNeI8bMzLX4FiSvCIDyclJYcICl5N
	thAozj9nqPi3rwLl9HseBLoN8w0/qE3aHozKGAFdKCLAc2TQYoKqp1uklowN20eDotsXr5l9VhI
	zkcIdbvF5Hj9Hy8DFKHKfX3tYUoGSDaxQlZVhuIILIYyzaerwl7JxAlj+IuQTzVgUJOwernsZBW
	pi9QibAPzS2+19g8H00SDswPJPQ0wHO/q0eZAM+6qNCWp+AhXyKZwKgDXJ8J1tuM9o/AluojbvG
	kjdxneNdOuKEJngLoQRZeXE8WmwVDmEHo8X8T8GgPJGqxny3kfmIwoqvMrogvMqUx3tkFa+gZb3
	B0vIL81fqJFJxPptovxPLOtFhDr5Gdqhj6Wrmfhvbz9Sydiu4cBoP37QxTaHoqztTKPmFtZStij
	ThhYfzTMcpB0ue1VAGpmgPkcejgmsLT4+rXGaymO0IQRTgR7AOBeNDEOsWmbvbfIg2LjvzTtFCe
	7ug==
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr388410295e9.3.1798570974384;
        Tue, 29 Dec 2026 11:02:54 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm685815325e9.11.2026.12.29.11.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:02:53 -0800 (PST)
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
	Alan Almeida <alan241093@gmail.com>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v7 03/10] wifi: rtl8xxxu: handle rate control per station for 8188e
Date: Tue, 29 Dec 2026 20:02:43 +0100
Message-ID: <20261229190250.3651374-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229190250.3651374-1-mehmet.fide@gmail.com>
References: <20261229190250.3651374-1-mehmet.fide@gmail.com>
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
covers all stations, so it moves to struct rtl8xxxu_priv. Group
addressed data, which has no station, goes out at 1 Mbit/s like the
management frames.

Signed-off-by: Georg Müller <georgmueller@gmx.net>
Co-developed-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Tested-by: Georg Müller <georgmueller@gmx.net>
Tested-by: Alan Almeida <alan241093@gmail.com>
Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
---

Notes:
    v7: no change
    
    v6: Co-developed-by instead of the note; struct for the TX report item,
    length check, merged mac id checks, early exit, local sta_info (Ping-Ke)
    
    v5: ra_info in struct rtl8xxxu_sta_info instead of an array indexed by
    mac id, initialised in sta_add, and each station takes its own item of
    the TX report (Ping-Ke); group addressed data at 1 Mbit/s instead of
    the rate of mac id 0, which sent broadcasts at MCS 7

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 166 +++++++++++-------
 drivers/net/wireless/realtek/rtl8xxxu/core.c  |  19 +-
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  |   4 +-
 3 files changed, 117 insertions(+), 72 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index 93db888e6565..e9c635e558ba 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -267,7 +267,6 @@ static const struct rtl8xxxu_rfregval rtl8188eu_radioa_init_table[] = {
 #define PERENTRY		23
 #define RETRYSIZE		5
 #define RATESIZE		28
-#define TX_RPT2_ITEM_SIZE	8
 
 static const u8 retry_penalty[PERENTRY][RETRYSIZE + 1] = {
 	{5, 4, 3, 2, 0, 3}, /* 92 , idx=0 */
@@ -1468,9 +1467,9 @@ static void rtl8188e_reset_ra_counter(struct rtl8xxxu_ra_info *ra)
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
@@ -1664,75 +1663,111 @@ static void rtl8188e_power_training_decision(struct rtl8xxxu_ra_info *ra)
 	ra->pt_stage = temp_stage;
 }
 
+struct rtl8188e_tx_rpt_item {
+	__le16 retry0;
+	u8 retry1;
+	u8 retry2;
+	u8 retry3;
+	u8 retry4;
+	u8 drop;
+	u8 rsvd;
+} __packed;
+
+struct rtl8188e_tx_rpt {
+	struct rtl8xxxu_priv *priv;
+	struct rtl8188e_tx_rpt_item *item;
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
+	struct rtl8188e_tx_rpt_item *item;
+	u8 macid = sta_info->macid;
+	bool valid;
+
+	if (macid >= tx_rpt->items || macid >= 64)
+		return;
+
+	valid = tx_rpt->macid_valid & BIT_ULL(macid);
+	if (!valid)
+		goto out;
+
+	item = &tx_rpt->item[macid];
+	ra->retry[0] = le16_to_cpu(item->retry0);
+	ra->retry[1] = item->retry1;
+	ra->retry[2] = item->retry2;
+	ra->retry[3] = item->retry3;
+	ra->retry[4] = item->retry4;
+	ra->drop = item->drop;
+	ra->total = ra->retry[0] + ra->retry[1] + ra->retry[2] +
+		    ra->retry[3] + ra->retry[4] + ra->drop;
+
+	if (ra->total > 0) {
+		if (ra->ra_stage < 5)
+			rtl8188e_rate_decision(priv, ra);
+		else if (ra->ra_stage == 5)
+			rtl8188e_power_training_try_state(ra);
+		else /* ra->ra_stage == 6 */
+			rtl8188e_power_training_decision(ra);
+
+		if (ra->ra_stage <= 5)
+			ra->ra_stage++;
+		else
+			ra->ra_stage = 0;
+	}
+
+out:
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
+	struct rtl8188e_tx_rpt tx_rpt = {
+		.priv = priv,
+		.item = (struct rtl8188e_tx_rpt_item *)skb->data,
+		.items = tx_rpt_len / sizeof(struct rtl8188e_tx_rpt_item),
+		.macid_valid = ((u64)_rx_desc[5] << 32) | _rx_desc[4],
+		.min_rpt_time = 0x927c,
+	};
 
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
+	dev_dbg(dev, "%s: len: %d items: %d\n", __func__, tx_rpt_len,
+		tx_rpt.items);
 
-		dev_dbg(dev, "%s:  valid: %d retry: %d %d %d %d %d drop: %d\n",
-			__func__, valid,
-			ra->retry[0], ra->retry[1], ra->retry[2],
-			ra->retry[3], ra->retry[4], ra->drop);
+	if (tx_rpt_len > skb->len) {
+		dev_dbg(dev, "%s: report length %u > %u\n", __func__,
+			tx_rpt_len, skb->len);
+		return;
+	}
 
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
 
@@ -1781,7 +1816,9 @@ rtl8188e_update_rate_mask(struct rtl8xxxu_priv *priv,
 			  struct ieee80211_sta *sta, u32 ramask, u8 rateid,
 			  int sgi, int txbw_40mhz)
 {
-	struct rtl8xxxu_ra_info *ra = &priv->ra_info;
+	struct rtl8xxxu_sta_info *sta_info =
+		(struct rtl8xxxu_sta_info *)sta->drv_priv;
+	struct rtl8xxxu_ra_info *ra = &sta_info->ra_info;
 
 	ra->rate_id = rateid;
 	ra->rate_mask = ramask;
@@ -1793,7 +1830,10 @@ rtl8188e_update_rate_mask(struct rtl8xxxu_priv *priv,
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
index 7b3318ce382e..6fc37b0f0c7c 100644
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
 
@@ -5557,19 +5554,25 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
 			bool short_preamble, bool ampdu_enable, u32 rts_rate,
 			u8 macid)
 {
+	struct rtl8xxxu_sta_info *sta_info =
+		sta ? (struct rtl8xxxu_sta_info *)sta->drv_priv : NULL;
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
-	struct rtl8xxxu_ra_info *ra = &priv->ra_info;
+	u8 pt_stage = 0;
 	u32 rate = 0;
 	u16 seq_number;
 
 	seq_number = IEEE80211_SEQ_TO_SN(le16_to_cpu(hdr->seq_ctrl));
 
 	if (ieee80211_is_data(hdr->frame_control)) {
-		rate = ra->decision_rate;
+		if (sta_info) {
+			rate = sta_info->ra_info.decision_rate;
+			pt_stage = sta_info->ra_info.pt_stage;
+		}
 		tx_desc->txdw5 = cpu_to_le32(rate);
 		tx_desc->txdw4 |= cpu_to_le32(TXDESC32_USE_DRIVER_RATE);
-		tx_desc->txdw4 |= le32_encode_bits(ra->pt_stage, TXDESC32_PT_STAGE_MASK);
+		tx_desc->txdw4 |= le32_encode_bits(pt_stage,
+						   TXDESC32_PT_STAGE_MASK);
 		/* Data/RTS rate FB limit */
 		tx_desc->txdw5 |= cpu_to_le32(0x0001ff00);
 	}
@@ -5608,7 +5611,7 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
 	if (short_preamble)
 		tx_desc->txdw4 |= cpu_to_le32(TXDESC32_SHORT_PREAMBLE);
 
-	if (sgi && ra->rate_sgi)
+	if (sgi && sta_info && sta_info->ra_info.rate_sgi)
 		tx_desc->txdw5 |= cpu_to_le32(TXDESC32_SHORT_GI);
 
 	/*
@@ -7747,6 +7750,8 @@ static int rtl8xxxu_sta_add(struct ieee80211_hw *hw,
 
 	mutex_lock(&priv->sta_mutex);
 	ewma_rssi_init(&sta_info->avg_rssi);
+	if (priv->rtl_chip == RTL8188E)
+		rtl8188e_ra_info_init_all(&sta_info->ra_info);
 	if (vif->type == NL80211_IFTYPE_AP) {
 		sta_info->rssi_level = RTL8XXXU_RATR_STA_INIT;
 		sta_info->macid = rtl8xxxu_acquire_macid(priv);
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index 88e2c85bcecd..aebff0e936f8 100644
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

