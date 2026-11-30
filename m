Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057550;
	b=op7qK7tNXtRvFnXuiZlUDeda3xAX/u4jkopP8bl9QFBHkLl9SfnhOVX+aQ5SLShlgbVz
	 yb9Oc/b4kZ/2giOuWOAXpJJ59X3r2EacVganJPQ+LpaXNdmohOYLU4kIUlMV1IAqKv6/H
	 6n5O0IPNxLuZSJiCWGaL8e1iSSmqNdUcff2MBUTMqifSqZFlWPRXVs/e5dZ2pmBoSfEQV
	 FK7WuVZGIx6JgPpuosm2SMzU5fbR2/p0LIc8mvi8ReWUVTFdnaY1PmJQ8vrAjAkFywvgv
	 aKZWu+M+1KYry8/hkJGWSeVIRemTEhG+5aaqbnqTMxv8Eqk97et/UZJeVQHR5jZQqdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RJ8vupYBvVUv4XRUEOBbMrT6ozvNWUuvX/dqAuTWCMs=;
	b=TEsst95UBnmptQqBKvLF3q4TSeiNeqc5TbeFqg5ZnFqRdUECJ8mb/19tCkI0kVi75two
	 h9gKYebdjaY7lg7/hux8EwYujGjk/sKBpXZziddvsrVt9RvojwPthPBCq3AuS7qH7Zquk
	 1jgbMRGoFLFW7WBzpcNe4UZhOTF39QSkh/r9lTTVLuMU8sUyVMUMZWCWvkd0p4QKjoZc/
	 hgDQOFAN//n+wdfVn3hVI8bYyF0bsY3YTMtSS20IA2jwEORRcXUUrIWjuOBBbA32nq7ZL
	 dCzsnK75MDRCo7miF7E+cEaptNfETMFx6TIl2KxKYknpZ/44h/v1S8vrTbnSMTeaNmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qnt0WPts;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETT4OJN3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05818606A320
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05818606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qnt0WPts;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETT4OJN3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUG8MR01251283
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=RJ8vupYBvVU
	v4XRUEOBbMrT6ozvNWUuvX/dqAuTWCMs=; b=Qnt0WPtsBmuN40qhqQaLH3N6dfG
	V4WitWdCmVQFmfyREBvrSsYRoW2cbz/1zK8g9PjxT+BE0d7BBRnOIprqL1iMUpFN
	4/w3mTKC+ERMWKnTJ0eDEehCWUtKQB2lBERP1rkqUacTllGe4NEnT/otTT7cW2q1
	7Iah2libmIXXESD9eDTmdrmShAGZpsIncIhQ8IejRf72hAJ5UpXjgQNLLcPyFQn8
	wLhnNgQzsMf45dxsLRGzoh+zSh53J+FoSclG16gzcugf5Mok8UN/S+8C57ZHItEf
	Si2Di8o1+MYGJ0sCYdmFqv+XY2yx2xxoi2B7aq8NVRLMFvNBDkuRnk5zB8Q==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3g5t1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:28 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862bca06702so16791483a34.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057548; x=1796662348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJ8vupYBvVUv4XRUEOBbMrT6ozvNWUuvX/dqAuTWCMs=;
        b=ETT4OJN3UA4MdA/mXtm1F9+qNXmXC+MBNrqYvKuua8GFsywO0QqpoUOX5jxSRq/tgL
         8zd8fg4ImTIB9iU0J0merqMO+/AE0LbUnHbi85jAI2I580Qqfcpz6rPb2hu2WIcV4T7u
         BWm/LSXYtM3ztZHPtEjQfTkKTErwpb3IpA5xFNzfm+OCrIs9QgoyKPHu0n5khwgqWL8v
         Lt4jznWUH3+BM0CvRcTFTNFIxfXXchSc5qpIIIfn+5R7WGy+e/Pu6VlbfQUQovJdK0un
         tG7RMbvGn8EnITdxQztUilP2luLU+nwIu8F4DrjUwaqAfBmirPeXYBTWhozdncyfqS/G
         Kkdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057548; x=1796662348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJ8vupYBvVUv4XRUEOBbMrT6ozvNWUuvX/dqAuTWCMs=;
        b=g4O8uQmw/F9g8dSimsHK0oVRdlnlap5hurhloZNQRfQ29QGtgTqUrGAiLVp2f2Is1w
         0DF5RJflngiCiVEWyzru4MOzv6vUaPOYp8lOT9BYBQGGyEFMcB3aS0UzyTy/IrKm9pNh
         2dSHQtaCpcU2nIUPzI0ZVMQP5TMYkfZDZ2cll/aaZuYHz527xYUP/10gW30JohQrjN0u
         cORMTl6rWY81aEMF3miOhkI3NHQqq7lLwHKDXuM5l196KdrWstQvv+8LN7eRLr2oPvUV
         FbrAlIaTRz51xQOwhKIEGHf7Eu5mLM3h5NJMLRJNlsQSsQfrNNQNFbvLkVt8hdXUjQEG
         fZGg==
X-Gm-Message-State: APuU4Z+TR1AkHmvai3XXP/9UpePZIhOYuVZUVp7apOKUOWQjfunmZ0J1
	akjZCHXjCsOHz6X2IskNq+ANu2dy0HmXr5khQiDxNkSuwzHpwtzdRK8qL0ZhIFv9/5YLU18eyb4
	7s1ehNxinnRPOw53bMvsFPyYm3TtD0hofCb3v9hz7Z54cr9Ri34zLJnlM3V7BS0wgP6DHH80Wni
	/BWQ==
X-Gm-Gg: AZFdTZcsHsfwPEuz7WnVWwun8wxtP2NNE442RwCEeiz6XjCqOKa88cGtVTO34D+SIDa
	EM+3O81rqxLyC0gogoAA5cSLtzaALEd1dyTV4Jy2j6hf+Kr72oQwLBb0EOi2tIIDetYZUyTeu3+
	H4XWyCUiBqVtm5SFZtjmT1iJhy2dK5vlI/OP0m0nn5VW+O3tBb/jt+kwriSOKB6Lx8qC0ojl273
	HSgwGVuMhUoFCB/p8b1wAzY0n02rH9f/Ob5/m9mFV0UGGyxPIAPUa3srMAbNffh4F6yxFwjt0Is
	6VxZO2BFmS1EiYJfkE3ZZ18s6ulwHi8dePoUu6iT3s2Ngfdw8umgNukn3LVTGC0ACODIczpvCVG
	XEJq3zjCbHgvwWB0ZBThDV6KzoaCX+kDsPCIuafhtnYGq5qfcXdF0bEZO+NIUwxehDiGrYBj0JE
	2BtilrO3Yp5pE=
X-Received: by 2002:a05:6830:438e:b0:862:cfd7:747 with SMTP id 46e09a7af769-863152cdcf1mr37881890a34.2.1796057548074;
        Mon, 30 Nov 2026 08:52:28 -0800 (PST)
X-Received: by 2002:a05:6830:438e:b0:862:cfd7:747 with SMTP id 46e09a7af769-863152cdcf1mr37881852a34.2.1796057547595;
        Mon, 30 Nov 2026 08:52:27 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.52.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:52:27 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 21/21] wifi: nl80211/cfg80211: add Max NDL Idle Period configuration for NDP offload
Date: Mon, 30 Nov 2026 22:21:08 +0530
Message-Id: <20261130165108.3137042-22-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Xizc6Yyllfof4yxusTVMDbtcrzWx58k5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX+TPyo6zRI8hs
 ZM4rOM44Ccocn6p+Fr/oaBmMSRGcEgaQI7yUtlBJDDcvETLvkJPE1ZZb3DpWpftXE8G7pMzSogA
 gAd+wkjIaUDCulVaiLIyVwUQUpfvKWpcBKuKKJb8dYpw6fMqtIhx4ffS19tZQXpCDYDVUwK+iz0
 uaVWc9OGxYRM9ntWYFfpVpPecYg2lx7QvsaIhWhWRulAdAUbhIui16MZloPRCuk8yPZGT//fXZi
 n0H6EY7s2X9NtCJus0OeUsDaaIzMQvoPFkJc8waiV+Q5EkSBIGT3JqZtWL6l2lH3wfjWsSgsYOU
 s4qeGkyT1w6LSwEKfs97r5gWElRqccmNAfPFnYgIGH8hQczzPG2Z4eSQyM06YrI4C6RkAIZ4rf5
 VUBcimpYWmBy/QboaGx9KFuITe56zACbY6mwgMSEDet0iWE2IR9SH42WXNMvuIuSofh74d5OpUA
 0j1Mm6/4+5GHj8bdddA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXw53Tm0zECa2f
 NFno5EcLQN4aG1HE5H+07pnV6cnQyhzES8RLw732D1kVH/IhecxIQRRydr7koIfjV7cCZB8CjX2
 LDZFCkpqybLE97HPvCyDqZQbI1L5tyU=
X-Proofpoint-GUID: Xizc6Yyllfof4yxusTVMDbtcrzWx58k5
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0da9cc cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=zczfMRe_IdCORELHSN0A:9 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

From: Vinay Gannevaram <vganneva@qti.qualcomm.com>

The NDL attribute can carry a Max Idle Period field (Wi-Fi Aware v4.0,
Table 106), the time a peer may refrain from transmitting over the NDL
before the NDPs over it are terminated. Userspace NDP implementations
set this field themselves. With NDP offload the device builds the NDL
attribute, so userspace has no way to set it.

Add NL80211_NAN_CONF_MAX_NDL_IDLE_PERIOD to the NAN configuration, in
units of 1024 TUs, where 0 means that the field is not advertised.
Accept it only for devices that advertise NDP offload.

Signed-off-by: Vinay Gannevaram <vganneva@qti.qualcomm.com>
Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       |  5 +++++
 include/uapi/linux/nl80211.h |  6 ++++++
 net/mac80211/cfg.c           |  1 +
 net/wireless/nl80211.c       | 13 +++++++++++++
 net/wireless/trace.h         | 13 +++++++++----
 5 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 76f5e83d4308..7645fab0d5d0 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4252,6 +4252,10 @@ struct cfg80211_nan_band_config {
  *	Chapter 13 of the Wi-Fi Aware Specification v4.0.
  * @instant_comm_5ghz: if true, use the configured 5 GHz NAN discovery channel
  *	for Instant Communication; otherwise use the 2.4 GHz discovery channel.
+ * @max_ndl_idle_period: Max Idle Period to advertise in the NDL attribute of
+ *	the NDLs that the device negotiates, in units of 1024 TUs; 0 means that
+ *	it is not advertised. See %NL80211_NAN_CONF_MAX_NDL_IDLE_PERIOD. Only
+ *	set for devices with %WIPHY_NAN_FLAGS_OFFLOAD_NDP.
  * @pairing_setup: if true, enable NAN pairing setup.
  * @pairing_npk_caching: if true, enable NPK/NIK caching.
  * @band_cfgs: array of band specific configurations, indexed by
@@ -4271,6 +4275,7 @@ struct cfg80211_nan_conf {
 	bool enable_dw_notification;
 	bool instant_comm;
 	bool instant_comm_5ghz;
+	u16 max_ndl_idle_period;
 	bool pairing_setup;
 	bool pairing_npk_caching;
 	struct cfg80211_nan_band_config band_cfgs[NUM_NL80211_BANDS];
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 862c7018c909..4cbaec00b030 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -8214,6 +8214,11 @@ enum nl80211_nan_band_conf_attributes {
  *	provides a discovery channel. When set, IC uses that 5 GHz channel;
  *	otherwise IC uses the 2.4 GHz NAN discovery channel. Wi-Fi Aware v4.0
  *	uses 5 GHz when the intended peer is known to support it.
+ * @NL80211_NAN_CONF_MAX_NDL_IDLE_PERIOD: u16 Max Idle Period that the device
+ *	advertises in the NDL attribute of the NDLs it negotiates, in units of
+ *	1024 TUs. It is the time a peer may refrain from transmitting over the
+ *	NDL without the device terminating the NDPs over it. 0 means that it is
+ *	not advertised. Requires %NL80211_NAN_CAPA_OFFLOAD_NDP.
  * @NUM_NL80211_NAN_CONF_ATTR: Internal.
  * @NL80211_NAN_CONF_ATTR_MAX: Highest NAN configuration attribute.
  *
@@ -8233,6 +8238,7 @@ enum nl80211_nan_conf_attributes {
 	NL80211_NAN_CONF_PAIRING_SETUP,
 	NL80211_NAN_CONF_PAIRING_NPK_CACHING,
 	NL80211_NAN_CONF_INSTANT_COMM_5GHZ,
+	NL80211_NAN_CONF_MAX_NDL_IDLE_PERIOD,
 
 	/* keep last */
 	NUM_NL80211_NAN_CONF_ATTR,
diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index ed5955c94d5b..bec02fbc7183 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -370,6 +370,7 @@ static int ieee80211_nan_conf_copy(struct cfg80211_nan_conf *dst,
 		dst->enable_dw_notification = src->enable_dw_notification;
 		dst->instant_comm = src->instant_comm;
 		dst->instant_comm_5ghz = src->instant_comm_5ghz;
+		dst->max_ndl_idle_period = src->max_ndl_idle_period;
 		memcpy(&dst->band_cfgs, &src->band_cfgs,
 		       sizeof(dst->band_cfgs));
 
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index c9fff1e9d66f..8ebbd93c6474 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -927,6 +927,7 @@ nl80211_nan_conf_policy[NL80211_NAN_CONF_ATTR_MAX + 1] = {
 	[NL80211_NAN_CONF_PAIRING_SETUP] = { .type = NLA_FLAG },
 	[NL80211_NAN_CONF_PAIRING_NPK_CACHING] = { .type = NLA_FLAG },
 	[NL80211_NAN_CONF_INSTANT_COMM_5GHZ] = { .type = NLA_FLAG },
+	[NL80211_NAN_CONF_MAX_NDL_IDLE_PERIOD] = { .type = NLA_U16 },
 };
 
 static const struct netlink_range_validation nl80211_punct_bitmap_range = {
@@ -17454,6 +17455,18 @@ static int nl80211_parse_nan_conf(struct wiphy *wiphy,
 	conf->pairing_npk_caching =
 		nla_get_flag(attrs[NL80211_NAN_CONF_PAIRING_NPK_CACHING]);
 
+	if (attrs[NL80211_NAN_CONF_MAX_NDL_IDLE_PERIOD]) {
+		if (!(wiphy->nan_capa.flags & WIPHY_NAN_FLAGS_OFFLOAD_NDP)) {
+			NL_SET_ERR_MSG_ATTR(info->extack,
+					    attrs[NL80211_NAN_CONF_MAX_NDL_IDLE_PERIOD],
+					    "Max NDL Idle Period requires NDP offload");
+			return -EOPNOTSUPP;
+		}
+
+		conf->max_ndl_idle_period =
+			nla_get_u16(attrs[NL80211_NAN_CONF_MAX_NDL_IDLE_PERIOD]);
+	}
+
 out:
 	if (!conf->band_cfgs[NL80211_BAND_5GHZ].chan &&
 	    (!conf->bands || conf->bands & BIT(NL80211_BAND_5GHZ))) {
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index 405b232508f0..fd6e6c2f1137 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -2389,6 +2389,7 @@ TRACE_EVENT(rdev_start_nan,
 		__field(u8, bands)
 		__field(u8, instant_comm)
 		__field(u8, instant_comm_5ghz)
+		__field(u16, max_ndl_idle_period)
 	),
 	TP_fast_assign(
 		WIPHY_ASSIGN;
@@ -2397,12 +2398,13 @@ TRACE_EVENT(rdev_start_nan,
 		__entry->bands = conf->bands;
 		__entry->instant_comm = conf->instant_comm;
 		__entry->instant_comm_5ghz = conf->instant_comm_5ghz;
+		__entry->max_ndl_idle_period = conf->max_ndl_idle_period;
 	),
 	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT
-		  ", master preference: %u, bands: 0x%0x, IC: %u, IC 5 GHz: %u",
+		  ", master preference: %u, bands: 0x%0x, IC: %u, IC 5 GHz: %u, max NDL idle period: %u",
 		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->master_pref,
 		  __entry->bands, __entry->instant_comm,
-		  __entry->instant_comm_5ghz)
+		  __entry->instant_comm_5ghz, __entry->max_ndl_idle_period)
 );
 
 TRACE_EVENT(rdev_nan_change_conf,
@@ -2416,6 +2418,7 @@ TRACE_EVENT(rdev_nan_change_conf,
 		__field(u8, bands)
 		__field(u8, instant_comm)
 		__field(u8, instant_comm_5ghz)
+		__field(u16, max_ndl_idle_period)
 		__field(u32, changes)
 	),
 	TP_fast_assign(
@@ -2425,13 +2428,15 @@ TRACE_EVENT(rdev_nan_change_conf,
 		__entry->bands = conf->bands;
 		__entry->instant_comm = conf->instant_comm;
 		__entry->instant_comm_5ghz = conf->instant_comm_5ghz;
+		__entry->max_ndl_idle_period = conf->max_ndl_idle_period;
 		__entry->changes = changes;
 	),
 	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT
-		  ", master preference: %u, bands: 0x%0x, IC: %u, IC 5 GHz: %u, changes: %x",
+		  ", master preference: %u, bands: 0x%0x, IC: %u, IC 5 GHz: %u, changes: %x, max NDL idle period: %u",
 		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->master_pref,
 		  __entry->bands, __entry->instant_comm,
-		  __entry->instant_comm_5ghz, __entry->changes)
+		  __entry->instant_comm_5ghz, __entry->changes,
+		  __entry->max_ndl_idle_period)
 );
 
 DEFINE_EVENT(wiphy_wdev_evt, rdev_stop_nan,
-- 
2.34.1

