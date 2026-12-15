Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324018;
	b=FWUG0j99iQ8LAfGm4LGOw8r9y/eAfaauwgRWtF07Lp1t/pRtIyWZmcIGAr+UTzPl0EXY
	 VHOuguRll294nebt00skVjypvL4YbG04/Un3vUUBOw6C8EDJ2mjE8ItAaMjO5/XfUa5XO
	 sLGWiFb7Ac0JO1TvSyl63WnD3ENZyWuX6b2Vx8c5gB5ruLG785E6TiLWJj9GA9DLf50yQ
	 b1zTg5YaqqgXM9bhASaSyfVnmvOd9ia/ItdfbeJ4YPRAUEX+OVB9bOGgoYBQgPKz4aIOs
	 dyNBQhAITBzhbaWF8hBJUuKksCaRc6wsBE4UANgIwZWo4otkFX7OkQBXLeoKxzs99kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p7i8tRh34G8LX/HS0DDUSRtCf6rc+lSdO12bqoIam/A=;
	b=HTUGXxqQ0vfDIbV3Wv7YCRRXDAlKlybqV4nVG7wej8urBjj33m6HHjTzSWTR116T2jrK
	 Z6aMQP3WoihTZqpTMzeDBCBkml1W4MTdEXWN9qKF234kIbtKcsU3Sbr1mBcDQRiF9SbZJ
	 dzlQFvEaMYHtc+J6mafrupmRM6/wntpGxWW65y6LvTksfCY7ahwhY8T+PGGnnLWJ4YlwF
	 tajVFohCwQ4QD1s4TlKagbiEYFliLzu5q5imh+KoGUslUMFovv5zyimiTl4h8zpPFIFtc
	 PYnSjBEHvhv3k84dSoQPcZqZNVAr2kNZ5d7ik68V25fRRuh3avJ1jEIZhJe7X+QfIeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A4ZYwBpW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VBcNS4Yk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76271606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 08:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76271606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A4ZYwBpW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VBcNS4Yk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GvWE2933542
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 08:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p7i8tRh34G8LX/HS0DDUSRtCf6rc+lSdO12bqoIam/A=; b=A4ZYwBpW/GMdfI3U
	Q+inpWxB1w+qOAvmqYtMdDtRBsmU9im8vNg52L0Lo8hmIX3T4WfWdAqdhicoi79b
	LuWqR2xrG4bObIqNKXNQx8gG3m9CLExsgrX5yMhrJxBkCmBIoCYpk9iyHhfWZsDE
	8sGQoTZK9/qlHcooPSX++yHlSIz/BCcTH/jW9kwVvm1XsGpWTzDpzWobjClO5XI6
	pG43TuIOUohOl4e9I23vMSEHrvx9ijuyfgO4Hg+2B9FEbfEJ8Ai8h5RqmTRnAb5K
	Q0z3Ia8dDZj1eyxvyCheX2B6eRPlzz5YQJ4yH8OiMzi5ip72AVZTwUcwC38HRm+b
	JTbbjQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd5154j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 08:40:16 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so666636a91.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 00:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324015; x=1797928815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7i8tRh34G8LX/HS0DDUSRtCf6rc+lSdO12bqoIam/A=;
        b=VBcNS4Yknl8qtQKEBfSaxymvtYLq7VwLsJKbT4lvp+ijX4lLepTkVQQOUJccrYMpQE
         mBNqcxsFq8m8fzyb+jQ/DMI5ZX7zQh3nCWhAYo9vxFxeOT8bZyxxM8Omv+oXDi+QoYGN
         HwhJBrciMMB89FiZ65XuejlFAv+BkSCb/niw8EzpkT9PdErPO4POyeS66mW8k6+AEand
         N0couTlbsa9Fdp4QpQC19O+uCTRRH2NHY+fxNR7d6tcl5o+Dph0u3s28cbvaCxlso9ec
         ZpwOvWAfMsR7sX32TTJuCaFl2h8WrNraoS8sr6H4v/A/4aQXXfSheXWY8ngI4Rd0XvP3
         MLsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324015; x=1797928815;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7i8tRh34G8LX/HS0DDUSRtCf6rc+lSdO12bqoIam/A=;
        b=Myae00pa0m0jTQWa15i/pK17GBejzzZ/JLo5JUOb7gg5XJmwG5PNsrsdwkuaRuyj91
         0VZAUeaj/aB6FO1HTG5eJK4ABrYT7lMseyv9zzLQine2F6qyO6+sVl80LHU3CNJ4CFss
         qJZg1MhNKF/uDBSJizrlQePvbKOkHEAS03nhqZbz8HiM/VVu/4vsFU+K8w858++5OO2n
         cVkmxIvAiZXWXqVasPmE/+52MuJMxDwSUmZNebnMzbH8JBSdbZ3lkmHPiMCgu5tFkFoY
         gbotIiiGv7lgffKg7J/s3GR0uD34CNzEukC9CXObu2NIMG1pBD0LuR9grcRYUsaf0ELJ
         XpcQ==
X-Gm-Message-State: AB4q+uEG+pTdNCenNU0VCmWeBadI52x2sNFsCpJQLAdLFMDFN5gRaQ2H
	YiTEN/eBnG62fhdAsb03RUEjOw74WBf4TMslptSeT4hpCPsoT9H9hbPY2D/T/C0caP2DWHSQgKA
	tKhlX2TlXGsakIcpG6fmPT9xhkBuASDhOqs770sz1c30FbUWf8u4BmNvEPKXfVECzWPmsWUxBo6
	5Kwg==
X-Gm-Gg: AZFdTZczinNUeDggm1Hd80pQXGInxnk9I5LYuWKlGYk1tjubHZk81EkO8NK2TpLpP2a
	CwxjUC1SQAnWqujvn9NaJPuoO8/X03k2n2lTN34voqBL89zotmiulHG5OkHbzUCmL/cAVtuB1VX
	sHbzqKeTMrDMyUjtYKxDmTLzWqG0AQnfO4VUF0a0R8yzOHMASKrD9H28VngIHeEK9uNVtmgUM2X
	EN3icCJUdRtb+WwAyugKqbOMN3aUzmAzWSPcmj+ukmdj//LDT7UBhL3UzKGgJk1aKhIzpWc5wEH
	Jro/OTUv7FiumFFqBEq/O+ZHykwee7gkH2/k6o1beTWP2rustsJBNVv2VYMAimOKZ7+0M2iYLcb
	uwXfpPsRQjb+26GmSmA2FiDawwT0ifdogbKQe84HKw1g7f2Scm16tP74TckaA4uI0ROs/CXoE5o
	vf3aIUj33JyiKtUuCftJTOD1vEL+shkt3l
X-Received: by 2002:a17:90b:2cc3:b0:3b7:e55d:a1a5 with SMTP id 98e67ed59e1d1-3b8e9ff452emr7761474a91.29.1797324015294;
        Tue, 15 Dec 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a17:90b:2cc3:b0:3b7:e55d:a1a5 with SMTP id 98e67ed59e1d1-3b8e9ff452emr7761456a91.29.1797324014805;
        Tue, 15 Dec 2026 00:40:14 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm2635172a91.2.2026.12.15.00.40.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:40:14 -0800 (PST)
Message-ID: <2cca6be5-9584-47e5-a938-22dcc2443424@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:10:11 +0530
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
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid unnecessary reference of hw
 object from ath12k radio object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20fcf0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=6tD5pRgg3ilNykwOf-UA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXxuKVjMOcFxGT
 ynFTStI6HvmR47rn0AL59HVS//56YpNEX7Npef4BUYboO/4dyFlTxE0MoIpqJWRfGtPqqZ7lXHa
 QLYc1Y6Gq7jfWNeFEvdDmZGSlydEh2sOGGGtLUIpa/t0zJ4KspgvR245pb4W5q2SzC6/k/LSKQ3
 pb5Dz6eeRYHgMr6rlViinTTQzIie+6YcZLwLJrs4/Iid8+1sp/HMZqjbpMFjiFmtTAOaWrGUza5
 8Ae3GaioZ9ZYoo8amOY4ed+R/UViB4Hs3aW91qPGFKgUFPZaWM1uI20vt+siIaiTWu3yR7R9hxh
 WVB7/8My9jI7D4Isg61hnFEVQFWdBOlRccaXUviNu13QJHjSVItZUXZlvK+HFNnNMQTBoXwHv0w
 +qQJTG7ycAWVfxHEhNGf6pm/nHSYE4f3apAHDBRaivSiAF2um3H3OeTg1Y59immh8dz8yuBL2K8
 KP7kTynzxlBj91KQE/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX8DkxtDZxW3Tj
 XGw2FnRtFAjZ6HOaMQR8Mw2MShsBfkCm80/pyEE/n2nWuE6f0h5yjU0fDtXHbeQta3YuIuPnV1o
 SkN/5q5ruhvRQPOr/P2bu78IIjJFiAw=
X-Proofpoint-ORIG-GUID: ABXFWDRZBAQBH6PCqbWkDfzCidMZxQpV
X-Proofpoint-GUID: ABXFWDRZBAQBH6PCqbWkDfzCidMZxQpV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034



On 12-12-2026 08:05, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed through the ath12k
> radio object (ar). Avoid this unnecessary access, as hw is already
> available in this function.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

