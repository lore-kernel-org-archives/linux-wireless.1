Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029302;
	b=RI8hIWl0RwQCrp1+Z44cYxVfZc5ewAcTXvk8GCRSQABJf7A7w/SwzNS+x8Qeh3Wk2INF
	 /x0362qVMQvM3NggUAfDAVWTW+HchL0oZeE+zxDPcKRuQ0RfrOiJcgrN3LXIbO9dJw1Sb
	 dhpu/C4C5RRYenYL43ie4lSfF07TIZ/OBQvlm5CDf5pZoJXLuS6ry7IxPJSTOkvr51XMU
	 F/onF+uyWbzXGcM8dj6TTiXLp/YwvOF7PoyZCROU1Xk2PC1Q5sKHm319j5jfOczQ/u2wx
	 lDI3Vo5bOkw6JeEoYVJdXTTgz6rEGoDL6eLSZ/qNaMAq0PGisbHsnKetps7YCt34ABQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
	b=qkGF+9TtjGdpWS34HqnkbZoB0swgnKIYUmT8YO5WqjKSi5+Hvbwe6s0NlBQkjFLVS49z
	 upwuiKPQs9WSLBCbm7+nBZJKJPYpsBfb7NdO+oyY4QcO5fZDKChPgj0f8zb2NugEsN4jp
	 SsQupRRqexqY6sh1S9hhRM4f0RM6I7Zmb0/l4O5+n3mxa9w2kBZOHyOJHmYRFmGHlGB5I
	 Cv9Shk37MRFvAT90YxcvGom9UOBADwUeTpHgRXjSP7XJeel4BEUewYDcr0DgulXPmFTXR
	 8Y4N8z2En0JtyqwFjgxY3R5wDiaKVu9XYD/MHBcQC2VyDMptsgSihYuIJb2fENO+yzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=puxJ9W4n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IqDOohlr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89169606A32E
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89169606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=puxJ9W4n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IqDOohlr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HINT3367467
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=; b=puxJ9W4n60+RmDp2
	RD97Ti/OZW0vFsizxgoPg4uSOqtH0fWiZJBa6fuT8mHocP0DExx37YLjA9K4BWU/
	u6moH+igRCWNJOhXanhv0S3X6ospNNBbzBqOAnb6vHP5oemsf/W9sMoktLxRHF47
	TV61Q92BLU8rHVGXfPNGOd2wn0cLt8LBzABkNWVhZkKxWDCG0zz/8JKPzjA+rXL9
	8vuyIrhB6VIGGBPiqdxcFKwkmoYzZIemMKXCsatrD3m9zQ2ahfy2A5ACbI426TiO
	DD8lLASyeEaQ32DWu6z2k/i8DXxIqZXrg1Mbmpctzt/Yt82WC3RtMm/KHgXFQsjy
	3N7tEA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj012-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:01:40 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso363579137.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029299; x=1796634099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
        b=IqDOohlry1OFDf/ZqfdpPpShSQMzFaHiOzgyoe4pUR1aZAzRWna5jqzhfhrGbizN3R
         Sj+ySeDaaWVDkxsjljbymSA2Gb2ZaBqm/rR6ORX9aW/v9wT/C0NLmS5/jrIWQNmIRoW/
         /eEM53W0dlh5NR2/tp2npMM57RC351LK5lkfUT9txB8wCVc+SET/EHh/rzC6KapnqvVI
         CnGQdFM+F7Q0vCwh12+ZBXSDoZEG72gD2aJMwkYl1hFGNXlUgq3ZaABwK0rejEe7L3s+
         9KVSmPrfWikeQerXHdJlmsmjT2gAKuhbGH46FcAQEBx0dHHI71fHryrMWado1h98COAA
         MQsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029299; x=1796634099;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
        b=vRhgMPCfEwMCgKZu/qKz9Wn8EPNFGg7EGIsUPFzM2RE2byihYMk3kFiWkYs99pcfRh
         n8dImm+kA1seIOXNnewpL21GiG0bUFYtLxIlNFzdm2d96IL3RiDPaJs6l2a/TSIYcuRh
         43QdFA5DRJU4tVbmTGLiq08IdtBmo8PRcoZAYfmwDcSPbl094Q9UAHivMzWVrI8ZT9RW
         hwXTYnsdMiNqI+b3ma6W05NgwLHAGm2PzQuDHDy4cuyUps6l+5ndSTFrRXm5lWMW1J1X
         wObUUDLZrFybl+ISemUpqZv7ev5cs5h72u5eSocdiBOxNj814Lr1tT746fECkHiMByqd
         69Bg==
X-Forwarded-Encrypted: i=1; AL+hErGKQagmlAliMM0vRbIfjaIgcgWgFkzVaQstCAw9OP5QRQqEHa2rj6sGYI9D2dUAQ3rk8VSztK/gNpXLZB93Dw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+KAewRms78PJzrarAhUrluzMTSnT/+XZh9+v7vz2tZWIDVWo3q
	Nzo8Olf29PjBdRt86nxmIOKGamaHkXeRLp/lGWkOovadL+gyKVo6XRMujGOdqjXAT8zDf8KM8M3
	WKyJd+zbd6VCURxDT+cjNkkna6LMUuMEnrrXtKydkdeTj/HszloZpcipALbdPHqJi5pSG8eIbxp
	3dsg==
X-Gm-Gg: AZFdTZfWI3w7LS8FYNX1Ct51Pn/lNpq78KMYv5hFygbqx4AWhPY/zOju6RzzO3ZsHhS
	Hy6IGavokz9CdtwDmvUjTespRq2bQz/x9lJ+NWddLJg4EnOa4OABplwOlr2CkCc8MHxEp/ADc+X
	QjrYIjz2C8IpNto97mykLX2HSatJemFDbdVfo84glXLdozGL6zQ7RICNlbIM4zpbYbwXhh1buAh
	0Ds7Nus2x+f9X+aHL2NnCexkOeYvCn4QgnWHRb3WtOfbj/tNc1ahlnMh2MMWr9OwD8ekGbsrpwv
	YQE2ZZhZ5CMxFNVNvQFLW4Mx8uy0RctqnN43yt3GCIw5yHwJdJ3Uvx++CKEZ7fy2ryphBdIzPTr
	OR1Ns9I7zemSFCtQ/foSyu7RamMSJ4OE1wa+w48RF+2nrrqrmn2AOJahq7eW3VcqJ6V8PchM=
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr21966123e0c.5.1796029298785;
        Mon, 30 Nov 2026 01:01:38 -0800 (PST)
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr21966081e0c.5.1796029298366;
        Mon, 30 Nov 2026 01:01:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1120806866b.62.2026.11.30.01.01.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:01:37 -0800 (PST)
Message-ID: <60784dc0-fbd5-4f76-8b6d-d80fe5bd1a9f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:01:34 +0100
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
Subject: Re: [PATCH v3 0/3] msm8974/wcn36xx: recover Wi-Fi after a WCNSS crash
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Luca Weiss
 <luca@lucaweiss.eu>,
        Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, stable@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX2cZZ4D0o24Up
 XPOkt3F2o1fyd6fDRnHvjYvSiZgumxX8c0/u/jkjOKNwrHasx5VItDv8vZ/6ssJNdJ2yVxgOoTQ
 UetGLZeeFbSR+Xe5b0rikwj17F0LnAbsxYb8KyzfZCnLAsaLBRr159k8ny7fTwMINd6t4HE8m7B
 qsT+BYA43zJY/MFfRjNjar4Ja/FLf/g6nIOyT+PwQwmutWf7aJjsxpoiHxbwduOyomB3yXVhdLG
 ItdzOFKM30UsK6fx0QKbcB5z3HAo2GC/bLd7jpSATyk/GSaRpYVYOVziOS5gmjsxiHNV+lsGGt4
 7vNQdacwemEs3ZxkvI5HWznhLOFOk42XxAKTzV6cNskv/WgqXffU+8TmXTU6lXbsMDnU5B89HLX
 Pudklx9SNQ0mdOmMtBY2eNmT6qRv2+REOgD28TYmsdlmLV1DHgPQeCFTtirYIxMxe2MOgXzs8Q9
 U4DtSNBm29tdlBaqXJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX5E8fL/atomnL
 XGu8WgblBNsLKGWP7l1On5BQsg+o0dgS2dou0a0nSTHltWQHkFc/kxLFL7r+BsWoG1r73nfvwxf
 MX/o5TSLtpz3kYguEjvqkKaNmv6w3dc=
X-Proofpoint-ORIG-GUID: An7ltzSoCfCGhypnv46vA87kEY2gHV5I
X-Proofpoint-GUID: An7ltzSoCfCGhypnv46vA87kEY2gHV5I
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d3b74 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=ijiOvS2nfZC2uq_SahAA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/30/26 7:22 AM, Alexandre Rapaille via B4 Relay wrote:
> On msm8974 the wcn36xx re-probe after a WCNSS crash fails on an IRQ type
> mismatch (DT edge, driver level), so wlan0 stays gone until reboot; seen
> on deployed Fairphone 2 gateways.
> 
> Tested on a Fairphone 2 (6.12.113 plus this series): 10/10 forced WCNSS

6.12 is 2 years old by now, the driver might not have changed
much, but the kernel around it has. Please test against
linux-next/master

Konrad
