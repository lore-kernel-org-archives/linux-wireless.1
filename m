Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057502;
	b=VneFHodBi7XZH1We9dFodu2eRGjPQjXz1ROYxVd2Zmapv4RpbcRUnmuCuEZo+K4LFQpv
	 WxCGkjrHra+SpBN4MmOqUokp70dz9Lo8sacZXgkW4qBSGC4JRZu/t5uw71V80yAvAQRmH
	 UzbOQIUS+Vud83HO8FHQXl72opk8sPsMqVzYpqrapPnfoSnPsvukJTzjSV9ZN1mz6b/Eh
	 rhmN5PSpY37O6GbyEdtnskOS9UjZQsYP6xckhIu9yyrCoEsO/4gMlA7MD/3yp3O4p9JOW
	 rUiomOGHiQdYvgmoxsEVNi4ufR8yzHfX/4qpzSmpHozYJwOUUncfnJKAY6E14vigR/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JBnoUluc0ZHDZyUoEzijCA2dbayYgY3Pr/zEJUTteso=;
	b=dbr/qr6Upf4PnrjcUt6pDdfwTsfV8fSP+0lTcpbAiJM/0D6Z9ebTHdcQbvCDUyYE9MpM
	 Wl0e7WzAbTTPmx69miKy6yvYRJRDLRQuwBIqaWfpClkNYAkE+0kTT7Yf0P1vI/CyHdbL8
	 urMzE/Yzu+g9FfENCGaA3EYWiekEmmPUKoLA9MnDO07GDXB9pAIieeN50Pe/B3qDdpVPS
	 XCaGnlnSUYr/ScLy/dejgd6w5g6i6RYbZEswQ7Np1cIRz4VTGg3QN4gqntGtFx/GqzBm1
	 NgyhnV2cmk56eM5tGUusJLaev+v6EONXrj8kTE5EsDGLdbbk3XuO/j/PgUXXHg3RF8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ue2aL9ix;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hc4j8DHs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8C2606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF8C2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ue2aL9ix;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hc4j8DHs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjwpu3449510
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JBnoUluc0ZH
	DZyUoEzijCA2dbayYgY3Pr/zEJUTteso=; b=Ue2aL9ixQdyBHJdci1wNUNbktC3
	LTnP6Zo1lkdw+lgwYBUvJ5sf28Ha1zMETnn7gkZHa/iJA6HnpXg3vFvaPXX/igp/
	wSvb8mRGGRVOE6KN96tOOkv6lSuuXfarsiNfUk7JMNuekmI8IubLh1VavZmoT1O6
	hwBUmvnwJlLqcyG82O/uyF2fpFDm5V0D3rwNwCr0GkCrAbkTh2MDPBqrLN66U4P2
	vx8Bvr1S8RPta77SVTmhl8O7jNAE8mk4M+elZ6hBrybFwO6tp66QxM5anQdytYvL
	AYmEYUUBu6XwTWEZ6evg1AzllKeOOE39jeIoAjU1E0/yV6by3RfPAD72RvA==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud95sy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:41 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-862ad1e3959so6247431a34.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057500; x=1796662300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBnoUluc0ZHDZyUoEzijCA2dbayYgY3Pr/zEJUTteso=;
        b=Hc4j8DHs4ZMrP1ArC6umF1ESOhUbLUi/hCG8X53TKXl2ONB4ze9CbWrx/yQv3ZXz0b
         6MPOhOX/1JBfc8DYx/Jv+bcD/RfsNSw3cBLwfeUKQuooZmoP5KZzPcEw2G2c+TA/FTed
         jd5+RQoHZOt6u8wpE+dFpDyVgv3y9X8hGQBrkU5TpnbHfN6T47rPWdLc3di36mIX/twf
         T9S3+ZRmp0whqWNUbNut+0fGBfxCRpU1wlnCuPB7mbj/L2WYhz5+ooEYd23e0sgoPikX
         DEOter8cgFzqOvdex+MWJJ13HAsPP/DFSgwYn5zDYQAuZBEoFkrpapdyId4um7f3sn7Y
         KIjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057500; x=1796662300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JBnoUluc0ZHDZyUoEzijCA2dbayYgY3Pr/zEJUTteso=;
        b=ZnDE2a/GMzN+2OJqiaflcEdhXfyI6F4M53DUNMS16Luj9SLw5J+gcuY8LNr3K4KrVs
         rqnNjOT58uLn92/fKAc6/vsn1PlY0oAzLYxa84CyBi6+DLggjArz5HOR6qYRLUlUm7Cj
         /cJ03rgYzNDzBDebPrIdp4MhYQJKETNFKXvHpRCkxIWf++wkqqxbSs9EdW2gLM1Cn9bJ
         CWqroSPRlgMtuTcUS9p8t/eV7qCkSy+PThk6Xyf0FWry+2WWYyVsrZGZrxe0E3FXQCHH
         dgMTKlTR+9z7vdGTpHKPxCKgbI+1CE3+2y5txKTSwUY1G2vAyajlNyBTp30wUHXNkDlN
         j8AA==
X-Gm-Message-State: APuU4Z+jiwi7gqGUTt0RoVvEdbb2y8o9W50M0f0QSlp6zyqTXXH2KaSD
	n1jpQL9SwbNqBZV6lJTHD0iqVeNgK11cyOVVrpiBeES6go5YHrhGa2/usBzuPmIzctTYiTECGrF
	SCiQByyIaQptTYp5qgbnMAN0OqG5JiglZYRFCUCavP8Ji2xYEeVXq5E4tj94UmFVK3ArmYA==
X-Gm-Gg: AZFdTZey3gUGjsMBN691wZfKvtK+Qi0BRo7dILDYDUnqhU1x/1ZPCewdM+WxXPF9ntQ
	/UcWXae9ys6pPMByvOsVbjbpIsmxxfxCa4TLythMS+hrfThtgntWf2B8qOihOhOBbyNqDqFYBXX
	SbrLUQV6pweS9SVEviIQLMy8cRM0U4lHUtPC4iun+A6DXJTHvjp5tB5S3pI3oPKMJ/74VpMnAC4
	jU1dz6PNdi2eYFGIGvO1UeMX1QV0SElVL1+O8kPqlorTMWe39lLja4rI1VSUGX1gQGr9HCswKWf
	dH/jwR24tKWYGES81cntOyN9tsgWK0Zrjbn69w0/SrpctAqVUD2BrjEZdc3tRPG7up1f2YiO4MM
	mHdQqzECZWknXT26OpT76fmwO5SKfFv5v+EOXsQ+phjnJVMDJiirj1rA9UKA5+sHLF05iUNCr+l
	rlG3Fw/xrwqXc=
X-Received: by 2002:a05:6830:2705:b0:863:588:fd47 with SMTP id 46e09a7af769-8631565526cmr33242215a34.16.1796057500308;
        Mon, 30 Nov 2026 08:51:40 -0800 (PST)
X-Received: by 2002:a05:6830:2705:b0:863:588:fd47 with SMTP id 46e09a7af769-8631565526cmr33242191a34.16.1796057499875;
        Mon, 30 Nov 2026 08:51:39 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:39 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 05/21] wifi: nl80211/cfg80211: advertise NAN ranging support
Date: Mon, 30 Nov 2026 22:20:52 +0530
Message-Id: <20261130165108.3137042-6-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX+R4NLYvZg5am
 b7VQeSDVviE4e50fobnJtDS2SG65RQ33ocQ1dPvnzHCBbUhfib3Sk2/Mm5/CwwptYqx8HnYRSNG
 Ees9dqxR2Jj9v6UnC3o4Rhp9xdOzudk=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0da99d cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Z9mWwVJg4pxHrXKl0GEA:9 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX/a6k2Zkxo1wj
 g6rX8rzD41/iwH8MOi+DjCpe625Oglui0E/Q52dDcuhI0SHemrbpobh+FoJITTMTf/1SzlcKpW9
 ypfCbrR/+fKdzByTopsnWcJMaB3CvbLuh5PQb3I6TGDAT6p3QXUOJAMHjyjwoSZH895s1pSkAFp
 lAaVQXj2nqKxURb/ZKNUaiHILyI0teCN1GJFr3lSFGjEriMbLi7yLFCen71kUkAUX+q/2sGcXHg
 jn+e7InG3Ak0YglqWSMjXxoUxhZf2+yMDAX2YY5szApOVjM1zgd7VKQQs3mv3Na6kAR77dwSNNY
 2hzO5lYB3FqLiI/RAJoUlLrL4l4AKTuV7ccEeOv2LEsBQBeFVak6+jrGuT0M4nA0iYY1hTfel+O
 K6dqLBlWHTL3jXr+UOrKQsIlN+681AOWYOnDaAT4EXFoon6HWdR5FYLtozxgTsU0Jl7ILhAVIF1
 OPG6UfZeIGRQPJTaXuw==
X-Proofpoint-GUID: VZtYM7SB2vCsk-c9x4hRd8eKIRfdoNJD
X-Proofpoint-ORIG-GUID: VZtYM7SB2vCsk-c9x4hRd8eKIRfdoNJD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

From: Kavita Kavita <kavita.kavita@oss.qualcomm.com>

Add NL80211_NAN_CAPA_OFFLOAD_RANGING so userspace (e.g., wpa_supplicant)
can determine whether firmware supports fully offloaded NAN ranging
before starting a NAN ranging session.

Add WIPHY_NAN_FLAGS_OFFLOAD_RANGING for drivers to report this
capability and expose it through the NAN capabilities handler.
Fully offloaded NAN ranging includes ranging session setup, update,
and termination, FTM protocol and procedure, and ranging report.

Signed-off-by: Kavita Kavita <kavita.kavita@oss.qualcomm.com>
Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 4 ++++
 include/uapi/linux/nl80211.h | 5 +++++
 net/wireless/nl80211.c       | 4 ++++
 3 files changed, 13 insertions(+)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 4768dfcc95fe..e90406122f58 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -6452,11 +6452,15 @@ struct wiphy_radio {
  * @WIPHY_NAN_FLAGS_USERSPACE_DE: Device doesn't support DE offload.
  * @WIPHY_NAN_FLAGS_INSTANT_COMM: Device can switch to Instant Communication
  *     (IC) mode. Can only be set along with %WIPHY_NAN_FLAGS_CONFIGURABLE_SYNC.
+ * @WIPHY_NAN_FLAGS_OFFLOAD_RANGING: Firmware supports fully offloaded NAN
+ *	ranging procedure, including ranging session setup, update, and
+ *	termination, FTM protocol and procedure, and ranging report.
  */
 enum wiphy_nan_flags {
 	WIPHY_NAN_FLAGS_CONFIGURABLE_SYNC = BIT(0),
 	WIPHY_NAN_FLAGS_USERSPACE_DE   = BIT(1),
 	WIPHY_NAN_FLAGS_INSTANT_COMM = BIT(2),
+	WIPHY_NAN_FLAGS_OFFLOAD_RANGING = BIT(3),
 };
 
 /**
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index b5f37c784d0f..3537ad258c06 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -9297,6 +9297,10 @@ enum nl80211_s1g_short_beacon_attrs {
  *	of the Wi-Fi Aware Specification v4.0. Can only be set if
  *	%NL80211_NAN_CAPA_CONFIGURABLE_SYNC is set. When IC is enabled, the IC
  *	schedule is expected to be configured by user space.
+ * @NL80211_NAN_CAPA_OFFLOAD_RANGING: flag attribute. Firmware supports the
+ *	fully offloaded NAN ranging procedure, including ranging session setup,
+ *	update, and termination, FTM protocol and procedure, and ranging
+ *	reports.
  * @__NL80211_NAN_CAPABILITIES_LAST: Internal
  * @NL80211_NAN_CAPABILITIES_MAX: Highest NAN capability attribute.
  */
@@ -9311,6 +9315,7 @@ enum nl80211_nan_capabilities {
 	NL80211_NAN_CAPA_CAPABILITIES,
 	NL80211_NAN_CAPA_PHY,
 	NL80211_NAN_CAPA_INSTANT_COMM,
+	NL80211_NAN_CAPA_OFFLOAD_RANGING,
 	/* keep last */
 	__NL80211_NAN_CAPABILITIES_LAST,
 	NL80211_NAN_CAPABILITIES_MAX = __NL80211_NAN_CAPABILITIES_LAST - 1,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index ac1c42726d2d..60ff4dde5dff 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -3207,6 +3207,10 @@ static int nl80211_put_nan_capa(struct wiphy *wiphy, struct sk_buff *msg)
 	    nla_put_flag(msg, NL80211_NAN_CAPA_INSTANT_COMM))
 		goto fail;
 
+	if ((wiphy->nan_capa.flags & WIPHY_NAN_FLAGS_OFFLOAD_RANGING) &&
+	    nla_put_flag(msg, NL80211_NAN_CAPA_OFFLOAD_RANGING))
+		goto fail;
+
 	if (nla_put_u8(msg, NL80211_NAN_CAPA_OP_MODE,
 		       wiphy->nan_capa.op_mode) ||
 	    nla_put_u8(msg, NL80211_NAN_CAPA_NUM_ANTENNAS,
-- 
2.34.1

