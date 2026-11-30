Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057508;
	b=RchY0btUPF1VKW1vPJWtlIPeR83p66+DU+YluumEZUJUrPs45iEzxowspn3KrdfUwR65
	 OYvVa1w86J45gb+3sl7xeHUC5EjqvTrbcN9HknS8Xyw7fTHAr89+WD5cW0AbcGfS3GnHt
	 mrxCqNOwgrp/t9SCfQ8eUCN9j4gh26Tc3mKfMbzXwHYZSZcL3fzffes93cVO0F991A3Cq
	 5C/KZ6VojPCD+iqIhWGLCnNIHPCXqCL50Rx+KMfT2bSO+hvnpaDjwsAKk2ddPMVv37z5O
	 G7XCbcij+ahzgqlU4d8fFfAoF+KZlgCxUYnsc27paYC7MvDn4427jg5saJJSKaqlhJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3yCjuA3Mkr8rWpRyFbFyePTilAL0tD3vWIGFk9bpuYc=;
	b=Ph8CZKzGOyjO9sTBzXs21o1JRX1kafVepofEY4DAJ+MQP9s9hg3B7woufWlqNVdnNLV5
	 O0qj+QBQGSdYcE7X3Sn24Tkmuz+qGB7BxF6Etwmj+iUfKkKVhj+l+Nq4VbaPTr24fo6rc
	 FASOePDvy82LUaUVvniQfNISwFLJ7PcNCPEwseh/e9oo1w1+tsuYr6Ee1FTGKwPeLrpD5
	 MmliwZmZrB9bIxqmdl7ftKYm5jxgoL6ZRgIwE3oyoxeiGBfuLqmcGOXSXnD8CQzhDOF1f
	 yD8c+OCIdjpSCb0qqvy97CgdY10VLFj//wXM6GHZHpCpOAG+6ed8flDYty+MPgdDp1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvPE1kDq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YLN+3IYT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A6D606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A6D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvPE1kDq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YLN+3IYT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjtrN3449318
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3yCjuA3Mkr8
	rWpRyFbFyePTilAL0tD3vWIGFk9bpuYc=; b=PvPE1kDqTLtcM14pxJ/qp5t4Mtb
	oibJLuhOtR+xhMqkRhJgns/E7QwKH6uWBuvW5mpGlLPAZqvcuWCBp1Z3OuQJUZae
	RIKKzdA8Na+KFZm9EoLj+p6ZoeQsZFLlI1enQXinB0n5qjsf1IGbUzHbxXJGIvU5
	7a40idfEt3KYWdX0UabrgyxI4gfHM6ngx8UKqv9OPRgsB5lkuyQr7lYfZJsE8RGS
	Mt8v9jdQAqgOItXqWz30FA1cQRMvJBjQHa07nNJKCM0mABsBlYIg4oW5MUMS7y9n
	nK9JDhMycYwrIglVRPDatfNoQiKP1tdpi0fjW1aNBKRjT8rQNwAKP8NaU5Q==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud95tk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:47 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862bdb93612so12546984a34.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057506; x=1796662306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yCjuA3Mkr8rWpRyFbFyePTilAL0tD3vWIGFk9bpuYc=;
        b=YLN+3IYT5i8/UbM90sgOsL3Xj9tmeSLnpx0xWTECE/Hb8O6h28oOz7MVxFhvlU7Uex
         Y8JcWtQReRWBYkM6oXq3TyK0ShrehNXy2vD+saGUPVUs0FSEOYjlLsoYJ31X/dLf6FeS
         /2V1d+kh1ZenKwGAFcWKkv8S7aFZMmXTZ/cBODGN1KPF8A0ahLulbx307VILGdqNgHdb
         o/btgaxTQw5Jz3G+ckN5OOHrYWqqK0o6WFk1Fk3CtmrWqizq1beHDQHIVhs8+KaK0HMw
         A5hQIt31TIePrJZ+ndJ1rrWVAnMuKc6wCo+MF0CFvjXwN8aS6sBIYb+OD2PMAvmMM/ll
         HBcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057506; x=1796662306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3yCjuA3Mkr8rWpRyFbFyePTilAL0tD3vWIGFk9bpuYc=;
        b=mTI3y6QTsR8ccdu3VgCuY6rzRG85V9dhqhd7IU1alDZB5E/ZSMSs2vhZImzM7cz5jf
         ziSE8TzYE+jsavmSvlBOHHddw0gzmVHnhMck+8KqPFosItvYcKEP0JVatHVdKU0/HF7l
         Z3dZlmFVOSrDnl21F7Oevvq0l7O9e5FXJ7KqdkRaz3bDzLMbnqRewi7C/5PxN2K9xsL8
         bX6OQSNLy+MiEQ4F3A3HbiL58WJONt72flU1JsiPSRXnb0a3AFurjM1YcxHB8oTLt4Gr
         xiPV5dosSSX8QY3stXyPwXkSBTLnB/shws32Qw33PafMoBwfwcEv2V17QT8atdulOgmU
         4Erg==
X-Gm-Message-State: APuU4Z8X8adYJ1jMiIapzNvT3ESv2NYvhg/1EmbPppRQDGKeeUlpSEGJ
	LOIkChMpsP2uggQNsOzPffu2uvPyQdymd6Gc3rfKnsjzncdssdsNA8ZKjyhVIkMnEkPMiqYIM9/
	zWC8zyg+Ffxvw9YbP2VNncnSGBmU2r5Zhs+8VO7AM/I9TWpxevKCA1UQBOJns/SgreN3iPg==
X-Gm-Gg: AZFdTZdDX5khYnXeHfXgh6kCjB1PxJeq+/oK9UIXNNWTH2mzqfKu08hgWYelhOiof8D
	i0kxWOQP7mzm1QczQmmlZUcSgkTs1HpUmXKKtS2RQGvPFOwebHVCDNLtXHMrMLrWz3ygXZdKW0M
	ITaMRM59SzVtumqFgHw4x/TV4YhzsWJWbZIRxIhKd3dzAABrtGgQhOON1H4LorLSqJbvh9b2z3C
	NvbnRqm9u9KwCYXp6Ugh8jxa5lKfw4g9wdaYPDr9MkpBvxqpBY7I941VtYI/1ZVsePNtv28YWsy
	C9lYmB68E+kZfTxljUMxpyxfqxuFTOjdARnDnlNdT9SDLuvEAyhcVopPZudPhjQ57iUD2e/cXd6
	x7vyre7jQtcF4Ak2Wk3J6wCLkow6LgIi9RVUssjqNN4OlOv3BC7lewS+dHmZJbDgI+ltXZALt
X-Received: by 2002:a05:6830:2e01:b0:862:ca3f:37f8 with SMTP id 46e09a7af769-8630927fc7emr26713283a34.26.1796057506215;
        Mon, 30 Nov 2026 08:51:46 -0800 (PST)
X-Received: by 2002:a05:6830:2e01:b0:862:ca3f:37f8 with SMTP id 46e09a7af769-8630927fc7emr26713252a34.26.1796057505697;
        Mon, 30 Nov 2026 08:51:45 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:45 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 07/21] wifi: nl80211/cfg80211: add support for discovery-based NAN ranging
Date: Mon, 30 Nov 2026 22:20:54 +0530
Message-Id: <20261130165108.3137042-8-shivani.baranwal@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130165108.3137042-1-shivani.baranwal@oss.qualcomm.com>
References: <20261130165108.3137042-1-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX1TQ1OBeZSBtc
 v1nTfOb2TQ0CDLIF6MDUe2BEdeAhyqxe6Zq6N9WWR114SBr/aTrEOXPNi2Ui5DST6vXe3C8HeSm
 TKe1JhUDjSCSjKWq+s47u2I72cqLmxw=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0da9a3 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=2s2x4PUL6IrAc1E_zlUA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX23DzdYk0YdJy
 DgtQw1y52MLnswlIhspDI/Q47YvmktZEQYVOXZ427e5Z1fABB5sXhT7A5Jh3YD+p1EksbGy3ZW2
 pDpTle25cwKlFtHb5o3vGea1P8i29BRNG6YoJhYi94RhEoGglSyzo0oTcrZ/P3D0XDM772lugTD
 uctg1A2zKsvAzDmRx5iWXu+irjYZ+C1a5DBOln3HscBE7QY1BgWa6Lqa9vcKf7/UeCHEXuit1Z+
 Vl0lcpb7c7tIxQiG4wHbbpv+Hy4jUvwCBeUElhEfy6DNFYVG6c2p+TE6VrCZUfuL4By08H5dd/w
 yOiH/JjF5C2l+gLcxKNlp+Mi+VBVReJYuGgzMnhrTmaDXiJaZ5jOVfULI4kVmQQnG/IwKYdZEZE
 BDwyQUm9EqpT01X5RWdWARZYcSH5iQDAzg5+0qkEiqnc8JXDxyOB6BoRO8B2Gxh20QGBMD1x45f
 NglJwr7+zeiAmvdkMbA==
X-Proofpoint-GUID: JzvdyJTa2LqH5UodjP1xYeiuCrWKZGYe
X-Proofpoint-ORIG-GUID: JzvdyJTa2LqH5UodjP1xYeiuCrWKZGYe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

From: Kavita Kavita <kavita.kavita@oss.qualcomm.com>

Extend the NAN function configuration with ranging parameters such as
the ranging interval, geofence thresholds, FTM parameters, channel, and
range report request. Add the RANGING_REQUIRED flag to express the SDEA
ranging intent for the service.

Require the device to advertise NAN ranging offload and NAN FTM support
when RANGING_REQUIRED is set. Reject ranging parameters without that
flag so the driver and firmware receive an unambiguous ranging request.

Signed-off-by: Kavita Kavita <kavita.kavita@oss.qualcomm.com>
Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       |  23 ++++++++
 include/uapi/linux/nl80211.h |  25 +++++++++
 net/wireless/nl80211.c       | 102 +++++++++++++++++++++++++++++++++++
 3 files changed, 150 insertions(+)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 0c9616697da0..9d386803e101 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4458,6 +4458,20 @@ struct cfg80211_nan_func_filter {
  * @num_csids: number of entries in @csids.
  * @nd_pmk: pointer to the pre-shared NAN Data Path PMK (ND-PMK).
  * @nd_pmk_len: length of @nd_pmk in bytes; depends on the cipher suite.
+ * @ranging_required: if true, the SDEA Ranging Required bit is set.
+ * @ranging_interval: interval in milliseconds between two consecutive
+ *	ranging measurements, or 0 if not specified.
+ * @ingress_distance: inner geofence threshold in millimetres, or 0 if
+ *	not specified.
+ * @egress_distance: outer geofence threshold in millimetres, or 0 if
+ *	not specified.
+ * @ftms_per_burst: number of FTM frames per burst, or 0 if not specified.
+ * @preamble: PHY preamble for FTM frames, see &enum nl80211_preamble,
+ *	or %NL80211_PREAMBLE_LEGACY if not specified.
+ * @chandef_valid: if true, @chandef is valid.
+ * @chandef: channel definition for FTM ranging.
+ * @range_report: if true, a NAN Ranging Report is required after the FTM
+ *	session.
  */
 struct cfg80211_nan_func {
 	enum nl80211_nan_function_type type;
@@ -4492,6 +4506,15 @@ struct cfg80211_nan_func {
 	u8 num_csids;
 	const u8 *nd_pmk;
 	u8 nd_pmk_len;
+	bool ranging_required;
+	u32 ranging_interval;
+	u32 ingress_distance;
+	u32 egress_distance;
+	u8 ftms_per_burst;
+	enum nl80211_preamble preamble;
+	bool chandef_valid;
+	struct cfg80211_chan_def chandef;
+	bool range_report;
 };
 
 /**
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 248b41dfe648..6955dc5a28f5 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -7873,6 +7873,23 @@ enum nl80211_nan_func_term_reason {
  *	%NL80211_EXT_FEATURE_SECURE_NAN.
  * @NL80211_NAN_FUNC_ND_PMK: pre-shared NAN Data Path PMK (ND-PMK); its length
  *	depends on the cipher suite. Requires %NL80211_EXT_FEATURE_SECURE_NAN.
+ * @NL80211_NAN_FUNC_RANGING_REQUIRED: flag attribute. Sets the SDEA "Ranging
+ *	Required" bit. Requires %NL80211_NAN_CAPA_OFFLOAD_RANGING and NAN FTM
+ *	support, indicated by %NL80211_PMSR_FTM_TYPE_CAPA_ATTR_NAN_SUPPORT.
+ * @NL80211_NAN_FUNC_RANGING_INTERVAL: u32 attribute. Interval in
+ *	milliseconds between two consecutive ranging measurements.
+ * @NL80211_NAN_FUNC_INGRESS_DISTANCE: u32 attribute. Inner geofence
+ *	threshold in millimetres.
+ * @NL80211_NAN_FUNC_EGRESS_DISTANCE: u32 attribute. Outer geofence
+ *	threshold in millimetres.
+ * @NL80211_NAN_FUNC_FTMS_PER_BURST: u8 attribute. Number of FTM
+ *	frames per burst.
+ * @NL80211_NAN_FUNC_PREAMBLE: u32 attribute. PHY preamble type for
+ *	FTM frames (see &enum nl80211_preamble).
+ * @NL80211_NAN_FUNC_CHAN: channel definition for FTM ranging, nested,
+ *	using top-level attributes like %NL80211_ATTR_WIPHY_FREQ etc.
+ * @NL80211_NAN_FUNC_RANGE_REPORT: flag indicating that a NAN Ranging
+ *	Report is required after the FTM session.
  *
  * @NUM_NL80211_NAN_FUNC_ATTR: internal
  * @NL80211_NAN_FUNC_ATTR_MAX: highest NAN function attribute
@@ -7901,6 +7918,14 @@ enum nl80211_nan_func_attributes {
 	NL80211_NAN_FUNC_PAIRING_BOOTSTRAP_METHODS,
 	NL80211_NAN_FUNC_CSIDS,
 	NL80211_NAN_FUNC_ND_PMK,
+	NL80211_NAN_FUNC_RANGING_REQUIRED,
+	NL80211_NAN_FUNC_RANGING_INTERVAL,
+	NL80211_NAN_FUNC_INGRESS_DISTANCE,
+	NL80211_NAN_FUNC_EGRESS_DISTANCE,
+	NL80211_NAN_FUNC_FTMS_PER_BURST,
+	NL80211_NAN_FUNC_PREAMBLE,
+	NL80211_NAN_FUNC_CHAN,
+	NL80211_NAN_FUNC_RANGE_REPORT,
 
 	/* keep last */
 	NUM_NL80211_NAN_FUNC_ATTR,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index ba9cede5db55..5aed12783097 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -1396,6 +1396,16 @@ nl80211_nan_func_policy[NL80211_NAN_FUNC_ATTR_MAX + 1] = {
 	[NL80211_NAN_FUNC_ND_PMK] =
 		NLA_POLICY_VALIDATE_FN(NLA_BINARY, validate_nan_pmk,
 				       WLAN_PMK_LEN_SUITE_B_192),
+	[NL80211_NAN_FUNC_RANGING_REQUIRED] = { .type = NLA_FLAG },
+	[NL80211_NAN_FUNC_RANGING_INTERVAL] = { .type = NLA_U32 },
+	[NL80211_NAN_FUNC_INGRESS_DISTANCE] = { .type = NLA_U32 },
+	[NL80211_NAN_FUNC_EGRESS_DISTANCE] = { .type = NLA_U32 },
+	[NL80211_NAN_FUNC_FTMS_PER_BURST] = NLA_POLICY_MAX(NLA_U8, 31),
+	[NL80211_NAN_FUNC_PREAMBLE] =
+		NLA_POLICY_RANGE(NLA_U32, NL80211_PREAMBLE_LEGACY,
+				 NL80211_PREAMBLE_HE),
+	[NL80211_NAN_FUNC_CHAN] = NLA_POLICY_NESTED(nl80211_policy),
+	[NL80211_NAN_FUNC_RANGE_REPORT] = { .type = NLA_FLAG },
 };
 
 /* policy for Service Response Filter attributes */
@@ -17729,6 +17739,98 @@ static int nl80211_nan_add_func(struct sk_buff *skb,
 		}
 	}
 
+	func->ranging_required =
+		nla_get_flag(tb[NL80211_NAN_FUNC_RANGING_REQUIRED]);
+
+	if (!func->ranging_required &&
+	    (tb[NL80211_NAN_FUNC_RANGING_INTERVAL] ||
+	     tb[NL80211_NAN_FUNC_INGRESS_DISTANCE] ||
+	     tb[NL80211_NAN_FUNC_EGRESS_DISTANCE] ||
+	     tb[NL80211_NAN_FUNC_FTMS_PER_BURST] ||
+	     tb[NL80211_NAN_FUNC_PREAMBLE] ||
+	     tb[NL80211_NAN_FUNC_CHAN] ||
+	     tb[NL80211_NAN_FUNC_RANGE_REPORT])) {
+		NL_SET_ERR_MSG(info->extack,
+			       "NAN ranging parameters require RANGING_REQUIRED");
+		err = -EINVAL;
+		goto out;
+	}
+
+	if (func->ranging_required) {
+		const struct cfg80211_pmsr_capabilities *pmsr_capa =
+			rdev->wiphy.pmsr_capa;
+
+		if (!(wdev->wiphy->nan_capa.flags &
+		      WIPHY_NAN_FLAGS_OFFLOAD_RANGING) ||
+		    !pmsr_capa || !pmsr_capa->ftm.supported ||
+		    !pmsr_capa->ftm.type.nan_support) {
+			NL_SET_ERR_MSG(info->extack,
+				       "NAN ranging not supported by device");
+			err = -EOPNOTSUPP;
+			goto out;
+		}
+
+		if (tb[NL80211_NAN_FUNC_RANGING_INTERVAL])
+			func->ranging_interval =
+				nla_get_u32(tb[NL80211_NAN_FUNC_RANGING_INTERVAL]);
+
+		if (tb[NL80211_NAN_FUNC_INGRESS_DISTANCE])
+			func->ingress_distance =
+				nla_get_u32(tb[NL80211_NAN_FUNC_INGRESS_DISTANCE]);
+
+		if (tb[NL80211_NAN_FUNC_EGRESS_DISTANCE])
+			func->egress_distance =
+				nla_get_u32(tb[NL80211_NAN_FUNC_EGRESS_DISTANCE]);
+
+		if (tb[NL80211_NAN_FUNC_FTMS_PER_BURST]) {
+			func->ftms_per_burst =
+				nla_get_u8(tb[NL80211_NAN_FUNC_FTMS_PER_BURST]);
+			if (pmsr_capa->ftm.max_ftms_per_burst &&
+			    func->ftms_per_burst >
+			    pmsr_capa->ftm.max_ftms_per_burst) {
+				NL_SET_ERR_MSG_ATTR(info->extack,
+						    tb[NL80211_NAN_FUNC_FTMS_PER_BURST],
+						    "NAN FTMs per burst exceeds device limit");
+				err = -EINVAL;
+				goto out;
+			}
+		}
+
+		if (tb[NL80211_NAN_FUNC_PREAMBLE]) {
+			func->preamble =
+				nla_get_u32(tb[NL80211_NAN_FUNC_PREAMBLE]);
+			if (!(pmsr_capa->ftm.preambles & BIT(func->preamble))) {
+				NL_SET_ERR_MSG_ATTR(info->extack,
+						    tb[NL80211_NAN_FUNC_PREAMBLE],
+						    "NAN ranging: unsupported preamble");
+				err = -EINVAL;
+				goto out;
+			}
+		}
+
+		if (tb[NL80211_NAN_FUNC_CHAN]) {
+			/* Reuse info->attrs for chandef parsing; the original
+			 * contents are no longer needed.
+			 */
+			memset(info->attrs, 0,
+			       sizeof(*info->attrs) * (NL80211_ATTR_MAX + 1));
+			err = nla_parse_nested(info->attrs, NL80211_ATTR_MAX,
+					       tb[NL80211_NAN_FUNC_CHAN],
+					       nl80211_policy, info->extack);
+			if (err)
+				goto out;
+			err = nl80211_parse_chandef(rdev, info->extack,
+						    info->attrs,
+						    &func->chandef, false);
+			if (err)
+				goto out;
+			func->chandef_valid = true;
+		}
+
+		func->range_report =
+			nla_get_flag(tb[NL80211_NAN_FUNC_RANGE_REPORT]);
+	}
+
 	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
 	if (!msg) {
 		err = -ENOMEM;
-- 
2.34.1

