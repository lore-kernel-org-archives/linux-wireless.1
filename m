Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207358;
	b=sKetyjVE8s0fstBC85pWUA+TohYUTlIgYfmk9FeNNgtmJ+u4cNzsjIwunD1BH9pWPX/n
	 WyDaS1OBy4kgleCOl3TolplPRFBVJ9UKASr18rXcmizPuWDOgbliDEZkSQxhBhNvElswG
	 As1JRfnsuKh9z4ryPHUykrQB5evARytVidkxTNa7OgWIliKrRWVaWlbLb1cGfzGBtQ7Cy
	 4Lcw60K9zdqzWzX6G3hCHWrnLuiqoDnzSXMqfsOZN7Cuz9hOE+YD7oc6UF5b7rpvQtyXB
	 ivT7QHSiELsEpbvVcerTEYA2D28N6zGPJc1l54jDJS/kPBeFdz/F45+9wD8/qzRhxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D6HYdaQRU9g/zxOo5yMveGm0MKNQdDIkRen9Hawj6uE=;
	b=eOHYT9RR45TLYRZZl9r4W9mwZPLcY6+qxDkgtseoDnHuz6TM+8QPc9M5Re29LrtUGcHh
	 Fg9xJQWUKoBtbkNkxydr40R1yEzAArLkHl0YkGXFQxHL6kKN3t40k3zS/KvWJ7EaIH149
	 FRCDunbU7DyN1zMPMyH8iAPi6sX7pgCwdKNNExpMgVfNaEYQAT+D9OTPk37CdAEEedswh
	 HCrnMazHqO88yRDkgaB3kgu6fPXksZ5fI5/5cBori6a8xV4stD4m9H/FHq/LdHxl1qf00
	 1MJtQEc5NR8DUZtRmiqSLPMkCEOtl4o669Kz9xcWmvW708fKJouBaGLJj02b3aGg3OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYIMVX+M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJRfsBjU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF78606A684
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF78606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYIMVX+M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJRfsBjU
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3lH854649
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:29:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D6HYdaQRU9g/zxOo5yMveGm0MKNQdDIkRen9Hawj6uE=; b=MYIMVX+M+8agqG1f
	Xb7cSQnzzkQ8zPk0ibQ7NHEdmhBM5TqZfO07f0fLwVvJIdODYXnSuMNF/uYqWA09
	V36aG+VcgrL5eQEe2b6Qof3tMLxlIDPn/V4y+GgnL5lLd5FI1ocNgPB56fSxagqJ
	9/i1S7GCgHu/3OwSD/4iKHY/X4YHXofenNpCLhtstT/3BBlVuxca/b6AgU/k8REA
	H3n4Rc4hrhx1eEEep639yeB1B61Dxhjmgmx/5Y+oYvNWNL7kviRSO7gu7852YpME
	6VrIhWeWTTGtCgX7WkHtMVLlG/EwUo0R2fpHkI+qMLMpnjlEziyUIQ1VSmm2s0VH
	vH/3Og==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyb5ty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:29:17 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so1385425a12.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207356; x=1796812156; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D6HYdaQRU9g/zxOo5yMveGm0MKNQdDIkRen9Hawj6uE=;
        b=NJRfsBjUAFFZMuSNOcmORxPWMVqDiNd4DmC6d1vOJxxg23T1hVi8FYaIbxYr04W9M6
         GtMYwMw9stLRcuAGN4d97/x284gmE8Dniphb0XchmyPaJmrGjDw6neOxud0mSE2KWU/b
         YrxNedx742Sspjl87WnJkhGOUJlAD1uCwmCLvt/FltPKk62rt9UCL6qLEdLxM8KL34Dn
         JkDSkVgHvxBU3peguc+8FuhuAgXb71qsZUn5hCraOPa3F0TlYj6h6RMpw3c7LuFIOV4w
         ZOP/MbiF+P5850CEFEFAw9WLZPdfJAVJkAWI+xSFX1RuXAdtC57wMGztZ7DtBpHKlV2h
         RtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207356; x=1796812156;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6HYdaQRU9g/zxOo5yMveGm0MKNQdDIkRen9Hawj6uE=;
        b=Lz5BPejVO1RAWCnq/Z4iMhxU1FHRQktCTRevIOw4FI+EQk/e7Ou0WVXH/XFKwhnTYf
         P/0d6Yp3+zkgKxPZZFNjVt61XpAmceZJe0bDcMejydc37LU4pcXI8nMWdnVZZUjGAWsg
         SlzwacVnaRlZTSXjQ9KaMyCA6O8CyyAfAaDAf4DcBkBlWHiMeo2R1vuvaKvg5I60Wibf
         AxS9gqNAHM98Ksn4m80q+1pAu6LNCsDcfFpSwhK1h/ubHOfbUKDMIi99f8HFXUajz+dl
         NkcYDtyX8FbhLYIVUO4Gymb9I2NdMfAxsddVJvJDt8uyn1ujXVeMZOcH12j1cPBV6WHQ
         dQOw==
X-Gm-Message-State: APuU4Z/U1MBFV+Mde3IktDsEO/KWCY2Ylve3nlT8BGFtoaV5dHfRHoQ1
	eU874DjKApYyCdQ0bpIRM+fKoZOkP3lGh3LrBHuhF+UkwkMtCX5yoRO/L8i1zr1Q5Yno115M7lc
	FSNR2hP++tyX/d8eluENb8oF4kmfEGj54NxKoq58zy2lWPAT1kpOTUD6SgBZFfijTf5M9
X-Gm-Gg: AZFdTZdaxIbwpqIYuGOmTcR1it6FvwzFAH4bPxxHadye0rzuaDyQreKaUI6nJbcYbUK
	0tVLnWiejO5bGsHiQ4AxIljCgfxBfI/UCjjSVklILI4y3Cmg6YoIAQALuzp7d/6ID0MYN2Mwheb
	3j7ow5t68a7DDnkojqtRaj7dgI8G6hg4XayqvxuPy01mRjdPvmZtBa9U0VrVzNJycp6Zi5s4AAt
	hzMmo+gsnVZXfId9YG760vJC3va3uiJMgtqcKwxJaRXHqU1j4hrqK5r/BLpKyCzaQy0gGE0VY0/
	5uR01UZth/3o1qjj+4+wyniAyD7aiVytKAUW1CxZRiIzJWi1MoR/2CVCtoYPlmAh5eeOZnClw7P
	2D3xOWXJ4WB9IbKbS96GzW1IBrGOfGxrWx5qtPJmM+UKvSiC94bwrZRJSXq6pdBHeleILMpsRkU
	Dwz3dYxo0udAVxkCrXUBo0uiW/YCIH2Yw3XaOOqXmCJs7B5T6rMF+aohjOmZ8khFuKiXFMmd0=
X-Received: by 2002:a05:6a21:6f89:b0:3e2:7225:d14b with SMTP id adf61e73a8af0-4014c94c9famr42570301637.72.1796207356553;
        Wed, 02 Dec 2026 02:29:16 -0800 (PST)
X-Received: by 2002:a05:6a21:6f89:b0:3e2:7225:d14b with SMTP id adf61e73a8af0-4014c94c9famr42570284637.72.1796207356072;
        Wed, 02 Dec 2026 02:29:16 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:29:15 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:14 +0530
Subject: [PATCH wireless-next v5 19/19] wifi: mac80211: define API to
 invoke ST Drain Completion event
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
Message-Id: <20261202-smd-v5-19-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0ff2fd cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=uZWMKs7FIPku_Ddw90QA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfXxT3EVAA9Y7AX
 yplHhQ5a32eQWzmmaD/BywDiLGRh8vUADAMotBb8ruwqdhPjHD4SCLGOLiATJxlRST9omzfoBzD
 6xrOQhbeoncbSNlWIT4rVB5XdqXc/UU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX6m90CT4A4bGM
 7Rky9uQs/eFJWYA4rajWEGEC02U6n+w5usY7+mtaK39inukQEI6+J5bs92EJzsmwrNExjH21XU7
 eiBUxCOjSf7qkQ0+Tx4S0ibv9b1V2mTsd/a4YLnl63p1xNxlzzYsLPVw60W+IdYdcY4059dspTf
 lbUl3iQnZTZhsnIyT7txCPgVJ3Mfldd4/wr21PFwDuK5yx3SXuc3Oxx9HxUUjo3ytWvK1QQL11/
 uBuXo2L52uee+3aRsEZmqRBF5Q/OHFEbDv0EJxlJQlH4aeYnfRrQLEcrEdWOvbjq02khk4WBh+N
 1zXtNTrmVKuPqgRZmnzggsniI3JBPaabHGA7new8GlC1fZjSQD2OIZVjskFfHxJw+petrTrwHiN
 sowyY0IjoHDOEFeYdmJVvA3U/QI85OEahc7TQlTMfpaBd0EAcwQecrpbzZ8bGMRcsCLIxZfkp5R
 pFc/zyp4sc7Bt58arjQ==
X-Proofpoint-ORIG-GUID: 6D2EAY1sZ2rWye5ZXhrPtzIbe7sr-Lnl
X-Proofpoint-GUID: 6D2EAY1sZ2rWye5ZXhrPtzIbe7sr-Lnl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

To indicate userspace the early termination of the DL draining period,
define an API for drivers to invoke the ST Drain Completion event.

Suggested-by: Rohan Dutta <drohan@qti.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/mac80211.h | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index 3d0297795081..c3492f733830 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -8332,4 +8332,22 @@ void ieee80211_get_st_ctx_done(struct ieee80211_vif *vif,
 	if (wdev)
 		cfg80211_notify_get_st_ctx_done(wdev, sta_addr, st_info);
 }
+
+/**
+ * ieee80211_notify_st_drain_completion - notify downlink drain completion for
+ *	an SMD station.
+ * @vif: virtual interface
+ * @sta_addr: non-AP MLD address the ST Draining is being completed
+ *
+ * Return: 0 if success, -EINVAL otherwise
+ */
+static inline
+void ieee80211_notify_st_drain_completion(struct ieee80211_vif *vif,
+					  const u8 *sta_addr)
+{
+	struct wireless_dev *wdev = ieee80211_vif_to_wdev(vif);
+
+	if (wdev)
+		cfg80211_notify_st_drain_completion(wdev, sta_addr);
+}
 #endif /* MAC80211_H */

-- 
2.34.1

