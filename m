Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092901;
	b=wmNi5FaMqBmqE/Hgr0rWTnCiYHv9dOLRybnbvt7lzEvnCRt/iDCu2W58UQYBIo38xFo6
	 WX6rTHF39fD8K0PMivSVXD323rQ99jctH2ofMf1Md9yPusHGuDSv8LumBAH+HyigeLvCh
	 Zzhrb64Rhb1op05dKEfZ/gLLD6l7O6kgiNjDWeUAlNeHFLa/X2zyg9RYfwhiB5c6S769P
	 qg4h59WavJkIx88pX0I2D53+Yig9Ghbum6p+iJ/z5F0c1sg9rcn762EGixj9osbZjEbZu
	 Mryejr8IPc7XzY+phhASLL921ppjJ9BJldKxu4DSAY81N4hd/fI1frzSreU1YVGDtmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2jIsG9VHSkxqoco6X5B/K/YeYp/Tc9U/AZ9pN4/Pfgk=;
	b=hifxO84dYll0RI7gG5KiIUB06SsXGXDfQMzhlP3pwyv+AjmRHs0MEMh9geR4mlo8Hzah
	 jqwPBNksv1J7omg87UgCrgD0GSItfsE8/CdB7Yl5HdApOkJ+0EMlQEwr/6R2qklmTp+Hq
	 dgOo7wFFr8BAw/WX4PjyqBT74fCPBJS+gptqBDSgVGb8rXc5K2eehnowd84fRnKhIGK/p
	 Po9526k4hlY8r7XHVREnEvylR+5n1oNLOexdsCcBpSSUX//jkV7euKG5/8AFuzMNUoxrb
	 RtoNUz3x5FALrvY2gQ9VZXELcIZcXKQPXs7nsMvKAv9JM/t/iRtFmyqCqzOkOqGbeAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+poSLYY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E5trexOq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BF9606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 16:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+poSLYY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E5trexOq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58eHJ734183
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 16:28:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2jIsG9VHSkxqoco6X5B/K/YeYp/Tc9U/AZ9pN4/Pfgk=; b=C+poSLYYzaAf/rJK
	W4y9LcIH+pOGq07ucAIRyxMiv7Xxy/PGEw+Jht0kMGRI0wZ6XqfH7L5Vcg4Q4mQB
	sySqUqQi+VJNHzD/fwrJoguSqvl9t1m++Ycac7F7AdhfK+06ZIwndLsZUcQy8pqe
	b+mAx9f1rKzoPX3GJRun7rCdLX9sqWA2RVoBhkL+d+uObPdCt9KolEFC8Tt+2cFi
	jgjB20QH/WIhaVpC2VodSZVn/6zHy56Pw8LRMas+hVQsj7YVsBsVXmSBn5H8BJoJ
	eF551WHHNzvRO7/pvqhiiaLAL/DV2Sfq2tzZ16A8Zy8uMKbU2uB21nXSadiji78q
	VDU+sA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqs2d8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 16:28:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so2474549eec.0
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 08:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797092899; x=1797697699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2jIsG9VHSkxqoco6X5B/K/YeYp/Tc9U/AZ9pN4/Pfgk=;
        b=E5trexOqFGxl2SCmgsyNU7ozlOBuRyyLECsa6dkrvuJc0PkJuqJZofaizrq4Y0piV1
         t6gY6hkgSrcWGTK48YisdEYZo3BfC1e90XO/nmk9YagEgark95gg7PhVnmGBkv6EsbmP
         oAL6KsCQhvDn0Io1Q1PfN1FG5/GsyDRSr5AL6seh3aVpLU/fzYVi3Udy8fBpU3LNYJOX
         35jhcnTnIM5Nk6Il88iaTx/xugtvAI5tv1MHK4qwlbU//r+2lOPxkda9FrrFLKe48ecl
         28aK96Ub3ZEgyEyhI8Ity75+S3Yk9FiPUvSsJQ4Eb9SK9uF9R3yC1Y1NjJZzNNFpwPjV
         Zoog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092899; x=1797697699;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2jIsG9VHSkxqoco6X5B/K/YeYp/Tc9U/AZ9pN4/Pfgk=;
        b=ksQdgKJ53oPc9MmHFNl+hnTp5fahjvwofm68VEYjj+lUEnfVdT2eW8df9vXG7agz5b
         rsBgbixnVPmodC0bDJpL1IzwSFqOAQFbaX7eFTrIwMa1sdT7Hx4VkhiarM4Uyw50dtgS
         5P2tHF+C/4BXBORC5f9nfXV20ZTC0x8QNXC612N4MxA8vElzzch2aZzrCpUcybB65/TY
         jitb9t2IhrOa5olN37iL2AB9Mo0RQhGjISfbopVDly33SxJKyo5FkeZ9Zwk5dLv5NDKw
         1lvS3cMVzT6XAEt0H6FabdTus3GIIin9i/t2jUwZcU7BFcWH/BbWW9vBPcVjZXdmgcTr
         /v0Q==
X-Gm-Message-State: AB4q+uGE8k4Vr7vaHF3zAsvG0tqwio29sRZ3tn93yKkStGbxFERtPKTo
	fO6YN01nplOQiBVS70LWscmJcEZs+eR2PMLyf9OgI69rYtDr8pgZqCNt1QzsbBYmsoUuSFVWwlP
	87qKk3bWfUf5kLOLq70QD0kACEIzsUbBzMkNQThO3UaR8N7Q/mB0wgxd/nyeBIPI5aotrKg==
X-Gm-Gg: AZFdTZftwNcu7dCAFrQDvryQjeM3ox+tFgH5jtP2X5Cx/qvA/amjbNi7E/oLnmwqXKG
	xjaK8cQw8M+QOAxQIaWr+Xp0pvK6eKJgFS9M+lNfUb3jRDMUCPmTOzjlNrol/bcj9X8D5eKIze/
	y1K2x+O+9ID+bn99i51BE208WFNd0wtklQRyo6cGa8/+sZr11z7b50SUrxF5IJZ08yVASfZ6oqD
	T5xxT/fCNaPmVtGuO72uWOuJ25bqu0gM/WWkvZJTOZYsPK6sc68Gs/e4DdOytX638fd+D04ry3A
	UmNFqJJqgrMHhV349CN7d9jWx1L4gpqCmkMd/SWEvLgv+TLwmKA8gfUVJv1j1+am7hIy+Gd9t5f
	WwXENCEt/6AP0RbLI4427d6cLIPl+qMoKBfA4xH5E/SPrhfOZcV/qMeRL6gOJ2i+/JnBr43b3LI
	lhDUzj3Qb/9chTuDN8c215Ctpwt1r82knODTAfGs0=
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389fc93a7admr1260567eec.16.1797092899168;
        Sat, 12 Dec 2026 08:28:19 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389fc93a7admr1260538eec.16.1797092898464;
        Sat, 12 Dec 2026 08:28:18 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7736b59sm9362295eec.29.2026.12.12.08.28.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 08:28:17 -0800 (PST)
Message-ID: <64b4af8b-f48b-4252-a07c-95b69a70240d@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 08:28:17 -0800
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
Subject: Re: ath12k: WCN785x stalls ("time out while waiting for fw stats
 done") after AP channel switch, blocking rtnl_lock users
To: =?UTF-8?Q?Fran=C3=A7ois_Bouchet?= <fbouchet@pm.me>,
        "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
References: <YaMqv8hcdyG7wvXzU0PvKiXimfTGLYy62IQGU9pCD7uQsFpYjTa7IB7IlpCKdxIHQRxxW3rZJxLrqLebsvGElVbjxdolQzxeO4YBq0vBbD4=@pm.me>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <YaMqv8hcdyG7wvXzU0PvKiXimfTGLYy62IQGU9pCD7uQsFpYjTa7IB7IlpCKdxIHQRxxW3rZJxLrqLebsvGElVbjxdolQzxeO4YBq0vBbD4=@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: DUDxcqcZ2G78FjXXFMNV6areJstIvRqN
X-Proofpoint-ORIG-GUID: DUDxcqcZ2G78FjXXFMNV6areJstIvRqN
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1d7624 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=bPoFPvW3rPCvA-k4O8kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2NSBTYWx0ZWRfX/hAGgPEhUGk0
 uC2hwT5E1FEmvGAGUNE4wd80Qt8V2kftXMZwdXxNw2mLypEMw2fFPmB/Sb0L5kZImnENjluyFnm
 rrBMeFX5Z0S31NVtv25g+oSmsF+bOhE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2NSBTYWx0ZWRfX3K36qqgzd5Gk
 5hsKCh5qvvSgs5eUQMoywmEKgCZRb4ul2nUzi7iBHIIJKhlC2fPk5cTyH79tY4R7rYwQTultngC
 YwM5iAx7tbu1T2v9WD3RuFtYH5tguj5yeFR1YnOzqHRslUeJe7ZPsf6lsuoN1qLgbtthrsEZ2pQ
 j3zHf+EkZSpnPVF0AQ9f0syxyX84a7CmFqBwSdblEhF0wNRe6M1EniBrPe2sGN4L4N7O6pjUKlZ
 w7AiIhJtmctbhu/IligqbbK9QzllnO3w+GbxMTLhUH2MmHuRugKYFZ02Jt8AT5XScLGuvbQTvVp
 N0txL9pwlkQyKJ4PQpyfEYbVHM2tJ8YD7lgDJbl7tG4Ke2Gxv9gNlwaTIAKC4yk3CnJ7wgZTq9u
 u8XkuG44/EY25bJSWp2gu+5JiuNHqubIt/XCob5HE0HcYx/JsPQSnV8P/eG/LGu4et6QiBMxRSW
 z0S50sFCMio1y4Bimzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120065

On 12/11/2026 9:52 AM, François Bouchet wrote:
> Hi,
> 
> I'd like to report a reproducible stall with ath12k, triggered when the AP performs a channel switch (CSA). It reproduces with current firmware from linux-firmware.git.
> 
> Setup:
> - Card: Qualcomm WCN785x Wi-Fi 7 320MHz 2x2 [FastConnect 7800] [17cb:1107] (rev 01)
>   chip_id 0x2 chip_family 0x4 board_id 0xff soc_id 0x40170200
> - Kernel: 7.0.0-44-generic (Ubuntu / Linux Mint distribution kernel)
> - Firmware: first seen with WLAN.HMT.1.0.c5-00481 (2023-12-06, Ubuntu linux-firmware 20240318); still reproduces with WLAN.HMT.1.1.c7-00108 (fw_version 0x1103006c, 2026-03-06) from linux-firmware.git
> - AP: Freebox Ultra (Wi-Fi 7), two 5 GHz radios at 160 MHz with DFS enabled (36-64 and 100-128 blocks), MLO disabled
> 
> What happens:
> Whenever the AP moves the client to 5660 MHz / 40 MHz (channel 132, presumably after a radar detection), from either 5 GHz radio, the driver starts logging "time out while waiting for fw stats done" every 3 seconds and never recovers. NetworkManager ends up in D state and the desktop shell blocks in rtnl_lock, so the whole GUI becomes nearly unusable. Disconnecting and reconnecting does not help; only reloading ath12k_wifi7 restores normal operation.
> 
> Four occurrences, each with the first timeout 4-5 s after the CSA:
> 
> Old firmware (WLAN.HMT.1.0.c5-00481), AP on 5320 MHz / 160 MHz:
>   Nov 15 17:45:54 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5660 ht_enabled=1 ch_offset=1 ch_width=40 MHz cf1=5670 cf2=0
>   Nov 15 17:45:58 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while waiting for fw stats done
>   Dec 10 23:06:52 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5660 (same parameters)
>   Dec 10 23:06:57 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while waiting for fw stats done
>   Dec 11 11:30:17 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5660 (same parameters)
>   Dec 11 11:30:22 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while waiting for fw stats done
> 
> New firmware (WLAN.HMT.1.1.c7-00108), AP on 5640 MHz:
>   Dec 11 17:45:11 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5660 ht_enabled=1 ch_offset=1 ch_width=40 MHz cf1=5670 cf2=0
>   Dec 11 17:45:15 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while waiting for fw stats done
> 
> Tasks in D state while stalled (ps -eLo stat,pid,tid,wchan:32,comm):
> 
>   Dsl   1409   1409  -          NetworkManager
>   Dl    2622   2622  rtnl_lock  cinnamon
>   D    44413  44413  -          kworker/u64:5+events_unbound
> 
> This may be related to the series "wifi: ath12k: harden stats/rate handling for WCN785x stability" (Feb 2026), which shortens the VDEV_STAT wait. In my case, though, the firmware seems to stop answering stats requests entirely after the CSA, so a shorter timeout would reduce the impact rather than address the cause.
> 
> Workaround currently in use: staying on 6 GHz (no DFS).
> 
> I'm happy to test patches or collect more logs (e.g. with an ath12k debug_mask).
Can you file a Bugzilla ticket so this can be tracked?
https://wireless.docs.kernel.org/en/latest/en/users/drivers/ath12k/bugreport.html
