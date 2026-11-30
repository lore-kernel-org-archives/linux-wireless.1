Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057511;
	b=FrE/cixJahFdsLp532f5aOgQU9PQphKCTEjXzq35pBTHdfTbLi+cdozFXPUF4Rkswofb
	 L+z+ubnURyS9isIQDdCed6+PVt8vNf+qmtKGRFGPfyZ1YzjefSY9W0xRZdLUng+5CEoLc
	 vH7DkeQ5x4k+RNLOvHFwbefiw2atiwdRNjl26xxb1F+jw1T1Hy93eOsbWKCr/7vvt4Bgc
	 BcuFt06esM/W9KuzOZn3LEjGonEFldTNA8MiQ+kXuhPzwCGF7N7f1tVrvyKKVlFx5JErV
	 1zB9svgQf9rjT4Z/2khUn4GTHGkSLq4cCmWFDuAxIZfApa4WdylncnFslMKo/dHGdOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+O+xMjJ8MDrSPMZ4MTxlRUusht1Xfe4ZXgHbciax4/c=;
	b=19GIWaM/aVnX1w4JpOO8ljaV1KjeJIqskiS4yoUkXaIm3pP9ThcWnE8S9+NsXSZWgoBq
	 QvTKH8yKGnxrvIrGjkTusW2C2mdUbz33ZcH2cBr0eUZRGBfBfYRXHaAqzff7efhijnu5N
	 AySN0cf49t6vPdPLYQIrcevolzaabOptKFuMTi/QpNQByt4fP4XUqsMKud+UOhlqjeJUM
	 yAy4vpaz43oENm8DJYWzpgxhIDw/y6ufw3wprY5xk9IEqxA4ZP5QPNl7nHStC1b00PydG
	 BgLeFvfuU/EX1oTcMw2eL5hjG6ocvYdqHtvBkZSeCvfCfoiSIXoUKXjbSoquGFVtyxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WL5tV9/0";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ofcw8bzA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013CA606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013CA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WL5tV9/0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ofcw8bzA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjvET1406656
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+O+xMjJ8MDr
	SPMZ4MTxlRUusht1Xfe4ZXgHbciax4/c=; b=WL5tV9/0s5cY1Q1UIlwV81lzyvl
	VeR7xKBuZ+RmqUTVFn8N0fuNKvAqkONvs6g9l5YHn9FUPtGC4uaC79gSzKneZ7Ja
	PmYD2jnvHz7+GQeLhK3Ydp+3w88svv4QbJ5JN2eKU7oPVjaoisP6klYxUttB098D
	dVxvFxu5Pb74OPbIUup2vKP7sQXSYmpPAQfj8e47o/GeyXwWmUGxSQ/e1AK9CJ2e
	Iuv5C9x/PhasrKYDYmu4f57bGePtr4tt8i54e/xlzmEcC4UlY48R1+X0oN7d6RhH
	sPABd7wAI6ulUieu+PZB/BEM1p69T6XDf+d/U736Qe+zeNXvgdbub4DRoTw==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrjaap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:50 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71addb06a78so10361150eaf.3
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057509; x=1796662309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+O+xMjJ8MDrSPMZ4MTxlRUusht1Xfe4ZXgHbciax4/c=;
        b=Ofcw8bzAO4q+iqbBMHFrGMNSbpKdH9uD4XzQeNO7C5flCB28tZTWCVuO5dKrPcua8V
         R8Bn1XlibG1Yrj+4/hMpWk/8D5kp6G2ftHd/VCL7CEcr+2seEGKH/b7KLZFTHCyCO1e8
         jsHIaZsDm00sp90RHS+vEzW0v8rwGy7U1YEEFpelHGD7fU4WzhwXXLhiInHyExdt0xFS
         oJTJjiRqiEcrJshXOnjd9WaAAh19Y3FB3Tvc11RXVQhgAgGD+kY+/PrdiONPxRsvc/O0
         oE69KhDDmP6po1lXkPRwiOeCMpP4K0tWlpPZ7TxUIhdP6ExnGVhlltOS/TgYz0ZMZbzM
         Ewmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057509; x=1796662309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+O+xMjJ8MDrSPMZ4MTxlRUusht1Xfe4ZXgHbciax4/c=;
        b=so7MGT3DK5kshKyS2hUQMmtc4MhDc2SQcn9DOgKzeJWZXbahNt42Q7CsP+LQw3Hd0z
         7zRoSVvhEj/zqByYp06fyKosRKZcw3CKvAMNdIlVbxRs3pIUiz1Lu5eNrQGGIDZ8Pbxh
         dnZWD5YeT+8oo4APxI2IRwL9p7D4nv4e63SwGqFr+1nZMoTuPB/YS89s2w0JMaUHSRrD
         T0T5LiOl2qoZSKWKMAy+i144hs6PpTJhLNV5W/EcaG4z51luuM6KK+6qgZeUtL6YD6JM
         6hC+8kwOs0Razr04KlovWopAA0rmDAw8TEfuQRSlAApkIeNzjOOMShGy4nDGw/syoPx9
         TgEA==
X-Gm-Message-State: APuU4Z9ywJ16YUB9L1KR4DOUd2H6m/j7e3nrhgfNzPqZwArh1r1TAA5O
	H1xtLVITLY/hFeZOmDPbtGo2ii3yaC2cQKt7pzZOtiOs2HNopia9yYvHZvtmTFldgDJx7tItQqt
	cedMMySS8vTabC1gc4ovQwDfWOWQiUdq/9i8QdupDE93uegsY+oXbbZ8BaVjVh9A7aIiIDWCOsH
	amJQ==
X-Gm-Gg: AZFdTZex6f0sFaWPn/ZMeiG17isxEzZ1We5OaqssKoG0jGDrPScXNNriu0zO3anyUqq
	sawmW7CCHyoUq3ge7wSZrNQkGKpR13omsouwOssRlMpCXqd8kvHWrZH5YbXZIjZQcgXrRsB1Gee
	J7sxoSIjyetgKxER/Q+r+qGnbMk7bx7sYFpBfAyKFv3huIk+9cUhvmrvuNB9sGiWfzfxH2zIRs8
	WNZVNgW0ntk2Y5x9Lc70G2D6yrRtgJq/R0ip1KH/FPvvISybvPXefbkLxvgsbnmBDHmnEI3SYpi
	OQj/bvQwoXskb5LGlFci3Jf+yr2xvgpJTTJv5w1218XqySA5ivqddta9WNe2fMQnFwhNI7lOKs4
	UTHSTNObul+vxgknFundE9kQblzPrdu24kH8LimO7Innh9Lml+EyyWrmeH6+xbnwmrU/t2c7OH4
	PWQCokhSS9BFM=
X-Received: by 2002:a05:6820:718e:b0:71b:69a:cf80 with SMTP id 006d021491bc7-71b395ea81bmr22422068eaf.74.1796057509113;
        Mon, 30 Nov 2026 08:51:49 -0800 (PST)
X-Received: by 2002:a05:6820:718e:b0:71b:69a:cf80 with SMTP id 006d021491bc7-71b395ea81bmr22422052eaf.74.1796057508614;
        Mon, 30 Nov 2026 08:51:48 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:48 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 08/21] wifi: nl80211/cfg80211: add ranging results to NAN match event
Date: Mon, 30 Nov 2026 22:20:55 +0530
Message-Id: <20261130165108.3137042-9-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXyh5PY8DSNTZ2
 fVdJnWbEWIwVRHYqcouaQVGjPMwI7j4Dg8Q408qno6DokEajyvj/hGOBjznO5tqbc7BYF2wS5qI
 kPOiF3BoilccHjdzGNXUiCV/WK9mhJlfULoxXXOMlCVSh47emcAvSRrOIa60ohd8APaj/4LTQsh
 WqPhl4q0N7iCGBmVeN1m2MbZXvdTZw2OBfy7+yMFsX6B9jBJe+TeUnR/YlUrRlA6I9sQ7pYAhpO
 rqFfjodcsYuRaLHu+YuvuJc3Z+cepwy4+uxA7sqBBWfjLQLXXZt+gyoxLjDt5YIRlY/QawrMPuW
 dAiLeIUcsqSfXHRr3Meu0gDFpyWt5N45u9Ye8A0E9eMgoaft+mp6Cf12haSN6jD9PuelGL7PbtA
 EpmDxx9HKCkj9Ef95iSyrTkaGtnI/pJCuX+MWjmu7YvyH7NZyCgU9Th+0vqJ6ztMP+hXGt4SWJY
 ToBoN2aS8T4MA5a4/uQ==
X-Proofpoint-ORIG-GUID: z45oZG-MVCaASvA-K45oUDzgxUeQfdIP
X-Proofpoint-GUID: z45oZG-MVCaASvA-K45oUDzgxUeQfdIP
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0da9a6 cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=HBrtoi3ke_hx9toI9_oA:9 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX9YcgefhAmZWU
 J1CnjM8hkPV7eLH3udX8lv4yEdG54rWpMiyar2QlofakBp5P2LwHUGclC/ZsHUNWKQlxoFlcooz
 RzApuhYYFspc7uSrGOvgOKv0lY4O80E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300067

From: Kavita Kavita <kavita.kavita@oss.qualcomm.com>

Extend cfg80211_nan_match_params with ranging_indication and
ranging_measurement fields to allow the driver/firmware to report
NAN Ranging results as part of the NAN Service Match indication
in offload mode.

Add the corresponding attributes NL80211_NAN_MATCH_RANGING_INDICATION
and NL80211_NAN_MATCH_RANGING_MEASUREMENT and serialize them in
cfg80211_nan_match() so that userspace (e.g., wpa_supplicant) can
receive the NAN Ranging Report along with the NAN Service Match event.

Send ranging info to userspace only if ranging_indication is non-zero.
ranging_indication is a bitmask with four valid combinations:
- bit 0 set: continuous ranging
- bit 1 set: ingress condition met
- bit 2 set: egress condition met
- bit 1 and bit 2 set: both ingress and egress conditions met

Leave validation of the combination to userspace (e.g., wpa_supplicant).

Signed-off-by: Kavita Kavita <kavita.kavita@oss.qualcomm.com>
Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       |  4 ++++
 include/uapi/linux/nl80211.h |  8 ++++++++
 net/wireless/nl80211.c       | 11 +++++++++++
 3 files changed, 23 insertions(+)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 9d386803e101..4689d8d15c42 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -10771,6 +10771,8 @@ void cfg80211_free_nan_func(struct cfg80211_nan_func *f);
  *	Only valid when @rssi_valid is true.
  * @rssi_valid: if true, @rssi contains a valid RSSI measurement.
  * @cookie: unique identifier of the corresponding function
+ * @ranging_indication: bitmap indicating the type of ranging performed.
+ * @ranging_measurement: distance to the peer in millimetres.
  */
 struct cfg80211_nan_match_params {
 	enum nl80211_nan_function_type type;
@@ -10785,6 +10787,8 @@ struct cfg80211_nan_match_params {
 	s32 rssi;
 	bool rssi_valid;
 	u64 cookie;
+	u8 ranging_indication;
+	s32 ranging_measurement;
 };
 
 /**
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 6955dc5a28f5..56ed7e2c12ed 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -7968,6 +7968,12 @@ enum nl80211_nan_srf_attributes {
  * @NL80211_NAN_MATCH_FUNC_PEER: the peer function
  *	that caused the match. This is a nested attribute.
  *	See &enum nl80211_nan_func_attributes.
+ * @NL80211_NAN_MATCH_RANGING_INDICATION: u8 attribute. Bitmap indicating
+ *	the type of ranging performed: bit 0: continuous ranging,
+ *	bit 1: ingress condition met, bit 2: egress condition met,
+ *	bit 1 and bit 2: both conditions met. Only present when non-zero.
+ * @NL80211_NAN_MATCH_RANGING_MEASUREMENT: s32 attribute. Distance to
+ *	the peer in millimetres measured via FTM.
  *
  * @NUM_NL80211_NAN_MATCH_ATTR: internal
  * @NL80211_NAN_MATCH_ATTR_MAX: highest NAN match attribute
@@ -7976,6 +7982,8 @@ enum nl80211_nan_match_attributes {
 	__NL80211_NAN_MATCH_INVALID,
 	NL80211_NAN_MATCH_FUNC_LOCAL,
 	NL80211_NAN_MATCH_FUNC_PEER,
+	NL80211_NAN_MATCH_RANGING_INDICATION,
+	NL80211_NAN_MATCH_RANGING_MEASUREMENT,
 
 	/* keep last */
 	NUM_NL80211_NAN_MATCH_ATTR,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 5aed12783097..7f069c0908d8 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -18046,6 +18046,17 @@ void cfg80211_nan_match(struct wireless_dev *wdev,
 		goto nla_put_failure;
 
 	nla_nest_end(msg, peer_func_attr);
+
+	/* report ranging info only if ranging was indicated */
+	if (match->ranging_indication) {
+		if (nla_put_u8(msg, NL80211_NAN_MATCH_RANGING_INDICATION,
+			       match->ranging_indication))
+			goto nla_put_failure;
+
+		if (nla_put_s32(msg, NL80211_NAN_MATCH_RANGING_MEASUREMENT,
+				match->ranging_measurement))
+			goto nla_put_failure;
+	}
 	nla_nest_end(msg, match_attr);
 	genlmsg_end(msg, hdr);
 
-- 
2.34.1

