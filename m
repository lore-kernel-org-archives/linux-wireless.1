Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259766;
	b=Pu7Etm9nrEzLFDf1pJtkz3DMRqlIxpUYwHdbS/n0fWDscA0yR2Q2RR8wVibq8famZT3E
	 DR2PziMvDeBDlpq5dvI/aJVskgiJFN5wqOYXgdeE894AZR+vPeo2QsNqS2JZaN+4HP66p
	 mN827KeFGgw2xvSYUZKY73ZWbKXSiy8QjLfx5atjrMO16KNmgfF60US3kVlxqeOXOjF5A
	 Z/KaUP3/pMacvQ1twdXBkyvRUmPmcI7SZF8YgUlXWqufFMYl0j9jpzVJT3CAnw4fXzgun
	 V06X82/sZhyWptgcikiMhd3KHaP3odFZfo6QsB03dZFdtB//Xao740imOik5nvbm4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=;
	b=MIvWtEdCL7MakddS6A4HWRsqzMqHLKbEbJifE6b4C32BlDGONRsH8qrif4f38nXsSXOU
	 b2saOdSB6gnSX992WyEOvT1oyFoCibjbcTtUGzvmHHBOrNhmKMQLCUPTaYR+UYefjVdAT
	 pwLjK85/Zon9MQTIME1NJpCyrm0Gdwc5yqCdACU8tx/l7Y1dV3a62xAtNshq4QYVffP2/
	 fVYfrt/+C6rhCT04po4XSzNLk293v2kb/DeVsRVzSuMAetSBttB5un4WbbYPcLqNJqs3u
	 HY7TOBhGMbsXAg9OQXuT6JjW3suMtKjiVwvmeSu0qZb9tkIKTrgDrtKto12y6Se+LsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eSsafBIV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Nx//dq4p";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EAB9606AA37
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EAB9606AA37
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eSsafBIV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nx//dq4p
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk6083114101
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=; b=eSsafBIVcifRKhTS
	Bgk11BW9iIh/AiXhl95OaK4/594pX8Uo3U0hzCdV8Lq4J67VILOW0uSy9x+lJBjY
	XqfZgjNmzjYxxKvTSeazk95MzQc/MyVGOLgkY0wH2260El9zGW4zmvB+xiI3D+K6
	gLneEhQXUdcVf80mHhYDr4pNIpOT+j7471lRyF6mi+bN+wGpGXxD8Bhpj4EKPXIp
	3AZqfOCidRsWSBbN67UEGQVPVdy+mIQ6AwBWKmKSrX89l/Sj7AH7VkmmzB/354WK
	j/44v3a4/p6p+pqZ+pyuW715fCznvHHBQtljZa0DofqWssd3AUaph/BaNwQoXFxm
	YdnZyg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgdky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:25 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f27b91so4019313c88.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259764; x=1797864564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=;
        b=Nx//dq4phgqdGOx6JS1xmiwvtDn9mHsnscMvVXle823JmoTQRdX6ia3Q9/ORYTe9FB
         qDboOcLWESBcLHApJntisc1SnH+jvI3+Zj6EkV2dEZeUyn8x9Vso2SjuPhsgKVSIQtWx
         bGzCJ6dEFplnOvf/u9skUvBkkFcoRbP0L8FIMTf6uZ7Z4MtrAvXTM7sDd1sUkF7Rzad6
         dtM/lgerw4fjaoe4qS5f25vrsvA/lCElSujOIYRBfLy6aflFGgSS/tcECpHY/vZf0gu6
         j8K8lJnI9pSmWuSMwiId4aFmir8AsAihCbMMpUYrKrDJSNYIJhp9E9p/Dpt7SODLP8NH
         BKMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259764; x=1797864564;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=;
        b=ADkwDYrJsK2FcQe9n0V7O9a1R/AtA/mRNMGKmJN0DaGETAkHD061Jva7T0qRU0/SUp
         X0JNGH6n8ylxj2lHL7jUABGQUbnTo/SiljT4dc+ujnEpn9T9Ox1gDOghFDb0cfs7a6DO
         jdUMApxWr5S63MYSnuiQAmQWAW1xpgVQFzgP+QApfHTvAkKOUBHA/fiJO1Wn7PHNpOD/
         Q6FA2UACc11z6cRPZckEqArZ5gIxDzNb2UM+PZNto8Eb0OlqIJzetj3FE9DsPPClPg2B
         2cgse2/yIPE3MT2P5OqnsIl4Rk13klIQ1cSO+zmZFJyo0GgpTcCqLqXAF1ouF0bEd/Iu
         3vfQ==
X-Gm-Message-State: APuU4Z/seCPhT/5LoTVduBjWx+sOaX5EJJguGuxzpHdAHtPkAO7TYfoK
	Rp3W4vdeAgrFWJzXQUErq/3Aeg1MWQ4WgkYvYKfQxJuguYtNnjVubxVNJNkXP/++jZXsCq09LUh
	/2yAKB5tkEgdD0891AbyGSLp+iCPJamCNeqIbpE2ZtH7vJoQAfql3x3tYbKF3bA7IiU5K6w==
X-Gm-Gg: AZFdTZc5zXJYDV3Hbl3EYsU3wkQtVBYfudwlUH4Li0MYlHexEX2mBZMIzSSG+ogHAVA
	4m0AQLTFPWoA3WuXK4IRiv16MlelIf2eBADcVX6gUnHSg+aLEwFgw3gbCJiXp8FguxtZaQmVGp5
	++7ClViXmu0P1kX52WUY143/hoJkdK0b6ygBxmv+ZIqdKh6oug2lkQm2ZH5I5eI9EKLY+XIrJp+
	ejt8hx77vGodhMrid/Sm7RX7hGlR2Zfkh4IRImnFQjpAV4Vmce3/9GJgKj0O4t2++66625/Nwb8
	gQXYzSUmllOvJun2uc4Bl92a+9j7yE6NWWixVg4r/HP2qzx0atDHD5XXWfY97X5+uHnb0ZQAYqt
	VlhPeOM6viw8FJdSjLCRJTk7TWKMZwnX9leIsaWWfXziFPLOhwY1ejxrLjQUVWas+38uDiRTgf9
	PMqXyx1E188/Rf+EeDb0vxnCk97M+4Gnxd88nlyQ==
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr4705036c88.16.1797259763940;
        Mon, 14 Dec 2026 06:49:23 -0800 (PST)
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr4705017c88.16.1797259763402;
        Mon, 14 Dec 2026 06:49:23 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:22 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261104-db9e3c75b3-wifi-ath11k-1@mail.sdu.edu.cn>
References: <20261104-db9e3c75b3-wifi-ath11k-1@mail.sdu.edu.cn>
Subject: Re: [PATCH] wifi: ath11k: Fix potential SRNG configuration leak on
 init failure
Message-Id: <179725976255.517218.11273114095150815827.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:22 -0800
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
X-Proofpoint-GUID: ziHPRcyUNXx4dyFpoU5Vy_ANxNJ_Wrsd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX08ZkLqhDI/ne
 Xn91v069yJaZhg36NIHX7L3Dx2AGjxna3fGzRjxC1rHk+Qr06jd87sX4KuTqHpkJOP3SeegSe7o
 0HCPq7vOmYsvXB2k1YYafoGW86zx+RHsfbFxQHNh+MbolSuK8EFr7Nd+qkY/fb+tNdIk0qJCitB
 rTZ5lot9A75F8ue4qVrAeQduCz+EonJ79cQ9U/j05sPVmyLYlwZSLYBqsz2/hq5LW7hiL53S8Z5
 LHixYwIm5QwlHcm8WA5WHLn5N2SNh60aIYKIm7/4wJoYjit6mxuHj1DX+Dw0TQhdWhcd4YxoalY
 fc7yRzoyxJK9WBHwNOSZ+b2ZfXu2wN85fpy30/A0ljpfS5WLuv0Ye9VFzQIlFcdFReaBPXk643y
 tAyuduOnmDJB8ZYQ5plj8qa3MMGCd5ofn0dqMm7UDUXazuUe807o6mZ5R7VXBvFY/8DZkCSdXLI
 mom8oNzOK83NCNzrk8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXyJUB9cex3F7k
 aVgcYwTzZS0TuwaIvVbyYhzTh8osiuJNPwX9nsLqQsxhqibd7HfoVCfzZftooxJc/9H/yhnNcur
 X3Q5pmA6NmjeERgUw3PvYfkBUuJxTq4=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b2001f5 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=1y-X7YYiyRxnpW_vcDcA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: ziHPRcyUNXx4dyFpoU5Vy_ANxNJ_Wrsd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058


On Wed, 04 Nov 2026 10:33:42 +0800, Guangshuo Li wrote:
> If either DMA pointer-buffer allocation fails after the SRNG
> configuration is copied, HAL initialization returns without freeing
> the copy. Its callers skip HAL deinitialization on this error.
> 
> Free the configuration on both allocation failure paths and clear
> its pointer before returning.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath11k: Fix potential SRNG configuration leak on init failure
      commit: 924f3233c5a57a9a951b160f8d98b8cca565de30

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

