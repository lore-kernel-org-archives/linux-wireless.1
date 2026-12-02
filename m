Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207331;
	b=wrX90aeKviDA1L3C9avfDrsqVE8EWj1kJ3DWcp26iYW1d721fl039022zODRhSvxtfF6
	 KaO0vcOSws3uTLflaqOnqCRrwMJRjWFSV7EvblcTFU0Rv+oaAhSFTnNctxbq0gGxRLFEf
	 BLUB3leD/mW7YX2qa24RbBu8tgIZx5EYxeIDNaZFkSClnofX1N/OsR5zBzBsvHXZjARDR
	 jFPKswPrEb02SR/R8inC1uoQceMRtRy5pkwVsJLajJwKh3krAxiiJ2oPORUQoVJyJBneX
	 J+4UZL+qyGmHFsDo8kj3t6/ABUMVrXCG6UVsZpZ7lYYQsdaxX1I0NS3kGiVYJBNOsFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qgpdldiCfe7d4n8u8h3uEpivnry2dWF136p0BoSiTus=;
	b=dsNECGMfL3+B5tRJ26qjIkgrztCwXbqLkAE4q54xKov6pDdpX1YeQnnO0yqjLO7Ackqr
	 CSSrn60+47oYPh8MMuLWvpjD0JsWu0ES1SFpF5g7TqJtDbGB+tgPqw/vP1WmDHY21AczS
	 FW6nKTPbZfY9BMs60CfZA08M6aJbbiZYxkx4cl/7XluAqbmakMbGt3iO0LUtdpJGjKbt3
	 8fXGH0PLG0mB+jPhIB35hF8dW6Rp+nIGFStfdWMePR7W1RW6K6WCDledmNPX3884f/amo
	 99GFqyIHjCJvOW3FdMI3MAqC6dJ9r3HqKjiSZ68fOgwkpS+g717LbPjK+ynGTZUR36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIShiSZP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3HDLjcz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15DE606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIShiSZP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3HDLjcz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMv7672553
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:28:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qgpdldiCfe7d4n8u8h3uEpivnry2dWF136p0BoSiTus=; b=PIShiSZPATBcAYhr
	aA0hYPCu+BhpuGFna5t/xhVc9V4sNEqgKxByEN54jqLiYmwb0UR47eGLGYeyVctX
	o33lLCjVJ0oR7EQFaj3lpbSmAInrqKjDI2fSrJk3xFnkpr/yxx0GaM46PEYLax5A
	kMO2+9a4b3cj6JA76gLZC4+OJ8cKX1Zfo/bbZvZU4ti6ok6rzgfsoE5S+5p54yzP
	/55N+vyioJ9QqXMoGjtIao9vK7Xc4kVoJDxvXrismQinKNBzHo8/tqPEoM75Ia/T
	izrJ8K9C3NShAV2ecfFwau3wI5ODlRom3Q0UctO+cfyz4VgNGoxT+VyTLYG8ZdHh
	Afzdmg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm33d5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:28:49 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so7941496a12.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207329; x=1796812129; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgpdldiCfe7d4n8u8h3uEpivnry2dWF136p0BoSiTus=;
        b=C3HDLjczCOuo/e+0Uk0LNWm9RxUHIzEImDdEfu0qTUljIJ61vO8d5guVlf87acvsuI
         p4JZRphTX4oP3IA0A80HgnXkH7Osog5tGdUCzC8oSq1mR2egleECM3BJ6byvQnOa12H9
         gWYpXKmM+ublIdHjrQ0XyS4vgFUY+Z1CMAsa4h+PRCjmy/GrnPyGClXxLLmqkLjy4s/V
         u9mQ9i1aJUzO/Tr4xcXwCrIPHSBIuevJn+eG5MgzS3erWlEZWEWhPZgxWuWaEly+K+ZJ
         STE/QXQiSBauwwwMzMD09c3mAq/RdRXeon5yuZlupJuO4Uzp1R0h+fnZl5bPQWBQaOnf
         GlPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207329; x=1796812129;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgpdldiCfe7d4n8u8h3uEpivnry2dWF136p0BoSiTus=;
        b=TMsBNnhGYtfljLTektoW1D4wf7im6tuB6cbmgEvyqxfhwabVncNVGzl8JJngVc+l4U
         J2/xjJmlrHDWRYXjZzQDLgPWuPj8i2jsToA45K64bCGQshOm1BlMs7+voPggdemJdevk
         ti4U9CGbUn3Q+rAzINMTKkA7UILb9YMHBSxmEWJ9Sny1f3qfiJx7bV6dCrj5s2zXAuLt
         PZ48Nzu+4o1Q+/3sjRzbMFse67ezCqxKjl6FujkpUL6obGRlQa9Xo/dEN16w7rzkW6H6
         JjBur5Gn1C/2+VA/w1q2/09r0GceaxsRcQEvAGwHtZtIVrE1roFuoBQ0fvzlI7kAbhm9
         4bpA==
X-Gm-Message-State: APuU4Z8E5W/LfyXkL94C1S/P+zAE1ynccn9VUItn1zEUN/RvZu7ixT9n
	dk4q/gVE4yPC25DMT3i7SqUSkWhMC5+ahl5ev+R2aexYSEy7SDAou5/lDK1Vi0N2dc9lIJj8ZqZ
	rYorsaQSm3LEICEH4xjYcA/EgUq4mFP3EpS5sFjOmSLHkw6U2Pcf3qAs9eWxf4Q1YASK4
X-Gm-Gg: AZFdTZcqTbpFiz5SqHww4H0yt4lbigP8zSbjrH8j31dVIsHCPBlbSZWI95KY2kEzBWO
	W+GP2NUndk7FniG6Id8qGO/oHRBeucsRXySweXBgMgD7jZrz9Y+Mz1Vix5wFcZWpwFZN0K0cEza
	WRJ6mXzjaRQYA6XPHA0XzYIhl3LsDDhButQJt0s3sCM3A3eCp4tSbF0azM8av7bm7kL4HyjheQv
	oth2QCChV96rBc0XPDqanHMh0dugDheZA6AO8EwkKb3uE+t17bvFrmHcHlswokm14h6MZaqAdPg
	bDxZkuXXnQ1nkyeZdTIrdlCXgMH1dCwUQDeOhg8h/DyfOjshPzD4qDNW+Vp0Xdc87lfIX2xRJbq
	Bsf+Zt1g2qAFIGMC5UCSznkn4dywgVta0BusJ8C8CJw5ke4x21wUqWEParjvS8eCL8oIFVEN/Tq
	mffh8sPS7PQkldo6xApD1oPPLWfoJwS0+GIEueJmQMzpzBXiTtCW1ZluhCK2lXlXSLs1kPzYE=
X-Received: by 2002:a05:6a21:1014:b0:3e1:d119:ee35 with SMTP id adf61e73a8af0-4014ae820bbmr45332177637.12.1796207328607;
        Wed, 02 Dec 2026 02:28:48 -0800 (PST)
X-Received: by 2002:a05:6a21:1014:b0:3e1:d119:ee35 with SMTP id adf61e73a8af0-4014ae820bbmr45332150637.12.1796207328127;
        Wed, 02 Dec 2026 02:28:48 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:47 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:02 +0530
Subject: [PATCH wireless-next v5 07/19] wifi: ieee80211: define API to
 check if frame is class 3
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
Message-Id: <20261202-smd-v5-7-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX6UL+gFGrq91y
 hhAXti23bt5OvgkvxJvmLwVZhTmFcnz9iwzH57NzIR4lc9xf2PcG0urAIoL/Nsc5lwn2tcClFf6
 uA6oJ1VXUp5R9GLKDYl6qjFWGq/7ysw=
X-Proofpoint-ORIG-GUID: qTskuTyi2fcDlI4oPzZv3Bt2sHDjOvKy
X-Proofpoint-GUID: qTskuTyi2fcDlI4oPzZv3Bt2sHDjOvKy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX4nIWWbetY8uI
 3NdwPPQyEPEQxEcnJz2GykjgRwgYT8G/XZ5wmH5OZD6TFfsccBdGVvEabMg5TPzjRbJhRNq/c4z
 XA5py0Jm1J8a8tm7dOBsqvmhDrTBeH9MMVC0yp9MgZWhsimXQnoHnhXNWIeXIr/m+aECAGPMWxF
 SQg9wfin+j/INzDSlNeKVvlXpB3VIYxQKkzU3vwri6Igig3VrEtR1wOMonllXsPVVwoEaAslsGS
 SLETWp4xIHEjRzu7FkVy5N+C5d/13CifgwI/RnEgzO47G+exs6svO0cIv0/JvQ3xxddImAeHNfm
 cBmRQPxqorUE+PLyMjmYUsLlODBaeuqR636lhMPsqfBNbacPp0Ypbrs/0zJrco9pEzKHg7XUUP+
 0MknOGtfUHDtbLFYcItafyDxc+uvuAwgrBf0df94pCDDe1VbTgaYjfysHcRzoatB1n2OwkEW8m4
 zLpCrw4OMFFFaKigsNQ==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0ff2e1 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=e1lpAkfDEvgZfVEreGkA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

IEEE Std 802.11-2024, subclause 11.3.3, classifies a list of frames as
class 3 and these frames are expected only if the STAs are at least
authenticated and associated. Define an API to check if a frame is class
3 according to these conditions. This can be used to filter frames in
both TX and RX. The API simply classifies the listed frames as class 3
and does not check if the STAs are in expected states.

Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/linux/ieee80211.h | 43 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/include/linux/ieee80211.h b/include/linux/ieee80211.h
index 3ac98fbd6146..3a916b8e4b6e 100644
--- a/include/linux/ieee80211.h
+++ b/include/linux/ieee80211.h
@@ -2941,4 +2941,47 @@ struct ieee80211_cip_cap {
 	u8 v;
 } __packed;
 
+/**
+ * ieee80211_is_class3 - check if this frame @skb is a class 3 frame
+ * @skb: frame to check
+ *
+ * This function checks the frame class simply based on the list defined in
+ * IEEE Std 802.11-2024, subclause 11.3.3. It does not verify whether the frame
+ * is unicast or related STA states.
+ *
+ * Return: %true if it is class3, %false otherwise
+ */
+static inline bool ieee80211_is_class3(struct sk_buff *skb)
+{
+	struct ieee80211_mgmt *mgmt = (void *)skb->data;
+	__le16 fc = mgmt->frame_control;
+	u8 category;
+
+	/* Data frames */
+	if (ieee80211_is_data(fc))
+		return true;
+
+	/* Management frames */
+	if (ieee80211_is_action(fc)) {
+		if (ieee80211_has_protected(fc))
+			return true;
+
+		if (skb->len < IEEE80211_MIN_ACTION_SIZE(category))
+			return false;
+		category = mgmt->u.action.category;
+
+		if (category != WLAN_CATEGORY_PUBLIC &&
+		    category != WLAN_CATEGORY_SELF_PROTECTED &&
+		    category != WLAN_CATEGORY_UNPROT_DMG)
+			return true;
+	}
+
+	/* Control frames */
+	if (ieee80211_is_back(fc) || ieee80211_is_back_req(fc) ||
+	    ieee80211_is_pspoll(fc))
+		return true;
+
+	return false;
+}
+
 #endif /* LINUX_IEEE80211_H */

-- 
2.34.1

