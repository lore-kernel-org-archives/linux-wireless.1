Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009442;
	b=DSIYsBQ6hQ7vbiuRl2ohkdJmy51fp+pLf0Z+LrDP903LnoB116cXrqVugM3K8jWQe1US
	 3GWRSqLDy8LhUZa1ZMcM28olxOcDfX84vA/aSRZvooXLKcHQUhq8ipYQ2Hkv7SElIP8ol
	 XDakay6WTq/prihceB/lCNuR+hWmXejSY1a+NESDFF8Skh0hrtUFKOTv16631mJksso/u
	 P7fcBAIehRVCD5bzVJewSkJKwxFgc5epYYt2bOCA0OSNcisD+0eqNbaqnr/9g5jHrVxMK
	 P5Etv9uA2kvUmgBxIWmSAWVUMv6QI9gcXmwWYskODBzAKdJM8Ow8OtcSyPT2OZIi1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
	b=CBFViq6K7+uD8vwQZP67HNCtAZI1o2Xm3ScxPCzPLJzhF+5WnQ+gvyvT3HYRjkNHqwYn
	 2e0VrZ8UPJEfEvDnOMdDYFOpjK0y65yvksELX0cqObaZiw+nkyilGTbHDpTEx/XmPY46o
	 9WsCSeRbbywDONj15nXq3wk/iMCi07NM/lZSI0eQ3IAIzm9YivSLhBca1upi4YqWp3xoI
	 qlH1aLCooMXPbHXpNWXfNLrOHrtVXtnhxtcpu3V6+sWIc/KJVL5i5O75+XgSJufg6BehK
	 Fg+Lhcs5O7c/FQpLC3JfOHZJASjfS14bT7asqHbndN2jM8p4iqk4asbbBJsQzJRllpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COI9ePce;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqo908sB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9DD606A33A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9DD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COI9ePce;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqo908sB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41KwQ1584867
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:04:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8CHLIkVANRm
	7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=; b=COI9ePce9yHhW9EfFFcZeIz/Lj2
	O39cpAsTlygxPSfnADGbADqHIim/Dc6K06rpQVEyoI7+yawXz1cMMC6xVmhLVMtS
	WbboT9+BQPyYZIKJVDkhmIdb1Jz8/L9HWLnHuFDXU+MnbfFOy3xaYZoVe8EyZYVX
	MHB9jptTsY0jlgClEMJTMK7FlCBt2o9xsWOq0vuGASaRUuMosxhv7sqEw/PK2we9
	mxWqBI3KPXsyFlBO5zTEFn/epcYCWneZy7NGjq9/zKUzZ7m9wvf6+AR76F0maGo8
	599fA4+nwKO2Qq4DKBsLrFwe5U96A0Asfp4sQAnkaBzPyntD6gyFgyBAlQA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacagc6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:04:01 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7720c6979so21159915ad.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 23:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009440; x=1798614240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=aqo908sB9KoHdi7H3Gq+rwrPM8LDpvWiXo37Y0f1OxFHJ6ZvCm2arbUhx4MXoSLtxe
         5VfbsqUqPWlp2IUKswGtA/4zrne/VupMo2wwsNWVICfuZJI2JUzd8dPNUDEEQ3AJyA+V
         CKuIGDeItoRUSEyIPcFc1bqfLRUB3cVHhIb/FrBTsjuxzeu4KTnfe+yOz93Y0RWnb2sN
         cC8vxlLYr/CVrfK8K7SBum/T6gQei+xOck7UdqsBJFGcBJNe5r5x13TEaNxj8GrkS4ks
         D4D99zMHduIVXmUehwT03FBG86++I3I2pnglMZVzQMFIizkNAgwv6SoU2E6BW7Jig1d1
         2YGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009440; x=1798614240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=znSlSLlakjm0Ars3r5WKLzNqPdwJoyaaEkPf3H23VP3dEyiSUECq5u09a5kxYNtqBR
         lYfwY2iqCluHE2B80HCidrufLgwzN9t+ZtmwcRG3Kz2eot5y3j++47/gupbLR0r26GG7
         zguiIg0qayIFCmwhe2BnqDmy0d6jMLnLXZ6fhqZfvAwy8Wwyl1kjkaaGuASAftfi+Wsw
         BNSTG8o7HgoMZlHauc25rCFFy317nRtH2eijIGiOFLrfhMlzZZZrvSj7CXRrGtmGBuAD
         1oRh0iSQtZyfkO0Moj2iXkkYvj2aaYMUwfNkoHasFsgSkMhv9ZBsuE4NivorcxC7M2Z5
         vFFw==
X-Gm-Message-State: AB4q+uHykIRE5I3tYmgpRPVK3uAvbGCfJRjhc4i0GaYB/FLS6cXEWPOd
	F+htxr+AdNv9MlAMLmTZP7Vvr6Q8NxgmM1IP1BpnXs4f8ssvuw3+YC0v2fs+Q+IxHo6DJH8Zoex
	2qEppS6BUz1ljcR1pkJtNGwQz+KjUp70FYx0/2xWjzH1nQtgDL42KDyYilYZswuqvG8sLQA==
X-Gm-Gg: AZFdTZdVc4OlYKW46pT4BQZb234Y4p03i9z6ZXEmwdHIsBBZHQfnYF3VZ3vJsE2F7ax
	qA+VwB5fLuAatddQQ84eJL2AzlgUUuVN0IWU1k3Slrp2v4l8e7K88GQa9noQs6p3vje3Zhag6qd
	TBVLNrOzgyJlitJ1m4Tt6Ys72C8AUSHLKEKrmLSkfIszWbesvNFGKVKsV8gAEwkz5+VNQgJT+qm
	ytf2cOEj4vfrtoobyuobUHZ7Jtl4CCLeXLYzznapQihLPrfuWQXQqdWeZuzpkFNdkbqZNoBs1D8
	WnesLTXsUxWjOPrIsJGGE6iy9WRfwGIUJc1jBVQ37oCsNjnrQzr0WW8VY2biHOMBqUVdBdBUjYN
	EebWRCmooTsEE50HdyQONUCC31n9E2PV/g49DVLA8oHLpXjUmPvTgJ8WAZb4uIdZMpPkOFLOZxL
	PkX2Q57OlLOqadRVLY647ZxpODBuSn3Orqd1sIBIBKnN/nD3U=
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr45867005ad.35.1798009440357;
        Tue, 22 Dec 2026 23:04:00 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr45866705ad.35.1798009439811;
        Tue, 22 Dec 2026 23:03:59 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:59 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 7/7] wifi: ath11k: advertise DFS widths and opt in 2-channel AP combo
Date: Wed, 23 Dec 2026 15:03:39 +0800
Message-Id: <20261223070339.2177493-8-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-GUID: 8kLzOTMkVwJdUC2RIupNikpAsDzUyI6g
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b7261 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=uVTqhnFW3QojRcGe5QoA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX5iClMDzuXB1M
 N5SW4qRpsKOHNIO/iRENmv59vqYUltueqCQAbGZm6RblDa1xgTII5Q6NG1I1zWWBvZEtqqxRTkL
 EbFVzNYDsvfBRaOOz/LgWDmhe5eEEw5qxpWt3ZFgLBVhVg5AULInPhIIVIxz1u1elvY7m6HotAY
 bLG6iOCOFttZ4OVtbxbDn7Om+o1M7hQ8YCqwjO9RpBUHaGSIQTy1k33jjLMI4SXk8U3upMZtzsD
 yZ6CbIDnMM19V304G2azfrhlWhFGCMcL0Q0zoCXQsXfnodikJcy3w1XlchdGBMRbl13ty5Owf80
 PG2V4pKXmNz0TcBowyWDka3/JYBkLL+PwbfUs+DoK/ZELj3H2RPj50GIdpVnSesc0R9fRtu06IS
 3H+wXQm3ZNcN+G6mggY1T/3AgaqyF8DHU6v8B0UkZDlw8TmVMIDcG1WvQGq9ypFWMnHa4GgN2Va
 aeiZ+Vos95g94PgX04Q==
X-Proofpoint-ORIG-GUID: 8kLzOTMkVwJdUC2RIupNikpAsDzUyI6g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX3fvwmqfe7VXH
 PRB41ZlUep36GlVM3uYlAJZtA0IJH6a+yLGomOlunuwfju9vXYJ7GhR95rl9TuYl36MVMmFZGTZ
 q89fk8hgtKhT1zKmKFpqgsOyshAGag8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230025

ath11k already exposes a two-channel AP interface combination on
hardware supporting dual concurrent stations. Per-channel CAC filtering,
channel-context radar routing and one-DFS-AP validation allow one DFS AP
to coexist with an AP on a different non-DFS channel.

Advertise radar_detect_widths for this combination and set
radar_detect_chan_limit_override so cfg80211/mac80211 registration
validation accepts the explicit opt-in.

Reuse radar_detect_widths from the single-channel combination to keep
the advertised DFS widths consistent without maintaining separate masks.

This opt-in applies to variants with support_dual_stations enabled:
qca6390 hw2.0, wcn6855 hw2.0, wcn6855 hw2.1, qca2066 hw2.1, and
qca6698aq hw2.1.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 293f89e48e2a..7338fdc157dd 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10566,6 +10566,14 @@ static int ath11k_mac_setup_iface_combinations(struct ath11k *ar)
 		combinations[1].beacon_int_min_gcd = 100;
 		combinations[1].max_interfaces = ab->hw_params.num_vdevs;
 		combinations[1].num_different_channels = 2;
+		combinations[1].radar_detect_widths = combinations[0].radar_detect_widths;
+		/*
+		 * Opt in to DFS-capable multi-channel ifcomb validation.
+		 * This combo supports one DFS AP + one non-DFS AP concurrency;
+		 * runtime CAC/radar enforcement handles the single-detector
+		 * limitation.
+		 */
+		combinations[1].radar_detect_chan_limit_override = true;
 	}
 
 	if (p2p) {
-- 
2.25.1

