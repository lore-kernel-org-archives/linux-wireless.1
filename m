Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587479;
	b=dsBNQdualhEGbUcKyN0V5W/Zq2OWZaI839ZJ27+DR9yme3Rs/fvBuzh7C/GQfoY/3wR1
	 ZvB8tNjRw/g/4I3uaAR3RFqxNhRxFIeBudJeYp7mrwouKB3cJKXd47bqmKemtwGgfRvWW
	 FEhZAytM5yetc7pUTKmWSPOAiKbvfH7eADnCc9jxKaR3aef15b67rGWenSiNbUVc4w1fq
	 p4A/EicjdoaKVRxf33Ms+kFum2T/WvMfN6d3AGEL51bUTlhb6Lpv3XoHmazdh0HKgQ4EK
	 pokqaSRwcDW9LYaeQLklja2WI/YZb/GcinhhECollp8G1Hm8sgl7Vb0DPqdV0B5Onnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Cc:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k+kPA1BTOyhC//XOl4GtTP3xvgnclEJj413FLAhgP30=;
	b=LNMJDThZd9aLM2GXCzneiIGBqSpaTLYCmD1Rv0iuFS6CDLGmqc4hI90pkhmBOcf5ILq/
	 hUVVEmL7kV9RyqMC35GRS7mH2Qb1qCoFJkTcoQ2ezVZNX+An5bg1NpgIWmJ6kFJvJmOaC
	 e/5GSuuSZneB5ChlJED7iSFL3PtZG/zeQSnv3WKsswOpdvwQ/rLfjBnuYevLHHomLlUsn
	 GwkVWlCTy2diIgVn6jnU9bDaaYD4ZA7BFxZY7iRTJThOi4q1+ChecZLd0PYUR/PW2gKbM
	 GtDROkn3Bx5+6uQg31Hgr5e3FbQHr6sD1mrl2xUj/KTjoZKnMfecoZPUeWgIlyaFBlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=alrYPxnm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=guWesFyn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA59606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA59606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=alrYPxnm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=guWesFyn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QJ184067163
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:51:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k+kPA1BTOyhC//XOl4GtTP3xvgnclEJj413FLAhgP30=; b=alrYPxnmt8ddDznr
	FuFUKGWj9StXv9Ab9zztvGWiXDt2+QoO8uAph0LhDM6Ef4Yez+4ofFLRwa/s8IcI
	VgbA7PZW7xF1C4opBs1VQrzqvtoG3z3S4ApuTaKbneoAzf6tKzqFuapoDOuI41KI
	iJxGDZzI6PXG06fHDOYsO3AFIw5KRrRpuOdWax6AyBzsDSDD8rLfEBHygn2KzHUe
	dYqs9dAfrNghN/3jNSnDqPp57f8FvhEMnwIwmi9WKXPFeOwWVI0PN2E9xas9eVbb
	jJAuCF/fN7rSmXq1OGwn8cdxrEmpRsSOYiibnk+ITGytfX+5hxe3+OufEJBZgFrS
	ZXfDYw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9ac7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:51:18 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b574438300so2294966a91.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 01:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587477; x=1798192277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+kPA1BTOyhC//XOl4GtTP3xvgnclEJj413FLAhgP30=;
        b=guWesFynIaTmkf4MkU0PlMow56QbJuc9baP87Wka+3mhQxNAdfb/6Eg7ztgMfREE4k
         cXWyTCOND0itDPyS19TzRM5q3nV4j7c8jU9bkTzk9/Bsh9C+PaxONWmzd+9XTXuznAXu
         AHzBZHZC4ERS9QdYL/F+DvARaARihkuFDtNF1f1rQp0Y4S6XciYAwtJtK5INpgPALEJf
         QfQWInF32i+jebTsS6aoY3A2PnRgSd3D5OVWmjQghZqrEr6g3EM4pGlcTzxF9rMWP0kr
         0zcWKGBrylzkKaXTLhkptOvp15eype66CWUzdGFNq/Vt1SOVfDhMDPrHUV2hqTEcPp+V
         hTuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587477; x=1798192277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+kPA1BTOyhC//XOl4GtTP3xvgnclEJj413FLAhgP30=;
        b=Q9gUHHwrslzFTxdyAwNODwo84xDrDIp62P2dXqVUCWeTA6t9u4Ex8yEaEfkpE6OJw8
         hoLeyDovjQZkTdNzxCWiVFfcgDptS5xWPI4ygvlq4e1FGy4z8NvpSeBS10QLgHMzvGzI
         wvikn1rybSIxA8M4O3u6LbxFQNcPI0hvBvr6wN5MQt0I1J1NXVHH49ThuJm3mHQZW+W9
         tERQj3ZPb953/kEDNaB1TOuU8cyorYhwDf4YMlySOIoKIGarw6A2AJDlNLju/ec1K6o9
         pYFEdm7o+GuUYMDrAfnUF1UfB7Hr9wDaVT8CGgaXqoc9LGXPyCi5tyuwnQ1T3v4BQKVB
         zOnA==
X-Forwarded-Encrypted: i=1; AL+hErEu0wxipHFleBmvz+wQsF2UjsVYuJ9Y7EDJ0QBVRrHsi40EXLqxfmABW5xuCfks/O3qbRFZPJP5bISfXd62Aw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGMRo1dp5PXaPUeIyOWqvE573xbEhbDXQndw79Jd8tAcXqBhmR
	8GQg004d7FE4W3/ObTHkXg03lKbkrTC8bYiUugYi9D6h/jgDkROyHL+hfyddCQO8yINo20bo5HP
	cDJNMw368jSqnmeBqQ4Luh1ZK2XLIxCY0SloVSxf5PoZQSP62deElyY7OCkX57FeXkhzOlaahsY
	vAFA==
X-Gm-Gg: AZFdTZdQs47cXpP6CO8+AsipLnYQ3OEBzhiaGf45xr7YfnBagvS8cCtjXnryx26+uYJ
	z1pRisesLpwU5QrHK83ncDKuae+NjUxsFz5RLAlJAE78nGw6rUHCqzR/ytdMMJERGLcVpIehqI0
	z8G95LqZYJ8TkuCuZrJUj52Vr3Z2XZnq5UWKRxqemXT+w2aKcE5Y8xG2UGHc5ULpLcJnK4V7WGb
	B1sadPuViWxTY7K9ozPh+SVNx7CQpbzSPAzchagNGiK4zSti9Fw80o2FxggCg/zqDMxUHzmjnvI
	rKn35vwPlyRKAf6vQ9mFkpY1tz95nc62wN8+eiPfDcGHXbRKFp2hvmph3qtZjj9KrulVKOM3SeQ
	8KrlXjaBoGIAYPgYWGbeX87Lu4k9V2r7HoDK4nybbG/UyVeWYGTIBOgWKKeU3J4JGG5pJHw4J3/
	1kNSSa0c77RguAa2baNlmDrswUn3FV
X-Received: by 2002:a17:90b:2dcd:b0:3b9:5cca:745b with SMTP id 98e67ed59e1d1-3b98f6bf3dfmr1387578a91.53.1797587477314;
        Fri, 18 Dec 2026 01:51:17 -0800 (PST)
X-Received: by 2002:a17:90b:2dcd:b0:3b9:5cca:745b with SMTP id 98e67ed59e1d1-3b98f6bf3dfmr1387560a91.53.1797587476760;
        Fri, 18 Dec 2026 01:51:16 -0800 (PST)
Received: from [10.152.204.133] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm21433738a91.11.2026.12.18.01.51.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:51:16 -0800 (PST)
Message-ID: <c9789c7e-8e6a-453e-bcd7-b814f542d8b1@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:21:13 +0530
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
Cc: karthikeyan.periyasamy@oss.qualcomm.com, linux-wireless@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath12k: clear group registration state on
 CUMAC setup failure
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
References: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
In-Reply-To: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX2YBqLIyOx/xX
 cY/j32cFWH7CWJ8oFd2hSTXOOwOtl6anbjZQc5W7MBygnYr5CtR8tWAwTlHB300H48fENRYIDMO
 vTdXhpaxAEDW9H3gvXX5E/PytcYHswc=
X-Proofpoint-GUID: KWHIkO1tZ5xZmrPAVnmFB1ZbnPgl9fxm
X-Proofpoint-ORIG-GUID: KWHIkO1tZ5xZmrPAVnmFB1ZbnPgl9fxm
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b250216 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=tv0Spy5T0UeZHDHi4c4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9rkiY3Rrl+mB
 0cLxJxTCfifIljvI6AVLtMdccpJNTVaeavLXhXhLKTY9XZxpxy4yfgP0iManggSF9IwSlQHdYrs
 PJes2IDEiPFSmR8qdkOP99FrHFYAPAwOb5JC0d5s1tYSx7Pt1Sln73ssK1gGRLLADtmGNYPJ2st
 4eWheZXMf6mhYu8iD+6fr8iMTwMz1w+9zKnoOcuGNsZZZaCZdKw8cATY4N7JmmRs76sTNQykyRJ
 h+hM1h5hCJO7uAt3VAJCcuBGmCxKCeoHr20DHcepTrXnhDj6Ne60/CKb5I73PKCOeMP0fa4g/0P
 Z45e9uAYGu0E7TWq8d1SG7MktA5OaFMpxUZOjXPeuCC6vyyRaFqF8U6M3qseFsVmL6+2li2nNMx
 ds8UHjREt7AmWGR/g0E21LtSZptwnGlMkT7bSAHak+Ty8Waimbr9j2MhW/ZIB72P9pIMX8zwZtx
 HV9MnwzYUdhNoHsF56Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039



On 12/18/2026 11:47 AM, P Praneesh wrote:
> During recovery, ath12k_core_hw_group_start() reuses the registered MAC
> hardware. If CUMAC configuration fails, it unregisters and destroys the
> MAC hardware but leaves ATH12K_GROUP_FLAG_REGISTERED set. A later group
> startup can then incorrectly skip MAC allocation and registration.
> 
> Route CUMAC and MAC MLO recovery failures through a shared cleanup label.
> The MAC MLO recovery failure path already clears the registration flag;
> reuse the same cleanup for it without changing that behavior. Use
> test_and_clear_bit() to clear the flag and unregister MAC hardware only
> when it was registered, then follow the existing destruction path.
> Preserve initial-startup cleanup and the original setup error.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: d38f1af852dc ("wifi: ath12k: Add CUMAC device configuration command support")
> Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
> ---
> Note: This change is rebased on the master pending branch.
> 
>   drivers/net/wireless/ath/ath12k/core.c | 17 ++++++++---------
>   1 file changed, 8 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
> index 291c2be0c8a7..26ebbfb3f7ed 100644
> --- a/drivers/net/wireless/ath/ath12k/core.c
> +++ b/drivers/net/wireless/ath/ath12k/core.c
> @@ -1254,17 +1254,12 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
>   
>   	if (test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
>   		ret = ath12k_core_send_cumac_config(ag);
> -		if (WARN_ON(ret)) {
> -			ath12k_mac_unregister(ag);
> -			goto err_mac_destroy;
> -		}
> +		if (WARN_ON(ret))
> +			goto err_mac_unregister;
>   
>   		ret = ath12k_core_mlo_setup(ag);
> -		if (WARN_ON(ret)) {
> -			clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags);
> -			ath12k_mac_unregister(ag);
> -			goto err_mac_destroy;
> -		}
> +		if (WARN_ON(ret))
> +			goto err_mac_unregister;
>   		goto core_pdev_create;
>   	}
>   
> @@ -1308,6 +1303,10 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
>   err_mlo_teardown:
>   	ath12k_mac_mlo_teardown(ag);
>   
> +err_mac_unregister:
> +	if (test_and_clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags))
> +		ath12k_mac_unregister(ag);
> +
>   err_mac_destroy:
>   	ath12k_mac_destroy(ag);
>   
> 
> base-commit: b23861d78e950564e593b39a42cfded93d87a1b1

Reviewed-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

-- 
Karthikeyan Periyasamy
--
கார்த்திகேயன் பெரியசாமி

