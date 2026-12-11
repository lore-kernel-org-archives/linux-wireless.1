Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956698;
	b=NP+VXs8VfK3p7iVqM6uTJVo0w5TGZCcnNs4e4WlVfN0z4DDK5AKbxw95OJTd5ZgC9KkT
	 v06evfFClmoaBOtUqYHWV02xfHcjqP9hh8aXpdYcgfIe/JbUsx2Rdy5WB/Fv5wHfVH9US
	 X3RcgZ4GrMu89v9ghciapoND1pmPKOmEV/OvY3xGqMXvq1ib7mhFbmjJKYOfBAskFdwfW
	 utsH2ETKL8v3pZU1JQGt7t7mK1JKI9MFgarTAJ3V/fy8Daqd6w5F5+5z1P+cKiHB70tsE
	 xT7BAOC4437hv/GESJLgGuo0TCtgqiMYQtrQK/a69KWf4YR48yPdt0YjV0pg2EjZY5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=;
	b=SnBX9LKH6OBP1SUZfecworXBcjSoEjpaxef5SR7dJWgF4j/qQZ1EvjkHmng43YTRik/G
	 JhSYRjPKNv5XiXy2MM60notV50xBVX1Egzzqjr5v5+/9vQwY8wkhnIkaV+bz5ie8efTs8
	 AIjdCK3tZ9ApxNjApqZ1zkHRiXCDq10xvEqWN8Yq+BBv2pNyAKaljxoykFJpDBUXMxbUR
	 CFz2Ijr87KVDxsDpz73fD3Ix4EI41Hig/lFOv+OxZ2mALBCG6upq6U/XJlNitJJKqDqQg
	 JFXUEbZNq5RV2i84vW8GFFNI+qU2tH5rHPcaHeavENg/ecrm62AYaE4I7H+HY1FXwag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pM+LB82r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z12VLima;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DC1606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 02:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pM+LB82r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z12VLima
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJnBte3227568
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 02:38:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=; b=pM+LB82rHtONLv41
	Ob3S6OwIgK+G1wkBRtcpFIcu+4/6FVGsr64dBkBUvgYFs2lGR2jZ+67q/RZnodW1
	XOLh/My/zRasV+4EvgogHkwu7yAuwV8XrNWJBl5tDjbnvWahbz52cXA1mdwBrJY2
	IoITEPW4m8Ll9v9v+xrM8fdXJfPTsvDlKTAP3/tYeYjxaRrIMD1b24TtV0EjkgXD
	OBN5ELWsbeZXsrZgZ9E1xJ/z6av7p3cL7XMwLwqtXh4Jq1BKeN+qXKKwlP6fw+Zm
	97hTywKDXP4O48wxJR+VCgeEINJaqkrt1XmEL2rzQ9w+yS/nQZgqixqYj9k40fGy
	hI0OPA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxgb25k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 02:38:16 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so578475eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 18:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796956695; x=1797561495; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=;
        b=Z12VLima7VgtcNWIxO99ZBcqp5MVhqH4VSSxEP/dUCnFZ5GarrALslK4BTuUQ7qto+
         XoCmgA5pEQEXVqMyK6075VApmU7UMTtJcQc0Tln5pwHNntgkDNamppBMdgc0pHOIy7MG
         +LfIl9IkoffH6s34LaqKJgdwUX0fJIpdQAY15XRhqdkdGKqJ13CSmC8oA/ZNDTpegfjZ
         BFvkidfHhEZmu940xWsUWOkKWLKVFxWRRUYvMllx6UAnu25kCPldPsapo38ptpPYurA/
         t9ML1bDsFHFm0RddRkh3IgCKApW+6qpLOp91i4b10x1NyLMH/gQNyYN7jdqM6pjXW9+f
         A3uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956695; x=1797561495;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=;
        b=kye/zTRezh2DAgBxqXAuRuTCwZRyEYrR4hTR+rsCaNI+o+7+oZfnuZ4dcxqEoA7ikB
         beNyu8Ngxb5XWtqAn1NTRiZS3PzyvKfX/h7dRJGqykr6WJu8IQDmPtHQGTpU0Omw1lrJ
         kTQw4IZ4JGNFZ0svq67e12sYtmnebAKgNeamjasJ0bbE/Lt/5asDIhM/JoLs+Dyu7Yh8
         m0AZWwERTYg6Z1A/P8uUaPrPzMRb3Dk48tmW+kGRHEVu4FvVFBw+eDl/qXNKz7sEWjlp
         waoxwNU8xRUnSv0CP9B6TtD17QKe6UJIQlcRBT5L0zOXr6ju/kns9/xoucoPTCRzNJDN
         Cm+w==
X-Forwarded-Encrypted: i=1; AL+hErHlUvcxjW7E+fQ4BoTWJihzFzaGXLFgiVzNKlCEoGcQBj0lN6vLdACNtW1YafUmVkBQk52PkCOd1rnmg6mqcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlgnfy0XDyQlF+8Th1cjbh6xBFe4L2m47+k276yPrZbm1lG32R
	s5ZIWZolUmy0Urnt+tvxXHfETSHRqQko9xWh6eem3jmDWIDGMa508LAjSOeMnThTGra42Ui70a1
	RYLCEmQkEPUrA9YQhc/Ad8s3xRnaIzVqlBdX3qD619ANeTRLOG4V1qBejZITOGJlI24oxWw==
X-Gm-Gg: AZFdTZdu122e+KOTDRumkXSMfdLWS9U8+syiYKW6MSdX//UUWRY/V2G5zPxQ92msCu7
	AeZrFQfcIwOzokakWoHbKijRX41Ehszans4T2sWrDQhn2DKBmCpOZdAN9ESt7C2qnBqaqSFX4UL
	G2FVO+dk4TeVQY1iaC09OssmkwAbIpxQ+sDY8P/fSvE8jcMj2aHuZ1+u+AHHntm+R8uyhfsBCls
	SjV5LOyaadsVzyLso024mpyG7CxOAM0GYG8mzLL3mn0iLyuVcJBZ3h1lCHE3LpqUd0U0eZkHnYW
	mrvDrlwRCwQ9Hh1z3nTsZUerM9D/P4rtocVecgz23ccjXiJLl38t8dU3ainJkwEo2z9pUDhXXWj
	QjCuPO1RyxhMGirYYKhFLl7GRwFrIm99aatluksgEojS1gispl/fafC9OFO1SO0wpmiXTN31jzp
	/DK987yBtePQZkOGepV99TIQQJnJjgzjdAXdqDRA==
X-Received: by 2002:a05:7300:4355:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389e35d918cmr1405064eec.16.1796956695159;
        Thu, 10 Dec 2026 18:38:15 -0800 (PST)
X-Received: by 2002:a05:7300:4355:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389e35d918cmr1405020eec.16.1796956694469;
        Thu, 10 Dec 2026 18:38:14 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm1096807eec.3.2026.12.10.18.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:38:13 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Christopher Griffin <christophergriffin05@gmail.com>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261114-ath11k-sta-txrate-lock-v1-1-8331a03b1000@gmail.com>
References: <20261114-ath11k-sta-txrate-lock-v1-1-8331a03b1000@gmail.com>
Subject: Re: [PATCH] wifi: ath11k: read a station's TX rate under base_lock
Message-Id: <179695669368.1144685.9728704554306578866.b4-ty@b4>
Date: Thu, 10 Dec 2026 18:38:13 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxMCBTYWx0ZWRfX2jsKyjgnwdKS
 VUKPQBsD0Q7AEu14JERCAFA/PZF9RH9su8LU1s2iOhV6p9qQ5MCO4w7PETj8yKxh2qcFJghmneE
 MTtN/fjKJMLx9e5ssNgompwbxl2f3JRu9bWewEMEdwmPT8D7pV9Z1zkQAG/G8z+P1h97OXOEGtO
 hlJ8905E0RmKuy7sS3++11RuHSam5zi9J/Qqyx65nd3w6neSwKFpK3tUxtik7cAXtQLku3YN1FK
 9xuSx9IkPhvqe9U1B1EjCRxbNehW3uoZa5myqdg+dqN8Bx01E8J9qa6SH3vwzUMF7Q6s74hcQm7
 dKJ5uzFMQCHEctHCcAMQqtYRwOeKjHzBGP6Q2x5N+N6mj1w6FoO/2txL5OX7cUgr+L+XGD5/KRs
 uFLW+GYoruPOeWMmpiG4s7lBLjdk8epx4ac72+r2oUBzLKpXVp6Q+fPuLSPjvgGjW877k+VWOd+
 kvGJqnOPPEttT9QwORg==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1b6218 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-ruJuAgCEGpTjbGnoVEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: TDdnXVcujluUPrQYW0GzdWWwtPVlOfZJ
X-Proofpoint-GUID: TDdnXVcujluUPrQYW0GzdWWwtPVlOfZJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxMCBTYWx0ZWRfX5XJrpYWZZdzV
 CnFWCe2yLVNRy/MrIlyvlPkUq7kJkT2jxvLmIe6CJh4tgAU0ljqeLTuQv6L2V+E3w6pNzypwN1m
 fNekeUUXjr/AazAq5hpEwRILVIQZJDc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110010


On Sat, 14 Nov 2026 08:34:18 -0600, Christopher Griffin wrote:
> ath11k_update_per_peer_tx_stats() and ath11k_dp_tx_update_txcompl()
> rewrite arsta->txrate under ab->base_lock: they clear it, then fill in
> its fields one by one. ath11k_mac_op_sta_statistics() copies it into the
> station info without that lock, so a station dump that runs while a TX
> status updates the rate can copy the HE flag with an nss of 0, and
> cfg80211 warns:
> 
> [...]

Applied, thanks!

[1/1] wifi: ath11k: read a station's TX rate under base_lock
      commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

