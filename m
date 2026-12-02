Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178190;
	b=3WYyllUQl+jgmaHu4/M0CPA93aG/C3a1STwMNbPEFZmL6qFrTfznVZG2I18T9evjQCPr
	 NUh70MuVPJRKWRtWQIPJTTwR6dIbomCge5QRMXG6OfhRdhFg5WGlDkxHe/0jcvLaHcdiB
	 y4fgKAJ47NqsotVgzmCqZDcTZmmcguwXL3KLvi55irRUzvtPUvh/RNhShtRUpjc1LyeGG
	 oACSRYyojUvB8ff5cblz/loXurk5B+HOV+3wakz7kmTkuUv6zxhgatvWamwK/SnXSuJe4
	 jGIk1Zc5C+JuVftoRLnJDAmlKaopZQjuAT2Oqj7yGqrwuqS4RmigdxuUq8HtL2rTSFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ThpHTHQamjQu9O2CcQ3rkPUggMdN9dpZrhitPw4LLRo=;
	b=H9EUtBxrByenBe46hHHisUOsdChbWza9sK1oG/Xzdj+gj5SzT0pO/sWnMOnSTWN+Gm2g
	 PcytqJzZHmDzSFLbdBwueZo6I1H2dbZV+pu6fsDEYBR5ExwzA+oyIS5bvGenAuaZ62KM5
	 zEppbS3SjjyUZsmFrHgPyDOpjJxK6KqfOnXVfHJ67pJ+G6305acyMf+b6HYCTDVwTCu2G
	 MODtx7PFq6GJwShMfjpROUz54SMb15ZlK/p83Z2UMntzFLFXXyLYfcW7iGxm6pvJfZ7C1
	 WljSpEGC4+A4/uLEuH0GcsKmOoCTYyiCB5ZYITbSLom0mo/7Rb9SvDQ3XbgRRu52yjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H/kAud2F";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WSIC0JBj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91208606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 02:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91208606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H/kAud2F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WSIC0JBj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NXa95591119
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 02:23:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ThpHTHQamjQu9O2CcQ3rkPUggMdN9dpZrhitPw4LLRo=; b=H/kAud2FqQxaRCsI
	b1yMAv4HqtBjcHEgge8dTkLadhCBFc7ULVXSRIp63XKr17WphhmBM5Jeg+ZCpyEV
	BRy8Qx7fS+gpY3zT7Oz2r60pgsQlWOf/kZhtXq3FAyspI/EC5zgcisOqGjotbK7h
	CxWAB0x83HZB39+FSRvF3ZOusOi7HUsMqf8o+ahhcKUr7dG91EkNU+qaVVJGvuhQ
	bBkxYs8GEx/eCSi+oc41NrGRLcZ85v/ErIWdF/xS56RWg+pkjHjYo37BS1BT4xn4
	cfyQ+YdhYJuHRXOFNJKyEyzbPlypTbyNKCWv0u0mCkrL+oc7E1b52bikUxh2vFkR
	NyjSfw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m898s7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:23:08 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so11174052a91.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 18:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796178187; x=1796782987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ThpHTHQamjQu9O2CcQ3rkPUggMdN9dpZrhitPw4LLRo=;
        b=WSIC0JBj4I2GcK/676r1MX8vextGpJj9/EGclvBYzH48j0Mb4tcJHd6ZlKQ6V+9rTG
         0XhEkPK4fTHzstmfuqZsv8FohxYhKL5nBmSDhhYWKvIKVVJnCtY7NzzWLMXzxGpAdQb3
         ZZ4HgZ0KeBAO0YlJaLYO4lw9j71D6Gzcw4wQ9/C1Nt1VRboqeoDuUKJrJDybvqBDDXd7
         ngRp7wUcfrAIRQpbegJfgYwgZD2wNdE0VGjOagBSp9XXw5gJxeWVayXeEFgKcJX17VdN
         Togy/K8ixEQKLxW12uRl+ZcFKYJUhLoTd2+wvAjwZLOFOBpHqqeixkIm3GJW/II5uLCb
         QUOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178187; x=1796782987;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ThpHTHQamjQu9O2CcQ3rkPUggMdN9dpZrhitPw4LLRo=;
        b=A/pynt1afPNnUNYfopIkJCoI2X7MIAtsb5FSha7ipUruzyGDmT1nvNenZutCrYWnud
         S+CbTD+RYOZ8GEsIqsz2iXMyPcdiQKtnRp99J890q7+oOwtgi6lnn++SkwcdpIG1jIZc
         bP5jvNapIULyT9Ri31UyCUrvXOfF6ff6JLbrBwWJSdDPIpVsdn70rWvyOxbdeUvq7ryM
         kO4HmO+pITlKKJQZrl8bpl/xBQ7Cerlk042KpNS+90XVvDJJOmym+nx4qyVnVCpWBcfa
         iVqHbnWVhGrXLoL6LOOGxwQHm/FSJAyBmZWpxgW5ozMo82UDueW8mxVaqp0buL12Vz5e
         mkGQ==
X-Gm-Message-State: APuU4Z/5YhzjQE4VtycZ6stD+ZJ4qH6qMMe62F11WOyOHcRpQ2qVoyz6
	dq9jCHKyPv82Mvig7xDMaUaWuUMNtC5dQNwOUZJvFnEhNKaqPNZ7J+0suIJAjw+PHR3Rgg593Rx
	DYe+j+gS3HrrAl9skSG4UeAWS0jQsQI3K6kHpJRi1SKq9jEr4e4rf7Ubv/pv7AGtBc1zGCw==
X-Gm-Gg: AZFdTZezTfffgzd+OdM8u+dOmMjdsDfn2h5PsUadwFzyo6Qv1J5tQLczSw/VnzmaLuH
	+4/sFjTp+XbSbSenVk6hN+NeqQ1Ad+48sRkDGhfS8h+kNPCuFDH7qtsCUK0oqSSUlGzLwK3Ml/9
	rSs1uGKKrJ7qOCPs7EHlAuE/hb3nnElOs4ZM0xPZ6O0jf05bOCHKzhwdsS9LphvT3fAJT8vcXGD
	++j/LZ1awOzJuzVj9Voi+CY2vN0y/qOGYJyeiCKijME5d7d/jbxaTZfpVQ8jVR7rdSIezJBkqYr
	HkXTY/1vuWvTjJ3xmrfkWq7KPV4RYpV8tTt6rP0jcRxOifYnmVvQEGgrhYbHPbVWqH3yOAOxtkd
	+JpINRCQy+QutOsMokw+pWMAASninCH0VP+v3USeM8oWw3Yuvy7t7hCbrKfA9qT4KnduVjy0rLX
	PfIQXhXo0VTFrpg+nwgupQrGRa/w3fMrLQM4ytJpQgmX0=
X-Received: by 2002:a17:90b:2e4b:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b41c96ce70mr37452346a91.50.1796178187070;
        Tue, 01 Dec 2026 18:23:07 -0800 (PST)
X-Received: by 2002:a17:90b:2e4b:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b41c96ce70mr37452315a91.50.1796178186478;
        Tue, 01 Dec 2026 18:23:06 -0800 (PST)
Received: from [10.133.33.61] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm59584089a91.9.2026.12.01.18.23.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 18:23:06 -0800 (PST)
Message-ID: <94ac96c9-c5b6-4e7d-8242-d709163ce695@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:23:03 +0800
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
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid using dev inside the HAL
 object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261201172547.1824986-1-karthikeyan.periyasamy@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201172547.1824986-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwOSBTYWx0ZWRfX67lQkfceCHVq
 U1HFlmzu0K4vbEBCL0DBBdU08OrOhn0n9I7Uzku9FnmhrcsnklpGdJ5BjwkvYZlRTnpQXb28ncZ
 n5nY5EsTsxltlVr8pXDttPpb72VpJjc=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f810c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=0urlGP4MbRKKAlfcIDQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: ouNkfODAiFsNBvJI0hWXKmy6xKhnd3gr
X-Proofpoint-GUID: ouNkfODAiFsNBvJI0hWXKmy6xKhnd3gr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwOSBTYWx0ZWRfX3cts62jAypvk
 2tdhn4ScE/jUANTwh77AGJvFKf+EXYARSELj4cRCoDdevg4eFtWqAjCRKHwPtGi5+1Rff5sBgMH
 rhFdSHHPmafTI9jkYGSF69ulXEnmADntwE+azcN8Z7mCSZOpOpfB6YkAQkgR/7T8Xd05+4GXZoO
 IgigHkUh4u2qur0yFaNy4T0BjAEjU6Y4jf21/8PHuXAAM+31p5SjWzLYZOKRBDVfPzeUEjc8rKA
 vkxMsFnPK1sXIb9PPXCnb+LftKyy+lyttvteANrBLYbkM7M8YPBXrQClLULfYHW26sY6MDt9zOD
 xgweXRwNmSDK8w/bAmrGFoe1MoYfloEem52AOwYMEnjTLSDQvpTZUZS7XyBKiLpkRjXeNfxcjAY
 am8uQysK6p5Ufi/WeqPC2AugT7ll+xm3fwlh6p4A0tUyAhGOTHFJxCo1eXF1uDelXQOD9MDAhn1
 mQm+TThfsq58lYEeQGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020009



On 12/2/2026 1:25 AM, Karthikeyan Periyasamy wrote:
> Currently, the 'dev' pointer is stored in the HAL object, but this
> is redundant because the HAL object is part of the 'ab' device handle,
> which already contains a reference to 'dev'. Remove the duplicate
> 'dev' pointer from the HAL object and update any 'hal->dev' accesses
> to use the reference in 'ab' instead. Also, pass the device handle
> 'ab' to ath12k_warn() rather than the HAL object.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

