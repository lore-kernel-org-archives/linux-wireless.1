Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225650;
	b=2kDXOQZs1ZosJ2tFa8ny3t0rWbtyvhP1Z0H/QC+oK/D/1/0ey7d7vie4AtmyKu915gAV
	 74Q6PgRGtfmGVwB2xGgx832xUnsAXBH8369bpTkOrzkQ7gN4cDaDo3BbBOTwXwlqAww29
	 Q8ZftI/UN8607Ftelf6Wwo0HSEI9qC3p9LlDhPtVIQJD5Jc/8pO01IMscH3STh9QVQn41
	 ejT+ueUqofMwBOnqmTWhrqB7UtbG3WqOo31c2w9VuLr6SFoGrTOms7FHS+2gelB/NUyA1
	 O4klqZJ+MpcR+/Ak+QWb4z8aEwOQnH+FEl1WT6sQV+W9DECItw3Z1EFMQJ+aJug6BFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=;
	b=BAXjIG80Big9pGfwVw8N5zoTgI6eNVha0hhf1bQ5ocrJzA9BvZfScN3hbBlORh0ugMO+
	 80sdYDi8xx8cnFNv0ftwzTYi+Pj+chXUf6SmNhz8i3IGqkB7ws3BN6nKdnvcr5kgj6Mg2
	 Hg+ZHz28Uqk7D85OoLDc7cCCukTAV54s9ZzAQE1vtvCEchD/iwbZskmOV6m/nWAjmnS4f
	 rmmbC5Q9NZCpdi2pidFOzuskeI+foguSLd4ly8a/Kl+NTNoZtCdZIhn0dOZisqmuAxPwR
	 eWKlC/bZrSQNNuj955e7be1wvzh+6fVdXnkmNCD6wkknk67Bx5OBqVk4RjbBSnp5Drw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kWDsNtlM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SsSWK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A86606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 05:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kWDsNtlM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SsSWK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fsuC2901180
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 05:20:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=; b=kWDsNtlMr+ffHf8z
	8+jacdJL9bsHsrC7ta8GHb7mbFToaF2zTb8lfY4pf6LthEwMA/ZKEM4lrnAdPuSe
	oE/hsnbWDfpQpLVo5ABdWr8pSq57t8pesr+YE+USycdR2of/8GkgNV3WvykU4rpQ
	cKoX1b3pQK9m1eSmjAwmUeA0GE0FVE2XnPPm58PZCgNMW9sditoUMtir0MCRLXS2
	MRcwn1tOJE7WQp45dTGX9tDW2lhAyOEb6IP1gKH30lDseBXf1la3D23Dbvy736P7
	k+7FHy+6fl6SxPA1hoviSfl/Y3B0j/bkRstMYQiXfajWzdcIhytYhkmRDnwsppXn
	IN3sQQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqvee7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 05:20:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f022026e60so27628445ad.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 21:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797225649; x=1797830449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=;
        b=Sn9SsSWKpF+KxlHaN+HOcX6tI4oKvYug78WHGKea/zbxuTAw7CTO62od28Qi3ONWWf
         +5wCMQnsc9iAjvlqzB2GIk5Sa01afEp6TV3djOJcnm+drUMFb7I2M7HufooPE2BjPORL
         A/3dSAObw47QW62hZlSDB54mQ6qYC04mB7mMiM4+EWg4tFVHokwrf7GPBn0RGxKuuN3w
         ollJRZ3btG68WVkN17lQcSEcla48KE+TwMablKLkMxACKKdQacVYFYI7ihx23K2d9f0n
         GUzsjNA2drRyBT20GkuJr4qN4OFdiyOlCL9RTvSBhiofQf1V97wvaoSMJiWNQKFzfudw
         xAeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225649; x=1797830449;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=;
        b=Y52DHidYRh2y87GkMO7UdPrGULdIKOCDVVXyVqy1oCHjETOuqRwsJaMvHtafecC2yO
         z85jtrpunAXmuMb+bjTDuEAIipZVTN4ExQQjo+YIltCwxwh0BVxpo14wFAbyfNGmurEX
         lYcQb9PGFhCX3fqnfqVuE5hAOLg2fpVjygAm3k4cZrIuSItCIIQxHrYjSIein0oqQY34
         Ms/s5I0qdhy99n2PYXl5GeFpnWExiy6UA7Y+xIY5CcHwHfBYE7dRlpMizkl/bAu2Htxv
         St3HNE+JPTNychYiYPegQ6AQY51p5xhtJyS4jiFGBXXBf39+mZdxeBh9QhhaGm7FBTaq
         Dz1A==
X-Forwarded-Encrypted: i=1; AL+hErFcZJ/DWKa5fGoLMCtinxWk9CCA++d0IriuEcHKb55ALLrSpvC4Dmdc5fql4IhyCQ8uPH6xq8aezkVIWi91Pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5wornRyzZ18wR6XThk+RPOuxzWFQQI29oa9g7CvLX+iNdvfYw
	ABdc1fY8LS1fV9ABhydH+t5iXZ8lR1O7AtzLN8zLipXDD7FcC8j9JSvJ2RUyCvTtUrbRyprUiq3
	EAZWAPLaFgsuTOTyYrBaoYIhHPy3l3WcJ5ZLU3dfOK4IrHDuZWP1T0sS+TedjVFfgRwacZA==
X-Gm-Gg: AZFdTZdvGSccxwvCtK6C5MEfxWRK6Yv4XzL3KUyCfZt6uz9DfZQ5N8Pw9zVWx6lJwxK
	Qrg/wqm16ZaKaoiLFxZfMPmx3zgMJwc8iNHqx3ztSjUz5HIu6ilhMKtAzIXyCNGOoTNA1TtC79/
	aXqkFznC8w8w60YibOb8X6CWWlk2a3FIwFDg3afVPCKEFu2mTGOh9GRjo1jjO0wcY8LOwiUP1OT
	xBQP4G42i3faQdhOh+6ghXhsO9DRpVYRwTpIPPnX4PG5b+aGdDyy0f5Xnh0p/E3ecLO+Njy+jVO
	1au59CkV1c6qD1lI8DnEOQ7/ZCc5gSZ/dkLbkMuujiTn1/TQjVM2i/2A6+BQdlt39msPiNoyxDG
	UfMzMHMFdDoU1R4SOTF5vz5HeRBS4Qfs/55LiErZzYBVGCI5SIO1Zw2qkkpgAcJnWAvAl226fDg
	21uyUU5tB3+kdeBcTh1KOY25mN2AT7L5Df
X-Received: by 2002:a17:902:cec2:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f49a175498mr40355045ad.0.1797225648555;
        Sun, 13 Dec 2026 21:20:48 -0800 (PST)
X-Received: by 2002:a17:902:cec2:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f49a175498mr40354935ad.0.1797225648019;
        Sun, 13 Dec 2026 21:20:48 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm30747225ad.16.2026.12.13.21.20.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:20:47 -0800 (PST)
Message-ID: <2f921ac5-1ebf-4766-9c06-6c5797268f3b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:20:44 +0800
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
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261020213505.31624-1-birk.skyum@pm.me>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261020213505.31624-1-birk.skyum@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: SC3veykiOpI4rYgD0IBoFHsCxK-7O8fW
X-Proofpoint-ORIG-GUID: SC3veykiOpI4rYgD0IBoFHsCxK-7O8fW
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1f7cb1 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=HQ_hzq_KkZKmao20-ZIA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMSBTYWx0ZWRfX+lZZaeqVX3bB
 G6sJy+oh4MnrNUxaB2iQVOcwmQmxgdoC/hw9fPhfqR0rM8D2kN6bCM/0shD7MxJQdOuhge/4E4b
 moaMEPm2kn8GgjXcN8sZ75EuSJQtMMk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMSBTYWx0ZWRfXy+4w7TEG0UKx
 bKB6zG/jdZQYUQFkeT/+efT8qhsHmaX1Ef09fuP3NrfYHsxA5wB+OvdSoSw4RU4m+cXLB6xTH/O
 ORryX+wk64xZiezsv8ajqNXwO5n27AP+tpKe9fOajljoqPw+zQ7yG29kSRr81AsXxBYzOzGRh8I
 paBDkg12EPHcplk2BNOEp1kjRRspYADA0NYWNxP0fJHBVXyhFjm/OzTmhATnqYxbKPPShVMY6Xp
 UZp1lbKzxBvNJt6NB+g0gRs66ev4+4GbkU56yn/ak2Vq59VVaH/192CJSCSKbVavoxa6xhKNmC4
 tOmMJ0uoUCDUo3pb2pmCk+snYW3RptWMMYXW1sCFTmg7uMZ+HR37Iv1KsdZpTYSJ94tCPwqN8Y6
 +1ZEBehiadOh7QujHlZ4k7bWfyF00zaOcm6sc7lRD4oobR1ckiya7D0iBfrihTAa6rHvuNcyGvX
 cBOun96wHqxMhgE8hSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140021



On 10/21/2026 5:35 AM, Birk Skyum wrote:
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

there was an upstream report of the same issue and I had suggested the same change. So
maybe we should add Closes: or Link: for it?

https://lore.kernel.org/all/CACfdPNH1Hgz70gYNRFBupxzjpOyBAVBPdxF+f_OLRUwMwXmXFg@mail.gmail.com/

> Signed-off-by: Birk Skyum <birk.skyum@pm.me>

anyway:

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath12k/mac.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index 01f8c65..1b46723 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -11472,7 +11472,8 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
>  						   &arvif->reg_tpc_info);
>  	}
>  
> -	ar->num_started_vdevs++;
> +	if (!restart)
> +		ar->num_started_vdevs++;
>  	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
>  		   ahvif->vif->addr, arvif->vdev_id);
>  
> base-commit: cd026e68fdbf88b9cc522b76c7a9d92c9a41f709

