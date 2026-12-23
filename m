Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997040;
	b=44nC7opcYobyV78XxYN5mnfCjtFmtexrnJxd2o+/X4DXC6nJ1eAPKFqqH5zqJLVm+ELH
	 s+rnDldO+ocn/TNqVW0+MzFpiXIPnEpAsxuy2P62eAoytqxyFFyKqaRFjtCmEODEHl+TH
	 Sjbj0c7GM/rn/0A5ZfmUqMwiRipIaOR9ZAuzz6RauwjFeAZcsoQUUJC9BtDK6MNUdKIaC
	 8dMDx5tim9hytaz6KQlFFb81wND50mogBHM82hNvypNmQlNUmphiyjSEZRRvPSi2k8NlN
	 guPhsHVXzvJSEgS/Q6LtJWvCGo+34Qc3q43CtwZAAS1Bmku4xY4xsBgdAs+fK1KBHBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cI+13ap5b2VWdCSaJbWKhA+JqIs72B0yFUfmUGCezMU=;
	b=WWo77ELX9wausPA/8lOnf0vjIr8K9ycKo3r+4QtbYhL2kGdo7apvBfJatZd6Cfh+TK54
	 P3v7KLMMlYyX0Ev5kIXeUGiXFl6xlnIT4ajiEtspE0Oe2MJGqC/aI6UKyDwzV/kwMNfEZ
	 ryZ/iSyiPHPnpEOIACLraN7rtLov+b4zt8gVehQ8/dnP0vuAySX3Y0LxyQch7+F190tKs
	 YO/QalAKDVJJ4lJ1/4OcKW4PgPNdB9T1Ijvd8hTMu96Tmwii6wozXVUbjiCIt3+/y+oAt
	 DkarlDV4k3F8aoT7Y3rsm4P62ecetOVL9y+RYIC4BDRQLNxsdLkufsPp0aSiG30s0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EKaW/nJR";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WolZR6BT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E37E606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E37E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EKaW/nJR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WolZR6BT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN3ODZH2202900
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:37:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cI+13ap5b2VWdCSaJbWKhA+JqIs72B0yFUfmUGCezMU=; b=EKaW/nJRGb9WkcpX
	1nwGAD2bkwA0ORNAd0G0EgtXszI6TzdWTfKr1mtW8TmnZtHdYdfUnd8c0xM7BgE8
	5BFCmgnbBE/eY88mDa1b0e7x72w75LsgV90+gnWlkCLmnnS7kkrujl7XTv/0J6KY
	kEmrlWlF9M4N2IvvCrG4zB+ih+WYoJM/Y+eWJKCsFQNRNBA2TfT2T45RSqppFk1E
	eh6FafP7nd4f4fjwv605gbl6Av9GZRGPQmFTKDQX6wNXQoB8iqY3t5PMNLLyQL35
	TM0BcYowZqPGLRedif1d3N14upymGaq6D4eUENMhjnDnfId3M+V0QK6lbf+56SGr
	5xpKtw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5r18w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:37:18 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17334f36fso13774625ad.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797997038; x=1798601838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cI+13ap5b2VWdCSaJbWKhA+JqIs72B0yFUfmUGCezMU=;
        b=WolZR6BTYvkRk54hIhZieJUnbfXHDp5hf/vnU/Dc2EpNMPbnDVkGadhT9NyfDnj9HD
         +yfXw6xlHClXddFlRAeLJTmewXPYVQvg6WMwBgHt9v0e9BvoT4FLb7lzX5MgrT2k58D9
         bu31cAaCyF5HITJycnJT2xTAaQbPHHxBlMwZ0mnQbdJHFzOzquHLxbdqeK7DiTWvakB0
         F0H5HupYqgJ3GZcbemVEAlLWqwLUcFnDPEp4T0yXhdvJSf8xkrfEVQf3ULNVyWotP7hU
         VGGHVZfuI+1O4vNm77qD9KFUIqCrwIXDTYBj/mHbKoyZXM2yq0Zw2yFFDid7zz6Jsa0u
         Y+MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997038; x=1798601838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cI+13ap5b2VWdCSaJbWKhA+JqIs72B0yFUfmUGCezMU=;
        b=vXsaRFP6EF13838jlSgOGlFRstbFGZ3yHiAMR16+v6QrkjyU5DNuCYp3id0zawZF8k
         /MFc/zEAaj+VqqVo6ogLHy29NjkAwZyrBv55NUluKEeTq8qNy2ttJRU7LH1KzK5imTTc
         7A5hGSmRBR2oe9d1Gcyix2YFRzoed9wUXbLQKIlPnb/Mf4XXkoZ8XxQ5EoUao0DwNF9q
         HiUz3+j/noScW/bKmb/cLU9KHouo/sqLBa1/iHzDNGLQ+bvwR1Gy2gfEXQeY+3UKCwm8
         BPqxOGxC4S1k5QuvcyxPNgWMkZDcMTFYhlpuah9kihx8ymdhNAKZ+d/QQaA4j7YSUmvl
         Ybeg==
X-Gm-Message-State: AB4q+uH5rFCQJsRzUuuVHh+m4Gnm6g+ZNhWTgiCIqfuRytkUsi1Y8cpw
	eVdkagw/64hGb6zPwSIZPzEwc/zX2O+0PyemxsFtHRDJQ3P93TQcTayGqO1vh8tFuhX3b+Im5Ob
	HUoYfndiHb7eIwT6E9dllyTUF/a70ORr1P9FBgDgoY1dKED+VQP+5DvSh461iNV0wBGIECA==
X-Gm-Gg: AZFdTZc3gxF+kuZI71KM/eXFzoFuR6vFc2/NW2kzXOAmOr1vhVbqw9iwwTnhAysSTYM
	6d0FY70Fx30XgEXZnEELMP/rk3Jk/rsVRqabYZvlPU5dge1DcYt0LjIa4DDOncrdOvEumib8HRr
	dVaOIc5VN0AhgHXLzUI8wFkoZU3wDgBa8nuzmNPLFIa7uq4fCd1V82woNA/ThWfvTHI8SNd2lg+
	xghrWviENPlkvspMoxLSbSWgRgYjqJgQCB/NK8dOMS1are7GoT9GdVxOen58UwfDoF5RxWqRmKG
	+gx+42IzDo6QagqqgLBp4ndThCxyh5zU42tyFp+m4G4pthhNUvB2v11nNiQ3i5BaOOGMXwSltfJ
	vjaebE53PKhNkrpyriNadC3w7Omn1bHzm6CO+Pz5MFKNhdbFiKLcbN6YijYi++gChYvMonw1rJ0
	Pa9io9hpDA
X-Received: by 2002:a17:903:298b:b0:2f7:2ea6:e6f2 with SMTP id d9443c01a7336-2f77215df75mr37418205ad.54.1797997037686;
        Tue, 22 Dec 2026 19:37:17 -0800 (PST)
X-Received: by 2002:a17:903:298b:b0:2f7:2ea6:e6f2 with SMTP id d9443c01a7336-2f77215df75mr37418035ad.54.1797997037173;
        Tue, 22 Dec 2026 19:37:17 -0800 (PST)
Received: from [10.231.194.116] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm9472999b3a.46.2026.12.22.19.37.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 19:37:16 -0800 (PST)
Message-ID: <b09cf5be-97eb-4832-991d-d0e86b015967@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:37:12 +0800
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
Subject: Re: [PATCH ath-next] wifi: ath11k: support system suspend on WCN6750
To: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
 <6dbcece8-6711-4833-a36e-d85e5ba1d763@gmail.com>
Content-Language: en-US
From: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>
In-Reply-To: <6dbcece8-6711-4833-a36e-d85e5ba1d763@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxMiBTYWx0ZWRfX6RGG550MEFTF
 v/IRIQzVzwIXOw35jpNfXUW2GPI48ev11m0VDoBkyFro7KZPq//q0Kaoq2bco/ajd33JHQNQe1L
 IcV1CqOjkEVmRA9cDdDGyXa6PH4ia0ADHRNG20fIU2gWGwh2cKE6xjlDFHnA1CQFV3/F5C00sYS
 sWY9dEAPoMlEL3FR6OVjl0hsqX20jbXYKouLx1+kQjmzbiu7uRgEoibEMeVO5uSCWY0VBz/hK/k
 L7BXUk38Lwbo+AYPFnice4k7z7YSb59EGhDidCtpxXioIVLg1ZuVnQrl4z+Yr84LTgGvCTgFJMc
 yZMRB+lQnDabECJPYGjbyQSm3SVAnghzlrPWukZmBu8o5nTzCPtDkC4UbtkJ0rzcD948ua+ps6t
 sqspVAZM7p6tzC5ovylK8rKuMc75FCGTrz4w1+e+twvIiZ0hFVihULhgi+taYh/E62WWOJpV61j
 /GpafDbZXYpqhigBfhw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxMiBTYWx0ZWRfX+i0ck69fgJuY
 9/pHcbL0+lK6RaDqI2P/MkwTUcGdu4Ist/M3XTjNXtVJwnVil5t4LbslxwRMGn27ew6Z3BDtt9M
 ZvsGqMvFiQsJUeq0BHzYthl2aKeXw1A=
X-Proofpoint-GUID: ObPHI9zPWMW3Fg0QbdiSZuspVkFzhIpB
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b41ee cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=IfFHt39B-Ddz4BnCfmUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: ObPHI9zPWMW3Fg0QbdiSZuspVkFzhIpB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230012



On 12/23/2026 3:01 AM, Andrei-Lucian Bogza wrote:
> I tried this on a Motorola Edge 50 Pro (SM7550, WCN6750 hw1.0) and
> resume fails here. The base is v7.4-rc5 plus SM7550 support that is not
> upstream yet, so the wifi node and its "wlan-smp2p-out" smem state come
> from my own board file and may be part of the problem.
> 
> Firmware is WLAN.MSL.3.0-00417-QCAMSLSWPLZ-1.55783.10.

Your fw not from linux-firmware? Do you try 
https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tree/ath11k/WCN6750/hw1.0/qcm6490?h=main 
?

> 
> Without the patch, s2idle (rtcwake -m freeze -s 25) suspends and
> resumes, and the station reassociates afterwards.

Was supports_suspend enabled in this test? Did you verify that WPSS 
actually entered suspend?

> 
> With the patch, associated to an AP, two runs out of two:
> 
>    ath11k 17110040.wifi: PM: dpm_run_callback(): platform_pm_resume returns -110
>    ath11k 17110040.wifi: PM: failed to resume: error -110
>    qcom_q6v5_pas 8a00000.remoteproc: fatal error received: cmnos_assert.c:400:Asserted in htc.c:_HTC_PipeSendMsg:1544
>    remoteproc remoteproc2: crash detected in wpss: type fatal error
>    ath11k 17110040.wifi: failed to enable dynamic bw: -11
>    ieee80211 phy1: PM: dpm_run_callback(): wiphy_resume [cfg80211] returns -11
>    ath11k 17110040.wifi: failed to send htt version request message: -110
>    ath11k 17110040.wifi: failed to start core: -110
>    qcom_q6v5_pas 8a00000.remoteproc: fatal error received: ceosal.c:684:Error Fatal called
>    ath11k 17110040.wifi: failed to reconfigure driver on crash recovery
>    Unable to handle kernel paging request at virtual address ffffffc0831c5090
>    Workqueue: ath11k_wq ath11k_core_restart [ath11k]
>    pc : ath11k_hal_srng_access_begin+0x8/0x48 [ath11k]
>    lr : ath11k_ce_tx_process_cb+0x74/0x1d0 [ath11k]
>    Call trace:
>     ath11k_hal_srng_access_begin+0x8/0x48 [ath11k] (P)
>     ath11k_ce_cleanup_pipes+0xec/0x118 [ath11k]
>     ath11k_core_restart+0x64/0x174 [ath11k]
> 
> With ath11k debug on, the suspend side is fine: WoW is enabled and the
> last message before sleep is "ahb device suspended". On resume the
> power save exit is sent and nothing comes back:
> 
>    ath11k 17110040.wifi: timed out while waiting for wow wakeup completion
>    ath11k 17110040.wifi: failed to resume hif during resume: -110
> 
> and the firmware asserts 0.2 s after that.
> 
> I think the difference is in the SMP2P entries. The vendor device tree
> for this SoC (crow-cnss.dtsi) gives icnss2 three outbound entries on
> the WPSS edge, not one: "wlan", "wlan_soc_wake" (with an inbound entry
> for the ack) and "wlan_ep_power_save". My board file only has "wlan",
> like sc7280. In an earlier experiment on this phone, with the other two
> entries added to the DT and only supports_suspend set, the same WoW
> suspend and resume worked and WPSS power collapsed for the whole
> suspend. But with those entries present, data traffic stalled on most
> boots, I assume because the firmware then expects the host to vote on
> the EP link state (the ICNSS_PCI_EP_POWER_SAVE_ENTER/EXIT messages)
> around register writes, which ath11k does not do.
> 
> So on WLAN.MSL.3.0 this seems to need more than the "wlan" entry. Is
> that expected, and is the EP power save handshake something ath11k
> should implement for this firmware? I can test patches or collect
> other logs.
> 
> The oops after the failed recovery is probably a separate, existing
> problem.

