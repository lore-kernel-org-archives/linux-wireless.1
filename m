Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919140;
	b=v2mqiJ9UMjw3vpHByIC+DnnDCy0mH5W2MT9a3qPfmoQMrrc9kks2+ir127bCeKyveZnu
	 UvEptbd9NOLfgOEFUY/YaVV7iufTEgOnJ0PbjEueLsf06SyRgNStUo6PgRL76kKZ/3J3c
	 1RBfItznqjZmcDvdqPUKsF3Fi5gtazxshJuscRf3TTAEmJSOw/wrbkjxYj2ATNu6NcWh/
	 /WxVNQ5qAYGl3QkML1nR8X7uQzvuG/NCdi71ML/3nzDyvZMe82yW41HnOp/scrZHUKWuT
	 YYLYSfcG68JVE8GkDehjL1eTjfCPy8l3HkY7jlqSA+7Gwr49FgzU7NRJnxw/SaBDWJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dlUnOzXnIoyg22ec6XdFEWkCgjXBw3y+WBe31aTzNkA=;
	b=LFQlWnlTpQd2mkERrFJ8mVD3rH/idD6ZJlOd25K6Y1hBjwlR9c9lXrXhGzzTTQTpRFTP
	 7o2sYUY4mCPYT5sqdqr6ZK3d8nYeDpInSnaCnRMSEiiiTWYAjLRT6T2uDrdHfPGmBR0t4
	 iOiBwFcMRvgI3cosBdd+xzd9c6qosmQGmP4kTrUYTjRlp5Pi3uNvmFhUED7y17KktljiS
	 oStxaFaIah3SqEnzG6bc1WYN/cBvO/pY4kPFfU087OKU5DYaiVf4q3C26U5+rUzfUZVgY
	 rWJ6weXXe6BDmMAFh8c1s7u7y2DRBeU4xzJHRk+szNNl7BpN8ofCuXzzXU+bicBqGUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtHg8gCg;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20494606A339
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20494606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtHg8gCg
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so10931185e9.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919138; x=1797523938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlUnOzXnIoyg22ec6XdFEWkCgjXBw3y+WBe31aTzNkA=;
        b=xtHg8gCgHQk8JS4BlOkAd03snb6zpPRQi1CKcbC1qGHxcM+8JfuF4WsyNN3kOGtIK+
         m+rrff3RxpXow7pXlX2xK0IVynq/1PgtZN4qV+Hc5oHNrV+TI6ZxC0uuo2OvGf8HO8ry
         hhxdjELMalt8NPDhD5Mxwjcl79SHUAtAKbzgH7qAL1p9VvZyGqbEUvDpjJ9ZxKCttqW9
         oUBb46ihXjr+Ru/SwzLNgZdZcd+Zy2it+/cRbEHofSNBJU3WMNI+Fo6Xz590sI015hCD
         1GRmYObyjD8eRrdUzpsaRg9MpiyW2gcgVe30+2Pyfj7neFzEkVWt7F3OgFoXdhgmf69B
         gFQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919138; x=1797523938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dlUnOzXnIoyg22ec6XdFEWkCgjXBw3y+WBe31aTzNkA=;
        b=ond8MITvoNEsLqmPBKdW1Cy4HmA8lStoXkGtk4c56bGaxU7dC/PEdCLMG93jQtVOAh
         tmdy+IW3c2h7cKm3a75vUwuBPXEwbw37FnUIsDgjFeXE3mTGvro++3/ZMh6uDbIfXg1O
         853UXgKrqQb9xVPMEEFNR4B1AAuWWl4Ma+jk1ZfDfYJDyu6yPgvdbB7N4dL08Qw873aP
         OFHuLEQwmgW+epW9PAXDrOzFANoITuKlafAikdlNugbf4dydP9c6Uqs542zEjDFoUyh9
         SaMlbWGhNXbA4lS9JbEdkBO+dgjvECNzCnlvn7CS79oxFTvl8WQr+8LDdgR+ZyXLXq6Y
         HcnQ==
X-Forwarded-Encrypted: i=1; AL+hErF7zXadRxL6xCRzWtxwWfd9Wt13aIRSRpJdGztB5jMWey2KFEvTYHfZTuLCy9xcvPNVgW14pAwVU0xlRaFb1A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+gVHO9M/hzoVL5S3aPBwjWvs9sRl5Cdto50A9Zm1VeeErj9Wmf
	XzcPWnVsXi4+Pae5KuXD32XWMhVWOKLHdsNvDVU8TPu1j+TSpnV2uodR
X-Gm-Gg: AZFdTZddAd0Z9c5iPxqO44/OuUxWZ0kPhmLw0olo37hL32y9tK+J+DwhLA7TNNWO4I+
	QWDXFWfhza/hJaRLg4JHICs9SemUh5iAZ0rWkQgqKx1BPy+BgzZBHzAfa0sLjB8RZhdNLm/Ugx6
	AFludtCGOSHWFcfg8Q0i+I3EzVTLdSYL1wQJHNSEjoeGNwR5lUbrrBbHd9qo7IYjVwbVMCIwmih
	lV1Ebl/ScmvoU0HJLpk1NQEL6WbXesPwXyuGVg7vPLyLWVtmQ33yQ8wf0N/tGcfmRS7r1RGosgv
	Ucrbg/2xU+VpLkb2gWOiWKmVJn2+lk7kLcoC1I5Aw6DqKxMhxv8X28Huk3OcnLJ25f49LINLLqG
	TNHRJTVgPzORr8m5PBkyE7pEvgUMf7txhX+cohPTnK0cscdxTdXYzOie2ncyGNBYYcPKS+EjE/L
	rGC3P3vzfWr1AS8KuYnX2VMdqJlIj25N8ADdYsGR1PeJo8OxIKkyvmuc5Di4B6pdmVvY4w8/cpO
	/6ieEMMZHS2nmOW+6tbvtCgSTvocFTEB9E2+BGMtFuol+HKUK4FaxYR2zaGCHob0a4BG4Yaogpb
	qSWctnUrw1dGhzL/BqMY0np7wwongV5+qkCFPnTKlc3NiEIXwMCBTMho
X-Received: by 2002:a05:600c:8b56:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bc19d5a3d8mr55146115e9.4.1796919138394;
        Thu, 10 Dec 2026 08:12:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b7508sm59461645e9.8.2026.12.10.08.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:17 -0800 (PST)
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
Subject: [PATCH rtw-next v5 2/9] wifi: rtl8xxxu: pass the station to the rate and TX descriptor hooks
Date: Thu, 10 Dec 2026 17:12:07 +0100
Message-ID: <20261210161214.3325378-3-mehmet.fide@gmail.com>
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
---

Notes:
    v5: new, so that ra_info can live in struct rtl8xxxu_sta_info

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c |  5 ++-
 drivers/net/wireless/realtek/rtl8xxxu/core.c  | 37 ++++++++++---------
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  | 29 ++++++++++-----
 3 files changed, 42 insertions(+), 29 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index d6f50e72d2ce..13a140f7814c 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1779,7 +1779,7 @@ static void rtl8188e_arfb_refresh(struct rtl8xxxu_ra_info *ra)
 static void
 rtl8188e_update_rate_mask(struct rtl8xxxu_priv *priv,
 			  u32 ramask, u8 rateid, int sgi, int txbw_40mhz,
-			  u8 macid)
+			  struct ieee80211_sta *sta)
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
index b332d28119de..d1a7a7046eb7 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -4544,7 +4544,7 @@ static void rtl8xxxu_sw_scan_complete(struct ieee80211_hw *hw,
 
 void rtl8xxxu_update_rate_mask(struct rtl8xxxu_priv *priv,
 			       u32 ramask, u8 rateid, int sgi, int txbw_40mhz,
-			       u8 macid)
+			       struct ieee80211_sta *sta)
 {
 	struct h2c_cmd h2c;
 
@@ -4564,9 +4564,10 @@ void rtl8xxxu_update_rate_mask(struct rtl8xxxu_priv *priv,
 }
 
 void rtl8xxxu_gen2_update_rate_mask(struct rtl8xxxu_priv *priv,
-				    u32 ramask, u8 rateid, int sgi, int txbw_40mhz,
-				    u8 macid)
+				    u32 ramask, u8 rateid, int sgi,
+				    int txbw_40mhz, struct ieee80211_sta *sta)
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
 
@@ -4892,7 +4897,7 @@ rtl8xxxu_bss_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	struct rtl8xxxu_sta_info *sta_info;
 	struct ieee80211_sta *sta;
 	struct rtl8xxxu_ra_report *rarpt;
-	u8 val8, macid;
+	u8 val8;
 	u32 val32;
 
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
@@ -4944,7 +4947,8 @@ rtl8xxxu_bss_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 			rtl8xxxu_update_ra_report(rarpt, highest_rate, sgi, bw);
 
 			priv->fops->update_rate_mask(priv, ramask, 0, sgi,
-						     bw == RATE_INFO_BW_40, macid);
+						     bw == RATE_INFO_BW_40,
+						     sta);
 
 			rtl8xxxu_write8(priv, REG_BCN_MAX_ERR, 0xff);
 
@@ -5383,7 +5387,7 @@ rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 			struct ieee80211_tx_info *tx_info,
 			struct rtl8xxxu_txdesc32 *tx_desc, bool sgi,
 			bool short_preamble, bool ampdu_enable, u32 rts_rate,
-			u8 macid)
+			u8 macid, struct ieee80211_sta *sta)
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
@@ -5477,7 +5481,7 @@ rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 			struct ieee80211_tx_info *tx_info,
 			struct rtl8xxxu_txdesc32 *tx_desc32, bool sgi,
 			bool short_preamble, bool ampdu_enable, u32 rts_rate,
-			u8 macid)
+			u8 macid, struct ieee80211_sta *sta)
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
@@ -5549,7 +5553,7 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 			struct ieee80211_tx_info *tx_info,
 			struct rtl8xxxu_txdesc32 *tx_desc, bool sgi,
 			bool short_preamble, bool ampdu_enable, u32 rts_rate,
-			u8 macid)
+			u8 macid, struct ieee80211_sta *sta)
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
@@ -5753,7 +5757,7 @@ static void rtl8xxxu_tx(struct ieee80211_hw *hw,
 		rts_rate = 0;
 
 	priv->fops->fill_txdesc(hw, hdr, tx_info, tx_desc, sgi, short_preamble,
-				ampdu_enable, rts_rate, macid);
+				ampdu_enable, rts_rate, macid, sta);
 
 	if (rtl8xxxu_tx_report_claim(priv, skb))
 		tx_desc->txdw2 |= cpu_to_le32(TXDESC32_ACK_REPORT);
@@ -7347,7 +7351,6 @@ static void rtl8xxxu_refresh_rate_mask(struct rtl8xxxu_priv *priv,
 	u8 txbw_40mhz;
 	u8 snr, snr_thresh_high, snr_thresh_low;
 	u8 go_up_gap = 5;
-	u8 macid = rtl8xxxu_get_macid(priv, sta);
 
 	rssi_level = sta_info->rssi_level;
 	snr = rtl8xxxu_signal_to_snr(signal);
@@ -7465,7 +7468,8 @@ static void rtl8xxxu_refresh_rate_mask(struct rtl8xxxu_priv *priv,
 		}
 
 		sta_info->rssi_level = rssi_level;
-		priv->fops->update_rate_mask(priv, rate_bitmap, ratr_idx, sgi, txbw_40mhz, macid);
+		priv->fops->update_rate_mask(priv, rate_bitmap, ratr_idx, sgi,
+					     txbw_40mhz, sta);
 	}
 }
 
@@ -7563,8 +7567,7 @@ static void rtl8xxxu_ra_iter(void *data, struct ieee80211_sta *sta)
 	struct rtl8xxxu_priv *priv = data;
 	int signal = -ewma_rssi_read(&sta_info->avg_rssi);
 
-	priv->fops->report_rssi(priv, rtl8xxxu_get_macid(priv, sta),
-				rtl8xxxu_signal_to_snr(signal));
+	priv->fops->report_rssi(priv, sta, rtl8xxxu_signal_to_snr(signal));
 	rtl8xxxu_refresh_rate_mask(priv, signal, sta, false);
 }
 
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index 5e228e505636..dcfa22b0475c 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1995,15 +1995,17 @@ struct rtl8xxxu_fileops {
 			      bool ht40);
 	void (*update_rate_mask) (struct rtl8xxxu_priv *priv,
 				  u32 ramask, u8 rateid, int sgi, int txbw_40mhz,
-				  u8 macid);
+				  struct ieee80211_sta *sta);
 	void (*report_connect) (struct rtl8xxxu_priv *priv,
 				u8 macid, u8 role, bool connect);
-	void (*report_rssi) (struct rtl8xxxu_priv *priv, u8 macid, u8 rssi);
+	void (*report_rssi)(struct rtl8xxxu_priv *priv,
+			    struct ieee80211_sta *sta, u8 rssi);
 	void (*fill_txdesc) (struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 			     struct ieee80211_tx_info *tx_info,
 			     struct rtl8xxxu_txdesc32 *tx_desc, bool sgi,
 			     bool short_preamble, bool ampdu_enable,
-			     u32 rts_rate, u8 macid);
+			     u32 rts_rate, u8 macid,
+			     struct ieee80211_sta *sta);
 	void (*set_crystal_cap) (struct rtl8xxxu_priv *priv, u8 crystal_cap);
 	s8 (*cck_rssi) (struct rtl8xxxu_priv *priv, struct rtl8723au_phy_stats *phy_stats);
 	int (*led_classdev_brightness_set) (struct led_classdev *led_cdev,
@@ -2120,15 +2122,19 @@ void rtl8xxxu_gen2_config_channel(struct ieee80211_hw *hw);
 void rtl8xxxu_gen1_usb_quirks(struct rtl8xxxu_priv *priv);
 void rtl8xxxu_gen2_usb_quirks(struct rtl8xxxu_priv *priv);
 void rtl8xxxu_update_rate_mask(struct rtl8xxxu_priv *priv,
-			       u32 ramask, u8 rateid, int sgi, int txbw_40mhz, u8 macid);
+			       u32 ramask, u8 rateid, int sgi, int txbw_40mhz,
+			       struct ieee80211_sta *sta);
 void rtl8xxxu_gen2_update_rate_mask(struct rtl8xxxu_priv *priv,
-				    u32 ramask, u8 rateid, int sgi, int txbw_40mhz, u8 macid);
+				    u32 ramask, u8 rateid, int sgi,
+				    int txbw_40mhz, struct ieee80211_sta *sta);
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
@@ -2155,17 +2161,20 @@ void rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 			     struct ieee80211_tx_info *tx_info,
 			     struct rtl8xxxu_txdesc32 *tx_desc, bool sgi,
 			     bool short_preamble, bool ampdu_enable,
-			     u32 rts_rate, u8 macid);
+			     u32 rts_rate, u8 macid,
+			     struct ieee80211_sta *sta);
 void rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 			     struct ieee80211_tx_info *tx_info,
 			     struct rtl8xxxu_txdesc32 *tx_desc32, bool sgi,
 			     bool short_preamble, bool ampdu_enable,
-			     u32 rts_rate, u8 macid);
+			     u32 rts_rate, u8 macid,
+			     struct ieee80211_sta *sta);
 void rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 			     struct ieee80211_tx_info *tx_info,
 			     struct rtl8xxxu_txdesc32 *tx_desc32, bool sgi,
 			     bool short_preamble, bool ampdu_enable,
-			     u32 rts_rate, u8 macid);
+			     u32 rts_rate, u8 macid,
+			     struct ieee80211_sta *sta);
 void rtl8723bu_set_ps_tdma(struct rtl8xxxu_priv *priv,
 			   u8 arg1, u8 arg2, u8 arg3, u8 arg4, u8 arg5);
 void rtl8723bu_phy_init_antenna_selection(struct rtl8xxxu_priv *priv);
-- 
2.56.0

