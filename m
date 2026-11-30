Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057547;
	b=SeuVzX381hL1E8HD2KLyWDTb0O4RTMo+vyvjkw2p6UXkcyivaRtH3wlRvZV+W/vb72gS
	 nKZzKCEshyzGOMIchwDSjQHgxqo0eich0n9I80yxngGCb8InOCQ6G0Mrsob2fjrS356Kb
	 9XWwPjVsUuydxM5PqRhkaswzxxUJHOvG9k+TS3eLZvN93BP9Qq6ekbDtSxoaPcilxtbM8
	 pQ8FuFA6XB0CJSGFlo9p+KSTT7ADk/huKMX2olh4YsYo36v8EHYsD3EIqI+D0dxtNEhqL
	 2aO2CVZstQnXnIRok/EixrtLglbqA0sd1szKJA3lcmdCZoxDuTUmTQ7wD9ohmbeeryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TAlPGVHRSX5db2+tIQLDSE/7v1MEKjbKtuJ7zLyLj4c=;
	b=Zox+sG4BRfAJIE+fiCo1+jGnt52NrIfvgLVSKrrcSSyDfXovBKQboLg/JjvXBzW66udS
	 gMMzEU1OGGxLJx0jpTfpx1QzNBiJi07RBaQul1JCMxj6oM+4qUy5dz70WBgNEHWdmqRqZ
	 1HsTvXnMfp2UGnlFcgXodGXXhV6y5IwRYwcHQlqOeve9FGDG5Dte8rTBKp+iKFURytBsx
	 B6WVI6t4I72ofHIOcyKSyyi0h6EhG65cxSRoaMS8K2g9udb8Ki8Qhx7DphM+SSqn+jNmj
	 Xt6T+aD1egxKXsPvhSP+R82c5s8WNc/zaurfrjYU8LJI9hFkumq41PJQM2l+21uxLEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WhMnEyEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIOY6l4I;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51559606A32C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51559606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WhMnEyEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIOY6l4I
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFk5cN2836986
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=TAlPGVHRSX5
	db2+tIQLDSE/7v1MEKjbKtuJ7zLyLj4c=; b=WhMnEyErfr4dOGv8LT2OUdeV+xG
	a6Bo7eJb0itu/hXDhgZYeFl29lYZ/etWrKcasjNtTPjvRBi0gfYKHs9zQoWWYimt
	2bRd2wEWILeCeQ30Gm+ShIcJG1g2QHkDi12nIvdijJBSC4wfDzhliVZsBzp6Uat4
	R1AdepAylSD+ppMRbXwstHkpd1PDkm26AXqut/kDEDgj6D1jmZTFpFXWB9HMelwO
	xSbAQRsKc/CgFkdGFcHGqw5/nXmGtI6m9vt/87hGwcOKKtggBd7QbnuNqJKOWqoE
	Dab8GYeVd8mGDBT+++NdfE3wASwe6j43uuBq9Hy2HyS8c5+W8yV3c4MgCyA==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477jdv1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:25 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8626dd59f73so9911303a34.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057545; x=1796662345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TAlPGVHRSX5db2+tIQLDSE/7v1MEKjbKtuJ7zLyLj4c=;
        b=SIOY6l4IbOxoAEZZeUJHUkqW9dXGBjIMl1Dt7HJnpgaUe+bEKrhBVp6hbixGPSn9wR
         CQUvq1BMBOsPPjh2g0YaLPm4FOX1/UMaC10NtzJHnmx2HSH3YuhYX8M0cp1HZkCtqx6r
         oiLz4DUKNXdkuiOvVi0LhZ2CLL+Z8FfxEaJmfOz2lxScbZd4ZN7CDYatcM+wUTpv8lMD
         44M7Geo72ZuIvi/QpJtz5mPQ8gy6ctFOKOHF+KymmVpCUAZBl080UQYScw5CQQhbH/HV
         qf9yVcHXscGLIqZfk5WUFqrFoMNT/PBjEJsdQ9JcwdtGPKhieC1qaluJ0gJtLzuFORLH
         I/xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057545; x=1796662345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TAlPGVHRSX5db2+tIQLDSE/7v1MEKjbKtuJ7zLyLj4c=;
        b=HsPXIT9faCSKWeBQIy4IBAp2o1xBPO+2lTRGTIiOINzeAEeu92NBtpGBKa7oBBMVo3
         EMvBtTheyUBfWIOCrNPlv+Sw5bjOeBnIU512ys8iOx3TCM1P7sfptm8Pw91XbtlwSjTu
         QAeNtzwabozLJW7SeQLtadKg7OoM5wiMGjbsMNwqF2bH0d40QinXlY2TZHPMfbzxfKNf
         I9/ZmgQZ9UNY/K+vC2sWmAB2DHzsGujs8tJ84112f/VylX4kN0J/Xi/2XGWhnpVVYclc
         Ub7qNOEA1QLO0dta9wgAM5iFhXL3Y2PRtWVlGTOD4fFV+FASZImmyLt3ngvkeOI2NbvO
         cmzg==
X-Gm-Message-State: APuU4Z+6A4wMbkhp2S1TKaZ0N/r8AIlIPHl6JxZYXnKOhCX0X5BRqoj/
	ergPWjYG0ZwT1/fa0Z8xdC5kySG0jnnlwPoiKxfvqaM7p+doOnE4qNeM1j8aQKgaZi8oTRV517J
	jgNnDsntKqXLQE4ytCjlPKkyGaqujdSoKvwhrnLenYExX0SSUqAkzkvcjelHRAcfCwimel0rwju
	Ehew==
X-Gm-Gg: AZFdTZfyPQ3WY4/mtesOQYIC19zSxO8Dt33kBsjo6E/NCmszY9Tns1Ax2j7/LO/fwgf
	82vMKhhnQFJsyG9JtSp9erfQOIrVPvdvvJnTuIsfJeX/QhmR7V2PqnX8h1/u1Jst4Q/9u61XjpL
	o0331iegilSr9sa/8yRuNEiFplxK4mfL1XNrc7ggL1r+5bOzBA+A/PeSLjKAVvAZfNTLVg0grMP
	r2/gVKHzM5x9AB7CTak+rqErDykIFHToo3JBclZOcDqRBw4+x1LBdq74dhi4qJlp7qzf7sep0P+
	eHVYjwRT+s+p5WmgdvoWqGjRT30s0WFoHb1o2g/DiYV+/4pBv76gMk06xDa1zeoCBxsPzHHB/jL
	IGiN1Dwj63lXgqp0t6jTtVS7yMTHqidEu6BpkrrO4Zse9eftKPDcSo8WQ+MJHVIv+1hjANKeVxM
	suZUGz4ssoJ3Q=
X-Received: by 2002:a05:6830:4412:b0:822:b35a:a2c3 with SMTP id 46e09a7af769-863152f8ec5mr34348085a34.3.1796057545151;
        Mon, 30 Nov 2026 08:52:25 -0800 (PST)
X-Received: by 2002:a05:6830:4412:b0:822:b35a:a2c3 with SMTP id 46e09a7af769-863152f8ec5mr34348054a34.3.1796057544610;
        Mon, 30 Nov 2026 08:52:24 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:52:24 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 20/21] wifi: nl80211/cfg80211: allow 6 GHz channels for NAN data paths
Date: Mon, 30 Nov 2026 22:21:07 +0530
Message-Id: <20261130165108.3137042-21-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: cEx5bkjEMmZfZ0zvChwfQPMmf9pOdJkZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX41FwtW4thuuL
 O18YYhZ+eU+c/M+nZHRDW4c1ihmcf+0MkEda6pGcHYBdAJuKKSbrs42zXq2CLkDsUAzVr8vuvvA
 g9VIGyn21YpI2v5op1bhxMJ0jdipW/Y=
X-Proofpoint-GUID: cEx5bkjEMmZfZ0zvChwfQPMmf9pOdJkZ
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0da9c9 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=oCqMmMUjOYNw2eYFCtYA:9 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX/I+MhOoZqIVY
 WlRdrpmKM1EJd1K0GrAwfIaQRoLKEmxsBBHsNS8dXnY0yY3yg9Kg3Q56Y66lwlQqFu0+wkg3FmA
 dM9QqUqWv7lFO34Z3NnitRLt55hVJCPNSSm85wR0j8eeHMVEqQbvlr/wVLINBp5LTVjlo1flPkP
 kAe58VBPxrWYW07T/IZuh97DsUeJhfBajxGlXgeIq+8HnjuZTP9kWPh/+7AZDZzgd6XTk9XY2n6
 mKZks5B9TdOAmm93K3uAkqLSOjohG9Q7sWWUdbBTmgrgN/DeidPSvuW12aRx6LQmrT94AWJTdeA
 UZY3sa6iTwvIS2MovFqCxPvttYJFZX/s5MEhRv/MstQq4LdzX+CyGnip0F70Rdyed15O+7NWda5
 gmFvRMKETtHoifZzMZRhQWEfb5BYZrph+W0LknCT//W3V7tlKF4jAkRAI4tgXYpVyXnudcG7TqT
 V5zsP9gUm+9QoI/C8Rw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

From: Vinay Gannevaram <vganneva@qti.qualcomm.com>

NAN data paths can't use 6 GHz channels, because nl80211 rejects 6 GHz
channels in NAN schedules. Allow them when the wiphy lists 6 GHz in
nan_supported_bands, and document that 6 GHz has no NAN discovery
channel.

The Wi-Fi Aware R5 specification addendum (draft v0.0.16, Table 121)
describes a 320 MHz channel with the NAN Availability Extension
attribute (ID 0x32). A schedule that also has narrower channels uses it
together with the NAN Availability attribute (ID 0x12), so let the
availability blob of the local schedule hold one or more of these
attributes.

Some regulatory domains, such as the US, mark the 6 GHz channels NO_IR,
so the regulatory check rejects them in NAN schedules. Accept such a
channel if VLP AP operation is allowed on it, as for an AP that uses
VLP; VLP is the 6 GHz power mode that needs neither AFC nor an LPI AP.
Do this both when the schedule is set and when the channels are checked
again after a regulatory change, since that check would otherwise stop
NAN. Document that the device has to use VLP transmit power on such a
channel.

Signed-off-by: Vinay Gannevaram <vganneva@qti.qualcomm.com>
Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       |  4 +++
 include/uapi/linux/nl80211.h |  5 +++
 net/wireless/nl80211.c       | 61 +++++++++++++++++++++++-------------
 net/wireless/reg.c           | 11 +++++--
 4 files changed, 56 insertions(+), 25 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index ac87ab226638..76f5e83d4308 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4206,6 +4206,7 @@ struct cfg80211_qos_map {
  *	channel 6. For 5 GHz band, the channel is either 44 or 149, according
  *	to the regulatory constraints. If chan pointer is NULL the entire band
  *	configuration entry is considered invalid and should not be used.
+ *	It is never set for 6 GHz, which has no NAN discovery channel.
  * @rssi_close: RSSI close threshold used for NAN state transition algorithm
  *	as described in chapters 3.3.6 and 3.3.7 "NAN Device Role and State
  *	Transition" of Wi-Fi Aware Specification v4.0. If not
@@ -7035,6 +7036,9 @@ struct wiphy_nan_capa {
  *	bitmap of &enum nl80211_band values.  For instance, for
  *	NL80211_BAND_2GHZ, bit 0 would be set
  *	(i.e. BIT(NL80211_BAND_2GHZ)).
+ *	Setting 6 GHz allows 6 GHz channels in NAN schedules. A NO_IR 6 GHz
+ *	channel is accepted only if VLP AP operation is allowed on it, and the
+ *	device then has to use VLP transmit power on it.
  * @nan_capa: NAN capabilities
  *
  * @txq_limit: configuration of internal TX queue frame limit
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 5281fef9e5f0..862c7018c909 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -3331,6 +3331,10 @@ enum nl80211_commands {
  *	specification Table 93 (NAN Availability attribute format). Required with
  *	%NL80211_CMD_NAN_SET_LOCAL_SCHED to provide the raw NAN Availability
  *	attribute. Used by the device to publish Schedule Update NAFs.
+ *	The blob may hold more than one attribute, each either a NAN
+ *	Availability attribute (ID 0x12) or a NAN Availability Extension
+ *	attribute (ID 0x32), which the Wi-Fi Aware R5 specification addendum
+ *	defines for 320 MHz channels.
  * @NL80211_ATTR_NAN_SCHED_DEFERRED: Flag attribute used with
  *	%NL80211_CMD_NAN_SET_LOCAL_SCHED. When present, the command is a
  *	request from the device to perform an announced schedule update. This
@@ -8117,6 +8121,7 @@ enum nl80211_nan_match_attributes {
  *	The allowed values are 5220 (channel 44) or 5745 (channel 149).
  *	If not present, channel 149 is used if allowed, otherwise channel 44
  *	will be selected. The value is in MHz (u16).
+ *	This attribute isn't valid on 6 GHz, which has no NAN discovery channel.
  * @NL80211_NAN_BAND_CONF_RSSI_CLOSE: RSSI close threshold used for NAN state
  *	transition algorithm as described in chapters 3.3.6 and 3.3.7 "NAN
  *	Device Role and State Transition" of Wi-Fi Aware (TM) Specification
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 9002b68fc630..c9fff1e9d66f 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -529,30 +529,42 @@ static int validate_nan_avail_blob(const struct nlattr *attr,
 {
 	const u8 *data = nla_data(attr);
 	unsigned int len = nla_len(attr);
-	u16 attr_len;
+	unsigned int pos = 0;
 
-	/* Need at least: Attr ID (1) + Length (2) */
-	if (len < 3) {
-		NL_SET_ERR_MSG_FMT(extack,
-				   "NAN Availability: Too short (need at least 3 bytes, have %u)",
-				   len);
+	if (!len) {
+		NL_SET_ERR_MSG(extack, "NAN Availability: Empty blob");
 		return -EINVAL;
 	}
 
-	if (data[0] != 0x12) {
-		NL_SET_ERR_MSG_FMT(extack,
-				   "NAN Availability: Invalid Attribute ID 0x%02x (expected 0x12)",
-				   data[0]);
-		return -EINVAL;
-	}
+	while (pos < len) {
+		unsigned int remaining = len - pos;
+		u16 attr_len;
 
-	attr_len = get_unaligned_le16(&data[1]);
+		/* Need at least: Attr ID (1) + Length (2) */
+		if (remaining < 3) {
+			NL_SET_ERR_MSG_FMT(extack,
+					   "NAN Availability: Incomplete attribute header (need 3 bytes, have %u)",
+					   remaining);
+			return -EINVAL;
+		}
 
-	if (attr_len != len - 3) {
-		NL_SET_ERR_MSG_FMT(extack,
-				   "NAN Availability: Length field (%u) doesn't match data length (%u)",
-				   attr_len, len - 3);
-		return -EINVAL;
+		/* NAN Availability or NAN Availability Extension attribute */
+		if (data[pos] != 0x12 && data[pos] != 0x32) {
+			NL_SET_ERR_MSG_FMT(extack,
+					   "NAN Availability: Invalid Attribute ID 0x%02x (expected 0x12 or 0x32)",
+					   data[pos]);
+			return -EINVAL;
+		}
+
+		attr_len = get_unaligned_le16(&data[pos + 1]);
+		if (attr_len > remaining - 3) {
+			NL_SET_ERR_MSG_FMT(extack,
+					   "NAN Availability: Length field (%u) exceeds remaining data (%u)",
+					   attr_len, remaining - 3);
+			return -EINVAL;
+		}
+
+		pos += 3 + attr_len;
 	}
 
 	return 0;
@@ -18393,6 +18405,10 @@ static int nl80211_parse_nan_channel(struct cfg80211_registered_device *rdev,
 {
 	struct nlattr **channel_parsed __free(kfree) = NULL;
 	struct cfg80211_chan_def chandef;
+	struct cfg80211_beaconing_check_config config = {
+		.iftype = NL80211_IFTYPE_NAN,
+		.reg_power = IEEE80211_REG_VLP_AP,
+	};
 	u8 n_rx_nss;
 	int ret;
 
@@ -18410,14 +18426,15 @@ static int nl80211_parse_nan_channel(struct cfg80211_registered_device *rdev,
 	if (ret)
 		return ret;
 
-	if (chandef.chan->band == NL80211_BAND_6GHZ) {
+	if (chandef.chan->band == NL80211_BAND_6GHZ &&
+	    !(rdev->wiphy.nan_supported_bands & BIT(NL80211_BAND_6GHZ))) {
 		NL_SET_ERR_MSG(info->extack,
-			       "6 GHz band is not supported");
+			       "6 GHz band is not supported for NAN");
 		return -EOPNOTSUPP;
 	}
 
-	if (!cfg80211_reg_can_beacon(&rdev->wiphy, &chandef,
-				     NL80211_IFTYPE_NAN)) {
+	/* A NO_IR 6 GHz channel can be used if VLP AP operation is allowed */
+	if (!cfg80211_reg_check_beaconing(&rdev->wiphy, &chandef, &config)) {
 		NL_SET_ERR_MSG_ATTR(info->extack, channel,
 				    "Channel in NAN schedule is not allowed for NAN operation");
 		return -EINVAL;
diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 090d21739d7d..da8468c68ab9 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -2385,10 +2385,15 @@ static bool reg_wdev_chan_valid(struct wiphy *wiphy, struct wireless_dev *wdev)
 
 	/* NAN doesn't have links, handle it separately */
 	if (iftype == NL80211_IFTYPE_NAN) {
+		struct cfg80211_beaconing_check_config config = {
+			.iftype = NL80211_IFTYPE_NAN,
+			.reg_power = IEEE80211_REG_VLP_AP,
+		};
+
 		for (int i = 0; i < wdev->u.nan.n_channels; i++) {
-			ret = cfg80211_reg_can_beacon(wiphy,
-						      &wdev->u.nan.chandefs[i],
-						      NL80211_IFTYPE_NAN);
+			chandef = wdev->u.nan.chandefs[i];
+			ret = cfg80211_reg_check_beaconing(wiphy, &chandef,
+							   &config);
 			if (!ret)
 				return false;
 		}
-- 
2.34.1

