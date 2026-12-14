Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225787;
	b=3kO6mwTnYSk9z4k2dwUIDezfnG5MVIDaGurRyGhF/hxN8QomKoKM82r9FY+PxVyfc2/2
	 i4sc3Oohz3i3u5+q29+iIflhfU04Rh1x7NOZxWiz47OicqLv9xCi5ERPuHBlUqMVW46nm
	 dm/r5JrX3QUmPnOwoXdMvEvXGdN7wzgSm/G8Dyg9Uz/e0fQ5RmhJ7XqAbn6E3468MREtV
	 fKWnWpDNKtQAS5GRnQshcM2x3WQsi8E3DMUydf/tqPsib2kfhwDVnG3vAhbDQgy+Zr1sg
	 Jc4UuW0ASdNwLfzfg6g8H/oX3CncusEvlS6C9L6jDvYyIgbZQcpSQGii2k42q3gjp5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GaASmNRi4xq7E2NMQv7t8ePEgDrZNxs1XSqUbyLmmVs=;
	b=zNXzAcDcplo4Rqqmi4tIXHJP53/t51fWG7vrQ8gm8i1i2DWkz6LWPCfswP0NM8C5aGnz
	 hmA6Q1UaKEOapaAClpUziDSColiIx2TpNr1hXd11UxifJ099DrP4Huk2xyvOJ2JxGz66k
	 z6LhlERPihodqQ44QrCLMiR4L2mM1gQTpZA2XJC8fjqwoCQbx1iycP0KLG8zJnV45zAjt
	 F8GROmF6PDdmeR9ID6mclqUOEoytqBoVlgPqySyu3Sc9B2RN6IN0tit3Kx3VMh2HlDYj9
	 i8hULvyOb8bZIb/86QC9rLXXmAyOTZ4WiDpAi+pZgrqYg8hHbBqTvQJqZ8/VZhC5rXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0G0ijLv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ASBUw0pb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9F5606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 05:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B9F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0G0ijLv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ASBUw0pb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE57QVk1946666
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 05:23:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GaASmNRi4xq7E2NMQv7t8ePEgDrZNxs1XSqUbyLmmVs=; b=O0G0ijLvGDYrFJVy
	EjkxvjRIvu/i+8sKPLtyg11XEBVIUgxN99poTvUOaoKUEE6haKObNWojfRbyV2Nd
	55k49p9DguDgvWi17ZSY4Nri3v8IKzbYhVG/YEHEkPZcEgbtDmJ85WnNwJWFQyG8
	hlfa8XDs5BNihJgWxRcfNKSCK4LuH/ZKAfWeJjyJPGJ6Wt4xMz0G/yOa65ZtHycn
	sxzPWb6/A61aelGgiG4cqxpbg6a59bhOdAIMVudXx7sqfcebcG1HMf/qdkwXcy+7
	unxYjgKFn67RMPacv5b3avz2A3XSmJ7PlkwKkRoBEsl4KL1xZBTIXSJQihr0YDnW
	HKwDpQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gr18r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 05:23:04 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so2067542b3a.1
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 21:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797225784; x=1797830584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GaASmNRi4xq7E2NMQv7t8ePEgDrZNxs1XSqUbyLmmVs=;
        b=ASBUw0pbC234oFlgEqqatawZhGkS2Wl0R3dQnqj1dhz7beNDhzVlO3PHgb2/z7T5+2
         woneuN/4eeo1twSbEcCvRIptooI9RVf2/odcA9Zn4AxIvQYIhLPwMAplWem/pFhq7i0g
         beBrh42Ak5SWI6GKrZ54cxU7uwAF3q08tnBI3Y8RImWiXeJM4MDE4tLTCGXYBabjlSXs
         9iWpPyB59UisWBjASpgDt1NJ0/S/yVk/xq/nc8n9EmHs9pxUcBTOi2cx5D/lLnaGu8Zo
         QogDQiK/UkcddQHKoUiXiAMJ3FDs2L2HkOSO7fC5mDGRtM6VcIWqdTC7d6oB3tVwJPm7
         8HFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225784; x=1797830584;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaASmNRi4xq7E2NMQv7t8ePEgDrZNxs1XSqUbyLmmVs=;
        b=1TfRTV89sCc5OfspuonfE3Rf4dKAyetEwczfgFHD4GqCLSoJEBIrXrkJ3J0lD2jkts
         sZ8g4G9tfvklGy4O/qjy8rN/P8G0bNX9qgr5A1V3lURc1rr8QSuc/RTfOt8avWMUKj3h
         9pVUmaoBF6NJQQSWqeFDWkH/dPOev2iqm5CfPkGRYqWYZDLjTvFhvgCpU3+R8jr/0tDb
         A8mCOkuGRB+AYvkHDoNeNmRjsnE59+EQ+lS9BgER3DszTKR4ovNhzTdf6nQkgKHBp5Q3
         mJae1U+1cbQaMAL9OLtKWaf9dr2eGTtNUFOsN/vjF0ENvxbThrBL68zpp4F4t+Rq4HRr
         +LdA==
X-Gm-Message-State: AB4q+uEFZOgoZ0m9YMD7ja6tkzAnA29S+H1WvAOggjgOBqA25dfjMmOm
	BPY2OW9StkY3JPEWdnVmB+kBjnaOAv7Tsz7rks68XpB66ATLI2PUV0Zo7vS5wIdrquAXLFQkV5w
	S9GouupYug2juziaMCdTeEGDa+ValtX+wbrRKGP4RMwu916+gh1T3gF3ot5JfsyBUfgoV9w==
X-Gm-Gg: AZFdTZfkFhGIG7f1EVzIip4SI8LLcIeGsr8NjCLAq61Y6JMUsBJEMjyllPsL6vq7Aye
	Ua7vOnxDRDSolObwmkkoyvVsVGfxYtqzIv5XB07j/64OR8DLFT3h262BJbJpcsw+JIWEcDKzwkD
	uCJ6eJrJzlZOAX5RUfRSkpAoPtgVBhJf0BQp00R0AXYJFpvxSlUQc6+YpdKdkQfK44bWjWajBdY
	QeP2sXgdxikEVXcqSM39ey/t+6/Nse+z60jFrfMbkQEvYxO/+Q8w+3pi2WtXAWJz/8F7H9kS7Xw
	gIEljP6J1bX2iF50w0b96ocqhtP1CY84AHAQ5owwRRsYwSJ8tQGLzu16C3JJLVAEha9jJhbGH+r
	sPWdhfrahIvuj4OtCh7Yj+AZThwP60ssy1GyWTF5Xgkulf3Vnwea32aYEIk5jn2Eag84VpNtBr0
	oQgXtUu4o0i0dBAG3XVsTB5SX1ezKjQVIW
X-Received: by 2002:a05:6a00:2307:b0:8a0:3336:4b45 with SMTP id d2e1a72fcca58-8e983577b56mr4697279b3a.12.1797225783542;
        Sun, 13 Dec 2026 21:23:03 -0800 (PST)
X-Received: by 2002:a05:6a00:2307:b0:8a0:3336:4b45 with SMTP id d2e1a72fcca58-8e983577b56mr4697266b3a.12.1797225783006;
        Sun, 13 Dec 2026 21:23:03 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422fef60sm2460354b3a.7.2026.12.13.21.23.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:23:02 -0800 (PST)
Message-ID: <864463e4-f0cc-4711-979b-df812776c3e9@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:22:59 +0800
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
Subject: Re: ath12k: WCN7850 fw stats permanently wedge after AP channel
 switch (v7.1.3, includes 8f153eb74546)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
To: Mike Garuccio <mgaruccio@gmail.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, jjohnson@kernel.org
References: <CACfdPNH1Hgz70gYNRFBupxzjpOyBAVBPdxF+f_OLRUwMwXmXFg@mail.gmail.com>
 <f9d0a06d-b7b0-4e51-8173-c53104c2a096@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <f9d0a06d-b7b0-4e51-8173-c53104c2a096@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMSBTYWx0ZWRfX6ggnqoJag2LB
 kn9RDahwgraGQstQNIlia2inuUxTLDfbhOZJxip1M4vM3sL8UAI5WHoQLg+6z1K4aX6OnTpQFsN
 pPoQ7sT5bn20gn2us37aBqSxNXNM2K1nkPJ6/F0rZ6TOAcOgmuD/BXFx8xnLlSB17n2KDpvhDa6
 aTwczvPA6hoVmCjHYOK0x8YHhp3GQ/IrBLds5Yl1da/J/e6+QUDJ0MbHoOaqN3oRkv4HQLuL0zN
 YiP1Ps4sjjsPpQhcN2UnN9RgN8cNnmd8/Kbkl21/CD937lFahMb2eFlkCUdPndWpopt7cKAeL9/
 T1a4035aJWFOVPbLqKNyXIQR+wJWhFTySQ7pMMFEKusDsbqCjm0dF38WX+1Nns2TTynTanYrWlX
 GixOvx2FwDDbkkJ5ewZySMX74pPc0FycuRZ/a9iHSGoyK0uMoJRlMYk8b8t1YwinYxWslnqpD/X
 x2JTYzRsuK3xQerHg5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMSBTYWx0ZWRfX3/Phb2Pg6AWZ
 xKXlTUGIAotJlRrtL47ufqlmRN1hLp7L/o8Tq0q/kPpzsQ7+K83/JHNUJ4e8Kw0uxTd0Qo26LO6
 61duJ8SFAEYcowqXAxQIkQMcb2JRnjc=
X-Proofpoint-ORIG-GUID: wn-npLSlJB8_yBtPrNXX056RPz91mLyc
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1f7d39 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=v78xA5yOCfcQ-KO6VRQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: wn-npLSlJB8_yBtPrNXX056RPz91mLyc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140021



On 7/16/2026 6:51 PM, Baochen Qiang wrote:
> 
> 
> On 7/16/2026 11:36 AM, Mike Garuccio wrote:
>> Hi,
>>
>>   On WCN7850, an AP channel switch (CSA) can permanently wedge the
>>   firmware stats path: after the CSA, every WMI_REQUEST_VDEV_STAT
>>   request times out with
>>
>>     ath12k_wifi7_pci 0000:0d:00.0: time out while waiting for fw stats done
>>
>>   repeating on every request until reboot or driver reload. The data
>>   path is unaffected (still associated, traffic flows). Because
>>   ath12k_mac_op_sta_statistics() falls back to the fw stats path exactly
>>   when the cached rssi_comb is 0 (the post-CSA state), every station
>>   statistics poll from NetworkManager then blocks ~6s in the driver,
>>   producing a continuous stream of these messages (~14k/day) and
>>   D-state polling processes.
>>
>>   Environment:
>>   - WCN7850 hw2.0 PCI, chip_id 0x2 chip_family 0x4 board_id 0xff
>>     soc_id 0x40170200
>>   - fw_version 0x1103006c fw_build_timestamp 2026-03-06 09:10
>>     fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HMT.1.1.c7-00108-
>>     QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
>>   - Observed on 7.0.12 and 7.1.3 (distro-built stable kernels,
>>     CachyOS). I verified v7.1.3 already contains 8f153eb74546
>>     ("wifi: ath12k: use correct pdev id when requesting firmware
>>     stats") and 7259b1a0e54c, so the duplicate-reply issue fixed
>>     there is not the cause here.
>>   - STA mode, single vdev, 5 GHz.
>>
>>   Reproducer / correlation: three occurrences over five days, each one
>>   starting seconds after a CSA from the AP, e.g.:
>>
>>     Jul 14 03:48:01 wpa_supplicant[1403]: wlan0:
>> CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5765 ht_enabled=1 ch_offset=0
>> ch_width=20 MHz cf1=5765 cf2=0
>>     Jul 14 03:48:02 wpa_supplicant[1403]: wlan0:
>> CTRL-EVENT-CHANNEL-SWITCH freq=5765 ht_enabled=1 ch_offset=0
>> ch_width=20 MHz cf1=5765 cf2=0
>>     Jul 14 03:48:06 kernel: ath12k_wifi7_pci 0000:0d:00.0: time out
>> while waiting for fw stats done
>>     (then repeats every ~6s for the remaining 4h20m of that boot)
>>
>>     Jul 15 00:10:01 wpa_supplicant[1273]: wlan0:
>> CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5765 ht_enabled=1 ch_offset=-1
>> ch_width=80 MHz cf1=5775 cf2=0
>>     Jul 15 00:10:02 wpa_supplicant[1273]: wlan0:
>> CTRL-EVENT-CHANNEL-SWITCH freq=5765 ht_enabled=1 ch_offset=-1
>> ch_width=80 MHz cf1=5775 cf2=0
>>     Jul 15 00:10:10 kernel: ath12k_wifi7_pci 0000:0d:00.0: time out
>> while waiting for fw stats done
>>     (then repeats every ~6s for ~23h until I reloaded the module)
>>
>>   Boots without a CSA never show a single timeout. Uptime before the
>>   CSA doesn't matter (one wedge happened 40 minutes into a boot, one
>>   after ~2 days).
>>
>>   Additional observations:
>>   - It is always "time out while waiting for fw stats done", never
>>     "time out while waiting for get fw stats" — i.e. fw_stats_complete
>>     still fires, firmware is still sending WMI_UPDATE_STATS_EVENTID.
>>   - The WMI pdev temperature path keeps working while wedged.
>>   - Recovery: reloading the driver modules recovers immediately.
>>     From code reading, nothing in the SSR/restart path resets
>>     ar->fw_stats, so firmware recovery would not clear it.
>>
>>   Analysis: this looks like ar->fw_stats.num_vdev_recvd getting out of
>>   sync. In ath12k_wmi_fw_stats_process():
>>
>>     is_end = ((++ar->fw_stats.num_vdev_recvd) == total_vdevs_started);
>>
>>   num_vdev_recvd is only zeroed by ath12k_fw_stats_reset(), which
>>   callers invoke only on the success path, and ath12k_mac_get_fw_stats()
>>   does not reset it at request start. A CSA is executed as a vdev
>>   restart; if a stats event is lost/late or arrives while
>>   num_started_vdevs is transitioning, the request times out (no reset)
>>   or a stray event increments the counter with no consumer. Either way
>>   the counter is left non-zero, and since completion requires exact
>>   equality and the counter only ever increments, no subsequent request
>>   can ever complete — matching the observed permanent wedge on a kernel
>>   that already has 8f153eb74546.
>>
>>   Happy to test patches — the AP in question does a CSA roughly daily,
>>   so I can usually confirm within a day or two.
> 
> Hi Mike, great report and analysis. I think the root cause is the unconditional increment
> on num_started_vdevs even for the CSA case. In your single-vdev case: after a CSA
> ar->num_started_vdevs becomes 2, but firmware still sends one VDEV_STAT event, so
> ++num_vdev_recvd reaches only 1, is_end never becomes true, and fw_stats_done never completes.
> 
> Can you try below diff ?
> 
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index ae874114dc51..83b3c68f328e 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -11447,7 +11447,9 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
>                                                    &arvif->reg_tpc_info);
>         }
> 
> -       ar->num_started_vdevs++;
> +       if (!restart)
> +               ar->num_started_vdevs++;
> +
>         ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
>                    ahvif->vif->addr, arvif->vdev_id);
> 
a patch doing the same has been submitted:

https://lore.kernel.org/all/20261020213505.31624-1-birk.skyum@pm.me/
