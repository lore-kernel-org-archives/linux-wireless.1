Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167569;
	b=RPZLSy8lje6m1xrfJsHmu21x+s67xjaVbMiJs428XWWYZlukt7SU2FwyF65l7fEYwzjA
	 rVWiv044WtW9BczjDlIsFGgJGl7cj1NpfHWDWV5GRkAYKRIbn4GQCaKb+ZIAs53GMct2f
	 kRQ4jtm+rp8U1XHmPKkbyq5XqRHKJQuQh30ud9QLCfyj6hBcoYddj2pSpuVO4GWcsD6mF
	 XEuUM1qOwFEw0UplrFuocTd9I1e/m0DcOe8tFDeUCWpjiDAmIBoLC9s0qQc5Ts0Xx9UtM
	 TKMtOLRZOTDVr9e/I18ofZMiKqTbXJjR2qookPO3HKw0ri7vCA+yi+T6TCXeoOakXOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GijkwPYYg6e17d6Cu8K6T+YpVwpaB+jM1+/94rfSpxM=;
	b=l2e+1LvVc7TCGlHztMQtyDc0Nn2S+apkd9CMiGSQZJJsNwfUqaXIe7ErdlY2th6iywIN
	 MEuxcm6jLht2ThjI1sP3sEeXAvFLXHzQyVhF3QVtlgt5L5g/fkbkDo2NqgelUOmJo9l+/
	 VMgBWCJyxCT5AlsMn2DW8hy383D0kYD5PP6lBa6bxYcYb7GySHvwNs2cEJDqMTzMjpWIr
	 VLKQ4O6fDZNvji27lglgXcVyej2nWHx4TjjMxsLyQQ37NANbWn65dV9O1JYRXt4EBn4vW
	 QDcJsMmAsbhn/eTQL8ZyJBcSftmFQyPUU395Gk0SfmYPhcePSqHPdwjuk8ipxis/zSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=tvzTGGIQ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46024606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 02:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46024606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=tvzTGGIQ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so4411369eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1798167568; x=1798772368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GijkwPYYg6e17d6Cu8K6T+YpVwpaB+jM1+/94rfSpxM=;
        b=tvzTGGIQ/TaIKi71QfZeVe7/auvtFeOeUF8n4hubgQQIQNpC+1ghR1MCJVyhLYaeSS
         mzohRH5TYKyDuAdJlrGBckZBAp5xPTnVKO1p9oTbq0Z4LJX1tWrVEC0Z9YNv3PI8+/uc
         gqu4KrGIkl7Lyp4wcL59IvKvL/+zWCnBjleg648xbtx1Nd4nUS12uhtn5JXFeL753QKX
         8aAe6bKlTOvLP9Oy4HajtqDgUsV+0I2mFpt44xpafsNhzENTj07D64wSusEpjoZVH641
         qUkloRYGIhke26FzzkQGque4Onmo1bKmPr1bFkG8Z77TWpBGvA2sGQAOMfyBCq+f2feq
         GXYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167568; x=1798772368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GijkwPYYg6e17d6Cu8K6T+YpVwpaB+jM1+/94rfSpxM=;
        b=M9dOIJIAocN+xQLJEQlwga2kjOvdKRJOsIU/0yNBJInCC2U2As81fvXL+tWldfMGNv
         isWuQHdr2h3qlM9jTqJwNAYWwlARbAYsJxvNmK3Xo3LkTCu3FUr+Ui0ngRAST8TpxUP9
         cBMaRxQcsFSCURKbi9myZIFSAEDC9+mq+UNI2m9Nqs+54Q4tDciBq/3pbPhRxaws8c5K
         aUEPRdbBKXvtL1LGxvDd8Li+96g0D4fD6sG4Y0Z+Ffu/vAHHjUQAUqnCK4oVtug40U76
         ue+YpXUw7Y/a0u8/Wsg/spt1D4NB6V2vvaW+KnB4VJd3Wzf3b1VMSP1zH17z4LfKfUBt
         qB3w==
X-Gm-Message-State: AB4q+uHEThmKrJn/GbQmqz7BCmWffspRIPbwPUVJfs5Cxkxskh/PRDiH
	kjj52k+k7FbDppZgOJRm+JLse3p1CWSOolUomHc4CkQcUQqsUWqee6N4G7jK0NuQsKHG4DTPxxX
	6VYVeYg==
X-Gm-Gg: AZFdTZdVcjsQ9lQk0AdLULBa8C9rudWn/N6+sTvUXFzU+mNTfx4braL1QhjiM0bQnaF
	xYWA+7EIkbBpoos4k1hL37kjJ4pHenqJHs29IlZ51rnXJCojFIp2MkHJkOCu1u6Rw5PsZZDJ7nc
	sB/mBreZIGd7pWKe0Pv4QnQD/5cA9nmEAQELiTnf0F6sjRj9fZoSOl1vMdT4EkjxvPeRLGa2Qa9
	K4cc59nYOjbPM6mwsZr8qniIUOKSjQpNZGPh8XTt7Fz8KwEGw2LBmcaFTCYv8eTFN2Q/ZPfYmRO
	wjlxolAxO6eLrovz+/qpxClkmmG/913m7DMa9pM/99y1DOqX4CBW06fHIVMb30DrnRv5YAvG5ai
	VZ7Qw4I/trnrEAI4FCGgBWiYwxzmZZnqahXujrvIC9uJjunOd0HwX+0m/w7If76yl7hf/DodDAQ
	VEqTymkLpzH+18/icLPSF6XuCi33vW3gL1sISikGiw5aPnWxbpVXiZLl9F0psIrtZxr62WIuDS9
	G7SxUA/Ab2NoliWbsh2rh+z/e2tjTkJ80tVjOhN1VwlgRElyvG26XvE3NlvY1Kg3zdV8Sf8pDuM
	YqpPE3EFTcNLv0zE6XD7o2qZ9ERQ2GDvutu1JNFIv/mqu4F06gr+HWs5TfLGsg==
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38b277f529amr14614165eec.32.1798167568166;
        Thu, 24 Dec 2026 18:59:28 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([179.255.149.186])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm53955687c88.14.2026.12.24.18.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:59:27 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	nbd@openwrt.org,
	linville@tuxdriver.com,
	vega@nebusec.ai,
	sashiko-bot@kernel.org,
	rakukuip@gmail.com,
	weir@nebusec.ai
Subject: [PATCH wireless 1/1] wifi: mac80211: validate TX status rate index
Date: Fri, 25 Dec 2026 10:59:20 +0800
Message-ID: <a1886cf5258ea351da34887435172587a9cacc5f.1798027568.git.rakukuip@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798027568.git.rakukuip@gmail.com>
References: <cover.1798027568.git.rakukuip@gmail.com>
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

From: Luxiao Xu <rakukuip@gmail.com>

ieee80211_tx_status_drop_invalid_rates() validates HT and VHT rate
indices in ieee80211_tx_status_ext() and ieee80211_tx_rate_update(),
but leaves legacy ieee80211_tx_rate indices unvalidated. An out-of-range
legacy rate index (such as idx=12 supplied via mac80211_hwsim
HWSIM_CMD_TX_INFO_FRAME on 2.4 GHz, which only has 12 legacy rates
0..11) therefore remains valid in info->status.rates[] and propagates
into sta->deflink.tx_stats.last_rate and downstream consumers.

Meanwhile, the fallback legacy-rate lookup in
ieee80211_add_tx_radiotap_header() only verifies info->band <
NUM_NL80211_BANDS and info->status.rates[0].idx >= 0 before indexing
local->hw.wiphy->bands[info->band]->bitrates[]. Because info->band is
not valid for MLD transmissions and may point to an unpopulated band
(sband == NULL) or a band with fewer legacy rates (including 60 GHz or
S1G with n_bitrates == 0), malformed or mismatched metadata can cause a
NULL pointer dereference or out-of-bounds read into the monitor
radiotap header. Likewise, sta_set_rate_info_tx() indexes
sband->bitrates[rate->idx] without checking rate->idx against
sband->n_bitrates, and leaves rinfo->legacy uninitialized when sband or
sband->bitrates is missing.

Add ieee80211_tx_status_max_bitrates() to determine the valid legacy
rate upper bound from wiphy->bands[info->band] for non-MLD entries (or
the maximum n_bitrates across all populated wiphy bands when info->band
is unusable, such as MLD, NUM_NL80211_BANDS, or drivers that leave
info->band unset on 5 GHz-only hardware, without relying on mutable
chanctx state across CSA), and drop legacy entries at or above that
limit in ieee80211_tx_status_drop_invalid_rates(). Also guard the
legacy bitrate table lookups in ieee80211_add_tx_radiotap_header()
(which is also invoked from ieee80211_beacon_get_tim() and may see
mismatched MLD info->band) and sta_set_rate_info_tx(), zeroing
rinfo->legacy when out of range.

Fixes: e6a9854b05c1 ("mac80211/drivers: rewrite the rate control API")
Fixes: eef25a6679ad ("wifi: mac80211: remove band from TX info in MLO")
Cc: stable@vger.kernel.org
Reported-by: VEGA <vega@nebusec.ai>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260831133314.4125787-236-sashal@kernel.org
Signed-off-by: Luxiao Xu <rakukuip@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
---
 net/mac80211/cfg.c    |  5 ++++-
 net/mac80211/status.c | 43 +++++++++++++++++++++++++++++++++++--------
 2 files changed, 39 insertions(+), 9 deletions(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9d7c03b6a6f8..50de3a20a70d 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -1009,8 +1009,11 @@ void sta_set_rate_info_tx(const struct ieee80211_tx_rate *rate,
 		rinfo->nss = ieee80211_rate_get_vht_nss(rate);
 	} else {
 		WARN_ON_ONCE(sband && !sband->bitrates);
-		if (sband && sband->bitrates)
+		if (sband && sband->bitrates &&
+		    rate->idx >= 0 && rate->idx < sband->n_bitrates)
 			rinfo->legacy = sband->bitrates[rate->idx].bitrate;
+		else
+			rinfo->legacy = 0;
 	}
 	if (rate->flags & IEEE80211_TX_RC_40_MHZ_WIDTH)
 		rinfo->bw = RATE_INFO_BW_40;
diff --git a/net/mac80211/status.c b/net/mac80211/status.c
index 414979e2a1d9..1b31f0ea19fc 100644
--- a/net/mac80211/status.c
+++ b/net/mac80211/status.c
@@ -302,8 +302,9 @@ ieee80211_add_tx_radiotap_header(struct ieee80211_local *local,
 		struct ieee80211_supported_band *sband;
 
 		sband = local->hw.wiphy->bands[info->band];
-		legacy_rate =
-			sband->bitrates[info->status.rates[0].idx].bitrate;
+		if (sband && info->status.rates[0].idx < sband->n_bitrates)
+			legacy_rate =
+				sband->bitrates[info->status.rates[0].idx].bitrate;
 	}
 
 	if (legacy_rate) {
@@ -1180,8 +1181,31 @@ static bool ieee80211_tx_status_rate_info_valid(const struct rate_info *rate)
 	return true;
 }
 
+static int
+ieee80211_tx_status_max_bitrates(struct ieee80211_local *local,
+				 const struct ieee80211_tx_status *status)
+{
+	const struct ieee80211_tx_info *info = status->info;
+	struct wiphy *wiphy = local->hw.wiphy;
+	enum nl80211_band band;
+	int max_bitrates = 0;
+
+	if (!(status->sta && status->sta->valid_links) &&
+	    info->band < NUM_NL80211_BANDS && wiphy->bands[info->band])
+		return wiphy->bands[info->band]->n_bitrates;
+
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		if (wiphy->bands[band])
+			max_bitrates = max(max_bitrates,
+					   wiphy->bands[band]->n_bitrates);
+	}
+
+	return max_bitrates;
+}
+
 static bool
-ieee80211_tx_status_tx_rate_valid(const struct ieee80211_tx_rate *rate)
+ieee80211_tx_status_tx_rate_valid(const struct ieee80211_tx_rate *rate,
+				  int max_bitrates)
 {
 	if (rate->flags & IEEE80211_TX_RC_MCS)
 		return rate->idx < 32;
@@ -1189,7 +1213,7 @@ ieee80211_tx_status_tx_rate_valid(const struct ieee80211_tx_rate *rate)
 	if (rate->flags & IEEE80211_TX_RC_VHT_MCS)
 		return ieee80211_rate_get_vht_mcs(rate) <= 11;
 
-	return true;
+	return rate->idx < max_bitrates;
 }
 
 /*
@@ -1199,8 +1223,10 @@ ieee80211_tx_status_tx_rate_valid(const struct ieee80211_tx_rate *rate)
  * the driver that reported it.
  */
 static void
-ieee80211_tx_status_drop_invalid_rates(struct ieee80211_tx_status *status)
+ieee80211_tx_status_drop_invalid_rates(struct ieee80211_local *local,
+				       struct ieee80211_tx_status *status)
 {
+	int max_bitrates;
 	int i;
 
 	for (i = 0; i < status->n_rates; i++) {
@@ -1216,6 +1242,7 @@ ieee80211_tx_status_drop_invalid_rates(struct ieee80211_tx_status *status)
 	if (!status->info)
 		return;
 
+	max_bitrates = ieee80211_tx_status_max_bitrates(local, status);
 	for (i = 0; i < IEEE80211_TX_MAX_RATES; i++) {
 		struct ieee80211_tx_rate *rate;
 
@@ -1223,7 +1250,7 @@ ieee80211_tx_status_drop_invalid_rates(struct ieee80211_tx_status *status)
 		if (rate->idx < 0)
 			break;
 
-		if (ieee80211_tx_status_tx_rate_valid(rate))
+		if (ieee80211_tx_status_tx_rate_valid(rate, max_bitrates))
 			continue;
 
 		rate->idx = -1;
@@ -1243,7 +1270,7 @@ void ieee80211_tx_status_ext(struct ieee80211_hw *hw,
 	bool acked, noack_success, ack_signal_valid;
 	u16 tx_time_est;
 
-	ieee80211_tx_status_drop_invalid_rates(status);
+	ieee80211_tx_status_drop_invalid_rates(local, status);
 
 	if (pubsta) {
 		sta = container_of(pubsta, struct sta_info, sta);
@@ -1369,7 +1396,7 @@ void ieee80211_tx_rate_update(struct ieee80211_hw *hw,
 		.sta = pubsta,
 	};
 
-	ieee80211_tx_status_drop_invalid_rates(&status);
+	ieee80211_tx_status_drop_invalid_rates(local, &status);
 	rate_control_tx_status(local, &status);
 
 	if (ieee80211_hw_check(&local->hw, HAS_RATE_CONTROL))
-- 
2.43.0

