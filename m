Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057494;
	b=f+t3aBN3Vadxy3USBSy+1i/syiTTXc8DYxUV7SSFoHX+tp0d8YZrFocR5No+73KLz96Z
	 Qf0VqE0P6dPPwIqfUAyUeFr2dewNidX/ZXSlo/lpetOL500VAdRsFtiuHv1gc5xPL+0zm
	 t/QGE+caGbKgA87peCoKh9TkdRLNgl/Y+RsQp8ry4ZpKjDcbiicLBCfCIZhgKSuF9sjIq
	 LTjqQ2UMumgL0wCTJe9JSlE/yJ+vjjcvDcBn8XFT9f29BpyWioke3Y91gwMx3VVXncNfj
	 KPWwofbA5gmrVtJ4XrGof0wPz8uG08JbVrBRCEW28gSi/iknh93dQIEs4itMDc96Ngw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057494;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=06FydRjdUj2kKayDV8omxzIZdtOgeV7jKcMX2cQqRBs=;
	b=G9XCB9tAl4Zm9XiftySa3iBU9ki72Gdxg9/A3BtQ7LdNAtJdnUjlxZQMykxDiz3WyM1o
	 FrHTg/WrAfqe+sxGNksk4dzsnb6dIu5GuBW3hAPxs+oLbE9YHvLQ5gv1jSgxvLcn2or9v
	 8sHwwFqgRYTZChK11TPZKBqedi/neNMDuq5jAfeCMkCcO3ic/aFbE2K0J2nScaFL0+7eN
	 qclnPL+dZe50Oi6NcziTqzUpJ3Sw1dca/v0qpVwhJdrrR/6L2NMcZxXhB4Mv9jghSZVI2
	 /4GbFvLnZbzokR2FJp9czMwXfobRW1N+QPTwkpS6NfJro/exv7GlOJtbby6dNMT2o+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c2GBSsJL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcpk+ewo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5051606A32C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5051606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c2GBSsJL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcpk+ewo
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjpOI2190715
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=06FydRjdUj2
	kKayDV8omxzIZdtOgeV7jKcMX2cQqRBs=; b=c2GBSsJLcHQCz+fNJZn10tWj2WY
	WszP1jGL4t1XfkXaJcmNHpvNDNA2TVXZkAY45G9sPcug2U+NE9FN5Yfo2q21//RR
	lLy6K35D8S+PmbuBpTsh6h5BHGDzsM/bZKrcOBVn2FIoL4TfH9loJsASjHHDwduH
	hq1GXYQUb66W1Q/27feDoyV9s89cTak2V8TEd0lw4pqhjh5Vp8RgGQukW0pMgrrY
	6rszS1XhqeyDO3Oc1WGMVEGkmpLNphwZy3tr5BdXS2+rR5B+rtAjpHFhVF8wMTfO
	WtQVXAy/79QJPLZe3V9DrMhppESMlwO8Mtmog95r42Ju0qCoc7O/Us/9JPw==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dsm6x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:32 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-862a2ece202so11544733a34.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057492; x=1796662292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=06FydRjdUj2kKayDV8omxzIZdtOgeV7jKcMX2cQqRBs=;
        b=gcpk+ewoVyy02XiLKzD93tQGQ9UtK//7nEnwsb+jn1WsauGNAGnK+g0mrgFaGCJHMC
         A4ULyd54EOEyU+pXOWyMHfBivPOD8plJG2i5nqUUMTHp5CuitBa1oFsYkx9SYsn4r5YB
         DO+ifOnyAy6KCXUhUxZOMWUFz1mrJLGi5t8bRcpc5jscZnzb7edXmwFzV61/Wvh6u9tA
         uFgEszUTmm8+f1kPYk6zSJuUGEhp4tEP2DnQ3SJ7jrJELdGmOqoxX5ZxDIfTfQOFiHNU
         8O8xKOXABbE1LiqOG+0DnF6IGu8KgTactNitnxYrxbu+yEKf1cUYfHDMiMmKqT9sD3NI
         /TQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057492; x=1796662292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=06FydRjdUj2kKayDV8omxzIZdtOgeV7jKcMX2cQqRBs=;
        b=uOpdFSdfrPVJMGuXCeYmSHiMtJfOSBhgj7SK+xR3mrbOUuqP3DQnjCx3kvSsPwe/iI
         OKg7lmrthVwFB6j7+XUQu615kMmZcFO1y4tdmYe6F0btX7VVrCI5fkZMkVJdNrCCD/hp
         RaN44keTdKc7OiJ6CXOVYWqnMKoahg7/JJPNvJpSdCdpv30A/JLEOXEt8XOxEfHsG5hQ
         /BXno9CYvdl4o54v8jX0Ha7I+z+rbVryn3SlseiPvSe83rVJLW6CXWm8GOqQ4tiAv4hy
         TIH73UycJfilm5R2zLs8CSQObIM7OIlt5sMGt2s4Ir11sLpXUeoj9sRHzRm19rjPhw/T
         8IwA==
X-Gm-Message-State: APuU4Z/1v644ygWu4+AefAOjNLZ0rVCmfO7JYG/FLjQEFTFKNLO2EuWu
	1+JsQgVZH5V3jpAdA8L9xQiL7T0fuymMTuGJDB/wM0VzsbybTJNozAD2koY280kNRBlKg5lv1iQ
	9UwNpm9OkXdl5Sgfe55Hl+JozxM7Brfvmu2nKZElcFNI3OQC3bclk+4B4pTOGhRo3jt7vLg==
X-Gm-Gg: AZFdTZfFek2Q41dCzHX54s+qy0jGQCAIrLg56Jpviso1BHIMHGBy2TowpnWsTJZznCV
	SrEqDvJquqd3dFEBmPOLBPIRzq0sDyQ5yeB7N60YSluMqC5VG483FP9SXZzgvVtZnY/E4nAItCf
	BffKKjEvyKGMKynu3Zx2WgTBLM/xEXe8q0X8GnWBRj0XB7w4wvmV7dSdjGen3ncFLsJobcgOaq8
	1r2KS3hxt3wEnX7EKyfGPdiVCF+76RZDWGQdOdfwBAY3kYl2wbXbQrkVOm/e7JDomCrL6kiXI6Y
	2DCgk2aZ5O6g2ZQH8OQufs/ZxmeEib+gvv5t6fQTKTuw6E5CKGS1V48tLjovtjGXcxYybJgndC2
	o7kkgza3UUg3nyXK0rHfgZz/mFFnoshaUXWwkQ6F2F04mHqF5VGpk6GvGfkN2AJk7ZBUFS58sgW
	IX/YWoaTtjtY4=
X-Received: by 2002:a05:6830:a208:10b0:863:3892:70f1 with SMTP id 46e09a7af769-86338927985mr18561319a34.27.1796057491734;
        Mon, 30 Nov 2026 08:51:31 -0800 (PST)
X-Received: by 2002:a05:6830:a208:10b0:863:3892:70f1 with SMTP id 46e09a7af769-86338927985mr18561293a34.27.1796057491180;
        Mon, 30 Nov 2026 08:51:31 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:30 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 02/21] wifi: nl80211/cfg80211: extend NAN function and configuration for discovery offload
Date: Mon, 30 Nov 2026 22:20:49 +0530
Message-Id: <20261130165108.3137042-3-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: lQKiMeLrD9ARzFPE9Z8GPBO_NK_Vw3e6
X-Proofpoint-GUID: lQKiMeLrD9ARzFPE9Z8GPBO_NK_Vw3e6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX52m7MS5T3zTu
 FWo2GMFJynuo8bVRJKTeue/ZhIvikNoaOBcX7UoIbG/e9D/3td/+D7cn0ar6qct3w4nzVgwLhHc
 2CCvU2u790kcfSM+4PilOQKTBLBJ3/893qKHQMMiNXdJpLi0zjV/esDqGythuCFoeDNHuwbGGtI
 MO3Pgr23aNO5DefEc9/0C3TygsYKSzai7Qn0gWY1STlbPqIpmAnXeUFTO3B373/aRzshrYbMKoQ
 GLurBozmqdahjsUn06YL+upQgDSE62IHImi0XIr7UClF9OqkQ2AHku4RARxuXsF7hKI5aXqDzrx
 1D5AHDmeWkSkdvXznPSSCgY6oVVkQie5vXV9n5EYMZvaDLSChQLdq1VhwdzuWQQcKug1m8SCYw2
 0bMXCtIN4Ux0L22WDT4t+9FkT8V+iJe7XMmD7B25+8zq6XO7C3lZj6vogpEH3kNy9u6EVq61/g3
 sZ0deziX2q+PtlVjDVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX6MdsRl/Q8F4h
 HiyRPmOLx3sbhUHTkDxckQc4jrcb5ZfTS6y7niql4WgD9+rvZa6gWZ9/UXhtd5ZSYXwPPBoik6z
 ox7HtFuUf0/YnwNtmGg4LLpH3kGbncw=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0da994 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Gx1jd3SvvzcaTJcscWsA:9 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

Allow userspace to provide the NAN service parameters needed by an
offloaded Discovery Engine. Add flags for the SDEA Data Path Required,
Security Required, and GTK Required bits, and attributes for pairing
bootstrapping methods, supported NAN cipher suite IDs, and the ND-PMK.
Require SECURE_NAN for security-related service parameters, and validate
CSID arrays and ND-PMK lengths in the netlink policy.

Pairing Setup and NPK/NIK Caching are device capabilities advertised in
the Device Capability Extension attribute, so carry them in NAN config.
Accept these flags only when the Discovery Engine is offloaded and
SECURE_NAN is supported.

Store ND-PMK material in dynamically sized memory, free it with
kfree_sensitive(), and clear the ADD_NAN_FUNCTION request skb because
it may contain key material.

Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       |  25 ++++++++
 include/uapi/linux/nl80211.h |  35 ++++++++++
 net/wireless/nl80211.c       | 120 ++++++++++++++++++++++++++++++++++-
 net/wireless/util.c          |   2 +
 4 files changed, 181 insertions(+), 1 deletion(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index c166f97dcf81..8e493f8a1f06 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4249,6 +4249,8 @@ struct cfg80211_nan_band_config {
  *	notifications.
  * @instant_comm: if true, start Instant Communication (IC) as defined in
  *	Chapter 13 of the Wi-Fi Aware Specification v4.0.
+ * @pairing_setup: if true, enable NAN pairing setup.
+ * @pairing_npk_caching: if true, enable NPK/NIK caching.
  * @band_cfgs: array of band specific configurations, indexed by
  *	&enum nl80211_band values.
  * @extra_nan_attrs: pointer to additional NAN attributes.
@@ -4265,6 +4267,8 @@ struct cfg80211_nan_conf {
 	u8 discovery_beacon_interval;
 	bool enable_dw_notification;
 	bool instant_comm;
+	bool pairing_setup;
+	bool pairing_npk_caching;
 	struct cfg80211_nan_band_config band_cfgs[NUM_NL80211_BANDS];
 	const u8 *extra_nan_attrs;
 	u16 extra_nan_attrs_len;
@@ -4441,6 +4445,19 @@ struct cfg80211_nan_func_filter {
  * @num_tx_filters: length of &tx_filters.
  * @instance_id: driver allocated id of the function.
  * @cookie: unique NAN function identifier.
+ * @data_path_required: if true, the SDEA Data Path Required bit is set.
+ * @security_required: if true, the SDEA Security Required bit is set. Requires
+ *	@data_path_required and %NL80211_EXT_FEATURE_SECURE_NAN.
+ * @gtk_required: if true, the SDEA GTK Required bit is set for GTK protection
+ *	of group-addressed data frames. Requires
+ *	%NL80211_EXT_FEATURE_SECURE_NAN.
+ * @pairing_bootstrap_methods: bitmap of supported NAN pairing
+ *	bootstrapping methods per the Wi-Fi Aware Specification Table 9-321.
+ * @csids: array of u32 NAN Cipher Suite ID (CSID) selectors supported by
+ *	this service. See the Wi-Fi Aware Specification for cipher suite values.
+ * @num_csids: number of entries in @csids.
+ * @nd_pmk: pointer to the pre-shared NAN Data Path PMK (ND-PMK).
+ * @nd_pmk_len: length of @nd_pmk in bytes; depends on the cipher suite.
  */
 struct cfg80211_nan_func {
 	enum nl80211_nan_function_type type;
@@ -4467,6 +4484,14 @@ struct cfg80211_nan_func {
 	u8 num_rx_filters;
 	u8 instance_id;
 	u64 cookie;
+	bool data_path_required;
+	bool security_required;
+	bool gtk_required;
+	u16 pairing_bootstrap_methods;
+	u32 *csids;
+	u8 num_csids;
+	const u8 *nd_pmk;
+	u8 nd_pmk_len;
 };
 
 /**
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 439a08654274..d81cefd1707f 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -7849,6 +7849,23 @@ enum nl80211_nan_func_term_reason {
  *	Its type is u8 and it cannot be 0.
  * @NL80211_NAN_FUNC_TERM_REASON: NAN function termination reason.
  *	See &enum nl80211_nan_func_term_reason.
+ * @NL80211_NAN_FUNC_DATA_PATH_REQUIRED: flag attribute. Sets the SDEA "Data
+ *	Path Required" bit.
+ * @NL80211_NAN_FUNC_SECURITY_REQUIRED: flag attribute. Sets the SDEA
+ *	"Security Required" bit. Requires @NL80211_NAN_FUNC_DATA_PATH_REQUIRED
+ *	and %NL80211_EXT_FEATURE_SECURE_NAN.
+ * @NL80211_NAN_FUNC_GTK_REQUIRED: flag attribute. Sets the SDEA "GTK
+ *	Required" bit for GTK protection of group-addressed data frames.
+ *	Requires %NL80211_EXT_FEATURE_SECURE_NAN.
+ * @NL80211_NAN_FUNC_PAIRING_BOOTSTRAP_METHODS: u16 bitmap of supported
+ *	NAN pairing bootstrapping methods as defined in Wi-Fi Aware
+ *	specification Table 9-321. Each bit corresponds to one method. Requires
+ *	%NL80211_EXT_FEATURE_SECURE_NAN.
+ * @NL80211_NAN_FUNC_CSIDS: a set of u32 NAN Cipher Suite ID (CSID)
+ *	selectors supported by this service. Requires
+ *	%NL80211_EXT_FEATURE_SECURE_NAN.
+ * @NL80211_NAN_FUNC_ND_PMK: pre-shared NAN Data Path PMK (ND-PMK); its length
+ *	depends on the cipher suite. Requires %NL80211_EXT_FEATURE_SECURE_NAN.
  *
  * @NUM_NL80211_NAN_FUNC_ATTR: internal
  * @NL80211_NAN_FUNC_ATTR_MAX: highest NAN function attribute
@@ -7871,6 +7888,12 @@ enum nl80211_nan_func_attributes {
 	NL80211_NAN_FUNC_TX_MATCH_FILTER,
 	NL80211_NAN_FUNC_INSTANCE_ID,
 	NL80211_NAN_FUNC_TERM_REASON,
+	NL80211_NAN_FUNC_DATA_PATH_REQUIRED,
+	NL80211_NAN_FUNC_SECURITY_REQUIRED,
+	NL80211_NAN_FUNC_GTK_REQUIRED,
+	NL80211_NAN_FUNC_PAIRING_BOOTSTRAP_METHODS,
+	NL80211_NAN_FUNC_CSIDS,
+	NL80211_NAN_FUNC_ND_PMK,
 
 	/* keep last */
 	NUM_NL80211_NAN_FUNC_ATTR,
@@ -8012,6 +8035,16 @@ enum nl80211_nan_band_conf_attributes {
  *	Wi-Fi Aware Specification v4.0.
  *	%NL80211_NAN_CONF_DISCOVERY_BEACON_INTERVAL must be set as well.
  *	This is a flag attribute.
+ * @NL80211_NAN_CONF_PAIRING_SETUP: flag attribute. Enables NAN pairing setup
+ *	and is advertised as "Pairing Setup Enabled" in the DCEA. Only valid for
+ *	devices that offload the NAN Discovery Engine (i.e. without
+ *	%NL80211_NAN_CAPA_USERSPACE_DE) and requires
+ *	%NL80211_EXT_FEATURE_SECURE_NAN.
+ * @NL80211_NAN_CONF_PAIRING_NPK_CACHING: flag attribute. Enables NPK/NIK
+ *	caching and is advertised as "NPK/NIK Caching Enabled" in the DCEA. Only
+ *	valid for devices that offload the NAN Discovery Engine (i.e. without
+ *	%NL80211_NAN_CAPA_USERSPACE_DE) and requires
+ *	%NL80211_EXT_FEATURE_SECURE_NAN.
  * @NUM_NL80211_NAN_CONF_ATTR: Internal.
  * @NL80211_NAN_CONF_ATTR_MAX: Highest NAN configuration attribute.
  *
@@ -8028,6 +8061,8 @@ enum nl80211_nan_conf_attributes {
 	NL80211_NAN_CONF_DISCOVERY_BEACON_INTERVAL,
 	NL80211_NAN_CONF_NOTIFY_DW,
 	NL80211_NAN_CONF_INSTANT_COMM,
+	NL80211_NAN_CONF_PAIRING_SETUP,
+	NL80211_NAN_CONF_PAIRING_NPK_CACHING,
 
 	/* keep last */
 	NUM_NL80211_NAN_CONF_ATTR,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 7de50c9d98d1..61163ad63ea1 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -451,6 +451,34 @@ static int validate_nan_cluster_id(const struct nlattr *attr,
 	return 0;
 }
 
+static int validate_nan_csids(const struct nlattr *attr,
+			      struct netlink_ext_ack *extack)
+{
+	unsigned int len = nla_len(attr);
+
+	if (!len || len % sizeof(u32)) {
+		NL_SET_ERR_MSG_ATTR(extack, attr,
+				    "CSIDs must be a non-empty array of u32 values");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int validate_nan_pmk(const struct nlattr *attr,
+			    struct netlink_ext_ack *extack)
+{
+	unsigned int len = nla_len(attr);
+
+	if (len != WLAN_PMK_LEN && len != WLAN_PMK_LEN_SUITE_B_192) {
+		NL_SET_ERR_MSG_ATTR(extack, attr,
+				    "ND-PMK length must be 32 or 48 octets");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static int validate_nan_avail_blob(const struct nlattr *attr,
 				   struct netlink_ext_ack *extack)
 {
@@ -806,6 +834,8 @@ nl80211_nan_conf_policy[NL80211_NAN_CONF_ATTR_MAX + 1] = {
 		NLA_POLICY_RANGE(NLA_U8, 50, 200),
 	[NL80211_NAN_CONF_NOTIFY_DW] = { .type = NLA_FLAG },
 	[NL80211_NAN_CONF_INSTANT_COMM] = { .type = NLA_FLAG },
+	[NL80211_NAN_CONF_PAIRING_SETUP] = { .type = NLA_FLAG },
+	[NL80211_NAN_CONF_PAIRING_NPK_CACHING] = { .type = NLA_FLAG },
 };
 
 static const struct netlink_range_validation nl80211_punct_bitmap_range = {
@@ -1353,6 +1383,16 @@ nl80211_nan_func_policy[NL80211_NAN_FUNC_ATTR_MAX + 1] = {
 	[NL80211_NAN_FUNC_TX_MATCH_FILTER] = { .type = NLA_NESTED },
 	[NL80211_NAN_FUNC_INSTANCE_ID] = { .type = NLA_U8 },
 	[NL80211_NAN_FUNC_TERM_REASON] = { .type = NLA_U8 },
+	[NL80211_NAN_FUNC_DATA_PATH_REQUIRED] = { .type = NLA_FLAG },
+	[NL80211_NAN_FUNC_SECURITY_REQUIRED] = { .type = NLA_FLAG },
+	[NL80211_NAN_FUNC_GTK_REQUIRED] = { .type = NLA_FLAG },
+	[NL80211_NAN_FUNC_PAIRING_BOOTSTRAP_METHODS] = { .type = NLA_U16 },
+	[NL80211_NAN_FUNC_CSIDS] =
+		NLA_POLICY_VALIDATE_FN(NLA_BINARY, validate_nan_csids,
+				       U8_MAX * sizeof(u32)),
+	[NL80211_NAN_FUNC_ND_PMK] =
+		NLA_POLICY_VALIDATE_FN(NLA_BINARY, validate_nan_pmk,
+				       WLAN_PMK_LEN_SUITE_B_192),
 };
 
 /* policy for Service Response Filter attributes */
@@ -17261,6 +17301,27 @@ static int nl80211_parse_nan_conf(struct wiphy *wiphy,
 		}
 	}
 
+	if (attrs[NL80211_NAN_CONF_PAIRING_SETUP] ||
+	    attrs[NL80211_NAN_CONF_PAIRING_NPK_CACHING]) {
+		if (wiphy->nan_capa.flags & WIPHY_NAN_FLAGS_USERSPACE_DE) {
+			NL_SET_ERR_MSG(info->extack,
+				       "Pairing configuration requires an offloaded NAN Discovery Engine");
+			return -EOPNOTSUPP;
+		}
+
+		if (!wiphy_ext_feature_isset(wiphy,
+					     NL80211_EXT_FEATURE_SECURE_NAN)) {
+			NL_SET_ERR_MSG(info->extack,
+				       "Pairing configuration requires SECURE_NAN");
+			return -EOPNOTSUPP;
+		}
+	}
+
+	conf->pairing_setup =
+		nla_get_flag(attrs[NL80211_NAN_CONF_PAIRING_SETUP]);
+	conf->pairing_npk_caching =
+		nla_get_flag(attrs[NL80211_NAN_CONF_PAIRING_NPK_CACHING]);
+
 out:
 	if (!conf->band_cfgs[NL80211_BAND_5GHZ].chan &&
 	    (!conf->bands || conf->bands & BIT(NL80211_BAND_5GHZ))) {
@@ -17599,6 +17660,62 @@ static int nl80211_nan_add_func(struct sk_buff *skb,
 			goto out;
 	}
 
+	func->data_path_required =
+		nla_get_flag(tb[NL80211_NAN_FUNC_DATA_PATH_REQUIRED]);
+	func->security_required =
+		nla_get_flag(tb[NL80211_NAN_FUNC_SECURITY_REQUIRED]);
+	func->gtk_required = nla_get_flag(tb[NL80211_NAN_FUNC_GTK_REQUIRED]);
+
+	if (func->security_required && !func->data_path_required) {
+		NL_SET_ERR_MSG(info->extack,
+			       "SDEA Security Required requires Data Path Required");
+		err = -EINVAL;
+		goto out;
+	}
+
+	if (func->security_required || func->gtk_required ||
+	    tb[NL80211_NAN_FUNC_PAIRING_BOOTSTRAP_METHODS] ||
+	    tb[NL80211_NAN_FUNC_CSIDS] || tb[NL80211_NAN_FUNC_ND_PMK]) {
+		if (!wiphy_ext_feature_isset(wdev->wiphy,
+					     NL80211_EXT_FEATURE_SECURE_NAN)) {
+			NL_SET_ERR_MSG(info->extack,
+				       "Security attributes require SECURE_NAN");
+			err = -EOPNOTSUPP;
+			goto out;
+		}
+
+		if (tb[NL80211_NAN_FUNC_PAIRING_BOOTSTRAP_METHODS])
+			func->pairing_bootstrap_methods =
+				nla_get_u16(tb[NL80211_NAN_FUNC_PAIRING_BOOTSTRAP_METHODS]);
+
+		if (tb[NL80211_NAN_FUNC_CSIDS]) {
+			int len = nla_len(tb[NL80211_NAN_FUNC_CSIDS]);
+			int n = len / sizeof(u32);
+
+			func->csids =
+				kmemdup(nla_data(tb[NL80211_NAN_FUNC_CSIDS]),
+					len, GFP_KERNEL);
+			if (!func->csids) {
+				err = -ENOMEM;
+				goto out;
+			}
+			func->num_csids = n;
+		}
+
+		if (tb[NL80211_NAN_FUNC_ND_PMK]) {
+			int len = nla_len(tb[NL80211_NAN_FUNC_ND_PMK]);
+
+			func->nd_pmk =
+				kmemdup(nla_data(tb[NL80211_NAN_FUNC_ND_PMK]),
+					len, GFP_KERNEL);
+			if (!func->nd_pmk) {
+				err = -ENOMEM;
+				goto out;
+			}
+			func->nd_pmk_len = len;
+		}
+	}
+
 	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
 	if (!msg) {
 		err = -ENOMEM;
@@ -21208,7 +21325,8 @@ static const struct genl_small_ops nl80211_small_ops[] = {
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
 		.doit = nl80211_nan_add_func,
 		.flags = GENL_ADMIN_PERM,
-		.internal_flags = IFLAGS(NL80211_FLAG_NEED_WDEV_UP),
+		.internal_flags = IFLAGS(NL80211_FLAG_NEED_WDEV_UP |
+					 NL80211_FLAG_CLEAR_SKB),
 	},
 	{
 		.cmd = NL80211_CMD_DEL_NAN_FUNCTION,
diff --git a/net/wireless/util.c b/net/wireless/util.c
index f487c3c72df2..d9d35f465785 100644
--- a/net/wireless/util.c
+++ b/net/wireless/util.c
@@ -2878,6 +2878,8 @@ void cfg80211_free_nan_func(struct cfg80211_nan_func *f)
 	kfree(f->serv_spec_info);
 	kfree(f->srf_bf);
 	kfree(f->srf_macs);
+	kfree(f->csids);
+	kfree_sensitive(f->nd_pmk);
 	for (i = 0; i < f->num_rx_filters; i++)
 		kfree(f->rx_filters[i].filter);
 
-- 
2.34.1

