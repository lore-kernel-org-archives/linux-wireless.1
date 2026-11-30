Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057523;
	b=n/eQDkQx/IwkGchVPUEhjb7gb03VYR+mnrzTJa3dNuYyIqThP7myZZsjrKRAscdxfI0Q
	 Ak7/VacSUnUA8uwuBVMCNisYhznYrQGiauhF1M0se0K4Q7nu5b25zDd203AEansmd493r
	 B5L8pVtI8ZMxcAv9AdBjK14gYBX39Vd+xZTBTRFMOZt4obb2rixEmhmtKELjlaRLUSA9O
	 6RUi8/GUTvqF35Jh2ViNlPnf+cqR/hleQIk61i1QkVjECTTAeHcJ4NgmpGGwPR91HBsvU
	 SJ5iDZ1oO5pERZSq4OIyK22F5bSaNurZJppolBnJIqyYAqGBrkbrmxDyArqjhIrirow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057523;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d134nkF9r+3ZJp6Bx9N6ecqDZWKzYjVVUZPzzGXq0XA=;
	b=GdQIqVEI3zvEwPe9GFmjH87DkE+1U5ngwXKQ/Oj1xqY0Q8Yq/5TU35NXt1OMrJZgcjSi
	 PWv727cltsASKpOVWzGED5T4qs3x/gi5FpTszz1tB3tjEWAMHVvniw8nE04ssB3M3znAt
	 YQmlQfVIwiOf3iW2H5+4EcJePS4RxajleIqkeQmdnXRVAtc97SkxuuVSCOjOdXq8MTRMz
	 XQ8NeTRAFNSln5jyPc8/PuivFUjyQLHAlAy6MoqU3aO521CHaUybG18Ib82gCsP3tNjZJ
	 DIxi7YGfABNs256vksPvGiAm21K1xLWdViL3yyKbc/IRf0VUARCBWzRtMlTMhc5UwrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kv9V9yMh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O4Mcp0ai;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A127606A32F
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A127606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kv9V9yMh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O4Mcp0ai
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFju1L2696830
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=d134nkF9r+3
	ZJp6Bx9N6ecqDZWKzYjVVUZPzzGXq0XA=; b=Kv9V9yMhuAS75MnI0ME7SgEU+/+
	Ge/lZc+fng1Q1CUJcvA7RIVx1BWHHDm6hgs37X07G78qbmIUSrjNzfUEc82DynWc
	a6mWMBPJbVmRDqQFDco2htqgB7XSm3Zw5Qr5sxLLdKfcqTC0DoY72TTJyDQaTT0t
	GtGRsN/YBHNoSFbxCytG3nYU8UgCS+xAFB1NWhb7O6TodTLC85pkkBZqwT4NX8XH
	KfZeuJ4RMHe8PkR6e/dTpbCTaQKw925x/qkhpmJ/RgWMroqV+Yt9uGyyj6uxUYwv
	pzC8JpkHtDWSgRKvhbVMYbylFt+IEXfmq6Pnn6XqFWkdf8NUwItzu8KdymQ==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793hkn3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:02 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86320da67fdso11773308a34.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057521; x=1796662321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d134nkF9r+3ZJp6Bx9N6ecqDZWKzYjVVUZPzzGXq0XA=;
        b=O4Mcp0ai8KNlY+HKxPT5dYbd+NGWxxlPLcsw27a7VxhASJryclVUtZdrcf8/GyAGUy
         gGNnwWXSWgG9BJAa3Y46w+t5bQstKKj6TqM3i521EJvlrzA2SECf6gXSREasEd/AKYzm
         CiSAT+xggZObb/dmI+uG/EZNJvYT31KsnWPtcLv70cTlcRDulhMSxAAbuK+aV59LH3Me
         MsqNxHVjzvHL9q07UVMPi9XNevCa1Ea5GylXr3kob9fWXwLdD1Pc/Ptvb3MGYpvBv2Ni
         pL8/e4rY85jHJ7kWSpa1xEJqr2T045Hc2NfXBQXUUHGfM8uRlf0ejo4aea+4Odr7x1OS
         T4cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057521; x=1796662321;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d134nkF9r+3ZJp6Bx9N6ecqDZWKzYjVVUZPzzGXq0XA=;
        b=FMnJ2uAG4l9eGOi5XFT6r2zH7/6Nz96EVNvoj5hltX5Gqw5dFph/rxqHYKDGwqKd8S
         /RTq33Hu2sKVPI8c5dtmjoZlZrTegb8VpObVRtr1dRgJidxcI4hFeU8KUFNNVB8hx7/a
         +3i0ZMv2Xcj6UPbGd+M7QGopz8rkHB0DfwQW+Z55G8HtgALqM50E0yF09afR1TFMWmYZ
         qRVaa9NTYQQq0hcVcB3mGkSNEiN2mx/djiMo35992Mbhp9RlArnlJWCJ3leGktquWRbD
         x+RCl78CMmWJUlw2WSbgz4fb/GhDFQDX81ycRjbxhWNJOQTwiqHGCW3wQ8XjyVfJ++vc
         kI6Q==
X-Gm-Message-State: APuU4Z+tOq52dgV/8JdcE8cgbUV1FRtMtBuP0YnlePNiuMZ+67oYuLDP
	56oIB6O1spcTAYB71OPlu1qIIMOymG66U5MA4vGPW2yx2tdyETxru1zDNa9uTwS5/8eVBdy/IFR
	QCFsjzoXQDJrH23RrQm4/fVuExLey2Eb8mRhhEhF6f8cDdHBxptufZSIUd9yveKxbhwpMPw==
X-Gm-Gg: AZFdTZe00KCeFjfZQPJEQtG6B/d2SzHrKN7sp6hFFXk8o+Ur34yeAHOgf9/1zpRRLGM
	3zeSrbn81bFmRHDxzIraIInRHFGhNYotTB8GGC623ow6pA0V8Jv61xGxiebybUe3qMAoqSmw5hq
	fNvQKOOeaAXmNfNxvDNXg+MeEqq6nyRh/Kmds4nKWE5xScdNO+irgMmE9VZu4BiMSe5KKmiGOMj
	2j/I/sjug6eH7fg5cOmAzd2DNkNXBOyM28edVa0rpuFcKlpkMCbVsGPC+u9m7fHaPp+m+LARAJO
	A1yNkFzIZ7Z7+fM0taWgeXFAZGveNnHRKXnry6o1fBGC8ZXzqIgzlKKYoH2h4Qq/eJcLIJ4Halh
	wYibYEDvUv1pooRLJML05M+GtYU35Qtuxcl47Jp3wifN+5a/cxutTK/uv+lhBkip8SXUFyHLCDs
	7umCFKQ12t8hk=
X-Received: by 2002:a05:6830:4391:b0:862:cc8d:abc5 with SMTP id 46e09a7af769-86315979136mr35879112a34.12.1796057521143;
        Mon, 30 Nov 2026 08:52:01 -0800 (PST)
X-Received: by 2002:a05:6830:4391:b0:862:cc8d:abc5 with SMTP id 46e09a7af769-86315979136mr35879083a34.12.1796057520721;
        Mon, 30 Nov 2026 08:52:00 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:52:00 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 12/21] wifi: nl80211/cfg80211: add support for NDP termination in offload mode
Date: Mon, 30 Nov 2026 22:20:59 +0530
Message-Id: <20261130165108.3137042-13-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX0Ikj7qCsyz2a
 /h0Yf1WqApjBCQM2WJexuU/eQgkwEC7yD5aXS1FTJW9vlQtR0UXjg/QIVbIemuW0RC2OHkPb9fG
 giEkNWaTVJ14jJo3hm/SQuZgnIQ2eEg=
X-Proofpoint-ORIG-GUID: yAAIKtfzNCpt8gqhBU9UIEemiI-YG-uK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX+OQfmY3gbKUn
 4aj85qgU/K+s59AnUcbTFIPragzgYKa0C3inxTYcX3jHAlrCBaqsbEO7CmFpQgYNHshOu79aKCB
 GjlyK8XO2ykJqsfpDo7vq6t80RJoDRp2hqmmMios0bt0jUOAeykzX6Yae4AVKJr8PHQ7FbrTajK
 Z948RmLYchxgl4RupxjPeHybT31Jp8j5cIOQ9/CC0hyYZxi7p5fHm59vI76pFNQQE4DtaSFkdKX
 qisjrZvIziWd74kqt0jLYiYzpJHVec69K43Zt8YAeszhvVA78uPieR/eXWtTr5KGwhGUo/59i6o
 Bv3do29uPpAz+PywxAUOEZZc+BbqRHNzyKWN8QbMb6J3nbLqMb700sCBoWRT0hCmx9dAIF0t92r
 GdVO6yFNUozj4Y7+UQstSLoZo53FjfuVhnAbnTPxyDqc7sV/47GjVrMA+vk4TcWXA8Oj3uvznNf
 EvyDagdaVpKMNnLZUZA==
X-Proofpoint-GUID: yAAIKtfzNCpt8gqhBU9UIEemiI-YG-uK
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0da9b2 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=lOWCkuXlYGhT4362-qIA:9 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

Add NL80211_CMD_NAN_NDP_TERMINATE to let userspace tear down an NDP or
cancel NDP setup in progress when the device offloads NDP management.
Pass the initiator NDI from the request through to the driver; it may
identify either the local or peer NDI and is not validated as a local
interface.

Add the termination parameter structure, command handler, and driver
callback, and trace the initiator NDI with the other request metadata.

The initiate path builds its reply before calling the driver, but the
reply can still fail to reach userspace after the driver has accepted
the setup (for example, if the socket receive buffer is full). In that
case userspace never learns the NDP ID, so use the new callback to
cancel the setup.

Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 24 +++++++++++
 include/uapi/linux/nl80211.h |  7 ++++
 net/wireless/nl80211.c       | 79 +++++++++++++++++++++++++++++++++++-
 net/wireless/rdev-ops.h      | 16 ++++++++
 net/wireless/trace.h         | 27 ++++++++++++
 5 files changed, 152 insertions(+), 1 deletion(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 57b8e6402a0e..0c77e45beec8 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4495,6 +4495,21 @@ struct cfg80211_nan_ndp_respond {
 	u16 qos_max_latency;
 };
 
+/**
+ * struct cfg80211_nan_ndp_terminate - NAN NDP terminate parameters
+ *
+ * @peer_nmi: peer NMI address
+ * @ndp_id: NDP ID to terminate
+ * @init_ndi: initiator NDI MAC address
+ * @reason: Wi-Fi Aware reason code for termination
+ */
+struct cfg80211_nan_ndp_terminate {
+	const u8 *peer_nmi;
+	u8 ndp_id;
+	const u8 *init_ndi;
+	u8 reason;
+};
+
 /**
  * enum cfg80211_nan_conf_changes - indicates changed fields in NAN
  * configuration
@@ -5496,6 +5511,12 @@ struct mgmt_frame_regs {
  *	reported asynchronously after the handshake. If the accepted response's
  *	QoS requirements cannot be met, the driver reports setup failure with
  *	the Wi-Fi Aware reason QoS_UNACCEPTABLE.
+ * @nan_ndp_terminate: Terminate an NDP session or cancel NDP setup in progress.
+ *	cfg80211 also uses it to cancel a locally initiated setup whose NDP ID
+ *	reply could not be delivered to userspace. Only valid if the driver has
+ *	set %WIPHY_NAN_FLAGS_OFFLOAD_NDP. Returning success acknowledges the
+ *	request; report completion asynchronously with
+ *	cfg80211_nan_ndp_terminated().
  *
  * @set_multicast_to_unicast: configure multicast to unicast conversion for BSS
  *
@@ -5917,6 +5938,9 @@ struct cfg80211_ops {
 	int	(*nan_ndp_respond)(struct wiphy *wiphy,
 				   struct wireless_dev *wdev,
 				   struct cfg80211_nan_ndp_respond *params);
+	int	(*nan_ndp_terminate)(struct wiphy *wiphy,
+				     struct wireless_dev *wdev,
+				     struct cfg80211_nan_ndp_terminate *params);
 	int	(*set_multicast_to_unicast)(struct wiphy *wiphy,
 					    struct net_device *dev,
 					    const bool enabled);
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index c2470d107206..77068856c226 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -1601,6 +1601,12 @@
  *	cannot meet the QoS requirements in an accepted response, setup fails
  *	and the status notification reports the Wi-Fi Aware reason
  *	QoS_UNACCEPTABLE.
+ * @NL80211_CMD_NAN_NDP_TERMINATE: Terminate an NDP or cancel setup in progress.
+ *	Requires %NL80211_NAN_CAPA_OFFLOAD_NDP. Carries %NL80211_ATTR_NAN_NDP
+ *	nested with %NL80211_NAN_NDP_ATTR_ID, %NL80211_NAN_NDP_ATTR_INIT_NDI and
+ *	optionally %NL80211_NAN_NDP_ATTR_REASON. The command reply acknowledges
+ *	the request; teardown completion is reported asynchronously by the
+ *	termination notification.
  *
  * @NL80211_CMD_MAX: highest used command number
  * @__NL80211_CMD_AFTER_LAST: internal use
@@ -1891,6 +1897,7 @@ enum nl80211_commands {
 
 	NL80211_CMD_NAN_NDP_INITIATE,
 	NL80211_CMD_NAN_NDP_RESPOND,
+	NL80211_CMD_NAN_NDP_TERMINATE,
 
 	/* add new commands above here */
 
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index d444e5279ada..892090df038b 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -18742,7 +18742,26 @@ static int nl80211_nan_ndp_initiate(struct sk_buff *skb,
 	*(u8 *)nla_data(id_attr) = params.ndp_id;
 	nla_nest_end(msg, ndp_attr);
 	genlmsg_end(msg, hdr);
-	return genlmsg_reply(msg, info);
+	err = genlmsg_reply(msg, info);
+	if (err) {
+		struct cfg80211_nan_ndp_terminate terminate = {
+			.peer_nmi = params.peer_nmi,
+			.ndp_id = params.ndp_id,
+			.init_ndi = params.init_ndi,
+		};
+		int term_err;
+
+		/* Userspace never learned the NDP ID, so it cannot manage
+		 * this NDP; cancel the setup the driver already accepted.
+		 */
+		term_err = rdev_nan_ndp_terminate(rdev, wdev, &terminate);
+		if (term_err)
+			wiphy_warn(&rdev->wiphy,
+				   "failed to terminate NDP %u after reply error: %d (%d)\n",
+				   params.ndp_id, err, term_err);
+	}
+
+	return err;
 }
 
 static int nl80211_nan_ndp_respond(struct sk_buff *skb,
@@ -18915,6 +18934,58 @@ static int nl80211_nan_ndp_respond(struct sk_buff *skb,
 	return rdev_nan_ndp_respond(rdev, wdev, &params);
 }
 
+static int nl80211_nan_ndp_terminate(struct sk_buff *skb,
+				     struct genl_info *info)
+{
+	struct cfg80211_registered_device *rdev = info->user_ptr[0];
+	struct wireless_dev *wdev = info->user_ptr[1];
+	struct nlattr *tb[NL80211_NAN_NDP_ATTR_MAX + 1];
+	struct cfg80211_nan_ndp_terminate params = {};
+	int err;
+
+	if (wdev->iftype != NL80211_IFTYPE_NAN) {
+		NL_SET_ERR_MSG(info->extack,
+			       "NDP terminate requires NAN interface");
+		return -EOPNOTSUPP;
+	}
+
+	if (!(rdev->wiphy.nan_capa.flags & WIPHY_NAN_FLAGS_OFFLOAD_NDP)) {
+		NL_SET_ERR_MSG(info->extack,
+			       "NAN NDP offload not supported by driver");
+		return -EOPNOTSUPP;
+	}
+
+	if (!info->attrs[NL80211_ATTR_MAC] ||
+	    !info->attrs[NL80211_ATTR_NAN_NDP]) {
+		NL_SET_ERR_MSG(info->extack,
+			       "NDP terminate requires peer NMI and NDP params");
+		return -EINVAL;
+	}
+
+	err = nla_parse_nested(tb, NL80211_NAN_NDP_ATTR_MAX,
+			       info->attrs[NL80211_ATTR_NAN_NDP],
+			       nl80211_nan_ndp_policy,
+			       info->extack);
+	if (err)
+		return err;
+
+	if (!tb[NL80211_NAN_NDP_ATTR_ID] ||
+	    !tb[NL80211_NAN_NDP_ATTR_INIT_NDI]) {
+		NL_SET_ERR_MSG(info->extack,
+			       "NDP terminate requires NDP ID and INIT_NDI");
+		return -EINVAL;
+	}
+
+	params.peer_nmi = nla_data(info->attrs[NL80211_ATTR_MAC]);
+	params.ndp_id = nla_get_u8(tb[NL80211_NAN_NDP_ATTR_ID]);
+	params.init_ndi = nla_data(tb[NL80211_NAN_NDP_ATTR_INIT_NDI]);
+
+	if (tb[NL80211_NAN_NDP_ATTR_REASON])
+		params.reason = nla_get_u8(tb[NL80211_NAN_NDP_ATTR_REASON]);
+
+	return rdev_nan_ndp_terminate(rdev, wdev, &params);
+}
+
 static bool nl80211_nan_is_sched_empty(struct cfg80211_nan_local_sched *sched)
 {
 	if (!sched->n_channels)
@@ -22239,6 +22310,12 @@ static const struct genl_small_ops nl80211_small_ops[] = {
 		.internal_flags = IFLAGS(NL80211_FLAG_NEED_WDEV_UP |
 					 NL80211_FLAG_CLEAR_SKB),
 	},
+	{
+		.cmd = NL80211_CMD_NAN_NDP_TERMINATE,
+		.doit = nl80211_nan_ndp_terminate,
+		.flags = GENL_ADMIN_PERM,
+		.internal_flags = IFLAGS(NL80211_FLAG_NEED_WDEV_UP),
+	},
 };
 
 static struct genl_family nl80211_fam __ro_after_init = {
diff --git a/net/wireless/rdev-ops.h b/net/wireless/rdev-ops.h
index c58b83210d60..3e4e0d768ae5 100644
--- a/net/wireless/rdev-ops.h
+++ b/net/wireless/rdev-ops.h
@@ -1221,6 +1221,22 @@ rdev_nan_ndp_respond(struct cfg80211_registered_device *rdev,
 	return ret;
 }
 
+static inline int
+rdev_nan_ndp_terminate(struct cfg80211_registered_device *rdev,
+		       struct wireless_dev *wdev,
+		       struct cfg80211_nan_ndp_terminate *params)
+{
+	int ret;
+
+	if (!rdev->ops->nan_ndp_terminate)
+		return -EOPNOTSUPP;
+
+	trace_rdev_nan_ndp_terminate(&rdev->wiphy, wdev, params);
+	ret = rdev->ops->nan_ndp_terminate(&rdev->wiphy, wdev, params);
+	trace_rdev_return_int(&rdev->wiphy, ret);
+	return ret;
+}
+
 static inline int rdev_set_mac_acl(struct cfg80211_registered_device *rdev,
 				   struct net_device *dev,
 				   struct cfg80211_acl_data *params)
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index 88eb34a6cf4a..f841b86c3a51 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -2737,6 +2737,33 @@ TRACE_EVENT(rdev_nan_ndp_respond,
 #undef NDP_RESP_FMT_3
 #undef NDP_RESP_FMT_4
 
+TRACE_EVENT(rdev_nan_ndp_terminate,
+	TP_PROTO(struct wiphy *wiphy, struct wireless_dev *wdev,
+		 struct cfg80211_nan_ndp_terminate *params),
+	TP_ARGS(wiphy, wdev, params),
+	TP_STRUCT__entry(
+		WIPHY_ENTRY
+		WDEV_ENTRY
+		__array(u8, peer_nmi, ETH_ALEN)
+		__field(u8, ndp_id)
+		__array(u8, init_ndi, ETH_ALEN)
+		__field(u8, reason)
+	),
+	TP_fast_assign(
+		WIPHY_ASSIGN;
+		WDEV_ASSIGN;
+		memcpy(__entry->peer_nmi, params->peer_nmi, ETH_ALEN);
+		__entry->ndp_id = params->ndp_id;
+		memcpy(__entry->init_ndi, params->init_ndi, ETH_ALEN);
+		__entry->reason = params->reason;
+	),
+	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT
+		  ", peer_nmi: %pM, ndp_id: %u, init_ndi: %pM, reason: %u",
+		  WIPHY_PR_ARG, WDEV_PR_ARG,
+		  __entry->peer_nmi, __entry->ndp_id, __entry->init_ndi,
+		  __entry->reason)
+);
+
 TRACE_EVENT(rdev_set_mac_acl,
 	TP_PROTO(struct wiphy *wiphy, struct net_device *netdev,
 		 struct cfg80211_acl_data *params),
-- 
2.34.1

