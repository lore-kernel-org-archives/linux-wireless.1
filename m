Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209551;
	b=m7b0Lh0F3THIZhB2RpIS2oSXMVjNpFH2KNN9+UHgFB8BbYhrRznZ6srW911isYN1VHlx
	 t2r/bIyRSofnpiZqj9fFioZgFooBQ0BAnIm7CK3UFHka9SPAKe9/RCQfguRPfxST1YBPA
	 EzzsLjJQ1YCbqzufrqBIPLeG44nTpCtQvpcUfcIkCC0lP3i5zRfxD79zbVqopJ1UbrjCY
	 5yXMwa3Da37mayqkVx8y2AqQB8KfPDw0BGGXyvSmfLNqRUm3zqnbTSFna4LnMBmZECeKS
	 1zCMCWOXtiE3QvDtRl/It05y8iB8yGrnn6YYGT88ZI62bYojSO1ixCQnedq0DLIuwcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IF5HJnIUHn6kFy+C5kb5WU8/hHIgJlYPVpyH6sgAZFM=;
	b=ehNTzDXFOdWqxCZ6Ak2sXSJc9a+645Ithophmfh0wW7eM6209C/2lpYVUcIzHyIVyrsz
	 58QzaUTzPBWU8/9je9l6o+ehLlKRMeJijFx+Cae/WvHdgiEFwnmpyS8EqoUGh6bFiG8BA
	 VVRTev5UrWqxrjRWq5bGKNqrpcT/CkLlGHWRjhZtOImZ2DEbymtO3SwUxTWpDmG9seAGQ
	 K/fr5htLeI3w9BtO1dtx6osgniLtZFkhJrGnls4suUYvxmWwfUSwPxYMuxEoDPNWNZ8uS
	 wY5ontSYGNcDtB1O1HvBSXF+2ZeM77Jp9uAvdXmDRRjSUc6H5uBAhRtIFPJ11a0PEPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeKcBYhW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i/a4LoSG";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E66B606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 11:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E66B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeKcBYhW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i/a4LoSG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AmmQX459723
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 11:05:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IF5HJnIUHn6kFy+C5kb5WU8/hHIgJlYPVpyH6sgAZFM=; b=FeKcBYhW0iI3x7ew
	mMQo+yPiDWcNY0w7fX9jeVVB559BobTWQFDgcmlSAZD0QclS04YXlexiyJjJeQqA
	ZiakGlvT0zpy/xyrt4pjALyNFUytt4f01NKHEAcM+YuX9G/6cJQxP/CuaKakN3VY
	lgETeZQVK4RzVsJqd1+70cXqTu2aovRI9jrFXiC0Z76SkXD6Ft+tGckrpPqOa+UJ
	Cl7DLP2UN87sL8FQEH6IvPatDUCuL7Yak8rrDgbAEMm2opDgPpSEPx6R27gTR2ZG
	2PCjkGlSL/Y7hYOf41QzxMXDJq3uUOHexofiIj3omSa13TN+JihqZ5kwdoLrx1MY
	ud5plg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjr293-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 11:05:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so10043821a91.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 03:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209550; x=1796814350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IF5HJnIUHn6kFy+C5kb5WU8/hHIgJlYPVpyH6sgAZFM=;
        b=i/a4LoSGqp4/dqbfApk3608H4TIaRk8i3AG97baUOWQdM3bMPBXTwTKxJo/mM0tXtR
         VZ+JyCqqxjcHvM0chSWM05Tv6ERkMOKsQzZFonGeeZHl0eHQZFpzrD6nHrn78SRPhOQo
         Cl+C5gueyBZWaBHZJQGeCKew5TZsvwLHtfVnZhW89cT7qkzVLwY778mSdy7n8QhZLs6D
         ksPequyb5rnDXisgG80zYuS21gzf61IiNKFMO4f6bk8OJmrLwkwqV3oEeB8YsmbB1Tyh
         db/mt1T6qe6z1XAGpQhD3IWLFwNmcZDawKyPfAXBPuyLJi4EyGuvHDZQ66875JaJzAAk
         pvXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209550; x=1796814350;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IF5HJnIUHn6kFy+C5kb5WU8/hHIgJlYPVpyH6sgAZFM=;
        b=1dG6uLzCtVzJOK0ihzgPW4nGrsTgu2m8ZOgSsmWOOwwntuT6RN5ZmyahIxIW0ZXy9u
         RulGdkQ6VkcYly0BBfSjDyhD81eVXnZohFg2F8XgBcnbVz65A6egrm4XMZ5LdPYbe7M9
         AHlwXq+llpxbUuK9MTNmyBgguB+Lum0VkwCqJPhbuVWNzqZBSue3Ib+5u5mCHZY3J0lM
         E1D/hWdkmSgJ6WSo/b1Z8XGxU0ocpFrA3+NJX6m7XU1sLYs8BekcH2rm7HFsY/HiUYFE
         mykloYq3kZfh0HqL83aMICoHOyCmKpTsUybSnQIIkZ/OR5o8hNMwAGi6N0Z7luQUwU45
         woxw==
X-Gm-Message-State: APuU4Z883+U6YXlEC8XiT3SOFJyne66Fu5olJIYcNcey6akztGTD3BKL
	6guRNlXyL9EIulJpkDFyredSi3wJa0luOERSRr3BbS5eZBQqpYTYCVw/sBmPCrl3sODfisDcs0N
	xJy8yd+S8TqZHa/aDCXyZyZ/NrxnRwBjzRfSAdYpnnbMPjopVR2T+cyPTvNRtlVgsB7dI
X-Gm-Gg: AZFdTZd5im2c6NrtXGYaJVVc2UfKjTLpMoIp9NbwJTeBcWcFM59ETILvBikdAu1F/n8
	RaKpQ1PUg1p/osBYXDtDEKQjPokSR5oVx8PcSDcmXrrgs2el/leN1dKekCLFdiJzJuVu4MI6uCC
	Wf765WfuyBjSQgOV9lUIJr5QBUVTCcQw68aBZ0uxk8MDM8aARmSBmRntL3iXkXetdcxyNHUWHVQ
	EUtGk7JUHCdbWZlW8U9hRcjytdkzQiPRBIjSr4YIV3GM5a2/knRV/Uu2O0c4BVGN1XU/FwGy5h0
	+J0yojyN4j5eSE0T2J2EcslqW989gKeiWp6/K2SPeUa8WPqhhmNImBOIqqACSD7QbI5J0Z/zwTZ
	P6txYuLFiZg5h23B1I+Cv0fPEXcWbyULxjUGrp3ii/7YQzhvegikNtvtDHaTi+qlqUoz3Q+oUSJ
	mXc9+UBq12U3nqMhLo70/Y3mS8rzdJrygivDpywQLvqLFwmQh4Pv3ZM0w+NlyQwPuS
X-Received: by 2002:a17:90b:4490:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b41c7b606cmr41189675a91.7.1796209549807;
        Wed, 02 Dec 2026 03:05:49 -0800 (PST)
X-Received: by 2002:a17:90b:4490:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b41c7b606cmr41189647a91.7.1796209549240;
        Wed, 02 Dec 2026 03:05:49 -0800 (PST)
Received: from [10.50.52.154] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41aab4729sm62023023a91.0.2026.12.02.03.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:05:48 -0800 (PST)
Message-ID: <9324857f-29c7-4bac-92a3-51094bb46fa9@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:35:45 +0530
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
Subject: Re: [PATCH wireless-next v4 03/21] wifi: nl80211: add SMD BSS
 Transition sub-state STA flags
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-smd-v4-0-62e39487f51a@oss.qualcomm.com>
 <20261106-smd-v4-3-62e39487f51a@oss.qualcomm.com>
 <3fba8cce0b09251c7d88788b531ffbe12a79307c.camel@sipsolutions.net>
 <aeb887e0-48c3-40d7-8e93-951231dd2ed0@oss.qualcomm.com>
 <7a83c6576a0797cfc009066ef768e2828284c212.camel@sipsolutions.net>
Content-Language: en-US
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
In-Reply-To: <7a83c6576a0797cfc009066ef768e2828284c212.camel@sipsolutions.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: LO2cN-uZX11d5l09nK6SOtNLuQIsk11p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfXxjJ0TuvB0eCI
 oz5IBVwcvvJ/qH7oC2GrjBO7bp/7+eLFAA0Kq0MHxIp5g+AA7ZPQlsglJzX2I8S/6025KoE6SvR
 ATOYMgjFDZX9FhdnqAXm1f6Md+8DoL0=
X-Proofpoint-GUID: LO2cN-uZX11d5l09nK6SOtNLuQIsk11p
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b0ffb8e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Gkycd6XYTMEWGFjlTm0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX2Om2mCu/c1O4
 BMbKTqDkjGZ9HhP2RLdj6F4CuGSgsKe20hMLUAf2g4amJkRm5i17Zv/duiZDgmy9bLlG1U6pAKK
 WSHEbgeXfM4ndSx3DbVWNgHRsfz7E/RnfqpSLqrULiU3IeXTt5QMiYW358pu4aDdl/CZQzA2jdV
 S51QKUjKATVL1tLASMMJIflDAvWvB4DKVimm0Wf5F75XtI1tVuubvKe6lE3jyrvRdk1777ndh5d
 LfyR3SHLsq8ntX47Wco3ij/q4y0IAsVJzNJsXSjKyKE0PVuf8tJcgj3jWet57MKN5GcglW7RuJf
 iDCDIPfQjuCpe0ZcrDL/Pg8bfAk+FT9IvzokokmqeZUMynmfUP5Ey3dDbipFu6nVEJCEUVm48uC
 o7liivKuRDzPJdxKbP3uyBTSDMIJizVQyL6kNicd0fsJXkerfyu5kUo5ioTz9DoTcH5sN1+CIgv
 USn044VmKpmnf2kZbuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020044



On 11/16/2026 04:20 pm, Johannes Berg wrote:
> On Mon, 2026-11-16 at 15:51 +0530, Pooventhiran G wrote:
>>
>>> I'm also not sure why you need to distinguish between the latter two at
>>> all, hostapd is going to send the ST execution response and immediately
>>> transition to DL drain (4c) or back to 4 anyway?
>>>
>>
>> The 4b/4c differentiation is needed to resolve frame filtering (especially UL
>> data) since the requirements differ between these two states. There will be
>> some time here between the reception of ST Exec Request (set 4b, communicate
>> with the target AP MLD, and get the confirmation back) and sending the ST Exec
>> Response to the non-AP STA MLD.
> 
> Well, technically yes, but there shouldn't _be_ any UL data (from a
> compliant non-AP MLD). If that's the only reason, do we really want to
> make the implementation more complex for effectively non-compliant
> stations?
> 
> I understand that you need to get the ST context at some time between
> those points, or already have it attached to the ST execution request
> frame, and then receiving and accepting UL data from a non-compliant
> peer will ... break things for that peer after it transitions. Actually
> it's broken anyway, regardless of the AP dropping the frames, since the
> peer continued to transmit. A (buggy or malicious) peer can already
> duplicate the frame on the DS by just sending it multiple times. In your
> (planned) implementation, the AP can't even protect against it fully
> because the ST context snapshot is at the RX time, while moving the
> state takes a hostapd reaction, unless you say that the FW also has to
> move the state when it takes the ST context snapshot. In the case you
> just discussed with Allen, you could move the state before taking the
> context.
> 
> So ... that's a fairly long-winded way of saying "is it really worth
> it"? It doesn't seem to buy either side anything if the peer isn't
> compliant, and has no effect if it is compliant?
> 

My bad, missed to update this. Apart from packet filtering, we need to
indicate the states to driver/FW to update the TX/RX queues for scheduling and
RX control (as discussed in [1]).

[1]
https://lore.kernel.org/all/c0589fa7-3a15-4f33-adf7-743d56f13daf@oss.qualcomm.com/

> johannes

