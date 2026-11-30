Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057536;
	b=hwIGOn5hjUR4rDbmXh5TfFRz5m5esTf3YGprfxA3xILqkUw3t0uIg2WCQbzYqfNwTgK1
	 sJYI76iRtCrg3zpI5ceOtG6T/cbqEsSdEL04N5FA/nQc5Dljlp53LjLRJyxjIMcYdDdQB
	 HW435yGwKQQUEsPpILhtlmH0VBDwPGT1byWPYvL4Q0u00IZpYb5vh1J/gRrphZ3ZHYsa5
	 VEeV3xDShmJkhobfqz2CjdT/r43I/vGgNaQipqSrcKrkado5yIM7iXWMPnDbOe9fqInN/
	 65XxrAI3MxCPVGM4sKPJ4jfGzwP50iAJGtWVyhlqHjYd3y6qjkIpYewOIvMUFyZBEeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057536;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cNLlwBxf48o3Of1a2c0r2Ras31Nbvi3vqSAgIGhlgXw=;
	b=UQh9Q/3cBIrk0nnyV7WcJzItUpOh11/bvFUhs2l5cM5rDy/mTj7ap0kt2YenB6rBi1Ws
	 FhypGNgV67mGXF75nxjYkCquv4M5D7kpmVqMjuD4CViDuhfJQr7vQz5NlCHhhvCOKEVOC
	 8NF9ZpfybnWpIG03pwCPHkbxV3TI639Wh4nAEHOe9k8P9E4Hvro65Bp3VYXVK76bXJ7DN
	 2KEK3rovkX6E1U8eyzbeuhrlNoZHHWp/YUVeG4s4rlLEcfbRvHirVRnJ/sScsdTnvVfVz
	 tu0P6Txvae3pHm4YYOnPxKsPIjcJcMEakQA74MXaKJOsz5TsXlcu7oEUOhzYhoQ1kXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouiGgtjr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IVYBDuCp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77445606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77445606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouiGgtjr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IVYBDuCp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFju1Q2696830
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=cNLlwBxf48o
	3Of1a2c0r2Ras31Nbvi3vqSAgIGhlgXw=; b=ouiGgtjr2ZLRtQiWhHSewCrJMkK
	eEtRn+Ee+rISNjpUKTnKHfHygOHjUeHV4QUWghHR8HJcYGYHb5NNPEXKDJeDgcl0
	7V3avvLXiE8AAhtUzDxV1VjH1r1puimNeRpEqEYopp0aeYnQQqnGHiU/2Irh7h0G
	dynrNQ2RcSsxVRecp31z2jp9pWq9c8LoAYdiEvp/1aZNWEmEQ+RP6q4ofaj7zbtq
	h76vwplUamyx3ygrQOyIuVGFW6xzBCPzQtJcPIh0WqN0v2DS7gF/mqs1hTndaYXe
	oXtmfmHHTDRvC31t4WNW7SYNLBxY+XnPu1DRNjXC7V+RXCkdBC5UlbOVRMQ==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793hkpb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:14 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-862a2ece202so11545889a34.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057533; x=1796662333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNLlwBxf48o3Of1a2c0r2Ras31Nbvi3vqSAgIGhlgXw=;
        b=IVYBDuCpWol02ElY2blNLvAtHixhsh7YWhlOiIQHKxSPHz+k3qcG4JDP1dGV9xfhSJ
         vKoGbbc7k3a+iTxeM2tqnEZSfgvD+TG2yglC9zVIToDWH4g1nC2fK7xklcStL8GKJgmc
         s8BL3ewEcbQKkt40CMomL52tW2sYdKyLUVPMzZR/DV2Msv71SsER/ZUrD7rZ3fP6y9EW
         wpeBq+ggbq0jScThEomDyEOQqVPCm6nlFaHZcledyo6YfXrqSxJAT9leQrGOgNH0HXnH
         ZlAHth4GugE3U4TXO928IuHFL1ubgGJrTCjsAPMwYNUD9RvJ/joBjaDjMUTlXAmoECVV
         qCyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057533; x=1796662333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cNLlwBxf48o3Of1a2c0r2Ras31Nbvi3vqSAgIGhlgXw=;
        b=qYRDTff9BlLXkszcmVtiK1P3F4B7/98YmBOzDTBwsM8prF4Hzwlz5nS+FJbQ644ixG
         94iKv2Z3DO+TFB+qAr13rpJKPdNvQg8zMZy/1Qv8+wkpsnX/7s9mMP+guqIT86hmTgg9
         8ZjsfVMvKOloa/+iDowOpVtMV/VU+UQ7Qf/cEfCcf9Y0jgx22CXFfi8xyklx+xzCe1bS
         mrvLyBqkewNLVpSlM6+TBfBaJYJE/wXFRxiyV7csZ6T5GKUT/DPdQM/8gGxtNXXWQFjb
         vxmDPPckFaU5T08bFLSA8BmtldUmzV561LZxh10zsX41CHnQkkMv4RwrsE+JtOhj8z+Q
         1JOA==
X-Gm-Message-State: APuU4Z97MEb5EKjxPtfA9a0Tb5QXc7YTZETIMJkqlngRcSoPfFEFSJui
	4mi3tOM+b4Oajircrn/mIVnLrJGgzCqlgYQ0EuEDmXUBxnUtBSf7bbH3z9sIFM3a4y5wGtLCmxS
	tlu3HYwCT+J6wTtHeI9QZ8HRX5VimtO1g37KlCo2uhqaztSJjtFHBMjrnuI/OsKAJ1dJAnQ==
X-Gm-Gg: AZFdTZdb2dp0t855wvcI37B5blkmmC7wlJpAhrgVsN946Hxet2qQO9YARukiHnbdqiF
	7Sym/S5yvoE56pKYRxdXXxH1enJW4111UYV1QvOq8wYBRIr1U6ctL3+eKQ3E6vc+AUhwyub135t
	4nyMPFAX22ZYw9l7Owoe0fjz4z616USwlVEVVxv/h/57hVaQDUjxMgWNHcIiPYKjkFjtR21XbiP
	7fWtw5OE4ymmgrnm4J0LSL7K04zQMJKr6gI8WwPOS7rzpESdbrqqb3WDrYWeAmcnokm43g4Yaoz
	7p5wPhvCF5ctrrsuwoEtG5aa/AEL0kzHoUUr7UwT/KqrlQLmERvzgo/5k582SSNQk9P0DqE3OzU
	3YH+/jeo7V329bTJIDxz39qL9BcJ6ZWCfuUBgIx/6p6QpmUEPd65m4o6MzjvqdiLPolmnDcnjou
	IhGJyjy0IGdXw=
X-Received: by 2002:a05:6830:6814:b0:862:e9e6:6297 with SMTP id 46e09a7af769-86315985934mr37842262a34.18.1796057533499;
        Mon, 30 Nov 2026 08:52:13 -0800 (PST)
X-Received: by 2002:a05:6830:6814:b0:862:e9e6:6297 with SMTP id 46e09a7af769-86315985934mr37842229a34.18.1796057533009;
        Mon, 30 Nov 2026 08:52:13 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:52:12 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 16/21] wifi: nl80211/cfg80211: support updating an offloaded NAN publish function
Date: Mon, 30 Nov 2026 22:21:03 +0530
Message-Id: <20261130165108.3137042-17-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX467NGvtw8nJi
 CM2M1i9XBKT0N6qQdn27QoB3aTSVsptL0h3jW+Ey6gU3s8pM7we0Ypkp+PVtDZ6UjnYzcqrgvw3
 zh9SwABy8Yjc716i2Vl2m5gmyt94Xpc=
X-Proofpoint-ORIG-GUID: ZHJlLcFY8c6s1BoB09v7XmiOkMkEvdU_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX+1T9M7lYkSjS
 Vre028Lrds6nzXRdQd4rWCApFS7ifs6Wr8gq20g4x3W4KJhSA2pYVlDoiweEFV8ovkOiy/LOiqT
 R8BX6FtQrz7GgvsA16N0nkBULkHsn+BzrI2VNQjHha5U4oEARE6C/M9+YX3nvnnYScSvZG4VN6u
 MSy4wIGoyON9qreUdSoOcfPjIOATiQ4k1fIO7QUJnRiEt3PSr7Wwvs5p2IJLAPyfKq9v+wsksmv
 NagpYmPHJ/+7q8FG7w5mkTCa1oqCAzoZWCirpOCw6w7V/c5aT76qxmNx/Yuk3atwc7DHm1uTOZe
 zn3jh58B+nYiejzPlr1XwC5RaLIHU/PRmp/6cmpiB3LUuGuKE5Gr7iuNhmMawSe9wG1IzHVeSjk
 5bJbcDcpbKID9Zg9oJSkztjuM1Ws4UMPTooYg/FFH1JBF2ERnE1aJX/M9UND6Jz8f4SAQ+P5sqI
 THcDreT3Tpp7iGIc7zQ==
X-Proofpoint-GUID: ZHJlLcFY8c6s1BoB09v7XmiOkMkEvdU_
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0da9be cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=grxfuFoILc7gH7VXXwgA:9 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

With an offloaded NAN Discovery Engine, userspace may need to change the
service-specific information of an active publish function.

Add a separate NL80211_CMD_UPDATE_NAN_PUBLISH command, identified only
by a non-zero cookie, to update the service-specific information as
specified by the UpdatePublish method in Wi-Fi Aware v4.0, section
4.1.1.1. A zero-length value clears the information. All other function
parameters remain unchanged, and the update does not change the
remaining lifetime (TTL).

Keep NL80211_CMD_ADD_NAN_FUNCTION semantics unchanged for existing
drivers. Advertise the new command in the supported-commands list when
the driver provides the update callback.

As a new command, it uses strict netlink validation: generic netlink
rejects relaxed validation flags for commands at or above the family's
resv_start_op, which would make registration of the nl80211 family
fail.

Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 21 +++++++++++
 include/uapi/linux/nl80211.h |  8 +++++
 net/wireless/nl80211.c       | 70 ++++++++++++++++++++++++++++++++++++
 net/wireless/rdev-ops.h      | 16 +++++++++
 net/wireless/trace.h         | 22 ++++++++++++
 5 files changed, 137 insertions(+)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index e1ed02e5b371..15ed85a32cb7 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4736,6 +4736,20 @@ struct cfg80211_nan_func {
 	bool range_report;
 };
 
+/**
+ * struct cfg80211_nan_update_publish - update NAN publish service info
+ *
+ * @cookie: non-zero cookie of the active publish function to update
+ * @serv_spec_info: replacement service-specific information
+ * @serv_spec_info_len: length of @serv_spec_info. A zero length clears the
+ *	current service-specific information.
+ */
+struct cfg80211_nan_update_publish {
+	u64 cookie;
+	const u8 *serv_spec_info;
+	u8 serv_spec_info_len;
+};
+
 /**
  * struct cfg80211_pmk_conf - PMK configuration
  *
@@ -5565,6 +5579,10 @@ struct mgmt_frame_regs {
  *	cfg80211_free_nan_func().
  *	On success the driver should assign an instance_id in the
  *	provided @nan_func.
+ * @nan_update_publish: Update the service-specific information of an active NAN
+ *	publish function identified by the cookie in @params. Return -ENOENT if
+ *	the cookie does not identify an active publish function of this wdev;
+ *	subscribe functions cannot be updated.
  * @del_nan_func: Delete a NAN function.
  * @nan_change_conf: changes NAN configuration. The changed parameters must
  *	be specified in @changes (using &enum cfg80211_nan_conf_changes);
@@ -6013,6 +6031,9 @@ struct cfg80211_ops {
 	void	(*stop_nan)(struct wiphy *wiphy, struct wireless_dev *wdev);
 	int	(*add_nan_func)(struct wiphy *wiphy, struct wireless_dev *wdev,
 				struct cfg80211_nan_func *nan_func);
+	int	(*nan_update_publish)(struct wiphy *wiphy,
+				      struct wireless_dev *wdev,
+				      const struct cfg80211_nan_update_publish *params);
 	void	(*del_nan_func)(struct wiphy *wiphy, struct wireless_dev *wdev,
 			       u64 cookie);
 	int	(*nan_change_conf)(struct wiphy *wiphy,
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 16326b62e581..ce40f018faf8 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -1171,6 +1171,13 @@
  *	This command is also used as a notification sent when a NAN function is
  *	terminated. This will contain a %NL80211_ATTR_NAN_FUNC_INST_ID
  *	and %NL80211_ATTR_COOKIE attributes.
+ * @NL80211_CMD_UPDATE_NAN_PUBLISH: Update only the service-specific information
+ *	of an active NAN publish function. The function is identified by a
+ *	non-zero %NL80211_ATTR_COOKIE. Supply the new information as
+ *	%NL80211_NAN_FUNC_SERVICE_INFO nested in %NL80211_ATTR_NAN_FUNC. A
+ *	zero-length service-info attribute clears the current value. All other
+ *	function parameters remain unchanged, and the update does not change the
+ *	function's remaining lifetime (TTL).
  * @NL80211_CMD_CHANGE_NAN_CONFIG: Change current NAN
  *	configuration. NAN must be operational (%NL80211_CMD_START_NAN
  *	was executed).  It must contain at least one of the following
@@ -1921,6 +1928,7 @@ enum nl80211_commands {
 	NL80211_CMD_NAN_NDP_RESPOND,
 	NL80211_CMD_NAN_NDP_TERMINATE,
 	NL80211_CMD_NAN_NDP_STATUS,
+	NL80211_CMD_UPDATE_NAN_PUBLISH,
 
 	/* add new commands above here */
 
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 9d557e16aec8..b98847413a2f 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -3539,6 +3539,7 @@ static int nl80211_send_wiphy(struct cfg80211_registered_device *rdev,
 
 			if (rdev->wiphy.flags & WIPHY_FLAG_SMD_TRANSITION_CLIENT)
 				CMD(execute_st, EXECUTE_SMD_TRANSITION);
+			CMD(nan_update_publish, UPDATE_NAN_PUBLISH);
 		}
 #undef CMD
 
@@ -17911,6 +17912,69 @@ static int nl80211_nan_add_func(struct sk_buff *skb,
 	return -ENOBUFS;
 }
 
+static int nl80211_nan_update_publish(struct sk_buff *skb,
+				      struct genl_info *info)
+{
+	struct cfg80211_registered_device *rdev = info->user_ptr[0];
+	struct wireless_dev *wdev = info->user_ptr[1];
+	struct nlattr *tb[NUM_NL80211_NAN_FUNC_ATTR];
+	struct nlattr *func_attr, *attr;
+	struct cfg80211_nan_update_publish params = {};
+	int rem, err;
+
+	if (wdev->iftype != NL80211_IFTYPE_NAN)
+		return -EOPNOTSUPP;
+
+	if (!wdev_running(wdev))
+		return -ENOTCONN;
+
+	if (wdev->wiphy->nan_capa.flags & WIPHY_NAN_FLAGS_USERSPACE_DE) {
+		NL_SET_ERR_MSG(info->extack,
+			       "NAN Discovery Engine is in userspace");
+		return -EOPNOTSUPP;
+	}
+
+	if (!info->attrs[NL80211_ATTR_COOKIE] ||
+	    !info->attrs[NL80211_ATTR_NAN_FUNC])
+		return -EINVAL;
+
+	params.cookie = nla_get_u64(info->attrs[NL80211_ATTR_COOKIE]);
+	if (!params.cookie) {
+		NL_SET_ERR_MSG_ATTR(info->extack,
+				    info->attrs[NL80211_ATTR_COOKIE],
+				    "NAN publish cookie must be non-zero");
+		return -EINVAL;
+	}
+
+	func_attr = info->attrs[NL80211_ATTR_NAN_FUNC];
+	nla_for_each_nested(attr, func_attr, rem) {
+		if (nla_type(attr) == NL80211_NAN_FUNC_SERVICE_INFO)
+			continue;
+
+		NL_SET_ERR_MSG_ATTR(info->extack, attr,
+				    "Only service-specific information can be updated");
+		return -EINVAL;
+	}
+
+	err = nla_parse_nested(tb, NL80211_NAN_FUNC_ATTR_MAX, func_attr,
+			       nl80211_nan_func_policy, info->extack);
+	if (err)
+		return err;
+
+	if (!tb[NL80211_NAN_FUNC_SERVICE_INFO]) {
+		NL_SET_ERR_MSG_ATTR(info->extack, func_attr,
+				    "Service-specific information is required");
+		return -EINVAL;
+	}
+
+	params.serv_spec_info =
+		nla_data(tb[NL80211_NAN_FUNC_SERVICE_INFO]);
+	params.serv_spec_info_len =
+		nla_len(tb[NL80211_NAN_FUNC_SERVICE_INFO]);
+
+	return rdev_nan_update_publish(rdev, wdev, &params);
+}
+
 static int nl80211_nan_del_func(struct sk_buff *skb,
 			       struct genl_info *info)
 {
@@ -22192,6 +22256,12 @@ static const struct genl_small_ops nl80211_small_ops[] = {
 		.internal_flags = IFLAGS(NL80211_FLAG_NEED_WDEV_UP |
 					 NL80211_FLAG_CLEAR_SKB),
 	},
+	{
+		.cmd = NL80211_CMD_UPDATE_NAN_PUBLISH,
+		.doit = nl80211_nan_update_publish,
+		.flags = GENL_ADMIN_PERM,
+		.internal_flags = IFLAGS(NL80211_FLAG_NEED_WDEV_UP),
+	},
 	{
 		.cmd = NL80211_CMD_DEL_NAN_FUNCTION,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
diff --git a/net/wireless/rdev-ops.h b/net/wireless/rdev-ops.h
index 3e4e0d768ae5..5dd95091977e 100644
--- a/net/wireless/rdev-ops.h
+++ b/net/wireless/rdev-ops.h
@@ -1096,6 +1096,22 @@ rdev_add_nan_func(struct cfg80211_registered_device *rdev,
 	return ret;
 }
 
+static inline int
+rdev_nan_update_publish(struct cfg80211_registered_device *rdev,
+			struct wireless_dev *wdev,
+			const struct cfg80211_nan_update_publish *params)
+{
+	int ret;
+
+	trace_rdev_nan_update_publish(&rdev->wiphy, wdev, params);
+	if (rdev->ops->nan_update_publish)
+		ret = rdev->ops->nan_update_publish(&rdev->wiphy, wdev, params);
+	else
+		ret = -EOPNOTSUPP;
+	trace_rdev_return_int(&rdev->wiphy, ret);
+	return ret;
+}
+
 static inline void rdev_del_nan_func(struct cfg80211_registered_device *rdev,
 				    struct wireless_dev *wdev, u64 cookie)
 {
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index 71488140a9ad..3d803948962e 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -2460,6 +2460,28 @@ TRACE_EVENT(rdev_add_nan_func,
 		  __entry->cookie)
 );
 
+TRACE_EVENT(rdev_nan_update_publish,
+	TP_PROTO(struct wiphy *wiphy, struct wireless_dev *wdev,
+		 const struct cfg80211_nan_update_publish *params),
+	TP_ARGS(wiphy, wdev, params),
+	TP_STRUCT__entry(
+		WIPHY_ENTRY
+		WDEV_ENTRY
+		__field(u64, cookie)
+		__field(u8, serv_spec_info_len)
+	),
+	TP_fast_assign(
+		WIPHY_ASSIGN;
+		WDEV_ASSIGN;
+		__entry->cookie = params->cookie;
+		__entry->serv_spec_info_len = params->serv_spec_info_len;
+	),
+	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT
+		  ", cookie=%llu, ssi_len=%u",
+		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->cookie,
+		  __entry->serv_spec_info_len)
+);
+
 TRACE_EVENT(rdev_del_nan_func,
 	TP_PROTO(struct wiphy *wiphy, struct wireless_dev *wdev,
 		 u64 cookie),
-- 
2.34.1

