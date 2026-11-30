Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057538;
	b=blwaz/0DWshOlpfJbrm3MYUb4mdI5B3R+2rcU+xGjKsUfCAg8eZKxsmgo0Esmr1ITOCr
	 Rbc2vIQTkIShX1H39s8areN7BHacaOZoHJBMhxhhKA4oxiA1p8O00juVWqz+hy3tLedAs
	 PctBenntXAiyQ2qLneUCSDCoLLghaH11FctFFW27zhncz62X72wYLrUyCELGC5cABNUr7
	 5r2f1uEQThJL7qAv62iGpiSnfDVtPrBHEhhgT0yKhThU02q2DLbWijwQ5io7lyhP2s0BV
	 4GIvoPjV/uGjq0TDh7qqLZInTt7W05DoMggkJopV9cRwxoa08kGQYTPMHQrg7X7RkZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LBILGr73j7WwnsyvjyVNcPSvwJI2v6sPs0aRQaeDlZw=;
	b=3ZxxpzNV1IKhj+4CAqzO/D/tilVREe5SWZfrSa/fr+NSH4l06JBi8odhBtBmmesG2Npe
	 vFdYT2nNCQ8DqPqzJa2W3ZK2xLPuYjDPKdJMkP6JXv+gRl2F7qJrdFR4954fc+GnXkTu+
	 mvks1fo2R40kzG5t6mvPoZhXwV+gFJRHaKao5YIIlIWHBNXj2k1wd4tyR82pXPnC3kyQc
	 Zq4jnf0bqHl5U9MTfAYMX41kojUq3VwCN85mzwEgAx1OTjrHqofJVVCbuBETbiBImjn+3
	 nTb1NuKd9I1HQWljwKxM0Rw0nhOJlpCcctRwBpXmRc8zPml1SMMyZkFmK+vNmTcnhSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIEBCvvd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KmC/iG67";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65382606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65382606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIEBCvvd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KmC/iG67
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkGX12837547
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=LBILGr73j7W
	wnsyvjyVNcPSvwJI2v6sPs0aRQaeDlZw=; b=JIEBCvvdiIAkQqmF1Skmd5YdySO
	tY2sJyO5rMZsB/QOeJdEAgrwW9DO1JcR3H3pMAGpSVDnyGgr1DNtccI96RV2yhov
	JhXKtpfFN8Lk6pyNI0pUBioetv88IrEBG4S5jf3kAKCQjZP6nPn1a3YsV3HJaopN
	Rq8pTsLB7kNuXalKNWD0thVf3Hp97R12jaLMIiUTNkg+gVgytlvX++7P2FgOqlw6
	5VeGxVue+WAHBkn/vLCQuHgMg3CoG2ZzwRIOII0DBTAHzwn6ZeVogF/g+DjtAhqh
	BfBeHGR1Wn15MJgCRfzvr4ZS+pbeK42s0GpNYVyamRisxCMWvHqqihorxFg==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477jdub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:17 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-863475627f7so7240560a34.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057536; x=1796662336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBILGr73j7WwnsyvjyVNcPSvwJI2v6sPs0aRQaeDlZw=;
        b=KmC/iG67430Ej6fJh9Zomq7M/VLEr8+7O0k5nyus/90QoUAddAoXkKO7OWNPJxa/UG
         z3EuQ0eRI6TUQGjks5u5YnevZtxgs2ghDd7FBpgQaYaFlfxCmKzv7ieyajzxOV9zd3y+
         Cx0I5zCpLgcpowDFouytxGinvAIvp54cA75WI3tPAgJmCoXo3CN3H+4pF62w47E6DatN
         6pk5rbjvHIrhvP5luUYNbCzxB6S9pse6K6+YGyB2wtgj+3t3p9qiTZu261mLm/wE8wHF
         sk7sAYvHDplpZkXOAXDwCxpr+19X7SOsOrWlBpC2m944UGWsLvq1Irwcb1f5Jhk4nvke
         bEjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057536; x=1796662336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LBILGr73j7WwnsyvjyVNcPSvwJI2v6sPs0aRQaeDlZw=;
        b=Lu2q86VK1EEKdsbY+J3hbqRcRLZz7VBdlJ/8r8YzMIT+ng0CeGjwZKeU3xFcyBtsWE
         koDz4x/uOLOUTMj2YqS6uVdxDFsOmkZxxlW+WcHsS2QVF+yZs130he1drU03uIB3V5KY
         mNvFGQZZYhFyXENP72b5+W7ztPeAjM/slX4Zjgb2lSOwiV+N3TDorgEOdROomEVJAthB
         vkPf9DJ7A+RDpx1ctVHWwVanWXgbGTixPIrA0rHpxIkro1AnAKsjhBhUZg1FzM1DpmhR
         dtoCGWw4XtnpHTNSFky0kAjWg7tPZ8/oXDGjHT0QRliV3si+gRu7WtS1smWKdFKNrHPA
         aXoQ==
X-Gm-Message-State: APuU4Z+N/D2bwSJoDdobFZGfZQ4La3Fm/eOkK/7KJC50IW9EByZoR/a2
	d7IOw1n0gIN/zNqn/XGvsjtFXPdQQLg5hiTXEKdcuvMNiVAnptPsbDkvkj1kXDPTL8GpGxkFuQl
	Wz9lER9CCrdN21x/iMsSBXsAKe1BICKNs2eooeKsQN8WY69ikNmF7DPjqgpy3DEpTWVxxQA==
X-Gm-Gg: AZFdTZdd49Wy31GYHdu5zz3f1qyERF5xVtiEf7pa53aIn3LwcpfrJTU6bJk0IQVA+d+
	6zctwELwQuTrnko7hSPxXEQm/wUwfbwlUpiBCvx8MEn0Bj9T/NQpKh0ZIrQg1lQBrLNOcqi2F6o
	CeHojnuiynjRpb1RQxopQ5PPCA4Mi103pFZ9443vSshX1jpkoTHgYyAdeqeF52QEDayfYITa3t3
	3gsTpvzkY/dKahiMFzUtIkfA0TSEkeUsoWjAMUvTy1XvzNJeskOt3lcToVuUGMvM231hQgrpOQ4
	Ft6eFcWJf4TOXzdBVMxCClctcFDrIaFL4wPDVwGsWZaS3pVnJ7Yp9GdmefnUM5FoMgCl1GfGEd4
	AvqMWfy0bS0iIdmtzCAbxwlnVLnbwJa2unwa8TMU/gMWcqxz+sl/+esfqBgGLF1k7vY+XtFCitv
	F2/nK1xu3ewek=
X-Received: by 2002:a05:6830:25d0:b0:862:c685:84b9 with SMTP id 46e09a7af769-863157cd1a0mr32936197a34.10.1796057536400;
        Mon, 30 Nov 2026 08:52:16 -0800 (PST)
X-Received: by 2002:a05:6830:25d0:b0:862:c685:84b9 with SMTP id 46e09a7af769-863157cd1a0mr32936167a34.10.1796057535919;
        Mon, 30 Nov 2026 08:52:15 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:52:15 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 17/21] wifi: nl80211/cfg80211: allow extra NAN attributes in offloaded functions
Date: Mon, 30 Nov 2026 22:21:04 +0530
Message-Id: <20261130165108.3137042-18-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: uTmmsXuBRvdwhG-bDEnRCQWPvJf4qFY_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX+Hvau9CegUUX
 pui5NTWhSJFysHptDI7Gp7sR9ejA7pGrPOTz77RqKOdoqTqnRM7n0KpGlRhopQNx05fwIFgoHkW
 djcdaJKve6bhsOdnz6CUNn4vfN37lVE=
X-Proofpoint-GUID: uTmmsXuBRvdwhG-bDEnRCQWPvJf4qFY_
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0da9c1 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=eQqswLkyzmkpb7D20JEA:9 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX4rHMy1Hu5C0+
 NmxYE7S9PnDWczPryYvSzm9z1f8ULKqsZS0Fw6rh5q9h9RDBemBS/nxjpd6f66fAU9FQGZ9w/K1
 uQ/aT8G2qeQ84t1yLlRCq3M8EG787P0DXU4QHDt1J2KHrmpDYn9MW8wNJoQFDMo02yrQJfiYBZm
 PdyeO+gsE+rm0ozQBt7/9zx+DcaczeKX3or8+8OF7vJDf0sbnzCLJfOAmuUka2lEVPp4Q0x0s7T
 mocipCLd+Z3wXSqZE1p0c8IE5J0gRb9TvY7w/isTjfZ9eoo2Qv//eLCTZ06tH4bN29FB54y6eF4
 VgFhjj9i+ptkmIbcuyYLAExZBrxziTieNPx/JC7/seHVfVC6bzgSAJdBR0j0MD4M3m9rkH6Gzxf
 ssspecDCFF5TPACWhRBft7bUTq8zt03aR/kydcTWqloHZbJd1S88vPsqrFYjaLdeDet1OxFkPdK
 QkewYENkpUUef+7rrWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

From: Vinay Gannevaram <vganneva@qti.qualcomm.com>

With an offloaded NAN Discovery Engine the device builds and transmits
the Service Discovery Frames, so everything that goes into them has to
be expressed with function attributes. NAN pairing, however, can be
handled in user space: the PASN Authentication frames, the bootstrapping
frames and the Follow-up messages with the Shared Key Descriptor
attribute are built by user space and sent with NL80211_CMD_FRAME. For
pairing verification, the NAN Identity Resolution attribute, which user
space derives from its NAN Identity Key, must also be included in the
Publish and Subscribe messages that the device transmits in the
discovery windows.

Add NL80211_NAN_FUNC_EXTRA_ATTRS to pass a list of complete NAN
attributes that the device appends to the frames of the function. This
keeps pairing, and the NAN Identity Key, in user space.

Accept only the NAN Identity Resolution attribute and Vendor Specific
attributes. The device builds all other attributes of these frames from
the function and NAN configuration, so restricting the list keeps user
space from adding duplicate or conflicting attributes and makes the
accepted content explicit. Add the two attribute IDs to
ieee80211-nan.h.

Validate the attribute framing and types, bound the length like
information elements, and only accept the attribute if the driver
advertises NL80211_NAN_CAPA_FUNC_EXTRA_ATTRS.

Signed-off-by: Vinay Gannevaram <vganneva@qti.qualcomm.com>
Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/linux/ieee80211-nan.h |  2 +
 include/net/cfg80211.h        | 12 ++++++
 include/uapi/linux/nl80211.h  | 13 +++++++
 net/wireless/core.c           |  4 ++
 net/wireless/nl80211.c        | 73 +++++++++++++++++++++++++++++++++++
 net/wireless/trace.h          |  9 +++--
 net/wireless/util.c           |  1 +
 7 files changed, 111 insertions(+), 3 deletions(-)

diff --git a/include/linux/ieee80211-nan.h b/include/linux/ieee80211-nan.h
index 7815a6cf8160..b338f34833a1 100644
--- a/include/linux/ieee80211-nan.h
+++ b/include/linux/ieee80211-nan.h
@@ -42,6 +42,8 @@
 #define NAN_ATTR_CLUSTER_INFO			0x01
 #define NAN_ATTR_SERVICE_ID_LIST		0x02
 #define NAN_ATTR_SUBSCRIBE_SERVICE_ID_LIST	0x28
+#define NAN_ATTR_NAN_IDENTITY_RESOLUTION	0x2b
+#define NAN_ATTR_VENDOR_SPECIFIC		0xdd
 
 struct ieee80211_nan_attr {
 	u8 attr;
diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 15ed85a32cb7..b539266d0256 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4691,6 +4691,13 @@ struct cfg80211_nan_func_filter {
  * @chandef: channel definition for FTM ranging.
  * @range_report: if true, a NAN Ranging Report is required after the FTM
  *	session.
+ * @extra_attrs: additional NAN attributes to append to the Service Discovery
+ *	Frames transmitted for this function. cfg80211 accepts only the NAN
+ *	Identity Resolution attribute, used for pairing verification in Publish
+ *	and Subscribe messages, and Vendor Specific attributes. The driver
+ *	appends them unmodified and is responsible for ensuring the resulting
+ *	frame fits its supported limits.
+ * @extra_attrs_len: length of @extra_attrs.
  */
 struct cfg80211_nan_func {
 	enum nl80211_nan_function_type type;
@@ -4734,6 +4741,8 @@ struct cfg80211_nan_func {
 	bool chandef_valid;
 	struct cfg80211_chan_def chandef;
 	bool range_report;
+	const u8 *extra_attrs;
+	u16 extra_attrs_len;
 };
 
 /**
@@ -6783,6 +6792,8 @@ struct wiphy_radio {
  *	and termination with cfg80211_nan_ndp_request(),
  *	cfg80211_nan_ndp_status(), and cfg80211_nan_ndp_terminated(). Secure
  *	NDPs require %NL80211_EXT_FEATURE_SECURE_NAN.
+ * @WIPHY_NAN_FLAGS_FUNC_EXTRA_ATTRS: Driver accepts additional per-function
+ *	NAN attributes when the Discovery Engine is offloaded.
  */
 enum wiphy_nan_flags {
 	WIPHY_NAN_FLAGS_CONFIGURABLE_SYNC = BIT(0),
@@ -6790,6 +6801,7 @@ enum wiphy_nan_flags {
 	WIPHY_NAN_FLAGS_INSTANT_COMM = BIT(2),
 	WIPHY_NAN_FLAGS_OFFLOAD_RANGING = BIT(3),
 	WIPHY_NAN_FLAGS_OFFLOAD_NDP = BIT(4),
+	WIPHY_NAN_FLAGS_FUNC_EXTRA_ATTRS = BIT(5),
 };
 
 /**
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index ce40f018faf8..e0d81820204c 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -7972,6 +7972,14 @@ enum nl80211_nan_func_term_reason {
  *	using top-level attributes like %NL80211_ATTR_WIPHY_FREQ etc.
  * @NL80211_NAN_FUNC_RANGE_REPORT: flag indicating that a NAN Ranging
  *	Report is required after the FTM session.
+ * @NL80211_NAN_FUNC_EXTRA_ATTRS: binary attribute containing additional NAN
+ *	attributes to append to Service Discovery Frames transmitted for this
+ *	function. Each attribute is encoded as a one-octet ID, a two-octet
+ *	little-endian length, and that many body octets. Only the NAN Identity
+ *	Resolution attribute, used for pairing verification in Publish and
+ *	Subscribe messages, and Vendor Specific attributes are accepted; any
+ *	other attribute is rejected. The device appends the attributes
+ *	unmodified. Requires %NL80211_NAN_CAPA_FUNC_EXTRA_ATTRS.
  *
  * @NUM_NL80211_NAN_FUNC_ATTR: internal
  * @NL80211_NAN_FUNC_ATTR_MAX: highest NAN function attribute
@@ -8008,6 +8016,7 @@ enum nl80211_nan_func_attributes {
 	NL80211_NAN_FUNC_PREAMBLE,
 	NL80211_NAN_FUNC_CHAN,
 	NL80211_NAN_FUNC_RANGE_REPORT,
+	NL80211_NAN_FUNC_EXTRA_ATTRS,
 
 	/* keep last */
 	NUM_NL80211_NAN_FUNC_ATTR,
@@ -9559,6 +9568,9 @@ enum nl80211_s1g_short_beacon_attrs {
  *	%NL80211_CMD_NAN_NDP_INITIATE, %NL80211_CMD_NAN_NDP_STATUS, and
  *	%NL80211_CMD_NAN_NDP_TERMINATE. Secure NDPs additionally require
  *	%NL80211_EXT_FEATURE_SECURE_NAN.
+ * @NL80211_NAN_CAPA_FUNC_EXTRA_ATTRS: flag attribute. The device accepts
+ *	%NL80211_NAN_FUNC_EXTRA_ATTRS for NAN functions when the NAN Discovery
+ *	Engine is offloaded.
  * @__NL80211_NAN_CAPABILITIES_LAST: Internal
  * @NL80211_NAN_CAPABILITIES_MAX: Highest NAN capability attribute.
  */
@@ -9575,6 +9587,7 @@ enum nl80211_nan_capabilities {
 	NL80211_NAN_CAPA_INSTANT_COMM,
 	NL80211_NAN_CAPA_OFFLOAD_RANGING,
 	NL80211_NAN_CAPA_OFFLOAD_NDP,
+	NL80211_NAN_CAPA_FUNC_EXTRA_ATTRS,
 	/* keep last */
 	__NL80211_NAN_CAPABILITIES_LAST,
 	NL80211_NAN_CAPABILITIES_MAX = __NL80211_NAN_CAPABILITIES_LAST - 1,
diff --git a/net/wireless/core.c b/net/wireless/core.c
index 96cd601cf0e0..555e8029c424 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -934,6 +934,10 @@ int wiphy_register(struct wiphy *wiphy)
 		     !rdev->ops->add_nan_func || !rdev->ops->del_nan_func ||
 		     !(wiphy->nan_supported_bands & BIT(NL80211_BAND_2GHZ)))))
 		return -EINVAL;
+	if (WARN_ON((wiphy->nan_capa.flags &
+		     WIPHY_NAN_FLAGS_FUNC_EXTRA_ATTRS) &&
+		    (wiphy->nan_capa.flags & WIPHY_NAN_FLAGS_USERSPACE_DE)))
+		return -EINVAL;
 
 	if (WARN_ON((wiphy->interface_modes & BIT(NL80211_IFTYPE_NAN_DATA)) &&
 		    (!wiphy->nan_capa.phy.ht.ht_supported || wiphy->n_radio > 1)))
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index b98847413a2f..537bd6cb934f 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -479,6 +479,51 @@ static int validate_nan_pmk(const struct nlattr *attr,
 	return 0;
 }
 
+static int validate_nan_func_extra_attrs(const struct nlattr *attr,
+					 struct netlink_ext_ack *extack)
+{
+	const u8 *data = nla_data(attr);
+	unsigned int len = nla_len(attr);
+	unsigned int pos = 0;
+
+	if (!len) {
+		NL_SET_ERR_MSG_ATTR(extack, attr,
+				    "NAN function extra attributes must not be empty");
+		return -EINVAL;
+	}
+
+	while (pos < len) {
+		u16 attr_len;
+		u8 attr_id;
+
+		if (len - pos < 3) {
+			NL_SET_ERR_MSG_ATTR(extack, attr,
+					    "NAN function extra attribute has a truncated header");
+			return -EINVAL;
+		}
+
+		attr_id = data[pos];
+		if (attr_id != NAN_ATTR_NAN_IDENTITY_RESOLUTION &&
+		    attr_id != NAN_ATTR_VENDOR_SPECIFIC) {
+			NL_SET_ERR_MSG_ATTR(extack, attr,
+					    "NAN function extra attribute type is not allowed");
+			return -EINVAL;
+		}
+
+		attr_len = get_unaligned_le16(data + pos + 1);
+		pos += 3;
+		if (attr_len > len - pos) {
+			NL_SET_ERR_MSG_ATTR(extack, attr,
+					    "NAN function extra attribute length exceeds remaining data");
+			return -EINVAL;
+		}
+
+		pos += attr_len;
+	}
+
+	return 0;
+}
+
 static int validate_nan_avail_blob(const struct nlattr *attr,
 				   struct netlink_ext_ack *extack)
 {
@@ -1437,6 +1482,10 @@ nl80211_nan_func_policy[NL80211_NAN_FUNC_ATTR_MAX + 1] = {
 				 NL80211_PREAMBLE_HE),
 	[NL80211_NAN_FUNC_CHAN] = NLA_POLICY_NESTED(nl80211_policy),
 	[NL80211_NAN_FUNC_RANGE_REPORT] = { .type = NLA_FLAG },
+	[NL80211_NAN_FUNC_EXTRA_ATTRS] =
+		NLA_POLICY_VALIDATE_FN(NLA_BINARY,
+				       validate_nan_func_extra_attrs,
+				       IEEE80211_MAX_DATA_LEN),
 };
 
 /* policy for Service Response Filter attributes */
@@ -3259,6 +3308,10 @@ static int nl80211_put_nan_capa(struct wiphy *wiphy, struct sk_buff *msg)
 	    nla_put_flag(msg, NL80211_NAN_CAPA_OFFLOAD_NDP))
 		goto fail;
 
+	if ((wiphy->nan_capa.flags & WIPHY_NAN_FLAGS_FUNC_EXTRA_ATTRS) &&
+	    nla_put_flag(msg, NL80211_NAN_CAPA_FUNC_EXTRA_ATTRS))
+		goto fail;
+
 	if (nla_put_u8(msg, NL80211_NAN_CAPA_OP_MODE,
 		       wiphy->nan_capa.op_mode) ||
 	    nla_put_u8(msg, NL80211_NAN_CAPA_NUM_ANTENNAS,
@@ -17719,6 +17772,26 @@ static int nl80211_nan_add_func(struct sk_buff *skb,
 			goto out;
 	}
 
+	if (tb[NL80211_NAN_FUNC_EXTRA_ATTRS]) {
+		if (!(wdev->wiphy->nan_capa.flags &
+		      WIPHY_NAN_FLAGS_FUNC_EXTRA_ATTRS)) {
+			NL_SET_ERR_MSG(info->extack,
+				       "Extra NAN function attributes are not supported");
+			err = -EOPNOTSUPP;
+			goto out;
+		}
+
+		func->extra_attrs_len =
+			nla_len(tb[NL80211_NAN_FUNC_EXTRA_ATTRS]);
+		func->extra_attrs =
+			kmemdup(nla_data(tb[NL80211_NAN_FUNC_EXTRA_ATTRS]),
+				func->extra_attrs_len, GFP_KERNEL);
+		if (!func->extra_attrs) {
+			err = -ENOMEM;
+			goto out;
+		}
+	}
+
 	func->data_path_required =
 		nla_get_flag(tb[NL80211_NAN_FUNC_DATA_PATH_REQUIRED]);
 	func->security_required =
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index 3d803948962e..a1e6af3d77ba 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -2448,16 +2448,19 @@ TRACE_EVENT(rdev_add_nan_func,
 		WDEV_ENTRY
 		__field(u8, func_type)
 		__field(u64, cookie)
+		__field(u16, extra_attrs_len)
 	),
 	TP_fast_assign(
 		WIPHY_ASSIGN;
 		WDEV_ASSIGN;
 		__entry->func_type = func->type;
-		__entry->cookie = func->cookie
+		__entry->cookie = func->cookie;
+		__entry->extra_attrs_len = func->extra_attrs_len;
 	),
-	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT ", type=%u, cookie=%llu",
+	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT
+		  ", type=%u, cookie=%llu, extra_attrs_len=%u",
 		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->func_type,
-		  __entry->cookie)
+		  __entry->cookie, __entry->extra_attrs_len)
 );
 
 TRACE_EVENT(rdev_nan_update_publish,
diff --git a/net/wireless/util.c b/net/wireless/util.c
index d9d35f465785..64f4d39c54dc 100644
--- a/net/wireless/util.c
+++ b/net/wireless/util.c
@@ -2876,6 +2876,7 @@ void cfg80211_free_nan_func(struct cfg80211_nan_func *f)
 		return;
 
 	kfree(f->serv_spec_info);
+	kfree(f->extra_attrs);
 	kfree(f->srf_bf);
 	kfree(f->srf_macs);
 	kfree(f->csids);
-- 
2.34.1

