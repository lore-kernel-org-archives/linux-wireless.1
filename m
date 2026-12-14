Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245464;
	b=fBuJ5ySxkFLygM3glqKaCKkQ74DKaNoAbA4WfK2UFP/plpn9smd+pYqXQsYa5DcP83Xh
	 tvylMSbVy3d/7ehkJuI/I/9DFzPcXA9qo7IL2GqZzXHE8tGTs3rOou1jV6sbCYvrg1CGt
	 JyaaDQv/6x/l9JRG8L7gpF01QKaMh+rLd+PIsTVJ6EQtHDQ7uHsf3nUCXP5cqJvttpr2d
	 S7+pweJkdOhlbDuBBB9aExlnFrmGv2xek0QjAygzuNVtjP88qVSfr0rPjpqpVBsu1EoT9
	 L+acZJYm0u1y37f3xP0mCewfkFR1CqhTMdeQpCBiM9r/DMQkCbmdAvz6lefj0luijTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mDnLHAMBF6p9Bu3lF0Vp9bFfs05hHip+uZRbxvXj52A=;
	b=OnArb7AD0LZc6l2sZPuID+XbQS5J3wzAXxkhTAp4e5SuiBy/G74IOb5KXqBzsg+RXmV6
	 w0sgSKvaJTG0KAP6Nu9pXkoy1ozxSXlQZUue3SvZ3YHMg9NFsbbGYKt/X5AJdeC/GphRP
	 hVaFCPqcN6NRoko9hCW23c1U6iTSyU6AtbbAj8UoI9081vKS96VbI5RtmnZsRcJvYqb0g
	 8oY4+J0Tn1uLkAWBJnoH4G3HasR3CVQEXgM1Dz8wA3KdbSqTuAHhzXus1zMvwhsJM4iSd
	 urjK07H95dntrwbXpCZNaangHqlE8L/mxroSektSWY3nNp44nvbX5SMvLJV9DgYUfdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K/QoF7Dj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IA/m4pyh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0963606A33A
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0963606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K/QoF7Dj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IA/m4pyh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhGt63849154
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:51:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mDnLHAMBF6p9Bu3lF0Vp9bFfs05hHip+uZRbxvXj52A=; b=K/QoF7DjDtWSmpd2
	IAOIgfTPJjA2xqdCAZw0TK8xADarE3Z2LagDhb5BB0wsjdmcMeLeRzyGY2JjBj69
	VgN/TsTvkn/kSQn4D+U7J2EZcSR1udyCFHda421nvSQuIrEWuWgc0bQ9IRTmrlYB
	oWp5ZwaRHW5QaXojqSl0z+bMjJIXieStE4t8Qx7LV9DRqFagQq6O1JpNXifL6ORu
	zod0xK5V6HGEaoSpdZ1fjnlEVPSDwgDv5OB25Qem+iPAsWrPS2s0Sq5hs/TPUzAx
	brP7P59rh6qBZmn05sq6zTQH9G5iQgGb05WeEWsrgMZ2AKF+mHMYeshmaajQ8tOx
	c9Q3iQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcg49v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:51:01 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso33296755ad.2
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 02:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245461; x=1797850261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDnLHAMBF6p9Bu3lF0Vp9bFfs05hHip+uZRbxvXj52A=;
        b=IA/m4pyh8hb1dB5UYboWCFHl0jCyIYW98tNCQz81Uxfsh7huibXueNseY6Q42g0fP7
         4QTLLUpyHL0QsnWdCuDNQ5ApiPK7pIdM/55UhkNOb1H40oxej5Cur0zSGeStOIT1oPJR
         +Vww6z9tOSEkrh2iGmHtGb6+258Y9jMdLLPpeW7F/BG4yF4DkMbM0LD+psHAFfuMr5NI
         cot6LyGrvwaLLBsyal5nPrX6n8XcC8LVu7fUimnG6aVqqQ7RP9jCWAOeFfUU17tpnBkZ
         /xRw+nBVSZ2lDPbUZnK4xdL7vqCtl9+VeTuatuE4CYN8RV1imUmRqPlVDLnU2yltep/e
         KDVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245461; x=1797850261;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mDnLHAMBF6p9Bu3lF0Vp9bFfs05hHip+uZRbxvXj52A=;
        b=PKu5pPu89VhNe3mihSymc2Y2KPwCJ599xgUDLRZgMgRsOqFhDDNloE7VqjDYZDk6CQ
         FdxXqITqDXC32LzhnJr8EG5IGVNJQgXCi68cOf/YPRx7m/j7djGiCPNbBM+n1fs7O4Wz
         BZJ6HLEoStOSOdDnigNoZR2GsYEUt/ui5NYvdueBPer/dk8mphEird0NJq0fr8zf+GMc
         tKXjvublEhS3F1LOE9H+olr8NmzIvYGNxe94XOsLma8/HwJ3I5eE3QULDysWInPZtkBn
         F9QxU3YED8AeFGMDqWUzSAjJejMfHvBrVE6AU7wWMtMDUWBD+ULQh71HDDJ5WiFcwpQc
         1FTA==
X-Gm-Message-State: AB4q+uEKen5a4EY6TueaOSvCAmzrUvMRw9hfIk6dYQLWTMxjjaURWzQN
	8gNkU0lIAf81ZN7uhmkKcPqGj1Gh+u8lVjof4f8jx8Ya37UlfsUNE8NtknDvnEDn2I8EoebuYjo
	wv8Bai2qKvBKT/ZRNqDKfc9yUzvVq1FqwZ4x4wIvQRJRZW+srYiUjq0yVxTmma/OEE19csA==
X-Gm-Gg: AZFdTZf7pgcJPk1nAOjJ+B6OPaA9YoJGQTekLy2z4smF9mJMFvEJdtuXBWEM8WDeImN
	oH/ZZyvRt2dTDpS9bp4v6QSg8sqX2X1+4bMk+Aw1LGMB8os23s69bfv7An0g/Kk+a3aQYqBzoZ5
	7rKHqVDSJNWgeqp9pa/0uUK2bNSSCbM37WjuxTAFxoK7KUlR57TzGqXvOtzQGmmDWTFeKJ0MTCT
	C7l5URCazOP4JHWwYNuct5wX5c0Icc5oc77Z10UWdDMiZejjr4afDRF/XYlrw0jV4yuF7eanMLA
	/zg3bkdyUWVzztLXK5mNOWr/8n86H0pOBBBTyjyWrhncvpswR+z6hBx2qIOVWSHy7WhpNPWKku/
	F1TXwpA7JUoF/7B4jUMrKEelh2/ijPyejFt2MdJRszJrXwFWJAky8xJBFCbd1QtD4gm8rsepc4v
	ttCw==
X-Received: by 2002:a17:902:ef50:b0:2f4:9a77:25e7 with SMTP id d9443c01a7336-2f49f59ca24mr47636925ad.31.1797245461035;
        Mon, 14 Dec 2026 02:51:01 -0800 (PST)
X-Received: by 2002:a17:902:ef50:b0:2f4:9a77:25e7 with SMTP id d9443c01a7336-2f49f59ca24mr47636725ad.31.1797245460358;
        Mon, 14 Dec 2026 02:51:00 -0800 (PST)
Received: from [10.152.194.17] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078d61sm40147765ad.26.2026.12.14.02.50.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:51:00 -0800 (PST)
Message-ID: <827eef39-7d9a-46f1-800a-56e142479c93@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:20:57 +0530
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
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261214065435.905757-1-aishwarya.r@oss.qualcomm.com>
 <f0b1db8b-ed84-45df-8bf3-ad12660a4450@oss.qualcomm.com>
Content-Language: en-US
From: Aishwarya R <aishwarya.r@oss.qualcomm.com>
In-Reply-To: <f0b1db8b-ed84-45df-8bf3-ad12660a4450@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: BP6bkrzeMttJs6rmLorcnDrBLSNuXWHq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX2jg49Izleplq
 j5gi7kRd6lgmTq+DAudOzLEbzJwCr79LzoSQvoNq89isVhsQ9IDxzccs8wv04ExOq0hty87WObq
 uOcADvc3KhhcXzF6MZckoXSPIVMLCH4/fAT2/ADqnwzxF23vVnTH0uekL1W9el5qxBHC8rcAICv
 CpOtlsZfkrgknXvoO0rnLoIil1QzAKHFNfk8hrH2ohiRbJCjTIrYOHlWuKGzVunlqgIEeMDRbbx
 +M2pB5ulbH7ZdHWDt5XLGsZpv+Wm+q0ad5x3R2W96CwXJ6DaEI1MLdUQejRtWvZ3XgjgiXEyMfC
 E6ugRxp5Aj4VNCrUcCGossGmC8RmkhtrZBblQcY6DnQdyE95QzfUTZAY9l0zlvi8zwixPh2roLl
 mFbFcuK57AmKgHmF9EuGGrRCgUhpPyy6X/x3M2OCZ31rx9lb/h/xaIr0s+TGjNT0A/JIjr+LREG
 ylG9Sr30CMFpsaiYeFA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fca15 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=20WJ0UKm_8comfpWveIA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: BP6bkrzeMttJs6rmLorcnDrBLSNuXWHq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX8CWp5RBgwm52
 7surrQiuiN9nH+Ptt3z04UUcmyuZ0QlIhctyrfLfYLqUojU7BA+W6LmwymVG8jdqXvEUnMg2EEz
 hStELkBBAduJf8lFPR9sPBzwZxj/wRE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140043



On 12/14/2026 2:28 PM, Baochen Qiang wrote:
> 
> 
> On 12/14/2026 2:54 PM, Aishwarya R wrote:
>> dp_peer->keys[] caches ieee80211_key_conf pointers for use in the
>> data path. These pointers are updated by ath12k_mac_set_key() and
>> ath12k_mac_clear_peer_keys(), while RX and TX processing access them
>> concurrently.
>>
>> RX processing dereferences cached keys during TKIP MIC verification,
>> and TX processing uses the cached multicast key to determine the cipher
>> type for transmitted frames. The existing peer lookup locking only
>> protects retrieval of dp_peer and provides no synchronization for
>> subsequent accesses to dp_peer->keys[].
>>
>> This creates a potential use-after-free window. During key replacement
>> or removal, RX or TX processing may continue using a cached
>> ieee80211_key_conf pointer concurrently with the cache update,
>> resulting in the dereference of a stale pointer.
>>
>> Protect dp_peer->keys[] with RCU. Use rcu_assign_pointer() when
>> publishing or removing cached key entries and use rcu_dereference()
>> when accessing them from RX and TX paths. This provides proper
>> synchronization between readers and updaters of the cached key
>> references.
>>
>> Also remove the cached sec_type and sec_type_grp fields from dp_peer.
>> These fields duplicate information already available through the cached
>> key configuration and may become inconsistent with dp_peer->keys[].
>> Derive the encryption type directly from the key configuration so that
>> the cached key entry remains the single source of truth.
>>
>> Move cache invalidation to sta_pre_rcu_remove(), which fires before the
>> RCU grace period in station teardown, ensuring no stale pointer remains
>> visible to the data path when mac80211 frees the keys in
>> __sta_info_destroy_part2().
>>
>> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
>>
>> Signed-off-by: Aishwarya R <aishwarya.r@oss.qualcomm.com>
>> ---
>> Changes in v3:
>> - fixed redundant dp_peer key clearing in sta_pre_rcu_remove
>> - rebased the changes
>> Changes in v2:
>> - Rebased the changes
>> ---
>>   drivers/net/wireless/ath/ath12k/dp_peer.c     |  49 +++++
>>   drivers/net/wireless/ath/ath12k/dp_peer.h     |  11 +-
>>   drivers/net/wireless/ath/ath12k/mac.c         | 182 +++++++-----------
>>   drivers/net/wireless/ath/ath12k/mac.h         |   3 +
>>   .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |   4 +-
>>   drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  23 ++-
>>   drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +-
>>   drivers/net/wireless/ath/ath12k/wmi.h         |   5 +-
>>   8 files changed, 159 insertions(+), 125 deletions(-)
>>
>> diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
>> index e945e4fc7b59..ac61088476e2 100644
>> --- a/drivers/net/wireless/ath/ath12k/dp_peer.c
>> +++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
>> @@ -394,6 +394,55 @@ struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr(struct ath12k_dp_hw *dp_hw, u
>>   }
>>   EXPORT_SYMBOL(ath12k_dp_peer_find_by_addr);
>>   
>> +int ath12k_dp_peer_set_key_config(struct ath12k_dp_hw *dp_hw,
>> +				  const u8 *peer_addr,
>> +				  enum set_key_cmd cmd,
>> +				  struct ieee80211_key_conf *key,
>> +				  struct ieee80211_sta *sta)
>> +{
>> +	struct ath12k_dp_peer *dp_peer;
>> +
>> +	guard(spinlock_bh)(&dp_hw->peer_lock);
>> +
>> +	if (sta)
>> +		dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, (u8 *)peer_addr,
>> +							      sta);
>> +	else
>> +		dp_peer = ath12k_dp_peer_find_by_addr(dp_hw, (u8 *)peer_addr);
>> +
>> +	if (!dp_peer) {
>> +		/* No peer means no key to disable. */
>> +		if (cmd == DISABLE_KEY)
>> +			return 0;
>> +
>> +		return -ENOENT;
>> +	}
>> +
>> +	switch (cmd) {
>> +	case SET_KEY:
>> +		rcu_assign_pointer(dp_peer->keys[key->keyidx], key);
>> +		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
>> +			WRITE_ONCE(dp_peer->ucast_keyidx, key->keyidx);
>> +		else
>> +			WRITE_ONCE(dp_peer->mcast_keyidx, key->keyidx);
>> +		return 0;
>> +	case DISABLE_KEY:
>> +		rcu_assign_pointer(dp_peer->keys[key->keyidx], NULL);
>> +		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE) {
>> +			if (READ_ONCE(dp_peer->ucast_keyidx) == key->keyidx)
>> +				WRITE_ONCE(dp_peer->ucast_keyidx,
>> +					   WMI_INVALID_KEY_INDEX);
>> +		} else {
>> +			if (READ_ONCE(dp_peer->mcast_keyidx) == key->keyidx)
>> +				WRITE_ONCE(dp_peer->mcast_keyidx,
>> +					   WMI_INVALID_KEY_INDEX);
>> +		}
>> +		return 0;
>> +	default:
>> +		return -EINVAL;
>> +	}
>> +}
>> +
>>   void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
>>   				   struct ath12k_dp_peer *dp_peer)
>>   {
>> diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
>> index f43c3337aa37..f44fef204554 100644
>> --- a/drivers/net/wireless/ath/ath12k/dp_peer.h
>> +++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
>> @@ -153,11 +153,8 @@ struct ath12k_dp_peer {
>>   	 */
>>   	u16 free_slot_map;
>>   
>> -	u16 sec_type_grp;
>> -	u16 sec_type;
>> -
>>   	/* Info used in MMIC verification of * RX fragments */
>> -	struct ieee80211_key_conf *keys[WMI_MAX_KEY_INDEX + 1];
>> +	struct ieee80211_key_conf __rcu *keys[WMI_MAX_KEY_INDEX + 1];
>>   	struct ath12k_dp_link_peer __rcu *link_peers[ATH12K_NUM_MAX_LINKS];
>>   	struct ath12k_reoq_buf reoq_bufs[IEEE80211_NUM_TIDS + 1];
>>   	struct ath12k_dp_rx_tid rx_tid[IEEE80211_NUM_TIDS + 1];
>> @@ -240,4 +237,10 @@ ath12k_dp_peer_get_peerid_index(struct ath12k_dp *dp, u16 peer_id)
>>   	return (peer_id & ATH12K_PEER_ML_ID_VALID) ? peer_id
>>   		: ((dp->device_id << ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT) | peer_id);
>>   }
>> +
>> +int ath12k_dp_peer_set_key_config(struct ath12k_dp_hw *dp_hw,
>> +				  const u8 *peer_addr,
>> +				  enum set_key_cmd cmd,
>> +				  struct ieee80211_key_conf *key,
>> +				  struct ieee80211_sta *sta);
>>   #endif
>> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
>> index fc0e30c5162a..0026c0e439f9 100644
>> --- a/drivers/net/wireless/ath/ath12k/mac.c
>> +++ b/drivers/net/wireless/ath/ath12k/mac.c
>> @@ -6215,55 +6215,31 @@ static int ath12k_install_key(struct ath12k_link_vif *arvif,
>>   	return ret;
>>   }
>>   
>> -static int ath12k_clear_peer_keys(struct ath12k_link_vif *arvif,
>> -				  const u8 *addr)
>> +static int ath12k_mac_clear_peer_keys(struct ath12k_hw *ah,
>> +				      struct ieee80211_sta *sta)
>>   {
>> -	struct ath12k *ar = arvif->ar;
>> -	struct ath12k_base *ab = ar->ab;
>> -	struct ath12k_dp_link_peer *peer;
>> -	int first_errno = 0;
>> -	int ret;
>> -	int i, len;
>> -	u32 flags = 0;
>> -	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
>> -	struct ieee80211_key_conf *keys[WMI_MAX_KEY_INDEX + 1] = {};
>> +	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
>> +	struct ath12k_dp_peer *dp_peer;
>> +	int i;
>>   
>> -	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
>> +	lockdep_assert_wiphy(ah->hw->wiphy);
>>   
>> -	spin_lock_bh(&dp->dp_lock);
>> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id, addr);
>> -	if (!peer || !peer->dp_peer) {
>> -		spin_unlock_bh(&dp->dp_lock);
>> +	spin_lock_bh(&dp_hw->peer_lock);
>> +	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw,
>> +						      (u8 *)sta->addr, sta);
>> +	if (!dp_peer) {
>> +		spin_unlock_bh(&dp_hw->peer_lock);
>>   		return -ENOENT;
>>   	}
>>   
>> -	len = ARRAY_SIZE(peer->dp_peer->keys);
>> -	for (i = 0; i < len; i++) {
>> -		if (!peer->dp_peer->keys[i])
>> -			continue;
>> -
>> -		keys[i] = peer->dp_peer->keys[i];
>> -		peer->dp_peer->keys[i] = NULL;
>> -	}
>> -
>> -	spin_unlock_bh(&dp->dp_lock);
>> -
>> -	for (i = 0; i < len; i++) {
>> -		if (!keys[i])
>> -			continue;
>> -
>> -		/* key flags are not required to delete the key */
>> -		ret = ath12k_install_key(arvif, keys[i],
>> -					 DISABLE_KEY, addr, flags);
>> -		if (ret < 0 && first_errno == 0)
>> -			first_errno = ret;
>> +	for (i = 0; i < ARRAY_SIZE(dp_peer->keys); i++)
>> +		rcu_assign_pointer(dp_peer->keys[i], NULL);
>>   
>> -		if (ret < 0)
>> -			ath12k_warn(ab, "failed to remove peer key %d: %d\n",
>> -				    i, ret);
>> -	}
>> +	WRITE_ONCE(dp_peer->ucast_keyidx, WMI_INVALID_KEY_INDEX);
>> +	WRITE_ONCE(dp_peer->mcast_keyidx, WMI_INVALID_KEY_INDEX);
>> +	spin_unlock_bh(&dp_hw->peer_lock);
>>   
>> -	return first_errno;
>> +	return 0;
>>   }
>>   
>>   static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>> @@ -6273,12 +6249,12 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>>   {
>>   	struct ieee80211_sta *sta = NULL;
>>   	struct ath12k_base *ab = ar->ab;
>> -	struct ath12k_dp_link_peer *peer;
>>   	struct ath12k_sta *ahsta;
>> +	const u8 *dp_peer_addr;
>>   	const u8 *peer_addr;
>> +	struct ath12k_dp_peer *dp_peer;
>>   	int ret;
>>   	u32 flags = 0;
>> -	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
>>   
>>   	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
>>   
>> @@ -6288,41 +6264,46 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>>   	if (test_bit(ATH12K_FLAG_HW_CRYPTO_DISABLED, &ab->dev_flags))
>>   		return 1;
>>   
>> -	if (sta)
>> +	if (sta) {
>>   		peer_addr = arsta->addr;
>> -	else
>> +		dp_peer_addr = sta->addr;
>> +	} else {
>>   		peer_addr = arvif->bssid;
>> +		/*
>> +		 * For STA vifs the dp_peer is indexed by the AP MLD address
>> +		 * (vif->cfg.ap_addr), not the per-link BSSID in arvif->bssid.
>> +		 */
>> +		if (arvif->ahvif->vdev_type == WMI_VDEV_TYPE_STA)
>> +			dp_peer_addr = arvif->ahvif->vif->cfg.ap_addr;
>> +		else
>> +			dp_peer_addr = peer_addr;
>> +	}
>>   
>>   	key->hw_key_idx = key->keyidx;
>>   
>> -	/* the peer should not disappear in mid-way (unless FW goes awry) since
>> -	 * we already hold wiphy lock. we just make sure its there now.
>> -	 */
>> -	spin_lock_bh(&dp->dp_lock);
>> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id,
>> -							 peer_addr);
>> -	if (!peer || !peer->dp_peer) {
>> -		spin_unlock_bh(&dp->dp_lock);
>> +	if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
>> +		flags = WMI_KEY_PAIRWISE;
>> +	else
>> +		flags = WMI_KEY_GROUP;
>>   
>> +	/* Avoid sending DISABLE_KEY for an already deleted peer. */
>> +	spin_lock_bh(&ar->ah->dp_hw.peer_lock);
>> +	if (sta)
>> +		dp_peer = ath12k_dp_peer_find_by_addr_and_sta(&ar->ah->dp_hw,
>> +							      (u8 *)dp_peer_addr, sta);
>> +	else
>> +		dp_peer = ath12k_dp_peer_find_by_addr(&ar->ah->dp_hw,
>> +						      (u8 *)dp_peer_addr);
>> +	spin_unlock_bh(&ar->ah->dp_hw.peer_lock);
>> +	if (!dp_peer) {
>>   		if (cmd == SET_KEY) {
>>   			ath12k_warn(ab, "cannot install key for non-existent peer %pM\n",
>>   				    peer_addr);
>>   			return -EOPNOTSUPP;
>>   		}
>> -
>> -		/* if the peer doesn't exist there is no key to disable
>> -		 * anymore
>> -		 */
>>   		return 0;
>>   	}
>>   
>> -	spin_unlock_bh(&dp->dp_lock);
>> -
>> -	if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
>> -		flags = WMI_KEY_PAIRWISE;
>> -	else
>> -		flags = WMI_KEY_GROUP;
>> -
>>   	ret = ath12k_install_key(arvif, key, cmd, peer_addr, flags);
>>   	if (ret) {
>>   		ath12k_warn(ab, "ath12k_install_key failed (%d)\n", ret);
>> @@ -6335,29 +6316,10 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>>   		return ret;
>>   	}
>>   
>> -	spin_lock_bh(&dp->dp_lock);
>> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id,
>> -							 peer_addr);
>> -	if (peer && peer->dp_peer && cmd == SET_KEY) {
>> -		peer->dp_peer->keys[key->keyidx] = key;
>> -		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE) {
>> -			peer->dp_peer->ucast_keyidx = key->keyidx;
>> -			peer->dp_peer->sec_type =
>> -					ath12k_dp_tx_get_encrypt_type(key->cipher);
>> -		} else {
>> -			peer->dp_peer->mcast_keyidx = key->keyidx;
>> -			peer->dp_peer->sec_type_grp =
>> -					ath12k_dp_tx_get_encrypt_type(key->cipher);
>> -		}
>> -	} else if (peer && peer->dp_peer && cmd == DISABLE_KEY) {
>> -		peer->dp_peer->keys[key->keyidx] = NULL;
>> -		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
>> -			peer->dp_peer->ucast_keyidx = 0;
>> -		else
>> -			peer->dp_peer->mcast_keyidx = 0;
>> -	} else if (!peer)
>> -		/* impossible unless FW goes crazy */
>> -		ath12k_warn(ab, "peer %pM disappeared!\n", peer_addr);
>> +	ret = ath12k_dp_peer_set_key_config(&ar->ah->dp_hw, dp_peer_addr,
>> +					    cmd, key, sta);
>> +	if (ret)
>> +		return ret;
>>   
>>   	if (sta) {
>>   		ahsta = ath12k_sta_to_ahsta(sta);
>> @@ -6379,8 +6341,6 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>>   		}
>>   	}
>>   
>> -	spin_unlock_bh(&dp->dp_lock);
>> -
>>   	return 0;
>>   }
>>   
>> @@ -7237,30 +7197,13 @@ static void ath12k_mac_station_post_remove(struct ath12k *ar,
>>   	spin_unlock_bh(&dp->dp_lock);
>>   }
>>   
>> -static int ath12k_mac_station_unauthorize(struct ath12k *ar,
>> -					  struct ath12k_link_vif *arvif,
>> -					  struct ath12k_link_sta *arsta)
>> +static void ath12k_mac_station_unauthorize(struct ath12k *ar,
>> +					   struct ath12k_link_vif *arvif,
>> +					   struct ath12k_link_sta *arsta)
>>   {
>> -	int ret;
>> -
>>   	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
>>   
>>   	arsta->ahsta->is_authorized = false;
>> -
>> -	/* Driver must clear the keys during the state change from
>> -	 * IEEE80211_STA_AUTHORIZED to IEEE80211_STA_ASSOC, since after
>> -	 * returning from here, mac80211 is going to delete the keys
>> -	 * in __sta_info_destroy_part2(). This will ensure that the driver does
>> -	 * not retain stale key references after mac80211 deletes the keys.
>> -	 */
>> -	ret = ath12k_clear_peer_keys(arvif, arsta->addr);
>> -	if (ret) {
>> -		ath12k_warn(ar->ab, "failed to clear all peer keys for vdev %i: %d\n",
>> -			    arvif->vdev_id, ret);
>> -		return ret;
>> -	}
>> -
>> -	return 0;
>>   }
>>   
>>   static int ath12k_mac_station_authorize(struct ath12k *ar,
>> @@ -7936,6 +7879,27 @@ static int ath12k_mac_select_links(struct ath12k_base *ab,
>>   	return 0;
>>   }
>>   
>> +/*
>> + * Clear cached key references before mac80211's station-removal grace
>> + * period, so it also protects readers until ieee80211_free_sta_keys().
>> + */
>> +void ath12k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
>> +				      struct ieee80211_vif *vif,
>> +				      struct ieee80211_sta *sta)
>> +{
>> +	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
>> +	int ret;
>> +
>> +	lockdep_assert_wiphy(hw->wiphy);
>> +
>> +	ret = ath12k_mac_clear_peer_keys(ah, sta);
>> +	if (ret && ret != -ENOENT)
> ath12k_mac_clear_peer_keys() can now only return 0 or -ENOENT, which means
> this condition is always false. Maybe make ath12k_mac_clear_peer_keys() return void (just
> leave a log print there and return when the dp_peer is not found) and call it directly here?
> 
Agreed. Addressed this in v4

