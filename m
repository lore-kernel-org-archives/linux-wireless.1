Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751783;
	b=LEpupWrcvdWPZ1k8fUzDvUV5Nm7cjDFpvX4JTjKAP2SAZJkmfjLvSpq7FO4HGds+LI1V
	 3OY8ywLCvbU/RwmSHU5jPuQ99iEyiOjw6X70qkuXQGfkpLysQMSYnJU5GxEZ+L2uzCF/m
	 ceBP7ZumBw7m69mmQmT7KhUgweeNqnn9FfytqetW1qo1E8qZWtDroGmGtAz67QR4EI56C
	 5UwPk8qm724nmkpjmt7AG094ExcdOO07Qe/KtfGEu9Stn1Cfm/2OHiwR9iqepAlFubxcs
	 /s7ZBs0rOt9e1O1BHneIfbjO81CdoZALnN2BgXmattKFdUUTeoThIeZYLFLNxTHkD4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vhIX0EB8/8Bj1yvvE2ZhuZ2AKoCn++MKnv3HcW9t4LU=;
	b=D/CLF9GBSI4/GCGwsqQGlWCH9//plfGrArh7uhMG8V40BPDlW5rJyyRLBYxIOQy6bhmj
	 tJrUUuOl3vONVxiXBhIBMmFRoKVnugD5zw6P5G2k/qlIQ92alf+BjaBM69bxNO4zWjbcR
	 CcN8ewpDwCLtWyImwEwYiWxvoD2rEUnLdwQcr+PFw2dX0GjhQzNyXkKMbOK0z564rH4vm
	 JpOOWyzORu1phbo63DcOrUohWy/ijHYSg/FMtvbzh6Eh/O6Upbj4i/ob46uD2UCWCMkw8
	 gxmqrd66e36qfGG3saBJxS7Ha05wnQaO+re4yaH8gtfk0YD/mFQdY0vEBO+c6UrESkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyBxOeb4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNQpLBt7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3D7606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 17:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyBxOeb4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNQpLBt7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HLOFN3394467
	for <linux-wireless@vger.kernel.org>; Tue, 8 Dec 2026 17:43:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vhIX0EB8/8Bj1yvvE2ZhuZ2AKoCn++MKnv3HcW9t4LU=; b=JyBxOeb4m1JwyCTl
	IONrl6m9/+ep3u2yAVzZ1f+2gQXu6RG6cpuFQO+eDkoOgXdfuAzXydo9KLMCN8T3
	CvpkGfXWrD5JuKkWLlRqh0V+kCjIlhRV6bMxGa/luRe9w8ZiQFXbgyL8fV3TUb23
	nkCoDCXvJxVbdAFHvNEXLZ5opWiiEhhzv+SPuqyc2HSOjXpa+3RG8TY9XiiSAqPf
	OFZTHmsD6YDFmbPIWQFuBZKBYFiz96+W3cgcPy0a6It63XU5bokhSurkLxrNRkVm
	6QJ3/mpqEOwE4+OniHePOAY1jftwkET5mvv5Bu8+YyJTlBOZjHDraGnG9WS6m+kT
	MRXiwQ==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcve93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 17:43:01 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71aca016fdcso3139eaf.0
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 09:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796751781; x=1797356581; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhIX0EB8/8Bj1yvvE2ZhuZ2AKoCn++MKnv3HcW9t4LU=;
        b=dNQpLBt7ixYztmhZ/0OHPy5NijdY2iTXXph8GvuWJmpr05aBeKNvz4PjAO7b7o7KnV
         uToGx76UguFMW03ncv1N/D3/c1DLjvRbFzCQzO2qvoSLuf1xXg9ruZ/Ay0J1U83AQkXQ
         jbX/NA4kSUv4ltTRuL6FTpjwLUh+5NPXXAXQoQaTp2L8qGA2QezxXEOBBDrwyFN2PX6V
         siRmXbVMP3MRkqRp/hz81lvGQneViztVL0Gb2V48upfsx+qwvssq9Ne+l2Dj+apNVMoL
         iZoRfZHO9FAsIimsoU5/DrR29z5vKk9GERuOvmaTvKHDvzxPjY/Y63IP1ztzlvXVB2D+
         6uAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751781; x=1797356581;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vhIX0EB8/8Bj1yvvE2ZhuZ2AKoCn++MKnv3HcW9t4LU=;
        b=St8f+T8RcApreY6wYUhiwa1eXeqdDGNDVLs1vvhyLxVWd86aTWdVi9Efvce7EswoM/
         CF6cq8AN1qOHRQ9O+mYDRaPjP/o9lwW6IB6hq16r9iBMZQFh1BIETXBWJscF9qxgchZj
         4AeSV11aXkMHYWW1aJeabZn45JY9f/LdG7EH19dC2wQKnzmdxmEB1r08HuLrUW8PiVtW
         vplkfRKKkdHlTBzJ+36bghy0qV7i0MU6ioCMa34pppqpn5AUII13h9N6KwDOHmhH3UbX
         VKsy5u6W+IcjTwGQ0X0mF4mAbRnUeHPn9YqehIGjm8GTVKvTCKJI6fbc3YoednOVIufT
         JUXA==
X-Gm-Message-State: APuU4Z9u6gnCDDS6enu61z9uwbkvaQTaZ5xuiwUUy6Z2YImrYaHUtKrS
	ACnqdyTMN6NyOzfwNZemt8Z28JbB6AWNICUBBwwLCQ7n9ELAZD5YCaeWbzFmPyoM5AyuipEoXOG
	ldlg3jGZIU/IcdcobfXEVIPghXBAUV5CqDhXnJSi3YBLDkswVkDgLzehNQ1E8nUt1q8ei8g==
X-Gm-Gg: AZFdTZeyz3F28W9rzw3DQfRDk7fHO1HUhcsCPVFUs0J7xCcEUTNkW7u5gxRMXN8P6AD
	mHHdm06SX63tYBq19PeBuIdGtsAIuJN78u9cZBaK8v+O0h6pN+VhNkahsPEaDNvXMB7DY6NlVAd
	fK37ZUtrUra7LF5MYwlMt+qtyvgZN04/ey8X6tjMX0euzS4NCuUuIGV1annTcJBvwROjoGIyjPy
	Hv69iGfs7aBlm7k8PBolXgkUQ8qUM/gBrcKNoBzIOpTQcOD7kXIyHRggwq94pglUnkobLeeO6D7
	tCSQ8D49RGsi6OZ5GBZfY6i6cLygvpOeEKmaA2koSreq8u5CkLefyligUqRKiINJZraPbjQ0ZVs
	W7kF9RHxGWnket4o+A4XtCr5h4nbk0MZ9lmTjUP8VRNG2WlAWm44lFcH1xLqUeQsnTejWRq/hYP
	atIDrW73taCGYSWObhzVx9Ij2777tM
X-Received: by 2002:a05:6820:1518:b0:71a:f583:67c7 with SMTP id 006d021491bc7-71c299fb1b3mr284449eaf.38.1796751781194;
        Tue, 08 Dec 2026 09:43:01 -0800 (PST)
X-Received: by 2002:a05:6820:1518:b0:71a:f583:67c7 with SMTP id 006d021491bc7-71c299fb1b3mr284428eaf.38.1796751780598;
        Tue, 08 Dec 2026 09:43:00 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm14699522a34.22.2026.12.08.09.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:43:00 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org,
        Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
        Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
In-Reply-To: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
References: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
Subject: Re: [PATCH ath-next] wifi: ath12k: move arsta grouping from
 rhashtable to per-radio hashtable
Message-Id: <179675177962.323735.433383612255342118.b4-ty@b4>
Date: Tue, 08 Dec 2026 09:42:59 -0800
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
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b1841a6 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=az_fyQQ7KOxavkKFrYEA:9 a=QEXdDO2ut3YA:10
 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-ORIG-GUID: SoYsfhQcFocbSMFwOm0DdZ2mWMz7Ny_8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX4bXvznuONZIW
 TcXs01dUF0mKX9jQn7CSUc7RqBXuepR4R0uML/Oqh3oHfSDZ4HWgJpFrg/Kn4qwtjaPijROESQV
 ACtjXPDCzL0/ontmQF+XGSYqh2LjTAZhO3LrQJp3+cJLbPgdkfA/YGWBYkIwTdh6CwTy/+LcN1U
 k6qxwS2V/lGNcdMAbTwnhs1nZg1wqqlGf9Y42ZN/wLsT3w2aHZCmkbZ+oyib6IerkGAQoYSrUCU
 3ilnBX4VcxrtZpR/CnMOObwkuuVLMuajouVPPgj0UyOcTIB7qouGJ10Gh0EPFlKo1Dij5GgpCXY
 0kyER0erDNi6lfNn01+SGhgeQYxejS94GpQlnwazUVCCEzREJ6sjdryJf0IhhEPVVGjcKCqUMH+
 M3ft4xwZ+hWjgJ4h+B2m0P4Y5b9K0yXBn7ORbxi1+d3szVuXcotCO61vsumIP0bKtk9tz4OL50M
 WG1xwXuFY3ps4IOaRZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX3mYv1lcKHwfG
 fb9Bxb9VcZkNftpYO9mDXs0nkJRWjo8gcTniLHtesmpIfJPEyGvHtzDY6EeKhlgLFLejH0jOAs1
 wIKElngv8GWcywDIBuQW2z7lJVVnCoI=
X-Proofpoint-GUID: SoYsfhQcFocbSMFwOm0DdZ2mWMz7Ny_8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080063


On Wed, 21 Oct 2026 23:03:18 +0530, Maharaja Kennadyrajan wrote:
> The link-station lookup table is a single rhashtable at the ath12k_base
> level, keyed only by station address. Rhashtable does not allow duplicate
> keys, so the same address cannot be represented on two radios at once;
> a roam or split-PHY overlap where an address briefly exists on more than
> one radio is instead handled by deleting the previous radio's entry
> before inserting the new one. Because the table is keyed only by address
> and shared device-wide, a lookup also cannot be scoped to a specific
> radio: during that overlap window, or due to stale remnants, the single
> entry present for an address can belong to a different radio than the
> one being looked up, silently attaching the wrong radio's data to the
> wrong arsta.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: move arsta grouping from rhashtable to per-radio hashtable
      commit: bf1480c024abf750bde07adc1dcd7da2b5431628

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

