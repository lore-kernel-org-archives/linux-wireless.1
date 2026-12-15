Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309513;
	b=SwHKkNEWcFmu5K4rJc1sxeKIZfTclQCWBeeRbLH/R3Azj2GfGocucAjDJmkQosAm5pvP
	 z480Eqc5ylDuHyoUNfDqCQHr9biBS95vkHI9hV6lXYgfPsCXLkpgMoKEHR8IbAzDJ+9fR
	 XWNe6uZk5eM7WR3E15Wf/TVp4zGPpuMGvmEeMUG1OILDKf3uokR7c/seXle1R5XvRiX+W
	 IStopgqgDwnjr+C3Sn7AeV6vX8R/BlHSMgmTPId2pW/b5h6lYg4LAemPB4YEfsD3a5ESM
	 gLzVAJQqhu2JG6lOOjOTJQgdKUkGvRJKccIR942jBwQdzQi+KAV9yLwiKcXbk/8Gdhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=;
	b=BkEx20fRZJD1TEDKHPjt3CL29b4hEHJ0ZJEpI6Rvgg7bcOqQWnODF1c00YtKP7S2E2nb
	 2bEethw6nuKawt162yHhpwY4Zik/ZV96Nax4YSXy5VDNdniSr26rX3gXxEcWgqBUDJr5Q
	 ukA0h+zXtHru1VnTDj2M5GDU9sGgaziZvtF9vV1NcQrHCyChdVxQC/NipO0CCwkfUr7vN
	 ZM/tjZCAEEBaBa57fb4yv2OeFIRmsYTZGsYpkBOjr04ADWwQ8WLM6Trp2s7OmVeq7gK+N
	 7vZsvv1F7VdLAz34mr3s8Udi1b6zXnIkexrdUoBP+GiFie5WVGQyPKYBpNR8DjcidqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X1X4w38R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0QSDUOw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C50606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 04:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C50606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X1X4w38R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0QSDUOw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G0qA2170086
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 04:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=; b=X1X4w38RIZb06arq
	v5AtXcv4vTsNsBdqfRfH6+TeFouVjKhYVvzHRayajbILJeTYk8+CWFUYXBbF+X/z
	OcHhjEpr4+nSlatIGTxRZvOS8IfPt+5PK7aVg1iZAN6VS6f72cZNylhi6VPyxA4y
	KaYRWoOu40vFSlggF6UY2PJSw0+/18UT0pWFaXIJ6072S1rDgjBOTcqz2TjIwJsh
	FRn1CXEv55d08nVZCiq5XbE2dVGC30mRyfzqy5YT4a+offzV6QiLfwVWnx2rXr1M
	RkkiK7hwFtN71SpH0xedV0NTDd5URCIsgzpXchg1IgGZ3hs6ShgToN+GTKB+X3l3
	obwwYQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja8e1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 04:38:31 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f09a37f41dso4941955ad.3
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 20:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797309511; x=1797914311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=;
        b=E0QSDUOw5vE8dZCgpwtorbwWoqrPq2riVyQQuSwjRCKjox4zLfP+ke1bH4xAR6ueiC
         C3vmUnGksEhdWl3nHGKhqVnlT/hxkSL6qyqKfcD4bJ14EOTdan7wA0m/UkU4UWFPn1Eu
         VHT6hYXeokbs0WYqzVE5/AHZRxs44fzbQAIsGKqfHqnkHyPLGKdHRoPgBlREV/2TvS5y
         4tAHI7sPsLU4LcG1IfyapZCvgufwdI0ZiklyGdHpjzqAGmRDycCEA8zXzjiXi3nHj1uq
         Rx0UPAYv8/JsZ/2vLFY1al++D/RaT0eSkedpystQclDwoWfhoPo6H2/1L8LaHlc/FqFV
         6aSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309511; x=1797914311;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=;
        b=e/HF18noN9tOAvPXo45AGMkpwhuMDLhu5cnFXxCOrh+GkKG3PHM+un8nLN94cF7CGx
         jfB2kNZHUtgI+DMmUfdLNkv6Tapl/xmuRTF1lYrHBlVRCRQQU+83HcGCFgpdol2Svgu4
         ErL4PdqJxVZPuTiUv6vWQeRKXt3wzr+dL5ePUuo2srGjtdmBpvTa7kceOFFsx7EbCSgg
         PxAazCWV7BbYZwGTxDjUXO8LB131h4BlM19FL9otk19xfzmWM70VaROfVwaJaRDjLJ3E
         Wi4BZO7nkqtbKfBfP92s5uJX3Wl7IpvggCF88D1etVMOFFqZLdbF7ljP7SuyzNcQrYRx
         o7XQ==
X-Gm-Message-State: APuU4Z/i9mYV1pbEdmUkzCefMjabehZVPCiaB2SdWNRL45RXmaxOXUeU
	QfuwOqXwlrWZsF90yUYcS6bktiQKKzf9PjMWoLFlQq9VFslhalamVGCI5pjj+aEQm9traGx9tM9
	8sDfy/t22fKyCtH80pSDs9NUTgyBlhxsFTBGzsgu67WOxrOTXFDK3JFMA9Mw/3NBD0Ra5gQ==
X-Gm-Gg: AZFdTZfS4KxqcMlkNI9oVrkzqcZIWWEVNLAyzwfRBcXT0Ikgs2VkNlOIoCSN4UvNLCb
	lUwuXqeKmxrI/MIFRuFEil9v6vp276r85KO7vx7uELDuIjhrMOELSgNDEXAiQatb6eJLa4LryZo
	n5jv67w3DvPnODEzny+njXDOeScVZvKJk+VENrU9uxmnHW4b6NOxyXpp5CrOqowINOKWQ2FlBB3
	aHkzHdy09XQ1dWbh0VmrbAUJ6k+lfGboNfiYfOnyUVoUBBz5pann2YLzGsN/P3+FySuY3KQ+xqV
	07NaEaCdtOt8eOx154v8UIz44Tx8XeGpFI6zgWkoSaO6DKXP1QLYwXCFBoslZKo323JhScXyG1O
	otbPhewZv4jg1wgF60CkDe6T7tMRqUsbwx1yFc0O19oZzix65P+0wxosb2HLz/Q+8EtyNJ2jJjL
	HxuyI2bXqmLkDO/WjaUpAw+by3JutcJLNi
X-Received: by 2002:a17:903:94c:b0:2ef:df75:337b with SMTP id d9443c01a7336-2f4a9770f4cmr62614455ad.48.1797309511029;
        Mon, 14 Dec 2026 20:38:31 -0800 (PST)
X-Received: by 2002:a17:903:94c:b0:2ef:df75:337b with SMTP id d9443c01a7336-2f4a9770f4cmr62614345ad.48.1797309510566;
        Mon, 14 Dec 2026 20:38:30 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38b2sm5016505ad.10.2026.12.14.20.38.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:38:30 -0800 (PST)
Message-ID: <b25cf49a-ce0b-4bef-979f-8fb7bbb818a7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:08:25 +0530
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
Subject: Re: [PATCH ath-current] wifi: ath12k: fix lost 5 GHz range by
 tracking reg ranges per radio
To: Ahmed Essam <mrmrmidoessam@gmail.com>, Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Baochen Qiang
 <baochen.qiang@oss.qualcomm.com>,
        Shenghan Gao <gsh20040816@gmail.com>,
        Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
        stable@vger.kernel.org
References: <bbd65b93-816b-427b-8abe-1d1fd1cf4e70@oss.qualcomm.com>
 <20261027015919.277156-1-mrmrmidoessam@gmail.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261027015919.277156-1-mrmrmidoessam@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxOCBTYWx0ZWRfX4OeOOsylHaPi
 AL71n75ttvN1VRJ9h86XArBKE2stTFu2RgfsM5P4EoLPIFcytYvZ0ScuFGW0lkKQrQrTwSEpIqG
 3ovmTJPGpJujH/SQXJ+B2zMueOaGQjk=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20c447 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=JLF8xD7Yat_ry6Ihdo8A:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: -WcSNI0C-TE0E09BzT1nVJ3ra6xl4W6E
X-Proofpoint-GUID: -WcSNI0C-TE0E09BzT1nVJ3ra6xl4W6E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxOCBTYWx0ZWRfX04hPZW2e2bWl
 gegJ5eps4HA4Zx+Vqo7uOJZycXaDM3dsOVPeCzf4HktFslu3p4SL8EWqOpEimqmRVasQd31fgox
 Qw70xUYy2EjIeYxk8xjidht+DFGZDzgHaebvZy77UBBRneiJMLDt32FI4Luk0zuOSn2xTgx9s2D
 RkTmnLAg8RnpZkmihREO7ne9aNE7fPf/1N3UTxZnRIZ9MOl5E/v/9Rl0IHPIHFzMKaiP69Lbz7w
 YFDEVpSWfPNDxmzIb12CBRoWp9t+4lwqN9BE92InifLEC7+7GAk4dabt31pa3RvHAtvVPCFluWS
 tgNsnBugyTUErw9bpPAErnnuRTIYghCSGCmPnmL1bT7D6HE7WgxSizV4Bw/rkG0eQntmDLzDgW0
 6JEEowoWX5KEjLDxO3LpVNoWf0xtvGW5S5QlY3zQIYKTKIt6AQ9XUxvRAH2iuKaGwYzDIplqq3z
 AaSjWtoOeIqFtDE/Sqg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150018



On 27-10-2026 07:29, Ahmed Essam wrote:
> ath12k_reg_build_regd() records the frequency span covered by the
> received reg rules in ab->reg_freq_{2,5,6}ghz. Those fields live in
> struct ath12k_base, but firmware sends WMI_REG_CHAN_LIST_CC_EXT per
> radio, and ath12k_regd_update() uses them to compute the frequency
> range of a single radio (ar->freq_range). This causes two problems.
> 
> First, ath12k_regd_update() cannot tell which bands a radio received
> rules for, so it uses ar->supports_6ghz as a proxy: the 5 GHz range is
> skipped for any radio that supports 6 GHz. That is only valid for
> split-pdev devices. On single-pdev devices such as WCN7850 one radio
> covers 2 GHz, 5 GHz and 6 GHz. When firmware switches to a country
> without 6 GHz rules, for example after an 11d update to CN or EG,
> ar->freq_range collapses to 2402-2482 MHz and
> ath12k_reg_update_chan_list() drops every 5 GHz channel from the list
> sent to firmware. From then on firmware no longer scans 5 GHz, a
> 5 GHz-only scan request fails ("received scan start failure event"),
> and 5 GHz networks disappear from scan results, typically shortly after
> boot. They stay gone until the driver is reloaded or firmware moves to
> a country that has 6 GHz rules.
> 
> Second, by code inspection, build_regd() resets all three per-device
> ranges on every event, so on multi-radio devices an event for one radio
> can wipe the range of another radio whose regd_update_work has not run
> yet, silently dropping a band.
> 
> Move reg_freq_{2,5,6}ghz into struct ath12k_pdev and fill them for the
> radio identified by reg_info->phy_id. In ath12k_regd_update(), include
> a band only if this radio registered that band and received reg rules
> for it, instead of guessing from ar->supports_6ghz. Checking the
> registered band is needed because a radio can receive rules for bands
> it does not operate on, e.g. the 6 GHz radio of a split-pdev device.
> 
> Also fix the reg_cap lookup for single-pdev devices: pdev->cap.band[]
> is indexed by enum nl80211_band, but was indexed with the
> WMI_HOST_WLAN_*_CAP bit flags, so the 2 GHz lookup used the 5 GHz
> entry and the 5 GHz lookup used the unset 60 GHz entry. Refresh
> reg_cap for the 6 GHz band as well, as is done for 2 GHz and 5 GHz.
> 
> With ATH12K_DBG_MAC enabled on WCN7850 and the firmware switching to
> EG, the range before this change is:
> 
>    mac pdev 0 freq limit updated. New range 2402->2482 MHz
> 
> and after it:
> 
>    mac pdev 0 freq limit updated. New range 2402->2482 MHz
>    mac pdev 0 freq limit updated. New range 2402->5330 MHz
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: 657b0c72c4ad ("wifi: ath12k: Fix frequency range in driver")
> Fixes: 13324cecbb2c ("wifi: ath12k: Update frequency range if reg rules changes")
> Fixes: 0d777aa2ca77 ("wifi: ath12k: fix mac pdev frequency range update")
> Cc: stable@vger.kernel.org
> Reported-by: Shenghan Gao <gsh20040816@gmail.com>
> Closes: https://lore.kernel.org/all/20260715065218.41232-1-gsh20040816@gmail.com/
> Suggested-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> Assisted-by: Claude:claude-opus-5-5 sparse
> Signed-off-by: Ahmed Essam <mrmrmidoessam@gmail.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
