Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077156;
	b=FNzlXCbMgTyL4KAu5f/Jt/P0gl4W+IC/l5X5xmpG9pJU7MuKDiTbFoGcUyMd2V7dGl1A
	 ld/wtQYB8DAfiPFtLYg8mHY2+jmHhJdxN7auu7/0hDqjeBxoAoSOGnv83phOg1y4f4C55
	 KXzeafVgar4bs2dGVXex8B8NYY6IqDBQyJRSelAPVwiyVdCboes01MTVwRjHXcGscrP6R
	 e+cUl2BBEnG2xRf6sa5VxRep+pNfvDEp1jgdq7fIpblBeM05PPuX8rW0p9Xt3TRcq5JXH
	 Hy+Rb2Yu/g7pSQOalzljjy/W8znJqrg6F+d15rZ9tJ5jfKtNMvJnEmnZUpHPfOCeDMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tgpm+VFiznDhgc2oHNYPim9DOeWnt0DBrlM1YlZzmhU=;
	b=UkmcrOciHS6ndJ7byuFqCdesT6bj7m+eUrDVc6QLsdKBlkQH3ea11UNc7pmLJ/UHszKu
	 8Xi81FRQKy/7YiGHbnEBMV5j2EOLfPJ8DtRKzSbAkKRdkY/sSoPiZDwP124l5Iz5Jcum9
	 uZdl7eypq6HDFmPGBWQSI/hIQDMT1SHt1PWFOgY4bwl9Yh7YGq4AEl+tmkpNV5N6aFT1H
	 jby6WBjdjwTgeEoiXg5MjxLnhE6rsJVDz9Z4X674nKq377el80d0EmboJW+ZtunERmdNg
	 XFCS6mVdJJajgTJeDe9+3cGkEufBKy0M5H8MeCgBppwxXKauEWqMSSlJKonrf3Fd9xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JZRuPrta;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fb62UhFB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1893606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 01:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1893606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JZRuPrta;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fb62UhFB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1bD2P3963809
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 01:52:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tgpm+VFiznDhgc2oHNYPim9DOeWnt0DBrlM1YlZzmhU=; b=JZRuPrtanQKDr9fZ
	FV3+vkN3Y+QgQ1/PyHBh/jG8116uLyNjPZ0Sbh9wVQObyCT8R+JQdWd3o+eMlz78
	ibmPPpBp2/DePb6p8pcmtFbVfkdKZh7Tkb28StjMJC4NIBLARd0vbelO8cdrweIq
	8fxZxfxLNAL6RAmOCWMkcSnupgqu50CqD7ezuM8FNPeecdR+riyLHSsngMXz8fSk
	a6gmnj1doW78ULrCDbicO9EJ3A4rZsq6uqRGjF4sQsLr2N3kLe8qkuOeW5JzV61F
	smreftgRDLTFs8sSZL8Sx5rJhnANKwBhkTN6lnJp5nHUp5o2zDPvKAymfqWS9jj1
	U/daBQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxarke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 01:52:34 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bba327a527so3274908a91.3
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 17:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798077153; x=1798681953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tgpm+VFiznDhgc2oHNYPim9DOeWnt0DBrlM1YlZzmhU=;
        b=Fb62UhFBvStwp2fFDVZ5JrjVHzwQk0fMG+I1sGOq0VVY/vPbRZoMk9ygb6uWsrImMV
         tOwrMAaM0jpXwADiUXO5Yk69pbKWz6yyyvn8pG2X1uzOGyOG6ZSAbL6W0n4vQOxhjkRy
         t/IJwJ5pUPxDsPTyy8wqSeuKP3vUz3HQH/bOOtPet95w+4Dx2lQif5tOj2gSOWsC+Vah
         w6Hc2/VBjOGT3veAqt8AwzZB4CfRsK6h25XCuUrtRSCIVwZDcg1tbjN0WnopoZaaZpuc
         7DRm8oDM3pfrmzTv6E7Esf68qL7b6RprckRIYJkv9bKWsWxdcEoWfBn4TKaOm1/N/ZNm
         U1rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077153; x=1798681953;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tgpm+VFiznDhgc2oHNYPim9DOeWnt0DBrlM1YlZzmhU=;
        b=2D4AIpI4yBXcoc26Lx6CDdFU3TvkcmYE55G5I8saTtuofZTHRmmSVxrqyk4RcIlAYG
         89aOoghLx5tzPV4Cp7JVT6OtcIHwFi7lkmHwhnQDsFX/dyXJ3W8hmU1nxfMExRUOWn9r
         rkISuiXB4zJneg7O77wXm04g4PnfigotRHCQfJnZyz1t9+Ip9quE5eUbHXyg5pv5n3qv
         HAK7ebjxEcLN+boNv/RcBvnYjeiGmVFcg1EaSQow+xrBj59smOZxOmMbNKv0tyjdmJHa
         6YNo2sd2WFz+hnRP0S/TXjXhtnHFBw2vCsAB69Zs1PjMYeiK5p/RclXDz9ao7vXGLWjw
         4XDw==
X-Gm-Message-State: AB4q+uHF4r6k/1ghhPgDB47yvrtmEZ9Wgx1yLjN5vt4JXTrMq55R8ysP
	xertxu6d5ups4vyG27+Qy/KzgeumPrlcPkiB9yf6t0O8AiTbLTzxvy5w8YtqshfyfA70wwUJLan
	NiHvBnr3F9RIiceZ0CzsWblKdIwMgSXy2jzIBWAZ0Qh3B0RGy5vu87FfO5kyCuxoSy+kmqSFmTy
	DD2g==
X-Gm-Gg: AZFdTZeNm8twD4y3/HkkJZQU3A23+/gJpae+yPqDO6FDLdQAq1zLoaW/ZfQT3WygJgF
	WuEAWJ5Jtbn9DohQ35EdP6E6RBJt6Wbeg8+ybKePuuhAbOIv7X/OPk/CJB2LDIpFZ+klZ04/67v
	/H13xiYpiuKXYjCDi3togwkJtT5QwadUxLCpJgxQopCbMROtVc9SJxtlSAZkXHvu0GjHXC8C78e
	EAfj/lFiBjWuJCRblb72fHkpAa61upLtDfzGmhQjp3Q4PH0F/fn3CtGYzUcXPHbnYgWOpsRF7ru
	BG/uxUbtEvAJUPlSvM9Op2sBkOc/WaOz/vHue528+XFzE8TeYSiGuVqbGO127Hf9M8uwV2nCTdG
	rBYXAO3isyoCNDbK/as1njdyTwW/VwJTHyH/Uwuowb3vKU727+/v4dVFB/7jmRDE5zC1dyEV2Tg
	KWAkdw7h/C
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr6493927a91.37.1798077153478;
        Wed, 23 Dec 2026 17:52:33 -0800 (PST)
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr6493912a91.37.1798077152970;
        Wed, 23 Dec 2026 17:52:32 -0800 (PST)
Received: from [10.231.194.116] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm11984387b3a.4.2026.12.23.17.52.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 17:52:32 -0800 (PST)
Message-ID: <708f8136-5a65-41fc-96aa-d57c60a9b76a@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 09:52:08 +0800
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
 <b09cf5be-97eb-4832-991d-d0e86b015967@oss.qualcomm.com>
 <b455ac0d-9392-4192-9cdd-22c48c86e872@gmail.com>
Content-Language: en-US
From: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>
In-Reply-To: <b455ac0d-9392-4192-9cdd-22c48c86e872@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: IJi9hGra3QTsep9TL-TpYh1jHuyGjTx0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAwNyBTYWx0ZWRfX0yd5lH0SVTQN
 /JMJWMwmM0TSX6X3/ao7idLmutu8Jz2/JWfmWi6mObRnvMnU27eu3KwcHiJlvk/JXscyCT2Ib9P
 RzPEs+6Xx3St420em8pegQSKYpBVdR0=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2c7ae2 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=ZvhG3b_ojRcAPsNrEfEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: IJi9hGra3QTsep9TL-TpYh1jHuyGjTx0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAwNyBTYWx0ZWRfX8aSznwUdVsXU
 u9sQWHvxpx1DZQJuKTlMVBeV/mq+M00aUFIBkm7K2Rh6ax3khboIimKVmsoPrkHcvSrxqFuJQrS
 ZEY8NkDgl8NEFz9DMSQnttXV0cfcKeMXCqbdYieXh0T3XFqS7CYhZ4JhIvaWTMUbIVWHYAStqcu
 RcYh0L/ZJWEq04JnJJw5Enq82WTL7esGQn4ujmsr1LKlUE96UCiW5AxCJXzwTvE6MUPb8KXTNrv
 96LQpuxoixrB79ojxv+OhicmrKTvGZdmQ9C98EC2Jx8+5QzvNacPnhd0YCbyagueVVikDmjUfI/
 Y7yyDml2KEGqQ21gd6pGMVDd9Sc5PeNX9bVnSZcJFlodyKq+igzuxpy7vSXB+KKN7vgbH5Qxdvv
 lqSTdZWRztykbpOqMnp4mP+k+UAyW8fhmCnhn98yVsyPOpk3Nw8G30i/xkHQjVR8kUzAs44wM+J
 0zgVrO/06qXbbIqFgCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240007



On 12/24/2026 3:38 AM, Andrei-Lucian Bogza wrote:
>> Your fw not from linux-firmware? Do you try
>> https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tree/ath11k/WCN6750/hw1.0/qcm6490?h=main ?
> 
> No, it's the one that ships on the phone. I tried the linux-firmware one
> today, but it doesn't load here:
> 
>    remoteproc remoteproc2: Booting fw image lf-test-wpss.mbn, size 7734064
>    qcom_q6v5_pas 8a00000.remoteproc: error -22 initializing firmware lf-test-wpss.mbn
>    remoteproc remoteproc2: can't start rproc wpss: -22
> 
> Probably because it isn't signed for this phone, so I'm stuck with
> WLAN.MSL.3.0-00417.
> 
>> Was supports_suspend enabled in this test? Did you verify that WPSS
>> actually entered suspend?
> 
> No, sorry, that comparison wasn't a good one. It was the driver without
> your patch,so ath11k did nothing at suspend and I didn't look at WPSS.
> 
> Good news though: your patch works here once I add the other SMP2P
> entries from the vendor DT to my smp2p-wpss node:
> 
> 	wlan-soc-wake-out {
> 		qcom,entry-name = "wlan_soc_wake";
> 		#qcom,smem-state-cells = <1>;
> 	};
> 
> 	wlan-soc-wake-in {
> 		qcom,entry-name = "wlan_soc_wake";
> 		interrupt-controller;
> 		#interrupt-cells = <2>;
> 	};
> 
> 	wlan-ep-power-save-out {
> 		qcom,entry-name = "wlan_ep_power_save";
> 		#qcom,smem-state-cells = <1>;
> 	};
> 
> Nothing uses them in the DT, they just have to be there. I haven't tried
> them one at a time, so I don't know which one the firmware wants.
> 
> With those and WoWLAN enabled I did 35 suspends over 5 boots. All of them
> resumed without ath11k errors and wifi stayed associated. Most were only
> a few seconds long because the modem keeps waking the phone up, the
> longest were 23, 47 and 62 seconds.
> 
> This time I also checked WPSS with qcom_stats, and it does go to sleep.
> In the 47 second suspend it was asleep for about 45 seconds. Without your
> patch its sleep count stayed at 0.
> 

Great! Thanks for the detailed testing and confirmation. You can send 
your Tested-by tag, I'll add it to the patch.

> So the crash I reported was my DT, not your patch. I also haven't seen
> the data stall from my first mail in these runs.
> 
> One more thing about my setup: I carry a small out-of-tree workaround for
> receiving broadcast frames on this phone. I need it without suspend too,
> so I don't think it matters for your patch.

