Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707788;
	b=iiW9m6B1jH+TH4yGBosU0Ajfz4kEfcpCep04N53SSyQgOW63TNugSchHL1g56jYRAuUH
	 NAgSieRClEI22taVR50Q1jl82Qt8FAScNBgWwxFqx+6k1GofpN3J1kGqvliTvNdmzb3Cv
	 q9qJ09Xzt+QIfd3BLOvTdHTTFLwWOQXASbS8drjodYBNNDj2NEpvIoXabeAqM00vlDlxP
	 +DerBYv0bzCbYvsZp9O2dIk+FldS7rYfrYwYUPqARRdquZq8yE+zs9znPtnsvH8JiqHhL
	 ghYeTEjfwHb5Fj5e0azD7wbs3JsYbf+AeDnxnkTNW9jikFTNIVs91tt9yVsmOiauvZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZMXKQHXocqDgw2PJg9fOBRfV2wJbHfkr/fnJinUZvAE=;
	b=rdM27LG9gyhgOsiawdwYpFDypqvTIX2OOT8HaZqFGKDkf7YaPWdgQtb1F+MxpkmL/qba
	 cdU93AUd4q+FDsUpQ/vzPgEaDWowU/ppje/r/FPHwvaDtGF0iZA8/yctkraEoGcfPvdW5
	 t8Ixfvk6vlNhxiQsOgtrnAZfOk8LxzWvgSuyy34EUPluet4DgDlCishAriqE6j/CqFZbD
	 Z9E1XhUywl1kayXdWXPBXB4aHvDbC8K12kUE2tgkOJp5XCGh+m9GKd5QdhbOBk0kRtcXd
	 u2TjdIoPG8YtxYZlsm8IqaFjkJSbjA9w6IYaQc5SdXor3SN2SqsR/fcPn9kTyUhPNqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IEK5CP0g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TebcGNzh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAFD606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 05:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IEK5CP0g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TebcGNzh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NEdsG958704
	for <linux-wireless@vger.kernel.org>; Tue, 8 Dec 2026 05:29:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZMXKQHXocqDgw2PJg9fOBRfV2wJbHfkr/fnJinUZvAE=; b=IEK5CP0gn+m4kMLx
	/IkNbjvhNLMmblr0abLfnTld5I4+weop1JhmlInf2Bz4kwKNtweiw9ZwVGN1WI5Q
	LXn7HDv45787wucK2CHtY+dcOr/ojzgbAt/54J4xu62Bo1D2xJ+fXAzYjtnEaWUV
	9ye1ZMzwcp8/kdxEjTnVzazefVA26Ha0kgVwjatSWTmVRoN+8Oo98DXzMPKZU0Yu
	yYyMk76SGUK83GUETUJaf5r0jNkD5PioaRGn/OrNhSHEPKi1Bfn5t7jL7H8bQPqH
	BIjw4ALbo0pJcH/PrI0vUNhKr2GVyIlxAxq0w520FJhLvJVhm32Cn0OLXsRjAxog
	s3g07w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcskac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 05:29:46 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3846d5f54c1so4395665eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 21:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796707785; x=1797312585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZMXKQHXocqDgw2PJg9fOBRfV2wJbHfkr/fnJinUZvAE=;
        b=TebcGNzhHDvoKIFrEyJbibzkoaRjsl9rASowgmyTOxqB+lefjnr27QIUot6RJJW2RI
         Osgcayw6R/dxu8fiGHur3Rr5Kevx/K+8szJp4staXs8/nl51xm8zBw+PB2HhdEqRbi2D
         DkI0LahBZKFEo88I7tgv9ZgtdBNv6R+dXDb+Ud5R5UOZFEBtysSWRQ1JNvgSsHWZRp6j
         FlK/+3RdkRIo29xiv2Fx5vfaOWFuE7UvOTdnV1iElr1xlQelTb7TZ1JxAntWmHb8DyMs
         apcq89iHf8gowz5sT0a4XZpVOEjbT48CqKqxpvfHEyVs7Vy9yNi2w6URq4UuojtFhDLV
         x1HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796707785; x=1797312585;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMXKQHXocqDgw2PJg9fOBRfV2wJbHfkr/fnJinUZvAE=;
        b=tv+j0jr37dWQ7IRk8CqQMHE2uYvCUTybH6bFFR4dkqha5tCZT5lM8Aw/2VkV6dcbGo
         MA1oOopydpogYrGpR8CgP1JBvKWxYd2A7isQtZtGoI5npiNlBC4o8cJatnwMH7zawKuF
         B2g7non07JoiBFXu79VUvHaAHrZi0mwCb91rfqnfOk0mlDgmH1EcPgYeXofnASIswYOc
         1xzS2j9Y1hjSMJxD1T4qYB+jO1JA77D51rG8KuNJmJyIpJpoY3/HwPprzTchA9KdcnOX
         STfmzTjkPBiUuWjFPrSCqDB0uSB+ieN60/JYVsXfc1KoBRYIHUygrI9D0X+Qf48Xm3xK
         okFw==
X-Gm-Message-State: AB4q+uH//medF35XG3y0GfOFUQwFRUN2hW7D40nR7/mUp8xeY89Frgq1
	DvXkougTpzt8uYd9LFa2q963PRSsy/nthJjEmOv2pqUztwwlsjAml9c/rWipm5g3ItcpGSmjOIB
	JYdg0BcGfsL5oD8J1z9iwvUD9n6MTknYTfqT35ViMDEddqueLIrADaeZ7OmVPDz10nmi1Tw==
X-Gm-Gg: AZFdTZdnXi7ieXSkejwBUDshZsR06XyA6FSy2NHphS6v2Gg67UW6GqMKMtG6eOxRafx
	QaR8LY+vLqhtQPdKm1JxHsXH5Rmq3WEUiCz8G8MVzPDBXUj83e9XxQhGKCUkat8PKbH/RBMh2cv
	8H0mnG5YhcQLGw+JEjg5JfoVVsaKXguCEC35LVBFZWMN3P9L5KDOx2Je7LHOLi+zelAy6KsrA1p
	83LRObmdMDS/+LEr6ROeuxt4/9QzE1d5n23wZQIR0nnPINc9+EvVpe8mmY8ed+FfbcVBCDKgvQj
	IIty8NuzAom7cRRNe0z83Et8SeUoqNjP++zy9iePZNTX2bt2zRdy2Bk+CJPysVE2eIS3OnDcPti
	Lzkn1rNm3T140lzkGWr4rv93W+HeKNsrOToY7Ko3VHIq8AlFar0jifreNhBaI94Cuq1K+IMWleL
	X3ipvhzfK5Rupg5KgT5k0c
X-Received: by 2002:a05:693c:830d:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-3875212957fmr13080559eec.13.1796707784743;
        Mon, 07 Dec 2026 21:29:44 -0800 (PST)
X-Received: by 2002:a05:693c:830d:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-3875212957fmr13080542eec.13.1796707784198;
        Mon, 07 Dec 2026 21:29:44 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm74039690eec.7.2026.12.07.21.29.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:29:43 -0800 (PST)
Message-ID: <1dfc912c-8f4f-4536-8c02-4d281fc3e3b8@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 10:59:40 +0530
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
Subject: Re: [PATCH ath-next 00/10] wifi: ath12k: Prepare ath12k driver for
 Wi-Fi 8 Control path Changes
To: Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b1795ca cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=6894LGJ6e5N8ICe1c-wA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 384GI9matMP_Uy5E8ecluQ75D0Z_L5jI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfX3FuprGIpxOAr
 1d46ul9gd+nwxLgUJbW42jtWy67lF9wgXIAk3ERZaHobjIbbMWzfmpn/qCAmZQlK61JrE/caqAw
 5YjKA7pRGg3OfbnLaHfeaMNSfqyW2NsCtmN9lAhDkjNTORxh8uxGS9Akpz1+zmgsJZ2cpgAdvws
 waSN8c8NFS/mKqYPzOoROthzh7bZXalgvIkXXqeZjE/xHsX63PQw5rLPmrY2tNXa62RgWbzUWyN
 W6vakwsQzPgsZDipZ9gO7YOOKDA7VMR/FevTGPT7eW+fUfm8OhYlkJuoBRIIevjsIKrVYlzuK5z
 L5jDK2Go2WT4P4UXlBUDCodZXCCPM7kGkQbRNY9v5TPmezxUXaxJ8PeNq/zhgiMQ+AxWOa6uyxV
 A4HmSHXkhzo4GIdavBGNbitx99JTe59oAsFdlM7oL9UqaL/OfBGfn667SEKUD628Nu4CdNx+4Bu
 rDgPHeCjG4Jy9BYcoUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfX2j2j2PponUeO
 SxFeYb5FSRgKgDNZoekzCmLqCib/CyRFoCcrsjv334mrGah5MWS0ZKw4fback+ruPVa7F2h1EUM
 FZkeCWvwbUk4Lg1FqilzPh6IbqTAYrs=
X-Proofpoint-GUID: 384GI9matMP_Uy5E8ecluQ75D0Z_L5jI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080021



On 03-12-2026 10:06, Sriram R wrote:
> This series introduces the Wi-Fi 8 (QCN9575) control path peer management
> and association support in the ath12k driver. Wi-Fi 8 firmware introduces
> several architectural changes compared to Wi-Fi 7 that require corresponding
> driver updates:
> 
>   - Peer lifecycle management is now architecture-specific: Wi-Fi 8 requires
>     its own peer create/delete path while Wi-Fi 7 continues to use the
>     existing common path. Peer operations are routed through arch callbacks
>     so each generation can provide its own implementation without modifying
>     the shared path.
> 
>   - Peer ID assignment shifts from firmware-assigned to host-managed: Wi-Fi 8
>     uses a unified global peer ID space (sw_peer_id / hw_peer_id) allocated
>     by the host before WMI peer create, eliminating the HTT peer-map event
>     wait that Wi-Fi 7 relies on. A global_peer_id_supported flag on ath12k_dp
>     distinguishes the two models. QCN9575 does not support peer unmap event as
>     well, the corresponding link peer deletion will be handled in later series.
> 
>   - Peer create confirmation now comes via a new WMI PEER_CREATE_CONF event
>     instead of the HTT peer-map event. A per-architecture map_event_required
>     hw_param gates which confirmation path is used.
> 
>   - Multi-device group coordination requires CUMAC (Central UMAC) configuration.
>     The driver selects one device as CUMAC via WMI_PDEV_SET_CUMAC_DEVICE_CMDID
>     during hardware group initialisation, gated on
>     WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT.
> 
>   - Maximum NSS capabilities are now advertised by firmware via a new
>     WMI_MAC_PHY_CAPABILITIES_EXT2 TLV, allowing hardware chain count and
>     firmware NSS limits to differ (e.g. QCN9575 5x5 hardware with 4-stream
>     firmware limit).
> 
>   - AP self peer authorisation is now required explicitly by Wi-Fi 8 firmware
>     before traffic can flow. The driver authorises the self peer during vdev
>     bringup; this is a no-op on Wi-Fi 7 (confirmed with firmware team).
> 
>   - Management frame flow queues (MSDUQ, MPDUQ) and HOL queue parameters must
>     be programmed by the host via new TLVs in WMI_PEER_ASSOC_CMDID. Four new
>     arch ops (peer_assoc, link_peer_assoc, get_peer_mgmt_flowq, get_peer_holq)
>     allow the architecture-specific datapath to participate in peer association.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Madhavan Ganesan (1):
>    wifi: ath12k: Refactor NSS handling to support firmware-advertised
>      capabilities
> 
> Ramya Gnanasekar (6):
>    wifi: ath12k: Refactor peer handling for Wi-Fi 8
>    wifi: ath12k: Introduce ml_ready flag for ML peer ID registration
>      tracking
>    wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
>    wifi: ath12k: Authorize AP self peer and use correct peer auth mode
>    wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
>    wifi: ath12k: Add dp peer assoc arch ops and mac integration
> 
> Sriram R (3):
>    wifi: ath12k: update peer index translation and ML peer ID allocation
>    wifi: ath12k: Add peer create confirmation event support
>    wifi: ath12k: Add CUMAC device configuration command support
> 
>   drivers/net/wireless/ath/ath12k/core.c        |  72 +++
>   drivers/net/wireless/ath/ath12k/core.h        |  11 +-
>   drivers/net/wireless/ath/ath12k/dp.h          |  92 ++++
>   drivers/net/wireless/ath/ath12k/dp_cmn.h      |   6 +
>   drivers/net/wireless/ath/ath12k/dp_peer.c     | 171 +++----
>   drivers/net/wireless/ath/ath12k/dp_peer.h     |  39 +-
>   drivers/net/wireless/ath/ath12k/hw.h          |   1 +
>   drivers/net/wireless/ath/ath12k/mac.c         | 309 +++++++++++--
>   drivers/net/wireless/ath/ath12k/peer.c        |  65 ++-
>   drivers/net/wireless/ath/ath12k/peer.h        |   2 +-
>   .../net/wireless/ath/ath12k/wifi7/Makefile    |   3 +-
>   drivers/net/wireless/ath/ath12k/wifi7/dp.c    |   4 +
>   .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |  98 ++++
>   .../net/wireless/ath/ath12k/wifi7/dp_peer.h   |  18 +
>   drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +
>   drivers/net/wireless/ath/ath12k/wmi.c         | 433 ++++++++++++++++--
>   drivers/net/wireless/ath/ath12k/wmi.h         | 157 +++++++
>   17 files changed, 1270 insertions(+), 218 deletions(-)
>   create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
>   create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
