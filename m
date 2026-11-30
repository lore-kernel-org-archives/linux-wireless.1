Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035001;
	b=qsKPeFFwp/xfNQXmdUvjJyi/wCWCQGccoi1znqcDRb5k5MjTL4ZcXK7c2KBBABhAs9dh
	 XEMCVMuXm4MVQIQU967Gmv2EmMcuGHoClLa0HkEyohvStepeWNIUti3TD6JgYlEabgoSr
	 jmyTA/LnD5f35RnLqBg9bN0wiigKym0ub/5QX16DNAxQauAqLlK0uBe07tl5nTlD+WLaB
	 NBniB4rfeN/wyHIsYH4iV0fFSZ8PRvUwgVQ7XIWdulR5WJQfb++CFt3LDqye8hTKEg3pt
	 a5CXINkWtdsu4EC7nohgTP28SDUIgHErRkegBDUgkWkVNbzXuWivfU+NU0e+Yq4kDjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Content-Type:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N5tpy4t8Ba4QKGCbralhp2gh4ID946rq9izgECS85Eo=;
	b=zSh7jt3o77tfgjocPqaZNLT8Ter9K61E3tOwiR56OEy2EnFiBED3Ns44V50RlWpNLcem
	 nKDetSjdFea2oKA7703v2KaLH23cSRTpb1BxyfK2kAPAO+YNPJRkQ3TTg8w2QVXQ1qqZr
	 zrqjgst6F5LDvwdRaaIgaXSa+T028+QPlZWhAlPb7dGS2NPq21KepVrtx+3iDFaruh4hl
	 IlwjFE8Ij7Y0uitWPNGrkCI2zyQuDeW47OlPbIorTwTWYPuKi+qwaVSMU2iOeacEVveUs
	 PAzdDtKzPlQt7F3QHZY4uF8ztqX4+urTV04715JDyxfVkcnDR91BbDYP4w923IRx4AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TuUMbjGY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ax7rHVip;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0BE606A320
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 10:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0BE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TuUMbjGY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ax7rHVip
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uswp1721304
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 10:36:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=N5tpy4t8Ba4QKGCbralhp2gh4ID946rq9izgECS85Eo=; b=Tu
	UMbjGYXu77j+HSIWo9+voj9RvaxwqnwKMjruhDFLmnDEF7TF1LipRBtsEz3PSPy4
	blTYvBr7ZjhBwo2T33+mrAFlP4ZAddS6qCKq8FiVNrYWp3KOtJb4o2jF5s5Endp2
	0EfyVk9/CJrgw1Hq+3yTTJRen3Km7NyavmBPgJNKCcLdUWV3Jb3vQuBiUJdGjKBC
	GfdRopBufew4mwD7evVzA3+0vkDmsavE3uO5bGBj/38uoLmFSsOSsvRMJ3TtZblC
	rFBvj4aKih6/GCIP0KznJhFzTQ9vJHd+Pd7pGP+EEWPY8WGM/nStUYj/pTkmZL01
	CUxoUtwh1XU6aOq01big==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrqxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 10:36:40 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b18c67095dso133713317b3.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 02:36:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796034999; cv=none;
        d=google.com; s=arc-20260327;
        b=CeVURcJszLZiln7xyUe902d05e1kneI61mNHoohONdoCReKcGlfNwMYb1Zs3395TJe
         eWrda5TEKFQTJu+AhplZIeHWdzNQXme0KzFeDBcGFTvSLyKJ0hCAAI/Hap+tr8fhCug2
         6v+BCnuUn23B3bQISjRpUwb17ixgthlX0PPwqknMDYpCBW+qTMnLR1eiNUKkqRmNp84j
         Xkk8YED2Nfp4306331oBMD/X+oL7/Am23mYFlW1WXrR5G8WHSQod+61PZkiOHBaFxgjn
         n0+twDEC53FDtaRzWRQyw1zE7TCvd5AiJ54rzvFBYtay2oo5enLCHIexRbaavjyHJ8yq
         okfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=N5tpy4t8Ba4QKGCbralhp2gh4ID946rq9izgECS85Eo=;
        fh=qW0phhq3fb3oiohK/Mu9j1KY1zyRNiiioKFc5anvatM=;
        b=Yq0GlpHvWplZcmCRPeXpNSZxYne98SBXDtQLfkuUwzsYipb1ZMzDmzNGaC1j0OUTHH
         WQe0t8OBkPV0DeBUcTwhEqoAEqIC0TNyxnC2rUu+t2j0ngn1FPjRAofaL9DBaw1NbXkb
         4Bc8GhSSqeWQAfejcLoSN+wmpDQi7j9+eCTnR6/hUPIPfOYMO2KgBQqObyB237uFnFmA
         ewK1s0xep9MWo3K85WKdbWtBToX+4GmFNS6PIeQ8QFhf8jNtimruPdWzc7oGPiLgRUT/
         RwNd++K1L3WK0mmBW6I+HQZtMXfR1vmzuIVEJUsx4dchIuGvFC0VjbvD0DoNbO2jr+X9
         wQxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796034999; x=1796639799; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=N5tpy4t8Ba4QKGCbralhp2gh4ID946rq9izgECS85Eo=;
        b=Ax7rHVipQaMmLnADh4SqfEkmaYgvh2xBlVEHSgijthn91F+ITwumPZnwx72mlSqTjh
         IH+hd1WLe1CAElihUv2s0NRGj81QnLIIPRCItumk5sg3MhJLhuO6G78HCW1h28HAFw9U
         gKpEbZka6BaMAgU/QYVmmeTiCEN2Y6IaOfyBXItsb7IRiNoTgchlGXvwY2e1tq9+OaAY
         jbsVvwMpqpL/HJSgi+2rgVVYkPelOhfjZzxtdvChYDWOovOsac3f4p8SxlA7ylt2jrew
         PZVFqTNsUJu9HOt+gd7HoeORqvfTcZ3L3UAIt4uRqGNPJSB/GGFgo1lpdRjDakB2aM1n
         BkOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034999; x=1796639799;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N5tpy4t8Ba4QKGCbralhp2gh4ID946rq9izgECS85Eo=;
        b=WNn9rap4MwoS6514+nqeEr1NZDqSiZzsMjKS4pfgkcBmU03TbQOq5yJa63yuDUd0sG
         MjbJy+1vutpQnteBMKEDp0x7Ph+aommVQNKMdT4QJK8yJPbP9lSIsogqGLwpov/baW4P
         FU7HJhl/rAuO8J2Xgee/nZNoYqknwFmKmDnlHKrtyfyxD0615h+Ij17T6BUyzp0Tuwvv
         dI0p3bRMpLt+HTJ56ya6BaVVC34BqvdjgkY/mR5OKj1Yz+9luA64DYV6ZTmobbuC8N6b
         8IJYUpcgd9dCZ9T6Pyba90H1oNo3v2190LzdKdRSwZ0noIWz2E5hxx3N6mUy4FKrNLH0
         ttbw==
X-Gm-Message-State: APuU4Z+7yHBWFvL1bIOpUIKHeYe9YgJlxF9uMr9ZyXoIPipytA4k6l8W
	/XQ7dQJgfQGoShaoGfhy+bfc0A3kTqwkzrRurr2XjWjvBT0CuXQ112+mnOeQtWTHcczjksUB4Nf
	7+jJCUNbczrVIbINvfx1czDePbuMladQUYZl+T8cMWEd2mIAk1KvZcGrf2rHJp03X2rAsYef/jt
	tpoJ1ktCY0ccldecEpxhtQTKPDwn/CCcTGGw9MUG95Y8GGDJBbE43zD1pmSg==
X-Gm-Gg: AZFdTZdl4adI3U4Q49uMnSypCtf3aPfUAw6rn8Ugi+F9tJFqs+rPfTBl2FIJQaN2RKq
	ARFFyikQD2wSOBNLrUmTuSYipfxYPK7zbmX+UIAGt1SFWdiRZGfAWMQDbmEaFsqcI+QXThBmAt0
	CkNPLkqveO8SH5qVNhheQZUYvT3Sy0i1rUNa8EKa0cfz61ZluBJFgA4A4E+A==
X-Received: by 2002:a05:690c:4cb3:b0:8b5:8ce1:2321 with SMTP id 00721157ae682-8b58ce1233fmr47794747b3.32.1796034999588;
        Mon, 30 Nov 2026 02:36:39 -0800 (PST)
X-Received: by 2002:a05:690c:4cb3:b0:8b5:8ce1:2321 with SMTP id
 00721157ae682-8b58ce1233fmr47794707b3.32.1796034999132; Mon, 30 Nov 2026
 02:36:39 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Administrator <ivan.boskovic@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:36:28 +0000
X-Gm-Features: Aa3M54p4YU1CwQ3e-hQhN2mmLKN9YpdafMeIahmM6gEzOal0Ldgoj-hvcreDY94
Message-ID: <CAEmqyvLv9u8EK+kySpLtTvF_=hasGioWSsva-8wTdiUg_xpOgg@mail.gmail.com>
Subject: Unsubscibe
To: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXwPyNMkdK/Lrz
 /CIdTtNGMv+F5YQqdSWf/tq5d3qPhH66Va77EvMuQJD5avPYx7vfooO8y2AhVi3317tioC6Hers
 oLq7RlEsrvP3YS2Yfa30sEfoEi4Pwho=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d51b8 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=Wp_jmRilujyOkiuOwrMA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: -2m2k9GCwg_LvBq2nv6ZsdniPk5QTekx
X-Proofpoint-GUID: -2m2k9GCwg_LvBq2nv6ZsdniPk5QTekx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX9FESVwz0qzLJ
 oMnbtnRpFT1ivaer/s9ZuEdqTsNo/um/ED2n8e/u6OahxoBNdroY0uOfR5v7gFAFLSQlqmXZwz9
 /QN8NFasy6yOZtHD6VCLYucurAHSovc0CHp+B2qASN0WL8hMzwwNiHNbvw1h2SlfOOVVkbwpXPB
 6OFtCk/SqlA9a67xkn8BwHWQR+b1BAPRdKHWFwki+L/oP3lOCcpenGi+pVs4hBSyJMU4Rv096kQ
 906+s0Dabd22f5R8nGHdCE9boYCn+RlIDVDGQGWW3b1xyVf2JKwm/bzaiaoNE4wfluCWMxgfHzP
 BaGMK/UfE+4yv0wH88D3xDIGXnmnDkyqfAk3+rjvaWBfwHwmHraAOXQ7InbGqByo9qOKwhk7LRg
 LQDo0P6180+oxNbQtm7R+Yb5gyan3dqO/EvvELoL5Zga4AYfS3hNrw6+6R4CRYcEsb7Xwu3tpHb
 /dsPMAmua/aQXXwi5Hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Unsubscibe
