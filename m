Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639561;
	b=sw0kKGPLUw04GXaolw8oE11ybFOji/eNrfOfVUwBrmP3uMtE6N70sZFbOwbQtv6sDSVU
	 DS8vK+CHAO4jT0RsU/2bujC0KYN6CbpCtWgFEwG/bE+tdT8QqQHvsF4swS3G2LpvhrxaC
	 ErxYA479n3VOFMw6JPkyR+7M+yOr6ByF53qnv3OdzHrGfqN2WvmNbfKOxeUKmQa1qNV3p
	 6ROAKckx5/M1pZEnsb/ZTs7DjRHMF30IrP2TN+J7pONHzUBhEfXEmBIpEWcUUaVBBzVGH
	 w3qofjoGh6gEhJOFUE+n18MaN7SXPN3hXCYa5kTrrTg4clYkjZcayfzW9L/8S86bH1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rYhc4XHuPZB92e3L9doI/PeIouxkftOzW6kvC84NKIs=;
	b=4vNT6cWfNFnoEDMZ81WNnqhkuh/qwevTBdjVrc4VnW4s8zOXJxBq0ExqqN/p+rFHD5Ay
	 Q5PllCJxYwTIZVMt9U+8N540jYK0Jk+J0lYUGUsA6eXxCJ7T+n8yHplDyIt1n76IXKjsJ
	 7kwVpBZoTQv4Rx6FaBeXfPGfuGGKtZypKb/5MUtOtezk1ts0AyYxwME7PCBW9a3MgXkMN
	 51zOfP/+/qKTkkHdp/0fIz5i9qTUgUx54UgEGTlKH6YFCsoNgEbtq7ggu4YCtB/lVuLkJ
	 xfXMmH3gjXZsBpEmT40Bwyk32ZHn3blxHrZKhq3ezkKX+ic/jHhVfG//QK9Grf6/+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Td3+GJzH;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56960606A681
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 00:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56960606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Td3+GJzH
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so3434525a12.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639560; x=1798244360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYhc4XHuPZB92e3L9doI/PeIouxkftOzW6kvC84NKIs=;
        b=Td3+GJzH6Ww3ZXjdefr12p0/mNti10ZBYhGR5bCKKvFwYQJmQJ9OQU/hocDgVgmxHh
         ZxaReE9INKfVG4ssMjvJb5a46HIcXmKAaqvSs3vrat/Rogs3LWPilPK5J8bVKKXe++8r
         cEBbLPuicbOo6kP7CFBsgtOQ3ep9KWGDJsC4YFXhssOwvQgVV/wLs7uV1XbAsQCh1Z53
         w+HwPAdzmaYbL3h5Kqt8BnQLZujNODdSJDMNWVqhW9h3TXsMV1SO4MHnpXbyOGNQwgue
         8Xrbclk+8nR4OiahAOSIn5GXaaj86GHYo+FbnUkLOm4rq19nlAUaetGNDmnLfKR7DZBk
         CdfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639560; x=1798244360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rYhc4XHuPZB92e3L9doI/PeIouxkftOzW6kvC84NKIs=;
        b=cJl4VD9GiKXpQB9g6qjIwClu9tgCtoRf+MeZ4YNnfb6UgKabV5FjvCQjdej9pSVVyx
         ayzSb49Rs5UNJUhwN7MCpx725BlYX1e7bMXNlvocMBdDJiB3yAPqK/OsRmn7vaI4JlLH
         GFfp3Dvz1KJOsGrXZbYI3W9XmeRrahijHkoABpZzMCwdNQz3e0KuFsF+xD9Z+/kYNkFA
         ucBEHhkE89DDQpdQyaUDSLm2RQrVTZWaHbdh7Rbj2CkIL2pwPjQUPj9hWrY3kG+zzFHa
         D2VaNIzCyT3yWdaiWyw8YqvAyIClPyluBqTQ3XMW4EOLKyD05vbqCIrQ1gZ5dc+ikCu9
         iqOA==
X-Gm-Message-State: AB4q+uF6WTXSGhSOBMaAmEv/FQN3m/b0VBeYFa5N37YP176LXdhwFY7H
	7mIoyopachvF2RqnJQTFZG8ev0V0OZeAGJEK2lEPLazcX4HkiDu5EEs9dYtELj+48A==
X-Gm-Gg: AZFdTZdSoiyE0bDkJ2jeKApgce0o6av3fmCLoqxjhjX4/+mPIGhtmsXrOXeabBLonpi
	MEm3IWN82VZWKZCi9UZFSyEoRCeJiKpsmVbGXklhJep/vkAW0zRvvo6VODxq/DdrZ7p6PVYwixt
	ynotLqJedTQyf4D8Xm3NzL28RD8FIrLE+FJggTvT740YzoEoos2zNvlTJ6wqEZkf7gpqzi12LUs
	3yiM0pCwkw1FMo2Q80lJJSwPPousIs6qChBRFzub5zD+oSzBFzrCVUVb3i0/FarCEI73NDolcjZ
	F0MSCT/QM8qfTFCHkbHLfDCGOFo8zKFmR0lGO1MazzSSw4mEV2OE3Xf8N+oNPKqbhz5xdjAF0kh
	E5wJMTXr8HMNnB1mxaUdlDCSoJ9VzoE0zIF5TlYOyQe7n/apLxbh6G8xveLXjU3Svk9bzp37DLA
	I71wjRjYDKvKhb5V/pTQ2K3mL5vDTJpG+T59+Ol9WUvpbcEExFuR3kFWSvIP5jvGSS6hqoTVeL0
	L72bYx5vypVJpCjSNHOtd0B0x8YoB7iRqHXllQs0LOMFxKOZiU7B0wsoV8MTqg0g9AFaxhemTOq
	ds45Y7PIVaLBUsVX/kXlpiHLf1jxRyc/Kv67vjBHVLJNR0ayTbanqmEjXD6Ps9oILer/ccJFwH+
	Di2YAXJiIQCFSLMrkSdtk1n/WSJYNdFCTLleS/779BDc/oQ+Z5YPKVZ75fn3StSDQUPnnSqg8/X
	hUbJ7JtXhdiXyfkyaoGT9vOTEc30Bi07K3o0AdbrvP4HkvM2A+JhSx/eHsyHCOS3xx+/Gwa+GT8
	Q2YDiQ5NZ/9qdrm49cMFXXqORo55Bru58j/7CuUO9K1ha8ZPzBC9pCNNGv1tXl5hwtvRU5/F+s7
	90MDOBBSDGeOfaANj1Bi2coxwUmeSn2Lbw==
X-Received: by 2002:a05:6402:c544:b0:6c2:4f9a:6d6a with SMTP id 4fb4d7f45d1cf-6cb35d412eamr3290027a12.22.1797639559767;
        Fri, 18 Dec 2026 16:19:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:19 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 4/8] wifi: mac80211: need the band only for a legacy rate in the AQL estimate
Date: Sat, 19 Dec 2026 01:19:07 +0100
Message-ID: <20261219001911.4120896-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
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
v4:
- No change.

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

