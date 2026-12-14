Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238744;
	b=D/1C4oFACtXAweopbaa2ijTnk7t2Gvj/XCKxugwv/WSDXZiCk8ca0MuU6Ka3r1CBMi6L
	 0AcfcJGGsJ/gRtnXgJaLr0j8okVO3kVd2XeBOdy0f+raQdZMDXZs7Ocz5JsUFwbp+lixF
	 dYB6f3QvTFmespCNH2licSOXBvrh0Pk27H/AzY9nAH1M0i+oWZy7xfEqDqYYtvO/zAyCB
	 av4VRxRj/vx0dDjxeVRyAutLbxsGgSPr08bHxKYZ7JrtaUWB2Q3iVm6lrplky1l/UOSjL
	 /NjKTbcxFHULr7W8XlumWeYN14x9Lm9BieOOdmX2AwPB/JO060v62ktG4e4iEVqU5WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UQDTZU19YVl0joAN7W2Cpz2NVn2ed8NwDoAJbr643M8=;
	b=cJ+Hafcpv39GLDEoe/wHTUZT14M/4kUXpkf+nrk4VQVudCzXO2+NoQvwOOepv8kFqy37
	 TJjdI76lhH5cgdIvRDQLS9d4erEYBak/JnYV7e9fYXdAwSmHk2wZnLlWKfog1cuKhIac+
	 1UFWry82Sj4ByS0TT3F9A48T+u9+dT3tA9IqbrEj12ok6SPaxokycFo8SYCVNb++JhK2F
	 m6c/sZd8bhdjxZTNNVJ8N157pG7H4NFIUue76LpcpAFYBRBBB2vIAMqbBX5Pv+O1Gzdrw
	 nrkXk7eFzJCYZbZnLNHmrF6zokLLPHZege/bf76AU2mCuLgOhUW7OboCt58ckvhUx1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="p5/VU7hS";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="DoDrHVn/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37442606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 08:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37442606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p5/VU7hS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DoDrHVn/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UtBD1068732
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 08:59:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UQDTZU19YVl0joAN7W2Cpz2NVn2ed8NwDoAJbr643M8=; b=p5/VU7hSZbkshXUb
	qSXjt3CvhKs+88EWxD81y7XYNIeMzv4y2OdwHaChLYDiFyRrwT8shf908xc4aQ1b
	AAUm7CqfN6STtS4D/R03/B5iRwGwNQ047l28mhuF6jEH86s7caHc8ZNKiU+x6Fx3
	aK8LyWa82QBKigPt483aexO82MuQnrbinywSspTNp2JB6WCs0LoUMsgcd9nLznBm
	tdh39s0dL4mhqSVWt+iRbafFm0sRhl1/P1pkOvZcyfwlBvtM1AkVbBy9D0SgGHBE
	9tC7ajrPnZNYyW5Nrkt4krDNBAgilJocf+uC7KiLg9rMmfrfwiz2bGGs6loTo8uc
	nR4zMA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt56x3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 08:59:03 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso2672516a91.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 00:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238743; x=1797843543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UQDTZU19YVl0joAN7W2Cpz2NVn2ed8NwDoAJbr643M8=;
        b=DoDrHVn/hIjayUSO/6zyxJ35XBmV5VYATHNlNL9LG1uFC7EWrjZUU5QlBmcBxriokZ
         dA/RqpN76LQjRlqeInp+PdO4hm+RySzo2BN9uGlf4vCPYmIkkuxRRkoruNKB/UWe0kw+
         fyzodAEgsfjm0IT8QDb9Ohi+QLC0Be0UrZZ/ZkUwprpqmA/mH6f5zTbHB2SzH1PlWpew
         lEyTazTmvSKoAJGwRATIJt3b2wK0svnlvcMOkbPN2m6bzqoKajc/Zi2CUxGQMxn2vAnJ
         WqxKjlafXPOjERFU1cT4lRNG0+/xQMj4soVf4StkK1yHluuRpU1L3i6KvhOvJ1XAVEwD
         FTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238743; x=1797843543;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQDTZU19YVl0joAN7W2Cpz2NVn2ed8NwDoAJbr643M8=;
        b=JkvtVnrRjura9vkpb7MST/L8J6MwIxAdOnhVDxIAZwBl3r76S/D6mfTGHAohrvgZ0P
         jjVnv64ZhhkG68hZUiJEEhc1NSovafCT4F6ldFZh1ez6hT2iQWfXDd38xO+FsDEATcRA
         Zmt4kcIsTSwIq3jVm4IewlDp7MR/HqjzZm2ETWJFx7qX/P0ontsGs7mYGXZWkAlwBhXa
         Qgm1kZiaPHpnf5fRyW/+27G1BmUXYaFlkauLeeKL4qk2H5vcBf3HFGvBEbwVlAuIQdTX
         ai/gQZV0AWwpfEhibWQBL/VLDNuZfkCFvBIpWQ2PxL1TfCbq3xwIX8MXI3FLxfuUbPa9
         cF/A==
X-Gm-Message-State: AB4q+uHnTo3OIM4roBxPe9UH3MtqDe3gtzLnwdDZ6Jaf1fRvb/idz7vp
	lZtiRS2eQKC+SBwm0Yr+EePXvL00X2UD3YvEWXQVlLaU260DVgkzmvyfyG/wgPINsPD0xvtY6+J
	FbQJsdgPxg7iRhjRc6qZQebCk2pqviwQI5RLiMKvzgkOaDXEpcfARepu+ZeHp+IllfRAiDjnjzT
	93Tg==
X-Gm-Gg: AZFdTZePoMk4AjNH1p0pWi/ZYXTsjc0JyF4ghbo7LAGU0/0QW8q+VYssr7ffphf18q8
	EBsLXhn6Vkl17NRF8Gp1u/FgLSvpdmE+ZUfjRk7SLMnb4YgSEhWXyv4sl18BlGY0JsV60H3YfAV
	LyRGHIHHD3stFmliWHfvBPk6qWgb9kHUeR+FAGDjLm+RLvbIbqSRUoPucIeSrvdBUccTmMTCKvt
	u4MGgGi0Rl6BQXNnorYWMx68lptw5nHd3IvIGvxaTbD/9vxBN/8M90HIEBQx/jUq8rbVR/hxxED
	p7i49LMIbxPF/kRUubULcx5FLJeXCT7BurcjGungtTI/4PfNRSS9WsmnUfUxe3VU2tg1qgXTlf9
	1j9lyFmr0d4LY+viucRah4Z5z3pNmMQmeEPgJzQMf467NKXNkUqpSCUgGpYLDlTO1poauTv+Re5
	JSjVjOK3NNENYcfc4Y/kUfhRjgdqyqxaaC
X-Received: by 2002:a17:90b:5188:b0:3b8:b407:3d1 with SMTP id 98e67ed59e1d1-3b8e062484fmr4253291a91.20.1797238742500;
        Mon, 14 Dec 2026 00:59:02 -0800 (PST)
X-Received: by 2002:a17:90b:5188:b0:3b8:b407:3d1 with SMTP id 98e67ed59e1d1-3b8e062484fmr4253279a91.20.1797238741744;
        Mon, 14 Dec 2026 00:59:01 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm3014128b3a.15.2026.12.14.00.59.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:59:01 -0800 (PST)
Message-ID: <f0b1db8b-ed84-45df-8bf3-ad12660a4450@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:58:58 +0800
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
Subject: Re: [PATCH ath-next v3] wifi: ath12k: protect DP peer key cache with
 RCU
To: Aishwarya R <aishwarya.r@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261214065435.905757-1-aishwarya.r@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261214065435.905757-1-aishwarya.r@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1fafd7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Xa5NyDslGOIZqr9cFL8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfXxoY3q7WeTPyU
 uXTKFMWHhM4EA2EtNJNgbbZ3p657rf7hOVgJ8KnEwkA6Y/TEQAmdT1zPlqf5m/+d37UR72nh8fH
 uJFv7MpxqfQpF05XPKpbMhs/YgvTpP0YLsrMZ45O0vXopgSe4iMoDlbOgwyg9XyPBlaAY08mskb
 frU3KR7zyTFs8Iv0IY6qYRsrFCYYv0oXoh+6oWz52uJwJOLy5+kzm61AknM4xDIx23+wSP8ibNt
 eBZrG9F5LMbaWRxqSFoUjh3RGjdiQbbjXxvVnNlXJJNabh+XOpLf0O7S+5ue4Arjy4an0TvzGk6
 SitAl62CQBeTcSm32nNgvPGHkAxJJaf1cSUtIL/ayL2M5eNtpF8Em+ia3x0r5gJrqzUlDcEcDqH
 oNT439WpxIIbSZiXQKBSyrQslSY7Q7OL1A3z5kFHbqkjkshiU8yRsiqK97UYu+dZ88CUQsMo1t2
 5CY5FjgJHH8iXuyj7Sg==
X-Proofpoint-GUID: eW07yM_uMf-A-_lfh4miLG5dRVraolIV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX3qE1BhRc1FNb
 hsbduc0ZCj3hdC0+EP2g28B28LBDs3+iXnDFUH4oVbLox6DvZTyvKSI8pHW7DTjq95Zs381UZ2e
 9e+73m4JuZPkXBr7G+XSvCWjxH1AlF8=
X-Proofpoint-ORIG-GUID: eW07yM_uMf-A-_lfh4miLG5dRVraolIV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035



On 12/14/2026 2:54 PM, Aishwarya R wrote:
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
> ---
> Changes in v3:
> - fixed redundant dp_peer key clearing in sta_pre_rcu_remove
> - rebased the changes
> Changes in v2:
> - Rebased the changes
> ---
>  drivers/net/wireless/ath/ath12k/dp_peer.c     |  49 +++++
>  drivers/net/wireless/ath/ath12k/dp_peer.h     |  11 +-
>  drivers/net/wireless/ath/ath12k/mac.c         | 182 +++++++-----------
>  drivers/net/wireless/ath/ath12k/mac.h         |   3 +
>  .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |   4 +-
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  23 ++-
>  drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +-
>  drivers/net/wireless/ath/ath12k/wmi.h         |   5 +-
>  8 files changed, 159 insertions(+), 125 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
> index e945e4fc7b59..ac61088476e2 100644
> --- a/drivers/net/wireless/ath/ath12k/dp_peer.c
> +++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
> @@ -394,6 +394,55 @@ struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr(struct ath12k_dp_hw *dp_hw, u
>  }
>  EXPORT_SYMBOL(ath12k_dp_peer_find_by_addr);
>  
> +int ath12k_dp_peer_set_key_config(struct ath12k_dp_hw *dp_hw,
> +				  const u8 *peer_addr,
> +				  enum set_key_cmd cmd,
> +				  struct ieee80211_key_conf *key,
> +				  struct ieee80211_sta *sta)
> +{
> +	struct ath12k_dp_peer *dp_peer;
> +
> +	guard(spinlock_bh)(&dp_hw->peer_lock);
> +
> +	if (sta)
> +		dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, (u8 *)peer_addr,
> +							      sta);
> +	else
> +		dp_peer = ath12k_dp_peer_find_by_addr(dp_hw, (u8 *)peer_addr);
> +
> +	if (!dp_peer) {
> +		/* No peer means no key to disable. */
> +		if (cmd == DISABLE_KEY)
> +			return 0;
> +
> +		return -ENOENT;
> +	}
> +
> +	switch (cmd) {
> +	case SET_KEY:
> +		rcu_assign_pointer(dp_peer->keys[key->keyidx], key);
> +		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
> +			WRITE_ONCE(dp_peer->ucast_keyidx, key->keyidx);
> +		else
> +			WRITE_ONCE(dp_peer->mcast_keyidx, key->keyidx);
> +		return 0;
> +	case DISABLE_KEY:
> +		rcu_assign_pointer(dp_peer->keys[key->keyidx], NULL);
> +		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE) {
> +			if (READ_ONCE(dp_peer->ucast_keyidx) == key->keyidx)
> +				WRITE_ONCE(dp_peer->ucast_keyidx,
> +					   WMI_INVALID_KEY_INDEX);
> +		} else {
> +			if (READ_ONCE(dp_peer->mcast_keyidx) == key->keyidx)
> +				WRITE_ONCE(dp_peer->mcast_keyidx,
> +					   WMI_INVALID_KEY_INDEX);
> +		}
> +		return 0;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
>  void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
>  				   struct ath12k_dp_peer *dp_peer)
>  {
> diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
> index f43c3337aa37..f44fef204554 100644
> --- a/drivers/net/wireless/ath/ath12k/dp_peer.h
> +++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
> @@ -153,11 +153,8 @@ struct ath12k_dp_peer {
>  	 */
>  	u16 free_slot_map;
>  
> -	u16 sec_type_grp;
> -	u16 sec_type;
> -
>  	/* Info used in MMIC verification of * RX fragments */
> -	struct ieee80211_key_conf *keys[WMI_MAX_KEY_INDEX + 1];
> +	struct ieee80211_key_conf __rcu *keys[WMI_MAX_KEY_INDEX + 1];
>  	struct ath12k_dp_link_peer __rcu *link_peers[ATH12K_NUM_MAX_LINKS];
>  	struct ath12k_reoq_buf reoq_bufs[IEEE80211_NUM_TIDS + 1];
>  	struct ath12k_dp_rx_tid rx_tid[IEEE80211_NUM_TIDS + 1];
> @@ -240,4 +237,10 @@ ath12k_dp_peer_get_peerid_index(struct ath12k_dp *dp, u16 peer_id)
>  	return (peer_id & ATH12K_PEER_ML_ID_VALID) ? peer_id
>  		: ((dp->device_id << ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT) | peer_id);
>  }
> +
> +int ath12k_dp_peer_set_key_config(struct ath12k_dp_hw *dp_hw,
> +				  const u8 *peer_addr,
> +				  enum set_key_cmd cmd,
> +				  struct ieee80211_key_conf *key,
> +				  struct ieee80211_sta *sta);
>  #endif
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index fc0e30c5162a..0026c0e439f9 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -6215,55 +6215,31 @@ static int ath12k_install_key(struct ath12k_link_vif *arvif,
>  	return ret;
>  }
>  
> -static int ath12k_clear_peer_keys(struct ath12k_link_vif *arvif,
> -				  const u8 *addr)
> +static int ath12k_mac_clear_peer_keys(struct ath12k_hw *ah,
> +				      struct ieee80211_sta *sta)
>  {
> -	struct ath12k *ar = arvif->ar;
> -	struct ath12k_base *ab = ar->ab;
> -	struct ath12k_dp_link_peer *peer;
> -	int first_errno = 0;
> -	int ret;
> -	int i, len;
> -	u32 flags = 0;
> -	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
> -	struct ieee80211_key_conf *keys[WMI_MAX_KEY_INDEX + 1] = {};
> +	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
> +	struct ath12k_dp_peer *dp_peer;
> +	int i;
>  
> -	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
> +	lockdep_assert_wiphy(ah->hw->wiphy);
>  
> -	spin_lock_bh(&dp->dp_lock);
> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id, addr);
> -	if (!peer || !peer->dp_peer) {
> -		spin_unlock_bh(&dp->dp_lock);
> +	spin_lock_bh(&dp_hw->peer_lock);
> +	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw,
> +						      (u8 *)sta->addr, sta);
> +	if (!dp_peer) {
> +		spin_unlock_bh(&dp_hw->peer_lock);
>  		return -ENOENT;
>  	}
>  
> -	len = ARRAY_SIZE(peer->dp_peer->keys);
> -	for (i = 0; i < len; i++) {
> -		if (!peer->dp_peer->keys[i])
> -			continue;
> -
> -		keys[i] = peer->dp_peer->keys[i];
> -		peer->dp_peer->keys[i] = NULL;
> -	}
> -
> -	spin_unlock_bh(&dp->dp_lock);
> -
> -	for (i = 0; i < len; i++) {
> -		if (!keys[i])
> -			continue;
> -
> -		/* key flags are not required to delete the key */
> -		ret = ath12k_install_key(arvif, keys[i],
> -					 DISABLE_KEY, addr, flags);
> -		if (ret < 0 && first_errno == 0)
> -			first_errno = ret;
> +	for (i = 0; i < ARRAY_SIZE(dp_peer->keys); i++)
> +		rcu_assign_pointer(dp_peer->keys[i], NULL);
>  
> -		if (ret < 0)
> -			ath12k_warn(ab, "failed to remove peer key %d: %d\n",
> -				    i, ret);
> -	}
> +	WRITE_ONCE(dp_peer->ucast_keyidx, WMI_INVALID_KEY_INDEX);
> +	WRITE_ONCE(dp_peer->mcast_keyidx, WMI_INVALID_KEY_INDEX);
> +	spin_unlock_bh(&dp_hw->peer_lock);
>  
> -	return first_errno;
> +	return 0;
>  }
>  
>  static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
> @@ -6273,12 +6249,12 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>  {
>  	struct ieee80211_sta *sta = NULL;
>  	struct ath12k_base *ab = ar->ab;
> -	struct ath12k_dp_link_peer *peer;
>  	struct ath12k_sta *ahsta;
> +	const u8 *dp_peer_addr;
>  	const u8 *peer_addr;
> +	struct ath12k_dp_peer *dp_peer;
>  	int ret;
>  	u32 flags = 0;
> -	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
>  
>  	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
>  
> @@ -6288,41 +6264,46 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>  	if (test_bit(ATH12K_FLAG_HW_CRYPTO_DISABLED, &ab->dev_flags))
>  		return 1;
>  
> -	if (sta)
> +	if (sta) {
>  		peer_addr = arsta->addr;
> -	else
> +		dp_peer_addr = sta->addr;
> +	} else {
>  		peer_addr = arvif->bssid;
> +		/*
> +		 * For STA vifs the dp_peer is indexed by the AP MLD address
> +		 * (vif->cfg.ap_addr), not the per-link BSSID in arvif->bssid.
> +		 */
> +		if (arvif->ahvif->vdev_type == WMI_VDEV_TYPE_STA)
> +			dp_peer_addr = arvif->ahvif->vif->cfg.ap_addr;
> +		else
> +			dp_peer_addr = peer_addr;
> +	}
>  
>  	key->hw_key_idx = key->keyidx;
>  
> -	/* the peer should not disappear in mid-way (unless FW goes awry) since
> -	 * we already hold wiphy lock. we just make sure its there now.
> -	 */
> -	spin_lock_bh(&dp->dp_lock);
> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id,
> -							 peer_addr);
> -	if (!peer || !peer->dp_peer) {
> -		spin_unlock_bh(&dp->dp_lock);
> +	if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
> +		flags = WMI_KEY_PAIRWISE;
> +	else
> +		flags = WMI_KEY_GROUP;
>  
> +	/* Avoid sending DISABLE_KEY for an already deleted peer. */
> +	spin_lock_bh(&ar->ah->dp_hw.peer_lock);
> +	if (sta)
> +		dp_peer = ath12k_dp_peer_find_by_addr_and_sta(&ar->ah->dp_hw,
> +							      (u8 *)dp_peer_addr, sta);
> +	else
> +		dp_peer = ath12k_dp_peer_find_by_addr(&ar->ah->dp_hw,
> +						      (u8 *)dp_peer_addr);
> +	spin_unlock_bh(&ar->ah->dp_hw.peer_lock);
> +	if (!dp_peer) {
>  		if (cmd == SET_KEY) {
>  			ath12k_warn(ab, "cannot install key for non-existent peer %pM\n",
>  				    peer_addr);
>  			return -EOPNOTSUPP;
>  		}
> -
> -		/* if the peer doesn't exist there is no key to disable
> -		 * anymore
> -		 */
>  		return 0;
>  	}
>  
> -	spin_unlock_bh(&dp->dp_lock);
> -
> -	if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
> -		flags = WMI_KEY_PAIRWISE;
> -	else
> -		flags = WMI_KEY_GROUP;
> -
>  	ret = ath12k_install_key(arvif, key, cmd, peer_addr, flags);
>  	if (ret) {
>  		ath12k_warn(ab, "ath12k_install_key failed (%d)\n", ret);
> @@ -6335,29 +6316,10 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>  		return ret;
>  	}
>  
> -	spin_lock_bh(&dp->dp_lock);
> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id,
> -							 peer_addr);
> -	if (peer && peer->dp_peer && cmd == SET_KEY) {
> -		peer->dp_peer->keys[key->keyidx] = key;
> -		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE) {
> -			peer->dp_peer->ucast_keyidx = key->keyidx;
> -			peer->dp_peer->sec_type =
> -					ath12k_dp_tx_get_encrypt_type(key->cipher);
> -		} else {
> -			peer->dp_peer->mcast_keyidx = key->keyidx;
> -			peer->dp_peer->sec_type_grp =
> -					ath12k_dp_tx_get_encrypt_type(key->cipher);
> -		}
> -	} else if (peer && peer->dp_peer && cmd == DISABLE_KEY) {
> -		peer->dp_peer->keys[key->keyidx] = NULL;
> -		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
> -			peer->dp_peer->ucast_keyidx = 0;
> -		else
> -			peer->dp_peer->mcast_keyidx = 0;
> -	} else if (!peer)
> -		/* impossible unless FW goes crazy */
> -		ath12k_warn(ab, "peer %pM disappeared!\n", peer_addr);
> +	ret = ath12k_dp_peer_set_key_config(&ar->ah->dp_hw, dp_peer_addr,
> +					    cmd, key, sta);
> +	if (ret)
> +		return ret;
>  
>  	if (sta) {
>  		ahsta = ath12k_sta_to_ahsta(sta);
> @@ -6379,8 +6341,6 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>  		}
>  	}
>  
> -	spin_unlock_bh(&dp->dp_lock);
> -
>  	return 0;
>  }
>  
> @@ -7237,30 +7197,13 @@ static void ath12k_mac_station_post_remove(struct ath12k *ar,
>  	spin_unlock_bh(&dp->dp_lock);
>  }
>  
> -static int ath12k_mac_station_unauthorize(struct ath12k *ar,
> -					  struct ath12k_link_vif *arvif,
> -					  struct ath12k_link_sta *arsta)
> +static void ath12k_mac_station_unauthorize(struct ath12k *ar,
> +					   struct ath12k_link_vif *arvif,
> +					   struct ath12k_link_sta *arsta)
>  {
> -	int ret;
> -
>  	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
>  
>  	arsta->ahsta->is_authorized = false;
> -
> -	/* Driver must clear the keys during the state change from
> -	 * IEEE80211_STA_AUTHORIZED to IEEE80211_STA_ASSOC, since after
> -	 * returning from here, mac80211 is going to delete the keys
> -	 * in __sta_info_destroy_part2(). This will ensure that the driver does
> -	 * not retain stale key references after mac80211 deletes the keys.
> -	 */
> -	ret = ath12k_clear_peer_keys(arvif, arsta->addr);
> -	if (ret) {
> -		ath12k_warn(ar->ab, "failed to clear all peer keys for vdev %i: %d\n",
> -			    arvif->vdev_id, ret);
> -		return ret;
> -	}
> -
> -	return 0;
>  }
>  
>  static int ath12k_mac_station_authorize(struct ath12k *ar,
> @@ -7936,6 +7879,27 @@ static int ath12k_mac_select_links(struct ath12k_base *ab,
>  	return 0;
>  }
>  
> +/*
> + * Clear cached key references before mac80211's station-removal grace
> + * period, so it also protects readers until ieee80211_free_sta_keys().
> + */
> +void ath12k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
> +				      struct ieee80211_vif *vif,
> +				      struct ieee80211_sta *sta)
> +{
> +	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
> +	int ret;
> +
> +	lockdep_assert_wiphy(hw->wiphy);
> +
> +	ret = ath12k_mac_clear_peer_keys(ah, sta);
> +	if (ret && ret != -ENOENT)
ath12k_mac_clear_peer_keys() can now only return 0 or -ENOENT, which means
this condition is always false. Maybe make ath12k_mac_clear_peer_keys() return void (just
leave a log print there and return when the dp_peer is not found) and call it directly here?

