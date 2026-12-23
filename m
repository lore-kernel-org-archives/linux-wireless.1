Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009438;
	b=oR2H6e2CDUCcbZ3rCNO6XMLSixyymdL+8eWOONjDukTlAR2GdagzAHm5Q3u9mBle223d
	 CFe7IiFw86tMIDZwmdAcWCnC7HXIvzMufpkUaYJqDHNFx8S8jdKQF7Z7RKKnS7pl23LrD
	 VZDXkuR/FJ0cesAXNImM8DgsjJXuhbhmv40R9hVOK+/hJsmsYohmZyyP5sgCD7pwKNNrI
	 38mtPe/Lbx5EIwLgvJOHn5REIUqwsZ+4kAzzwInWE4bNNVbmz8PV13m3VP/JGlb4s98qb
	 KjQ0MF5RItSy1eobafaCH2c1MSAYCwQohiWjFg8hQuXQG5AEHXB64fyOi41ErDbUXPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
	b=5nlAqDfO4L/oW3jThGigEmWfgHRbSlmSGZIVYgpZB8qfhmK7HC/i7AReW8SiB40D9eTy
	 YPtdsMMO0141VSzuq2LZpIJqOlwNcljnbopqz7ApuAGBGp0jc+zevKACn7yTs5i3RqQ6B
	 gtbv5EGWmtWDN+buZwKQVoDwXxyzw5joOV/IEW5p9Tm9A/HNukB8M/wLt5QVGZZnm+Wk6
	 k8zu4PtsN2CKOp6BGUKpafwPnW/nCreTc49F4TLT+qa2s5Ifsvw3qsoo3jzCQnjeTacWQ
	 TenBug3QIixwhSwy/BOqAfP4+zG3nM8jvbb03hAXJKRjpdO0XIpXKL8B1WTex5F3nLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRmmTGPW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gPg+jLFz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A829606A6AE
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A829606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRmmTGPW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gPg+jLFz
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41GWN1349597
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JvvtDomAhsu
	rHOc0a8Flkg83MsZgVlsi/CknwT9r18s=; b=nRmmTGPWiUD8+kOFAkFiJWjID37
	rTfiiCNV4eeXsPo2Zb42PHK87ErY77J7gA+iUjmwjh8550e1nz6yT9bmEcqMMu1t
	9YbMslVicHIjmxKob2YD7RWBl6kTb/EvhwCrYkJ4izqOYLBOwDVO7UlgOM4abm7y
	hSAPQH5osr3ZsY2zk8jbsg9oKi8/0LHtoaURxh4mD+f23J/Lg7eITjZHWsx9sTlZ
	jV5ROPMl6PphkiZbgP2H8M23X3XrnaHRtDq5wB4QdztT9QXi7YZYdldzlkkJmcpF
	4HHsYJO6U6aQJYpieZ9pSAAWP8b0La8FG08yvTz0lml2xm9zA2ccrDy9jKg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg9ua8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:52 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0ac2d8225so17625465ad.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 23:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009431; x=1798614231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=gPg+jLFzd8kMvDstdaUs53DCsNXP/d0rEjIDbB8IpPv7YWge2aJ05trk5dZQWfq4qQ
         k7DaiDwngw16cnvNiiQ3ep8+GK3aCta6hafQIJLNdLTPn80gForParydUe1ImERtSXBV
         /Pe2z9ZjVdQDWBHyD+8bzYhL+Dzl1HpWm960U3afRjzyGkETwQKipJzfG7fToMJC4G8d
         DR7QRqZ/ix6rEVJl4KVrrJSDuRpdwrbk+VCU+K3BenUWJ1yC+/jlM+i/gyMV0G96Z1qI
         rr4wJrFGGCEVc9w/3iwJE9NeCVcuPeyEixitSPR/Q8AtOTRZWJ8ZmPrIhMPu1kteLIkS
         iEyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009431; x=1798614231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=WQDtFWcyH5jxNbznF8DJ4mwff94NGQKdz8Nr5IKhWrcNiTgg0RV8ReSl3U2ZHttnST
         QchVUINTQd5Ki1UEqcDDDfwVIU08cc+6paUjSpILcl5BfrUPkdT/nWP99zYeF5OrU6X4
         JxpmOBEtkwMLVto0jP2KVlfrWuAf6hIq1c1WdQwe5LzxOXsdfyGRNSgh47E3AciD/7cG
         xxGe249UI10WS6vGGLfhtZyapprvucXWKkh/cixFQ2AMg53n3vL+kUQB67kozqN/aWHk
         GeI86X6l67P5eHlaamuM4KtoAuSzP6mrXmHNmZHT7ZqHGSZ7FEoG4kPFexVVi7Kngvuy
         2uFQ==
X-Gm-Message-State: AB4q+uEcmgvJaDBaixvKIcGl399CbPHsqHwaVC1TMgwiGQRsaFldK/IH
	Mhvhd334UMzujx+bHmI3y8RkTHcFquWMxKEC2hCvnw7JkPaCOZxZka7f/hzjTGbQUQqRhNa250K
	mQ/plog6DqELlYcbI1NZ/J8QP2I0Ajs1Xov0bW7l2D17cIuoe5xhBhwOtt7ofm+KQgC7L5w==
X-Gm-Gg: AZFdTZcsKXsF6Y12h0KAoHswfW4cQizYLzsYTMLjqG+OQNgai8rnnnjKFfsSVsBfDKL
	O0Vi99CQi4Yic9BM1dBQBli+w4CRgnZVMns5v4zSse4xXO/9MXNs83ClEt24ggESR560qkluMZI
	HXLbZ459PzD0D3bF1eliFdfwcq2fyxjQoNHq3O2UvYCTBYkMrKk+Pxiskh9kz8P1vQap4f0pBBa
	eg1ureLrYtY2R6ZCsYC39pi+jtJlgX6NTtd+DLd3LxW3HG5c7gbWD5e9R3ueskiLFWKA0L+UjMH
	aIZHzFBbDqNI3AuxA+hEz18CAJR+6gXEsfH38IyKvbjfWUPTB/dFYZSAb4OblSbIuRKwsXiBIan
	TQwRb1a37xufTZhTT+jkyftpbUGvu9CcTODXgEWq8wLaL1Bqhhz4IdNJpm4jtXtTiwBqjJrWk2w
	zrgXXsMrg70YjrbRfhto1mMw4MkXTOryxhPxfZy8SZqNcXjck=
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr41022585ad.3.1798009431108;
        Tue, 22 Dec 2026 23:03:51 -0800 (PST)
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr41022315ad.3.1798009430550;
        Tue, 22 Dec 2026 23:03:50 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:50 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/7] wifi: ath11k: factor RX frequency parsing and fix 6 GHz fallback
Date: Wed, 23 Dec 2026 15:03:35 +0800
Message-Id: <20261223070339.2177493-4-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: VqQmiDI8araXQcBCCbhzEuQVGChLisNu
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b7258 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=cZSO7cj5C3EPjGK9pdQA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: VqQmiDI8araXQcBCCbhzEuQVGChLisNu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXyWuzI3cRqSaF
 0Kembwe5lJLmfZ1SBf0gidsRELO4TtK6UySRdgXR5zRvkrT+fa7Um8c/4oxlqarhAUcfyB6zcmd
 0owTA020nP78mkn3khvJWrabq4BpErQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX0+sAjl4RuEXZ
 msSr1QdorFwiVtnQQr2NN9zBmDS8SdX3UAdo38zwZik6LZs0Xb8+hNL2Q+eHwn54xU4mIsUJODG
 QobzImUV+/LaxN8zsloLwHLfx79SPEqGXpSemDjgfEymA9ruLF60ert2AtjmGlws0YnHlIGvm1h
 tVbITULNwldkFQETycSuHsmCGyMghnKpZ/E2yxPHQcVN0EH0UnHMctGNkTzZ8Z8Q6YZIqxCJkRi
 zefUNd4mIB3qJbWlQXqVYXpHM3T9sgpoceqWFcCyA6EJ50cMClRh0N32nTLiazZqX2Uuzq3iR1K
 PWV0L+8AZqf335aNz8mghT410sOnV6Su/2nqJ1BoujuXy1vbVI7aVNu0L2E/KTKFSEr2wSJuOkw
 FRwrsOaDM7aa2AhrK5xjgAgZw9Um0L2HSZUH0js/vOsoPtdNu4YPe7MUhWFMKTQk+qZWQ92dTSe
 wpVoCV1BBP4Xg6ITnBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025

Factor the descriptor frequency parsing out of ath11k_dp_rx_h_ppdu()
into ath11k_dp_rx_parse_pkt_freq() to separate band and frequency
interpretation from PPDU status handling.

Name the 2.4 GHz and 5 GHz channel bounds and use them consistently in
data and management RX band resolution.

When descriptor metadata is unavailable, set the RX status frequency
directly from ar->rx_channel. The previous fallback converted the
channel number only outside the 6 GHz band and left its frequency at
zero for a 6 GHz fallback channel. Preserve an unknown frequency when
neither descriptor metadata nor a fallback channel is available.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Fixes: 9d6ae1f5cf73 ("ath11k: fix packet drops due to incorrect 6 GHz freq value in rx status")
Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.h  |  3 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 56 +++++++++++++++++--------
 drivers/net/wireless/ath/ath11k/wmi.c   |  6 ++-
 3 files changed, 45 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef2..145b8905cfa9 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -589,6 +589,9 @@ struct ath11k_sta {
 #define ATH11K_MIN_6G_FREQ 5925
 #define ATH11K_MAX_6G_FREQ 7115
 #define ATH11K_NUM_CHANS 102
+#define ATH11K_MIN_2G_CHAN 1
+#define ATH11K_MAX_2G_CHAN 14
+#define ATH11K_MIN_5G_CHAN 36
 #define ATH11K_MAX_5G_CHAN 177
 
 enum ath11k_state {
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a5..707db7c73be2 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1522,6 +1522,37 @@ static void ath11k_htt_update_ppdu_stats(struct ath11k *ar,
 		ath11k_update_per_peer_tx_stats(ar, ppdu_stats, user);
 }
 
+static bool ath11k_dp_rx_parse_pkt_freq(u32 rx_metadata,
+					enum nl80211_band *band,
+					u32 *freq)
+{
+	u32 center_freq = rx_metadata >> 16;
+	u8 channel_num = rx_metadata;
+
+	if (center_freq >= ATH11K_MIN_6G_FREQ &&
+	    center_freq <= ATH11K_MAX_6G_FREQ) {
+		*band = NL80211_BAND_6GHZ;
+		*freq = center_freq;
+		return true;
+	}
+
+	if (channel_num >= ATH11K_MIN_2G_CHAN &&
+	    channel_num <= ATH11K_MAX_2G_CHAN) {
+		*band = NL80211_BAND_2GHZ;
+		*freq = ieee80211_channel_to_frequency(channel_num, *band);
+		return true;
+	}
+
+	if (channel_num >= ATH11K_MIN_5G_CHAN &&
+	    channel_num <= ATH11K_MAX_5G_CHAN) {
+		*band = NL80211_BAND_5GHZ;
+		*freq = ieee80211_channel_to_frequency(channel_num, *band);
+		return true;
+	}
+
+	return false;
+}
+
 static
 struct htt_ppdu_stats_info *ath11k_dp_htt_get_ppdu_desc(struct ath11k *ar,
 							u32 ppdu_id)
@@ -2385,9 +2416,10 @@ static void ath11k_dp_rx_h_rate(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 static void ath11k_dp_rx_h_ppdu(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 				struct ieee80211_rx_status *rx_status)
 {
-	u8 channel_num;
-	u32 center_freq, meta_data;
 	struct ieee80211_channel *channel;
+	enum nl80211_band band;
+	u32 meta_data;
+	u32 freq;
 
 	rx_status->freq = 0;
 	rx_status->rate_idx = 0;
@@ -2398,34 +2430,22 @@ static void ath11k_dp_rx_h_ppdu(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 	rx_status->flag |= RX_FLAG_NO_SIGNAL_VAL;
 
 	meta_data = ath11k_dp_rx_h_msdu_start_freq(ar->ab, rx_desc);
-	channel_num = meta_data;
-	center_freq = meta_data >> 16;
 
-	if (center_freq >= ATH11K_MIN_6G_FREQ &&
-	    center_freq <= ATH11K_MAX_6G_FREQ) {
-		rx_status->band = NL80211_BAND_6GHZ;
-		rx_status->freq = center_freq;
-	} else if (channel_num >= 1 && channel_num <= 14) {
-		rx_status->band = NL80211_BAND_2GHZ;
-	} else if (channel_num >= 36 && channel_num <= 177) {
-		rx_status->band = NL80211_BAND_5GHZ;
+	if (ath11k_dp_rx_parse_pkt_freq(meta_data, &band, &freq)) {
+		rx_status->band = band;
+		rx_status->freq = freq;
 	} else {
 		spin_lock_bh(&ar->data_lock);
 		channel = ar->rx_channel;
 		if (channel) {
 			rx_status->band = channel->band;
-			channel_num =
-				ieee80211_frequency_to_channel(channel->center_freq);
+			rx_status->freq = channel->center_freq;
 		}
 		spin_unlock_bh(&ar->data_lock);
 		ath11k_dbg_dump(ar->ab, ATH11K_DBG_DATA, NULL, "rx_desc: ",
 				rx_desc, sizeof(struct hal_rx_desc));
 	}
 
-	if (rx_status->band != NL80211_BAND_6GHZ)
-		rx_status->freq = ieee80211_channel_to_frequency(channel_num,
-								 rx_status->band);
-
 	ath11k_dp_rx_h_rate(ar, rx_desc, rx_status);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cb..38c91b92ad6b 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -7672,9 +7672,11 @@ static void ath11k_mgmt_rx_event(struct ath11k_base *ab, struct sk_buff *skb)
 	    rx_ev.chan_freq <= ATH11K_MAX_6G_FREQ) {
 		status->band = NL80211_BAND_6GHZ;
 		status->freq = rx_ev.chan_freq;
-	} else if (rx_ev.channel >= 1 && rx_ev.channel <= 14) {
+	} else if (rx_ev.channel >= ATH11K_MIN_2G_CHAN &&
+		   rx_ev.channel <= ATH11K_MAX_2G_CHAN) {
 		status->band = NL80211_BAND_2GHZ;
-	} else if (rx_ev.channel >= 36 && rx_ev.channel <= ATH11K_MAX_5G_CHAN) {
+	} else if (rx_ev.channel >= ATH11K_MIN_5G_CHAN &&
+		   rx_ev.channel <= ATH11K_MAX_5G_CHAN) {
 		status->band = NL80211_BAND_5GHZ;
 	} else {
 		/* Shouldn't happen unless list of advertised channels to
-- 
2.25.1

