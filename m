Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681587;
	b=bkU6oLGMlVzYawQSEGVKMyKZa6UPAtuVf+Mw9iEeCE6LIsHcn4tLuqkH9Q2VR7ayjCQy
	 wZ103lLO9pBo2OJmhX25fAcZtxoTZNT5cZ3NTVPt0qF8GBNgEZMarX/HxiihbUpDD85ge
	 o97C4o2qZRM9W3cVu9Jc3im99BNNyKtPbUTkeJALrmdUvwdySjmZnSBsPgnLYmoB4wVce
	 D3a2pDRO6tevkFgnVRJATtgInri9KkN7Kp3/57/6wZ3FoRd0cMwSyr302S1rQ0NdNfmPi
	 25NDwEj6sMubsv+O3BCKhu3nFy+sIXoaP0I+YGbnmP4C+AjefHP7kR4kZKKK8fbEr4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t+n61fUZmaiqAwBu3vbwPnZGwiu2L5tBQ9wnGRJm42g=;
	b=tDyLYrITv3TazNm89TmaX4xREtbphyTVZUgZJyNaWtR2Xs4QAaSC121guw35a40BCWjG
	 8e4b0P2S8kq9THFICDX5kfuGEeKC5Vl2FFQvRaMw36sHwjiqFq67rMLlTArt2b32rxGkU
	 S7mH8Ac3saPn6icufLMs5WV2LwdpE66f1u+UKBuz52pDVdNGPyCbpqEf83WorJKXT68gF
	 rH3B/VDqKgfYIAcXr+Z17B6tubXZszluyfJ7cdR6TvAYRR0FpZghtEKcegQxsOegpN2eh
	 a7UHNGDOHyRfTzTMx/J6euV/hQsJYQhS7g9O9WYJzpHdlD0x7bqF7QQTUuq6CPNocQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fceOQZe4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BdDBZa0l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0BD606A68A
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 22:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B0BD606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fceOQZe4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BdDBZa0l
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7LDuaF1515649
	for <linux-wireless@vger.kernel.org>; Mon, 7 Dec 2026 22:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t+n61fUZmaiqAwBu3vbwPnZGwiu2L5tBQ9wnGRJm42g=; b=fceOQZe4atYJJTaF
	2PGI85GsMxc1/AyhY5E4g1noNJJNLWzMkFdnDTQMqONFe5I9ach9vSJQFTYgg7VJ
	jBwmevvMcrt7TU8ZvwtEpmve1FWS1ra/VXhiJLnYKkf4WvOEx9ZtNoxlwcgbMywa
	MCti2FNT2iu2Bm+EVbwVpkX1/8V/dq0OTy5QNo+eDJ0pQaC3DY2QlUHDTPVTSiIa
	0z3KnggNoCJhnDnjVQcu4x0JtTfokO0g/OAfPwFhuhNGh1cR6b2GX4LCh7YWfx1H
	b5QDFqELh99RxzxJcdeggCbd2T2eeHN1CPwcf//mbXwUTzkfyX/Uv4OviV/7QS5X
	0KDndQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm865e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 22:13:05 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b587df8d13so138788c88.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 14:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796681581; x=1797286381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t+n61fUZmaiqAwBu3vbwPnZGwiu2L5tBQ9wnGRJm42g=;
        b=BdDBZa0lLH4eQ4Gqy3aCAidekA37CIpOn08haemWOhdNivY84+t30ysrI3FHZP4ZdX
         hfThpupS1iA1RJ+HEECkzRnQRsa8o2/N1BWYS/Kl3mJGa9tS4Q23SwGcNG4zsNIdz6p7
         vdWsmOesrzfOyRZX1NjZ8N/VvyKE943mdD0SKTMexjDbo8cdWHvqvwA3wQq1wLnmre6S
         CsO6sGQImd5y7HBw2rvZ18b7MK/ayLOnLK7yUYACV/rA1KxdHL+uF66/HLyQWZFwTxC+
         Q0N5fzBkVqAQLPIioDnoMOB+wqzu6TfT5qJ9ZZcn17ECz8xYXo4K0ONggQ17NGXwB/Rq
         7Enw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681581; x=1797286381;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+n61fUZmaiqAwBu3vbwPnZGwiu2L5tBQ9wnGRJm42g=;
        b=kvsQ1HzT0m1htfgDGjQ2hZNPUJneeVTqZsOenZuelMTyleWZrHpDnTmFFutxv5/oA4
         D11VCtQDq2PKf6f1LoQhnYe5ucqTaUfDKyns2kWni5ZqSUJaXT1yboQy+kxoH6hCKTLh
         hEnjiMVeWf5p8rt/5b4OeYw5q3qCrpaTFvL0HDKq3MoiJan9D1nJEKx0A6LCC2tMGCX2
         jhf2Rh5sTQbFdBh/b7ghZgqs8ccQ/Fnr1904VrxW9I9GnlzongNkijoxLj4x88UcaZvh
         kXICrAnxjGQ5YhUQyvhvfZVJ6hl3aD72cOkCaVhvOTwrl0CzPo7awjgSjK/ZGC1dBJgC
         kE3Q==
X-Gm-Message-State: APuU4Z8bkG6ZN+rkc3bgemw/aq1RRHI49phTgmSYDGXYsn/yDp3JNhZg
	4Kj3wGREzhztGE5MkjJnSwumoNWQQTqzvJHuhgAzlAlqztS1TExeMLV9Y+nzz9N4LT2KVtT9H4v
	Kplt4ertHSYJbywgoyitczMEs3e6KSSFNbTsYyodpm2pz7kKVGyuyfdT+rhBHCM9+nsn4hEPym1
	RJ9g==
X-Gm-Gg: AZFdTZeXN9f5k1wD8tb/zrIn+TmVFhr736U7fMETKYykxd6e63fD6um4pkaNBCSizwY
	obj8jNSPAkRZT7BBQ2alR6ABgYkNvimMD4QzdZLgVxg+8x7KI5G7KoL8klaORMQBzI/nWi82bcF
	Q7NNHL7OEnw1Te+sFznJWVkCy9utHjSmW0FRSwfeU2+RuLODb2i8mFimZYjEipdPT8RcggWIjeI
	Zakghv7inTvJvkMp/fKLg3200moyQnG1QcfRCLjaGypYmo45JfizhSex4t7/WZtbEmPO25uXrBA
	PHGd8DyJgUxyLwp2l661xKqPXqnpymss0Oke9SvvBhj2dp87IkAn/Pbvkgm29HhcpbazgPA3Aar
	4osD62rpf9eI+6g+bcBOUtjILV5pyf7xqGBjeCl6/vbM4SvvV55W75EYrI+9LEGHljRj6O8Gfap
	8ps8lDViziquhNlFBqaVDQYoBA3+c=
X-Received: by 2002:a05:7023:a56:20b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b5f37e1f04mr695617c88.3.1796681580601;
        Mon, 07 Dec 2026 14:13:00 -0800 (PST)
X-Received: by 2002:a05:7023:a56:20b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b5f37e1f04mr695601c88.3.1796681580002;
        Mon, 07 Dec 2026 14:13:00 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm44666068c88.0.2026.12.07.14.12.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:12:59 -0800 (PST)
Message-ID: <764dc4fd-fb64-4070-a071-32eae12b4f83@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:12:56 -0800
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
Subject: Re: [PATCH ath-next] wifi: ath12k: move arsta grouping from
 rhashtable to per-radio hashtable
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
References: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
 <692a240a-3995-47bc-8360-136610fb6a89@oss.qualcomm.com>
 <9d97e1c0-3f07-465d-8952-ee33b9aba7e4@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <9d97e1c0-3f07-465d-8952-ee33b9aba7e4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b172f71 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3Imy3Dl9QYImLAyM7pYA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfX8EYdT3PS0kW3
 OYQ2uDL6QphdqDS7yOfpcM6gBq4ZGTKLy5h/aEz/DvvG9CUQ4eMtIosM2XflEOS52cQCpxL7nvD
 TzixS6CiQsjGhmni5j2cN+5afkSZk3g=
X-Proofpoint-GUID: v_5VbWmKpFzIAbsgj0F1sQNYaOQEZYvs
X-Proofpoint-ORIG-GUID: v_5VbWmKpFzIAbsgj0F1sQNYaOQEZYvs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfX6aC/SBng1NmH
 3kRA2FVqqys9QXG/NDeJGUPIKs9GIJpLLDUCfZDxMdrDvI63q4Bkx6AsFFbsOTfD8gyT1O/Yrj7
 augUeg2JTTmMz5LtJXEm0t3bZibA2pDCmrqIa4bFIc8Hqjxi0jFetUWDJpUnlTaVimkDEHhSkNj
 E0D7sVxfInqKXvYAbvn4b0MRnZjLx+sYwu0sH3TdYkzyyOnVCf1zYKjVT29OCLocKLn4REWtWR+
 H8+V8kPwLf2m9u4etV3WG1qiP1txSIp2jwdALjzIA4i8uCPbjbXeHP3SpeAr8ffGr2x7i+QKV3c
 7d4VNSUWb51+5SJqeEczdHl+r5T4TV+zqt2B7PjI+rSuHyq19mBPfX0TmuPD7KKK8tuZmD0uqRa
 WYo8zqL2o8hbU27gjPWuYMi42f7ckpsj5P8M5ceGVj7S15VckWyARtG5v0ayyHTFt9EmKM9w+/N
 bBiGBe7ApkyoKfWTyOg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070078

On 11/2/2026 7:53 AM, Jeff Johnson wrote:
> On 11/1/2026 5:47 PM, Baochen Qiang wrote:
>> On 10/22/2026 1:33 AM, Maharaja Kennadyrajan wrote:
>>>  	if (ret) {
>>> -		ath12k_warn(ab, "Failed to add arsta: %pM to hash table, ret: %d",
>>> +		ath12k_warn(ab, "failed to add %pM to hash table %d\n",
>>
>> it is warning, so you can have colons before error code:
>>
>> "failed to add %pM to hash table: %d\n"
>>
>>
>> with that fixed:
>>
>> Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> 
> I'll clean this up in the pending branch, no need to respin
Finally in my pending branch, please check:
https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=2a44b92120076a8b50f566ab27818848393a1b4f

/jeff
