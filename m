Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259761;
	b=4er3hGRNR71qG0mseqLU/G048hMedi1hY2ipNIih78Oreg7uYrY4GGPvqBIX5PLHmfGA
	 cQNU5yx6NVi0EdQAXJMY92cxzjV+tpXql/xPcnm74Z/2kcVgjl7fdlN+2afeRRI49gj8A
	 S32bmivTcyU/8GyoyEzN6U3uQVhQ/0tPWkpfxdS2UAdmL08cjomik6WTaf5zMf+YhB9RF
	 dj4bFE6CS9lfezMsy+D13NKBF8/3YvAr8T++Uu5kHKS1V7uUnDI4WtKgjAjC1kq5zVC3D
	 37BdSAYTvgn+e2ZJxvp2RbqJWBVmOVdRcq0wOs8fe6ORHXlL80t1RiJ7YOinO2Iam9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=;
	b=hIbCEPm0z5ApYSvuKNn51J4rMRAZXCUu+sixV3/jv1NGMqOI3Y4GYJs+GHKsIuFpNakO
	 nZdA9sLn2FWzx42B5MQ7N+pL8aIHH7vcxQ6b3rGxFPwXX/ozd0RkbqBDmG3xkm3YeGG1T
	 5MRjb2/qJySB5vbPbhivXVl6T8P0kd9X9tCMEDkZMm5RCHbvpWDYLIv3ctu3OO4vIuiAb
	 byBCGFuXGDv8bRfqKVeuJzVs/xQ6OZvLwmxVlTy78TF0rvN4aYKjU22sDe3+3gyTQKi1W
	 GqXPIWfYqkmbNCrldoSm68RyHaExxkYifs3BWaKi04mYDHF+WbOmHiVq6w4Y1h4Z5Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4rYG31j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Slj0bNEJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FCD606A32F
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FCD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4rYG31j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Slj0bNEJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk4mA963799
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=; b=o4rYG31jqecypOqy
	QaWeUi4LRzZFUAzj0OWSGCQzSVMG4gfFQtg20HmIokVuomWu470tWiFqOewqTnKx
	rpu1mXb2XxxGpq3S9v2u4YUoQtL+QBio2oA5TtG0F5GK9BxHwvG3yc87eETiL4vU
	ao27ZsoluAtEURKCDTjSwyJeU6eJv1zFZslAhB7BSgOZrM1diWT0oaFaiDD0cUXt
	ZtFNsQp47bKMipQjFl5Wvwe6McBywaxRJvwX3bXuhycH4U9Famr1aAGJM/f5wX37
	4hXrn7cmDhn3BfCWPhMPeKOQ/QQo9DhbPzOnL3Cz7955mKyBAlFXjXlqj55NRHG2
	KAI6/w==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjpjt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:19 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so9891226c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259759; x=1797864559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=;
        b=Slj0bNEJ2iOIz2IyStEqsyW0A51tdc1mxVYtMCVLjhXp+aqduApFhCAiYejtdHIvh9
         nMkpRm3e+Gcl4cavrfm/Bn7sHoeMAFe5xj+kWAyYB1sFp+/FBnab3C2bjBNOTkoZHNmN
         7d9HhXar6jy/WgEKuGjCXZ50ygt1r2CD0Fx3XpLVdiOCDp4Wp+n58eAAPrzezIB7kBLq
         +vA2EPm7LtJzVR53dgs9BpFkNLDU8HrblPyFe0d/nF1RN/K1xsl2/OWbK37nW+NIzM0l
         bgZSZ3IO+XymWyF2WTZtkFGGDWI7ehtVFsHo6PYfV5wLDy+40aXLlHJajmxu3PehLLuO
         DP4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259759; x=1797864559;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=;
        b=JL2nRzDf5Z/0qCSpQwOPym9tmMhGCHXub7DBWp8aQ2VLwHokYJ6G7H7Exd5H+BD2TW
         nVzQ37aEHuSbfn1fg6HXjccgDextoiHxcj1szAmRfGBgnWcrhNW6KlVq24Z2QWrkkOSC
         6Er1rNTXhbS2+d+OVJWRtN7/VkSkKNMksvsGQyYU8pWe+mme3qD4hEeS+eHDhpDXH+I3
         lQB9FqS/1UQNGvx0ybm0jWYDci5372WfRtq4LT9/g4Btq/+eUNJXTD3brRyubsnZQf3x
         mxfE+3RWUG72CRxiYrtq6hIJrv+I0ONvNg3PQJ4UsvnsUi1bt/IWnhRUvCAar4lSROh8
         x0gw==
X-Gm-Message-State: APuU4Z8gxo6aDgmlXU4wkUCNM/cvNvYQ3ZX74H6PdVzpsUsYRFkJIdft
	NWcettBtoVTBC6bmS9uYbJAnuTy5vXJ9/6vXeWweVGMxNvtTTAAW8BnD5VzIv8JXWBsxYDNnAzQ
	pH6/s4MNiv4LSXjkZHTKvJMKCJQTsIR9G5fjgAJ4YngYfO7HVykfQbEG1TR8vkjAMmndrCQ==
X-Gm-Gg: AZFdTZddfGZuUR5LSmYXzODL2BKz6ymi/k/e5NngVEgus0TqGSj2/bsPKd5JGctvzlS
	aYXS5R9JYpOGOKBCra3R8gMc/KzrHUzsVsplywlGkzEYWsyH0Y7HYKF2dCNq1+3Rl/nZ81ptcuw
	xGoNiCPJkOSR3+J1FEhGEVt4jPjGaMEPH61T8Hd/u+E/GNDSd11Upk/ObGj7kkIDLLXhYt3S8V8
	Zzaooyd09b8Nhelb6fdbZUqEKLBRVTHWGgFLvh2QI52fuXCSPHcZwSq/ZffYMGm3xezbO6SIqyh
	LPFmsc2Or5qYGa0enxQDFe98JiXs4fVkwMP1F5LV3upo/cr0GlxJZovAXVd3hrEPFNRrZ9XsjrN
	tQzwEF7ruP+BrLUpF2Mcnq1gOqe9LcX118hwg2EPHqIa5T0SkFalYD3n89NVLhgQWSaw/eazzbl
	0MiVqtPM82z2hjmAz8loIwqLOPJULNN2NftvaXrw==
X-Received: by 2002:a05:701b:4190:20b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b62529eab5mr5384737c88.14.1797259758893;
        Mon, 14 Dec 2026 06:49:18 -0800 (PST)
X-Received: by 2002:a05:701b:4190:20b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b62529eab5mr5384543c88.14.1797259753709;
        Mon, 14 Dec 2026 06:49:13 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:13 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Goran Sustek <gsustek@gmail.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
        Nazar Mokrynskyi <nazar@mokrynskyi.com>
In-Reply-To: <20261110002121.90167-1-gsustek@gmail.com>
References: <20261110002121.90167-1-gsustek@gmail.com>
Subject: Re: [PATCH ath-next v3 0/2] wifi: ath12k: accept what newer
 QCN9274 firmware requests at boot
Message-Id: <179725975271.517218.5663929056742720802.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:12 -0800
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX4e2ikMVsNzxh
 hiQ8oBiV31oFzPDHoEkvAGQJbM2Qk3tMw/4prfMMiyF6bAlSfWQaNWx85PMaqnolD/pDL6SRUSc
 lsKDyfAwO6HJ6BU8vLlBXstszd9ObBs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX4lySCTWuG0nl
 EnacWKui+u9PE0BLBFDHuue6Dk5FKHe4hU86SkaOsME3k49fRCtEgi7PSkf5dgRCcJ1gNcPzMWG
 qRfah8ITcga4gnV5BFbJKsMwCrXq6PpR7TV7yiHHcjTmzz38Q2gBIjgZZCzF8nvUfIB6cREF7OJ
 Tn+zsZnKJ6UsVtFA4f2GXUWmhORgl6CsAcR7MeZNG5gnHR9ugUjF3kMe0Kv5987g9wy0hV5S+Cx
 YJR075sO4kmM5yhMv2rkZnGmBNiOSDSeL+3NU1PShrBWP1n/23RcCV77MJtLEXj51NQH7H1Uwx0
 +QFBBcpE3XHoSHCiYKpl9FTtERjgAmEcSIgMj1CDMLc1wcwdLZ7c8vkuMZsq4ULGkdsI9t909ab
 Iy8GcMdwutottqdzcNOsgN+m5SN7+JaJXsUdT4i+Tf/qb27cOPuKECNQhvwJ0OEII3Kmsb5sWuJ
 Q8mr1Eqt6HEtPIb1Ekw==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b2001f0 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=NJ0bJ9J5PgJ0_RB5AcwA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: 0IlBnGtnPhCKYW0mtRwuOUZjRu8Njjxa
X-Proofpoint-GUID: 0IlBnGtnPhCKYW0mtRwuOUZjRu8Njjxa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058


On Tue, 10 Nov 2026 01:21:19 +0100, Goran Sustek wrote:
> QCN9274 firmware WLAN.WBE.1.6-01243 requests two things at boot that
> ath12k does not implement: a target memory segment of type 0xa (AFC)
> and direct buffer rings for module IDs 2 and 3. Neither is needed for
> operation. Today the first gets a wrong answer and the second aborts
> the parse of the service ready ext event.
> 
> Patch 1 answers every unsupported memory type with size 0. Patch 2
> skips unknown ring module IDs instead of failing the parse. Both keep
> a warning, so the gap between firmware and driver stays visible.
> 
> [...]

Applied, thanks!

[1/2] wifi: ath12k: report size 0 for unsupported target memory types
      commit: 824978e229de404073e5bed742c5c5cd6f387afc
[2/2] wifi: ath12k: skip unknown direct buffer ring module IDs
      commit: 17a772fb6ab72d983f92542bc5d524a38de06153

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

