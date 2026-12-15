Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330266;
	b=P8t07BB2tcqTeH2z0f+TYoTEWFn3pdIwe+u7nv84Ry9aZCBxrDoUxvZ4p2T5Uv4MRaiJ
	 9zI3TAEZgImMIHfu9a7Nw42QoD04BKPnxoB7uNE0oNZJXiAbmopDxk9rDVqUMekDSiy80
	 ssR8tC5oP5mBdKRiSBa5Dz3bNsl2tF7z4sx08sRoFcfEJDBxwdkvShxu2x2LQYKqzG6pp
	 pFkkUsjab4f1mGFixl/zgKG2Z4z5WT1Ci9lY2YhicQHpEnmNs9IgEmzou8eGJ5u/3QW2Z
	 GuweKMTIouwgwzuTRF4JV3RlbftC1MiH0q7vk8hez24AmWHDXuMVvRvv9TGw9Y1z+Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330266;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zg5WEbUePI6H7j919qEFqpLkrsGO/VaP9bJJ4ixvpw4=;
	b=5YWEI6Y0nugcW+aj4Lvo9yhpLjWm1BAUy+f/omzjuVwN9pg2lwfyJTw9ZJaElfcdxO7L
	 OzZj9UTIV9Gp+VqWTS3fAm88Rthe6ibkr2h98onaqH4uBeKkMJFbzqTw/2+sQScmLc0lz
	 g6ZqPY08GTy9eYtf6lK0GsAPs93j7igszAA0KYkFPHH1ROsZB7wIpTNwSW1MrVWRGfG7r
	 ZZ98WqIOtcB2oyqu1yTEbJwGsz76PlnnbuQ/mXx380qHh6YSdqP4Yl4NWCZC9WtIRMHcf
	 GPBkmjrxwIGxEeMO0RHxDqc3YHWumHYlHiuWrZX/5A7mqUOfoRMUXM5Om6Hb2Frb8KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="M//sx89c";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dkbiw32I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AEF606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M//sx89c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dkbiw32I
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF91Rc93215594
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:24:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zg5WEbUePI6H7j919qEFqpLkrsGO/VaP9bJJ4ixvpw4=; b=M//sx89cTMAfh+FT
	bQ3XrOxEYHascpMyu4ss94p5ZwBLdjYz2SQrY5enEiSu4Q2aDZTtq4LF+TzS8I2T
	RW0IVbipKU4I2Qw5oKZ7nl5TCWH0UiEh4TnPQ3Pj0u0QsBldGbbhngfkzgnfgrNk
	nbpXs1tHycD6iFEc6X2E5UML9NxSNNdQCZkhJAc20rCQzAxQmet4mR0/jKiSVTtR
	YZGy6oZaZoepZb9ueYEJ5oxMNAJWJP9Urr5n02n2Ud5KBUbyL0+uVE98jDfcYrNz
	QxBUfn1h9j9Lx0WYCas0cHS7MImVVKzGZ1R5wsov5tb1XwnHsC6TsK2XKSpNKvpX
	Ymj9TQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtr64-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:24:24 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f08491d837so5212715ad.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 02:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330264; x=1797935064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zg5WEbUePI6H7j919qEFqpLkrsGO/VaP9bJJ4ixvpw4=;
        b=dkbiw32INSSYELWFb8JkUGpOoM588mZ7S8zwc9905srx9YUVd2GDmPU9UiezK2nZNL
         QO95mbXyVmrkgeHIseGDZwhLHk3LPJpTO7SmCHyb26eK3pZOM+LSOXdsY5GuaJsTDAf8
         lzmfHPzpbNMT77Q7O8jAYgSbwnYYLc1b1tbt4f31RFIePB9bDze66v0uArRcONAvcGA9
         Y54+qNEzHyxCiNMvkUvcmvt6VUUqfQxzL55V3AIzlshXjFKrlOQkrvLlT3gaA4+RqIzJ
         L8uFIJoJvmMyTQpc7Q/IvtN/2kuGcV1dAJLjzJon72cBwVZbX3Uy5U4IcuVb0IYt+dnW
         K/zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330264; x=1797935064;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zg5WEbUePI6H7j919qEFqpLkrsGO/VaP9bJJ4ixvpw4=;
        b=efkL9W3SxxzTNQXvltI5zy1M+Igtfilrr26LqYW2iy9HqoqLG1nus0XNZwlTaUlWvB
         h54mWbugMpthFLxQD8kA9Nq3UEoYzv3mrNE4uLE4JM7rBtY6zI0Mcsg77KIKjznCnO4H
         hw0rT9QPQWf7yk72/XEAaVbbyGFb7Dte5h8erBKdXXrzCIHRc+qSloRbkkKyyX98NjQz
         fhIQgIpkXefCMY/YYCXMxYGp4CMrbMSFJ7V0hO4sZIAwBNFyXt7qz702tFeomEYUj/4B
         N2Y8dYPnJ+sVAlZyHM1YpvrAj2YqeoQJb8sUWjKrWeNzhSC6UyjlMOKR4I4nWlR2hNEM
         XYhA==
X-Gm-Message-State: AB4q+uH7mtErvaTNMQRQLT5fkAgyiCOi4unYe798Lj/fkmfj4CTbM+SU
	duAH6kzg0UCwiKqXtrEVKDcwLCLw+WIe8BMt1wKibrdHoA5zdNh8vUVZqFv5JYnvicEacfePXQv
	KWNe95EsIneqrhU400ysjSDASoyfNKoopPee3tO+yXiw8TL1Pft6uRxvo6VM2vwt+tXo2XyVMuD
	xWhg==
X-Gm-Gg: AZFdTZcq05H84OIxvyJIyJKW4p8gZ+DT382U2C7ywTLlJZ6hXKe7AZfk/uHEp8Fj+NZ
	AMoZtKZ2Z4sNy/KNU34hmJtnnQWolwHMYFsfnVWdYpzPkc1VJDkf57Zuag1Rt6om/3E0acZ8UKQ
	DzYXPKxYroEm0dhIPQt2WBmy+PN3DjgcrjEYG8tjv34AarDSyW4MTx3/M952RCej/mLDlbREaGk
	3rPRL6qDqA2qv9YpoIPj059/fuY+t6zxmd14MKp7cPdi7FR4pNKtO1XYAo1chUSC8EqWQNy9J+w
	4KRb7XVDPV86JiIGju0PVnZZtgFJlgpGy5UCYgAYGsUHXHYKf0q5L3OVKa/lD20RzeaLEuXgLw9
	8yODIkHOrFk/7pDSwQldugqe9CQYWgD5nQxf+Cymdp4yJyCSx/L0WOMrdHaIMkPo+MI33XjMLaA
	TFSHlxLe4wuNbYkkvqC9AZngOKVsdz+VS4
X-Received: by 2002:a17:902:f607:b0:2ef:e36f:c51b with SMTP id d9443c01a7336-2f5046b5b25mr15092435ad.48.1797330264235;
        Tue, 15 Dec 2026 02:24:24 -0800 (PST)
X-Received: by 2002:a17:902:f607:b0:2ef:e36f:c51b with SMTP id d9443c01a7336-2f5046b5b25mr15092245ad.48.1797330263792;
        Tue, 15 Dec 2026 02:24:23 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d02sm14651155ad.32.2026.12.15.02.24.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:24:23 -0800 (PST)
Message-ID: <d516a128-51e0-454c-b908-d35e3a2b12f3@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:54:18 +0530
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
Subject: Re: [PATCH ath-next v4] wifi: ath12k: protect DP peer key cache with
 RCU
To: Aishwarya R <aishwarya.r@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261214105015.1170918-1-aishwarya.r@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261214105015.1170918-1-aishwarya.r@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX4k/kg08T+enG
 yWi06gvDjZPoQd0K2Y3vA7IJBeWHxJemMKAx7bXxeEiklwwv8wGH62PTQEN0eBkld1KZyHo2sHP
 SjH0ELMsXaycLoj/O7p7sHHx+KQy4DE=
X-Proofpoint-ORIG-GUID: Ol6rwmyw6jIvf19daxRL8PcE0W575RO-
X-Proofpoint-GUID: Ol6rwmyw6jIvf19daxRL8PcE0W575RO-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX+ziaLGpaaFYs
 XK+weWMtr1DLG1Wc1Ivira+SsoJFPwRh0UX3lt+H5QSrG1ewqEbiRM4OlPtH0lDUQX1nXpxQXjv
 PYGPb1kQ95VY4QC+moqL13+jUv/IdQXutGwB1LMiYTlbCzmSNsLrHcJD8YhD6E3GiQfJfRTyoNU
 2c2+PExbdW9ETCjvwxB79hlGVxD07OHouCq6jKFBRf+F2tvMUQMIvoj0XFSofrRAMDoNAAfW6TX
 qfQ9BYhZerd7XqplcS8SiFxk798NZUUfB/d+BhZGCf62JCRgB4v5ijuR6rWsFD1JLN11OazkzUA
 gyXA1rnTV8XwlfmuTwol3o/q6HCsjgewBbM+Otp88rfmafSx6ct7H7QRuEE/WMs2NG2uZ++vWHc
 FhGaospj26ujZsZmDzF2yp5DCXbvQgU8O0ZRcVtG2gXHm3E2pW3qxu3FIsi58W5BYQoXONVTu6C
 X7uB0QsZqFGvFrIF2lQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b211558 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=epOt-NzuNbHtBGs6fMEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041



On 14-12-2026 16:20, Aishwarya R wrote:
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
Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
