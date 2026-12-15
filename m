Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365348;
	b=JOz43FWi6OhwVu9fLC8Q+pllCtiilbish23ggnuxXP22rUa2zUMOUMx3bWws9uLGnijf
	 g43G6Ug43ESzicKf5auD6fA3x6PRpYPmwD3p66AeK8h7k+czd6pNfJQL+tdJTHm6ZIlBN
	 tNavTdYOCQcDMLZasz7GKRdu+0R8X5hwEJpiuNgnnSepzC8Nmryam6Q3qvNW7I47lAnkm
	 Tpqjo10+f4faWXaB1OvnwScX5t8Ips8iRbPt7tBiqoHcTUacLPuzuyEbBTJhPXuc1RW6i
	 4qQYcxT7eJmtNyVPoCX2Km3ONouDJknpBft9JlbZOck6k7GavIL337yqnOGotYmvM7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=;
	b=SHbcH7sOQHuN2/M2Dv0iJs765Ds1hZrd0xVAIufsl7Vw5wRfGVeTL3GE0GxiaLvtkXsq
	 kQ0kGVHOFrG9v5dlqPfdrYqDc5YPwwwIm0FxtF4zp9fSOSiPYOqFK/FclB7vt5rAefgIt
	 hAOjKmxYuVcKNWN6vaL51GLrkO5iZ0OxTQa8TCiBnJXJrDZk7CzLYIeW97c8ZTSg3asgS
	 ECwFCz7E41TwHwkdZlpNDYxpoGZ0XklucZWWZbnyQslGgJ5pl+F0T/T1jm02olLRmcMn4
	 Iq1slJIbUyebBudnN0Iw91LzoougG274dE8g5SaV6OY1TXfYjXO0Ucogc2rhTi7Utgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PKW82eDd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bEYnx1cl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75380606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75380606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PKW82eDd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bEYnx1cl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFJM2hM158344
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:09:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=; b=PKW82eDd8oC+rgkC
	l3YV8GcK67b728z5KOKUjDRu9A3eS9//3LV5cZPabXDsoYSYqlXMD297KCHlMP/V
	FG/vfZ924tn/3n0XipN60420vtBH63EpZVDbRV5FlxzMv9nVS4gGmDRaI+MoWUoH
	oCyn+DUtsIexQizLRxl6l9usa3nsVBnJk/pZKv5dvzBAKLvqak5vA7rPLTUEsAkW
	tq30B924eXFHnm2y8gRi6m1c/6fJltWChNux2qKa5grtdoE/wHEFy7emWUDS/dc3
	mFkgihAko0nu0lPaAP1V4alMrxxG92E9R+rKNykI3WTtd2ux5vzeUlgdV/hq8zke
	uPqbcQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn505fq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:09:07 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso1696456eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797365347; x=1797970147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=;
        b=bEYnx1clIT93j0na2XCeiySEQ8uuoFTvAkDnvWcIOIqBGgZIWtaUakcERw5HEXkRq6
         wDPLlmYmobccMQ0iU4EWwq4aNHglF3A0PjCOKAtBxH3mqhD77pQTC+ElDimRPbHSVSyv
         HhIYynCB3k0w6BdiLV5eq7uqHklUKEAYeCFn72wVmFj6W4/C9x/hy8Fc6n4gZ9TaTEYe
         yruvvEfTe0U4c1Aswp3jYgW+AjCgbX2gs6FVoJxmsSGv48t48DeRIT8SjL7RL0qYeWiV
         c+JN0/fiEJi3WnHvYJuy3IJ92yu9bhS08mzLNpK5p63io6AcWTtqIU2jST4A+mfdixWI
         IvZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365347; x=1797970147;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=;
        b=V4d88kTh8ScfrYU7MljJbEsDKL0n4FraoCPhPiwyvMD250NuZcasV9KzvoZBo9+k1O
         ORoFKy7NC4py2s2ao5QNc/ik54V0BnryTynu/EO99puGtvsRGEhPXcKdM8CFMD3Wb+1d
         ar9X3pa246k6jMXEsr5bRZG/L+KdQGm2ACyrt/N49utUdY7tE7J9JTe5QPZ3eF701nyt
         hQMhEGDsul761y7TVcv5E2fS1HRsUmG6xhJJOu0JzcUlKG2jr6ps4/hgSZCqukROEW7B
         HYrMAD2DODoaNsS2dZtiLuQ6MFzMk79erk/SUfAX8M8ykckY+4zazzg1qNMa7UXcVg0S
         OU7g==
X-Forwarded-Encrypted: i=1; AL+hErH1vcZ109TlE8E6Cm2j9t3IYLk1YrOs/LAu9+Qav0SJ8kNgF3uK6rpcxRUbSF+4BENNtYzavvRPiH2LM/v0hA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeMI3fm4oPWKI9LMepECMxq4m4s9I37zOQNcEvYTR7goM+GWGJ
	FQ4pwjS9YTTxUqxCiws+KWcT3gJI1+qCYK24zAruGdY7DMx8REH46y30/N0XhT5RVxg3rXVkRSS
	HFy7txDt00/P6u7DPFG22+0XfogcNMjU+ls9k3uc2QJ3R85Aiu+jBvalv0melRzgLyL3E1A==
X-Gm-Gg: AZFdTZdiesI57MpN7RnHvddj9y9Wmn02JWYDfic15PCXYGaUR185APaIv66xp6nVz4p
	30beWrWpTgw6tNAfzCa0n0L/klQHEglvyPLnhZ5bBRqyDxNzrV4n41+Z3aWc+foRs/OurAgtsY/
	NosZgRXBf4RhTYWBn0BqP78DZYRiRoCD3ShxrG3OldciAYhqi+6u+dHj0+VUk2fNXfAHnfMtgSR
	91DbugriryoLQKXrry5i+/3PZX6uxzcU7ie4Ruuaiht30RkOy7BhCSyL1+5fcNdktBpJYOVVecM
	FWcpY9iY+X6p9H3+fllS0mFGNKJBrp7zjDmZB97pcMz5CtZwG5D8jocDfZxa6dTdl41z40M9e2p
	TxhVPm2nq0LHPEgaDitRvRXg+bN1U+ZgbB42cm4pTMiWQNZWZvgeTWa7vRkzYoSvARRDFWrdqB9
	rKXjgqVE969CSK0cbVdElG8BFbIOHzklfPffAuDQs=
X-Received: by 2002:a05:7023:a47:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b85baca1damr585816c88.3.1797365346919;
        Tue, 15 Dec 2026 12:09:06 -0800 (PST)
X-Received: by 2002:a05:7023:a47:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b85baca1damr585764c88.3.1797365346010;
        Tue, 15 Dec 2026 12:09:06 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm5800124c88.9.2026.12.15.12.09.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:09:05 -0800 (PST)
Message-ID: <8f0bf97d-0f16-417d-8cca-0241c4fb608d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:09:04 -0800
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
Subject: Re: [PATCH 1/2] wifi: ath11k: validate regulatory rule counts and
 buffer length in v1 event
Content-Language: en-US
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
 <20261209192758.65749-2-hujt25@mail2.sysu.edu.cn>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261209192758.65749-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 3xNHpdE0XzixUtCpIqIdurF97NpdCohB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX9XxGNACmJ9Rm
 H3LS3eAWltzDldk1EJC+ZpSLkYSpj5NMWh+dG3KrCJSkW6XcPoDiqHlBd+KXXNlm7kzBltTAdtE
 0ApJNPuyByromDZBHcfl1eTLYMSF8oI=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b219e63 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=4TAGs_jsc5eInsCEe14A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX0CJK90VztWdQ
 RqgDLUQ+0ti5aU6tzleSh1Z37UzQdnDMR6qCqsmAszc2ZVGSZ0LwHycp1rJ9/YsycBwZYVEPnL5
 NrY77LCMe7UK4GhdDIOHrqPhFfFnU99h6E1xqb+DsIG0Yhnhz5KC1bkZOln5N4qCjyQ6rt7jgFC
 US9Y9af6M2uqG6sn5BsoOQB249jnl3PqeJIAW6ONK5AgvGxqWHoH7xvjn9F3riKW2X7b3JFtm1m
 Q7wwjMvb2EZxZCUP+qs0ValOrG//CFZ9wDJ40i4KtfbCyQR/dAuBrMsQR1A4Zn9TMZRHjSFUSGA
 ZXOWkHmeonWoIpvuRM0cdbJbAIHXj3ArPXJIQmcYy7Z+xA8BwI+6X9gOxKMBgAZFfcHcRMcU8vn
 cVzs8S/vxRGr6BvLItqona6cF3fJE04bMjIMsIydxyTej2WeXxRlMa+pHdjL3dZ3i1BNepxc+BU
 QFAJCj1eFrsNqNPxuzg==
X-Proofpoint-ORIG-GUID: 3xNHpdE0XzixUtCpIqIdurF97NpdCohB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150080

On 12/9/2026 11:27 AM, Juntao Hu wrote:
> ath11k_pull_reg_chan_list_update_ev() reads num_2ghz_reg_rules and
> num_5ghz_reg_rules from the firmware WMI_REG_CHAN_LIST_CC_EVENTID header
> and passes them directly to create_reg_rules_from_wmi() without validating
> against MAX_REG_RULES (unlike ath11k_pull_reg_chan_list_ext_update_ev())
> or verifying that the trailing regulatory rule array fits inside the
> received skb.
> 
> If firmware supplies rule counts larger than MAX_REG_RULES or larger than
> the remaining skb payload, create_reg_rules_from_wmi() reads past the end
> of the WMI event buffer in softirq context, triggering a KASAN
> slab-use-after-free / out-of-bounds read. Additionally, adding two
> unchecked u32 counts before validation can overflow 32-bit arithmetic.
> 
> Validate num_2ghz_reg_rules and num_5ghz_reg_rules against MAX_REG_RULES
> before summing them, and verify that the skb contains enough trailing
> bytes for the header, array TLV header, and all declared regulatory rules.
> 
> Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
> Cc: stable@vger.kernel.org

neither of these tags are appropriate.
we trust signed firmware.
any host change to harden the interface with trusted firmware is just a
cleanup, not a stability issue.

dropping all your changes in this series
Resubmit as a standard cleanup if you wish

/jeff

