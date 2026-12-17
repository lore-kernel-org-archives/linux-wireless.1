Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503585;
	b=30KEOBwcQitjwTlVSOaFohu4nwkzCndnK+L6DQymN0BJtVLhANBkP0BaKZm2isQIdPKc
	 lzNCWAlDhqnX2wVmKeulEPRmFDdYCuGui0aFDSnSe8467947V77QHp1JcwE04o5K7ltIw
	 8hKaILfoC8XIANXGqU17kcnrwKwGLeNhqsfaNNUttNFn26OtRPhZFNdUlle7JxgNS4RZr
	 74uA3R+2YTKIO12sLiQ2AOUS9qt4znPsgCR68qKTAPC8CycrMPCBCPzpxJl/o5XuvqQ7A
	 ndHRAWnqyKxW0tw8O7WxUVUuy7DLo1IHzg5pTMnjF5Mc3/K6ID+afbKgTDehpEM6DQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
	b=i92anGWFpVRjjMRbdEryVmbgEavNMOfdeb+G353Vm7XQnBB3/J1wzs7XrfkeQQpWFVWD
	 4QNGIl20gmzDIK5N+x2cDLGcOEwatzULnI+ljMNFSIQsFsXujAuv0Racs2xvJsEk02/bX
	 kV9neGAw/3wfotu3PtDKAOjBtrvkf2bWz+kqWuvt8DzppE6bS3bfBELuclqpcE72VpuhF
	 S+uGa4bIdhF+LDL2I9QLp8iUvC7sYuv5HMuSZQv++mqSAnMU1uMZKx50Z8A+vpgvdlfes
	 wDUbyTqPK0hwU2MPtulk0TBaLkcK4vV/BBTEcJUE9Dcn4ua7eThn11hJvF2knfQl9IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTNL5h7s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4sXpNLw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57847606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 10:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57847606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTNL5h7s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4sXpNLw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3ME1418408
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 10:33:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=; b=UTNL5h7sbAKX7C2c
	zHbRz/gBZvH60TKqwH6tQBGM6nigx8ncCWRtNkZoe5qRC6ysruGy6E5kfkG5fGe2
	BFKtmvSvE09mNgGcYywdg9WEUsHb6gTTZHwJZCAuXoz7oAocWGTsaSdWZkT15ZY2
	oSw58U6Bq1Ustt3OPjE0RGQ8f668qNv7We0qM2zFTfa6IX2yZp1nbvwoKCiP26U1
	lo05lR9JtyeEUs7nzQBt2RBf38/fUTF2AZXToo9DpsbBhdvgrN2k1r122xpUh6dB
	ttg/ty/Kw4OXVZhmRIdc+E762nL5JaITiRqinNhx22/T/nSFRbSovaSxYo2zRpS9
	9ehWrg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxs5wn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 10:33:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b3ed724ecso19196485a.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 02:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503584; x=1798108384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
        b=h4sXpNLwTrq6gmOW3QWILGIBfhq5tYDr7P1ioafMxEuRRs2lQsVL1J9LPYPy5IXRbT
         8rnaAytjbUtgLsCi8ANuBY/6LhRXnLNnchl0dBZi3Ao16HckmJUAOvE5zrAud6KZOzC5
         BpQm5G4iueNckhnMQgsPMbivPluyOrX9eOFFPJeoGdS4g0jmjN3uO6t49xD8ZDuSAphi
         UdoZ3eob/PiklRxxGeVl9xnJhbKtBP+44c2EVYYgC8/YWBm1H4XuhCysejH02o6aoXdJ
         kWglQ0HpdovkXi47oDVgGCxFIyY48zpNuAn75mwOqBX73koa1BEGrL2z8KddOOYKbbND
         MzHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503584; x=1798108384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
        b=GxDBx3rZv80bboaDZ+LbZQvU/wBe7JpQJA5FcUIr4u10M8sgTI6Nqg0MVTfjAF0PZa
         JVcaIb0SqXqt2y9tu3k38Lz2eakD17uBGbnzoEkEp1p3FvYkGvpZrSllWIzX12m+A9wT
         5iRTaaSmg5exF8j5PKzraFwrzK/5DFYxuHGj7QKaXRasGSwjTkRHOJCoJeUJ+XB4qKA5
         0qn1QMlq9lQTS3d41SNcdXWirj7h2UwABfCOvgC+TUV85QcRfxQ6PnY/GFjKORXZrUFF
         R/Z4TyxwQGJWrh6/40BQuvoyBEZYi5VV6Vy4gaa6xbOuljMs/4+Zuu6ybvdFStEhemnN
         8YUg==
X-Forwarded-Encrypted: i=1; AL+hErEgJWBEfSG/w4Gz5d1eLGmDt6+ZboDPYJzQWocPjE679cgvINGS9RxJSgIJMw27l8CWOTic4gkYKr2HaBT/AQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqkMQR/MnR8FR5C/D/Ez+TpZW0tcnxO6K6slZ0rmL4nCoFpXpq
	6wqS1Mj0oyieaXO0d26puZAs9u+9FMMiRR2/u4/9xUNAblbwunDK5WYe4dus5WnOSXtKi1hzs/z
	RRD1gNDoHeYQlx7LJ6L3TC4sB8UtFU1DAu/NSTG8NNkLMdVnVEnDT3gdl6EhIvrXsp/19DQ==
X-Gm-Gg: AZFdTZdSX3okBm5xaNr9bZVag7379agGaCoUJHV7g7kp5IW1wyAG9xS4yzUh/fPsoNh
	TwD7aNfmzpuqbsb9+G4FajNCNWrkKrWD7Ue/Jzc2nGxPdWib44gs8IkvZGch+wLrud0yo01Ds4t
	K2xrPIDhDTKfIKRcUugtf++btXDnR76JndCNXS0Zp/R9XYbmTJzazQN9LOkEL634fjSlX4f+CIC
	gA3Kj0aId8bRxLu8FtYfjg5Gk0BPWhLdULvHJ5fU7/ZIbhOzc4FCYSoj1QmNfqW8kPoRdNjfN4g
	2RV+V80eZB64PbRe33ymIuUyvSH9FD3JivqZ4C/8SU7Sh4PvDHDo86R0UJaTNn/MwezmAZqwrjb
	KYkcjtxOqRbvvhMcMbTbEkKMIaJkhNnV+ErGPu+Zxc+YoYNsBhmWX/fbteqrzvNIodq7AwBkl7K
	WKCpN9Yg==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr200712885a.6.1797503583748;
        Thu, 17 Dec 2026 02:33:03 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr200709685a.6.1797503583276;
        Thu, 17 Dec 2026 02:33:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm2807363a12.29.2026.12.17.02.32.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:33:01 -0800 (PST)
Message-ID: <0d1d65b1-c9dc-4882-9e69-fa799645c4e7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:32:55 +0100
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/9] Migrate PAS clients to qcom_mdt_pas_load() and
 qcom_pas_prepare_and_auth_reset()
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23ba60 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=oDnw5ChOTzSnzWG-7g0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: GaAmcm00MFxr6QkSwJpE0kkvr62UyA_Q
X-Proofpoint-GUID: GaAmcm00MFxr6QkSwJpE0kkvr62UyA_Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfXwAfitWi64bmP
 GAum1UHeyCa3jzQV2fAimOZLrXbrwgg2v5pHYbvLBbJ5nBkqrq7KGF0ioq03Hqcf+K4cFHpSFoK
 RHTe3suFNgYtiMlwR8k0i6D/rRvUvTshUipcuijU++DAYTpi4/dP4ShxChSZmY8oym5wggQryZm
 DxEvOLpAmhEpPQLwxatxZC32ayyUFcOp4VbxQxsnSB8l1z0fICyCKgivtQLcqiLV0YKVrcZMtqm
 SexzOp2wPzqH/tnybQxBwnKIKG69wWj/9Uig1FAIKrZD4BWNqbxOgTHOXVygkZUEstD7/OcZmbO
 4BjGxe42w7BIBdrGvFgwd+QhQ1rfwDJOdcPtXZGDeU12bvvScuWl4AUZmKgu5LtwEorJcaBWRUl
 tM3spo9VdvOdhrSsP6P93LsggA329gd/e7lkTHzvamm0zn5C9TWzZ1zV7zdqXvKvFSI38iieRCi
 7xfLVGbKwaX/ZFuVi1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX2jZYGlyNtDFL
 Mcyo1bWLoa0S6vV5rDR2OY6Aeehm9Z7ssPWrpuEOQGfW+fjJncC0jzAb8GwsvySWjCYpGDy1R+T
 BuVcXedC21QKbFS4mH1QF7pK5WOj9xk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170041

On 12/9/26 8:24 PM, Mukesh Ojha wrote:
> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
> public function, migrate every user to the new PAS context-aware API
> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
> 
> This series migrates every remaining caller of the deprecated APIs
> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
> 
> Requesting the Ack from subsystem owners to get this series merge
> through Bjorn's tree.
> 
> Changes in v4:
>  - Addressed Sasiko comments and added new R-b tags.

Sashiko has a number more comments

Konrad
