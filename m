Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269108;
	b=mVZwAoEDVOnJ1kO4wVFqpKz2hhVv7GR2fhp3RW1UvV9WTFmanzZF+iJjQ3iPkLjbQXmU
	 OJMfete2YuYtsObEWTHxkPPPQmUYcaRB5GsS4D8qnzVgACg97CrllyvPOLBBprnCS8fYC
	 q3vM9fnN7H26sihj9bG4S5QPBHcuko49cNqqvZjdh4lOJNi7n1oqvoUHkpbV2uqH6Aksv
	 viD/J3M7s9FbuvDS7lQxowfc0T4jzBvWWCv3rhGk+IPDA9AUhcdfP0Ce29gOP3RF08A+8
	 HG79NrDZ8z0eENjCvTs/W8MmdGACHT192kpwfEuWYI/1ooD+TtNfeBaPd6YGUIkM4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=;
	b=5iIsn/kyD9K49CLSK7Qz6mLdBFZCPJqLWjwc5KZoduasOQ9qTHMDHJAY+9FuhVxK1NDR
	 BsoVI/t9Qwb6m6EsyNJLcaZsh2Wc5YcPb68iejQfFYYsbDjP3pAeCiVFEp+5+1MWn0151
	 M9/wSuIcXYH3RslcAXMs6prn62MZl8JOwBNKNz136rMWnEkwE8bfFJqJuYeW+vLPQo1eg
	 +SCE+jJ6vCITI8I9scR2xbLih/RppIaohjG1jTcqhEZUXLavm91nney+k6akWJ5VYbSiJ
	 HBzKtDFDH8uYWtcqRLDbD44q4nAogB/z3PktoO7gD9CR7ImeYC8MbE8sbBd34aZYRUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COTf5ECX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KtRawRXD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA324606A32C
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA324606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COTf5ECX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KtRawRXD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB1ri1745321
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:25:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=; b=COTf5ECXmOiStK0S
	P36WEJak7UX4Op+fX1PCpij10HI53/i3UuNFy2Lhc8jAKsF+TExoHvTRrvZz34pe
	RwzaGMTEUkeu0+zRzZUmCPiM4a2Ptee2CCnTV1a1kpU03a1507JOK06g4GeiR3uV
	OOv3UdsDQOf8AsymKiPaKZpJYGmH4+Vt9GCa2dUMLe+bRpbpeSJNL05iE/AdOLTo
	xFjQbEE4IzJEoTZl7CB1Q0XZiXyHuTGF6h4RRHGwhfAP9inHvqA1F1cJW/eHu5Nd
	R6RZz3LqT4ZWhNjyo/6IXy+t75ucEKN07Lw0f293JYsbUfi3qGWvV7sChct+egY9
	mFxhzA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gshr1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:25:06 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so2163242a12.3
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 09:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797269106; x=1797873906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=;
        b=KtRawRXDYLbo09xXG+o1otUeyc8KC2O803b4fqieQ/jZuSPieP0u8xuM4/do6prJMT
         VcosZ5Rof+ciG3JfG5wGNvfTyWoNCQtJi76ODTMrDWNMcPhqFzX1ediCeHcg0FgAla4A
         Id/D8D3/HFcUMjqVNLkhNtJ5cgMqoX/P7jDaK0cJ3WYEF/uviOQa3yPgWjnGC/R/7Ap0
         Y0uoICRgbHI4aMtBPJsoX1tYn3Swuxcm+twRGJPtpR97LZ6ECDZkIbuKG+Xzmo06pFIH
         5F9RtkZusB8M3ptNZdvuHAbkRLqC7f0EACl5DDf+d3gNa7PXAzcaLCdOp8WhKO9FPFiq
         bnPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269106; x=1797873906;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=;
        b=MJA4Q38iI01WOANwriOTHApAyQkZL0TjUCP/nfOxMDRBR8LY0ptLLlkWGBvUj3Xz05
         eCzuLiaG+X5n+/Cn0QtAR8l5exmyemlGe7pdjAkwv/2wYr4lJlnCN5Tk5dZkwQHrnMgg
         fT5NN7TPg6QIHpAlZOBnR3xk52iQADkt71XNAHUXtuPAH0O0F4K+KadVn/VBknr2nJAd
         05ZBV/dhcwYupD4Ay1FMLH2ydVDmAL6QOqkx7cmATQVyLPdga5IJJt9xl/Tg4p+VN4Yw
         6Bx/B5Z5E2pVc0n54UUzdlWFSWzJllfKGUot+5H39bRLZy3TV/uv7yrGI/dy/3KzYkSC
         Svyg==
X-Forwarded-Encrypted: i=1; AL+hErHvSCDfop+0vQU+SxulyKJ8kanDcyByN55zbXKShwLKTNwKe6ho2Ga1TXn9fHRlr8RpS4X0n7tU8asGeQesqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXpsUkqT94vCJBpqkcVLc9OqRq7Ogmcp5Kj3+NqhlJIqtgbbHN
	U5FWL0/Lr0jrzQl2Wf72CovY9ruNgJA9b4cIUJKegCZh/sTCQcPyZ8k+5qmubiFaN/UdXTyVSh6
	PUDQ6qtawAHQdRUXkLL+TMHf0oW3ZTBxaD+yFfkIrMrIuSyHHL2VsGNaGCNUYr8h1a4gsmw==
X-Gm-Gg: AZFdTZctFBOnBaAySHNue8xE0Z0tmDuMplZcJ6zCHl6bjrS4EiYprQALmXP+D8IV259
	1DCyWjhwY4R5LgNBlxsx2KiubVOHQJTwzp0nJusXzb0vx32ff8IbMXBoqp1SgAXFmlsJQdS2wii
	2xtAuhyX9dqn7w2es5H8qpMpL39ogCiCI3SH9vxuC4qIOTGa5updO9BLZS/HKThKYDR0aUbnLMh
	eCiDgNWGRcvjXEtd9VANPkDik3kERdM/AfWavUV1uB1fVtDuu+AH0boUQL34wwlkEFl26JL/aMY
	ELXmjeIgpckZVglIEyqNI9fH8yT6H2OnyBAcGM/OCKaKxXqfpWz/Y4hoQabg0EFXrCSOkY7OwP0
	TrVPAVBQydbziEOFU8wHe3JI3Va5e12VpMX5kR1FnRc886pm7TTK+PW+mp6O+2WgNoueT77E/op
	HyLVNw/lPWslIe2UJXobzzPeVfd/c=
X-Received: by 2002:a17:90a:1096:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8e9d2c24bmr3898590a91.1.1797269105936;
        Mon, 14 Dec 2026 09:25:05 -0800 (PST)
X-Received: by 2002:a17:90a:1096:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8e9d2c24bmr3898575a91.1.1797269105329;
        Mon, 14 Dec 2026 09:25:05 -0800 (PST)
Received: from [192.168.11.102] ([124.123.81.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5ed30csm932270a91.7.2026.12.14.09.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:25:04 -0800 (PST)
Message-ID: <15b0928c-aab9-44e8-8c74-88120ad7b388@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:54:59 +0530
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
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started
 vdev
To: Birk Skyum <birk.skyum@pm.me>, Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261020213505.31624-1-birk.skyum@pm.me>
From: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261020213505.31624-1-birk.skyum@pm.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX2DQF5MkjTJx+
 Cvo6Fjma4nE94jnnwCyde/k9zz78WQxMw2E6VXheMzKPIghQxvZbt1QXr4R7CMr9v2rCPp4GOZB
 TN5FwW5UxLt7dIPydTPHJpCGg8R95icDvFtbTteEuNDnhfQtxbOeuN2BkJKgGloWeui3S5Fsjku
 qby0Et0wSNBrTKzGs1pA8475GEWcFJkyvBF8AOBUTPJ8/hDDT+ZFKx55vukJgjeE7zEVBs7gVwK
 ruLRXJSVeUX93uvmROSv5TknH2mJFfYG/kKx4XzTjp4RGDUN8wlrGKh5hXbwgej1T/9IIs2zYZz
 w6h9MkhyeDL2TbqgW5+VnyoZjwxSbFm83hEtm/XIy6GkHCzstDVlRXY81+02gI0Rge+5GTmL+rK
 RsmLY0oeTR69iw2HB/9uB9c6bf7gVT+wZ7Ry6nuxJKQzwt6zGarn/BA4YnSqyLmg28oZbqsOix+
 HlO9DN0cCOMRXzFa3Aw==
X-Proofpoint-GUID: TvUQsp-oyQEfUk4_n_K9_wGK8ZWc76Vz
X-Proofpoint-ORIG-GUID: TvUQsp-oyQEfUk4_n_K9_wGK8ZWc76Vz
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b202672 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=WcLwt0pvHDAIUQ3iVSLIEw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=UPJr3-ETp5g8qtFvVwUA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfXy/VAXl4nc7d2
 ize4xdkrAqoghUielMpLJ8v82xNlphStIhjuAijxNyAVSJ4vaam/52dgqWOEjB9c1x//PjakHda
 C+sFyef9VAaID4RRLfGfQvh/9LMm+Co=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140069

On 10/21/2026 3:05 AM, Birk Skyum wrote:
> ath12k_mac_vdev_start_restart() increments ar->num_started_vdevs for a
> restart as well as for a start. A restart is not paired with a stop, so
> each one leaves the count one too high until the driver is restarted.
> ath12k_mac_update_vif_chan() restarts every vdev that is up when its
> channel context changes, for example when the AP changes the bandwidth
> of the link.
> 
> Since commit 18ae7d0cdd76 ("wifi: ath12k: Avoid CPU busy-wait by
> handling VDEV_STAT and BCN_STAT"), ath12k_wmi_fw_stats_process()
> completes a WMI_REQUEST_VDEV_STAT request only after as many vdev stats
> events as there are started vdevs. With the count too high that never
> happens, so from then on every station statistics request waits the
> full 3 seconds in ath12k_mac_get_fw_stats(), with the wiphy lock held,
> and logs "time out while waiting for fw stats done".
> 
> On a Lenovo Yoga Slim 7x connected to an MLO AP, the timeouts start a
> few seconds after the AP narrows its 5 GHz link from 160 to 80 MHz and
> repeat every 3 seconds until the driver is reloaded. While they last,
> channel switches take minutes to complete, transmits fail in bursts and
> group rekeys end in a deauthentication.
> 
> Count only vdev starts, as ath11k does.
> 
> With this change the Yoga went through the AP's next switch of that
> link, from channel 128 to channel 36 at 80 MHz, without a single
> timeout, and the switch completed in under two seconds.
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---
>   drivers/net/wireless/ath/ath12k/mac.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index 01f8c65..1b46723 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -11472,7 +11472,8 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
>   						   &arvif->reg_tpc_info);
>   	}
>   
> -	ar->num_started_vdevs++;
> +	if (!restart)
> +		ar->num_started_vdevs++;
>   	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
>   		   ahvif->vif->addr, arvif->vdev_id);
>   
> base-commit: cd026e68fdbf88b9cc522b76c7a9d92c9a41f709


Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
