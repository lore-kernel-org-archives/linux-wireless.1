Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498026;
	b=kaiQ2N3y16b5Nyh3LQLxbRw5Ko6VspGlwxWan4+7FXOOAVSxd5vVoU3JpeSzbJBWrpum
	 VY5ko1l8xSBVbGv32r0re0EuxpIKc5Fg7EzJZVq8Qa9WR544yFBENRvCG9kNS9h2Weg2H
	 LQgeR+sN25nEXacNtPuZ+qDsvGqcrFSo429xD6kaN+IlaO6eIG9yeVvA9zuxh/1ILWQKi
	 W84ZHz0GM9KLkPSDDnoYxeumW4fNxxC90dGlV/sqOWT32atxDtGhhKjp0cDMF5zcbVTN+
	 uRvD61TswAHEZ/QpwQDAiw2IhVkf2LNYVSz55Xwl0hz9F0l4O6tineHUlmVx44/vWQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498026;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ch+cuaCeteEL2VciOM5BpMqyyEcj3K7oVPH2OJiHtSM=;
	b=CYsM6ky0vl5T/HOY8Aa2EuOjsiiaAwYnbMRddxzXk3Zc8nXXg8qaEXJnMNghnneS8oE1
	 mSnT/ES315+0Xdk8zLXEKx7imgNmrfd3vq0pvCkW8bcxA4yLZ6nw9RPNkwqz/MBHGX4fi
	 FGDPOxMnsgMOTPFpJ7D583VAbmv3jDemAtc/tytzHNPwUB5z/yIMH5OoIV4HbHnqDsjnt
	 mPFXdZ4conQ8lS4bRZGnfwHQE90edNlDupZg1dI3dAnFEXnIcvwuqs5eKrBd7Ihq6kTvL
	 RQruzTjrZcgv1K2buss3DukDoJcQqb4t7oCQ3DpDOlgXoUO6XvWDwTVsNwmrWAJkWYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M30TKNMG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8lWbbLt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB8D606A329
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 09:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB8D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M30TKNMG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8lWbbLt
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cSG6508755
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 09:00:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ch+cuaCeteEL2VciOM5BpMqyyEcj3K7oVPH2OJiHtSM=; b=M30TKNMG7ki7sHq1
	W4r4VZC3Yd+ayL1Ji9CyJKu4+KM8I5a4OyFle4U0KmVsqjPMS1oH4+AZ1RjKNK+f
	tLU6U1zqiPQpDkAWK4AbHUT//nT34mWZTr/PbkET9YKY00a4NEnVvjPgrVsAS2MA
	aw2oZY3pTZM5vZcRsEQ2iVvgzSVSGnHTl08HtXl3k9gnGp89OLMYJfVQ31cp+mkv
	xM/jvnCgV3vKsEl3e3U5gwg08nKK36l1FOvguvcczsKW+BMo3cxGgGf24EQwjOl0
	BJj0bci5hIIsKTV+Jcd+nyE9YvnauGoHopO1PuhXyXuHZnu6bt7uq8ewu9FN9vb8
	dujUmA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2tqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 09:00:25 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05c68629cso5567275ad.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 01:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498024; x=1798102824; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ch+cuaCeteEL2VciOM5BpMqyyEcj3K7oVPH2OJiHtSM=;
        b=g8lWbbLtOgFvhPpVE/T3VEP9GarNyqXx5ujQdQbIxqK0Pg8yzetB1CoiUG2dsqytt8
         Gp5B+zPXOV97XT42JF6wQnGApOT0MjKYUg0RW/1o3KvzsGFh26Db/iLQc9B/6zYIc9h2
         9sH2RsJk3JKUSRQSH2UyRsvpvWb2CbTSVEpisrf5AJfR6TNAbCOCtTW1EdU0YJUdUQ1D
         Ze7Be+V1PvD8RgnLhebe4lj0+bqyeHeSjVwKpQZsI8Nk2ucThAObo5SodkU2TftAeZ2b
         E1r4zznfuN5aNvOlSfpIIrlPpL7FfN9YSJXR+npIbxgMk6f7TEhBk4aWuGml/fADBXYu
         W61g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498024; x=1798102824;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ch+cuaCeteEL2VciOM5BpMqyyEcj3K7oVPH2OJiHtSM=;
        b=aFjIMcqJ6saUMePssZfdohR5cvVWaPA+LknrtWZC5hNhfAnAq7hXgP1XKeVEvNyFDs
         zpyCVcyYQiK3o5Ovr9cmgBqPog1tsCYdVKkvwmvQuTU2qWUIpsEJ9oH0/dQWiMM+KACG
         kewP+bgGcPRq89O2QYsapv2sTLubK3HVfANNENk/NkC6Zlx5x6rxNjcSL4V39IPFY9px
         A/+L3euy6Faj6wWf/qNZ2j34dxtZ7JUDyd1MCeEBv/2n7/3OnswL1n5QifQG6xBzdwI6
         Vysj8Yd9Qb4wSbT+yGLjnGWIoYCAB2YQDqrmmY2+KB6f4PV1OpHHVLrsu0PAwjChuMY4
         AriQ==
X-Forwarded-Encrypted: i=1; AL+hErGA31waFRAWEhmnAf4ZhU0TDucdCvZmn6P0ggOag1CWbH+tDTg1UVxhbEcnYcfTgQ/mOKUhVgE6NtOq8T0DJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEovSsdsCKOSrVLp1vN3p7C0WCi2+X97C6kJqCkmqN84Mz529bK
	WU2Phw87aqn9bC0TOKbR1oq1+coN39aTRoAk7s0OJ+Y/aP6k4GxZbct0+4MU9wrSyNItGznuPPL
	cAfU0L8XwRWUMpERhy/+6M2qY+H25AbG+HNEUWngf4A22F2a0XGbe4SwVy+aFVeUzbtpYJQ==
X-Gm-Gg: AZFdTZeffNA0jsUnIQ38p8dpUpGw5FOMBApiiKsffpEXp3/1pbG2bhRUDx8aPFId/WF
	zjkXplFGlurAAh7Ee/y29XNDN/sNO2BL3yJVZglUzgQdRQu5Jv9UpqccRdrcclexGhyVqVKwRxC
	4LeU1VxYpgMaG3impJKGrcTh2EqrthXT99Uyt7McE4+kfVbKzMniVCsB8QVx9hzgRJgBeOenkHx
	v2/jlaKRCtj3kSfFhu2ScWyhEy7XZVTeTKvCk1nLGP0ZcSbwqju6nKqVh/dFGCAew0wClBi3uNN
	Nz83Da/aMXE0galKQatpTButcSchSU77p2FV0Bl4QACwkZigwEVUFy2Ya7oDUheuMpNXWPNnnpD
	xgZ+NwipxYBZrtCQm76/7DfhGpP73cfBaM5AgUqe+YAVxFPKRpiaQnwRvCwt+cc73/2zYyWfVFq
	D2kg7Gqi3/S+nSydA6+4RT1l8llvqUlpfqKIa/txGo6/eUWBehGIfCp6tnIA==
X-Received: by 2002:a17:903:1acb:b0:2f5:34d5:54f3 with SMTP id d9443c01a7336-2f548b6c24bmr12614555ad.16.1797498024204;
        Thu, 17 Dec 2026 01:00:24 -0800 (PST)
X-Received: by 2002:a17:903:1acb:b0:2f5:34d5:54f3 with SMTP id d9443c01a7336-2f548b6c24bmr12614215ad.16.1797498023716;
        Thu, 17 Dec 2026 01:00:23 -0800 (PST)
Received: from [10.133.33.117] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm70906315ad.57.2026.12.17.01.00.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:00:23 -0800 (PST)
Message-ID: <764b5578-e757-498d-8def-fe3106775573@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:00:19 +0800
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
Subject: Re: [PATCH ath-next v2] wifi: ath12k: Clear spawn state on power-up
 failure
To: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>,
        Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
References: <20261216-clear-spawn-state-v2-1-e09f6362a2f5@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216-clear-spawn-state-v2-1-e09f6362a2f5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: UQm2j03tCYkpQM6jcNFenmde0qwxSa-Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX2GPGmFouFkAA
 EqdZ4oQU/nM79SFsExNSSbod9H3q4toY3b14KVJxIbgHFWyRKV1gd7g+vtEawrlcOfGRMiPkryz
 RagVYFkebneG4fqk+Ye856uzM0WjFmFO+nRb1ierFjGEjlhrH5nRDrLjAVv9lfb+0yUkIFqeOhW
 GqJSq55YhmPRKhvGf1AlwcNOOxxf9QC7XLsrDtGs29SnNxelzCONmxbz7kop+C3AX4RdUcpdI6K
 8td8wuCSpYMfspRE0YxwDPJfq6LuLHcO4bIPbNm16iooJv/RpD3NfLsfP6h1Kq+H5plT2KFHbev
 B0ViVW7a4uGUG2dkfaz+sGyyNDtgeasDGyUKdYpt1OZSlHpUEAhne2CoIJZRkCNTY/WKvjri0f9
 jat0mVjWIyrXyu/WI++ztM1yT7dBmJEDjUyGTAzyqKVNxgI42q9htE/d53i/2WTJYjlD6OxWebG
 PKH9vHjbrGABuSbtQJw==
X-Proofpoint-GUID: UQm2j03tCYkpQM6jcNFenmde0qwxSa-Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfXyXo6kDlt+ak3
 pZUlHZ07qmswr7rWurMNM8sxlPuRZY/kFqBcUDbq9+IT4ndrOApgB+VTTOv9b43Nu0tr+RgmqYd
 Kx8/vOWhi1RpIlggx2gEFRnzYQBDDws=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23a4a9 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=cIcFNA1MTM_sE71HYkcA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035



On 12/16/2026 6:06 PM, Aaradhana Sahu wrote:
> The AHB power up sets spawn_state before waiting for the UserPD spawn and
> ready completions. If either wait times out, the firmware is released but
> spawn_state remains asserted.
> 
> This may prevent a new low to high transition when spawning the UserPD
> again.
> 
> Clear spawn_state on both timeout paths before releasing the
> firmware.
> 
> Tested-on: IPQ5332 hw1.0 AHB WLAN.WBE.1.6-01342-QCAHKSWPL_SILICONZ-1
> Tested-on: QCN6432 hw1.0 AHB WLAN.WBE.1.6-01342-QCAHKSWPL_SILICONZ-1
> 
> Fixes: c01d5cc9b9fe ("wifi: ath12k: Power up userPD")
> Signed-off-by: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
