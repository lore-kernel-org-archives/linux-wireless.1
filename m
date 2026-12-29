Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570975;
	b=Hb+VgCfcavzUDwkpezZQzxHibOKD7q428RsCCenskKABE/eZX2TUjPZwLDPeVl1+DX8H
	 yQvIhi9YslUjMWvxX+TX6Can39LhKcjtJLeUHuRDnVFyeigUs2MSf6/i7txD+2Ub4OQW+
	 7yatu9glmvwYWTTubt7DD6rG7v+nS0xEiDJOYSNbnXxTrdwadq6QvIDTGrpRAtcvch5rk
	 re9w9MqHz/ARMxWokMikRTvaaTzEfHTEuyyvLd1e2cl/Htan1SeDO/ucNABwYSlcaexJ9
	 fT2qx79WbHr4akasuLqficj7rUo5kWBAdAOnqb0Xezd3QTxS9sHKOaKrs7S2IpmgJyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DFN+r24r63E2DSS/P7oL1tJiJ96MUvgTxujPSBPD+Hc=;
	b=K7e0zBM33s/+E+buKFBA8aOK83+nC0XcQhDR8fURlTdMY8UCwzbcmmfo0W0rQuLWQVn5
	 EeO8nPn97Zd//nPcTzMy1fvoEopR7ZdgTDS8HbYmZ6QdHuhCTI6dQKTBdzJHbpakOWfmN
	 z91KQBZO/HRupLDEGmLgMgqz8XEGW3KouZsKaP6OlPEv3LmNQ/s0Baexey9d/Whx+U9dO
	 vBhiQivWeA72B29Eq0rIU8Z9lhNBcC7yHqJ8jbqzc6UWUpGtdi7TCAcNcAjmc3L7iOa/S
	 YwFIL7KEsI5txkkVCDSNKXrQgwZj9IUtQ7kmY1fTezsousUzyUZpni9gO0EHlj8GyJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFdubsX4;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E17606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFdubsX4
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so58922895e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570973; x=1799175773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DFN+r24r63E2DSS/P7oL1tJiJ96MUvgTxujPSBPD+Hc=;
        b=VFdubsX4gL6QVcIsbRU22ib5/qvX5C7PYPfJk6rST351/SWY83Db9oO+XnTyIJIN5z
         Z1cC6rBGl56YwK8doQZegvVctViUbTDQpIiRRUw22x+s5JCOs2gzhmK+EEYa6MZIiksG
         RsFOfoaeeooej6dlyoVL1UFEPPrnCnP7A5i2ApkDTqGtyTMpD9SgIa5u17RSbstf+R6S
         7PnObNxeZBZQuJpWv60QYHEUZy5RZHYDrz5BY9IeITyIPJb/06ZBbQYSCrSE8lJrEBBc
         +aJFvbrl95dfg3aBbHR+vzBteBGizWAzeySoCJz1LyC/ZlorRX7H02eeWgabd3if4kRY
         STWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570973; x=1799175773;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DFN+r24r63E2DSS/P7oL1tJiJ96MUvgTxujPSBPD+Hc=;
        b=HRFNtvvm9u+7+/aVSu5brT99kfRP932wEoj868i+FAWj7+2Bvf71AoBC8y/LZcPy+7
         1oFKAsqrtSzEBJzRYPUh9DH4gWZb89JQtb3+mGYZa1puxXCxuUQRd//Xpg6aILHcXiHt
         zmXzpEU2u3MAXu/NX+UsNDKWL1lR1GvkNvPauqYIs7KbA2E7+sqKyLLP5yiycGrrcf53
         q6vySAEZh/aCP9InUL5uBUWYfQcpuvF6MvKrx3vJTGspa64WFepW1bl5OnmueHP/jrTo
         qhCbHq/aV3OPdPe+6UFY3HZrHTZ18Thyg6lsUzfobZdRuVbeIN3zE9ldDH39faPYLjeI
         Il7w==
X-Forwarded-Encrypted: i=1; AL+hErE75zQPV5wfbZyzfwVPcV5zK14cKo5nUD9IcBL9VXqhHCY6ItsGPrqj7Ou+6PyYX6oDd6KHzZMOX1jO5qxyvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBsn4r5JAVjrjtkcgAfuPqLXgZPS/++c1fNH/YDpPBz6eiMbZ6
	yFICcwDdPie8LVtVQV/yX1xdTvR2P5AUrthlM8LJ98oeBLZwphh9YT4eoi7u8t96
X-Gm-Gg: AZFdTZf0yY2Rah0ittPSpm/5r7Pis6/j5J9UB16H6Au9Br1BbRMHoqOUcIBkkjm5BVD
	oDby0UaJ1AnTnHsQtC5zf6OvGt4AX1xzW+0YeWUu9w0cqRdvQsTBXCgGUjeuh8xk4iTIKukpIcq
	Uoca6rdE898A8b9As4GWgaoQfB4BPYBe8BnwK1PAhTTI9QjWjOnS7NXa8HzqTujfrdfL6y2MESX
	+wYK+8OweM6VZOs3Kl+/Ksa0g1Pis4LQTu5WNzYiOZAn45Vxhed6jAMpoqRRMzxwr2kxPxTGYKC
	LF8RKIgMCesoWVDotvpw22+cT86RkJiMPrqK3rYG2zozjQgHalwDEaUlfiCM64qbIsDEeQshD36
	740Kw/N52gNKDK/ObA8iFEureO/9DsrpVZKZo7mvpLFwlwZd+ip3FjLl+kLzAC/PQ9FdWuof1Dh
	IbDLU+rSEJuPyflvq+Y5S8pccm2s4NjjiS7tTn6T/lzVYKw4Yz2Li+M9PX82jgIopQbUBmIWA+W
	KpV13JfdlUMCjM6T0P9e1s+OELjqTdcx+xQ0QiKMR3nexO7395MdtaAq+iNpOpj8WngE38XGKkc
	ronCCRybpJUkQQynv0ikbZtQpvSfygcpur1ouoq81OKymJ7V2Ek+rYKl
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdcf8b92e8mr393521175e9.10.1798570973494;
        Tue, 29 Dec 2026 11:02:53 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm685815325e9.11.2026.12.29.11.02.52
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
Subject: [PATCH rtw-next v7 02/10] wifi: rtl8xxxu: pass the station to the rate and TX descriptor hooks
Date: Tue, 29 Dec 2026 20:02:42 +0100
Message-ID: <20261229190250.3651374-3-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The 8188e does its rate control in the driver. To keep that state per
station, in struct rtl8xxxu_sta_info, its update_rate_mask and
report_rssi need the station rather than its mac id, and its
fill_txdesc needs the station of the frame. Every caller already has
the station, so pass it. The other chips look up the mac id from it,
and their fill_txdesc ignores it.

No functional change.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Tested-by: Georg Müller <georgmueller@gmx.net>
Tested-by: Alan Almeida <alan241093@gmail.com>
Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
---

Notes:
    v7: no change
    
    v6: the station as the second argument of update_rate_mask and
    fill_txdesc, declarations in reverse xmas tree order (Ping-Ke)
    
    v5: new, so that ra_info can live in struct rtl8xxxu_sta_info

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c |  7 +--
 drivers/net/wireless/realtek/rtl8xxxu/core.c  | 47 ++++++++++---------
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  | 39 +++++++++------
 3 files changed, 54 insertions(+), 39 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index d6f50e72d2ce..93db888e6565 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1778,8 +1778,8 @@ static void rtl8188e_arfb_refresh(struct rtl8xxxu_ra_info *ra)
 
 static void
 rtl8188e_update_rate_mask(struct rtl8xxxu_priv *priv,
-			  u32 ramask, u8 rateid, int sgi, int txbw_40mhz,
-			  u8 macid)
+			  struct ieee80211_sta *sta, u32 ramask, u8 rateid,
+			  int sgi, int txbw_40mhz)
 {
 	struct rtl8xxxu_ra_info *ra = &priv->ra_info;
 
@@ -1790,7 +1790,8 @@ rtl8188e_update_rate_mask(struct rtl8xxxu_priv *priv,
 	rtl8188e_arfb_refresh(ra);
 }
 
-static void rtl8188e_ra_set_rssi(struct rtl8xxxu_priv *priv, u8 macid, u8 rssi)
+static void rtl8188e_ra_set_rssi(struct rtl8xxxu_priv *priv,
+				 struct ieee80211_sta *sta, u8 rssi)
 {
 	priv->ra_info.rssi_sta_ra = rssi;
 }
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index b332d28119de..7b3318ce382e 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -4543,8 +4543,8 @@ static void rtl8xxxu_sw_scan_complete(struct ieee80211_hw *hw,
 }
 
 void rtl8xxxu_update_rate_mask(struct rtl8xxxu_priv *priv,
-			       u32 ramask, u8 rateid, int sgi, int txbw_40mhz,
-			       u8 macid)
+			       struct ieee80211_sta *sta, u32 ramask, u8 rateid,
+			       int sgi, int txbw_40mhz)
 {
 	struct h2c_cmd h2c;
 
@@ -4564,9 +4564,10 @@ void rtl8xxxu_update_rate_mask(struct rtl8xxxu_priv *priv,
 }
 
 void rtl8xxxu_gen2_update_rate_mask(struct rtl8xxxu_priv *priv,
-				    u32 ramask, u8 rateid, int sgi, int txbw_40mhz,
-				    u8 macid)
+				    struct ieee80211_sta *sta, u32 ramask,
+				    u8 rateid, int sgi, int txbw_40mhz)
 {
+	u8 macid = rtl8xxxu_get_macid(priv, sta);
 	struct h2c_cmd h2c;
 	u8 bw;
 
@@ -4635,8 +4636,10 @@ void rtl8xxxu_gen2_report_connect(struct rtl8xxxu_priv *priv,
 	rtl8xxxu_gen2_h2c_cmd(priv, &h2c, sizeof(h2c.media_status_rpt));
 }
 
-void rtl8xxxu_gen1_report_rssi(struct rtl8xxxu_priv *priv, u8 macid, u8 rssi)
+void rtl8xxxu_gen1_report_rssi(struct rtl8xxxu_priv *priv,
+			       struct ieee80211_sta *sta, u8 rssi)
 {
+	u8 macid = rtl8xxxu_get_macid(priv, sta);
 	struct h2c_cmd h2c;
 	const int h2c_size = 4;
 
@@ -4649,8 +4652,10 @@ void rtl8xxxu_gen1_report_rssi(struct rtl8xxxu_priv *priv, u8 macid, u8 rssi)
 	rtl8xxxu_gen1_h2c_cmd(priv, &h2c, h2c_size);
 }
 
-void rtl8xxxu_gen2_report_rssi(struct rtl8xxxu_priv *priv, u8 macid, u8 rssi)
+void rtl8xxxu_gen2_report_rssi(struct rtl8xxxu_priv *priv,
+			       struct ieee80211_sta *sta, u8 rssi)
 {
+	u8 macid = rtl8xxxu_get_macid(priv, sta);
 	struct h2c_cmd h2c;
 	int h2c_size = sizeof(h2c.rssi_report);
 
@@ -4890,10 +4895,10 @@ rtl8xxxu_bss_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
 	struct rtl8xxxu_sta_info *sta_info;
-	struct ieee80211_sta *sta;
 	struct rtl8xxxu_ra_report *rarpt;
-	u8 val8, macid;
+	struct ieee80211_sta *sta;
 	u32 val32;
+	u8 val8;
 
 	rarpt = &priv->ra_report;
 
@@ -4916,8 +4921,6 @@ rtl8xxxu_bss_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 				rcu_read_unlock();
 				goto error;
 			}
-			macid = rtl8xxxu_get_macid(priv, sta);
-
 			if (sta->deflink.ht_cap.ht_supported)
 				dev_info(dev, "%s: HT supported\n", __func__);
 			if (sta->deflink.vht_cap.vht_supported)
@@ -4943,8 +4946,8 @@ rtl8xxxu_bss_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 
 			rtl8xxxu_update_ra_report(rarpt, highest_rate, sgi, bw);
 
-			priv->fops->update_rate_mask(priv, ramask, 0, sgi,
-						     bw == RATE_INFO_BW_40, macid);
+			priv->fops->update_rate_mask(priv, sta, ramask, 0, sgi,
+						     bw == RATE_INFO_BW_40);
 
 			rtl8xxxu_write8(priv, REG_BCN_MAX_ERR, 0xff);
 
@@ -5379,7 +5382,8 @@ static int rtl8xxxu_tx_retry_inject(struct ieee80211_tx_info *tx_info)
  * This format is used on 8188cu/8192cu/8723au
  */
 void
-rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
+rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
+			struct ieee80211_hdr *hdr,
 			struct ieee80211_tx_info *tx_info,
 			struct rtl8xxxu_txdesc32 *tx_desc, bool sgi,
 			bool short_preamble, bool ampdu_enable, u32 rts_rate,
@@ -5473,7 +5477,8 @@ rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
  * This format is used on 8192eu/8723bu
  */
 void
-rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
+rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
+			struct ieee80211_hdr *hdr,
 			struct ieee80211_tx_info *tx_info,
 			struct rtl8xxxu_txdesc32 *tx_desc32, bool sgi,
 			bool short_preamble, bool ampdu_enable, u32 rts_rate,
@@ -5545,7 +5550,8 @@ rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
  * on 8188eu devices so far.
  */
 void
-rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
+rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
+			struct ieee80211_hdr *hdr,
 			struct ieee80211_tx_info *tx_info,
 			struct rtl8xxxu_txdesc32 *tx_desc, bool sgi,
 			bool short_preamble, bool ampdu_enable, u32 rts_rate,
@@ -5752,8 +5758,8 @@ static void rtl8xxxu_tx(struct ieee80211_hw *hw,
 	else
 		rts_rate = 0;
 
-	priv->fops->fill_txdesc(hw, hdr, tx_info, tx_desc, sgi, short_preamble,
-				ampdu_enable, rts_rate, macid);
+	priv->fops->fill_txdesc(hw, sta, hdr, tx_info, tx_desc, sgi,
+				short_preamble, ampdu_enable, rts_rate, macid);
 
 	if (rtl8xxxu_tx_report_claim(priv, skb))
 		tx_desc->txdw2 |= cpu_to_le32(TXDESC32_ACK_REPORT);
@@ -7347,7 +7353,6 @@ static void rtl8xxxu_refresh_rate_mask(struct rtl8xxxu_priv *priv,
 	u8 txbw_40mhz;
 	u8 snr, snr_thresh_high, snr_thresh_low;
 	u8 go_up_gap = 5;
-	u8 macid = rtl8xxxu_get_macid(priv, sta);
 
 	rssi_level = sta_info->rssi_level;
 	snr = rtl8xxxu_signal_to_snr(signal);
@@ -7465,7 +7470,8 @@ static void rtl8xxxu_refresh_rate_mask(struct rtl8xxxu_priv *priv,
 		}
 
 		sta_info->rssi_level = rssi_level;
-		priv->fops->update_rate_mask(priv, rate_bitmap, ratr_idx, sgi, txbw_40mhz, macid);
+		priv->fops->update_rate_mask(priv, sta, rate_bitmap, ratr_idx,
+					     sgi, txbw_40mhz);
 	}
 }
 
@@ -7563,8 +7569,7 @@ static void rtl8xxxu_ra_iter(void *data, struct ieee80211_sta *sta)
 	struct rtl8xxxu_priv *priv = data;
 	int signal = -ewma_rssi_read(&sta_info->avg_rssi);
 
-	priv->fops->report_rssi(priv, rtl8xxxu_get_macid(priv, sta),
-				rtl8xxxu_signal_to_snr(signal));
+	priv->fops->report_rssi(priv, sta, rtl8xxxu_signal_to_snr(signal));
 	rtl8xxxu_refresh_rate_mask(priv, signal, sta, false);
 }
 
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index 5e228e505636..88e2c85bcecd 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1994,16 +1994,18 @@ struct rtl8xxxu_fileops {
 	void (*set_tx_power) (struct rtl8xxxu_priv *priv, int channel,
 			      bool ht40);
 	void (*update_rate_mask) (struct rtl8xxxu_priv *priv,
-				  u32 ramask, u8 rateid, int sgi, int txbw_40mhz,
-				  u8 macid);
+				  struct ieee80211_sta *sta, u32 ramask,
+				  u8 rateid, int sgi, int txbw_40mhz);
 	void (*report_connect) (struct rtl8xxxu_priv *priv,
 				u8 macid, u8 role, bool connect);
-	void (*report_rssi) (struct rtl8xxxu_priv *priv, u8 macid, u8 rssi);
-	void (*fill_txdesc) (struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
-			     struct ieee80211_tx_info *tx_info,
-			     struct rtl8xxxu_txdesc32 *tx_desc, bool sgi,
-			     bool short_preamble, bool ampdu_enable,
-			     u32 rts_rate, u8 macid);
+	void (*report_rssi)(struct rtl8xxxu_priv *priv,
+			    struct ieee80211_sta *sta, u8 rssi);
+	void (*fill_txdesc)(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
+			    struct ieee80211_hdr *hdr,
+			    struct ieee80211_tx_info *tx_info,
+			    struct rtl8xxxu_txdesc32 *tx_desc, bool sgi,
+			    bool short_preamble, bool ampdu_enable,
+			    u32 rts_rate, u8 macid);
 	void (*set_crystal_cap) (struct rtl8xxxu_priv *priv, u8 crystal_cap);
 	s8 (*cck_rssi) (struct rtl8xxxu_priv *priv, struct rtl8723au_phy_stats *phy_stats);
 	int (*led_classdev_brightness_set) (struct led_classdev *led_cdev,
@@ -2120,15 +2122,19 @@ void rtl8xxxu_gen2_config_channel(struct ieee80211_hw *hw);
 void rtl8xxxu_gen1_usb_quirks(struct rtl8xxxu_priv *priv);
 void rtl8xxxu_gen2_usb_quirks(struct rtl8xxxu_priv *priv);
 void rtl8xxxu_update_rate_mask(struct rtl8xxxu_priv *priv,
-			       u32 ramask, u8 rateid, int sgi, int txbw_40mhz, u8 macid);
+			       struct ieee80211_sta *sta, u32 ramask, u8 rateid,
+			       int sgi, int txbw_40mhz);
 void rtl8xxxu_gen2_update_rate_mask(struct rtl8xxxu_priv *priv,
-				    u32 ramask, u8 rateid, int sgi, int txbw_40mhz, u8 macid);
+				    struct ieee80211_sta *sta, u32 ramask,
+				    u8 rateid, int sgi, int txbw_40mhz);
 void rtl8xxxu_gen1_report_connect(struct rtl8xxxu_priv *priv,
 				  u8 macid, u8 role, bool connect);
 void rtl8xxxu_gen2_report_connect(struct rtl8xxxu_priv *priv,
 				  u8 macid, u8 role, bool connect);
-void rtl8xxxu_gen1_report_rssi(struct rtl8xxxu_priv *priv, u8 macid, u8 rssi);
-void rtl8xxxu_gen2_report_rssi(struct rtl8xxxu_priv *priv, u8 macid, u8 rssi);
+void rtl8xxxu_gen1_report_rssi(struct rtl8xxxu_priv *priv,
+			       struct ieee80211_sta *sta, u8 rssi);
+void rtl8xxxu_gen2_report_rssi(struct rtl8xxxu_priv *priv,
+			       struct ieee80211_sta *sta, u8 rssi);
 void rtl8xxxu_gen1_init_aggregation(struct rtl8xxxu_priv *priv);
 void rtl8xxxu_gen1_enable_rf(struct rtl8xxxu_priv *priv);
 void rtl8xxxu_gen1_disable_rf(struct rtl8xxxu_priv *priv);
@@ -2151,17 +2157,20 @@ bool rtl8xxxu_simularity_compare(struct rtl8xxxu_priv *priv,
 				 int result[][8], int c1, int c2);
 bool rtl8xxxu_gen2_simularity_compare(struct rtl8xxxu_priv *priv,
 				      int result[][8], int c1, int c2);
-void rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
+void rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
+			     struct ieee80211_hdr *hdr,
 			     struct ieee80211_tx_info *tx_info,
 			     struct rtl8xxxu_txdesc32 *tx_desc, bool sgi,
 			     bool short_preamble, bool ampdu_enable,
 			     u32 rts_rate, u8 macid);
-void rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
+void rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
+			     struct ieee80211_hdr *hdr,
 			     struct ieee80211_tx_info *tx_info,
 			     struct rtl8xxxu_txdesc32 *tx_desc32, bool sgi,
 			     bool short_preamble, bool ampdu_enable,
 			     u32 rts_rate, u8 macid);
-void rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
+void rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
+			     struct ieee80211_hdr *hdr,
 			     struct ieee80211_tx_info *tx_info,
 			     struct rtl8xxxu_txdesc32 *tx_desc32, bool sgi,
 			     bool short_preamble, bool ampdu_enable,
-- 
2.56.0

