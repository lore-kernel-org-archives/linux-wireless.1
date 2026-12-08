Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708469;
	b=hXm7tHXc8aHPmA73vLuWjLyqzrMGePKSjmr9Op8/4MZt4KCcB8UCC/KwI7i1QWvLU2Ck
	 bGLr3TIL40A68xy9D61iysSxd76b0lA6dxbeeeC1x7ofF1pWbXMKNS+cozvCRdJ6YBlse
	 NXqqm1TShlLSRVZjXsFoQ99WBpg21V79xsdTKygfcE2OswDOYPHZSbI8uHKfXtn6ssHXc
	 +wsPnSvJqya5ll5T0hwkNiROVL73t8HvGkWE+GiLV41xSLH9cHgQoV0Q4I1XCKsn5NVDA
	 mMkQ23zR/ARYnAaPmsrdJjAPWNezUF5wsWx7auTIUPxE+1z4hH2jL9DggsqNtk/rsfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708469;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YgiCdO86TQirL7wq6rpTYpNHATqhOplQbEhnqM0hMJ8=;
	b=Sq76XR10yDEPWq/PLTlh4M/TC13Y3Y01M478QLe7nzxRNXUQRk09mRYS4EqmMO02MFpK
	 UhLufwyMMR+IPaNkR6BF7VYZiYj97uJSeMqbRhk89YM/OKhWgIDDm0S933+mVIOhRUHjs
	 44HSOZ0bNMHZIDWvheseygcuEKd4r3D/2G8YurxTtROSE4OE/qKs/IzU/Lf4cN5bZl0My
	 uBxPZSivsXLsuFlfQH/DMsqmLPL173a9ESxrYuJ8hwEZLCbKVAQiHz8AgL/LzRvlWkMiR
	 wBW/CxcuHjeDAJs66kieQKKLE51z9HFE/nRJ9ryfEC88cz2Ixl+Xp2znD9Ga3R8UxGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TUhKi5Fy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QGsfuhXQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A778606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 05:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A778606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TUhKi5Fy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QGsfuhXQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDMuJ864121
	for <linux-wireless@vger.kernel.org>; Tue, 8 Dec 2026 05:41:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YgiCdO86TQirL7wq6rpTYpNHATqhOplQbEhnqM0hMJ8=; b=TUhKi5FyqByIYgPd
	bqRBiUX5QpFNOTYLZrT1yUZJFcpNizsHSChZewx0hG5F8uXHrkdgcwzr0ZNiaZmH
	VPk/Tf3bgrcEB4Z+utsMVhF4VHGc0JWeYrBG+w8a4LmfL/SvL25B9vZxJKPnKCiK
	PzEjeRmjTY9PLE8GOLqCwlt6AvuwJwZorCDUvH6g5wG4woXXLWoREzCfbfMBkIRD
	6LNHSkBqoexeTdiGLHdoZylo/a68G034Ui9pkxlY8xYphBP8AgYpz+9n+d9M0FlA
	cbj5hillpgMFUnfC7P7eG4Ju/OylLvWv3TF7Mgp1ClxrnOf9y/vlrRDohevE4FFj
	LQyKtA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0ebv6k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 05:41:07 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so2718015a12.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 21:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796708467; x=1797313267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YgiCdO86TQirL7wq6rpTYpNHATqhOplQbEhnqM0hMJ8=;
        b=QGsfuhXQC7jhMsZocAoFE75ji+bSucYq/S4I8kZ2ELyF13HtLc2eeRXUIwNBBA/1CV
         lWCxVDWsbMkDbZcGKKwJj9y4E3FvmBrdGxdBefipmDOPdyHgsHW/4BU7ZrHsqO9yTChE
         tqI0i+cLhWKUQM+GhxVZQKzFdT/XXv5YVDU5S8fJ4jHBkqxbbzQFs7a3tzzEnMYDtK8h
         UK2XGiSWfvcf1VXXt3EXwDkNuU2wPBPbRSK5AbLb0LnGfhgHY/dM6PIYDjlA7ePJp8oN
         ffGVnBGwDm+FJG+S+l9UT9TDhixAwVtUOj3smDezi0i0PKre2td/TSB9V+7iHgPaWL22
         Fe6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708467; x=1797313267;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgiCdO86TQirL7wq6rpTYpNHATqhOplQbEhnqM0hMJ8=;
        b=VZwlSjO6nUtt0MkaRMl3PWpCEyGvV3GGRklT0VUnqWjpLLILcxtwkX3eiqjvZpzWCj
         w8gco1LROA964c1iKhlvHqGF95tfKKEDrMgm2b7EsLXZUbbSk7/M15ezGcVokM9217t1
         FQyr+MSznGSyY47Cdd3DtzIUjgIomAPTVymH70b1Z0vK+xCIX3skMEILTl2wJdmiwPyt
         Db+CXCArGwQs8QoACH3eK/j6D645w/gZbBTVBMtamWMKGf0t3B3wDq1kSUGYs3e+IM2J
         DqySqjN/yJlcdpkgLSOLDFvRkbYpyskYQl+PYkdc1X+LWaS343fp9z/UhVK8V9rvzMp2
         5Mgg==
X-Gm-Message-State: APuU4Z99QAfZkRqWk1/pwUSfpcUYRYFYG1G2vmNnILiwXqJpo/gTO7eX
	cW2fDK6zdlb/aiHUrk7ZJPfhL5ymljDVCnYAzrAe9zkD6MIQIHneCRvWNuXnR4PXe/3SsV4Rr0m
	oI+maincaYhUp0aO6T/HGio/mF4NUMkqnjlnnTTzkXThPTAALnfpikXToVOKhyrUas1xeyw==
X-Gm-Gg: AZFdTZcdbiaQnPgbMHj7YyzfwOFdvLBkHNymqe+uZnX3xKd2T0safW+9SGbMgjrP62c
	eMVDZWKbScmowc5TtqJOh92It/Tyf7nOd1gfr8Ax1i7OSnFx98tcz0khGTeezlZmwQrdKVxYqup
	3oOP9I9m9n53mL2mTwSxfp66wliG+u0QBUU+G5zELcPwDtw1MRoC9pxGNxhB8rRe1ndzA8us2BP
	kxTlxIV5/FORblCu2EepqO8FIKoeA1Xas9EUw23mP4/Lu6BOnrbd4nYT7cr3+3IL+nwGpiOKFLA
	4jhnB1OKZ2s6blowSws71jg/Ip7dHCtUFkE+MWPGvCGS6aBHvjmMA+viF77Ul3+Y9YSriv3OP97
	H3ZZNV8UW62gadsLrxRIseWxLoLUFMdm83wsXxxElV5YNVs3CPlc5JKBb0wOPr/xku2g2D27p9L
	OuSUHjxYVoYPsvIepp+ozNP7lEQUTAvs1HfKxC76PNRtU=
X-Received: by 2002:a05:6a21:7988:b0:401:e88a:66bd with SMTP id adf61e73a8af0-4155f00ab6dmr10701833637.1.1796708467255;
        Mon, 07 Dec 2026 21:41:07 -0800 (PST)
X-Received: by 2002:a05:6a21:7988:b0:401:e88a:66bd with SMTP id adf61e73a8af0-4155f00ab6dmr10701812637.1.1796708466733;
        Mon, 07 Dec 2026 21:41:06 -0800 (PST)
Received: from [10.133.33.83] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237c66dfsm6280536a12.21.2026.12.07.21.41.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:41:06 -0800 (PST)
Message-ID: <10c160cb-165a-4009-963c-97243d021c4a@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:41:02 +0800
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
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
References: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
 <692a240a-3995-47bc-8360-136610fb6a89@oss.qualcomm.com>
 <9d97e1c0-3f07-465d-8952-ee33b9aba7e4@oss.qualcomm.com>
 <764dc4fd-fb64-4070-a071-32eae12b4f83@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <764dc4fd-fb64-4070-a071-32eae12b4f83@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -zqSPkCJddvstpvOrziBZShfviNFvcI8
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b179873 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vjtgYCEuizwY7c1FXRcA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfXxmzMNQ6vns/S
 RON5YCZ7LyXD5qts4y85iIVLadBHE0Q7sFb8Wbxs1FPXJmpsXIykw6X7cuxNol/d+Hri61BmvHf
 aY2bd/+zo9o/oz020MUWvAS1PXD/xBnWJOCrq/wquiBQtiRyvwpvaJiWdABPfFl3k6Blg13LfoK
 Fe26Y3U6zvJZ8QlFhOdPrv9wPnV2zXztUzHhYsEa7zVTulK9zzBntwnfrvcwJp8Bdo5wAxJ8AE4
 x2O9w/5D51rSxqBnMzBJI4G0M5XTRoS1zGDnAzP8YsUPZH6aaZXmdqR9oZVXAKy5iRmOOIJjdzC
 VUCr0RZPMpdANLs4MNXk982RttY9E6uI/TviIlXYqw1dNKWAseqZlgmwXVREJCZxdc60gY4Ug3Y
 ME9QWaSbzbpdDvOakWUaj+VxdgwqajRh6sjRxXXFz2WPJX2DJqqYY1Tb71AqWXlRt9HIULdTWwo
 FQvvn+AmcZ1ebc098fA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX+BrosvgcxE1j
 US9Z6Zfxozt0p1swrU+Jtj3czWJP1E/xDb3wo0pc6ouW+rFOO3YXFFumhp9uNBgWrdEKq24VFVX
 tS5NCw/KsL1YCHFJOb39rv+OwIEKAYw=
X-Proofpoint-GUID: -zqSPkCJddvstpvOrziBZShfviNFvcI8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080022



On 12/8/2026 6:12 AM, Jeff Johnson wrote:
> On 11/2/2026 7:53 AM, Jeff Johnson wrote:
>> On 11/1/2026 5:47 PM, Baochen Qiang wrote:
>>> On 10/22/2026 1:33 AM, Maharaja Kennadyrajan wrote:
>>>>  	if (ret) {
>>>> -		ath12k_warn(ab, "Failed to add arsta: %pM to hash table, ret: %d",
>>>> +		ath12k_warn(ab, "failed to add %pM to hash table %d\n",
>>>
>>> it is warning, so you can have colons before error code:
>>>
>>> "failed to add %pM to hash table: %d\n"
>>>
>>>
>>> with that fixed:
>>>
>>> Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
>>
>> I'll clean this up in the pending branch, no need to respin
> Finally in my pending branch, please check:
> https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=2a44b92120076a8b50f566ab27818848393a1b4f


look good to me
