Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228954;
	b=pd7miWS0/rFbfzjYgAj9bieBdJtkQU6lU8dWhrm5lkptZ4dOQDy4a8cgTGQ259Q2NDtI
	 vq27ELYc+OalEF3fvn+hdkkPBSJhiACWIeI8Ri0dIauMVNl5ByChPpHaQTF09KOdPemUr
	 Wufnk8qyngAhPqkP7G3fTT/27XzpHl0nFeHeZWJhsilloYCgSC6px283kAr69wkGPaIYv
	 8GOx9ZINMES++GLBUExj8DWd73al2pfmRUJIHFpmOK+LsBi2vU1XwFVdeyoEldH3Xk2Nv
	 eXQ84rLCQBZMY9OCARVtJvabIBiUl+rJN0CINHn87bUJE8Y87SOeGIZGG/REswwQaNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uUf6AtEXiPQgjKJ4NAivHa0s54RFstCswCvWxS8fBh4=;
	b=wIajq+1cn1VJMiVZxlAS4UTODXlFudE19L/rnsnJSg8iD2HODN3CwSboLqTuszbVfkyw
	 CFIcLhB7Rdbqt2h1bqlxALTVh5NDI8hZFbD7PJJQxnG03rbzyWXfUTYEoHfkGqYQ96LFE
	 qtCpKCiVhdYjn1zVCdXDWxzeGIF2kAgUc9Dp+D8inKL5NKM7vY/PQVwydIwiVW24CL7z0
	 erUSw0/oTJGvSXhDlR2IJsZ1n2PsYP48DDtcRo9IBNbZejw0tic9cIK1nIwKRKG/mMOgR
	 oqDMt/PQahykfuLga5iY4jPJJNQ/JJxgphw8qRocWH4rinfGQaU8udZvUqUpOZmghiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dR7JmbGJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0w9TWLJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CBD606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dR7JmbGJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0w9TWLJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3espY555615
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:15:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uUf6AtEXiPQgjKJ4NAivHa0s54RFstCswCvWxS8fBh4=; b=dR7JmbGJF8fU/4L8
	3cr+4q4Z9jmpf+oX4nv7OW+BOvpHQYfoTsPFXEAvVkUWsVBFUfIr1+jYgXrHkRcs
	aFjtLSvnmOYcYiQ6NaBahQla01wGX0Revm1Xu8XmVAhK52LT1PkAWJh+AHDkVwk8
	JWlVEbnL6F4Pc8ibS5hFYXQMXNl4MT2xnAGnBRMns9WgrHLQgNEOJioc355pLshm
	UNtvoo8w6cQzrAe6IGxMC0O1qdjHE1EJ4KrSQzC5OtoiJUVRXWPz7aXISGJ+p3lx
	17UEu/HPbHFso9db2+IjGc5vz+godbTN36dCg6zYrvtbnaz06iYWUCcOP5qAK8Od
	hYnVng==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt4myy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:15:53 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso2227944a91.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 22:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797228952; x=1797833752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uUf6AtEXiPQgjKJ4NAivHa0s54RFstCswCvWxS8fBh4=;
        b=J0w9TWLJt5iVfo1Hya8ZCjRoQvFtHyZZx4kPmuDvLyF8x19IG2aMF2B25tCgTzqprz
         QWeXwuAQR4Q8+mehs69bTTxMW/jMw+fcPvu/++l9v7uGFZaHJIOUvLGwc5g26butOQpb
         G6jnry+wnvmQiqnZoD6lGbMY4Qfw0/L0KX5q3rJk5d4blg1vtt5SZmHM97Q/X6c1ZtSo
         YsMFFwqucwU+qelEhE8yECpUydcdmMOI+z+hw/qW8l1M1i8/SkjdlEKWcyp8XU/xcm6H
         43CBkHykrxtSrLzFT23rnZa0SJLzmujCyvOEjCWM7Dv2ufVAy2s6Y87jPYRXdcltv5Pm
         c1xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228952; x=1797833752;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uUf6AtEXiPQgjKJ4NAivHa0s54RFstCswCvWxS8fBh4=;
        b=xNAJiEGxTyrG/jJNIyqP3PE+NqGszxTdB1hDr2MO8I9QEb0nv+qIHTfibgZL6IL040
         13T/sRrhZP5w9Gm2lrwUAHD/3om9qcpWtjgE2+GhBpILSoFZPv56wR/1A205wXNewVQd
         xXrIK5j2PG/YtdGzp574u80nVWfSvJmXNxHtM4TCzapHEmrWsLbMKJLaOOvFmKh5L3GP
         CtrtHmfz1gZPdvBwndZozAkziy8STf8M+L67RoCvdlu3g56qGXd/ygr8JoSA6kxzKp/u
         D6SMvJ3lz0QcqHWQIesh4+Z5m/lrRPAHP/gm6WluiDQK66Ztnh2ZRVADMrZJX5MDSO8K
         3uVw==
X-Gm-Message-State: AB4q+uEkS4stE9drScRMQt2QbMeBrjEENugnoqI7RAW07lwgvp5MoEm6
	rS/6NnaXU6EiEuVEWTu4CHkQpJsbemGu3E0HXYOXVgnH9GMtE50VoHqFibtSWhTIUfpE4/bf7PT
	+G/26zQTTe9hzSN1aRQ/FXtyAeuEGyuFvIvAqLcWj8/WwOj9LtOWj7Kyfexn3cRbVV754ka3LL8
	/+a+GO
X-Gm-Gg: AZFdTZe6Z+ba8HCMr8lme6DuoNZ6LrN/iT8l4+m8SFkMigZFiDnuL5Lj9ST5FL2xATB
	rHQFl7qqY0LwhxIoJcY8ID5yavvzGvKpH2kderO+Fhx7waKXmTy6YAQW7XPH8TGXh8kWEknqCsj
	wWK1cqS+pXB2240vgNMycXFWVFurLR6eV45OyJ0iFjn6Yne9meAAD1v8WV50yV19t67/jwwok1h
	T/0N91uiUZjTN+fZyuvZhLB997I5Hx4HKByPDLP/MmgfI9ZTYIM5s6rkfUBMYKPAxnVV69j3Jf+
	p3vJhRoS4s0rnuSPKdy7D4j+Wz2vWci5JhioBt9aNv6k3VylTZsprDBLlAmGzs51YtBwXOTOZ2d
	0QDkveoOY94BnsL7VliEFdvchExSZubngo4UlFUg5l47P985cx053Y8b2NgCkn0DTwCeccqAYUD
	lZ3fmKvFmUw+lLYkrApwHUSbpd8dQizGds
X-Received: by 2002:a17:90b:39c4:b0:3b5:6bbc:43c3 with SMTP id 98e67ed59e1d1-3b8e06d80a5mr5003534a91.45.1797228952289;
        Sun, 13 Dec 2026 22:15:52 -0800 (PST)
X-Received: by 2002:a17:90b:39c4:b0:3b5:6bbc:43c3 with SMTP id 98e67ed59e1d1-3b8e06d80a5mr5003514a91.45.1797228951792;
        Sun, 13 Dec 2026 22:15:51 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm9207862a91.1.2026.12.13.22.15.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 22:15:51 -0800 (PST)
Message-ID: <f4391d71-5b06-46cd-9312-3d475d8134ea@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:15:48 +0800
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
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <YaMqv8hcdyG7wvXzU0PvKiXimfTGLYy62IQGU9pCD7uQsFpYjTa7IB7IlpCKdxIHQRxxW3rZJxLrqLebsvGElVbjxdolQzxeO4YBq0vBbD4=@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1f8999 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=lrX1RpwnhLfZaXDbEJcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX1rh3uxH4SgdJ
 XIPz/Jl0Z0KsRjxRjsmDOLt48iTsWgSYuXlP6h0XiTS7UAncAGJ8aakjLcNSSPXPxuOk1mBIAUQ
 keECS4/3yZmWmnSsAVJNaRAz0xI8GOwqxPn8Acn0vDa1gACVG0eoC2KgVmIJTBEoAO32BtcwTzK
 zgFl1Mt3uIWEykX1axNN7rGVFGTEUg827FZKNG/qrjtmkOQilk6WKgIZ4GuahFvCCdPV0gGCsD4
 PXoHYKVJew2he9JGFYc06+9a89781/nuQzJQrIQCYLbtApXudRtDlF2lACwY+kC9PfnHncuzQmr
 8j4ydXQ6/x5IuLnWPi/QrsN3oaRHBrrEiTlq1gOT60xUW5strnlY1R3olDlLCqATeVRlXUKklWi
 GnKqe89qYXQrruig4ibFykp56Giy73K56SDS4UedaaaWh4KXgL9uKIJEX/5N+PvvtxbTAMV/wFw
 rgK5dJ34sntFunj6Tyw==
X-Proofpoint-GUID: 28KuRZqYOz2wWacvu1CVvbQmFjYxRCSy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfXxDemCw58OZB9
 WuPs1RlNE+HRhPi8oga6BFN1axCMlxmR8UTz8PK7GHvbahtoNra/J+rPTI7eF66/MIDHMe5NDwP
 pIwJA+LPjrPIE1h7+vDp2qXJEPIXiYs=
X-Proofpoint-ORIG-GUID: 28KuRZqYOz2wWacvu1CVvbQmFjYxRCSy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140024



On 12/12/2026 1:52 AM, François Bouchet wrote:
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
can you please try

https://lore.kernel.org/all/20261020213505.31624-1-birk.skyum@pm.me/
