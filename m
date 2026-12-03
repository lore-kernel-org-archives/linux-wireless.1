Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281602;
	b=kO/JticjPwup5OO5a4lfcURukB+TYdsJpgTc/s7v6WSrmjOPHzJ3SWmxtfvqeLg1AK/Y
	 /11ui8BkuDulGMU1d2iOwJgrkpZemdJzHGAp1TmuRpqDWwmzasrIip140UV4SqwLBIWjR
	 SXcE/HnaJWS1QDOq72vZGNs6sSOXJTJVH9f7taOYRwQ/EYQ8IbTskmeWxtG0RdhSoeK27
	 Yh7fGI4nvHEdqtDZ4KbL2CdEuLTUgycheTIYwKeQO3PMRH2XL8sqxOtHrHakDbnF1whRP
	 5Y24AxjN51mW1x9HbMZhBHknMZQCWNXtyvULoPiYY1RbYsIKiwYoalgAizSZN+6TLLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=APP2C2E1L2CxrwtVPeeQO3laEJZfz1Vf8i428Vg6iuw=;
	b=h7pBigL8IZxFW1RH9sbdI1/CBM0Xfbv3oZ8+8Q4hy/CiB9t5zZ6paoE9MHGqsxJ0TTTw
	 0VR9zsLJkEOzOlql7ez2s3rSoHQnyTL5yJLfCIij1qHeS7qIJb93T9Bc4qQU2hT7xcToc
	 CG3hqkaLsivhU4bagMP3Zabi5zFueCy7HqnaQZIaBCU9ZAo2zJ2A9s95uByQ4/kjuLP+f
	 qvRewJW5sFZDYd7gOXTOavpEiRyAZGkD/o0cPSlt0EJclZncjEahzFQtxKn5ZH4B0TkbJ
	 LgPN7RPAq2OVg315CG++PY/jDNfls9ogVxPYpm93S231Yri8T7npkxxnAoJFutd41Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOe6cyh3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K3vZ+FW+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23A2606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 07:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23A2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOe6cyh3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K3vZ+FW+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k0qt2683706
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 07:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	APP2C2E1L2CxrwtVPeeQO3laEJZfz1Vf8i428Vg6iuw=; b=LOe6cyh37vMpRmHc
	cX2M4cQsh7F9hrXtYV4F+0fYFVPKlCsW64MQ3Fz4+o8MLA9uOqwEdjMGdGlltMZw
	4OluSCZu99e0xUts69nEE7MEb3vMKb2ew2lB9ZQFPzqiW27DaH+NWxl1txz8ggzp
	b/zMdPV1uE3DuwXFeBzVF8nqPpbj0RwUgcn/JxgmfGTbZ6nRDf9HqAk7B8keMVv0
	PkoM5WcgDjZFIGt7HDJ44nrvkRFdVoCG0ZTm6IAp9+6A1FND2rU9Y9Ied5RLFcSX
	jxDg7BvMx8BOPDktsyjsFHkZOzfx5y87JDKS++L4FFgQ4xdKVAX3uu5DvOjRR2kG
	Tq53jw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypbsbu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 07:06:40 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8aa185840bdso10490035b3a.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 23:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281599; x=1796886399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=APP2C2E1L2CxrwtVPeeQO3laEJZfz1Vf8i428Vg6iuw=;
        b=K3vZ+FW+rXjfQ6uFiARx64t9yTZqARmw6ol1ZoNZlJLavisbuHEwddfOTlJ9AKIPnQ
         BbD9GyNxNPu1EeC+zgxhkyz45jV4nC01hXlxm9dN+QsdvyhElrfEm6hfxsfhR7v3ZBtQ
         Fx6ct+soS5l8xlq3fvdXHZaByOK5iAuofEHi/PdCuYzfcjguPAk+hYQ7byvqXYEhu45S
         d7dfggIJ97sQlVyRUvb3+P4DQ4NxDywah94jMs/iBhV6HhQgqtcZGTwC/6BdXWsUhWze
         KY9F6pqeulKDbFgeyjlqmq3G6j68eHVi56x3ezg1KWQsT+Ndj4pqjYtBZot/aChqgZ3S
         +h9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281599; x=1796886399;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APP2C2E1L2CxrwtVPeeQO3laEJZfz1Vf8i428Vg6iuw=;
        b=qtWagI92pyCuYUcly2nS3E79x+mMm0yNC9XOUfsLrYxySpS0zSCW6ozvdElFjXaaCg
         ClLyi3Nr4adhvqviYhn7utnne/a+VxKdgqDHdLJhDO2dM0QQDztqcvfq+67NBmjqF0eJ
         fQrZ0nPK0wQKSWo6f9fEsGU0CSJLKhPfVvQ3sFdlJdSrJoZMLGHNa7rp3COH7VLQhhGC
         gsFn+8fYrqOfvzXH4Vf0r/MZq8vpV0lxwPdeiZZlrS8XH4dH0kEXl5WObRGFZd92pyUv
         o3/OYZX5Bu9LlV/AfKTByailGUxOhD+cjyzokQkERw87Aja9caJqjUwl9c2Dx2/VogX0
         unTA==
X-Gm-Message-State: APuU4Z/gdkyJGacM+A/79QHlHqQVW0dQw9qhSKxegDzJORTrOBbgaNvJ
	i/cpiIRx2ohitHJPh3ZngOYv0KLPhET31iF89GE3EBzu+aYZZl1kPqok/kC+LtzYapjKbw7TtH9
	C6/QtACK4luNNSjPYE1c4HZeUAXhJO7heYADRd+mhSf3vcnmCtke+x9eXC2IZwczTS0mtIUHYIf
	IzAw==
X-Gm-Gg: AZFdTZfDM+XfWPGOTDbzNpY1jpz+p5P8qfjTJ/3TDckaULDdqOzjX7sou5kcmb89BCr
	kiZa8lQ3ZAAMUZPl67DpEgYZ6qhO/ZkIvfVH781vfVjeWxDnkKAfNoVqw+ZlzpXzgxHQnFFsdfc
	GOOhzYkWlYmc+h6k8SfObmILNEkvnyusrUKocIXu8kFWPD8AHluZ+NXMnTZ+UtSh07voQHkcMKW
	ANoDnvyXPxTE9n3FXc/cBB5UugV5z25klTc6MGCo0eNqTLomxAd676Ce3KPHrV5hREoXkI+ZPue
	rIEyQkSEQRe29Kum5kljC9OkAKHmG1ucQrmRRvQxSQ1isNBjDoeoVOCE9y0zDGYXYOGi2LLlzVu
	V3Kp8c13swCvLf52tn0QT0kp0ApioEbxYMTCQcaD8uJoQ+9Z+pZXMH0kgVvO0jpuU/e1mD4b/Wo
	+G8IIMB3rMCrAEdqopxcbK0AL0BXqX2j8BH0pflinH88w=
X-Received: by 2002:a05:6a20:c992:b0:3f9:a6b6:e16f with SMTP id adf61e73a8af0-4014d15a281mr45198589637.65.1796281599451;
        Wed, 02 Dec 2026 23:06:39 -0800 (PST)
X-Received: by 2002:a05:6a20:c992:b0:3f9:a6b6:e16f with SMTP id adf61e73a8af0-4014d15a281mr45198563637.65.1796281598967;
        Wed, 02 Dec 2026 23:06:38 -0800 (PST)
Received: from [10.133.33.61] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cbe173453dsm19850063b3a.25.2026.12.02.23.06.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:06:38 -0800 (PST)
Message-ID: <6872a88b-2b0a-4745-9fd8-1877b197ae35@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:06:35 +0800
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
Subject: Re: [PATCH ath-next v2] wifi: ath12k: Avoid using dev inside the HAL
 object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfXxAxOV2QAdWUu
 s9GHLRjpJPgaY2SYeYog9C08B5Y07ahtts0qGfh3iQdlW0Muv8MIU2prJfTPtrXfK6/377zoF/+
 pWxVL6dj2nWq2fGL4Xkv0an1O0ECFWA=
X-Proofpoint-GUID: a9QiAgd82uytO3Se_f2fvCPIuRMRzQC0
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b111500 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=0urlGP4MbRKKAlfcIDQA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: a9QiAgd82uytO3Se_f2fvCPIuRMRzQC0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX+whRKRA+KLHi
 zZeiXsFG2coysT/vmvI7rTmRTMS7fZTd7pF04RfPzH8v3RKLqiUBf7S2n63d2/fPcMW+hakH6jK
 bxBTivE7vO1AVxSqu5SlysaR9Kc8ScgyF4qNWJuHViPui/V9DuO7OkkGhsCuUP7Ff1uJgq2PiQA
 nwD+ytxaEDzgIYAZYfWTXCEFkI3lxPNQ0CEkfY2LDxUV/Jr2jK3mm9LbLdgw/WHh5f4PeFx+y8Z
 NB3bv9Au7ODWIqBx/0Xw2vIy8l1aPeqDiC9wVcYkLfInt/keJeUzN6uZb0yFBYijTMv4J1a3APi
 uvh9wIGthJ9nr8tsrcU6jtuVIBRTIluwjIoEJGHZckO4w5zd9NcZqTrRdGJqh1EjRxAmKLZROD1
 aiaQ4ujSAAQ6O1tBLW58migdHAzzsF8XIhGczLeavCJKINK5eIVGI9q3jreiUmyx6D94h8WcX/e
 H2+9DDpbgADVW+dWlAw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028



On 12/3/2026 11:06 AM, Karthikeyan Periyasamy wrote:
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
