Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609955;
	b=NeTwKXbZpIYkl55cuXVPnhSKeHkkkDYL1lfCXfrh+iSEHVvk1WcPxONZ3ECH/Xy6Y9gp
	 EGfUFXhz0ByrsYQpEAdFgLfGKTrt7he5osM5lk+HJMkViOQ93VUC5nf3VlAvRtP0nFwgd
	 lpuyy+KZ3iThdup7l3FqWxSdDAUQt4kzPMpXRNJfuzm4GMAJs5uGmNY0BoFr5G+QA9Nmo
	 qAW1X5SrpJLUpOUjIj2U86f/xgVCx1s2jOa5hbcqcWkzhJcYT02mGtLBvN0OdAtHyuC0Z
	 nKs9a0pTL8C2Bh0E+7SVG1NUVZ1NAhRbOBco4nuwK8keQOrYlfjVkHCs1/bko7yh3vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=//NX2cZflsm61RoDqt6Ht24OJSPP5jnhpyex6eYQD60=;
	b=kYntiwRAGRAJMCIafN4TPhf/VJezUdjNc/vmJFM/+y+9t19ntEAoVTAoO0i1vYPNNzel
	 qKbyMAcGB5TLbxCBvWpqV0bTlO0v1tPaOOupjMwLbs6IM2BrcE/Z9+KtfRHQZRmz+XNSf
	 od21lbm6UZmg04NAhdpmWVUQqgm0VhM3PXOGIEPZAGXPhiz8upeNMfBGlzhjRFw7Vht6l
	 HYxJI1BOyQDhOsxEYXxUJH7xtot4XH3EZX/7q/WVFvfe1sfBctUOC5isuM/Eh+Yf01Bj+
	 pwYZSAQ9U6UsfSEIywtmKLeIGeFLYpvs2eZtCNxkDyuT9RCbU59flfnJducxW8XiEiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U877WUQB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWH+nPF1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93D1606A31F
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 02:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A93D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U877WUQB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWH+nPF1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706kQw1441546
	for <linux-wireless@vger.kernel.org>; Mon, 7 Dec 2026 02:19:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	//NX2cZflsm61RoDqt6Ht24OJSPP5jnhpyex6eYQD60=; b=U877WUQBZiKRsx2z
	qCkxv38wAz1Ft0YA0rz9rDKaImomeCihCLTHjqH+WwH5LsnvyCgoQ+nWXTw4IL6e
	GXG4ljVn1jikUJ3aF8Q6jjcTG6mTvp/DMw9iCpHHaJ/vBb2Sxz9+rK6ttr9mi7Ie
	17qWMjHThgkwLIbeSMrJiS56RfRDJbrmxoABEXjEGklkX3zbAc5F9THrnIn7gFBI
	w7zF2bKUUe8qFEJ/pV69bUpMLcwYBbHleSguOXqfHoJb3jVFj1HtHpxDF7CvhrdQ
	iwkN2XpExo+wABz0q8SxUZdGD4Ruc5VtFBb1yGMV7iTFSEp8xbtsl8Y41pGS1P2Q
	vQvz6A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs54gt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 02:19:13 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so4453479a91.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 18:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796609953; x=1797214753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=//NX2cZflsm61RoDqt6Ht24OJSPP5jnhpyex6eYQD60=;
        b=iWH+nPF14IcJ2K8Ht0nA+NsTFcrpJQ2F/4mwaIodSAVQVGuZqEtitmWFtUBZh6R+Hv
         BTB9BT5W5Wlm3JWg7jQaezv00dLeylhdMWDROkwKPU8dmtwZ33LWvd78P+w9JOSIp/jD
         fvqo5/LM+NtvxwmwJ/iKUAU+LL+J+3SaWs6twmLE2WomzueLCZST9MSuT/T+6SZ6RvM4
         z5PdfsRIi50Mn8a/wNaDiq2AtrrMwiIFfftDQmImZt4uSz7gX+eRy7Vni0gv5LYOLBbA
         1W096P74bqr5xWup7NSXI8Jk/1bg98x1DjM37zR49NL3AkGiLWL/bKHOBWVNfEqvsCjl
         UG5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609953; x=1797214753;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//NX2cZflsm61RoDqt6Ht24OJSPP5jnhpyex6eYQD60=;
        b=PLs58hwmQR2wz9OhCa16RqfObl2T3B9cEjpEVx6Xd9nDEDglXU0vIX+oh4LlQ2Lgzi
         OFAcr+5tBnbfS2GxsmTkCbgziFz8iIvzpZ9tNjr9JqMQWaMjoLdrInfiI83/tBSX7tGd
         KWuWyAcCUQe7FLNRR+HtBi/AoDBZIaJqYuSkiqMcWtVv8cCDm8H6BgUCuASEWQAtcsTS
         W/d00g8Du2qmUgJ26oAINvys1NXac6eNiM6DMSKx5HIb34hbF/+JfF7SfIxRlgTEtBLP
         LKCYD4dHgauQPu3Kqh+3fOnDjBFl+exAnIkMtDkCD5y59y5fbNqXpUhB4hIxk31VS+zu
         JpZw==
X-Forwarded-Encrypted: i=1; AL+hErHN6qYsf1fsa0EZwXMHWvFW8oL4RZ+gAMCQ9oBklRI4EpW2+S8hGoACh2aV39ae098F0C/fscqdPPQ+sL+Sow==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0rNMg4nNY0mEpUb1txVO78w11h8cSe3kz1M4nOUju/QL3O3IS
	PqMHyTKZRBStMXZr+al3OAIAr4bLWvydKIKhDi8bmavOraoGpshEhCj1NhnSvCcN5TlMijLUzRe
	zw9pL4ebT5vzeS6Hx/R0Krw3TYowJIrD7v9QB4YO5cGI4uMFdXKG6jrykgsMDgEjjhixGLw==
X-Gm-Gg: AZFdTZcqcybz5Ic5UrjQ/aMW5atMgaxlPeA2fKdRm2IeQWKwD7Dn5pL7mvTm+vpeN5W
	8Du44+QrD0uqkU7Q5VxXqdhouLICR/3PmAtlj8IjRe8y4CId1dnLRTYBtrfNJ9c7fKRDkNbL0X6
	Ow8SqAPtkYPMoeLVmWq1PyQSSbv6866u/fC8NmwGG6UO9JRrPQF2zAwilioOZBcdL3xVvU6HFma
	rkOPo4fIKjV8Y5xIAoDUxCIOlMwSDtqQF28xhaLd0KYq7KwglM0biwiABa1QpKzRywy99ZuZApo
	NQNeGTyp24KjqSko4Q/PVBolnprFCgnpPdugaE/BcPM5lS7EjJbDn/Xt+vbUw1ADTU6yK1cvEVe
	+0FdF99y4NGBJ8gAE7LrJEQQvvaGq6XlBzfTZQTO0Bg+b4BpJl30Lt3py3B5/gjohf0t7XzRcu3
	YjmEY=
X-Received: by 2002:a17:90b:248f:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b5e053b55amr6024538a91.3.1796609952942;
        Sun, 06 Dec 2026 18:19:12 -0800 (PST)
X-Received: by 2002:a17:90b:248f:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b5e053b55amr6024524a91.3.1796609952518;
        Sun, 06 Dec 2026 18:19:12 -0800 (PST)
Received: from [10.239.104.253] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm19914534a91.0.2026.12.06.18.19.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:19:12 -0800 (PST)
Message-ID: <214a4738-6420-4133-8c68-c1dfcdbb82c2@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:19:07 +0800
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
Subject: Re: [PATCH ath-current] wifi: ath12k: fix DP used for WBM error
 buffer refill
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>, Kalle Valo <kvalo@kernel.org>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
References: <20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-v1-1-21eff2270080@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-v1-1-21eff2270080@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNCBTYWx0ZWRfX/MOtnMn/0so8
 usgU9F00Pdgvr5ScHgTikuFFEMNlXxkCDSGztOQFXeaqMTSXhmSN7lfdUoPOcaRvjJqmHzwiDjg
 vWkeH2voWmQEv8bgYKvckf6SzUf44Is+U7ZoHtmhqEELru2u13cKhRfMwFeyaXz052t6mcgOQXX
 nrzFjJynNh5QKshs0QkTt4k0O+H9MbsQOLCV2KC9j5CvXPfGPa+xtJye9wZ7Txq2Ja/LWyjb39D
 YPWUY/qbuLWos0cflJbLLaHY47XaOXypY+26bXch6+wkGpyXF8O1iAPEBl8GAn6dORs0gvK/0oc
 lFH8Jm2kQ4pvXtYRgdXkKCbwfjrsXDp0CyQukgCiFuj9otiyxAV5dGkcs+0xauPMy0pQGGu8Jx8
 TLe1DXnB8y9piVTc77wy2surxwbU6g0f4TkkFnfuLSjDaiQrSyOoMBxkHBLv5gWM6yBnY7EKq3c
 q+LPI41DdbwecexycBQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1617a1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2NkOiLrFIAxAN-kG7esA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNCBTYWx0ZWRfXwW5wBGnfKupJ
 H21eLQ7Igqpt413gklZk/8Q66giW/k6+VcYhkb7GqExupiltlZ4frlviQCnmdI3jWYbpDqLpQmC
 tWlO8oS9T87HzzzQjsKvPUxHDfFJOrw=
X-Proofpoint-ORIG-GUID: DKV2HbI2hKBUsbhB5C5pzH0wE2hRNtsl
X-Proofpoint-GUID: DKV2HbI2hKBUsbhB5C5pzH0wE2hRNtsl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070004



On 10/17/2026 5:36 PM, Lorenzo Bianconi wrote:
> ath12k_wifi7_dp_rx_process_wbm_err() replenishes RX buffers belonging to a
> partner device, but passes the current device's DP object while using the
> partner device's refill ring. This can map replacement buffers with the
> wrong DMA device and access the wrong RX descriptor state in multi-device
> setups. Use the partner device's DP object consistently when replenishing
> its RX buffers.
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: 1d18b197bc4b ("wifi: ath12k: add partner device buffer support in receive data path")
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> index 95d87dd67872..c3e4ec0ac281 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -2052,7 +2052,7 @@ int ath12k_wifi7_dp_rx_process_wbm_err(struct ath12k_dp *dp,
>  		partner_dp = ath12k_dp_hw_grp_to_dp(dp_hw_grp, device_id);
>  		rx_ring = &partner_dp->rx_refill_buf_ring;
>  
> -		ath12k_dp_rx_bufs_replenish(dp, rx_ring,
> +		ath12k_dp_rx_bufs_replenish(partner_dp, rx_ring,
>  					    &rx_desc_used_list[device_id],
>  					    num_buffs_reaped[device_id]);
>  	}
> 
> ---
> base-commit: 08a3f02fea636e97a7422d1512f76dacdb5b0887
> change-id: 20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-2c7ec293f37e
> 
> Best regards,

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
