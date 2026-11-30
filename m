Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057496;
	b=K3QCe5J+gsTkNuj7l1n4e4wpgmYbqgaXsX/gF+KS1FFpXbreiEdiHx+uQshwv7Cd6bRB
	 zTzKQQas0Gr0OwXS3Aupc8jQ6eMlo4PAgsEZYnuUIvs58PlUa/BDgVF89TkC5OzrRBTYP
	 2k81UBPopNCvGNmQhNt8om/pLP7tlOZ1ivJTzrWJqPk5TGlcJJr4FgEY+IRPgH7ZGDy0O
	 iUZLQYNU37E/1Q2XgysIMWs5lbG33D/LBKyl2g5V6z/bgVLHoExxHE/wjAeA9MeAv63RF
	 b4T3lJ2bdMKJIzohfpbZVvTFjF4rGUOYu0Zzsagjq0mf94qf/sOO3eZ55vELtraK0Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qfTnp0zyt0r5fLMdAytGJm4i0zQ7s9TiVkDAJZoux9E=;
	b=3RUPhb43ngxMeDpL6GhDt3rzLPuHb6f/dT7Up4jCHxFcx7F/4PM8jQWBVAww+Q4mqTgj
	 qW0K1aXycl44jwZ4WNJG1l6oEmG8+0XSLh4vFQ36nQ/x/wDYqvHZjfK9uDeUHMblxpXtn
	 oD99BYbz0wJSMMet9dpxHmV1h9ZhJNUp0vn8m5ziCxcGy6zGRWhiBQTrjTQiQOBb0APVJ
	 hWIkJgtAARwnCm5KpRV8DvObcJt6SPMS/drZwnFsJCNQpNX3R9C5eaFh6KHviAiN/do9W
	 JookicyFRm3G58DGIPRwCGgWfrP4EWN7q3K5W0YQe2Q6xiP+QQVzq/nHdGsfYy26Dgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ogLtqHoo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmMw4ne5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480CA606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480CA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ogLtqHoo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmMw4ne5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjvuQ1406682
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qfTnp0zyt0r
	5fLMdAytGJm4i0zQ7s9TiVkDAJZoux9E=; b=ogLtqHooxnfj09lx0Qlqq4U/jga
	Dm9bmFjcMlM2qq0snY5fNMMSeQpw2Wcb9le9Tu0/ESWjTfU9MYuNkcubWXTV1dlc
	AIMYbZEpBLDidknsV3VjXQttHDYm3Y5gTuDn6zV+ZuRk/6oWtpA6mwaKvUqHFhHc
	7kGWcuV6NQWO9krMQ5ykTr79qeYCemm0qJeI5TLV7/5B22x9qca6pY/81U3Ub2he
	Eu1w8qlelIS3v++wXdrs5D+SJnqOjtDe3gyiV9pntDyziE2s4rDSnbeEMwzGoDxc
	7hfp/+i/YoaI4LGs2TDAP4m93UNc1WXQbKGL29OoC5gRym44wcHSFPYMoow==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrja8y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:35 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862c4207de6so11131790a34.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057494; x=1796662294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qfTnp0zyt0r5fLMdAytGJm4i0zQ7s9TiVkDAJZoux9E=;
        b=fmMw4ne5sFsowKAJxnVolLvP/t/d8pSU2Ie5nkxH4xHoZVrt9s7VfIUaU3V43QNOHc
         MtUS0yl2YvEXKfCP5loAutE49TwX+MSXMX9JZW7tlCy3YcocTYmWO27wIMJCFWX+lFth
         OV266IhgwMOlMJzgl9bl6jtBMTkEHgf1GarZ2/OwnKQ12cVpWlUY1NDrqZAUNnYexqrJ
         xrK9vkr4K63CqloC/lS7xy2VFZ7Z9B/zOGuHLwa4bp72eZ7Nadw+mXXO9MvqWpQxHi8c
         zCY12T9UT/FPmztCMWhBaRqZHaQ5nM1y65odzGXyDSAOWH98I+uYHfRd1ouAjnyYehLK
         z92w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057494; x=1796662294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qfTnp0zyt0r5fLMdAytGJm4i0zQ7s9TiVkDAJZoux9E=;
        b=wA+4WHKLCjWwyfEJHXYABLdKMSH0yOsVkwVu9QotkBuWU9LGW4QM4+1PPmWUc5fQUW
         WeNoLwHYmIvy8BmLPXPRmUw/IR4tdOVUvqg1icu0nF+REwPGjnPKSBJ6MZhCBxObDqlM
         xHd1ecr9MJhVQVT0ulmRGgnV4GtHPTn7BpAjai2hRvPJepcWE7g5lQL1LKi+5NKje05c
         6Z/b7cL8l5a4KjokUZHr/uzzeYgTm+Qa0bvVUbpROTCmqh1k+A6a0SaCb3klr3z5jVEC
         R8MXXnxZ4G8c+pJP2zVpTqQN2UVm/Ah5NnVTZripzASRbHa2UTZSKDZYnYETdM04WD+b
         wPHA==
X-Gm-Message-State: APuU4Z8DTel/yHf3zQ1Yg4j9PNh3mfq0uIQZzN+ynM43nVb2zQmI6EHd
	gMROk95hIcv2mCjewsnZFGfvztPzLTB4+6mZPsaY3zorMWXpayqiWIky/1Uzx7AGS5OYQWHxLoS
	g+8/r9e/o+EeOunfDneSk6nglYKharJ0oMBUDu8AU8u8ewk1ckduRiXvVjxt6b1d03Tb4rdv+Wj
	9vgw==
X-Gm-Gg: AZFdTZcKRSiX4J+1YT8vmU4kUDkXeJZ4pYBQgXLfTxmBRwrPqPID3BG/OrOjmoaqJVx
	2irdt8kynI26MgX69gsNp64B2KVVWEktDjlZade7Kg1/2ixygIXSzPEm6umiIYt2dl51jpFwhAi
	VPaSL5jDJtinvLKVHuE9KXmy32MctQc/JAdFwXSYHCzHjFLktogYii3S61BIMNfAxe+6YlPJUAl
	pylaf2/GDKFJcDHQbvenpjnSJpNY+2JmV6gvfRJlhWcRtP1RrJ5SXjmuKadpB/1bmkqQb17WHxw
	I6H+n+1vqpLFQpFpJRc3fqvZ97Xufee/PDuctNlj0SNjcpwCgxf7EcV4vhFKNJAfQNJgxBO3RMB
	BSn01TdBkuoI3lBo3pBEWiGEQTnbKjsVe5yR8T6+94F+igip7pYZIlg2+j73HGOVfL0bnVpXo
X-Received: by 2002:a05:6830:2692:b0:862:c6cb:2e25 with SMTP id 46e09a7af769-863152f8ef7mr34431379a34.2.1796057494529;
        Mon, 30 Nov 2026 08:51:34 -0800 (PST)
X-Received: by 2002:a05:6830:2692:b0:862:c6cb:2e25 with SMTP id 46e09a7af769-863152f8ef7mr34431350a34.2.1796057494093;
        Mon, 30 Nov 2026 08:51:34 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.51.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:33 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 03/21] wifi: nl80211/cfg80211: extend NAN match indication for discovery offload
Date: Mon, 30 Nov 2026 22:20:50 +0530
Message-Id: <20261130165108.3137042-4-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXwgbLoa7KnrHw
 q6XyQVZpLWVVA5ngVn7IP62hTQ+Mecroh6cGIhnOQ24HoI1BBKUYRnY7kc1fyvvvCn+4r+trHD1
 E37p7ct7aPjaWxTN4C6+BhN51a7+U9DGiGB6A3nnqJklDCKtkoC1BbjrReNKGcoM4uS5PpsLyZd
 j3L2aRC5pMe8CgzPvKCFZMBo9Tqk8YbFKWB051itS+NfkoJAdk0ns3eaXxO6ErROJVpUZH2QQBc
 SUnhOzpCnsdrwlNq9ywMbDq07VYRW/7FfRmODe+kODv/VOeTHfBU9sxU/tujLAQwWlol3uiVcVy
 vL+1s1KfHdfzUrOsp8WEMLXil57C9bFzPplEe9JUPDX8uTA/ay3Jw2uM6XmKF2lYQOdq1TRaIwO
 bZYV7olJuEzhB/B0rrnHQSSI1aMkjn3HUvg7d+Zc9A6RKTNIwRnEMgTxRAVw61zI925YQBaPwmT
 y7rVs2aeRTRECsbDcCw==
X-Proofpoint-ORIG-GUID: Gd4bhlB_cWehshXOLV1_48YUaQ40yiy0
X-Proofpoint-GUID: Gd4bhlB_cWehshXOLV1_48YUaQ40yiy0
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0da997 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=WV53Vz0vm-DCrrJJZBYA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX1GgCz/IrVZpv
 rDEw8dZxTRgedIeEwucRiCncNPBLdYytYwS9DC+rMKRZHVI/Fbt71B9ZnmdoN1Ek5QlQMnrTyZm
 Imcx3UdDzfM4Cl3OqEVb8hsxlop4fK0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300067

Allow userspace to inspect every attribute in a received Service
Discovery Frame when the NAN Discovery Engine is offloaded. Such frames
can contain SDEA, NPBA, CSIA, SCIA, DCEA, and extended SSI. Report the
complete received management frame, including the 802.11 header, in
NL80211_ATTR_FRAME, along with its frequency and RSSI when available.
This lets userspace parse attributes without requiring a separate
nl80211 attribute for each.

Document that the peer Service Info may contain the SSI from the SDA or
the SDEA.

Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 21 +++++++++++++++++++--
 include/uapi/linux/nl80211.h |  9 ++++++++-
 net/wireless/nl80211.c       | 14 ++++++++++++--
 3 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 8e493f8a1f06..7609b79f71d6 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -10717,8 +10717,20 @@ void cfg80211_free_nan_func(struct cfg80211_nan_func *f);
  * @inst_id: the local instance id
  * @peer_inst_id: the instance id of the peer's function
  * @addr: the MAC address of the peer
- * @info_len: the length of the &info
- * @info: the Service Specific Info from the peer (if any)
+ * @info_len: the length of @info
+ * @info: SSI from the peer, i.e. the Service Info of the Service Descriptor
+ *	attribute (SDA) or the Service Info of the Service Descriptor Extension
+ *	attribute (SDEA; extended SSI), whichever the peer used.
+ * @frame: complete management frame containing the received NAN SDF,
+ *	including the 802.11 header (optional). It is reported as received and,
+ *	for protected frames, after decryption, as with received frames reported
+ *	with %NL80211_CMD_FRAME. This lets userspace distinguish protected
+ *	(Protected Dual of Public Action) and unprotected frames.
+ * @frame_len: length of @frame
+ * @freq: frequency in MHz on which @frame was received, or 0 if unknown
+ * @rssi: received signal strength in dBm at the time of the match.
+ *	Only valid when @rssi_valid is true.
+ * @rssi_valid: if true, @rssi contains a valid RSSI measurement.
  * @cookie: unique identifier of the corresponding function
  */
 struct cfg80211_nan_match_params {
@@ -10728,6 +10740,11 @@ struct cfg80211_nan_match_params {
 	const u8 *addr;
 	u8 info_len;
 	const u8 *info;
+	const u8 *frame;
+	size_t frame_len;
+	u32 freq;
+	s32 rssi;
+	bool rssi_valid;
 	u64 cookie;
 };
 
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index d81cefd1707f..abc2d1ef7a50 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -1185,7 +1185,14 @@
  *	only a subset was changed.
  * @NL80211_CMD_NAN_MATCH: Notification sent when a match is reported.
  *	This will contain a %NL80211_ATTR_NAN_MATCH nested attribute and
- *	%NL80211_ATTR_COOKIE.
+ *	%NL80211_ATTR_COOKIE. It may also contain %NL80211_ATTR_FRAME,
+ *	%NL80211_ATTR_WIPHY_FREQ, and %NL80211_ATTR_RX_SIGNAL_DBM so userspace
+ *	can parse any attribute in the received SDF. The frame is the complete
+ *	received management frame, including the 802.11 header. It is reported
+ *	as received and, for protected frames, after decryption, as with
+ *	received frames reported with %NL80211_CMD_FRAME. This lets userspace
+ *	distinguish protected (Protected Dual of Public Action) and unprotected
+ *	frames.
  *
  * @NL80211_CMD_UPDATE_CONNECT_PARAMS: Update one or more connect parameters
  *	for subsequent roaming cases if the driver or firmware uses internal
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 61163ad63ea1..7b6e61d98b89 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -17870,7 +17870,10 @@ void cfg80211_nan_match(struct wireless_dev *wdev,
 	if (WARN_ON(!match->inst_id || !match->peer_inst_id || !match->addr))
 		return;
 
-	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, gfp);
+	if (WARN_ON_ONCE(match->frame_len && !match->frame))
+		return;
+
+	msg = nlmsg_new(NLMSG_DEFAULT_SIZE + match->frame_len, gfp);
 	if (!msg)
 		return;
 
@@ -17889,7 +17892,14 @@ void cfg80211_nan_match(struct wireless_dev *wdev,
 
 	if (nla_put_u64_64bit(msg, NL80211_ATTR_COOKIE, match->cookie,
 			      NL80211_ATTR_PAD) ||
-	    nla_put(msg, NL80211_ATTR_MAC, ETH_ALEN, match->addr))
+	    nla_put(msg, NL80211_ATTR_MAC, ETH_ALEN, match->addr) ||
+	    (match->frame && match->frame_len &&
+	     nla_put(msg, NL80211_ATTR_FRAME, match->frame_len,
+		     match->frame)) ||
+	    (match->freq &&
+	     nla_put_u32(msg, NL80211_ATTR_WIPHY_FREQ, match->freq)) ||
+	    (match->rssi_valid &&
+	     nla_put_u32(msg, NL80211_ATTR_RX_SIGNAL_DBM, match->rssi)))
 		goto nla_put_failure;
 
 	match_attr = nla_nest_start_noflag(msg, NL80211_ATTR_NAN_MATCH);
-- 
2.34.1

