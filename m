Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977743;
	b=lRmtVc9L2TpbPR3eRvdcxlAOKjg0g1J6p2mW4dLVkbeF8yGXz5kJwXNUyPxpO0/vK3ot
	 I6eguW1UIPVz5zuCOqZugmgVLmwImk6PcchjKghMMscXV+wr/J3hYOWbQVKqr6TftTvXr
	 fPhRzK44KX7USs4LGqJEGLU73pk/XR6CfiS/MWOBAcr/vCRpYdPCmda/zuJ4AUWS+mUV0
	 RIX9ZeDMt/bSWTT5VC1F0k06cSaeIF86lSTmQhfhCsPAuFfOFWuzM9DEf5hDpWg3OvygF
	 lmlnrFxGNSDP7o30ouffMxn1vE9c2i6YgH01MLV8qsps6gI4azPOn/DScRU5Smx3A4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=;
	b=s6FftEvpfQE1NMKKuwy9XkLc0mzNsBWmC6xJsWGrOjONhzxyeilHsG6M6a6mwYuhi9do
	 UaxqjFm8R+CFWSBLWMHFTLz77UlUyPjKHrEHavX81ghsZ/mlm9fK3XDEUBE0plliSBPh2
	 /s/ob5TkVqf9cBjTwkNSs09S858zy2tCC7lzUVZzu3+7AOag4nVCZwMp+s6WlPT7X8VDu
	 5MO56IaFr+FyDIqR08maL6LPcbA0ES2Kuolp5GPQVjYd3aGyFLo7n0Y33mvavgAwl2fDx
	 1aOHEZagiyQYiLGdImEMcGDYuRi6J0WNVSSvYydMmQBQ9Bv82YWGX7Bouw/z7yOlgFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GYeUDoIH;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48972606A6A2
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48972606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GYeUDoIH
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c598f0c533fso190542566b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 14:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977742; x=1798582542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=;
        b=GYeUDoIHbwD72hRamHADxyQfvZ5qHSsGkhJfw96NlxDzMgIVlAp51fKI+RY9HAJZyr
         eaEWyqZSS8wpkM2XfryzpPeQwL0uzoRIyPOtrcKTMdhfgcwh3UQym3QWRKJvDoF9/+Rs
         5QAYFivZiImCcTEbXANe+mg5RSVG74Gpf40MFRVNnOaI6ggjI0DPmwiNV3crajEqhhbB
         KvSg6sbmKqBRCzqhD2CvzRlkhsTfEu2usn9pPXXAMlQwnZil/9nOtcByaj3XRxiDq7DI
         e67KQ/05GXJ7E3QlE6EGBuWj48dVAoVWqoBB2hESaSo+I+A3t3f3MV+AlZ5xshMmU3qU
         hGNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977742; x=1798582542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=;
        b=2vRGmoILtLexvGMKQxTh+/rt0tqAlXwquLI28fgsXtw2wSM48GTsRSuPpHN0CN4edM
         tCOeOQfR7BxSKYo6TGC3lmxxhPfsCaN+L9kk0iiusVtHDReBITu7FDal5C141u1mIqYI
         9BDR8G37sHCMAkFaR/ZDG4r5qJzYYKAj7e5LJUaHhLKMKNv8nQo069lLLe0AVJAeyewE
         6CyZFd46ua+QlW6hFm67hqT5TjxIKV5d7eJO9MrEbrG/CC2QFXxa/QJQcVFa7q9VpCVo
         PNFctiq4DApLibzWH1XMqP43yfcPyzUaaRtO8xPkpvyrMYbQ+SajzX/wKUfrcTeQ6LBk
         STYA==
X-Gm-Message-State: AB4q+uF3S2kk/+aloAHbjU1SZSAFHYKDAiWR+SuZiDMB99T6GwO8Hn8x
	zb3x5yJmMQ6XgycFdvt1h6xbLmc1rs8RPLsnmyij7pfP1Gc5KTJmdXrnJbNdiPbzjw==
X-Gm-Gg: AZFdTZdTifx3AuHIjoXzQ6bvfAmK0wXYuMjsmsYFo99OSdpXw8ZEwh8GC2Gwz+i5i11
	jOEUsM5YbVTvi3Y33nzacMQyhr90KndE9OFr9QXEheG4RvFLfOQ92ex9inWb+2jG5TipG7sMflt
	Fg6CSMJ3JOCmpby4UQLyS6N8MqCoqvEcke9OOT4s0CN//Yj0bw2GEdidPT5ozKgK35ci18w6TcU
	9Eeprz+MA/RGxY6chgLZ5FPJCIzGi0YMFMLw9qelTqzmCNS4wLFTIblJOsHMS2zfDIMXpFT0mMx
	6Jc5SO64D8E5AYJB/9xekPR76Sq4ddZXFDrwyCteJq6eHqA7BHsEKAml7bISklN5ZF9bWdqaGkO
	tLlcQyEMT8YzAocEgeHdITLaUfcg6Y9qg1f0XrK4uzaV0KRC0oVY/lHHLBDXgGtXKinUwmY8OXl
	HIrMHxAavRkrE9RaEkM+iRVvoSPAOgFNKv3h3cV1N52OIJFyddZxiIvo7fr+1s+YIU4mvtQ+2Bp
	Kuv6o4wsc2mKCX1CcEM9m2ccUS0nbN9+Wyy6UoqUUyHFuD0SEvuCKceVvf5ltjjLWhfXOWBFMbL
	7CTNMZ2/uPaUAY8lsejklMvviQ88EOBI7QIpP2e0vTmVulx5fmuc+QBsqG5k2T7jjOGFdUMj40C
	IKQjetTfyqLbRWDD3G3Wj1vRhinKqDNXhFshM8uQJDNDzCmQEaglmUCFIKUVKINnc8VYlNAeNQb
	GO3otfFn+U+zIBZ3dgD0S5QQyJVb1FKiyX4/YoUM4tEbsmRFm4XUTEFBqUIk0D8LEbaEGQknUTW
	wqP40wHBEx+T8450TdBX/P/iUMTzFYhpUtiOtfFEtmjtBsc0S+MZvBb+0GG4PEMAvuoeUgjlHSm
	fKTc+vCntBXzhffoWA2q3UOnfQFSO0Y=
X-Received: by 2002:a17:907:a287:b0:c59:9a7b:58e6 with SMTP id a640c23a62f3a-c59ea7fe1fbmr237107166b.9.1797977741540;
        Tue, 22 Dec 2026 14:15:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:41 -0800 (PST)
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
Subject: [PATCH wireless-next v5 3/6] wifi: mac80211: need the band only for a legacy rate in the AQL estimate
Date: Tue, 22 Dec 2026 23:15:32 +0100
Message-ID: <20261222221535.3685834-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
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

ieee80211_calc_expected_tx_airtime() takes the band from the channel
context of vif->bss_conf. An MLD vif has none there, and band 0
(2.4 GHz) is used instead. ieee80211_fill_rate_info() then rejects every
rate when the wiphy has no 2.4 GHz sband, although only a legacy rate is
looked up in the bitrate table of the band, and AQL charges each frame
4 us.

mt7996 and mt7925 support AQL and MLO and report the rate as rate_info.
They take their bands from the EEPROM and from the firmware, so a card
without 2.4 GHz is affected.

Check the band only for a legacy rate. Pass NUM_NL80211_BANDS when the
vif has no channel context, and look a legacy bitrate up in each band
then: its duration depends only on the bitrate and on whether it is CCK,
and cfg80211 marks a bitrate as CCK in every band that has it. A legacy
last_rate index means nothing without its band, so that fallback gives
no estimate then.

Fixes: 8ed37e791960 ("mac80211: use rate provided via status->rate on ieee80211_tx_status_ext for AQL")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Was patch 4. Name the affected drivers in the message, and shorten
  the message and the comments.

v4:
- No change.

v3:
- New.

 net/mac80211/airtime.c | 47 ++++++++++++++++++++++++++++++++----------
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index d3b911fb711af..88ebe296d2c83 100644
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
@@ -678,13 +697,16 @@ static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
 	if (stat->encoding != RX_ENC_LEGACY)
 		return true;
 
-	stat->rate_idx = 0;
-	for (i = 0; i < sband->n_bitrates; i++) {
-		if (ri->legacy != sband->bitrates[i].bitrate)
+	if (band < NUM_NL80211_BANDS)
+		return ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy);
+
+	/* every band that has the bitrate gives the same duration */
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		if (band == NL80211_BAND_60GHZ || band == NL80211_BAND_S1GHZ)
 			continue;
 
-		stat->rate_idx = i;
-		return true;
+		if (ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy))
+			return true;
 	}
 
 	return false;
@@ -727,6 +749,8 @@ static int ieee80211_fill_rx_status(struct ieee80211_rx_status *stat,
 	} else if (rate->flags & IEEE80211_TX_RC_MCS) {
 		stat->encoding = RX_ENC_HT;
 	} else {
+		if (band >= NUM_NL80211_BANDS)
+			return -1;
 		stat->encoding = RX_ENC_LEGACY;
 	}
 
@@ -827,11 +851,12 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 	int rateidx;
 	bool cck, short_pream;
 	u32 basic_rates;
-	u8 band = 0;
+	u8 band = NUM_NL80211_BANDS;
 	u16 rate;
 
 	len += 38; /* Ethernet header length */
 
+	/* NULL for an MLD vif */
 	conf = rcu_dereference(vif->bss_conf.chanctx_conf);
 	if (conf)
 		band = conf->def.chan->band;
-- 
2.53.0

