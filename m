Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625615;
	b=KdplEaHIVux7BfLYgbpTzhwb9k2sBwt8BsQs6u+jxs39Sr7OT0RhEFdzAs7OfF95y/E6
	 IbTB1Fy0xIfVOZ8LnKIPGZ19krJLJkkmjIMqo5V8HmGgTClsLqqgafyZW98xW/gvO6vc5
	 Javm8WcoHKx8UBTzk1SqVF8zJJJo6YhnLJUNl7gr+Obqpn1qp9DlhRswhpvWGk5o71FLh
	 U9KMitCawz8FcwDh4QImD1LYX5i7EVtKG1YiRRnyT2ptf5FdEwpoXKwJXrLn/b5U+yA6I
	 bCCTHPr7pACa+8OU7N/IU1A+bJXecjFvZrZVq5z9JKYv7nYGeEujlAQKyPu9qfFIYtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UH382b1H+f75ungQ8LWc/BhFEavB/e90QcLk6tfYggs=;
	b=xXOMb5haEUBRFzvmbS8Zl9tXPL/vKRXeQp08XGspLd/ggoAZU9cmKDktPqkwEKvuvRyo
	 AOMrTbthfTTdhWmHe5acY5gmtFeivMDAz3HKN3iRH1zyvaLBUOear2PcrWd/jN+DraOIh
	 fn+Apar12GTYSbsn8YLUeHAa7jB/GQS9gbgl4YIdUG+UuZ0N9upMEvhQSEH+rgpzn2xGp
	 biPKSdY7/CtJ6+82veIaoP7gtqDPKrBZ13ImIp/9vaPDUOafUTLfmNAJ5Xwg4sC+wjjOK
	 Gu0pEk+x6HQf2P0zGNkJ0oDXFmmB/Nl9Hzu5upB0tYqbPYMCRyNTVeJavsJPMccDNtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pmTX1YD0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VQViBY8D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A681606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 06:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A681606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pmTX1YD0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VQViBY8D
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746cpv4167369
	for <linux-wireless@vger.kernel.org>; Mon, 7 Dec 2026 06:40:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UH382b1H+f75ungQ8LWc/BhFEavB/e90QcLk6tfYggs=; b=pmTX1YD0IIlBKuYr
	R2ezaNXs5VkG0+0J41jeCE1T8DHkvU87txY2bxx//XlaEPCV0V9HzTMy4u4ypFM5
	IOZAk6UwgdgRzmiC6mgNCu9Dp/USYeNMoqhoyyisD29rtWz6ASQu5bJQxAjhbacy
	LFyTTxW9fft1y7EnboH1IT6q91aPCDPUVE5dNqkjpX6WrBY3ZCS9KnMoUu3hsH07
	oSYPphlWENefQbk1OlgCzPlv+Y+2IyeIFhLDUSaCXxpYNyFItiMz19T5cJG6YZhM
	IhpfnigDFD0MZpXb+N+1OnvzOSzP9QwVZ1u4itDKmUpbO+vToXFPQFYJGciJiRil
	xJkK0g==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr5w26-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 06:40:13 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so1980471a12.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 22:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796625612; x=1797230412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UH382b1H+f75ungQ8LWc/BhFEavB/e90QcLk6tfYggs=;
        b=VQViBY8DFupR8LDtfioHtywg4HnoSUto2qRrKITFuhF+Bm5dcRMCW5LGZVdmjnOd4e
         NLBPkbitHwZyQBzQIHOpwaRiT2wg0h2of4DCIV2JKiJV1zqig8jx6LA/1xxm5AP26YoH
         fvYWVBbwvltBKWukE0Rs7pGVZqXDVaNJnL5flVVlViBusboKwVa9nTNGCR5GjomRXx6S
         rw5z/FuUGw2qPb4k2uLrG0azKFQRwijYC+SzUEJhEH4cqfgmqctSfxNZVDzQUPG5lxgL
         NrIqiIcZ7TfVrhkK1AVc1o6ptzwP7m8Xv++YpDZR46o+Bbg1BXD3tjp+bFLh1RjPBLG7
         XiMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625612; x=1797230412;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UH382b1H+f75ungQ8LWc/BhFEavB/e90QcLk6tfYggs=;
        b=2X1PlIajF1ZdP3lKFbrj8LxcvGBCIwCIxR7UiRrDjG3694CzwN/bx06iQeQutaavHf
         es3S5HK5JBmzOvqz3UeccdquMQE2Mb+rhg7fbgeGmJDlXqjWdPJKwe+MrpZG8rFAOoxD
         nBZZ6/k6+ohXUeaoxDUQZ70IMvxsFtw/lKMiZ48OOnU55o5r2Kb7LbtpiyIr5BremqrB
         K/xZnZVTnFgI/cuhGyUku2IOK+gWXwrBb9tMk127ryY51UqsgKehcnZGYDszM8QzTlHC
         bI6nnD2Tt6u46AmazEJ59iGsPpUhXDIh0+AM4Zvell6dS00fB4c8fWuWcd+Nh4M3ksKe
         oZVA==
X-Gm-Message-State: APuU4Z9BJ9JNe2wWlotQZIgd28S6iHnLc6X4BYnNgDxSHatdgW+D5erB
	C+Yy6XVMFhz79H87HplVxzpyfh2EdhhI49Dr9VDjwv2FAaerP5mPfv8M93mB3VbFo6t5svXyGfj
	JpY/pHADTeRLYYQz4Yxxvw9aUARIO2STZPK9ooOwtaZHoD3KUrI1QAoxOJrlq0o3kQX0pvA==
X-Gm-Gg: AZFdTZfnlOWi6DoFxsvs6HH/x8F1MasdzGoD5Ns4+XjOHAO0JobKHZCY+dm1Cdz3d0/
	CgiRtyQK9iuS/6hWiAYgi/cG6pB6njuORWSHMyMFu47/1BMo1RVJPPcipCc1x32T6H8lklBANdp
	NUByQFp/+z1AUrvYpnMvJH4JFnVKxgl/ZJxGPa9K3QjI+UDtf7WZ3tno8ELQuvNknDMPj0/wrOx
	bdwd30xC/jO/m+UuXC7OiLr76Mb90QNKB//vvz40PDhFtm6h0Qob2cHA3RCCxLYlAcDkd9M5v7c
	9FE3mjUgk8boh2Yei2Fyil14Yc5h/ZEKwdGtzwqXQz+RRlAMF6aDZZL6BmwqqWNvZ6nrNdMpcvT
	kiF/7ptNLFkxn9tmsaNi0XNjzt5q1MEMDoprai8MDtMZKnsEaOEiqfq3pgW6XWkX8QY79zia4J6
	N8WT8dwgzsyd7te+qZed1fw5qZgnNRVZn30vQGam8/vxs=
X-Received: by 2002:a05:6a20:da05:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-41562b162bcmr9782643637.69.1796625612041;
        Sun, 06 Dec 2026 22:40:12 -0800 (PST)
X-Received: by 2002:a05:6a20:da05:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-41562b162bcmr9782628637.69.1796625611479;
        Sun, 06 Dec 2026 22:40:11 -0800 (PST)
Received: from [10.133.33.70] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123564738sm4347636a12.6.2026.12.06.22.40.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 22:40:11 -0800 (PST)
Message-ID: <4a868d99-9cb0-40ae-8863-692b2a82b375@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:40:07 +0800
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
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: q3a5Ykm6_rJKFr5WcC28Dq0QiSPQwXmI
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b1654cd cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=9GT-EVkoogRIvohf1jIA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNiBTYWx0ZWRfX+e8bE19ny3SS
 rft3sGbbU8BD9VCQLncUSvUDMQHhW81kaXVF4miBABGQpZcX2jBYjTFOCUzqLwarfIvqCFkNcwQ
 qWYtf+hfHe8eHli4HjFVGG9WOOeYODvAK6LHRj9/DH8gFi1MGaJYXycW+CJXGiEYaFL0ofEmxfO
 99p/6vb9cBT2cTAVjCs5FmaSyhUooxAdn3IX8ts+/duFl/ltKTOPzyEcOmC1Q+OlqRnLHba4JqQ
 /D6QrI17ELJZEmqqlGo3y+363CtROFwv/ZziPoV+HZNMqW578W9KbK92bkWCovSGIT2V4By9t0C
 OwAkKQsFeMReTqcrMTpqZ3OWuoAErotDmxgTXwPeGiwe6Jeu1qfZcbRw0QI6ddlMREg5vGBGVdM
 H7LZhjb4QbLtcGqGH9lvG7TzR/hLGYU4v4DIZTopm1/MNHf1N+lOZLKJpIpVZ2eBa+IKuExoZub
 TBF0ijYNl3yeNeCNu+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNiBTYWx0ZWRfX+yFSMGeexP+e
 MkMvhbEp2u2jR9Ly5Dob20hfljKVGspYUPUy5EwBw94qx6gjrM+yLxKYIcu5+VQkn23Ov1R6X7a
 DTzw53FfYE/Gadj1FjVOQziN5dz9RCA=
X-Proofpoint-GUID: q3a5Ykm6_rJKFr5WcC28Dq0QiSPQwXmI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070016



On 12/3/2026 12:36 PM, Sriram R wrote:
> This series introduces the Wi-Fi 8 (QCN9575) control path peer management
> and association support in the ath12k driver. Wi-Fi 8 firmware introduces
> several architectural changes compared to Wi-Fi 7 that require corresponding
> driver updates:
> 
>  - Peer lifecycle management is now architecture-specific: Wi-Fi 8 requires
>    its own peer create/delete path while Wi-Fi 7 continues to use the
>    existing common path. Peer operations are routed through arch callbacks
>    so each generation can provide its own implementation without modifying
>    the shared path.
> 
>  - Peer ID assignment shifts from firmware-assigned to host-managed: Wi-Fi 8
>    uses a unified global peer ID space (sw_peer_id / hw_peer_id) allocated
>    by the host before WMI peer create, eliminating the HTT peer-map event
>    wait that Wi-Fi 7 relies on. A global_peer_id_supported flag on ath12k_dp
>    distinguishes the two models. QCN9575 does not support peer unmap event as
>    well, the corresponding link peer deletion will be handled in later series.
> 
>  - Peer create confirmation now comes via a new WMI PEER_CREATE_CONF event
>    instead of the HTT peer-map event. A per-architecture map_event_required
>    hw_param gates which confirmation path is used.
> 
>  - Multi-device group coordination requires CUMAC (Central UMAC) configuration.
>    The driver selects one device as CUMAC via WMI_PDEV_SET_CUMAC_DEVICE_CMDID
>    during hardware group initialisation, gated on
>    WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT.
> 
>  - Maximum NSS capabilities are now advertised by firmware via a new
>    WMI_MAC_PHY_CAPABILITIES_EXT2 TLV, allowing hardware chain count and
>    firmware NSS limits to differ (e.g. QCN9575 5x5 hardware with 4-stream
>    firmware limit).
> 
>  - AP self peer authorisation is now required explicitly by Wi-Fi 8 firmware
>    before traffic can flow. The driver authorises the self peer during vdev
>    bringup; this is a no-op on Wi-Fi 7 (confirmed with firmware team).
> 
>  - Management frame flow queues (MSDUQ, MPDUQ) and HOL queue parameters must
>    be programmed by the host via new TLVs in WMI_PEER_ASSOC_CMDID. Four new
>    arch ops (peer_assoc, link_peer_assoc, get_peer_mgmt_flowq, get_peer_holq)
>    allow the architecture-specific datapath to participate in peer association.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Madhavan Ganesan (1):
>   wifi: ath12k: Refactor NSS handling to support firmware-advertised
>     capabilities
> 
> Ramya Gnanasekar (6):
>   wifi: ath12k: Refactor peer handling for Wi-Fi 8
>   wifi: ath12k: Introduce ml_ready flag for ML peer ID registration
>     tracking
>   wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
>   wifi: ath12k: Authorize AP self peer and use correct peer auth mode
>   wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
>   wifi: ath12k: Add dp peer assoc arch ops and mac integration
> 
> Sriram R (3):
>   wifi: ath12k: update peer index translation and ML peer ID allocation
>   wifi: ath12k: Add peer create confirmation event support
>   wifi: ath12k: Add CUMAC device configuration command support
> 
>  drivers/net/wireless/ath/ath12k/core.c        |  72 +++
>  drivers/net/wireless/ath/ath12k/core.h        |  11 +-
>  drivers/net/wireless/ath/ath12k/dp.h          |  92 ++++
>  drivers/net/wireless/ath/ath12k/dp_cmn.h      |   6 +
>  drivers/net/wireless/ath/ath12k/dp_peer.c     | 171 +++----
>  drivers/net/wireless/ath/ath12k/dp_peer.h     |  39 +-
>  drivers/net/wireless/ath/ath12k/hw.h          |   1 +
>  drivers/net/wireless/ath/ath12k/mac.c         | 309 +++++++++++--
>  drivers/net/wireless/ath/ath12k/peer.c        |  65 ++-
>  drivers/net/wireless/ath/ath12k/peer.h        |   2 +-
>  .../net/wireless/ath/ath12k/wifi7/Makefile    |   3 +-
>  drivers/net/wireless/ath/ath12k/wifi7/dp.c    |   4 +
>  .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |  98 ++++
>  .../net/wireless/ath/ath12k/wifi7/dp_peer.h   |  18 +
>  drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +
>  drivers/net/wireless/ath/ath12k/wmi.c         | 433 ++++++++++++++++--
>  drivers/net/wireless/ath/ath12k/wmi.h         | 157 +++++++
>  17 files changed, 1270 insertions(+), 218 deletions(-)
>  create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
>  create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h
> 
> base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
> --
> 2.34.1
> 
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
