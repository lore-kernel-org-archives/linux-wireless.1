Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268318;
	b=SmX2yOxVOAyE+/NtSaE8ko+JG42uJPM1zapFeEUPdLstU88sCWh2WBBV7+/vHX3F4TOq
	 8s7UGD5sg+X+3GxM0/sfqoDLAez87E1R5jwIiNVq7tCZh3nN9RgDoyVLKaM1e0E/eO+5e
	 6yQO6zMnnbIgSRDuSd42XYkoudilp+NcPM0dbiR3qgWrXg3V44V9tXujsU2nHKF+EdH4/
	 BrNWTPkPj3DgZoPtRDSJDyfaiBhD5c6qG+OA0o1S3EZtwAXGqc4ksqmRdtQ/TkKC++qhW
	 Kylq5AZlFYtZS2V/a0hREkZdAMk/neF5qpEkn7ZlrV6uv1BlCCXETUlVkdRJ35d355A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9HhTUpP588yg7bvyfTdCMxTvMv6C/LXGP/E+SoSl//U=;
	b=FoYn+3p0p0EqjZKMFgG0HtsJQMUx67wi4LDIMLUfUxVXF+yZ8C73iKk33swCdUOzj+Wn
	 neGOmPFvMplV/BwLAQTvwdSPKsBr0uy0yMpJbFFnkzg5oATgVEh3iQGHbVtL7wBdDhNuQ
	 pzFkx21DylZaxLvbEr4eY0nUlkQpex8yq3UBY6ifH41KpFSFFWD/wrJiYzCG44tOzECQ4
	 KM0reuUkJFljQTIioEayewPnA2/93p4ODRj6FVWYLU73fMt+bIgxdHr6YUmpBh5YvsMG2
	 ZrP7YZl4ABiNGxTBTx05xxRkElN2Tp2pCveaw8Ye46x1AmKzbtGqXXCBsXUbg8N582A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMlNawwe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+G4NJtD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBD5606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMlNawwe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+G4NJtD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAqbo2253882
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:11:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9HhTUpP588yg7bvyfTdCMxTvMv6C/LXGP/E+SoSl//U=; b=iMlNawwebaNqEAYZ
	zwwkL56jGeLTiTNvlqy+2c+nZ0Gri6NyycGHUHtvQMTa+z7wWBcmHNZsYXRY61EB
	pbfvywyE9oGdsTzRCrD8HUrdIp8GpQh27g1qj94xObhk8xzZqUubDHqyXBRNQMym
	cdCRwIuKV+EeosLnR/hpw6lycZq2+MCguzYbj+1GhEXTUwU4ZU8AYDjyqLlddR+C
	iIdPj8/G3lTwdcK22+DLiwbCNYvQBoTT1q4KM4yqngomBmkZTTAb8QwTecFH4Ayq
	wEUBi+VchyKCgEnBixW5UZBior/nJk5TVYhutWFIoZnLs1ySOYmE0X/JaKR1ijlN
	lO1Vtw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje989r1n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:11:56 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b574438300so1906707a91.3
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 09:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797268316; x=1797873116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9HhTUpP588yg7bvyfTdCMxTvMv6C/LXGP/E+SoSl//U=;
        b=R+G4NJtDGDMjwDbGQ+L1jOjZ9gtzrZ6YQMpgjBupaWtVUkaSrE3Hf4IeZPiEuoqP6/
         0+sIiZ+cdBqHH6nOm+jni6qO+DRx+pvZbjzSMRbXL42zGs/mq5hSZQ7r48Gq1cQspUQW
         0OiSgRdk3FuJLgyUVELmLaKxYkir14SS+oe7ELbk8eAkO2Bw2P2tMQERp52iRp1DIrRO
         4MS1LJqsaF29/LD0g4reCxzrU0doIxJ/Lq0SXFKYvB1uEMOgjv+hEGjec3Xv2b/3Dmmg
         Qco2dtCACdwQnIgUosZir/LAJjyMZiiadaAxcBixqdwFrYUnhOIThFyJCdUZf1UYrOGz
         cugw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268316; x=1797873116;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9HhTUpP588yg7bvyfTdCMxTvMv6C/LXGP/E+SoSl//U=;
        b=adodtQDtgTgoPiZdxuyf0Ob74BuKOoSQ4nGOVJXDqz23WP/b9t6djEYCU+HXCly2Da
         s4K2JsgqEcB1Ii1IU3q+32mrjJmOLsX5QdS8Gtf810lHgNU3PjMMh9UW1PB/Ki0apB7h
         J5OQMcjpI5TPuy4Ry1KqpmK6VL9noav7Vy18BxAfFPAvPmOfsqaSPt8KvohMNGF9PubK
         MJmChjJdZdjLNvTXhspc21476WE+FXwinhXhAwY+Sa2zTKw1qU3QQJrP6q9MC8UD3v/E
         aYX5y09frIC2b/H/0n4G6vDWUyfj2BKavrxda2/kc3vvauVH30n/c8SONxiyhzrW+2uy
         7Eag==
X-Gm-Message-State: AB4q+uGzarpVWGVuKUxapNIzV3E7g3Dm57y7H86fIrf3fLKDvszvyY+8
	+5tOw9dx7TW48QHqNKpZxQ4OzyRhwrFqnZmCxiYKB58+wxR0b93K458gvqjmShWoIm7U1K9r25o
	1vBUuwOdN0Btu4VEIKr0CVfshLFWodeJhRzcBepImikzSA1HAFxqm5WFluBgKI/9DYqsBwQ==
X-Gm-Gg: AZFdTZd/6aHuGq7kCrGObjueZEjvkGAVhFiKk4KdUsVGTc9r8GTVT2wcOkWR9OF9YYR
	0cjZphf/t75kMd0eNc3NQPXRdXopH1kSD9epXHF/8oNaVhJZLnMbghc/n8wGQegtqaHDM1GN5rJ
	qjJ3xcoNtVWopMEY4BkHT+TJpse5eF8IqRUS7+zgmn1I/rtZlDWOlpjjKEdF0BA1bc6EqKyBfRZ
	hvgDZ58OoNXXe6/rSFMfILthdp5MkK0Ijai1C2UEbWu0MWYrVcPtLeiWCsLIa3L80JC1iCaISS1
	Y4hf3WELaohs+tLTefAVfVEItMMwC1KlTa8/U3wMpzyHA5LPmRNA9mnpk6oxgUQVuhwQxngk/qr
	si7RjeXynWYIC5If4EMwrhYhzE/hXfOfDY+BHbiQe2NsBi4HumKQL/ikDYytG88aK2Rgcq+HdvJ
	Uiza1E8AtKl1Ev2UV+5Wix7sUKPE4=
X-Received: by 2002:a17:90b:1d43:b0:3b8:b825:eaa6 with SMTP id 98e67ed59e1d1-3b8e05c199bmr5892450a91.23.1797268316086;
        Mon, 14 Dec 2026 09:11:56 -0800 (PST)
X-Received: by 2002:a17:90b:1d43:b0:3b8:b825:eaa6 with SMTP id 98e67ed59e1d1-3b8e05c199bmr5892428a91.23.1797268315528;
        Mon, 14 Dec 2026 09:11:55 -0800 (PST)
Received: from [192.168.11.102] ([124.123.81.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b47af6asm969130a91.0.2026.12.14.09.11.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:11:55 -0800 (PST)
Message-ID: <61cde1aa-babb-414e-9bcd-f39ee79b35d7@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:41:51 +0530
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
Subject: Re: [PATCH ath-next v2 0/3] wifi: ath11k: simplify regdomain handling
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
From: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b20235c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=WcLwt0pvHDAIUQ3iVSLIEw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hYrg-apqk5NEbZrjh8sA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: rkMp-WqB_347I8uyrtD-IuzAAbojQ-aF
X-Proofpoint-ORIG-GUID: rkMp-WqB_347I8uyrtD-IuzAAbojQ-aF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX/pZNpnw/i61s
 8TOhr1TdBgKsiNrRBk1WbewP5hmuYzGDjP0RXca3JQc6OeWd9rAjlDObtTo1n8ZYvhX3LKuDX/w
 kGXeP5OGagPykCpjnIT+Rw2pYIj+00vlNchc1QjzJgQhxTG35F3PRPXF/vvdT4xFjeEcRAsJ/H6
 Am44zauBw36U6/dLYruDYv4gaS78wmvbucXx+hRBZ8kGZjK7+2CQw/bnQbF/JnrMiN2JpNIRI2r
 ZFEcWRurEYbNoV37QHedeJbkqsj8wyAHGMfQVx5UauKfwOjj+yGCvsIGu9be/HzLAsovTb+rlRl
 U2GHKVItcur5KchyNOGisNy1tEqaY/3bncVja64itNpFJlv2WHWtU6b2QB+vkEVpXTgIWVyN0qd
 sWnU9RSgkjjrbb+2RbRJaFFJhdTAmj2aWVbSYFa5Y3qfmCmRpBjLORH1exICq/DsVwyyeAFQXiC
 L9LG1z5utsbZQm9qMWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXwsMq5YU2IiW8
 Cg+tCT3xxTD84VvIoj+lcEJoZ54ryJnoelmw9mSmoPKqFNf+c9qWc0a9MES6x0jznLs/+3oRcGe
 GFy6DW1Uh+XmixC1Aa0zTuSJPpqMyzk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140068

On 12/10/2026 7:38 AM, Baochen Qiang wrote:
> When firmware reports new regulatory rules, ath11k hands the regd to
> cfg80211 asynchronously, and then needs a reg notifier callback and a
> dedicated worker before the matching channel list reaches firmware. This
> was needed because regulatory_set_wiphy_regd_sync() used to require
> RTNL. Since commit 8ccf97e5f67b ("wifi: cfg80211: regulatory: stop using
> RTNL") it only needs the wiphy lock, so ath11k can do the whole update
> synchronously.
> 
> Patches 1 and 2 are preparation with no functional change: they move
> parts of ath11k_regd_update() and ath11k_reg_update_chan_list() into
> helpers, and rename ath11k_regd_update() to ath11k_reg_set_regd().
> 
> Patch 3 applies the regd with regulatory_set_wiphy_regd_sync() and sends
> the channel list from ath11k_reg_set_regd() under the wiphy lock. This
> removes ath11k::channel_update_work, the NL80211_REGDOM_SET_BY_DRIVER
> branch of ath11k_reg_notifier() and WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER.
> 
> ---
> Changes in v2:
> - remove the rtnetlink.h inclusion from ath11k/reg.c instead of ath12k/reg.c
> - Link to v1: https://lore.kernel.org/r/20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com
> 
> ---
> Baochen Qiang (3):
>        wifi: ath11k: factor out choosing and copying the regd to apply
>        wifi: ath11k: factor out filling one channel of the scan channel list
>        wifi: ath11k: apply regd synchronously and send channel list directly
> 
>   drivers/net/wireless/ath/ath11k/core.c |   2 -
>   drivers/net/wireless/ath/ath11k/core.h |   5 +-
>   drivers/net/wireless/ath/ath11k/mac.c  |  19 +--
>   drivers/net/wireless/ath/ath11k/reg.c  | 272 ++++++++++++++-------------------
>   drivers/net/wireless/ath/ath11k/reg.h  |   5 +-
>   drivers/net/wireless/ath/ath11k/wmi.h  |   1 -
>   6 files changed, 120 insertions(+), 184 deletions(-)
> ---
> base-commit: d469021d192736fa1898371a10a24897e30ba361
> change-id: 20261106-ath11k-sync-regd-0fd6f55a2137
> 

Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>

