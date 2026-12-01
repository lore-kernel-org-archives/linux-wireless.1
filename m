Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117675;
	b=4UMxl04eGaf/IfDN2PQchqR5ISRwBEYxDJ+m6rqc8y7KHotB5bt8EpxsasqQHgvhvpaV
	 S86zJcmcPedtge4a/RwTHIm/o09dyxEFLP2T6lEQFQCvS6GFKzSTYdLGDlTJaZFLlKOPV
	 QHbBP0OZiG7kg/J3JS5e6uKpJU14B5ghMtONzLGlu9bI+/pY0YRAIqC+8MyQdzfufsdKz
	 6FlVwC8+tLA3GdoqIdmHu/unNyYWT4e7LArOplCQqTHdN0ng/YFBjzbnZMmlcOdDj4txh
	 fcFnUeCUS+f2MlLcTYnlTJsdheyOmFjR0nAVzfOUGVgyiIB0xFwzQ8zFuFb+IsRHy1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PgFjBSf4WHeCGwEBmPCSOOA97a9X7Uy+QU485Hw8QDc=;
	b=vzWQCD3uho2/ITQ9LEVMSoAI9KdzOq6spyh8CAnqPIVLMIbo37HkQN011HOrif6hx0Fi
	 3P/7IauBhBn+QIv1KY3JKvxYkzX9gpK2rZpKxDHcFpqSuEHzTjOOxVbnOwWfb2FMZ28vn
	 8JofuYIgdUwJM8Rmuu0A8vNiymam3WUmHXfBJEqS3MxRd47xJLivWsUUxVqqka/KHCETB
	 eb1dUJo5kRD60w4Sp4OYuZCE/CPA6wrau36ghC8wikOGN2NK2anIzKOCjmlACgrITj/Nh
	 AsJSdyaFz4kAIuVg38T64cN+Lu3Kf7wxbbYkx3zhfkHH3SkAObUxkT909/v9Mp1zQrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0lplzkSp;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EEF606A32C
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5EEF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0lplzkSp
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so76807675e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117673; x=1796722473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PgFjBSf4WHeCGwEBmPCSOOA97a9X7Uy+QU485Hw8QDc=;
        b=0lplzkSpesoh3e2m7lW3m4vI5WPJlohXO99wZloCFMLeE3VyaVT6lZTvhAhGSoXRGd
         PCI461W8sxAZMR2v4HLSdeltudYONmOG6hEP/z6Yl/750aw3lvGwunXQU0SVX+OFvXGJ
         w22i1hjLufuvtVR/P3a1pRZSp0Z1AutBNBHU3saBEzOunfw62ttTKZLt9m1yygdT4+uI
         oytEbATXEZHYD7dwq9ujkvjnnyJcJzC5TccNLZ+ZDl/DOZBMabhvYgmkzEsQlnXO7YDA
         qa6nawG+C4g8mpngEJ8luJxLBAs6xsDPLixizXxxpeyU6PkLXif5FO6fdsgeTTvjEcE5
         U+Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117673; x=1796722473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PgFjBSf4WHeCGwEBmPCSOOA97a9X7Uy+QU485Hw8QDc=;
        b=F9KNt8oYNvdoQPA9P+1izCNpqzBbe7Lai4mJ1aSK1mu8Dcgrmn+TmUWWIWFnBG4hpp
         Cjth7gyzhXLd5/2eDShsaUX/1V2JHtZBiDIvirulC1JjblZo9siFAuzGJpvMnSL5e82P
         KNjYDsQx1GahfpkOoBeyFP9sNuqKqX6yC5miIGgxu5K3Hi3mGBa6YlxOagx8gxd6SDzN
         fUertGYhPmfFavz/doujRhd6pTNid80iVWolKfvDSxfJRthoZpge/UAnxXnC7bll5xb7
         PeVwqLiYLhhmuPYDRlO6q+BuUBzEsxiWxOtthCiBh03Tv4kdYRCGawWhB7npfPBBjy2U
         CBsw==
X-Forwarded-Encrypted: i=1; AL+hErHi4oWJ1xhi1FqkArlg+Gi6HGOcZC052OuCz93R88wsdnZ6NfRpUgGvb8zoPTcxEnFgOQjnPpKtQIl+SqArlg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/TPCl/q4+nEXhDyPlWmSBEB1NxdotBfu2IblqmBlCGGeGFhfZY
	C4VBSMTEuiLoN2sU/xeafM2OjVvUyaX0k1osyYNlAoIxmXuMlGKltX8r
X-Gm-Gg: AZFdTZfKcu+MOFlmLaEdyQ1JmNeiGVoGYJQAxX1Cwd7vhKJqeA3xyyI5DBhfQn1OnYN
	9SEGIWdQcXGOtOWSeFD/Kq1E8NMOxHKYwoguq8gul67m1P5KOgIquDZzrr6KLIa216bED92Cnyk
	O0xPC9K9oSrsJGjF9oZOorJCapKrK3vhLeEMhzhSZ5SAGKEOm/RStuFxHyRTJ0MaWB0W29rj3d7
	Y2eH2wXkoxgJF86tyqYh2gS2rozX/QG0pRQWAgiPg4UuXoMl2atWuRv4EssdPHRlQTYYiNECsGB
	Ucaj9sosVjUTeWs9T3/IsRKRSp7xfgY23gte57ZgxwEDeuMxN82ChXwpgrDJl2y2dDXJuMnCynW
	PQ+XInPzxbiN10CeFeRWtJTWVxXneh+8A8Drf/Ov77q9Xyt3JnV/MAJ6dQ7BBXzltVvzH+l4VLz
	kGflTAo5tccFv05pUPX7m/tR4n4pENo7jdZFQNBdnSegiyZHmbFPBjWJKcuoKzR5MctNkvBoSVv
	L1TbyPcLb1MpnsbZMbtjsb74/BOQEzIbfgKER1bEzZpseX2lYQQ6QuhG0ZZB635u6UXEkx0tU0B
	zZVI5jCsOacIzzZTbG3kiXWJfS8KWAIDADk=
X-Received: by 2002:a05:600c:1d8c:b0:4a1:c5eb:b445 with SMTP id 5b1f17b1804b1-4bb88820436mr741623325e9.35.1796117673145;
        Tue, 01 Dec 2026 01:34:33 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm685926545e9.0.2026.12.01.01.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:34:32 -0800 (PST)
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
Subject: [PATCH rtw-next 1/2] wifi: rtl8xxxu: keep the A-MPDU session state per station
Date: Tue,  1 Dec 2026 10:34:29 +0100
Message-ID: <20261201093430.1771546-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201093430.1771546-1-mehmet.fide@gmail.com>
References: <20261201093430.1771546-1-mehmet.fide@gmail.com>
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

rtl8xxxu keeps the TX block ack state per TID for the whole device,
which was enough while it supported station mode only. In AP mode only
the first station that sends on a TID gets a block ack session, and
the frames to every other station still get AGG_ENABLE, as the TID is
marked operational for the device.

Keep the started sessions in rtl8xxxu_sta_info, and aggregate a frame
when mac80211 marks it with IEEE80211_TX_CTL_AMPDU.

With an RTL8188EU AP (AP mode patches for it applied, initial gain set
to 0x2e) and nine stations downloading at once, two stations got 14
and 33 Mbit/s and the other seven 0.05 to 1.2 Mbit/s. With this change
each station got 1 to 9 Mbit/s, 35 Mbit/s in total.

Fixes: b468481c9ad3 ("wifi: rtl8xxxu: Declare AP mode support for 8188f")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c  | 24 ++++++++-----------
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  |  3 +--
 2 files changed, 11 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index f10397294a5c..e578b0aba0ac 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -5385,8 +5385,6 @@ rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
-	u8 *qc = ieee80211_get_qos_ctl(hdr);
-	u8 tid = qc[0] & IEEE80211_QOS_CTL_TID_MASK;
 	u32 rate = 0;
 	u16 seq_number;
 	int retries;
@@ -5409,7 +5407,7 @@ rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 
 	tx_desc->txdw3 = cpu_to_le32((u32)seq_number << TXDESC32_SEQ_SHIFT);
 
-	if (ampdu_enable && test_bit(tid, priv->tid_tx_operational))
+	if (ampdu_enable && (tx_info->flags & IEEE80211_TX_CTL_AMPDU))
 		tx_desc->txdw1 |= cpu_to_le32(TXDESC32_AGG_ENABLE);
 	else
 		tx_desc->txdw1 |= cpu_to_le32(TXDESC32_AGG_BREAK);
@@ -5482,8 +5480,6 @@ rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
 	struct rtl8xxxu_txdesc40 *tx_desc40;
-	u8 *qc = ieee80211_get_qos_ctl(hdr);
-	u8 tid = qc[0] & IEEE80211_QOS_CTL_TID_MASK;
 	u32 rate = 0;
 	u16 seq_number;
 
@@ -5505,7 +5501,7 @@ rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 
 	tx_desc40->txdw9 = cpu_to_le32((u32)seq_number << TXDESC40_SEQ_SHIFT);
 
-	if (ampdu_enable && test_bit(tid, priv->tid_tx_operational))
+	if (ampdu_enable && (tx_info->flags & IEEE80211_TX_CTL_AMPDU))
 		tx_desc40->txdw2 |= cpu_to_le32(TXDESC40_AGG_ENABLE);
 	else
 		tx_desc40->txdw2 |= cpu_to_le32(TXDESC40_AGG_BREAK);
@@ -5556,8 +5552,6 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
 	struct rtl8xxxu_ra_info *ra = &priv->ra_info;
-	u8 *qc = ieee80211_get_qos_ctl(hdr);
-	u8 tid = qc[0] & IEEE80211_QOS_CTL_TID_MASK;
 	u32 rate = 0;
 	u16 seq_number;
 
@@ -5578,7 +5572,7 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 
 	tx_desc->txdw3 = cpu_to_le32((u32)seq_number << TXDESC32_SEQ_SHIFT);
 
-	if (ampdu_enable && test_bit(tid, priv->tid_tx_operational))
+	if (ampdu_enable && (tx_info->flags & IEEE80211_TX_CTL_AMPDU))
 		tx_desc->txdw2 |= cpu_to_le32(TXDESC40_AGG_ENABLE);
 	else
 		tx_desc->txdw2 |= cpu_to_le32(TXDESC40_AGG_BREAK);
@@ -5718,6 +5712,8 @@ static void rtl8xxxu_tx(struct ieee80211_hw *hw,
 	ampdu_enable = false;
 	if (ieee80211_is_data_qos(hdr->frame_control) && sta) {
 		if (sta->deflink.ht_cap.ht_supported) {
+			struct rtl8xxxu_sta_info *sta_info =
+				(struct rtl8xxxu_sta_info *)sta->drv_priv;
 			u32 ampdu, val32;
 			u8 *qc = ieee80211_get_qos_ctl(hdr);
 			u8 tid = qc[0] & IEEE80211_QOS_CTL_TID_MASK;
@@ -5728,10 +5724,10 @@ static void rtl8xxxu_tx(struct ieee80211_hw *hw,
 
 			ampdu_enable = true;
 
-			if (!test_bit(tid, priv->tx_aggr_started) &&
+			if (!test_bit(tid, sta_info->tx_aggr_started) &&
 			    !(skb->protocol == cpu_to_be16(ETH_P_PAE)))
 				if (!ieee80211_start_tx_ba_session(sta, tid, 0))
-					set_bit(tid, priv->tx_aggr_started);
+					set_bit(tid, sta_info->tx_aggr_started);
 		}
 	}
 
@@ -7280,6 +7276,8 @@ rtl8xxxu_ampdu_action(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	struct device *dev = &priv->udev->dev;
 	u8 ampdu_factor, ampdu_density;
 	struct ieee80211_sta *sta = params->sta;
+	struct rtl8xxxu_sta_info *sta_info =
+		(struct rtl8xxxu_sta_info *)sta->drv_priv;
 	u16 tid = params->tid;
 	enum ieee80211_ampdu_mlme_action action = params->action;
 
@@ -7300,13 +7298,11 @@ rtl8xxxu_ampdu_action(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		dev_dbg(dev, "%s: IEEE80211_AMPDU_TX_STOP\n", __func__);
 		rtl8xxxu_set_ampdu_factor(priv, 0);
 		rtl8xxxu_set_ampdu_min_space(priv, 0);
-		clear_bit(tid, priv->tx_aggr_started);
-		clear_bit(tid, priv->tid_tx_operational);
+		clear_bit(tid, sta_info->tx_aggr_started);
 		ieee80211_stop_tx_ba_cb_irqsafe(vif, sta->addr, tid);
 		break;
 	case IEEE80211_AMPDU_TX_OPERATIONAL:
 		dev_dbg(dev, "%s: IEEE80211_AMPDU_TX_OPERATIONAL\n", __func__);
-		set_bit(tid, priv->tid_tx_operational);
 		break;
 	case IEEE80211_AMPDU_RX_START:
 		dev_dbg(dev, "%s: IEEE80211_AMPDU_RX_START\n", __func__);
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index 39bf35cbab2f..293cd5dfee84 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1917,8 +1917,6 @@ struct rtl8xxxu_priv {
 	u8 pi_enabled:1;
 	u8 no_pape:1;
 	u8 int_buf[USB_INTR_CONTENT_LENGTH];
-	DECLARE_BITMAP(tx_aggr_started, IEEE80211_NUM_TIDS);
-	DECLARE_BITMAP(tid_tx_operational, IEEE80211_NUM_TIDS);
 
 	struct ieee80211_vif *vifs[2];
 	struct delayed_work ra_watchdog;
@@ -1946,6 +1944,7 @@ struct rtl8xxxu_sta_info {
 	u8 macid;
 	struct ewma_rssi avg_rssi;
 	u8 rssi_level;
+	DECLARE_BITMAP(tx_aggr_started, IEEE80211_NUM_TIDS);
 };
 
 struct rtl8xxxu_vif {
-- 
2.56.0

