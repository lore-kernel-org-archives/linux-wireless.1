Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592882;
	b=I72W+twDJMTUgk1xfbCkamRqwRzEn0h6WMkezp7ptKPxe82x0hvJeX7xoB8TNVhXRSth
	 ty9bEriLr9EbZQAwUeKg7cEC4jnRojqskS0qRo2Zw1ReisdqcwvQzdb9uTRL+8SdDy8L+
	 +enTotVbQG//OIC38W+gu+fQa0VopsZsLbBmOcAGGKkO70Lor1EObBUc9brviDAeBxgkY
	 tH5Rp+po68J03e/0a6EumWQqqTtGVvpmeE6PX9Me4S50UKTQYlTM/g7VpX288verVnmxE
	 1FIzSTOSqE4SowiMPW+bcbSiN+SZqmAQHxuk79j3S2wyth84n/Qw5NJiVXn10wQRwsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bycj/7DI0EHGw54agw7aWAqjMmeBMk+cg+O+tziEeKA=;
	b=syb72yNNnRaPTm41Vrzp/HomygbpJv57KPuB+1bmpXYrnUGShP3DU9Aq+pobga1w6Yxo
	 23PmmxaMT/GbUPY0WvTBE+kTa5upD2ohRA+g4Z+rnneJRFXoK1SGOAk3rjXuelLXhWSJ9
	 gyC1MXKcELue427m0uYzL9MxQeonSVXPuuM4X9zSZbAAH+COulVBC12J/HR7v5ZOl0MH5
	 Zce698eaRIS4d2XdGFRK1tpTH2oj6sv2r+N8g0mBpGxNm6HaVoPRGQhv/r+v5IUBks5cT
	 cer3fHQ3al6weG+S3k/MlwHHEIxqEVsxVEWDCJdeGXaobwNRCj4PEFF+d4+kc3Q8BXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nLAAxmoK;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAB8606A339
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 21:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AAB8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nLAAxmoK
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3278469a12.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 13:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592881; x=1797197681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bycj/7DI0EHGw54agw7aWAqjMmeBMk+cg+O+tziEeKA=;
        b=nLAAxmoKqZJ+ZxlUe8cbXvw32ytF4JERM7zPQKMk22FA+ZEAHG05jcYRRiloxWvWrd
         OZpr2opIMZwV8eU6e/ZawmCmecDFx7fddPH+hhmychYDwmRVNeSH7fxNiyxRTuIcVY0y
         5uB6eeTW0M+aeGAhZb4MzjVRzrG33ib3tXB/BQw12EzgskH7+P4pCIQZyforAMx6AL4u
         P24t1qoM5qR6042mrczb0vcc9goMa/QL7GqxO50LrmvAJJwF6F+9d8oBpQoiSHDO08B8
         jAyY8kIwfzgCWwiHVs4moX9VXQ9lSL4+EZSQFeyNhkWuJ07bUohcfhnoNzYeO7UaYt2H
         +lew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592881; x=1797197681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bycj/7DI0EHGw54agw7aWAqjMmeBMk+cg+O+tziEeKA=;
        b=ShOyVFp0Z5Ransx7+3Tzu7Oy6sfxAOh43Ib8YW/NBhfuTg0BAk7kkk5B0gP0fJ5nuP
         4lNm62x91wRnnc0ohL57LpjXrIBNRicLQ0uEheNSvJQVb+SddjFYgrxOCEPBcFvQxu3m
         jSGMZyc3njzBcQNkSPLv2PHQ9V3m8ipbpbxiiKU4pshKWuwV1/LuPtttBJ3vetg7UIpe
         BdrzMj/+FYpknV4qoqrrrK6tEY2F5F6Tc1sxvYB+Wp/+FMmrC5hoINGmjhQO80guyxff
         59XDUAGlc1A91oX4C+bSkG61QgSVAIuwdIjJNWfwX/Y0DY//hgzBr4BOJVDyZaJFvsPQ
         Evrw==
X-Gm-Message-State: AB4q+uFlk1ok1CreNyTYem1JMiRVlnHKz7avqo/bp6nSycBCw/9JR9zu
	60QZxF61KNfA/qHCY02th2Cbj/d7EcoAv1ExAY4B27R8GNCtzMypouFDeQY5+FPQLg==
X-Gm-Gg: AZFdTZc1qigMs/B87v8CTZ5tkmfaILFDeYaRevIy4x8v1WaUbl0xZlIRg4pWPPUYtSJ
	3tcc7nZ0xFQNDV341PfuhEigw+Lv9pzUyuxNJPI8fhe1vWcKagHu/i7zpp32EskRLFJZPdMnQsH
	8qaFNHYFjlx+WA+7auhgkPfatHyOh2YDaMx/VDztfPkkx61qC/UAI+4hNcm2QUv2fdo6zGYnYXh
	V0ipyaALn38N5AhRS2odz7FD3OowUlt1clU51pbnjWAH/YsLT7567P/GFENnNebdudPJZBuz42R
	YZbm/iuNwb7CqX7m3OzazcY9Ahxb8LwFfvoYmEHItPVMjIFy+m7sbNGECspLcBRIfDBZ4CWsYxA
	dn8FXD38U5A54OjZroXPva/Im8IX0tRr0/XzlxYKI1NnDaKTB7cbwgXJtOHll9ol7xAXNvIJs4S
	WrmkTkcbPK36V1nRE9HoTyjdnSJooaOnTqL3R5xvm6jjw0hTuBtCbXaPwWYf5LW+w/ex0pdDu+d
	wt98/mjsu0/GnoB9At4harQi7MelHvgsUxOWSMU+N6z8wOi7YCmc4TmPTazittLKf0khnFdVSqD
	VQL06vaULiXyn7PGItydnRJ5lFGA7VBwqjiDVAGRYb/xRB6ezUIaP+qS7Tsz3UDIHTMcXRo+IYa
	h0upJv17EOFvTg9JLLkyWB5zhA/U5VTtYoIRs45Y4X8AIUKHf1SqNlNJPWI5sh1EBvsi4gtK1F4
	p4TUVrt2hNaewSCHUkIuEpkSFe93RNR+CSNOuUvOz1/EJXGk8YcQspmm9Fum0239VJ/VJEQM7A6
	GDo4I3UKWiHoSwGFaPk9cis8vGG/n6ciH1PMXmUNBbbpfWa0axuOfRitKl0zMNkwrftsDSuCQLm
	tWj7ZUh4hOw/XiBHdzzKTJJKPm8jf6bAMTX9IPsePak=
X-Received: by 2002:a05:6402:1cc9:b0:6ac:bd53:d29a with SMTP id 4fb4d7f45d1cf-6bcc0bf908fmr4292758a12.3.1796592879917;
        Sun, 06 Dec 2026 13:34:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 4/8] wifi: mac80211: need the band only for a legacy rate in the AQL estimate
Date: Sun,  6 Dec 2026 22:34:29 +0100
Message-ID: <20261206213433.2093409-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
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

ieee80211_fill_rate_info() rejects every rate when the wiphy has no sband
for the band it is given, although only a legacy rate is looked up in the
bitrate table of the band. HT, VHT, HE and EHT durations come from the MCS
tables alone.

ieee80211_calc_expected_tx_airtime() takes the band from the channel
context of vif->bss_conf, which an MLD vif does not have, and uses band 0
(2.4 GHz) then. On a wiphy without 2.4 GHz the last_rate_info of the
station is rejected whatever its encoding, and AQL charges each frame
4 us unless last_rate holds a valid rate. On a wiphy with 2.4 GHz a
legacy last_rate index is looked up in the 2.4 GHz table, where it names
a different rate than in the 5 or 6 GHz table it came from.

Check the band only for a legacy rate. Pass NUM_NL80211_BANDS when the
vif has no channel context, and look a legacy bitrate up in each band
then: its duration depends only on the bitrate and on whether it is CCK,
and cfg80211 marks a bitrate as CCK in every band that has it. A legacy
last_rate index cannot be resolved without its band, so that fallback
gives no estimate then.

Fixes: 8ed37e791960 ("mac80211: use rate provided via status->rate on ieee80211_tx_status_ext for AQL")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- New. Found by the hosted Sashiko review of v2, on v2 4/7: on an
  MLD vif ieee80211_8023_gso_fits() and the AQL charge used band 0.

 net/mac80211/airtime.c | 52 +++++++++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 11 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index d3b911fb711af..579e77f49e9d8 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -622,15 +622,34 @@ u32 ieee80211_calc_rx_airtime(struct ieee80211_hw *hw,
 }
 EXPORT_SYMBOL_GPL(ieee80211_calc_rx_airtime);
 
-static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
-				     struct ieee80211_rx_status *stat, u8 band,
-				     struct rate_info *ri)
+static bool ieee80211_fill_legacy_rate(struct ieee80211_hw *hw,
+				       struct ieee80211_rx_status *stat,
+				       u8 band, u16 bitrate)
 {
 	struct ieee80211_supported_band *sband = hw->wiphy->bands[band];
 	int i;
 
-	if (!ri || !sband)
-	    return false;
+	if (!sband)
+		return false;
+
+	for (i = 0; i < sband->n_bitrates; i++) {
+		if (bitrate != sband->bitrates[i].bitrate)
+			continue;
+
+		stat->band = band;
+		stat->rate_idx = i;
+		return true;
+	}
+
+	return false;
+}
+
+static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
+				     struct ieee80211_rx_status *stat, u8 band,
+				     struct rate_info *ri)
+{
+	if (!ri)
+		return false;
 
 	/*
 	 * ieee80211_get_rate_duration() only handles these widths. Drivers
@@ -678,13 +697,20 @@ static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
 	if (stat->encoding != RX_ENC_LEGACY)
 		return true;
 
-	stat->rate_idx = 0;
-	for (i = 0; i < sband->n_bitrates; i++) {
-		if (ri->legacy != sband->bitrates[i].bitrate)
+	if (band < NUM_NL80211_BANDS)
+		return ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy);
+
+	/*
+	 * The band is not known (an MLD vif). The duration of a legacy rate
+	 * depends only on its bitrate and on whether it is CCK, and cfg80211
+	 * marks a bitrate as CCK (mandatory B) in every band that has it.
+	 */
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		if (band == NL80211_BAND_60GHZ || band == NL80211_BAND_S1GHZ)
 			continue;
 
-		stat->rate_idx = i;
-		return true;
+		if (ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy))
+			return true;
 	}
 
 	return false;
@@ -727,6 +753,9 @@ static int ieee80211_fill_rx_status(struct ieee80211_rx_status *stat,
 	} else if (rate->flags & IEEE80211_TX_RC_MCS) {
 		stat->encoding = RX_ENC_HT;
 	} else {
+		/* a legacy rate index means nothing without its band */
+		if (band >= NUM_NL80211_BANDS)
+			return -1;
 		stat->encoding = RX_ENC_LEGACY;
 	}
 
@@ -827,11 +856,12 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 	int rateidx;
 	bool cck, short_pream;
 	u32 basic_rates;
-	u8 band = 0;
+	u8 band = NUM_NL80211_BANDS;
 	u16 rate;
 
 	len += 38; /* Ethernet header length */
 
+	/* an MLD vif has no channel context here, the band is not known */
 	conf = rcu_dereference(vif->bss_conf.chanctx_conf);
 	if (conf)
 		band = conf->def.chan->band;
-- 
2.53.0

