Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057530;
	b=Y/+fLzdntIziJ0zALMgFHo7jr+3qzbageQY0StVplNhBMgumXMCXAXabaiEoDOuejO4l
	 2N+h/uLu5yxSruP2jjJymuoozf4f9bONHPFI7j1GWkP9hvGGjwKSPQ6bgMVoRJYAoPvL6
	 kptyV30chaB7rgEHjr9HxPsvvd85nQpkoicinCvV+uK/Xn++PknXP8SJGBar/4xQ1CCct
	 ocX/fHZwmWtOSL2mNqM3dGCnW5LGAH3SpzRX2ew/U9t0lFRXCLhp9Rdb1kO+YddcPLiHr
	 f3RIhSSlltzw15CAoFXWPAFBMEr87ACx3USjnRYzJ1Jdqe1OP0lgLJXtFvWDHFtOyxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zm0xyTMOJhyji4StpURFZEt5lC/eYpiE+OuBF3RwiJw=;
	b=gETN6Mw0ERKsGTdTg/Am1GQkHOl+WfhioLt3oJGHVOD3Pcp5ROpXSn+3bs3zQRziBAmA
	 O8Ynuxzg3MRo/YSVF1oTSO5bMzdvRd9VJuRmCHgLopPPpXTT/YCkD6jVdtDJ+Px9ofC/i
	 YfXS/sduCxIF66S4MdMVuOR62DInQBtfwXUFZA4PJgBjD0Y7hdKdm8quVFCOGOiXh+ZMK
	 shTN5dqYXcDiR04y9j2MQifpuviKi9bn0tTJMwF9HLcw1+seZ5E1fHfBKt5zZeI/Ieeam
	 j/3SjyoVSmlYejV8Bl0DUrfWqHZHU28ePgRhqEzAUAqHTX0SJLBbnei5BpAcGsmBsIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ihs9Z4nu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AmlWMSe9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFBF606A320
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFBF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ihs9Z4nu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AmlWMSe9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjuQj2696829
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Zm0xyTMOJhy
	ji4StpURFZEt5lC/eYpiE+OuBF3RwiJw=; b=ihs9Z4nuxykDz6X7SsdbNNMRh2q
	tDIostY1ZbItJisy5MIuM7if75ANPSz+zGI9ilJ+V/8X7mji7JiN03Qhs1ctEwGw
	c2v8hfw+2sVxM/S9PsDr+cJE7Ta3EX/k79NeWcKYla77uo6cfXAHMD/USBNwA8yJ
	UVgKvu3OcVHLre3zDTYAvrAVlYXzV6hYSJWT6OivJGsp8y6AlhyDe8pORGiVsnMZ
	tBxzK7xsQilEvVhsYAoyM4S9mJVzYs1xmhRhNULooCLvqmP8+gg8SUC/EqD/tyJ/
	miUpiikhPwgnozR7fm/ZxH0zKGhFm+6JVhRBXxyga7NKctzbRqaDjDHI/Rg==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793hknt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:08 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862bca06702so16790812a34.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057528; x=1796662328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zm0xyTMOJhyji4StpURFZEt5lC/eYpiE+OuBF3RwiJw=;
        b=AmlWMSe9XiXqxI3QqL758gAzIrbSQVcd/X4UzLIg3dsTFCrM9tX30xSkNNvXWpKdeq
         SVI4vHMp3gBxUSdr+0ULF2a2N6xiV8T7roBKHyMydyS3V50/yh/TnBzl1noVFmxUU9ry
         C6pYa3g5bs60HFDhdGutemv03SLARn35TNwEhwQiJtTZTkZHpO1qbIdCtbfBX8AG9jkr
         +QTc4qqfhFGiBknxakhFccRzO6xlaFeCaj+BLi/fucjwKuwuphH3c3z4VGJErms9dP0V
         2YpRQoXQB4tBLZW2zMrGad/Y0C7oz0uCa0V6phsKhS4WrxiUk3MnWki8BF5EPlo1PMRt
         HP8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057528; x=1796662328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zm0xyTMOJhyji4StpURFZEt5lC/eYpiE+OuBF3RwiJw=;
        b=piHMx5Bex05kBK/2GXNvUpFOywSEtwUaPZkjQJg+oRU1bDgHTPJKaDpHLp90XJWUyB
         pOAQ5QXMdW0OojzvOKK/8pjVu4qC07IZWMQSMvBTCENgYQlhOCpCGxRMGV0pc2Pfwvjv
         n43TgpRDbGUXlAFRK1NYVeYAW7NksBdc0RP9OYZABCcHo32lFG8w5ewidsbHlGCsfurq
         jpPskW3fVZMkFEZYEUzMXVSPEDrHxoLItx4UBiuINV8cKQC+gLmz5K7xxjeOgz4o4292
         6VufGUPPFNW/HNwB835KU5l+w0Zuu1jgrZ9HyUh7kHncuVaAkzCZVgEKBFjgdiTEWfLP
         PE6w==
X-Gm-Message-State: APuU4Z9EJl54Ud6EiY5X2Nad0S0K36Xh0eZJQWug6iaIUHFFzSawEpYj
	FA5OolfzJD8ZphL0Q4BcphEJDpUT6ym6AZ7xFtO/aVJ4WHjL6madJA/b+/uFbPo+UKvDWPn3jU9
	Km7AVJgFe5sShIEgTJY5Ycm5zxAJIj7cFjATjFyxNYIeGdE/sYXDcSYmmdv4F69dFIdM76w==
X-Gm-Gg: AZFdTZeLK/Y+DS7Y1Z8gKDhLjeYzMyNyCI78sv6I9aQfO5uPNLvmld/0j2X/shhBp22
	ksO9OwpMcOrnFfm8os4a00Z+y9vdo8pvTkgt6ZrTMv215PNcZTlkOvCWcssuCewT+ssaCVWmT72
	KPj6So1v9uS6yKp99gGk6sKpB6Td0G35khwbJZZ5nykkIs+VdK68DFnMrvlyasRtTCfY17ij7eB
	ygiXjjvljYVBET2gGzhCyoZfexlll+PTIAksDuHDY+gt8d4VKFg28H9F2QCc0KABMwg7kTZcU4+
	yw8ouHuMVr60dVSzjaUIqRcK9BbNXn11/zkdF5TcQBjtuKZxbgjiV10mvK81xO+6foN2gD0rFou
	fTD6aYlogHrhUEqi8q5CEf8xd5uIesfNSekD1AlIKdZBGDgDP6LOz9LzpPSiWHsZTruTxbYjJSs
	V+yUF5E2YLGhk=
X-Received: by 2002:a05:6830:2b23:b0:862:bda5:b876 with SMTP id 46e09a7af769-863157af873mr38055491a34.12.1796057527629;
        Mon, 30 Nov 2026 08:52:07 -0800 (PST)
X-Received: by 2002:a05:6830:2b23:b0:862:bda5:b876 with SMTP id 46e09a7af769-863157af873mr38055466a34.12.1796057527157;
        Mon, 30 Nov 2026 08:52:07 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:52:06 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 14/21] wifi: nl80211/cfg80211: add support for NDP status indication
Date: Mon, 30 Nov 2026 22:21:01 +0530
Message-Id: <20261130165108.3137042-15-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX66TywTGFkZd3
 nFRVqsMTnhzy3OUg4bcjPYk8fxlygvokrGXNVTkm8KcX551N2be5vw/QFxds5etjmFFNmn+b8aj
 Ehzj1Oj2g+b8CXjy7tZJsuZdf7f6IcA=
X-Proofpoint-ORIG-GUID: _EXeZGcjo0vLs8UhXBmFrqpiPsm2NB0B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX3/tIXDkPMYme
 X5xfSzRrNpKrsJj1oDr0oHPh3TsylR9KLkDRajT79NRPWczz0KSdAfad1thUlZj13rdQ/n3Wl41
 2veMXlSnwFHY5a4zNFeIYKQhemj/ZmTJrmmBTF5OqUg0evvyGbcOEFPQGVls3YzOY8uHUKT1mJ4
 3RQpQwZX6nq3F0PPlVDb2nDsvm0//ITvLXpn2vn2tcaX36yJevD8zc9nGaxKElzrAjwjZP3CFnl
 NWXT1su+uSVbQT1HnzniywDPQMAZkuhSJBo/WMYGlQRh++MAaC4i6R8aR/Wz3VRw+by2jBLJhV3
 03uyv2yXNeYyedhzkHrRl/iyy7BSTZPWpRq3CQhxUPAGgRLLRfrzN4EIGZYcgiFxN4/2ySDTF8V
 CFH918WGQ650OXG5s7HpwSqWePEBD+QZeqa2037z2DYhB0NtK6N7IbKAwQkMaDO6m6NJaw3+O9Z
 35iwzyZrJQ5jetv5CXg==
X-Proofpoint-GUID: _EXeZGcjo0vLs8UhXBmFrqpiPsm2NB0B
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0da9b8 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=KIs_r_sxcAyzomjtXGYA:9 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

Add NL80211_CMD_NAN_NDP_STATUS to notify both NDP peers when setup
finishes. Use the ACCEPT flag to indicate successful setup and include
the responder NDI on success; report the rejection or failure reason
otherwise.

Add cfg80211_nan_ndp_status() and its parameter structure, validate the
notification parameters, trace the status without key material, and
deliver it to the NAN owner or multicast group. Include the transport
port and protocol received from the peer when present.

Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 54 +++++++++++++++++++++++
 include/uapi/linux/nl80211.h | 22 ++++++++--
 net/wireless/nl80211.c       | 83 ++++++++++++++++++++++++++++++++++++
 net/wireless/trace.h         | 73 +++++++++++++++++++++++++++++++
 4 files changed, 228 insertions(+), 4 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index c64f77d969e9..93a69f2a8db9 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4550,6 +4550,43 @@ struct cfg80211_nan_ndp_request_params {
 	u8 transport_protocol;
 };
 
+/**
+ * struct cfg80211_nan_ndp_status_params - NAN NDP status event parameters
+ *
+ * Sent exactly once to userspace for each NDP setup attempt, after the driver
+ * completes setup successfully, fails it, or times it out. This covers both
+ * locally initiated NDPs and peer requests reported to userspace.
+ *
+ * @peer_nmi: peer NMI address
+ * @ndp_id: NDP ID
+ * @init_ndi: initiator NDI MAC address
+ * @resp_ndi: responder NDI MAC address (valid when @accepted is true)
+ * @accepted: if true, NDP setup succeeded; if false, setup failed
+ * @reason: Wi-Fi Aware reason code for failure (valid when @accepted is false)
+ * @ssi: response service-specific info (may be NULL)
+ * @ssi_len: length of @ssi
+ * @ipv6_intf_id: peer's IPv6 link-local interface identifier, or NULL if absent
+ * @transport_info: if true, the peer included transport information
+ * @transport_port: transport port received from the peer when
+ *	@transport_info is true
+ * @transport_protocol: IANA protocol number received from the peer when
+ *	@transport_info is true
+ */
+struct cfg80211_nan_ndp_status_params {
+	const u8 *peer_nmi;
+	u8 ndp_id;
+	const u8 *init_ndi;
+	const u8 *resp_ndi;
+	bool accepted;
+	u8 reason;
+	const u8 *ssi;
+	u8 ssi_len;
+	const u8 *ipv6_intf_id;
+	bool transport_info;
+	u16 transport_port;
+	u8 transport_protocol;
+};
+
 /**
  * enum cfg80211_nan_conf_changes - indicates changed fields in NAN
  * configuration
@@ -11728,6 +11765,23 @@ cfg80211_nan_ndp_request(struct wireless_dev *wdev,
 			 const struct cfg80211_nan_ndp_request_params *params,
 			 gfp_t gfp);
 
+/**
+ * cfg80211_nan_ndp_status - notify userspace that NDP setup is complete
+ * @wdev: the wireless device reporting the event
+ * @params: NDP status parameters
+ * @gfp: allocation flags
+ *
+ * Notify userspace that NAN Data Path setup is complete. Includes the
+ * setup status and, if successful, the responder NDI. Call exactly once for
+ * every locally initiated setup attempt and every indicated peer request,
+ * including failure and timeout (for example, when the peer does not respond).
+ * Only valid when %WIPHY_NAN_FLAGS_OFFLOAD_NDP is set.
+ */
+void
+cfg80211_nan_ndp_status(struct wireless_dev *wdev,
+			const struct cfg80211_nan_ndp_status_params *params,
+			gfp_t gfp);
+
 /**
  * cfg80211_incumbent_signal_notify - Notify userspace of incumbent signal detection
  * @wiphy: the wiphy to use
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index adf8af2314c2..69654a365f83 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -1613,6 +1613,16 @@
  *	optionally %NL80211_NAN_NDP_ATTR_REASON. The command reply acknowledges
  *	the request; teardown completion is reported asynchronously by the
  *	termination notification.
+ * @NL80211_CMD_NAN_NDP_STATUS: Notification-only event sent to userspace on the
+ *	initiator and responder sides when NDP setup finishes, successfully or
+ *	not. It carries %NL80211_ATTR_MAC and %NL80211_ATTR_NAN_NDP, including
+ *	transport information when it was included by the peer. If
+ *	%NL80211_NAN_NDP_ATTR_ACCEPT is present, setup succeeded and
+ *	%NL80211_NAN_NDP_ATTR_RESP_NDI is present; otherwise the notification
+ *	carries %NL80211_NAN_NDP_ATTR_REASON. Exactly one status notification is
+ *	sent for each setup attempt, whether initiated locally or from an
+ *	indicated peer request. It is sent after success, failure, or timeout,
+ *	including when the peer does not respond.
  *
  * @NL80211_CMD_MAX: highest used command number
  * @__NL80211_CMD_AFTER_LAST: internal use
@@ -1904,6 +1914,7 @@ enum nl80211_commands {
 	NL80211_CMD_NAN_NDP_INITIATE,
 	NL80211_CMD_NAN_NDP_RESPOND,
 	NL80211_CMD_NAN_NDP_TERMINATE,
+	NL80211_CMD_NAN_NDP_STATUS,
 
 	/* add new commands above here */
 
@@ -8213,8 +8224,8 @@ enum nl80211_nan_conf_attributes {
  *	%NL80211_CMD_NAN_NDP_INITIATE and in an accepting
  *	%NL80211_CMD_NAN_NDP_RESPOND. The driver carries these values in the
  *	NDPE Service Info TLV (Generic Service Protocol). If the peer does not
- *	support NDPE, these values are not conveyed. Peer-request notifications
- *	include the pair when it was included by the peer.
+ *	support NDPE, these values are not conveyed. Peer-request and status
+ *	notifications include the pair when it was included by the peer.
  * @NL80211_NAN_NDP_ATTR_TRANSPORT_PROTOCOL: u8 IANA protocol number. Must be
  *	supplied with @NL80211_NAN_NDP_ATTR_TRANSPORT_PORT.
  * @NL80211_NAN_NDP_ATTR_QOS_MIN_SLOTS: optional u8 Minimum Time Slots field of
@@ -8229,10 +8240,13 @@ enum nl80211_nan_conf_attributes {
  *	%NL80211_CMD_NAN_NDP_RESPOND.
  * @NL80211_NAN_NDP_ATTR_ACCEPT: flag. If present in
  *	%NL80211_CMD_NAN_NDP_RESPOND, it accepts the request; if absent, it is
- *	rejected.
+ *	rejected. In %NL80211_CMD_NAN_NDP_STATUS it indicates setup succeeded
+ *	and @NL80211_NAN_NDP_ATTR_RESP_NDI is present.
  * @NL80211_NAN_NDP_ATTR_REASON: u8 Wi-Fi Aware reason code, not an IEEE 802.11
  *	reason code (%NL80211_ATTR_REASON_CODE). Used for rejection with
- *	%NL80211_CMD_NAN_NDP_RESPOND.
+ *	%NL80211_CMD_NAN_NDP_RESPOND, setup failure with
+ *	%NL80211_CMD_NAN_NDP_STATUS, or termination with
+ *	%NL80211_CMD_NAN_NDP_TERMINATE.
  * @__NL80211_NAN_NDP_ATTR_LAST: Internal.
  * @NL80211_NAN_NDP_ATTR_MAX: Highest NDP attribute.
  */
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 72bd2c23c941..580252bb001c 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -19087,6 +19087,89 @@ cfg80211_nan_ndp_request(struct wireless_dev *wdev,
 }
 EXPORT_SYMBOL(cfg80211_nan_ndp_request);
 
+void
+cfg80211_nan_ndp_status(struct wireless_dev *wdev,
+			const struct cfg80211_nan_ndp_status_params *params,
+			gfp_t gfp)
+{
+	struct wiphy *wiphy = wdev->wiphy;
+	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wiphy);
+	struct nlattr *ndp_attr;
+	struct sk_buff *msg;
+	void *hdr;
+
+	if (WARN_ON_ONCE(!params->peer_nmi || !params->init_ndi ||
+			 !params->ndp_id ||
+			 wdev->iftype != NL80211_IFTYPE_NAN ||
+			 !(wiphy->nan_capa.flags &
+			   WIPHY_NAN_FLAGS_OFFLOAD_NDP)))
+		return;
+
+	if (WARN_ON_ONCE(params->accepted && !params->resp_ndi))
+		return;
+
+	trace_cfg80211_nan_ndp_status(wiphy, wdev, params);
+
+	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, gfp);
+	if (!msg)
+		return;
+
+	hdr = nl80211hdr_put(msg, 0, 0, 0, NL80211_CMD_NAN_NDP_STATUS);
+	if (!hdr)
+		goto nla_put_failure;
+
+	if (nla_put_u32(msg, NL80211_ATTR_WIPHY, rdev->wiphy_idx) ||
+	    nla_put_u64_64bit(msg, NL80211_ATTR_WDEV, wdev_id(wdev),
+			      NL80211_ATTR_PAD) ||
+	    nla_put(msg, NL80211_ATTR_MAC, ETH_ALEN, params->peer_nmi))
+		goto nla_put_failure;
+
+	ndp_attr = nla_nest_start_noflag(msg, NL80211_ATTR_NAN_NDP);
+	if (!ndp_attr)
+		goto nla_put_failure;
+
+	if (nla_put_u8(msg, NL80211_NAN_NDP_ATTR_ID, params->ndp_id) ||
+	    nla_put(msg, NL80211_NAN_NDP_ATTR_INIT_NDI, ETH_ALEN,
+		    params->init_ndi))
+		goto nla_put_failure;
+
+	if (params->accepted) {
+		if (nla_put_flag(msg, NL80211_NAN_NDP_ATTR_ACCEPT) ||
+		    nla_put(msg, NL80211_NAN_NDP_ATTR_RESP_NDI, ETH_ALEN,
+			    params->resp_ndi))
+			goto nla_put_failure;
+	} else if (nla_put_u8(msg, NL80211_NAN_NDP_ATTR_REASON,
+			      params->reason)) {
+		goto nla_put_failure;
+	}
+
+	if (params->ssi && params->ssi_len &&
+	    nla_put(msg, NL80211_NAN_NDP_ATTR_SSI, params->ssi_len,
+		    params->ssi))
+		goto nla_put_failure;
+
+	if (params->ipv6_intf_id &&
+	    nla_put(msg, NL80211_NAN_NDP_ATTR_IPV6_INTF_ID,
+		    NL80211_NAN_NDP_IPV6_INTF_ID_LEN, params->ipv6_intf_id))
+		goto nla_put_failure;
+
+	if (params->transport_info &&
+	    (nla_put_u16(msg, NL80211_NAN_NDP_ATTR_TRANSPORT_PORT,
+			 params->transport_port) ||
+	     nla_put_u8(msg, NL80211_NAN_NDP_ATTR_TRANSPORT_PROTOCOL,
+			params->transport_protocol)))
+		goto nla_put_failure;
+
+	nla_nest_end(msg, ndp_attr);
+	genlmsg_end(msg, hdr);
+	nl80211_send_nan_ndp_event(wdev, msg, gfp);
+	return;
+
+nla_put_failure:
+	nlmsg_free(msg);
+}
+EXPORT_SYMBOL(cfg80211_nan_ndp_status);
+
 static bool nl80211_nan_is_sched_empty(struct cfg80211_nan_local_sched *sched)
 {
 	if (!sched->n_channels)
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index 35076d7d7b70..1b41af59d40e 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -4773,6 +4773,79 @@ TRACE_EVENT(cfg80211_nan_ndp_request,
 #undef CFG80211_NDP_REQUEST_FMT_4
 #undef CFG80211_NDP_REQUEST_FMT_5
 
+#define CFG_NDP_STATUS_FMT_1 \
+	", peer_nmi: %pM, ndp_id: %u, init_ndi: %pM, "
+#define CFG_NDP_STATUS_FMT_2 \
+	"resp_ndi: %pM, accepted: %d, reason: %u, ssi_len: %u, "
+#define CFG_NDP_STATUS_FMT_3 \
+	"ssi: %s, ipv6_intf_id_present: %d, ipv6_intf_id: %s"
+
+TRACE_EVENT(cfg80211_nan_ndp_status,
+	TP_PROTO(struct wiphy *wiphy, struct wireless_dev *wdev,
+		 const struct cfg80211_nan_ndp_status_params *params),
+	TP_ARGS(wiphy, wdev, params),
+	TP_STRUCT__entry(
+		WIPHY_ENTRY
+		WDEV_ENTRY
+		__array(u8, peer_nmi, ETH_ALEN)
+		__field(u8, ndp_id)
+		__array(u8, init_ndi, ETH_ALEN)
+		__array(u8, resp_ndi, ETH_ALEN)
+		__field(bool, accepted)
+		__field(u8, reason)
+		__field(u8, ssi_len)
+		__dynamic_array(u8, ssi, params->ssi_len)
+		__field(bool, transport_info)
+		__field(u16, transport_port)
+		__field(u8, transport_protocol)
+		__field(bool, ipv6_intf_id_present)
+		__array(u8, ipv6_intf_id, NL80211_NAN_NDP_IPV6_INTF_ID_LEN)
+	),
+	TP_fast_assign(
+		WIPHY_ASSIGN;
+		WDEV_ASSIGN;
+		memcpy(__entry->peer_nmi, params->peer_nmi, ETH_ALEN);
+		__entry->ndp_id = params->ndp_id;
+		memcpy(__entry->init_ndi, params->init_ndi, ETH_ALEN);
+		if (params->resp_ndi)
+			memcpy(__entry->resp_ndi, params->resp_ndi, ETH_ALEN);
+		else
+			memset(__entry->resp_ndi, 0, ETH_ALEN);
+		__entry->accepted = params->accepted;
+		__entry->reason = params->reason;
+		__entry->ssi_len = params->ssi_len;
+		if (params->ssi && params->ssi_len)
+			memcpy(__get_dynamic_array(ssi), params->ssi,
+			       params->ssi_len);
+		__entry->transport_info = params->transport_info;
+		__entry->transport_port = params->transport_port;
+		__entry->transport_protocol = params->transport_protocol;
+		__entry->ipv6_intf_id_present = !!params->ipv6_intf_id;
+		if (params->ipv6_intf_id)
+			memcpy(__entry->ipv6_intf_id, params->ipv6_intf_id,
+			       NL80211_NAN_NDP_IPV6_INTF_ID_LEN);
+		else
+			memset(__entry->ipv6_intf_id, 0,
+			       NL80211_NAN_NDP_IPV6_INTF_ID_LEN);
+	),
+	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT
+		  CFG_NDP_STATUS_FMT_1 CFG_NDP_STATUS_FMT_2 CFG_NDP_STATUS_FMT_3
+		  ", transport_info: %d, transport_port: %u, transport_protocol: %u",
+		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->peer_nmi, __entry->ndp_id,
+		  __entry->init_ndi, __entry->resp_ndi, __entry->accepted,
+		  __entry->reason, __entry->ssi_len,
+		  __print_array(__get_dynamic_array(ssi), __entry->ssi_len,
+				sizeof(u8)),
+		  __entry->ipv6_intf_id_present,
+		  __print_array(__entry->ipv6_intf_id,
+				NL80211_NAN_NDP_IPV6_INTF_ID_LEN, sizeof(u8)),
+		  __entry->transport_info, __entry->transport_port,
+		  __entry->transport_protocol)
+);
+#undef CFG_NDP_STATUS_FMT_1
+#undef CFG_NDP_STATUS_FMT_2
+#undef CFG_NDP_STATUS_FMT_3
+
 TRACE_EVENT(cfg80211_incumbent_signal_notify,
 	TP_PROTO(struct wiphy *wiphy,
 		 const struct cfg80211_chan_def *chandef,
-- 
2.34.1

