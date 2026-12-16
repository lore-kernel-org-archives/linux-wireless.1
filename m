Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416893;
	b=2u5ezDtuMcyGp/+1ung8NDi+BnL790dVwXuQCzeNCHS0An+KrGcRUuPyI80yH4fNyFIy
	 dXisSyVM4uuMxSNwYVkQQ9hxpU57IPV4lYjzlrL36kxVdyUKXCg3NkJmEGg83U09otbl7
	 5gFYwuvQpcJlHVYMQseb6Yk6XCco2BeyQ8nppruD9dBmiLq6dqHtifPnnoJ5hNJwdV7lT
	 3frsXyGMXZNp6gPSXccgt8sLxgN9Z6fJ9LTr780FjPU0/ZagT8mVS6uHYJ2H61tQcpRdv
	 MUpDIYibcHxr+ngs76XOJQ37ufkOxOwmsyKNFJK6C3CAy3uJSsbbQRmgEkyCX5ZWHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aqJeAJKxbNYcFBHOHeTEFfXHWDBHlanrvTvABRhQ2JY=;
	b=gRt7JixfzyQcTF283y/B5vH9iuFQtgH4UEppNyb8Zxnxys9YARgo6a9VrO1XgaNdVjaA
	 WdNFL0g2pmJBikySskYy/IABRk3Hx/uADR/a0B7hggl9eN46RmKZn1Rj9TvsQQ+mccIdb
	 kOKK2ZK/v9ByXDrKrb1nnWLJlQA8GdbCB66GfyA9bTGf5UYFH5BZruj+GV6PqP0K90eKK
	 uKS/tKSrXBf0gcPCoCUfwfm0kj+SJmfKPAo21Gk6B+Y882PPjJqOPlPXnXw/n9+mzgJ5w
	 GkRZOvAbzIQPD/t4bMfyTV9Ud4JrMyvL+D9buShwuUUQn0VBW3Vfl6cRZOEZiMrLXGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZqY5iJE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SnH5/7Wd";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E61606A327
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E61606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZqY5iJE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnH5/7Wd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BI4Y1559537
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:28:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aqJeAJKxbNYcFBHOHeTEFfXHWDBHlanrvTvABRhQ2JY=; b=KZqY5iJEm7rpLaSf
	+1oAr3mKR2xRkkc0hpFxnvf+ga7Q69BdgIbZWhouQFVqNRV5mOQq9h1J45a76RmD
	zakGdLUrWXNOrS5cP8dRbjBBjYFSvcJX/07ILHDA7h+diNAPuam1EGefFM7QTuP9
	rzoSyczqnICaDRuPgZNp6m+Lfe0xDYJNmHrtxkUi2ZfSsr2TahPmuzP4sK4OTODp
	iG0xVdL9no3Mk9BG2t4o4KgAM6LQdZb4fsCTNIDAzCIuA3TBq73pCR5wOaai78K2
	84rJ9L3vqcPCZz/SPyUgvbwJb211TQ9x3JfN5F2Orm4j1am6vy7mUzme/bSomgHM
	IzznBw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhx9r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:28:12 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso21429885ad.2
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416891; x=1798021691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aqJeAJKxbNYcFBHOHeTEFfXHWDBHlanrvTvABRhQ2JY=;
        b=SnH5/7Wdu0idqdoXFptPqyMMATe+PZNl4OpDUr8dlKuj3b3zI9S6irbOXNdCEeippx
         A0DUn7ekxj2D+Swxt0vccrqIZUPLA92v9Jk0yMY5kIc83E2Z34tzGMbSeRqYS4VPpGOW
         gsVRFRAc7YBuPNPheh/6hp8Q4p/Lp6ht65IBlgUJSDdI2A6x3wzA4eOk+GeCpjWtmez5
         SjQnuvJ0LXeeRJxR5kKR+Y6gqDvHBdysETgkNbyAYmSO4VoWtw3b6efJqPJ7HdqsLxYt
         kVRVfmls7B/7rX3tLUa4WVb08W16OcitSuZsN3D/KwTPScJqDMBiuBLnYhxEPfPLRnag
         LnDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416891; x=1798021691;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aqJeAJKxbNYcFBHOHeTEFfXHWDBHlanrvTvABRhQ2JY=;
        b=J5DejEBm2wUf/UWXipWpv1k2Sq4i++VilZerccTtf184u3F4ohCqxDTw7zCXC8EMSx
         N2DQxT4SQ2BOC+Ka2GpVi5GyTO+CpArtAcG/1s/fJ7/XXvTydoWW4wVnTGn50FkShuPn
         6RmHCYE1/nT71XssBYi8+Aj3L5zZvTr8CkZOB2jY4AvDN4DijWEbUgRRUFWaTS14Myux
         326VylRXIjUSwqRn6+dQiwCwUzb7vU9pZnp7mA1Qk1bzkdvGi4teDxlPAcWaYCmiJYef
         A2wMVHZoKVwvNFXTF/Sql61gPb0D1A7xvW0eddpJtc0s2c9DTG3NahI3Y4RUdOakpIuX
         Gjcw==
X-Forwarded-Encrypted: i=1; AL+hErE1F7Aq7eViqXRhTMmNp7SaZn0euLCL6JeJZP8/c6W/8ncgCVcVfAtCar6a64xJ0opNQOLZ6rWXzUf1f0HOPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTcMNIh7OklepmUTRRYVvAsfK/xtBKsUmIcnPTfHx+Ypumynzm
	AtLALcUo3yUYBUV6j+RaMBOxPXzr7I/LZZmp4ho6Ytue8HmrGyBcYWx9N8UVdrXf8grpvz5i/OJ
	w3KnFhxIXifT5js5rjeYMCoxVyU9Privr6YnMcty2wvguWxPXA7D2xg0dZbJR58eLqJx0g3muaA
	nMCA==
X-Gm-Gg: AZFdTZevOyU4h+Heilm/ZKy3Q3I1ip5230nKlnKEGhS35HPxTYWd4DEPkmGFtvX3dEP
	G4SEIvNGvRy7Jpi3uV88MGe5mUwbPJxEBnBt4v3EvaO2oOrzxw6Wjj1jpNp1Aa2t+GlGubXyW//
	wPfYZ5+XqV5012cK+mBssUaeEPJTMnoO8rtnQ5zswqtk9qAp9oWN25wJZhxDR4vQ0cY+aG24A4c
	MothWGKz4BadWulc1CfAv1/Vx3slm0FtsruNYyo9/0mbp6usYpdCfGG8MOwuRExTs1WmGp5vqdh
	1Xae9hj2Zd3VWn4sX1+zVPZJyde52cLthpeK6jNJ52TO6VTjeMWddRmvHMLFsSmOvdUJaNjaOeT
	MbyvGvgtzyVCqQKaCG7cKYC/i8YlGZ40hQkRxPaBtFgWv79Eu+ecwBEOoiz/gAdUPSK3+scsUgq
	Ud3RVFpgiVrVwGSCE7X/wkaI8JM/Iq2Hmp
X-Received: by 2002:a17:90b:574d:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b946022585mr2619898a91.18.1797416891317;
        Wed, 16 Dec 2026 02:28:11 -0800 (PST)
X-Received: by 2002:a17:90b:574d:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b946022585mr2619883a91.18.1797416890836;
        Wed, 16 Dec 2026 02:28:10 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm9500896a91.10.2026.12.16.02.28.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:28:10 -0800 (PST)
Message-ID: <f51e5ca8-9ea7-4da0-a8ec-a6179dce99ad@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:58:06 +0530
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
        Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
References: <20261216-clear-spawn-state-v2-1-e09f6362a2f5@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261216-clear-spawn-state-v2-1-e09f6362a2f5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Rx7yRAvo834XVyEBQT9fqe-9igsktZe-
X-Proofpoint-ORIG-GUID: Rx7yRAvo834XVyEBQT9fqe-9igsktZe-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX4M4SfknLW4pt
 dkQpQvlLes/u2+fywTfrk2wu/n4KN8+dumRW6xNsyKYs0S3WEO3yZLr9PdW2PmdT4+ILSYrQ6dd
 K/Gil28hviF/j7I6au3/8sY1MatSt04=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX1t8xXPoYO6k5
 tJ7S3mNGOaXEkJX3kBXJkaQ6MPy8XD+KWU0wHCxJrFReXcqXq7DdYxCS8fuZXDEh6k/ga6Oukps
 T+fREWZVysXjnB6/gwoRddAhK3NBjMNIF0aVmdM1ROVcCkCgo52x7jKPn9It83Aio8Hl8X7MqOy
 Qh997lzGZLF1XdaIjZ4T8rnbVifxpgHhreiyNZ0FYl1sCPKLLi3N249hBV9oIJ3aPvU9jGpfALW
 DtCROqzIS9RYRUPlnogRTNlTENQW03ojwBGoj5eTv6EsEqVofQ/69JZEhZ0rhSaFk2r7uP7tEjQ
 h9H9anOAvdcK5VZBZnUUEX+IVdWQh15FBJcblwy5ocs2p0qH7XYt2pbKgBcGgr5eSxOjqdLroNO
 8APY9gKhH5/es7eNygnBfLHEd9h/flX1LJqzjOXqNpExxXuS7ei8RCtOoz0BfaOnkzOemLvpmSs
 4W2IR3vWkNUuaAmSyog==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2267bc cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=cIcFNA1MTM_sE71HYkcA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160041



On 16-12-2026 15:36, Aaradhana Sahu wrote:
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

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

