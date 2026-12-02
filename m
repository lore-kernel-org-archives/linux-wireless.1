Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191167;
	b=i+bFB/qzDPfLn7ku0qNzadxSTF/LSAYUnSd0f2aSkKcd6k8boxmqDCinbtqsVQMHQBu1
	 zl7WT3I8apvXZC79BuKfv/mei2v8d0Y5my9hXzk25oVIr/O6eTQJSsv7QwHQ8j5UB7Vhz
	 jktpgV5W0UB1hvPoAgPrw4pGrqKTQUaCRY+kTV0bnWw++TPIzZOwght1lMxPpauEN44EM
	 VDo1J7i5panuwFFvtF7vkjKyG45XZpppPIgttnXf+jJ1QEiJziZhsk8OPRfvW5MS96HBN
	 ObsYzAUjGtkCRfxLIYnsxoO6fz7vue6azJq3eXQtfz1bXvtVS7+xj5Q6loOmtDX36FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a9Xm/dO8Ld/nnvrCkvLd7MatDh0On/gsSlcxmagLlQY=;
	b=xO8PrpyPKZuGWHTz0DSc/LdCqvbi1dYGTtpC7FP6ZncbMUPJ2YzaX3Tsl2Nk2mu7eUMz
	 BSx9KpqQq41iyhEcXXXIeTL0Vj/M7fhGhEPKAhLrFyHcVunMsLqmLnRzbW8dp3x4t3Zzx
	 /uS/x6pSUe13HskAqObmggxBL/Wl33KcTg2JtX6txuRq2Ulji8pjKFriDU8at62WotaQX
	 9sGehTjZ7u/liQjA85gUr9+g4q2JadAEO4OiTLpw1brnYvEOnJldVNL+L07NVjluXJ8bH
	 +UQdJ2NmmgxLPF5PPuhPL+7BL0ENcrU43Y8EXzLu7k6byZBiq4wdGN3n1xIith7N8wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LkDCws6c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S1o4rBhp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1231606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 05:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1231606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LkDCws6c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S1o4rBhp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uAju1675488
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 05:59:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a9Xm/dO8Ld/nnvrCkvLd7MatDh0On/gsSlcxmagLlQY=; b=LkDCws6ctwwPs98F
	6CdMoQUXYOo3Uf+QnVz3VcBTM5ADQ2AawK0wjmcpL5uh2hi91LvEVeEniaDOsdEG
	WAdLi/BAH6qc6/Hr9TiKaoKQOIwwaYDHC/KmqjnDMW3aLQcCTwPhU+sT6PmXqe1w
	2DTefG9Si9brEguQcSedo4pzaEjc35+E1LOJsxqOa8G9KxjrmJEroVTaGEGxyK1S
	DUugZV/g7I/gp3E9MYHSapVLBAmHK8EYOfH34qaTMwiAMd3AWH0b9CbPN++edvjG
	1FUbVye88MpKj4MtR0bon11gyzH/BWL+9URiJXRgKxAOCU7UFcxfai8FbdY9+nuh
	gm/pBQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3h8j7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 05:59:25 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd4dafdcf3so6244690a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 21:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191164; x=1796795964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9Xm/dO8Ld/nnvrCkvLd7MatDh0On/gsSlcxmagLlQY=;
        b=S1o4rBhpNshyRG26BrA3xVtqoT4ykmzjHM4rX8xYNJRnAhFpo8UiaIE5i2VMFksR9O
         KKot6kL+B5FohLXLPmHy2HMtjHEcAqY+3zoRYXucJ9IzD8kWb3RETYyw8VuXFedgwKxH
         3XCmXmEOGrmgrU5q3+nGndBRB+WOuAAHY4ND84v6H3KHZ8tZ+yTyF+1QfND6noqBm3Dl
         k3Bz9+51LDs5WYbyDBSeinI/hI9YJuCyne6+Kjjj7pF2/Tx6XB7mhUr3D/Sybl9Al9wo
         8tARsE90RcK39/5OUcgk1IVixC7ACzc2E4fQIZ6vp1ZMatCgddHQWbcoj6LD4XLipoB2
         6kxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191164; x=1796795964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a9Xm/dO8Ld/nnvrCkvLd7MatDh0On/gsSlcxmagLlQY=;
        b=W/XJaIlFJdYwQy/vp6PXMZDjK5jBh//iacfypMb67T6NezkleuBzmfAXKyEryAZVCk
         rS3fPrIND1k1Mmz0/FWIraoJC6283o7OQYqBl87xJEswlVSelXJhRzYVg3yV6fVXz/ie
         rb34/n4E7G3k9T0828YJD7HL3BLYqRqyUiovwAtj+Fj9Zz09mpKw/7ajld5TbGC3a6Ld
         zhQnFYn91GcEJXmHrjyb9834G8deRjYxKSSZ0bqZePNa2F3MDKxYEw3hqUIHjSQWjzrZ
         t5WKv0MxumhAFdrCKegGBt8ENeFrGHlMmlctIqnwytpf/SQPnTzPiztvjeTgspu4Z3TD
         ZkiQ==
X-Gm-Message-State: APuU4Z+05hr7mfXT6lwl5SDplg7TZ0kDKZXquDu8peykNnnQiAgGgDw7
	sHxHaUDsRKYQRLK8X3s1/oK6SzqFu6cvwRPUZGkGTKNAzOsiKo5b60D90TUO6RowrLpOQv3XPMx
	o7Wk9XnwICMpNJ5szcUKwZ8wJM1JkDHjugFc6Q7Bs475zxUN/gmZxdOWwDm5Nm5gqCZz7M8EyiO
	J2hA==
X-Gm-Gg: AZFdTZcvdusQLYoWBOtb0aBqAGojywuzc+OtlVdmULUjJU7lEQ3Rewm7h4Lon6dG/rt
	URN+++vnAsqOlunuBBbVtgedVWA96gLYaTfKMhqplWtqgYGCHNOCHqE4d0Ib6qNqiXJhnLl6vr8
	4VmIxjONxE2hY6rGIS6aBOSqwSn/ozuySZsTQpitT/BswgOvxgcD3BL99171T4xdgtXt82wYqyg
	HK2oQslx16XX+BhSN59K9R0qZC6vXjSPe0FSv1p35UJBn+lH7DfGMe5OkNPKBK7EeFKOxK12R+s
	+CGvnXUarDa0QOMFrNlvKc8HTTZoVJIisRSG3uQit/cWQz3nqHDGDmr9f3a132d8+fZJkakKdZE
	1dFBF/DA7oQ7l3/m9P8r5oyKphdhrIXrIehCG7vPMYbg/PSNri/UVYlDs2a7FRaoYUK2w2ClFTX
	kL
X-Received: by 2002:a05:6a21:4ea3:b0:3fa:e66a:fc46 with SMTP id adf61e73a8af0-4014ca45173mr46773776637.17.1796191164522;
        Tue, 01 Dec 2026 21:59:24 -0800 (PST)
X-Received: by 2002:a05:6a21:4ea3:b0:3fa:e66a:fc46 with SMTP id adf61e73a8af0-4014ca45173mr46773753637.17.1796191164073;
        Tue, 01 Dec 2026 21:59:24 -0800 (PST)
Received: from [10.152.194.17] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0100ccsm21075318a12.17.2026.12.01.21.59.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:59:23 -0800 (PST)
Message-ID: <606d6ad8-953c-4d9b-8225-c87a58341abb@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:29:20 +0530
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
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261111105340.2087766-1-aishwarya.r@oss.qualcomm.com>
 <d2de73b5-5ef7-4984-83b1-0862fa7242d6@oss.qualcomm.com>
Content-Language: en-US
From: Aishwarya R <aishwarya.r@oss.qualcomm.com>
In-Reply-To: <d2de73b5-5ef7-4984-83b1-0862fa7242d6@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fb3bd cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=n-3VlNAQePp7iWhZl0oA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 1IC4hEr3N4fU0DVuLc4TwcmgJ2Kagzp_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMyBTYWx0ZWRfX+sS2Nm5v7+Sk
 gUnm4d9+cq8KjqMOeuEr0qPtaWwWBQ1bB6dBo4WEZaNX9egk1K6PKL03mMcilVXtPi4SVnQTCNG
 Vd2NTIBPYKvNgZz2rJZkypPt+896U6I=
X-Proofpoint-ORIG-GUID: 1IC4hEr3N4fU0DVuLc4TwcmgJ2Kagzp_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMyBTYWx0ZWRfX6jQ7IcjJNPZ+
 aouRlFUYBZxULvKFD4cMIn3reb8+ooshint8Tp4A5OG6WEuac+7CWnCDN/Dqbmvxks8E0vLfTrQ
 BcQS5Y1AnvP/o33dqgD+xYpM76sEpo9kTbymelahj1ijKqdpxdVL9dgsZBd/AN8Irs20mNm2KP0
 XOFLQy7uwvGdDaU27msW/bKid9BqCFNCIWwOtTfum1fbeP8JQWENJjhBTaUkJoJsfDmqWun5m4b
 DAiWtkw0+LtbMCWjAZ5H4wXN+DcDtaq1mDm4DatuEVtEZF/PpPOM4SRWCn1gbVeDeHrDoGWDpna
 4H6WXq1POmFg7MFwliJHworApSliSinwpTO1Xa+kfevwqrKzcum36OEaRggphTxeY+Uj2BCCTPW
 f1LlYm2KXmFEPVi35RnK5EGvNPWJPgiT5Y4WJy/7NyA53eBRh08ldMpgrc3jWyi9jXUoi2qpvXl
 DnXmQbtaG2DNrS9DFXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020023



On 12/1/2026 11:19 PM, Jeff Johnson wrote:
> On 11/11/2026 2:53 AM, Aishwarya R wrote:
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
> Please rebase, this does not apply against the current 'main'
>

Thanks for pointing this out. Rebased the changes and updated v2.

> Applying: wifi: ath12k: protect DP peer key cache with RCU
> Using index info to reconstruct a base tree...
> M       drivers/net/wireless/ath/ath12k/dp_peer.c
> M       drivers/net/wireless/ath/ath12k/dp_peer.h
> M       drivers/net/wireless/ath/ath12k/mac.c
> M       drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> M       drivers/net/wireless/ath/ath12k/wifi7/hw.c
> M       drivers/net/wireless/ath/ath12k/wmi.h
> Falling back to patching base and 3-way merge...
> Auto-merging drivers/net/wireless/ath/ath12k/wmi.h
> Auto-merging drivers/net/wireless/ath/ath12k/wifi7/hw.c
> Auto-merging drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> Auto-merging drivers/net/wireless/ath/ath12k/mac.c
> Auto-merging drivers/net/wireless/ath/ath12k/dp_peer.h
> CONFLICT (content): Merge conflict in drivers/net/wireless/ath/ath12k/dp_peer.h
> Auto-merging drivers/net/wireless/ath/ath12k/dp_peer.c
> CONFLICT (content): Merge conflict in drivers/net/wireless/ath/ath12k/dp_peer.c
> Recorded preimage for 'drivers/net/wireless/ath/ath12k/dp_peer.c'
> Recorded preimage for 'drivers/net/wireless/ath/ath12k/dp_peer.h'
> error: Failed to merge in the changes.
> Patch failed at 0001 wifi: ath12k: protect DP peer key cache with RCU

