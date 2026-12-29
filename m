Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551703;
	b=j1K+bxhMc4RTgrvTxiPla/PL5C5PDoLtyefZlb1ePL/5Pkt2isd+hoBuJZ6j4fCsWuNu
	 FGwJXDB7L48PJKXtVv12IO1FVH4ezBw9ywbB6QQnK+6QtxnVLRQ1DAhSnk39/z6awv0bb
	 exveDviETEJggp1wv2mDaBlSz0SZrQMd64ljQ2XNCnbOg+wBGMZcgi1fXkuigF0Hs0Kkn
	 s7ZXXanMtzEKyg2A16DhqLq70wAwCT7kRHS9MwhDPqIDdfcF9e+4juLBvkARSpU/xOG1j
	 4Qp/d2s8JeuZt9q8QxAyRugWypwwxl6d9rrcVNOxDK+L/3c+vT4lTa4MZTjMWMEgukg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FbnjLK+9QbUs3WHo7M0seens4S8dbaHc2O+3TUo/S6Y=;
	b=Cb2cHuP2fqmWSZX/ybtCy8wZ/spSEs/bUrWNDLHqk/Y/hnwDQfBM2g6gmxp3V7zvFzsW
	 lxugydMij60cNnEgrinfHO9kdvGRNMCNtaSZcg8C0XB4k3nWcEzZQvmzELDG2F5U2iuHb
	 eI/Tk0BE9KT1thZVuqHu7hXCh+CdHaQIRjRQ6bhyNy/0ktOKBzSLGQH7UWwYDHX844U2N
	 JzSoTsfWe9O2NRxeiMYkToAiJpZaNy4z+GJDi07WDa9W6WI/Lqllow9QpuagRk6o8XdaW
	 cl5L7pMosPZOU1WxH6gg7Gcw+1cWix8NldmD4gC9VGhYSll2NQK6iQBl8N+xinOmclw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3Lr0MUP;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EA2606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 13:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75EA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3Lr0MUP
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f738ca2c22so37276095ad.2
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551702; x=1799156502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FbnjLK+9QbUs3WHo7M0seens4S8dbaHc2O+3TUo/S6Y=;
        b=H3Lr0MUPa1TpObzvw+Prl54C1X+/LhwHdAwO2dpeE+j/YW4RdDr6HPd+2D/ABCQzal
         x1+BY7akE5Mqt3jUiSrBNqgayqHJNJveCwGWicSFtsLH1c74VYyju9vRpMKSwb38ifYg
         NAJuvVuDL5bqwOBEf8EO4n5d1nCgl8yjDkHQIImX7Vpq8Z22/btC3H7KOSn7dCg8/EY8
         9uLJmGmJz6vS8Fs+uW+P8ZwM9BuIhNVbW5vi+wt2vVmE+1svw5l5KgNcFlbxfCD+X6EH
         C+1RMj7fQ4qMXlZyuHhGKoG+VyXOaMfqQ9YsW7/iG3HXaoihLn2A6XLzkMj3/2xeKcZ2
         31Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551702; x=1799156502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FbnjLK+9QbUs3WHo7M0seens4S8dbaHc2O+3TUo/S6Y=;
        b=agkDJ9cGtodK341kDuUSO5jm+RGtWqVHEm5FwUEfbvBydf6gGwqOsMixI/lpOnJe0X
         rxL1ztS4tQexUWOHE27inxpWIs73THLAri4NwGXSTpANe7WQQdIAY/KKZRFZZgxoe4MO
         0EOAvDJB8QjnjVNFhZH/1OFJKmwElb7cEaIHq40mZFiS3Bd/xBV7HJTXd4Y9hYxD8dHz
         WMlNbyAjCL/z3PMy9mWz9u4HhVfQ4EzmGcqztX0MjFy2yqyXJ67FjFUdbRqXnnFTqDp1
         wAq74EHtPDrsDYWs/C2fuRdQidW+We3rTx7rgjG05ROlweXc/22LY5ZMM0rOw5pMwIfk
         gM8g==
X-Gm-Message-State: AB4q+uFaaSgtv4tKFgOTHSrPcDhjpEbN1cV+3VXuBZt/3RkJ/22zI8yu
	S+yXJmQIc+M4+Ku2xaK/2U1s3hcAidrad13Osz/yaHW1w8+JdL9jZS/3Kmmcl4gh
X-Gm-Gg: AZFdTZdr09wGr/KlrikCd0NdXvJMXaMXvPuv55F4lO9y+XTPeHjj5dYe6oXo4zpTxWx
	LX1b5mnctmaVtShXAwLJmQgKRTDXU7lDKP+a+Eongx17NAEvI7G2aUOIqaBhs4fSqIB3VIm3xBD
	irewC8xGH3yHaFTqgSPPhUdCwmXFkvVa/6Bt8+g127RYrpIcgqDgZ56z5tO4ZWDY9p4cPELs9BN
	prpqGYrqfMEmqtzh9FuS5MWPD+KEdcSS49PDDt+mAz3sUwcPoIRNGqVBKgKsKuej4534pqhHbG8
	bRZ6N3QmmfABwRerpGRst/CjLHFlfNGW2nkwEyTGkl6tpYBtI3RMHy5DCy9yz8A+SycqmtbbUf2
	fPRWsn95VjpeaQLiu4MFBACFw8z26VXGLgix2sG3z2mR6rAaXWW4+966zJE1DTyKPgAKamHB+/F
	t0QNskv4KagXB7b9px3v9DZQxqRMHFIfLnRqbV5qhx21sAvgua0ivZjO36ilSBJcT9cUPCNwl8Q
	5KwZ5+Kh30NJsclf0lplfPNc55DXp9qLCoS7xP5hnnovAGIfd2aEDx9b4fiMVDvO9JUmTp7oYXn
	1L0EdPXRrmmR0O5C3UBpB4VVCXQelh57U8Zycohsw83YFkbWxj/pkj5RMPR7fKSyeq5ux48w+yf
	EO43t0xiupsx8wokHMMY7qWW65O0351cNYdDVvrtgjAzKQh/iqA1b/Tl5g+ldM4ta0Q==
X-Received: by 2002:a17:902:e54e:b0:2f7:6c5c:e984 with SMTP id d9443c01a7336-2f7722fe7e4mr186107765ad.25.1798551702421;
        Tue, 29 Dec 2026 05:41:42 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm150787195ad.24.2026.12.29.05.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:41:42 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Kalle Valo <kvalo@kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: [PATCH rtw-next 4/5] wifi: rtl8xxxu: Report the signal of each RX chain
Date: Tue, 29 Dec 2026 21:41:09 +0800
Message-ID: <20261229134116.810383-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229134116.810383-1-hjf3108@gmail.com>
References: <20261229134116.810383-1-hjf3108@gmail.com>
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

The PHY status has the RX power of each path, but only the combined
signal is reported.

Report each path too, converted to dBm.

Tested on RTL8188FU and RTL8192CU. The other chips are compile tested
only.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c | 41 +++++++++++++-------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index b248c615470f..8088162d087f 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -5905,6 +5905,8 @@ void rtl8723au_rx_parse_phystats(struct rtl8xxxu_priv *priv,
 				 u32 rxmcs, struct ieee80211_hdr *hdr,
 				 bool crc_icv_err)
 {
+	int rx_path;
+
 	if (phy_stats->sgi_en)
 		rx_status->enc_flags |= RX_ENC_FLAG_SHORT_GI;
 
@@ -5930,6 +5932,13 @@ void rtl8723au_rx_parse_phystats(struct rtl8xxxu_priv *priv,
 
 		rx_status->signal =
 			(phy_stats->cck_sig_qual_ofdm_pwdb_all >> 1) - 110;
+
+		for (rx_path = 0; rx_path < priv->rx_paths; rx_path++) {
+			u8 gain = phy_stats->path_agc[rx_path].gain & 0x3f;
+
+			rx_status->chains |= BIT(rx_path);
+			rx_status->chain_signal[rx_path] = gain * 2 - 110;
+		}
 	}
 }
 
@@ -5947,6 +5956,22 @@ static void jaguar2_rx_parse_phystats_type0(struct rtl8xxxu_priv *priv,
 	rx_status->signal = rx_power;
 }
 
+static void jaguar2_rx_parse_pwdb(struct rtl8xxxu_priv *priv,
+				  struct ieee80211_rx_status *rx_status,
+				  const u8 *pwdb)
+{
+	u8 pwdb_max = 0;
+	int rx_path;
+
+	for (rx_path = 0; rx_path < priv->rx_paths; rx_path++) {
+		pwdb_max = max(pwdb_max, pwdb[rx_path]);
+		rx_status->chains |= BIT(rx_path);
+		rx_status->chain_signal[rx_path] = pwdb[rx_path] - 110;
+	}
+
+	rx_status->signal = pwdb_max - 110;
+}
+
 static void jaguar2_rx_parse_phystats_type1(struct rtl8xxxu_priv *priv,
 					    struct ieee80211_rx_status *rx_status,
 					    struct jaguar2_phy_stats_type1 *phy_stats1,
@@ -5959,8 +5984,7 @@ static void jaguar2_rx_parse_phystats_type1(struct rtl8xxxu_priv *priv,
 			 !rtl8xxxu_is_sta_sta(priv) &&
 			 (rtl8xxxu_is_packet_match_bssid(priv, hdr, 0) ||
 			  rtl8xxxu_is_packet_match_bssid(priv, hdr, 1));
-	u8 pwdb_max = 0, rxsc;
-	int rx_path;
+	u8 rxsc;
 
 	if (parse_cfo) {
 		/* Only path-A and path-B have CFO tail and short CFO */
@@ -5970,10 +5994,7 @@ static void jaguar2_rx_parse_phystats_type1(struct rtl8xxxu_priv *priv,
 		priv->cfo_tracking.packet_count++;
 	}
 
-	for (rx_path = 0; rx_path < priv->rx_paths; rx_path++)
-		pwdb_max = max(pwdb_max, phy_stats1->pwdb[rx_path]);
-
-	rx_status->signal = pwdb_max - 110;
+	jaguar2_rx_parse_pwdb(priv, rx_status, phy_stats1->pwdb);
 
 	if (rxmcs >= DESC_RATE_6M && rxmcs <= DESC_RATE_54M)
 		rxsc = phy_stats1->l_rxsc;
@@ -5992,13 +6013,7 @@ static void jaguar2_rx_parse_phystats_type2(struct rtl8xxxu_priv *priv,
 					    u32 rxmcs, struct ieee80211_hdr *hdr,
 					    bool crc_icv_err)
 {
-	u8 pwdb_max = 0;
-	int rx_path;
-
-	for (rx_path = 0; rx_path < priv->rx_paths; rx_path++)
-		pwdb_max = max(pwdb_max, phy_stats2->pwdb[rx_path]);
-
-	rx_status->signal = pwdb_max - 110;
+	jaguar2_rx_parse_pwdb(priv, rx_status, phy_stats2->pwdb);
 }
 
 void jaguar2_rx_parse_phystats(struct rtl8xxxu_priv *priv,
-- 
2.98.0

