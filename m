Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057541;
	b=SHWMCSNUTzcPwevETiZN46+8e6g60eF4y8MF6FifObdD/Yyx6A76ZVEwYEniOl3oPqOO
	 tSDDfCkJpaGZl3suCwJBobdDsT+uL8qn/yY8f7kALIUPNeCf9xXN9KIS4YRyS9ylGCvhT
	 he6PV794qVXMvNwVIOMtcpig6l9+v5qJ9UH+sDdubEhqEisntWhV0CXjfSxtPX7CUIgPM
	 0WOhqEdi9MvSfeQ6QLdyepDj2ot42woZ22dW+un3kFikK8ULohpOg3l9ukZW+TS91Q3UI
	 H9LmBczA/URfehrnbQqZLKa1Rtp8kZAoPXUf7L3dnH0e4kJ4z67nk7+4nihnaV1g4vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3DDf0U+KXrcgJz35wWHlgud03i4DscxTj+CttHWM30o=;
	b=k1G+eJ+B1UB0MCQ3kw9a/5bjUdVDCJPEM3+h/saISOgl+sED3QdaYms+J+/0PWKwKMVM
	 AB9IrPLT/oqh6lUGCACutV9cZkdl4Yx6ni7elIdMGXsHLBkw3ge5gkSbVkR5fmBbbzLWd
	 8i+RNEbUNKLpCGJgV1cwVLx3CD0kRcubCTUW4e03fmyjMKanC2YAkPzSl265UphWsJ8fr
	 rWcaa3BI8pTXSiY1C6B/y5bLkDjw4xjfrjIv07WskJqPXmQQhlQSFopxamecrLU5OEADg
	 b3Fw2Ecsel7H+1Od8y7keFn/uA7weRgFEtDntALfGNvdUD/W2dS7X5KGXZzHCpgLnhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RVbw3E9o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jn7cUpIo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB53606A325
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB53606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RVbw3E9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jn7cUpIo
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFk7BW3209142
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3DDf0U+KXrc
	gJz35wWHlgud03i4DscxTj+CttHWM30o=; b=RVbw3E9o/qRJegL0WKT9rpQbYxu
	XFg+gqugcoZqCZynl4DZBddRPni8J6cQsfkN00axADynkioGEF/0BoPichmU3Jsf
	j3x38rfLx7vwcObYOtJxIYVJrnz+5c81Kx7aDaoQAPwOy/Up5LReJWV0/vcMZ2jH
	kKCy4sx13MWK4XRCNxXY5A7876dhR9VCDiQpiksJ2qYyIYKEgvNqfURi30VY8mFa
	KaIKIVCX8+7Tss+SVqv3uJFC1eKM0F1sJgmz74AvHN8Mlf2tqh0WMpSwuDkM7QB/
	gtqAhG2npMqNfAVHVaJ8ghms4mQUheiIqdlarTpNaFdIy6EQbaXQANy7T5Q==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0succ-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:20 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862ae90bbdfso10881998a34.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057539; x=1796662339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DDf0U+KXrcgJz35wWHlgud03i4DscxTj+CttHWM30o=;
        b=Jn7cUpIok4bXJ15UgKKyeEOuESZ94eKkl1FpXbPVGZqRzl+4OsviUBj5RDYhTReGMY
         +EhuhPmDtbinh0D0FE41uizuP5ZOYLjJmhhvTSgKX+lmvbItRafgItkVRXY4anYjchar
         pUlFeZB9z5OZ1RJFDbce918wapxWMErJVvu7VWvsmr8RlxnEXjfi1WRw11za8DRnZoem
         lrBv8HzMq2yciFOu8UVg49VGfCCM6q18HrrubQJTNWAVrGYNEZdKgHis0PldIqnrF3NV
         pMWTRmm4FMYSuXbnrjwVxCYicAU5pN5TIH6nsB9xbTz1HPNabHMvfh+nwtTLD8voJp6m
         q07g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057539; x=1796662339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DDf0U+KXrcgJz35wWHlgud03i4DscxTj+CttHWM30o=;
        b=OdNTsTpYwTeAggZD5yb0fle1/WXL0cg7O5ksMHu93Is3k8rNQAeULoMxFsH35f4Mdw
         mPYXXKt0AWpgBnk4LsZADfYlkmn5SsEM5hmY/Np17YP0H1+rhtKsmnNdZi+95alWFSxb
         5ebms7u4t9phATV7OZz/gLO5afu/hWBisGm0gjhN0z7mkU6ij9cnozVf12eNIZbkPsxw
         sRCKZe5ORYzpFNXpe4ZJjRMLghywuqvb9YHzLe+JIqsIjkVxqGFeVhEan/GUInyVfNiz
         ogC0y/ZdCX47ZR7f8gjbZ+zts5YLaCzgPAqh2T8gE2PpQ+cfrR5pNLWOSu53QZH+jVJB
         Xhnw==
X-Gm-Message-State: APuU4Z+UL4HBQB1s+R2Jlbz2A8CXXG+KK0hSd0Z/7L6+RwuMJktj24le
	SgJuahCh1ZvjEA/WJ2H/E6yNQhJZkuDu62kEp4ix44Pxi0OoDa2uolLBeyn1p1q326c4bEDKiTf
	5T4URw0OkP0HNZ3poNd1fxo3rariAUvY8IMdkJIrkeqwbKTi549u65ECd852tVOHDLQgsCQ==
X-Gm-Gg: AZFdTZctHwir4Vjs3sFKsbBOKw1gjm5gblJXClZ4rgEVm2K1iqfT2rWcP0+1oAFir/s
	YB3sxOir/zPM+5qFHaPMN08bqOCpH/w/e7ULs8KrDsjVS+Fmrt8Na8ZIKmDwheOZJhTMXiWTk3y
	hAXp72HFMmDiW9NVmPHlV41AiiMYvxtaGAKacYsoX+ey/UGTBF3Y6gNbxIKA2U4HWYx5iwLAgMs
	KYJo3Q8M9sqj6yRoULqRGz8Ak3qsyqjvRVwPJsptUVm3lOdnYAdvfO9qpQXF6Hhc160q4Vv+tdL
	HiFrzlDLJ6ZU8uCtx/rgj5M7IQSqsST8uay2ObCZpCBxjUZWwfrj6LffGbUbsysqLQ6QrqNJapa
	XfKmIMNmZKjrJqzaHtsH87RycHz259C8RMKLkVAO7IFomGrSZPcbQz6v+f8tGTRp3+tPhMPHxbo
	9YUIvQ8PQkPiw=
X-Received: by 2002:a05:6820:604:b0:6f4:9618:bada with SMTP id 006d021491bc7-71b7a42a8a4mr17133351eaf.0.1796057539386;
        Mon, 30 Nov 2026 08:52:19 -0800 (PST)
X-Received: by 2002:a05:6820:604:b0:6f4:9618:bada with SMTP id 006d021491bc7-71b7a42a8a4mr17133323eaf.0.1796057538826;
        Mon, 30 Nov 2026 08:52:18 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:52:18 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 18/21] wifi: nl80211/cfg80211: add NAN group key capabilities to NAN functions
Date: Mon, 30 Nov 2026 22:21:05 +0530
Message-Id: <20261130165108.3137042-19-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-GUID: zvxaDCfxs0x5z1SX3CFsKhfZu6iBVqZc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX9Q4K2E72WB6g
 S57tWuwdOHgi2ShEI8Z0/Eb52YpXIlHcM/v1zy6uyYZTEPoXIzrV8YfsnbVvCDrTqdUmFeedVVY
 bcT4L+WhEFnozv6p/hOimgm81xnES00=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0da9c4 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=6kfLZSOF5Ya0HdNfenEA:9 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXwJehqdUsRr9d
 ZZKHIRHJEdnQi2MaYsKltMKX3AaD2Q1iLOSbNanLnklB/SS5vezcMkxDy4K6aQXtd41FnVLqCJ8
 CKDX8H+AzwoDlUJmCkijRHt5O3ajynrDEYLzn86A8793Lvv6SUjpqm3jQqA6h/oj9OvNubO8Zm0
 7W+lmaYtuDYwoQmt/CKMfv4dbgT9Dhl/pT/xvifI+f05o1yDVEVVWFIwn7nhsqAlI5rKvx9A3My
 HrsT6Bq7ZmGR+mzBt0vGD+B5LzyvYrLlG7RhKjGuVxvthBHg2/r2qvRtzEoZ8wGT52BWzPLIfiS
 CFyWPaeJdAQBRtIhkrmFgKhpg7ELKtdLuKuYPu7IoZGDmntoysJ5gS+4KV9BvJ8r+ddyy7cK5Cv
 DWV6q09up51zYqZEJ8CoYRoJC6zdfxRI5qf6V4Hv9uFkRwU9pzJDqMSIxbOU8vRpcQ7BMvkwFbo
 d+EOeCb2/WTRd49tDVg==
X-Proofpoint-ORIG-GUID: zvxaDCfxs0x5z1SX3CFsKhfZu6iBVqZc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

From: Vinay Gannevaram <vganneva@qti.qualcomm.com>

A NAN service advertises in its Cipher Suite Info attribute whether it
supports group keys (GTK and IGTK, optionally BIGTK) and whether IGTK
and BIGTK use NCS-BIP-GMAC-256 instead of NCS-BIP-CMAC-128. With an
offloaded Discovery Engine and NDP setup, the device builds this
attribute for the Service Discovery Frames of the function and for the
NDP setup frames, and it distributes and installs the group keys during
NDP setup. So far, NDP offload only covers the GTK, which is requested
per NDP.

Add NL80211_NAN_FUNC_GROUP_KEYS and NL80211_NAN_FUNC_BIP_GMAC_256 to
configure the group-key support of a function. The device also uses it
for NDPs of the service and establishes the group keys that both peers
support; the per-NDP GTK requirement and GTK cipher are unchanged. Use
typed attributes rather than the raw capability field, whose other bits,
such as the number of replay counters, are properties of the device.

Signed-off-by: Vinay Gannevaram <vganneva@qti.qualcomm.com>
Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 31 +++++++++++++++++++++++++------
 include/uapi/linux/nl80211.h | 34 +++++++++++++++++++++++++++++++---
 net/wireless/nl80211.c       | 18 ++++++++++++++++++
 3 files changed, 74 insertions(+), 9 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index b539266d0256..f056eea67a0d 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4404,7 +4404,8 @@ struct cfg80211_nan_peer_sched {
  * @pmk_len: length of @pmk in bytes
  * @pmkid: PMKID (16 octets) to include in the NDP Request, or NULL if absent
  * @gtk_required: if true, GTK protection is required for group-addressed data
- *	frames
+ *	frames. IGTK and BIGTK follow the service group-key support, see
+ *	&cfg80211_nan_func.group_keys.
  * @gtk_cipher: GTK cipher suite ID, valid when @gtk_required is true
  * @ipv6_intf_id: IPv6 link-local interface identifier, or NULL if absent
  * @ndp_id: output NDP ID assigned by the driver on success (1-255)
@@ -4459,7 +4460,8 @@ struct cfg80211_nan_ndp_initiate {
  *	@cipher_suite and %NL80211_EXT_FEATURE_SECURE_NAN.
  * @pmk_len: length of @pmk in bytes
  * @gtk_required: if true, GTK protection is required for group-addressed data
- *	frames
+ *	frames. IGTK and BIGTK follow the service group-key support, see
+ *	&cfg80211_nan_func.group_keys.
  * @gtk_cipher: GTK cipher suite ID, valid when @gtk_required is true
  * @ipv6_intf_id: IPv6 link-local interface identifier, or NULL if absent
  * @transport_info: if true, convey @transport_port and @transport_protocol to
@@ -4523,7 +4525,9 @@ struct cfg80211_nan_ndp_terminate {
  * @ssi_len: length of @ssi
  * @cipher_suite: initiator's cipher suite ID
  * @pmkid: PMKID from the peer's SCIA attribute (16 bytes), or NULL if absent
- * @gtk_required: if true, initiator requires GTK protection
+ * @gtk_required: if true, the initiator requires GTK protection. IGTK and
+ *	BIGTK follow the service group-key support, see
+ *	&cfg80211_nan_func.group_keys.
  * @gtk_cipher: GTK cipher suite ID, included when @gtk_required is true
  * @ipv6_intf_id: initiator's IPv6 link-local interface identifier, or NULL
  *	if absent
@@ -4668,7 +4672,19 @@ struct cfg80211_nan_func_filter {
  * @security_required: if true, the SDEA Security Required bit is set. Requires
  *	@data_path_required and %NL80211_EXT_FEATURE_SECURE_NAN.
  * @gtk_required: if true, the SDEA GTK Required bit is set for GTK protection
- *	of group-addressed data frames. Requires
+ *	of group-addressed data frames. This is independent of @group_keys,
+ *	which advertises service group-key support. Requires
+ *	%NL80211_EXT_FEATURE_SECURE_NAN.
+ * @group_keys: group-key support of the service, advertised in the Cipher Suite
+ *	Info attribute of the Service Discovery Frames of this function, as
+ *	defined by &enum nl80211_nan_group_keys. With
+ *	%WIPHY_NAN_FLAGS_OFFLOAD_NDP the device also uses it for NDPs of the
+ *	service: it advertises it in NDP setup frames (an NDP initiator uses its
+ *	subscribe function) and establishes the group keys that both peers
+ *	support. If zero, no group-key support is advertised. Requires
+ *	%NL80211_EXT_FEATURE_SECURE_NAN.
+ * @bip_gmac_256: if true, IGTK and BIGTK use NCS-BIP-GMAC-256 instead of
+ *	NCS-BIP-CMAC-128. Requires @group_keys and
  *	%NL80211_EXT_FEATURE_SECURE_NAN.
  * @pairing_bootstrap_methods: bitmap of supported NAN pairing
  *	bootstrapping methods per the Wi-Fi Aware Specification Table 9-321.
@@ -4727,6 +4743,8 @@ struct cfg80211_nan_func {
 	bool data_path_required;
 	bool security_required;
 	bool gtk_required;
+	u8 group_keys;
+	bool bip_gmac_256;
 	u16 pairing_bootstrap_methods;
 	u32 *csids;
 	u8 num_csids;
@@ -6779,8 +6797,9 @@ struct wiphy_radio {
  *	%NL80211_CMD_NAN_SET_NON_EVAC_CHANNELS. The device learns and manages
  *	peer NAN schedules; userspace must not set them with
  *	%NL80211_CMD_NAN_SET_PEER_SCHED. The device assigns NDP IDs for locally
- *	initiated NDPs, derives, installs, and removes PTKs and, when requested,
- *	GTKs. The device creates and removes NDI peer stations for offloaded
+ *	initiated NDPs, derives, installs, and removes PTKs and, when
+ *	negotiated, GTKs, IGTKs, and BIGTKs (see &cfg80211_nan_func.group_keys).
+ *	The device creates and removes NDI peer stations for offloaded
  *	NDPs. NDP offload is supported on all bands in
  *	&wiphy.nan_supported_bands. The device supplies the band-specific
  *	capabilities, such as the HE 6 GHz band and EHT capabilities, and the
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index e0d81820204c..2ab8f0c0bd1d 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -7881,6 +7881,17 @@ enum nl80211_nan_publish_type {
 	NL80211_NAN_UNSOLICITED_PUBLISH = 1 << 1,
 };
 
+/**
+ * enum nl80211_nan_group_keys - NAN group key support
+ * @NL80211_NAN_GROUP_KEYS_GTK_IGTK: the service supports GTK and IGTK.
+ * @NL80211_NAN_GROUP_KEYS_GTK_IGTK_BIGTK: the service supports GTK, IGTK,
+ *	and BIGTK.
+ */
+enum nl80211_nan_group_keys {
+	NL80211_NAN_GROUP_KEYS_GTK_IGTK = 1,
+	NL80211_NAN_GROUP_KEYS_GTK_IGTK_BIGTK = 2,
+};
+
 /**
  * enum nl80211_nan_func_term_reason - NAN functions termination reason
  *
@@ -7945,7 +7956,9 @@ enum nl80211_nan_func_term_reason {
  *	and %NL80211_EXT_FEATURE_SECURE_NAN.
  * @NL80211_NAN_FUNC_GTK_REQUIRED: flag attribute. Sets the SDEA "GTK
  *	Required" bit for GTK protection of group-addressed data frames.
- *	Requires %NL80211_EXT_FEATURE_SECURE_NAN.
+ *	This is separate from @NL80211_NAN_FUNC_GROUP_KEYS, which advertises the
+ *	service's group-key support in its Cipher Suite Info attribute. Requires
+ *	%NL80211_EXT_FEATURE_SECURE_NAN.
  * @NL80211_NAN_FUNC_PAIRING_BOOTSTRAP_METHODS: u16 bitmap of supported
  *	NAN pairing bootstrapping methods as defined in Wi-Fi Aware
  *	specification Table 9-321. Each bit corresponds to one method. Requires
@@ -7980,6 +7993,17 @@ enum nl80211_nan_func_term_reason {
  *	Subscribe messages, and Vendor Specific attributes are accepted; any
  *	other attribute is rejected. The device appends the attributes
  *	unmodified. Requires %NL80211_NAN_CAPA_FUNC_EXTRA_ATTRS.
+ * @NL80211_NAN_FUNC_GROUP_KEYS: u8 attribute, see &enum nl80211_nan_group_keys.
+ *	Group-key support of the service, advertised in the Cipher Suite Info
+ *	attribute of the Service Discovery Frames of this function. With
+ *	%NL80211_NAN_CAPA_OFFLOAD_NDP the device also uses it for NDPs of the
+ *	service: it advertises it in the NDP setup frames (an NDP initiator uses
+ *	its subscribe function) and establishes the group keys that both peers
+ *	support. If absent, no group-key support is advertised. Requires
+ *	%NL80211_EXT_FEATURE_SECURE_NAN.
+ * @NL80211_NAN_FUNC_BIP_GMAC_256: flag attribute. IGTK and BIGTK use
+ *	NCS-BIP-GMAC-256 instead of NCS-BIP-CMAC-128. Requires
+ *	@NL80211_NAN_FUNC_GROUP_KEYS and %NL80211_EXT_FEATURE_SECURE_NAN.
  *
  * @NUM_NL80211_NAN_FUNC_ATTR: internal
  * @NL80211_NAN_FUNC_ATTR_MAX: highest NAN function attribute
@@ -8017,6 +8041,8 @@ enum nl80211_nan_func_attributes {
 	NL80211_NAN_FUNC_CHAN,
 	NL80211_NAN_FUNC_RANGE_REPORT,
 	NL80211_NAN_FUNC_EXTRA_ATTRS,
+	NL80211_NAN_FUNC_GROUP_KEYS,
+	NL80211_NAN_FUNC_BIP_GMAC_256,
 
 	/* keep last */
 	NUM_NL80211_NAN_FUNC_ATTR,
@@ -8235,7 +8261,8 @@ enum nl80211_nan_conf_attributes {
  *	it carries the PMKID received in the peer's SCIA for cached-PMK lookup.
  * @NL80211_NAN_NDP_ATTR_GTK_REQUIRED: flag indicating that GTK protection is
  *	required for group-addressed data frames. Requires
- *	@NL80211_NAN_NDP_ATTR_GTK_CIPHER; IGTK and BIGTK are not covered.
+ *	@NL80211_NAN_NDP_ATTR_GTK_CIPHER. IGTK and BIGTK are set up according to
+ *	the group-key support of the service, see %NL80211_NAN_FUNC_GROUP_KEYS.
  * @NL80211_NAN_NDP_ATTR_GTK_CIPHER: u32 GTK cipher suite ID. Required if
  *	@NL80211_NAN_NDP_ATTR_GTK_REQUIRED is set.
  * @NL80211_NAN_NDP_ATTR_IPV6_INTF_ID: binary IPv6 link-local interface
@@ -9556,7 +9583,8 @@ enum nl80211_s1g_short_beacon_attrs {
  *	peer NAN schedules; userspace must not set them with
  *	%NL80211_CMD_NAN_SET_PEER_SCHED. The device assigns NDP IDs for locally
  *	initiated NDPs and derives, installs, and removes data path keys (PTK
- *	and, when requested, GTK). The device creates and removes NDI peer
+ *	and, when negotiated, GTK, IGTK, and BIGTK, see
+ *	%NL80211_NAN_FUNC_GROUP_KEYS). The device creates and removes NDI peer
  *	stations for offloaded NDPs. Userspace must not add those NDI peer
  *	stations or their keys. NDP offload is supported on every band that the
  *	device reports for NAN in %NL80211_ATTR_BANDS. The device supplies the
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 537bd6cb934f..a4e86c420ef4 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -1486,6 +1486,10 @@ nl80211_nan_func_policy[NL80211_NAN_FUNC_ATTR_MAX + 1] = {
 		NLA_POLICY_VALIDATE_FN(NLA_BINARY,
 				       validate_nan_func_extra_attrs,
 				       IEEE80211_MAX_DATA_LEN),
+	[NL80211_NAN_FUNC_GROUP_KEYS] =
+		NLA_POLICY_RANGE(NLA_U8, NL80211_NAN_GROUP_KEYS_GTK_IGTK,
+				 NL80211_NAN_GROUP_KEYS_GTK_IGTK_BIGTK),
+	[NL80211_NAN_FUNC_BIP_GMAC_256] = { .type = NLA_FLAG },
 };
 
 /* policy for Service Response Filter attributes */
@@ -17797,6 +17801,11 @@ static int nl80211_nan_add_func(struct sk_buff *skb,
 	func->security_required =
 		nla_get_flag(tb[NL80211_NAN_FUNC_SECURITY_REQUIRED]);
 	func->gtk_required = nla_get_flag(tb[NL80211_NAN_FUNC_GTK_REQUIRED]);
+	if (tb[NL80211_NAN_FUNC_GROUP_KEYS])
+		func->group_keys =
+			nla_get_u8(tb[NL80211_NAN_FUNC_GROUP_KEYS]);
+	func->bip_gmac_256 =
+		nla_get_flag(tb[NL80211_NAN_FUNC_BIP_GMAC_256]);
 
 	if (func->security_required && !func->data_path_required) {
 		NL_SET_ERR_MSG(info->extack,
@@ -17806,6 +17815,8 @@ static int nl80211_nan_add_func(struct sk_buff *skb,
 	}
 
 	if (func->security_required || func->gtk_required ||
+	    tb[NL80211_NAN_FUNC_GROUP_KEYS] ||
+	    tb[NL80211_NAN_FUNC_BIP_GMAC_256] ||
 	    tb[NL80211_NAN_FUNC_PAIRING_BOOTSTRAP_METHODS] ||
 	    tb[NL80211_NAN_FUNC_CSIDS] || tb[NL80211_NAN_FUNC_ND_PMK]) {
 		if (!wiphy_ext_feature_isset(wdev->wiphy,
@@ -17816,6 +17827,13 @@ static int nl80211_nan_add_func(struct sk_buff *skb,
 			goto out;
 		}
 
+		if (func->bip_gmac_256 && !func->group_keys) {
+			NL_SET_ERR_MSG(info->extack,
+				       "BIP-GMAC-256 requires group key support");
+			err = -EINVAL;
+			goto out;
+		}
+
 		if (tb[NL80211_NAN_FUNC_PAIRING_BOOTSTRAP_METHODS])
 			func->pairing_bootstrap_methods =
 				nla_get_u16(tb[NL80211_NAN_FUNC_PAIRING_BOOTSTRAP_METHODS]);
-- 
2.34.1

