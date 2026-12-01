Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147398;
	b=ZNsV/QNGI2Oh5uw4yM+KY5tq5YtcwEhb4ZZiDRhNeRTt2zJ/FvClqPolScPZURrOPI7Q
	 hmOMIXMgfeaNb4lwCtx9H7z3LgUCyFlU/UAe6nOpzm4NieX1TeeVT3BR6jMCERvHpI8ST
	 VM9bcHtU/opgYppVTFytVkO7HCf8B1IFRpO7vyRvofz6My9lLL+/02oNDpr66Adr8swWa
	 pR1u/0nUsusb3sLpdKQn7WmnUQffWAQlyUxATeyv6cBlsNJy91kz41bg89mB8qCQW8+Pn
	 6E3L0gBjmezCHN1cu6KvIA3S33M3J/dYscRbB6IpxE6JR+5XO2Iap1NqXmTX28omNyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KJcUNVzFkLq8n+o4aQrmNQIamVS9C18OnJbwUR3bL3o=;
	b=cd6KFmz+Rd0gJY28EpojF2ngCX9bvfO1k8+rv3jZ5bAsUgyPvSdFawGrrjSWK2H+F44H
	 B9yP7mog8JNLBuhGU4o48XhVPEzabO3yh32EWwP/XztEyVV0ZqlkdoWAuumqs34+6wEmG
	 C+GOoao78tgU8p6Kjb4VKP9ZF5DBt282RfSTEt+uw95CMl8qRZfDRl7NpvhBfdgd3xhKf
	 ZH7Bp8lyAYCJJxkIk+bvTZkai9FdWMkc6gjptHoK9pAEhXLMjDALjFmcLzcgmJH5HAOp1
	 KGFNfyDr9yzxFVrhIM2ogAU8/Ohn5laCgVxzTHAYkQSlsNHog82Srv8uOpRGNvm5Rlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBvCioaN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F8P9BMM6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB730606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 17:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB730606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBvCioaN;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F8P9BMM6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6uIB2101041
	for <linux-wireless@vger.kernel.org>; Tue, 1 Dec 2026 17:49:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KJcUNVzFkLq8n+o4aQrmNQIamVS9C18OnJbwUR3bL3o=; b=CBvCioaNIhrNOaJB
	78qEBj62DB74OEBAln9Zx4oXvt+MF6u67eflglsixlRgYTGPG4ytfw65O2FYd7eW
	4zwu5ZI8xS9QoUdyVgovUWRMmRbpfOq1mrM+pCp23yb/yubk0nVZGLq0OrbufXVV
	7XYMExKynjGcDzhaOAaeE9MsxjIgBIAsTPMQ0J6DY18y7pW+2cvBpFlPmiQtxO6W
	LSRI+TE5TFJOiY03mDEQprUx2W3ZC3JQw9jaFn20w4pzmYZesueN+4j2to2E6GGY
	lacioTXdHa+I54PVD/P/arvgv8TVPpjV/j5WqFM7uq+LRLXAv+Bx3vGivIJzhZ+3
	qi7HJQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4u8t7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 17:49:56 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so13358652eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 09:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796147395; x=1796752195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJcUNVzFkLq8n+o4aQrmNQIamVS9C18OnJbwUR3bL3o=;
        b=F8P9BMM6oZtGKNj2BU7rLzsv3N2XRk6WV/yD/s+nVqxe/5cD/dbFBVR3+MKMHsgSYI
         jgWiFsFydOwrQMKFuUOSh2jYX7GTKTOYfmQDoxpd77QtDxh4/TVE1gYtYxP6MBgqpfFV
         wDaEFARh5YSqdcJJ9pRQi2YlSvSR81aRlq2rHp7KLU9VeQ6WyD1UesQgJrPcvDNYAK2X
         DYtV5HyyWY185Tu+PsDUh7PokzznpeAv452sOqQx6Z5/FjM8KV7WGn6d6rzJWd07SfjG
         opgnnIrLNkNyXrEPBy0IVkopQJebVa0y6MW94VkteGuN+TQLkcb+Kgg0KxuaLHknt7Fs
         EaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147395; x=1796752195;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJcUNVzFkLq8n+o4aQrmNQIamVS9C18OnJbwUR3bL3o=;
        b=SZvgtxX29AA6z+YBX3IDygdPPlt58IEwf8HuwdV991NCrpzfjDS5oyBAZfLEIdCK4R
         t/nigOZhO1oLWQrd1LBMn6mSM1nedToCI+VuPXJC4JCTkI3yiycqXffwcP3jU9OeKqSV
         0F7UD6eHLKTva0x10lftFaddGaLdWvXO25v7P3rPkLd8++eZQlw0UAOl6um3oxm1VWjz
         tEFoJyiRNCnUcZcY13UpLhqnWkBUx/kmDw8PZnzyKzflg2FXlLWlf8zZc4m6K4ta0XSq
         GycnjbGVEsG2pzjj7a7+npBXfZ7nIT2broLi0rAfXpEUkiXQzfujmjeFkKsyg9untY57
         SA6w==
X-Gm-Message-State: APuU4Z8A9PDMxt5041LqpGiVuxNz7BsXixfRMDGzgGoRJp0JCYJVI1zL
	W+j5yjdZMuPt+3xFpFZqC/hancuoDDoQUAQA8Y16RYMa/4Fp4o5KoZJbAEkhZxdQpIw4zs4nCWQ
	jy9QOMFWt9wfuxYbXm+ABkqlSeVcUZzx1nNBBNOYMLSvPROXlp/MA2aKvVu1lL9HUsoIGiQ==
X-Gm-Gg: AZFdTZdtvEfpk3LYZKMPUFByax4VNEvQpx+A+0iHEWlI8Ka+U6FoFDSFU5qOwIoeDT9
	BLntFlZgGEZPfq2ZjgyTSvWWpTVcZMxuLXq0qX+EPn3bQ83wuSZZOVjfIBcs1WT/w+kFw/OgOeS
	KUY0LO9kkW1RvZW9LiTQOh4HszhVpXijdE9qQsmggQ4Jgzt0GbwnKomYkPOFiB/76grOIecny97
	4vkx8M2Td3SME5aYrZIHIdCTHaWzas6CYlsup7sFZVPvEr2oBeVT+tsnTAKum6clY5ON3DkkTFG
	Loef88FlpKo0p5paBKnKN6O3j+jxhzzWwFCPMod6uvFPktCecxGfhZQf1I55owENrZkIQf3T3aM
	9XWrKQ4RGiHNfdUkG+eWxwvOiGys2z/2uFik0//oi4/oiDmFL5AqOctDF4LF7/54heKJJb17MS6
	cYe0S6xWu2gSWBpbp+QYhUCS3eM4P7WnT0
X-Received: by 2002:a05:701b:4588:10b0:195:76af:b810 with SMTP id a92af1059eb24-1b5972b4691mr13874577c88.25.1796147395125;
        Tue, 01 Dec 2026 09:49:55 -0800 (PST)
X-Received: by 2002:a05:701b:4588:10b0:195:76af:b810 with SMTP id a92af1059eb24-1b5972b4691mr13874548c88.25.1796147394363;
        Tue, 01 Dec 2026 09:49:54 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm32863711c88.7.2026.12.01.09.49.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:49:53 -0800 (PST)
Message-ID: <d2de73b5-5ef7-4984-83b1-0862fa7242d6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:49:53 -0800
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
Subject: Re: [PATCH ath-next] wifi: ath12k: protect DP peer key cache with RCU
To: Aishwarya R <aishwarya.r@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261111105340.2087766-1-aishwarya.r@oss.qualcomm.com>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261111105340.2087766-1-aishwarya.r@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX+fetw7PrTF10
 Kl5f91KSSuUHDyc4klev9VoyNd1sq9TUyAQZ6lguYeMgDeebG49ou5lQnhrx8nkyZpY8w4cQPmJ
 DsZevjRGY8ViFzDF9qW+Q/J3P0PXQdcHkvdOWOoycU9sfb30RtT0NB5y5lkPG9FnlRXFqr1iYCl
 xgXlt5G3Te35EFIg0EWCrvUl5GLcT7fSURnr6jF5iIE18UIsl0/chIjru+Ek53Sx/OQaKQR2y++
 5uY5ULFYcD8x75JL3vE96/Cuopaln3MlNXmEKF6gXC/h/oXtk2SLnfuQpM4n9kHu/J3x5k8IGzC
 +rwLzOVb4nRs81CQnC2znhV48UmhNoJkioEVokkQtbMe+zR/+yzwByy3pNHEoyJVYtNySRl+Sep
 FAHIBLnqvtFsxe/E5CCJvS7/wYfhuOMb+0R3oMpXh67wHoAqftXBUCHu5JK/OApXba+k74X19dN
 asVOZCrB9lPNLCDb4Gg==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0f08c4 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=DnpynxnshfnYwbSaeTMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX8WuEFc5UVeI1
 4qjuDZWbnNOUczqpiVyvYCtZMyjJOxJOEBwXoN9DjwHtyI5kShf25h7m0HBaqONoihKFFr5xbWm
 PHGnLfv2StvhdFBgSpBmNFPOru/8+38=
X-Proofpoint-GUID: GgHC6LoPPym2Zsb-zFqJsPIoEqfzQ1hn
X-Proofpoint-ORIG-GUID: GgHC6LoPPym2Zsb-zFqJsPIoEqfzQ1hn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010070

On 11/11/2026 2:53 AM, Aishwarya R wrote:
> dp_peer->keys[] caches ieee80211_key_conf pointers for use in the
> data path. These pointers are updated by ath12k_mac_set_key() and
> ath12k_mac_clear_peer_keys(), while RX and TX processing access them
> concurrently.
> 
> RX processing dereferences cached keys during TKIP MIC verification,
> and TX processing uses the cached multicast key to determine the cipher
> type for transmitted frames. The existing peer lookup locking only
> protects retrieval of dp_peer and provides no synchronization for
> subsequent accesses to dp_peer->keys[].
> 
> This creates a potential use-after-free window. During key replacement
> or removal, RX or TX processing may continue using a cached
> ieee80211_key_conf pointer concurrently with the cache update,
> resulting in the dereference of a stale pointer.
> 
> Protect dp_peer->keys[] with RCU. Use rcu_assign_pointer() when
> publishing or removing cached key entries and use rcu_dereference()
> when accessing them from RX and TX paths. This provides proper
> synchronization between readers and updaters of the cached key
> references.
> 
> Also remove the cached sec_type and sec_type_grp fields from dp_peer.
> These fields duplicate information already available through the cached
> key configuration and may become inconsistent with dp_peer->keys[].
> Derive the encryption type directly from the key configuration so that
> the cached key entry remains the single source of truth.
> 
> Move cache invalidation to sta_pre_rcu_remove(), which fires before the
> RCU grace period in station teardown, ensuring no stale pointer remains
> visible to the data path when mac80211 frees the keys in
> __sta_info_destroy_part2().
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Aishwarya R <aishwarya.r@oss.qualcomm.com>
Please rebase, this does not apply against the current 'main'

Applying: wifi: ath12k: protect DP peer key cache with RCU
Using index info to reconstruct a base tree...
M       drivers/net/wireless/ath/ath12k/dp_peer.c
M       drivers/net/wireless/ath/ath12k/dp_peer.h
M       drivers/net/wireless/ath/ath12k/mac.c
M       drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
M       drivers/net/wireless/ath/ath12k/wifi7/hw.c
M       drivers/net/wireless/ath/ath12k/wmi.h
Falling back to patching base and 3-way merge...
Auto-merging drivers/net/wireless/ath/ath12k/wmi.h
Auto-merging drivers/net/wireless/ath/ath12k/wifi7/hw.c
Auto-merging drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
Auto-merging drivers/net/wireless/ath/ath12k/mac.c
Auto-merging drivers/net/wireless/ath/ath12k/dp_peer.h
CONFLICT (content): Merge conflict in drivers/net/wireless/ath/ath12k/dp_peer.h
Auto-merging drivers/net/wireless/ath/ath12k/dp_peer.c
CONFLICT (content): Merge conflict in drivers/net/wireless/ath/ath12k/dp_peer.c
Recorded preimage for 'drivers/net/wireless/ath/ath12k/dp_peer.c'
Recorded preimage for 'drivers/net/wireless/ath/ath12k/dp_peer.h'
error: Failed to merge in the changes.
Patch failed at 0001 wifi: ath12k: protect DP peer key cache with RCU
