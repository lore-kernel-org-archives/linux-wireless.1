Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317127;
	b=mYSZ+pfAZvU6twOntVq/38SwVaG4Uo4wT54RudrZGyGfg8mctX5tU1DQtYJhlw+Ji6hj
	 XQxL6ZbYVpZ4rG0Lc6be03Qg/G4TuLca+ApWC2jpK1fjH9C93zi616TT6vaxWUe3dDS9x
	 hf4LB7cePEZhqgL9nnjWZvLDsez3rQA/rZsFgMFsdO37WuhVYFKNK+Vm54XqDjuFnVkuC
	 /aBQKuNGOfURBnJ2UbxWXz62cz389qxzEPmm7JHYPA6zovxU9EzpBP/xB3VTaZq2KAGIN
	 3mGMvye+2wqgr5v+W4hQjD1dPcXHukgRiSDqpp9vfX/VlXyg5smnWIf15PYVCtKjYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B5ikFx/501xABvYjx6ya8RnMsLlTq5NbGoREpr0WZPk=;
	b=NTh0EFUJg5bzzbTMlYQHXvxvE+/N1CBj+UpTs8E894SrE/LY6R9vBeq9HQ9AQfX7dDyL
	 ZK7VE3siOBkT55F45R2mskske2LlFVMhe03WM62yc+bvq27PznamuUZ1tWmyDm0W5z07v
	 p/8PyQf2p9xzj2Yhz39jH7zquFULo6g6hLzms8m3SBpscQgD7oWbD8CzmAD62YJ0TwOzN
	 PnZm5WvKhlCQYKkl/8ZIY4DbaiEREgg8o0eKgXlZeMI8ZK8JGSTXIZUxC6rUyn+NeYoHt
	 y87HuLkmbr0JYip4xFkQ0+5SqU1ffEe80UZLhgIJ9YUJjnhduPRyXkzK0xKTR24NMlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jgo4Ot/u";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I273I7im;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC58606A68A
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC58606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jgo4Ot/u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I273I7im
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GgIg3334211
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:45:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B5ikFx/501xABvYjx6ya8RnMsLlTq5NbGoREpr0WZPk=; b=jgo4Ot/uw1BsS2TU
	VCY4iTpR3CmCrCdrTw/leV/+DcCuaxdzVQC14gvlmUks6IsYXsMjH0XCVZT6zZt/
	ES31f+sK7rniMPcs8VKcyoNDv/Hy0Mb25ycMtQMSz0iCJeYYpPaPCvoDTWKl1aD/
	vC9Jh3A4dhWz4uYmx43OdAn9qdLg9e5kUDXvCskj3d7YiwY4BfKtST1I2/vs1XVd
	TUirECeizKzb7OHuDjZBhzDJi22Uj0L7mU87IkyxN5L2otv4ltFhidnn9L3fKml0
	m8OnTYbXTaxAiYhzk/ZzIjszaBCgPo9E+cTF0Gl624dQ1JH+xNzdKLCzLyxEf8ov
	H9dprw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9fc87e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:45:21 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so4923595ad.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797317120; x=1797921920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B5ikFx/501xABvYjx6ya8RnMsLlTq5NbGoREpr0WZPk=;
        b=I273I7im7i7XC2H3GjDWImYDu+5WgrzD4lzVeFpwCGIlNLfelqL2/B39OfrT/EBVz+
         HEavv0lzepH9HaYg3DGO7nl3+l/cWdzzZudYVvG8yULUxqfCYRtyYRjm1o7ut0NDZ2rQ
         TYj8dbLvtARWCwQmq3TLV68Y8gkkhkAIu09I5nK8YALro/nq+QBGkCGp5s3BcXEdGprF
         PUlVNlpD8LO1lGEbobD2VslSaRYYKwMazoeRISvA4DCxfKygQS+3Itcv1MtFd2M5kXM0
         UKZk9uGipsRpU19FqvvP/nCx7IrEC+HAwRM2fzkdKBbu2KpqFGdLyNiWCN9gYNOckKM2
         5Odg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317120; x=1797921920;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5ikFx/501xABvYjx6ya8RnMsLlTq5NbGoREpr0WZPk=;
        b=va7n8oUlIHZZJtJeg/6HAt3WDkxOAEChj8E/bh3l+AyicOzsXSQmYTucAu6etR6BL4
         MrYs6rx5jPwED4+Nf06xaKOACCMV/rHBCz0bBI9GdMypgi1suNCN/Y6ysKbxO9GxluUJ
         HwWxlzApg8dJsuvba5yeLooWaDAAUJVvXvg062GYZaYFXitWOjNNtgCFLRlg/bPH43UX
         mkCMUJTn7zvE0uu3u31NP6zki0e/MV6caMQAGmdayrp4maaBRzVKWahowCMlKtD9+bUt
         N3FBy0d6nyDwUF2qRv4f7+BZyeEpMyCeQrfgQzBnUcX+VsyaH7t2/XvMr+YecNr8WxlV
         Hwpg==
X-Gm-Message-State: AB4q+uHnfxXF2ImwcLgAUNx2fUxg6BiPRubGUZV4Wfx/SaEXOH2/+/AX
	Cw+DSX0g3Ibd/qR8N7rSuPKRzXm32grr3cYRbj/BwjJbjWdEhav+m49F0V1J8j515Joc4nCKaUe
	UPG4HO1RtfNbOIyNH4x7tseA1Y55qNKoVEt5UUKP8wMeEzjelg0GExXe9YNGPuRusrGB6V+ilv/
	1lwg==
X-Gm-Gg: AZFdTZdLOszjbH66np2lctAeKRzAio1K4WP/+PFMPySkj9RfktUYR2HsWSOdSbYToLC
	Hn/x3nv7jQr4aY6tCZxHixoOAnUHp1KZ8hUPKuCLaqeBhZPao9mDucRSSF3J95mJYtLCDL/Sqt6
	pHwidemRDAfzEfFOYhVRQeUJuENN9CWYXXcbQFQwctv3nH/PTmr5sItdcvXxs0rUHxfZ4q0TL49
	uDYNJZN3/UgrBGkJHj2JkTZmLXbh5QAH8WGBU5M32SFQf/qoRgnVFMGAMvhuyMqo+URG/DWhxHE
	oYrQ5vb4eOa17IlA3oSDXoods06rpYjliTLYxw+nNNihOYzcS/aP3EMRmZssAnA+M/P4XC7tZOK
	37RqrlLStwMwb/q3D1Q7aIQCu8/9Dg6VVuVbvH1U83HWDL3EqU8rXdRXMQ+UXL65zsK3FgYVQfS
	6SC0xwu2eZ91h0r+BCVTK5hF8IMcRQ0Cdr
X-Received: by 2002:a17:90b:4ac3:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b8ea012d71mr7831675a91.45.1797317120031;
        Mon, 14 Dec 2026 22:45:20 -0800 (PST)
X-Received: by 2002:a17:90b:4ac3:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b8ea012d71mr7831658a91.45.1797317119449;
        Mon, 14 Dec 2026 22:45:19 -0800 (PST)
Received: from [10.133.33.72] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8ac8sm909390b3a.23.2026.12.14.22.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 22:45:19 -0800 (PST)
Message-ID: <252aee02-ae1c-4a47-a18a-58aff088adc9@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:45:16 +0800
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
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid direct reference with
 ath12k_ar_to_hw()
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfX8uHtjAcy/ohf
 NknzyhUAUVeI6M7lUQThpJ8NZ7Z52Td4NLwWWuE0DRXaOVRl9uTWmySAtXEpvLiDtq/kaEXkPwb
 YUU/r3vjHeGjEH5/Sw5sOSVT2Ll0APYzEW+cOxfA1GSOrY2SCqPSS1ESh4eNSr8ssHx9E48DcXk
 uBBhESemVVcfKRTtoL5rqLm+JgfPx/mU1d5anSnIopSwlYN53ZxJshV3YguTJtXS5pudyGzm+6x
 GWeWx2tzO2K6Id+3YcCbYAi4JkObWuP+xRL4MOyzeWmsnqnH8567fUpNS44hd2P6Gt5rQ6/RHpb
 hbSfHMYerZcEGXiV51w0pyghfyy6aLPt8Vzvvf+769+/LPGVvh1a+oWV28ZDLjy5OeyWjO106sY
 TdHs/U3l0CSiKNwm7oRmCJoO+gpHs1RXe+ftb7mKSBoJL05wh1YKRbnu+NtNlqCG2DmCH3a9LtN
 /ZT7ZZtnYVePDrDcinw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfX4T1tCdHFCFXI
 mJEF09wAlMWZBfgOb9U0bpoHoRf8C9s/t4Lf0qUwnjNLf3WxtDIfM1lNXS2hzO8YUZjSRZarYoD
 Kcyc90IPTtSSwZ/jBOtCCU6/Y74CXGM=
X-Proofpoint-ORIG-GUID: hldFmjb_JSBge4K0tnKovGMfp-uB-oV1
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b20e201 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=OZc-PO7mriSotr2SygwA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: hldFmjb_JSBge4K0tnKovGMfp-uB-oV1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150026



On 12/12/2026 11:19 AM, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed with multiple direct
> references from the ath12k radio object (ar). Use the existing
> ath12k_ar_to_hw() helper to avoid these multiple direct references.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

