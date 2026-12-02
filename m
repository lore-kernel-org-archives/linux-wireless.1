Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207320;
	b=lMXpfw26xeUlhc71CCsZO68AzPfFHzRzUeRsJBU5bHaNcZIx3Uwu3HuP8GzEJPqUncpe
	 a5OtjvZUs11YOcSwiWJUU18H0cuE14ok5soQF8iq6/6SHowj7V4+/WSyeWqgiCrqNepm3
	 Fpw/Rylsv9AGVTh/BdIwIUdVs+KBgzfjFZMatud/GnS/lZTDNpm9JmjNjeF3eovtr4lXn
	 aChayKQlGsHW7mtJ3ZJgizX6anJgU0NW/b1cmUphcLbhqq8z20H3CODzulvNKVTAT3e7t
	 FsHP8exBoK8FM67AS5N556uMonr3HsVq6CbF3eZvt7m59akAzKruQHw5bzgFqAXjKxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O8E411PAP4AiOnkJ2GQnx4GpQS2tO6N2VdSX9hyVAMU=;
	b=T/14V+Ly3pYpUSalQx9oKB/2mUPQwAXMDLLcuIpuZOuzn66zaiFV0OFWvGutXD0D4JPC
	 f/l/eo5Q1qjxMSfkSofzbBx+OjRPflkJfUfViBKGvnLArVxeLdrldeddqdJDChiZOUhdE
	 d0SBV6p8zZ91F0KvPj0YgsQ51+Y5qRHdG0xEXB4eApLUAPTljXDvjmY3VwCsOxQ6V043j
	 tPp0h7hmA4S6NiRKHNRpgvh0BoNZi5u8t2q88Iv1Y5wLSdrqkVN5nzfPTMrq/thFFPYDg
	 ZKBdTpFuCBku+u+Ls1TivjrpMvffZ+TBGBx0HOKssE/vGY9Vr6hye7gjSNy4kEE7a7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AaTuxaw+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RVYBNliu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8333E606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8333E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AaTuxaw+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RVYBNliu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJo9672436
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:28:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8E411PAP4AiOnkJ2GQnx4GpQS2tO6N2VdSX9hyVAMU=; b=AaTuxaw+l0sLdN14
	QbNj+y5Y8L726g7Bse/Kp4+Ct1V/NAt2tI1NhIN5wsmIikhV8mLE6hcPAe5uexLo
	ZvVaiZpsEqapZoszcYkLJPt/R/Ndar4lDAdxPMMxuCoAFLPYXxlGci7I3NHNvy1l
	JAsmxkWiztjUUE4WEbZZTvrnTPtsq4ecGKMlxcMW+Ak7WmDatP/+TY61LmOoNelI
	YoV78KIfV0wKCMdzPn1hC/livgaZa1vJ0DBuxaxuv6ksRZ/Er1f+dfQpMDuNNZsX
	ky7GGHMV5UMdVjZiwoh2++bRsXSo+DspGzX9SZ5d0rH0wBQMQjhtq4B9XiNu9epf
	rePLjQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm33cg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:28:38 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so7738386a12.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207317; x=1796812117; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8E411PAP4AiOnkJ2GQnx4GpQS2tO6N2VdSX9hyVAMU=;
        b=RVYBNliuU5mRtygRZxdf4V+DuQpdgCS8nLshBUBtK9xA+aUH2gkYX/Uo4rxZIO0DPh
         50LIB/s6I6KXsBoLDF7gUzHisLRMEIx8Qj/tA9nDWJqdoJOvJujyhKDsjUmDqDYpiH5/
         lYVx84L0hRXcquMQ4fVO2Zp+4Hs/EI1CceX3Mqn6hplYpnEnOjgrlf9lX46YWpWD2Lpv
         tFAODF66oSMspe7grTrxe7aPG1LQ/u6TfZnukjshQkTlP2fv0Gmd4AHrtPUjyyh5kmXu
         WBnvAhnb2raXTE7vl/lz7nDwEQGpiy7heREGVbaDlziiMk7nYmJZ7wbHX5OP8JIQQ+iG
         7Z0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207317; x=1796812117;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8E411PAP4AiOnkJ2GQnx4GpQS2tO6N2VdSX9hyVAMU=;
        b=mkASsj+Aw0wO1iugpZ+SK0fPBVDEHG/pg1PK2VmN9KLTwwoqADpBpjUld8aDTcmGuZ
         0vy6qcNiYD4FYyNidclYJWIXCXXU7hSrZXUY85ZGrqs/Z7TZH/AAV90LVzre+LOu1HCj
         bQRMmLA/BWo0CdWdsuSXQSCOsv4KNcbD+jqGNUC6aHykePPvtm9AjC98lX44Zy9Y0X2p
         NWR35V4vjf18LG8LxmTh2mmrev2XHtBHh16nLffalKM/gdpbUEM2zdVPDVvJZTiFOjfx
         LgwCC09PZpojhTT6N67ZSrLF00zOC7lSC2Xcy+3whgfvQiu9OkC9KMBQ/jok/OR6pR73
         Axfw==
X-Gm-Message-State: APuU4Z8u8oNeywcRx+1vz3/DEUWLIrWO1obRbNIaWKqxc/1ibtfZKjxD
	2rpuZ3bsVY6CwqchMGJyfiu3B+5mmIeRbQDPiRHHz7AGJY9XksbvHstFYnVNkLZzhtKR+08ITXS
	XBN/puqZXEs2y2XxZfV6APhGWZdKuQVJ2HvXHUwgSxhIbuOm0PWHTVVjlpHHWg0IDFhbt
X-Gm-Gg: AZFdTZcn+BOdWweY5tsUw5Jzj1SYOTaWFTQ7C639DElaC75wOoi52GgWHIiwqZYGlkR
	XWpPrDrOEnBlWU/Lr0N0hnGl6ThD5Y43mxP7qIzppe1vX39uJbL2FcjZGUqhYpqIlpOOmAOz5AY
	KOEIq8fo1kZf721F8YIL9P2o+cMkeKftJgleOA9HnRBpghXCiD+IX9KVECTde5fCVQsr+QAeog1
	Stia6TZ5woVnTA0MLzFNw3uv4XwOMmI6RW4kXGEBgDf0DN2zAJe00sPo0Nc48fW5iwGlHRTnEla
	WPYZ0DzxukfLT9g8ej40OzF6CoFiqA4zdSQ5YINcJEeI63xZcS63yB0lR59XUn4dWSbyIYmPSYa
	p83oDcdiLbFuVDWCs1so5EN05DlBSkawTieFWwcPCFm09TMpE7hfbjduoj6CY+i6Xki+WqwL7NM
	UMyDF6EQvCR8S5H/pzkCi+v+1LKIXP4uTPgRdMfijNWB+2aYQs3Z80RoiJRYbiTl0xA2AaxiA=
X-Received: by 2002:a17:90b:4ec5:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b41c96180amr37683855a91.60.1796207317303;
        Wed, 02 Dec 2026 02:28:37 -0800 (PST)
X-Received: by 2002:a17:90b:4ec5:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b41c96180amr37683834a91.60.1796207316738;
        Wed, 02 Dec 2026 02:28:36 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:36 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:57:57 +0530
Subject: [PATCH wireless-next v5 02/19] wifi: nl80211/cfg80211: define
 interfaces for SMD STA indications
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-smd-v5-2-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX+kUQGT5XCfrt
 SKjBMttksJtiVXZL3fCD8AtWd40vReAPlRy3zPNxXKARHpC/IIEj8gEqHCcoYSLiug5nyg54KZR
 IyAypw0nYY2XEetEDC20hoz74ZCW33M=
X-Proofpoint-ORIG-GUID: 4EgquGL1nHjf4eGqRKFseGEve-mVN0P4
X-Proofpoint-GUID: 4EgquGL1nHjf4eGqRKFseGEve-mVN0P4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX0Kc5a9xH2+yl
 ewCkObyup42BNZYJDZOVJhH4Ttw6EUxqguSLOaL5WnyxLPXxvY4GVUHQ1bZXGwBqZ/fQ1Hfylxq
 fbrQQfhcAE0SD1ITgXQS/0s0z+iBx/cuMq529LMra16ZS33a4fvHIyoBsQiZz0TEkwUKfy83ha8
 H/CDXLVXjMX6N74+YcGxG7JSKjK9uacWzimUll3ishXCJtR3tXIh1Irt1bKSnXIFfQrVbNBDuXs
 Ik+7YHxoxheT+8D2ZvFyJWLZ/N1lavmCLEMFstsNlbtrmkNzruE2R5L/PHXjA9jgtIp0MFqrw93
 EDpe7EoXSKL4uWdxhHr2oFayoPwVN52UMN01e9tCGvfmQVZ0FFVsObrO+N/ElWHR59OveF+EFNL
 4I9ZcUXfW23Lqm3/hTyLZN8UJ5tiNxaz26Nr/U8rmEWXzzV9H31DCXgbVJcP2l5T876BrAmYZDk
 jKvXOAYrVTwuhgrhfrw==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0ff2d6 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=fLKjzGFq_KEoVuhZRGwA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

From: Rohan Dutta <drohan@qti.qualcomm.com>

Define nl80211 and cfg80211 interfaces to support non-AP STA MLD
creation upon SMD negotiation. This helps the drivers to instantiate
workflows to support ST of the STA.

Signed-off-by: Rohan Dutta <drohan@qti.qualcomm.com>
Signed-off-by: Sidhanta Sahu <sidhanta.sahu@oss.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 2 ++
 include/uapi/linux/nl80211.h | 8 ++++++++
 net/wireless/nl80211.c       | 7 +++++++
 3 files changed, 17 insertions(+)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index c166f97dcf81..c17b6e128394 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -1920,6 +1920,7 @@ struct cfg80211_ttlm_params {
  * @link_sta_params: link related params.
  * @epp_peer: EPP peer indication
  * @nmi_mac: MAC address of the NMI station of the NAN peer
+ * @smd_sta: station has negotiated SMD
  */
 struct station_parameters {
 	struct net_device *vlan;
@@ -1948,6 +1949,7 @@ struct station_parameters {
 	struct link_station_parameters link_sta_params;
 	bool epp_peer;
 	const u8 *nmi_mac;
+	bool smd_sta;
 };
 
 /**
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 2e4b08c41587..ed64aeb13ed2 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -415,6 +415,9 @@
  *
  * Drivers can indicate userspace about the support for SMD (and ST) by setting
  * %NL80211_EXT_FEATURE_SMD_SUPPORT.
+ *
+ * Userspace indicate that the non-AP MLD has negotiated SMD with the AP MLD
+ * by setting %NL80211_ATTR_SMD in %NL80211_CMD_NEW_STATION.
  */
 
 /**
@@ -3355,6 +3358,9 @@ enum nl80211_commands {
  * @NL80211_ATTR_ASSOC_PROTECTED_TWT: Enable protected TWT for the association,
  *	requires protected TWT support (flag attribute)
  *
+ * @NL80211_ATTR_SMD: Flag attribute to indicate that the station has negotiated
+ *	SMD.
+ *
  * @NUM_NL80211_ATTR: total number of nl80211_attrs available
  * @NL80211_ATTR_MAX: highest attribute number currently defined
  * @__NL80211_ATTR_AFTER_LAST: internal use
@@ -3962,6 +3968,8 @@ enum nl80211_attrs {
 
 	NL80211_ATTR_ASSOC_PROTECTED_TWT,
 
+	NL80211_ATTR_SMD,
+
 	/* add attributes here, update the policy in nl80211.c */
 
 	__NL80211_ATTR_AFTER_LAST,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 8a5c9dd9d0db..003e7dae87f9 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -1220,6 +1220,7 @@ static const struct nla_policy nl80211_policy[NUM_NL80211_ATTR] = {
 	[NL80211_ATTR_ASSOC_CIP] = { .type = NLA_FLAG },
 	[NL80211_ATTR_CIP_CAPABILITIES] = { .type = NLA_U8 },
 	[NL80211_ATTR_ASSOC_PROTECTED_TWT] = { .type = NLA_FLAG },
+	[NL80211_ATTR_SMD] = { .type = NLA_FLAG },
 };
 
 /* policy for the key attributes */
@@ -10216,6 +10217,12 @@ static int nl80211_new_station(struct sk_buff *skb, struct genl_info *info)
 	params.epp_peer =
 		nla_get_flag(info->attrs[NL80211_ATTR_EPP_PEER]);
 
+	params.smd_sta = nla_get_flag(info->attrs[NL80211_ATTR_SMD]);
+	if (!wiphy_ext_feature_isset(&rdev->wiphy,
+				     NL80211_EXT_FEATURE_SMD_SUPPORT) &&
+	    params.smd_sta)
+		return -EINVAL;
+
 	err = rdev_add_station(rdev, wdev, mac_addr, &params);
 	dev_put(params.vlan);
 	return err;

-- 
2.34.1

