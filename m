Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708315;
	b=lixn1pr7Yo7yx7eRs1uytI76IPr3pF7dC7nr1q21Q0819AR5sFFysbPnWq9y/EjvNPdE
	 cWhFdpQn3V8K62XoXhGWSq1asas3FGY/NGRBN8E+RYfLFOnBoYrl0NkXiWzrcDYlHlMyJ
	 aStiulMZkedz9uYS2RfXL9syhAssd5C2Rq0dFPurF2b9SNl7rfNy4oqW/my7Okdxhsyd6
	 nL0LjmxShmTbdk9tIFHCaGDOyJyy+SM9hiYVzrZ0g6kQ2VyTmTgYgVnvVrIlQoNIIwlfR
	 AZsJ3wMjjuy/jn4awPj0BZcxNpyRfMj7f3Gms1wmIrzkU8+PV3SJg1FTHfV7AnP75Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=;
	b=Ks6OFDzzNNc1btaW2pNnf3PaWGDcWnc9H9wjTJKogg4C/1szlRpgjHMkkpp/8jqR95gy
	 ksTT8ZgeIpKvKUDTfZ2tPdEuZ75dHFIgQoIdMd54iRekzWQxm3lSHEdtI0mu8iu4DHSBC
	 Ms05mHLs05cYgMZ3K/RMG8KbZu+3/GTkNruuEREEKUawCw0iIiDU4+hODBwoeWGYWMMep
	 4O950tpj6zUBDfxMBCiQjTNgxt/mseHSbkhHtX7IqZp6fuWdxjN7M0gBUdFTFtXQP9XTu
	 9xrnVEtRtoFl4HU0f0ZwwVbdxZO8mp2ZkHLRK+DJzoEV12r/SJFsdrFmunz5PzRndug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSSWdCxp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eXtx7FGh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50482606A32F
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 05:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50482606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSSWdCxp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eXtx7FGh
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDK3T4098326
	for <linux-wireless@vger.kernel.org>; Tue, 8 Dec 2026 05:38:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=; b=NSSWdCxpUvgKqqb4
	nySwbJtL685lKU//pbhGTOn+6epg2OtNwqdEz294ZBrmeb4206PIAOkz4bGf1Yp9
	/2/VKop57RwxoWtLPMluwooYT8cGKVcB35eiev9LJLkSZi53DOyweeqnocUbYVxc
	QDcf2pXUrqCjkfLDP2wotilx3+Qsfy4HX0QO4neBImW6EuhOZATWjHKrz9ts3Pd1
	zq24Po5GD04OXiY+x/wBLtdRg6J7buhyy7eH5oVHvFylp8PauAcO3wODZrvpfQrJ
	24CWmHp2Pc+Pd59FlPWLFBa/iqg4/AQjznnVxAvpiDgIn1F6DB1TREI52oUJuXKB
	Y894lw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fheqh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 05:38:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so35827025ad.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 21:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796708314; x=1797313114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=;
        b=eXtx7FGhe6utmNmGhit1y1d1uAY+5ipnSG+IgzTrGZplovAY4hFmXnx62dHruPUczg
         Lg6kFJvJrKXnUSZxyX+coRWwKmRAr//k7rJ9bEs8HcaHKDi8pDOLuMnuVH/VCfW+jAYT
         qJ2zdX2NPseLGo71/T4N2FO4c8r0SqDL0hI/wMINIJIMuGXOk+lXJKhruBhv9iUCifr+
         NZqvSFcJML9Hmdi4JcxprLZDVE2B1cVHAB8ArhwxWzareIRO5YVpRhuHT17Ow/fY+Ymo
         LP7Mx4C4FV103DUOP/VO5VsQ/tRxIwAHt1Rr/CkliAKQJm83UZad4lRJWUfX5U1veGxA
         /bkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708314; x=1797313114;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=;
        b=YsJmA7VKaEElJ22iJR+PP3Zbrb3mfuXRlRKvp9liSHECM4S5eN0GbncUQZiAtPu/4u
         rsOL5JiITD5hAnLGoDRU/yFczd/djLK2zNdHgAeoj61ROj83if6SKy5y5PDfTdmK7Esz
         AoR2z1Lo6nFT4tKKa8LIA7zmFoA5XHtrHxKRqxmvnlfHhAwZouDjqRutXlK+kYEfRhcj
         da5pw1haxw01a0gtI9nojh4JmaqcM8410RODa1BZjueiPIIlaK4rWbXlr0PVjz8L4g9o
         HK5Gr9Y2Hw3gbihgxBBwM8ZyZ6YM+qf4Uxu24dVpEFcHjCH7aTauyRpNcGTJNqGlr5xw
         mKwA==
X-Forwarded-Encrypted: i=1; AL+hErHNVeX9zUjZU3w7apRWwYS0DNecOSRhobL2PxLN61u5YD7tfRjbXWtzIndTrgGrr/aoYwAlQUfpdO6mxo9L3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uED4EPAh1jsVUhLDY3gXO8p3sfPRnO6NF8v9BJm3/svIy/ceC4Y
	ORf3AAgzhOtVrvNMVcUezevsrtYa6ldYtQilnu3ayx6/Ch+qtcmpGqWvkQLxY7e+d6pHLTFPcj7
	OD83NVxaZ/wIiA4xZ+CUsa2qOYn8m4GgIhqRZwt5Boly0dqxNg+4BQhFM1y+7kVAUb7gCkw==
X-Gm-Gg: AZFdTZflWdR/OTksn9LMYcZgfB3paE/OCWhLnCMQF+rZHOtxoBP0OU+qkp3Xk0uMvVN
	UvTgzdYso2ELpVp48Iozz514Fi4E7rpiTS7wdEFQakMw6NUs3B6kRpeyM5BnL/5+hC9vNwirgFS
	AnHuRt1NP+40k95jtNDmf4SwF05nmftpJAS9vPfg9EB17W3yNwSxSb3IKjzL7O27LyfFnJ7ij+D
	KxnTkPfsErzUGGJ7/jDPgkWx+uF9MKOS6gId8+Mr80KxWQMT1Kk7ulN//xgdm4rNMycwbSnXRtk
	r7vJXkWzl5gxZPBi4RM8nwA7MQQhXX3FZLZaZ8m8DmyTmlMefmn+P2aU/Wdrj2GwTPq1V9rprix
	do4xrE9bLHZ7GQImxBlbpMZFjbjBYrWfxklxUuomlo/tEETLOPC0EYprDHDce8LhTHFIEHTAIxN
	FPW/RNBpNF3Fd4/8F6UCutLXrXSLNNm0ycWNFW4LOKqQ4=
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr12488509a91.17.1796708313976;
        Mon, 07 Dec 2026 21:38:33 -0800 (PST)
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr12488503a91.17.1796708313549;
        Mon, 07 Dec 2026 21:38:33 -0800 (PST)
Received: from [10.133.33.83] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e1730sm6390474a12.23.2026.12.07.21.38.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:38:33 -0800 (PST)
Message-ID: <de57976b-0c02-42d9-8c38-54f20d1f2ef1@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:38:26 +0800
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
Subject: Re: [PATCH 3/3] wifi: ath11k: add KUnit tests for crash recovery and
 TX status allocation
To: Yunseong Kim <yunseong.kim@est.tech>, Jeff Johnson <jjohnson@kernel.org>,
        Muhammad Usama Anjum <usama.anjum@arm.com>,
        Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
        Karthikeyan Periyasamy <quic_periyasa@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Shashidhar Lakkavalli <slakkavalli@datto.com>,
        Kalle Valo <kvalo@kernel.org>
Cc: Jeroen Trappers <jeroen.trappers@gmail.com>,
        mike Seo <mikeseohyungjin@gmail.com>, 1152007@bugs.debian.org,
        stable@vger.kernel.org, Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
        John Crispin <john@phrozen.org>,
        Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261102-ath11k-oom-v1-0-f3c391bd63f3@est.tech>
 <20261102-ath11k-oom-v1-3-f3c391bd63f3@est.tech>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261102-ath11k-oom-v1-3-f3c391bd63f3@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mInz8MmKZRwF7UOBoMkhXK2UXNezc9l9
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b1797da cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=ujTAPUWZACl3Cdm2ZhMA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX+pt814GSAMXY
 KPL1SbU7OaTtbtzogXRqsC38wQ5aQbsG2twgZWtGUhCcUj6ekgP7nJMX8w3YuxO4J5Ikaf9g8jy
 gNu7BDym0oK0/9l74ATbqxfAF069jl8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX9r572XBij/YJ
 XIRllQofif7Ch/wnm6EUR4EYOmUiqEYHx88OVPmwrtNCExgGPIsP9/GKNk65dyEZ2IJKNKp9uSz
 KxhZ+bYInqm+KZ3frX3GYavwgFSDYbVwi3YgdUyQOd2osRtXjX9eCmW7i0anbRXkGO8IFDqKny+
 ZFup9w3bU6POY8jTra/DK9QFpdtgKFuEBqzCVppCjTaREpzBe3xIT0/jXIQxVF7T0bI63PhZDvZ
 PvjazhgAx7aPYgx/f7NAzD2UDgJIhBC9PRNNhJJpp/tMhzgLvp434M5nRJZyF0l7JK/VTnQrLs1
 pDUA8M1FPDtObRxR0JbaOzFNdRO+9UUtEZBrPIJuKG4QaQs/ch95w+kSW+gWVWmSTXVPkBuQlCj
 6CQ9uAM1TrYg6ILUmtEgMR4uGmDvdUE+Eq7IoKeVPQu/2PtHNKxqNSdvYC/hDe8TwnsGe6a5RIo
 7Ni9s3h+m5LFizSD8Eg==
X-Proofpoint-ORIG-GUID: mInz8MmKZRwF7UOBoMkhXK2UXNezc9l9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080022



On 11/2/2026 7:59 PM, Yunseong Kim wrote:
> Add hardware-independent KUnit tests covering the ath11k recovery flow,
> TX status buffer allocation, error handling, and subsequent traffic
> rejection.
> 
> The test suite exercises production driver code without hardware emulation
> by stubbing firmware exchange and injecting deterministic allocation
> failures. It verifies:
> - ath11k_test_recovery_success: normal recovery flow through
>   ath11k_core_reconfigure_on_crash().
> - ath11k_test_recovery_tx_status_alloc_fail: deterministic failure
>   injection in ath11k_dp_alloc(), verifying that recovery returns -ENOMEM,
>   sets ATH11K_FLAG_CRASH_FLUSH, and leaves HAL SRNG memory allocated.
> - ath11k_test_recovery_subsequent_send_prevented: verifies that after a
>   recovery failure, subsequent attempts to transmit via ath11k_ce_send()
>   are rejected with -ESHUTDOWN without accessing hardware rings.
> - ath11k_test_recovery_resource_cleanup_and_teardown: verifies that
>   resources (IDR, tx_status) are cleanly unwound and full driver teardown
>   succeeds without double-free.
> - ath11k_test_dp_tx_status_kvmalloc: validates kvmalloc allocation and
>   kvfree teardown lifecycle.

Hmm, not really sure whether we should introduce KUnit test into ath11k. Even it makes
sense, we should not include this new feature in this BUGFIX series.
