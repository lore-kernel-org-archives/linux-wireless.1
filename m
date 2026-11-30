Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082636;
	b=hJYUO8YXS5Hl4Hq/a3tsboe1PG9J4OwCTVrWoetSm9GnrJOcn9AysFNKnwJU4hmBVSGQ
	 tlj1XoVTcGelt578wDcjFmubvSpLLCse/kbEuyQsK45/OhD6VwiOq7CpPp1NyZ9L0Z/aH
	 WyGP+uCh90KUCNmIM3l2nkXzg/f1AOqgGQ/tHNtZDNAn1jkKLe6ICnulOlrSEJSw8k2Nj
	 IDMw3hTwjDy256HBiXrS+NGUCINIOeTaf9fDPEfFceMuwInGvYgX5EDBmG32Ino5ArKsV
	 ueRrfa5/1MDyDA6iQDx5X4qDuqpX30IpOkfwU0U7xq2nrk1V8XoCQeyASQYbrV476rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rxlkFN6MMcuFgdN67Q76FIZsh9Bk0maanPeWSoIHxt0=;
	b=Ten+B8t3yM5nL/86UbxauUja2OfPrpVI8jdI4UAdmVU097eNhei6dUpoxDG9e4aCErfh
	 xxsndVV243/tYu6tnWXju3j15KSfuIFG1GZrjDhiiUiDc+v1OBYDN55qjy5VNaQG6mE+E
	 N1lMYHUfof1arEiURuHAn8TgyKgDufdtqWkn49Qlo4lrH+fibGPrZa3y+9H6XfADTCiQ5
	 3s/lsExdXJenZ/o9TrmIC9lu+YHxCBhzGt0YHVmoyOV7YaURQU1mvdSiyY0dWf7/7ssgg
	 ecRKXXo1BL3nTrVrgJxhL5UmxgcIROdiFl7pDi4Tw4TTrDf63PwlKYJF0dtykLWfkUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ny6cygDS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdf680+Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23B0606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 23:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A23B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ny6cygDS;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdf680+Z
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQJAW1826810
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 23:50:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rxlkFN6MMcuFgdN67Q76FIZsh9Bk0maanPeWSoIHxt0=; b=Ny6cygDSlBmh23el
	Of5icLSA6d40l9jTBHap0onwiYk9xVRiwMc+TewdSgkAv6w6+moVYf7bgJA1kVEo
	Hz3k6AhT8GhTwzxO2oRyANRy+EcqoZjfCGUIuPXN/dYLU9WltbQ+lNUSL5D4J27E
	kCP3rujjDslmxcw//ChbxfSLXD1j6BvEsfKUIPyrZdTHV+tuJF2c23rmx/GR0bOs
	oABuQRsimcSVTPpuboISlKGHRRVDQPQb52LgBOWo6ZsiRkuKKsBEhkQO+Q2LvGiv
	t8IqgLOv5vGD9MB35diGWaQS6D6r7dWKjgMmlY6ppferxZAmQIwo4yJP8FQ0TpGj
	zpXI2A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3hpuu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 23:50:34 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so10635985eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 15:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796082633; x=1796687433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxlkFN6MMcuFgdN67Q76FIZsh9Bk0maanPeWSoIHxt0=;
        b=cdf680+ZiGyBGUjCVvYBDxYWwuNXr1Xc4V5vznO+PV3vKw3CkwauAG51IE/pg7gz36
         ePxRaEdzRigGOmW9VEz++oPY4HbxDz5BZhCOWiGBX4rmJSaJO8opjC1sKZt/eHRbnxa5
         wobKYNfjXFj1DeBj6AeM0n+LOImpJEbN+C5zjCh9sh2Sz0GhQo7wGeTOEP5KWuzSsRd2
         Mf50gAN5bY7SEHNLpnSxaOZ0MNwWBXn1eoqAp1mxGnA06WD9khEGksuacESCzrwt3iWD
         yhW7q7iLC7xRR6BoDKoBZS2ItIxD0OB/XEhqVRft0vXKfzC5Gk2EmQxqkpLQj+SdQn6R
         MA5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082633; x=1796687433;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rxlkFN6MMcuFgdN67Q76FIZsh9Bk0maanPeWSoIHxt0=;
        b=zG9CcnKTgHHbh2QGlztGa8Xhd37Kk6gbl110kU7Uf6Yf23eSb68nXGz4fVrJ0Z8NNy
         OxB9apYK6IeLGOWOcO6jp/5HiqSzezwrCBn1PYLj5NsOmurdjnkzz9X6C3jz8XXcYoBJ
         IgcrLJrc6dGlKYLprwqu3rF3i3n7bj5N1e7tqB28Bk0Sy7N+p3AAE1uvsSLN3JQeUNqH
         PD1rkC8QYkYkt/w7blqrDcjdOpttluAeUibs7whonoNnRxCigxyg60SpaqYoIPmd3owT
         nYy4QwwblUVtSOzcrx6XTVeIPsTg4uG+sb24X1LjDdeyMEc41u8VcP7tM2CGkAtolvKT
         mtiQ==
X-Gm-Message-State: APuU4Z/jM+MWpsHW9h47TaqZ50dhCL9+1kJYONM8KzlqZgINK9RWuoCa
	ZF8kuyH4TLaAcnN+XyqM/UYRpcBJy6arIWXdg9OtCoGhDFMC5vq927EHPcdKfiCcRwHo0b6jzLG
	mY8/arYDssl2mFlyfTjaGA2xljGQl4t1fCEhobg7Fp+m6CI7cT+ecEJicPF4jvwJDlhn/vB8yDn
	+FXQ==
X-Gm-Gg: AZFdTZc7w57oOwpYhszT1J1Iib0+MFhX1PLPBbIw+tWEXQFarXqb5ERHCB/coY5Q27N
	r3OegO4Mcx0v3cNBdyAYOEYKiZlAAhY8gXDKvcPNPw/xazKraAkQByQOuURkjiw8C8EQioTqf+W
	hw8b6fecUk+EBT2Lj8EL2WYwZDbboOen3zw52KRIBYInascrQ3rrWYkyAP6o2d6bnrGayFNQcfE
	Bbu6jyYkLHhpt+k4tXA5R5iZCxp0hbU2iyxyir+bRj627XN6tALJPQjW391uPcMGvZZy3g0CJKS
	wuWKk61y5Ju8/2IF1zLLIAHLy2N5GHlkswOp6AR4cuMYAMTleVJ6GV1girqUc2RmrdfgvA3wMEN
	SXwnt/4uqvtrp82kbfoZJZ4E0lUiU4lACQEw3n9Hu1iH6QpAEc2+3LOKMjz44+y2ljronnH3tP7
	GH++YSLGT0m3++v9Y7+FCxtfRiDp/0
X-Received: by 2002:a05:693c:37c8:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-386a0d136aemr39881837eec.34.1796082633171;
        Mon, 30 Nov 2026 15:50:33 -0800 (PST)
X-Received: by 2002:a05:693c:37c8:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-386a0d136aemr39881790eec.34.1796082632379;
        Mon, 30 Nov 2026 15:50:32 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm126103707eec.10.2026.11.30.15.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:50:31 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org, Aishwarya R <aishwarya.r@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
        Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
In-Reply-To: <20261120070900.541279-1-aishwarya.r@oss.qualcomm.com>
References: <20261120070900.541279-1-aishwarya.r@oss.qualcomm.com>
Subject: Re: [PATCH ath-next v2] wifi: ath12k: add hash table for peer
 lookup in struct ath12k_dp_hw
Message-Id: <179608263168.2196749.14830238625524493261.b4-ty@b4>
Date: Mon, 30 Nov 2026 15:50:31 -0800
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
X-Proofpoint-ORIG-GUID: KZtzEHu_CnPADrmaRg9sFn77rdyOad5x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfXzPCfMgnPqJA9
 TgIAujqvjZcVKRW/Q2qSYhYGoDWfNX1ElvgEkCSw9VZc+be3dgviqTosCtKtAf3083G50XS39ZE
 kLSWftUcLLtNkhIljNKMMMHEuSU3L+niliLT4Vo22FjNTNECy2l3ufWdjYXXuZ08zRBwqVNrxqy
 qCg/9oEuwP4D3zbL1nehStQDNCfIz26tUfunQGc0vmpkE+50rHU0bNfO5XTqfSzk+fJg4pH8gl1
 bnhfzZq4S+z9MSz15BtsHAg+5f2iyTtswAVg7AUJNy+HZyU7FvzqLYMeWTsxcM60GRR9etrKeph
 KtnSEuwYaFu7Wrffko2aYpk99uRT/Dx13Madm3wiE7EposWi8nblDqSi/vyJ94gB86dDNsKc1fH
 l7O9rY6OjED7mZvhr+Q41B6RgIw0rTAezRgsroVlKekKA61PpIVQGoOlDWxzVrrnlO3rFUHIeVp
 5fdlmWvLdAzGm/CI31g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfXwHcAz6an+8WT
 mTfKMqDe7Q/U7kn/7uteJx4pr4oTfudH5zAU/L+nfpFRd4YQXuAn0bxmk+04Af9EIeRDReGKpVz
 xYdTsyoBhhwEWx8HMDv7d278ExsO1UY=
X-Proofpoint-GUID: KZtzEHu_CnPADrmaRg9sFn77rdyOad5x
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e0bca cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=WuaVKCQfOclfYeBRphQA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300095


On Fri, 20 Nov 2026 12:39:00 +0530, Aishwarya R wrote:
> Peer lookup by MAC address in struct ath12k_dp_hw is currently performed by
> walking the dp_peers_list, resulting in O(n) lookup complexity. As the
> driver supports up to 1536 clients, frequent lookups on critical paths
> such as TX/RX processing, peer management, control operations and
> debug/statistics handling can incur noticeable overhead in dense
> deployment scenarios.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: add hash table for peer lookup in struct ath12k_dp_hw
      commit: 1e4dbc707c4f0f727509f1428bae31b5a370dd7d

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

