Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032249;
	b=WYnibPhTboYkvbz4ODamAS+LME4zvNvgs+TBhifkaNwF4QdV6OPkq2HGJh6y4MzABgW3
	 BOnwanMx4n20AoksN++TaTqWHnbvvHsCa7h1SskNb4fRtP6pEJOuW4K+kT3QEWwRuplN/
	 E42jM3kbtomZzH96rgQTZ12FyzXV+BFSByv8CebSUWrnTkAsTerBwayr1N4bn8DaQl+Gs
	 L9TOht/lrtF21972rgW6Bk6mRm+wqm+HR+YV/obXSKJiJNmmePO8gbh55WixWAWVoVZrK
	 AOBf3qhCryjUXQUU7Ft/oI0cgTwAAFndNoyCpj81YRZJy6m1EFLx9YSD/6WB6A5vvJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wWLz9i1EaKq9TcKUPrzFq8SNtlY0Y7hhsEXkxjHmvlE=;
	b=LHEwd3kfXID70s9DVMGCYctQ9DPy4D5u6rGG+0s4lBzuZ3234ab7rps9Eabt0TGxV/1V
	 trRgx6Fjzuty7aWhJoKrImLnZpWV4nw/3pS8Jh1K466HKnZEhYe03SUIGQLqrXqpnxsVW
	 27sEm+7JC9VGS0hV6ywynCFcyJ2IIX2zeD4kCzLuxq1qIDigSQ2/MAWWMuE6iiB05SZk4
	 dA5TnGtSo0KJ6vnC0du5sKeBG1QfwU8qrmWzUir+qaeKuoRzre4B/Plr5CPeYNHaM8xz7
	 WlYks0+2sfsJPdJl8XRnSbcGktdmsteX7Glf0CxLZ/yWXQ34CTcpjyxuZiSrOUtgPFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvfEo1lZ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748A0606A69B
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748A0606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvfEo1lZ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso45333225e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032248; x=1796637048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wWLz9i1EaKq9TcKUPrzFq8SNtlY0Y7hhsEXkxjHmvlE=;
        b=RvfEo1lZ037h9n+ITKI0rbLtWxHXQoPwpsK80T8zX0KlqRMRVTiT7EHtq3Yf4zLDnG
         DisZhJhKUHxKF62Z2ZcsVT3TCJbgJd4Z+zg+sKoQpZLyy4UjLLqwN40HtMZBPC+4WK9Y
         +PHSLynPOYc4ixDGYc8GWH0MiJqrVVxeVQVLcdc+Yu7qWUrwf7lC1GhuSBRLESuCGj3s
         tjIngFbWu0AGLuP48zcFIQbcNnF4foHT4DSG4Kcy5xeNEun5etBbDVpiN/DLLY8bWuHN
         a9tU2V0OqsisMwt8g/Qr+s/E+scKL2FcWtjRPcAEtQp9BLdP41RJ2PaaTlUoIsTvZWZA
         xfbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032248; x=1796637048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wWLz9i1EaKq9TcKUPrzFq8SNtlY0Y7hhsEXkxjHmvlE=;
        b=lGdHRB5L30DASomZ9k0Q0YcADVA6WPZzay1tJE1yTMtBxXcoAdmCLJFgFXToNTWMmq
         +iVdvQ9RLkBF4ccpFpcSLWcE0ys64lR+1t9GWFe8e6l9GqLuPq7rqBUu9E4lz8gtEhp3
         BwVujCd2IYm74Nt/DxVokv97EW3NBUuoBlbG933hJxoPjTOivBe4L6hUimdT0i2iw/46
         ze8X/OCUDmIua82iEjjCq7jp7CoKGkK+8w590M6r9jL9GLsQ4COlGNXJ2u3mwAXR/nYh
         XUXVUko8PHWzSphwDo7Mmme3feG2Qjg0p6Q01ufexhye3rzprkIV3+qVnmlMXAaHfbTm
         MSyA==
X-Gm-Message-State: APuU4Z+rVfr9/Lkl4dgNgobxQ23Y1rKFqkFQuKFqxoN6PBDa3mdPT8md
	3kuoRfqIQJ0K0gDarsIZIk8bJXXuFBtb3K6HUM7jt0G332ib+mraGChWX4a8EFs+
X-Gm-Gg: AZFdTZfHxOx1wLsZmGn4AGITRUpxfoVR2/rZjd/uLiPBRk+7vHIZ8YG5tR5dxzWCP+P
	C7XgNlU6QplGiTPiUp1rVcW14/bYQt8anvXLyUOoqbYB0odaBiRwWQXK6FXLf8G51l6yPv2lU3i
	2Ggfwr+Z74BdxSY17rbSaHwDcC/R/blT+bhLbM6FBNJxaYb3lbg49I/SGUXL1gKiExhoTow6dfG
	c23UIHPFB70X0D18wfIgT8fyFJMI87ECLAA3rxzxuWtK89O2fj20UCsLypF5DSJ+FkNs56nkZXR
	3VglQRRswwlE/q+kTQ6lLhOTYI0ioTDQjM4se9lOvd53/m4eZbmHKh6kWtZPF7Qec+AHS8TUNQ+
	PABjEdMqnCCVPONQAPe8Qr4InSxsSAl0EjmrRp/llUa+c7KFwCCTWmnNnfjlQDvgWnLPHLuI420
	e/pxFIfljrOEViHDjI9SCHOHBqrcNxItk9LD23v1YydC9cXMTFG7H+e43Wv4kdq2FlAA7oxYhtM
	5JnP5uAXKWcNWxn4+jkkLqX9TNDJ96lXYJ8L3JAzfCRTmZKFSAzgTmsKGONjoim2qGCceTv+H4Y
	fB3nWslX+jtmfpPHaUFFIYs4tetJD0U6AInz2G/fYHaX+zIjImSsbHOa4OyuxSnAW3shGjbUDzr
	Ah8XI7fhuq3n5G+wAuLvNyFoLni7ENMe21RFE/GmFhyUynra4Tcn5XyG7pUhQmPt6TqLNWReK9P
	2AZxTXhCIUvmucRdMIvM9IdGoP3c4d/QOQDgZHKErRxArwvWtzxgKGDv3e+dEvO6Rb8jkS55o9k
	w==
X-Received: by 2002:a05:600c:83ca:b0:4a1:9661:14b5 with SMTP id 5b1f17b1804b1-4bb888176eamr698603205e9.29.1796032247791;
        Mon, 30 Nov 2026 01:50:47 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm59591566f8f.34.2026.11.30.01.50.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:50:47 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH ath-next 4/9] wifi: ath6kl: use per-device band and channel copies
Date: Mon, 30 Nov 2026 10:50:37 +0100
Message-ID: <20261130095042.41330-5-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
References: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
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

ath6kl registers the same static band and channel structures for
every device. ath6kl_cfg80211_init() already changes the HT
capabilities of these shared structures to match the firmware of the
device being probed, so a second device inherits them. A per-board
channel limit from the device tree would have the same problem.

Copy the band and channel templates into struct ath6kl and register
the copies. The HT adjustments and the one reader of the 2.4 GHz HT
support now use the copies. The bitrate tables stay shared.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
This touches every ath6kl chip. Only an AR6006 hw1.1 on USB was
available for testing. It ran there with the rest of the series, but
two ath6kl devices side by side did not run.

 drivers/net/wireless/ath/ath6kl/cfg80211.c | 50 ++++++++++++++--------
 drivers/net/wireless/ath/ath6kl/core.h     |  9 ++++
 2 files changed, 40 insertions(+), 19 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/cfg80211.c b/drivers/net/wireless/ath/ath6kl/cfg80211.c
index c91560d55..6b03627e2 100644
--- a/drivers/net/wireless/ath/ath6kl/cfg80211.c
+++ b/drivers/net/wireless/ath/ath6kl/cfg80211.c
@@ -85,7 +85,7 @@ static struct ieee80211_rate ath6kl_rates[] = {
 			IEEE80211_HT_CAP_SGI_20		 | \
 			IEEE80211_HT_CAP_SGI_40)
 
-static struct ieee80211_channel ath6kl_2ghz_channels[] = {
+static const struct ieee80211_channel ath6kl_2ghz_channels[] = {
 	CHAN2G(1, 2412, 0),
 	CHAN2G(2, 2417, 0),
 	CHAN2G(3, 2422, 0),
@@ -102,7 +102,7 @@ static struct ieee80211_channel ath6kl_2ghz_channels[] = {
 	CHAN2G(14, 2484, 0),
 };
 
-static struct ieee80211_channel ath6kl_5ghz_a_channels[] = {
+static const struct ieee80211_channel ath6kl_5ghz_a_channels[] = {
 	CHAN5G(36, 0), CHAN5G(40, 0),
 	CHAN5G(44, 0), CHAN5G(48, 0),
 	CHAN5G(52, 0), CHAN5G(56, 0),
@@ -122,18 +122,16 @@ static struct ieee80211_channel ath6kl_5ghz_a_channels[] = {
 	CHAN5G(216, 0),
 };
 
-static struct ieee80211_supported_band ath6kl_band_2ghz = {
+static const struct ieee80211_supported_band ath6kl_band_2ghz = {
 	.n_channels = ARRAY_SIZE(ath6kl_2ghz_channels),
-	.channels = ath6kl_2ghz_channels,
 	.n_bitrates = ath6kl_g_rates_size,
 	.bitrates = ath6kl_g_rates,
 	.ht_cap.cap = ath6kl_g_htcap,
 	.ht_cap.ht_supported = true,
 };
 
-static struct ieee80211_supported_band ath6kl_band_5ghz = {
+static const struct ieee80211_supported_band ath6kl_band_5ghz = {
 	.n_channels = ARRAY_SIZE(ath6kl_5ghz_a_channels),
-	.channels = ath6kl_5ghz_a_channels,
 	.n_bitrates = ath6kl_a_rates_size,
 	.bitrates = ath6kl_a_rates,
 	.ht_cap.cap = ath6kl_a_htcap,
@@ -1121,7 +1119,7 @@ void ath6kl_cfg80211_ch_switch_notify(struct ath6kl_vif *vif, int freq,
 	cfg80211_chandef_create(&chandef,
 				ieee80211_get_channel(vif->ar->wiphy, freq),
 				(mode == WMI_11G_HT20 &&
-				 ath6kl_band_2ghz.ht_cap.ht_supported) ?
+				 vif->ar->band_2ghz.ht_cap.ht_supported) ?
 					NL80211_CHAN_HT20 : NL80211_CHAN_NO_HT);
 
 	wiphy_lock(vif->ar->wiphy);
@@ -3931,6 +3929,20 @@ int ath6kl_cfg80211_init(struct ath6kl *ar)
 		return -EINVAL;
 	}
 
+	BUILD_BUG_ON(ARRAY_SIZE(ath6kl_2ghz_channels) !=
+		     ATH6KL_NUM_2GHZ_CHANNELS);
+	BUILD_BUG_ON(ARRAY_SIZE(ath6kl_5ghz_a_channels) !=
+		     ATH6KL_NUM_5GHZ_CHANNELS);
+
+	memcpy(ar->channels_2ghz, ath6kl_2ghz_channels,
+	       sizeof(ar->channels_2ghz));
+	memcpy(ar->channels_5ghz, ath6kl_5ghz_a_channels,
+	       sizeof(ar->channels_5ghz));
+	ar->band_2ghz = ath6kl_band_2ghz;
+	ar->band_2ghz.channels = ar->channels_2ghz;
+	ar->band_5ghz = ath6kl_band_5ghz;
+	ar->band_5ghz.channels = ar->channels_5ghz;
+
 	/*
 	 * Even if the fw has HT support, advertise HT cap only when
 	 * the firmware has support to override RSN capability, otherwise
@@ -3939,10 +3951,10 @@ int ath6kl_cfg80211_init(struct ath6kl *ar)
 	if (!(ht &&
 	      test_bit(ATH6KL_FW_CAPABILITY_RSN_CAP_OVERRIDE,
 		       ar->fw_capabilities))) {
-		ath6kl_band_2ghz.ht_cap.cap = 0;
-		ath6kl_band_2ghz.ht_cap.ht_supported = false;
-		ath6kl_band_5ghz.ht_cap.cap = 0;
-		ath6kl_band_5ghz.ht_cap.ht_supported = false;
+		ar->band_2ghz.ht_cap.cap = 0;
+		ar->band_2ghz.ht_cap.ht_supported = false;
+		ar->band_5ghz.ht_cap.cap = 0;
+		ar->band_5ghz.ht_cap.ht_supported = false;
 
 		if (ht)
 			ath6kl_err("Firmware lacks RSN-CAP-OVERRIDE, so HT (802.11n) is disabled.");
@@ -3950,15 +3962,15 @@ int ath6kl_cfg80211_init(struct ath6kl *ar)
 
 	if (test_bit(ATH6KL_FW_CAPABILITY_64BIT_RATES,
 		     ar->fw_capabilities)) {
-		ath6kl_band_2ghz.ht_cap.mcs.rx_mask[0] = 0xff;
-		ath6kl_band_5ghz.ht_cap.mcs.rx_mask[0] = 0xff;
-		ath6kl_band_2ghz.ht_cap.mcs.rx_mask[1] = 0xff;
-		ath6kl_band_5ghz.ht_cap.mcs.rx_mask[1] = 0xff;
+		ar->band_2ghz.ht_cap.mcs.rx_mask[0] = 0xff;
+		ar->band_5ghz.ht_cap.mcs.rx_mask[0] = 0xff;
+		ar->band_2ghz.ht_cap.mcs.rx_mask[1] = 0xff;
+		ar->band_5ghz.ht_cap.mcs.rx_mask[1] = 0xff;
 		ar->hw.tx_ant = 0x3; /* mask, 2 antenna */
 		ar->hw.rx_ant = 0x3;
 	} else {
-		ath6kl_band_2ghz.ht_cap.mcs.rx_mask[0] = 0xff;
-		ath6kl_band_5ghz.ht_cap.mcs.rx_mask[0] = 0xff;
+		ar->band_2ghz.ht_cap.mcs.rx_mask[0] = 0xff;
+		ar->band_5ghz.ht_cap.mcs.rx_mask[0] = 0xff;
 		ar->hw.tx_ant = 1;
 		ar->hw.rx_ant = 1;
 	}
@@ -3967,9 +3979,9 @@ int ath6kl_cfg80211_init(struct ath6kl *ar)
 	wiphy->available_antennas_rx = ar->hw.rx_ant;
 
 	if (band_2gig)
-		wiphy->bands[NL80211_BAND_2GHZ] = &ath6kl_band_2ghz;
+		wiphy->bands[NL80211_BAND_2GHZ] = &ar->band_2ghz;
 	if (band_5gig)
-		wiphy->bands[NL80211_BAND_5GHZ] = &ath6kl_band_5ghz;
+		wiphy->bands[NL80211_BAND_5GHZ] = &ar->band_5ghz;
 
 	wiphy->signal_type = CFG80211_SIGNAL_TYPE_MBM;
 
diff --git a/drivers/net/wireless/ath/ath6kl/core.h b/drivers/net/wireless/ath/ath6kl/core.h
index 31cd88d83..da85c8dfb 100644
--- a/drivers/net/wireless/ath/ath6kl/core.h
+++ b/drivers/net/wireless/ath/ath6kl/core.h
@@ -703,10 +703,19 @@ enum ath6kl_fw_err {
 	ATH6KL_FW_EP_FULL,
 };
 
+#define ATH6KL_NUM_2GHZ_CHANNELS	14
+#define ATH6KL_NUM_5GHZ_CHANNELS	33
+
 struct ath6kl {
 	struct device *dev;
 	struct wiphy *wiphy;
 
+	/* per device copies, a board may disable channels or change HT caps */
+	struct ieee80211_supported_band band_2ghz;
+	struct ieee80211_supported_band band_5ghz;
+	struct ieee80211_channel channels_2ghz[ATH6KL_NUM_2GHZ_CHANNELS];
+	struct ieee80211_channel channels_5ghz[ATH6KL_NUM_5GHZ_CHANNELS];
+
 	enum ath6kl_state state;
 	unsigned int testmode;
 
-- 
2.54.0 (Apple Git-157)

