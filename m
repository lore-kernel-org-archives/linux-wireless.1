Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057527;
	b=HSbyKvKHamSaqX7Fyv/97ywHG4wZoAzUnjWFkU0ZGxho+uptbb3RTMLSqeYQ2fI2CHeD
	 oNensg/0wVbTAtu3D7ZWhqCU25aVTRDsXbqVSHyYsZUjLLWFOzZzCtWLJd+4x8aWxoHtq
	 fTHC5OMvSiDtuipNBTTVyZqv6VBqB43RA5r0DHTDOLZr2nxt7PFdDlLRrSMon5P/hplH8
	 41fVFNhuKKNc9+i7oiBtBqJCZX6532HTjoif11+iyUGErsdBJbfUViWRKyLxGDVyqHj3X
	 0534ON5Wyw8+WzjgM0jPOXtvhePwCBdrHqcz+IXgr5Y93eRYHA8Elm/fX0LioPQbgZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j5W5hRiT/abPtEvf2CVWxKg0zie90lT7GNU5SNvyQfI=;
	b=nGhP+CZsvtUicd7Ut5/Yq9Dc3DxA/0RGbsKznmkIm3Artcv6Jkke75jFNGFSh4iUc/db
	 1hT647G5QqToKEzaYkNZGngGU4sBDXk9qs1HF5zVmY1Z4CuZuVuFU9z2bP695lXnf6Xgo
	 Kl3mNZl2Bd3D/JxFRd5ZnEjkIq+KDciBf9b080mv13vlTt/mTdsMqQQF3E2bS48GK0VZB
	 X+iqsczAI+yiRfHQEQFY8+g1HS9DrTlhN9ZsURHmd+VVYwq4O7trEYd5968wS+4OTPWwN
	 iwSQDuAUncfd83eVQELvAPCYsL71xQvuv1OC7jlWCdUYQG5jTaNRCDl/SvH4Bn42Www==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TzHADeai;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LsQqaLz0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4D0606A320
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB4D0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TzHADeai;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LsQqaLz0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUG8MQk1251283
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=j5W5hRiT/ab
	PtEvf2CVWxKg0zie90lT7GNU5SNvyQfI=; b=TzHADeaijgE+G8wsgygUL21eZdP
	ZaMwUkna1lVq8/Lnd1/4icRZPToWgptPqQ2/+/GFRRp5uK5CKwN9eFPzVANjHpvM
	ZJNXVt4sLRLO0MoiBgICaLzoNU2bbn/YghmCW2N5J720cxhYRd5PU2yd0Mhclf5H
	AeBPwnH76+1jRq1x4n9ZHwCmkc7a9XIgGdY7POQ2YTJ21qgakB55/iEma8xlu2hQ
	n4J13VPxprOjULvf1BumLGUEGVMuZD/yx+XkosTa4VefBURu9zF2GJ4qHkFA4mmD
	ZlBK29PTjk8tTIUQN3Dpax4+F/EJ+1+iSJsYvCUeLP8CWtC/JM91uKKrbvw==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3g5qk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:05 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862bdb93612so12547519a34.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057525; x=1796662325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j5W5hRiT/abPtEvf2CVWxKg0zie90lT7GNU5SNvyQfI=;
        b=LsQqaLz02UNfeI6dGbLiGB2Sa6nhgsblo3+CIP8bGNJL/kv4s3XHQifgAn8cE9HBZh
         7cJD91dJ8o8tIVgNi9WmnJzgSJeM75QDrvlwVbNieJhT+UiClj8VwNM0ss/RAkXi9rh0
         NTGhtfnC2StnThONh8ICKyRxL8AbLBbobBELg/uLInLvt2G7khZs0Z56cEOwiONqyw1t
         8nvJ+AEBuuLwlD3Y+9e15/JbyHlpEB+IcZx8+hMch6HuBVASzcxdZqcbZxPCU9T8627q
         D/NXlxo2cFC5T3T006qtvtv5lSyXYBqwnNXNR8+gjF/gn3O+5f/0fB9iKPlGcXzO2YuW
         c4lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057525; x=1796662325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j5W5hRiT/abPtEvf2CVWxKg0zie90lT7GNU5SNvyQfI=;
        b=GA75okwVb6d5aU6zsuMIh+WKo9m6fYIBs3NX5x4dDsXv+eHGy7rAFEbF7nDRjIYNJE
         6dSpkhLn08XHLHQ8ur/OJQU4Bmw6BrL3fibSgHZI4jRPTTNz8yNtml9n+f3APwQCC8BY
         LDsgG48AO7fwpWJbBmJNzk7ttKEnm3TU24SMZ8Ur94jio+yOJr2ANhx8dprUTg5Kj8jz
         0NPvONLYzejiomMVUzKz8juLSD5nf3Z/aOLYSdoLxrqSSwthTLEzbq0nGHGr6NSIAckR
         k3RYSzdisEz2u1QoLjtV1R6pB7Js+riOt6eD4EWx9unjrXjyVFjWudDh9sOt3do6Iz7U
         TixQ==
X-Gm-Message-State: APuU4Z+vZm7/J8cTcVEjI5F2ZMrbB14ItIhP58y8SCQeJDNoZRGwIvux
	X8yue77TtvNBlaWF9fo7vLT7q67D3j5znaHN+c12eHaZuEvYGS7+h9VfyH8BT7n380hJ89UxCI7
	kOrAfcu0/ztfIFtafzHV6Dh947U4PpVsJVcXF4KFtlBwqNy9oPv0ntmO9Zts5cAOGUpL78Q==
X-Gm-Gg: AZFdTZfaw++r+QstfhGtgKGzYziMmfMr3lCfV21HtbXkKdlX4QATvUOWV70ub9LDNOq
	UGHzD08HS+TiGVwYRQZ/a8zTb52JKJoBFqI7XNoUhrvqJEBtPQvNu1TDxeqzNacC6S5lF3yuJ5c
	MANVINq3i2KYMG5+jlTOiMkwcg0NSm77zWEBfJ+uyUtxs9ggbNS7gCQtHNcNruPb8cieDIFj/bp
	HRhUiOaqzhGrYwIUhoFy7vcr7ZlUKQTDUysuC8C44/XFIW7ND2jYFV9auzd13229RRm21qBy2kh
	K79PjFg5BDEYewvdPxsXD14430kkMmItj6MfSrk7YIFr9W+kXx98AIHvsWqKs9vhV+kRrF4gmXV
	KvNY06kZO5y/jincgFfgyNq8gTWBvyNuTbKn6icwhvHVadRvztAz/buvWDp+Ti5X6WVrGaLcTXz
	ChHkhpzdXoA2g=
X-Received: by 2002:a05:6830:34a4:b0:862:af88:e9bb with SMTP id 46e09a7af769-863090654a9mr26473037a34.1.1796057524778;
        Mon, 30 Nov 2026 08:52:04 -0800 (PST)
X-Received: by 2002:a05:6830:34a4:b0:862:af88:e9bb with SMTP id 46e09a7af769-863090654a9mr26473013a34.1.1796057524272;
        Mon, 30 Nov 2026 08:52:04 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.52.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:52:04 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 13/21] wifi: nl80211/cfg80211: add support for NDP request indication
Date: Mon, 30 Nov 2026 22:21:00 +0530
Message-Id: <20261130165108.3137042-14-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: f-dOxseGW4jP-FVkv48PJEpQXSaMsGQu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX0g8R0z0AMUjs
 +Eyc40jeFqQN+vTf9n5MJfWpCDfJZgiIM1CaBACC6LISffvFbVGv83hpyM/E394WzKpgXJhUXEa
 9IdpMjxF5qCLeM4dW50bHCeivuIZgHC0kzI5RfW4Tiqxgq575/IX31cP++OMAkCovRvoaO2gYQ3
 ZrEYeQH8Rfc7WdIBD5T8rjZO8l09cTdF7ZJfQo1IVG1xVoVfs3dMfhveASrFHg64aJGTaVcAvb2
 GQ3boKdAAZNL6UTzfGHA5vkU/vbDRtnmrzJRD81UkRnNjsJxu6rmNXT2znXOe42B0jB0SS6RZKv
 IoHx7ikNdKs2TeCbD2IN6XGd0DwqZMWE7vJH7HZA0VWCL7pdUcPa1lbGlxh40yZ4iv9y5lw2O2Q
 kt9rfknanPVzFP905UH/+/wKKKnAKm0A0w1tUCdIO6t/aS7UZvWVND1cIo9CeH+oVJAgmyLAXhM
 o7MkYMf3w8sZuAERROg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXyKKOnA2nirNx
 7HyTnBaU4Qig/2MGepFDvAamFMC17UQBpXbqlp0SF6SrHg9p90sObxp7wNPa2puh/X96CXW1h+K
 ZTl0mnZxwO/kImXCjgBHNg3yleN9Iv0=
X-Proofpoint-GUID: f-dOxseGW4jP-FVkv48PJEpQXSaMsGQu
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0da9b5 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=SSWjfi26J-CRZlj5VBwA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

Use NL80211_CMD_NAN_NDP_INITIATE to notify userspace when the device
receives an NDP Request from a peer. Provide the received request
parameters through cfg80211_nan_ndp_request() so userspace can choose
the responder NDI and accept or reject the request.

Carry transport port and protocol values received from the peer in the
request indication, so userspace can learn how to reach the peer
service. Validate the notification parameters, trace them without PMKID
bytes, and deliver the event to the NAN owner or multicast group.

Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       |  56 +++++++++++++++++++
 include/uapi/linux/nl80211.h |   9 +++-
 net/wireless/nl80211.c       | 101 +++++++++++++++++++++++++++++++++++
 net/wireless/trace.h         |  83 ++++++++++++++++++++++++++++
 4 files changed, 248 insertions(+), 1 deletion(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 0c77e45beec8..c64f77d969e9 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4510,6 +4510,46 @@ struct cfg80211_nan_ndp_terminate {
 	u8 reason;
 };
 
+/**
+ * struct cfg80211_nan_ndp_request_params - NAN NDP request event parameters
+ *
+ * Sent to userspace when the driver receives a NDP Request frame.
+ *
+ * @peer_nmi: peer NMI address
+ * @ndp_id: NDP ID from the received frame
+ * @init_ndi: initiator NDI MAC from the received frame
+ * @publish_id: publisher's service instance ID
+ * @ssi: service-specific info (may be NULL)
+ * @ssi_len: length of @ssi
+ * @cipher_suite: initiator's cipher suite ID
+ * @pmkid: PMKID from the peer's SCIA attribute (16 bytes), or NULL if absent
+ * @gtk_required: if true, initiator requires GTK protection
+ * @gtk_cipher: GTK cipher suite ID, included when @gtk_required is true
+ * @ipv6_intf_id: initiator's IPv6 link-local interface identifier, or NULL
+ *	if absent
+ * @transport_info: if true, the request contained transport information
+ * @transport_port: transport port received from the peer when
+ *	@transport_info is true
+ * @transport_protocol: IANA protocol number received from the peer when
+ *	@transport_info is true
+ */
+struct cfg80211_nan_ndp_request_params {
+	const u8 *peer_nmi;
+	u8 ndp_id;
+	const u8 *init_ndi;
+	u8 publish_id;
+	const u8 *ssi;
+	u8 ssi_len;
+	u32 cipher_suite;
+	const u8 *pmkid;
+	bool gtk_required;
+	u32 gtk_cipher;
+	const u8 *ipv6_intf_id;
+	bool transport_info;
+	u16 transport_port;
+	u8 transport_protocol;
+};
+
 /**
  * enum cfg80211_nan_conf_changes - indicates changed fields in NAN
  * configuration
@@ -11672,6 +11712,22 @@ cfg80211_s1g_get_primary_sibling(struct wiphy *wiphy,
 }
 
 
+/**
+ * cfg80211_nan_ndp_request - notify userspace of a received NDP request
+ * @wdev: the wireless device reporting the event
+ * @params: NDP request parameters parsed from the received frame
+ * @gfp: allocation flags
+ *
+ * Notify userspace that a NAN Data Path request was received from a peer.
+ * This starts a responder-side setup attempt; the driver reports its final
+ * result once, including on rejection, failure, or timeout. Only valid when
+ * %WIPHY_NAN_FLAGS_OFFLOAD_NDP is set.
+ */
+void
+cfg80211_nan_ndp_request(struct wireless_dev *wdev,
+			 const struct cfg80211_nan_ndp_request_params *params,
+			 gfp_t gfp);
+
 /**
  * cfg80211_incumbent_signal_notify - Notify userspace of incumbent signal detection
  * @wiphy: the wiphy to use
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 77068856c226..adf8af2314c2 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -1588,6 +1588,12 @@
  *	requirements, setup fails and the status notification reports the Wi-Fi
  *	Aware reason QoS_UNACCEPTABLE. Each accepted setup attempt completes
  *	asynchronously with exactly one %NL80211_CMD_NAN_NDP_STATUS
+ *	notification, including on failure or timeout. This command is also used
+ *	as a notification when an NDP Request is received from a peer. The
+ *	notification carries %NL80211_ATTR_MAC and %NL80211_ATTR_NAN_NDP with
+ *	the received parameters. Userspace must ensure the responder NDI exists
+ *	before sending %NL80211_CMD_NAN_NDP_RESPOND. Each indicated request is a
+ *	setup attempt and completes with exactly one %NL80211_CMD_NAN_NDP_STATUS
  *	notification, including on failure or timeout.
  * @NL80211_CMD_NAN_NDP_RESPOND: Respond to a received NDP request as the
  *	responder. Requires %NL80211_NAN_CAPA_OFFLOAD_NDP. The NDI interface
@@ -8207,7 +8213,8 @@ enum nl80211_nan_conf_attributes {
  *	%NL80211_CMD_NAN_NDP_INITIATE and in an accepting
  *	%NL80211_CMD_NAN_NDP_RESPOND. The driver carries these values in the
  *	NDPE Service Info TLV (Generic Service Protocol). If the peer does not
- *	support NDPE, these values are not conveyed.
+ *	support NDPE, these values are not conveyed. Peer-request notifications
+ *	include the pair when it was included by the peer.
  * @NL80211_NAN_NDP_ATTR_TRANSPORT_PROTOCOL: u8 IANA protocol number. Must be
  *	supplied with @NL80211_NAN_NDP_ATTR_TRANSPORT_PORT.
  * @NL80211_NAN_NDP_ATTR_QOS_MIN_SLOTS: optional u8 Minimum Time Slots field of
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 892090df038b..72bd2c23c941 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -18986,6 +18986,107 @@ static int nl80211_nan_ndp_terminate(struct sk_buff *skb,
 	return rdev_nan_ndp_terminate(rdev, wdev, &params);
 }
 
+static void nl80211_send_nan_ndp_event(struct wireless_dev *wdev,
+				       struct sk_buff *msg, gfp_t gfp)
+{
+	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wdev->wiphy);
+
+	if (wdev->owner_nlportid)
+		genlmsg_unicast(wiphy_net(&rdev->wiphy), msg,
+				wdev->owner_nlportid);
+	else
+		genlmsg_multicast_netns(&nl80211_fam, wiphy_net(&rdev->wiphy),
+					msg, 0, NL80211_MCGRP_NAN, gfp);
+}
+
+void
+cfg80211_nan_ndp_request(struct wireless_dev *wdev,
+			 const struct cfg80211_nan_ndp_request_params *params,
+			 gfp_t gfp)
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
+	trace_cfg80211_nan_ndp_request(wiphy, wdev, params);
+
+	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, gfp);
+	if (!msg)
+		return;
+
+	hdr = nl80211hdr_put(msg, 0, 0, 0, NL80211_CMD_NAN_NDP_INITIATE);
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
+		    params->init_ndi) ||
+	    nla_put_u8(msg, NL80211_NAN_NDP_ATTR_PUBLISH_ID,
+		       params->publish_id))
+		goto nla_put_failure;
+
+	if (params->ssi && params->ssi_len &&
+	    nla_put(msg, NL80211_NAN_NDP_ATTR_SSI, params->ssi_len,
+		    params->ssi))
+		goto nla_put_failure;
+
+	if (params->cipher_suite &&
+	    nla_put_u32(msg, NL80211_NAN_NDP_ATTR_CIPHER_SUITE,
+			params->cipher_suite))
+		goto nla_put_failure;
+
+	if (params->pmkid &&
+	    nla_put(msg, NL80211_NAN_NDP_ATTR_PMKID, WLAN_PMKID_LEN,
+		    params->pmkid))
+		goto nla_put_failure;
+
+	if (params->gtk_required &&
+	    (nla_put_flag(msg, NL80211_NAN_NDP_ATTR_GTK_REQUIRED) ||
+	     nla_put_u32(msg, NL80211_NAN_NDP_ATTR_GTK_CIPHER,
+			 params->gtk_cipher)))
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
+EXPORT_SYMBOL(cfg80211_nan_ndp_request);
+
 static bool nl80211_nan_is_sched_empty(struct cfg80211_nan_local_sched *sched)
 {
 	if (!sched->n_channels)
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index f841b86c3a51..35076d7d7b70 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -4690,6 +4690,89 @@ TRACE_EVENT(cfg80211_nan_cluster_joined,
 		  __entry->new_cluster ? " [new]" : "")
 );
 
+#define CFG80211_NDP_REQUEST_FMT_1 \
+	", peer_nmi: %pM, ndp_id: %u, init_ndi: %pM, "
+#define CFG80211_NDP_REQUEST_FMT_2 \
+	"publish_id: %u, ssi_len: %u, ssi: %s, "
+#define CFG80211_NDP_REQUEST_FMT_3 \
+	"cipher_suite: %u, pmkid_present: %d, "
+#define CFG80211_NDP_REQUEST_FMT_4 \
+	"gtk_required: %d, gtk_cipher: %u, "
+#define CFG80211_NDP_REQUEST_FMT_5 \
+	"ipv6_intf_id_present: %d, ipv6_intf_id: %s"
+
+TRACE_EVENT(cfg80211_nan_ndp_request,
+	TP_PROTO(struct wiphy *wiphy, struct wireless_dev *wdev,
+		 const struct cfg80211_nan_ndp_request_params *params),
+	TP_ARGS(wiphy, wdev, params),
+	TP_STRUCT__entry(
+		WIPHY_ENTRY
+		WDEV_ENTRY
+		__array(u8, peer_nmi, ETH_ALEN)
+		__field(u8, ndp_id)
+		__array(u8, init_ndi, ETH_ALEN)
+		__field(u8, publish_id)
+		__field(u8, ssi_len)
+		__dynamic_array(u8, ssi, params->ssi_len)
+		__field(u32, cipher_suite)
+		__field(bool, pmkid_present)
+		__field(bool, gtk_required)
+		__field(u32, gtk_cipher)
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
+		__entry->publish_id = params->publish_id;
+		__entry->ssi_len = params->ssi_len;
+		if (params->ssi && params->ssi_len)
+			memcpy(__get_dynamic_array(ssi), params->ssi,
+			       params->ssi_len);
+		__entry->cipher_suite = params->cipher_suite;
+		__entry->pmkid_present = !!params->pmkid;
+		__entry->gtk_required = params->gtk_required;
+		__entry->gtk_cipher = params->gtk_cipher;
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
+		  CFG80211_NDP_REQUEST_FMT_1 CFG80211_NDP_REQUEST_FMT_2
+		  CFG80211_NDP_REQUEST_FMT_3 CFG80211_NDP_REQUEST_FMT_4
+		  CFG80211_NDP_REQUEST_FMT_5
+		  ", transport_info: %d, transport_port: %u, transport_protocol: %u",
+		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->peer_nmi, __entry->ndp_id,
+		  __entry->init_ndi, __entry->publish_id, __entry->ssi_len,
+		  __print_array(__get_dynamic_array(ssi), __entry->ssi_len,
+				sizeof(u8)),
+		  __entry->cipher_suite, __entry->pmkid_present,
+		  __entry->gtk_required, __entry->gtk_cipher,
+		  __entry->ipv6_intf_id_present,
+		  __print_array(__entry->ipv6_intf_id,
+				NL80211_NAN_NDP_IPV6_INTF_ID_LEN, sizeof(u8)),
+		  __entry->transport_info, __entry->transport_port,
+		  __entry->transport_protocol)
+);
+#undef CFG80211_NDP_REQUEST_FMT_1
+#undef CFG80211_NDP_REQUEST_FMT_2
+#undef CFG80211_NDP_REQUEST_FMT_3
+#undef CFG80211_NDP_REQUEST_FMT_4
+#undef CFG80211_NDP_REQUEST_FMT_5
+
 TRACE_EVENT(cfg80211_incumbent_signal_notify,
 	TP_PROTO(struct wiphy *wiphy,
 		 const struct cfg80211_chan_def *chandef,
-- 
2.34.1

