Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498129;
	b=ymSgbyb7g3SjvBd2Ya7JPhgmoEZrn798WwjYrzcCtqkBiX67t7fJHFVwulsb2LCct2Jf
	 ra4zj7GBPUE8N/BkhMBfj7+sOEqc67dgENytyUt7L9EgVarVqnVFQ/cSh+PPG4R0OakwH
	 xRRpEHtyq7ijSlFb0ar1TnE7WZMu8FNzqXvt8c0H/3KC22vpZw0YpxVacPCx7mJog6f/P
	 yRdYvXnqzDXsFu/keVXvXANgzLiIkqKVhO8URXztsHZg7MKxnAo9K8Wv9QuZAdV4boLhR
	 hmsAaCML7/n6qrRiTgUxZwgFUDERFypLc3c0xQs2AKV0ujrTx154WHMB97kSH6LMdfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=usiN7c9QAIBZCziANmgV22CJbbtmtL6bsNKmpEjQ8SQ=;
	b=q4GlYZs5tsigCVHsHAEUia93KicIQjw9x0yqsZ8uRjnOnjIW9ywO4bpmBQzjUWU8nDe0
	 L2dfw3HzKgAzj37Q8YWrfTUoTzDYFxvuN4X23BqckRSTtlVxHfFZM+LC5OllLArFHEUoE
	 YPGtrkXIE/hdWAoYw0yc3Y+/UuR8RnsyYp8KpbJ4GdbYPb17OAQHjyLS82sCGVKbT1dAB
	 y4DPpz7NnjwK9f9rnv9C4D1zbumsKHFibog7aaqbbC+R4Bbv5PCoimHxAyA8h+hd8Z6g9
	 jlGsUAb7CPASk/3tRHk1+kyA4fTog8xALRi9Q1jeU6mYA1zKdxoxWbw/NH2kd8tP1Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dEW/m7AE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XV5gfPYy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB2C606A329
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 09:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB2C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEW/m7AE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XV5gfPYy
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bl7F1859710
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 09:02:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	usiN7c9QAIBZCziANmgV22CJbbtmtL6bsNKmpEjQ8SQ=; b=dEW/m7AEqPPvr13H
	3qtqEGbxloNdaS8x7o4gFNxsSnoVMRWmbNOIHfg47Bg2x9/3d9unaTw4t7eII8I4
	7vJ84jlLVyBfm+TqxysSxVj/r5IbcQz85OSJsaRbxPJcDPo3uVK+rjc0eWUwfyVd
	lffr/p9h0RkkPWT3+uaYpmEW2nVlEpQLppfT7/EYnodHIhmrqOddfb5dxIUqUKvE
	4hY1pn15GGxZxpgRimryk13BafA7Ab3cllCbqPFuJnS3GHAApk9BRSRZE8fM0JdU
	gMVUvI4P+wqq6TPRQInlYUTq6oQVgawuUPGvE7h67j1+boFVYFLkqcE3/5FHurLZ
	pp4/Kg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51chuc5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 09:02:07 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b958aea9f9so628237a91.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 01:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498127; x=1798102927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=usiN7c9QAIBZCziANmgV22CJbbtmtL6bsNKmpEjQ8SQ=;
        b=XV5gfPYyuzJoPlPDY/DNkezBGIE0FRGM2QOTzVZL/Or7klCE4+YpAYVQaI1ug9Y3Hz
         ZTasv9Yu4jeUILDX3bqw7loCRomkARBLEPBLk/Pyys9Z7Z7KXICNa8ooHDw2IdgF0sH1
         +jWdaVrK3obVNIHbpjDZdUVYLTq1DLRQLilMTorSSlVo3ONtPgGgIWhR3MzzsJH2ShRN
         zOzvfkLIQU3d2QyIRQ0KgJHmvrLjo19u3MvytUXb9vyWi2xI2iKw9dplQXpHlOnZEgU0
         KT0+aAeBBO6WclAxhgZ5J9H2i4hPR9yel2n7DXvFd88i/ublEkEN7THxvPxUaSgkOJ0Q
         SCkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498127; x=1798102927;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usiN7c9QAIBZCziANmgV22CJbbtmtL6bsNKmpEjQ8SQ=;
        b=IyzjLNfU+0Z0GFelpncxilY6IfzutGxAppqLU5RFzYWl3q3DC5FQ7/SYXBhdPiLXsV
         0u/UdFmdI7VPSIZpi8aIsyYCUidFLQZpZYMlm50eGhhxUQzN290TddvaAeAN89CwIv2I
         l/ljPUXskgCwm54w8h1mAejpbHfW+UoEpX7hyIWZpdSUeuN3+oEfHjt+Np/E9mLV1ure
         9DcJgsuap/yool1XgbO9USsT1rLjsjbcBjtq13IzUEspFL+RGwU32NfaQaxpuk5ljOjm
         lFphjpgDTY7mNk+4gYnpvwQk8Ic56J00VRKrLIghER/FMCAoPD9gDZrBKOstSHECJesA
         /+QA==
X-Gm-Message-State: AB4q+uEmVQwrh6gO2QnRpL38cL5+Nufib4HrDi7kgXifWGHuGlZs8eOo
	f/5bmxmn52fcMz67UxMh6EocVRetdMnPi8Q67VkAsr9hK4vHSvyNF2Wy6iB26+Mjv5Iw0Oq8Sua
	uPn0AfYwc0DVXvpynw1GHv9gGrEIzQRgh3XNad2Id0ZafWfetRSqvFa8Xc1O0l35IXgdOBKIIcQ
	KoOw==
X-Gm-Gg: AZFdTZfVhRuSZihKJKwOwEjdpUg5/rM7ihqPQJf+ae1hpElnLNEk0C4zlIVyYHL4ZSP
	oD0ZQPG/xBjz5xGIenR30sG5mLTR1MRjkhgRpoeq7YzlTankOdRDbQSqAdqcHN5xCDD+Zwv2EZW
	hjB6dTALRpk3iUoa8egZmxmv8kxsAxTdTEBDrBlZmB+86rWOhodUgRx8QickmSmI2DD3q3HVRwN
	zNqu2ohElfIRl2iasFvD0c55BQdikF0fXiq3rIq8t+sPXR+dsVlOeF4qrR1LbUl7C+7aCVNTfAR
	Dt3yUrtFhA7bmnvZNw1q7UgN04EpLKQWdveKE3K7ZW830ja1DWL0uVcVNdXVbu9iX84D9QSUmnz
	zvJSm/9prJNfyA7ihU/YoHRdBAhYMFllu+P1blLPh0yX56AZ3aZaN+N1cn8k8KBjKmlp+0n9gqA
	UYXDLk974QTPy1jiZs7I4frFroJ7Rk6OVGglpI2gbUQ87zK0mZR8Od3/vr
X-Received: by 2002:a17:90b:2d04:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b9701691dbmr610855a91.25.1797498127079;
        Thu, 17 Dec 2026 01:02:07 -0800 (PST)
X-Received: by 2002:a17:90b:2d04:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b9701691dbmr610842a91.25.1797498126525;
        Thu, 17 Dec 2026 01:02:06 -0800 (PST)
Received: from [10.133.33.117] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm15233301a91.14.2026.12.17.01.02.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:02:06 -0800 (PST)
Message-ID: <2ba00329-5d9c-4bd4-b6f3-8abf40d6e90b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:02:03 +0800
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
Subject: Re: [PATCH ath-next] wifi: ath12k: fix NULL pointer dereference in
 thermal cleanup
To: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ondrej Machulda <ondrej.machulda@gmail.com>
References: <20261216055432.1613538-1-maharaja.kennadyrajan@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216055432.1613538-1-maharaja.kennadyrajan@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX+/Maq/bNbGI/
 ExEtFS0LWaekPUhqGQWyfoKki53mQ4A5TIbGmo4IhDzzai4veoDHtCTnp80u/JfJpcJskgGAmoi
 onmSGulum4grS19s6lfAFXItrUTEQdQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX7QPN/zH1Xa74
 +qJCfViY8RtoX7MGMB71t7MVHzYE+Yb8ykzrQUYXsJwApZgwAlryIqQPBjVj7W/lLmJzStgLX9P
 mu+kPE8ThZ0QbLpwjcEsnL+xBujwHGkoQmu1gt7sbV/7Le/HJ2kQYESPSiq4y1txwasi5OaYBtj
 bFPl8fEVwO1VvCA2La2EFgMoxqf9NENIOlQBKDMFgk9DQ4/pWPg/DI5rU8jsGHzaISPK/cdrDBV
 4/VggoXyeMv1TZBia2xPfotkCZd8moMBC6ggCA70wvzUKPSFXzHfNJjr7BTKlnhZXcX3mpWy+7j
 aLPho7Q39+qJX5wEIqIeLboWPG6VTK+Kg2sM4YWzygQ7s3buZukRm3m7oZHoq/XK79Rpu+3mKr6
 u8fuwXoubkwkxpKHS00Dsmo0+vMTc+HbpF6neC7uODncjz7sQzAQOjCAwJ+0WVNy+AosCaoiFqk
 ymlYBa6jIy4vRrubinw==
X-Proofpoint-ORIG-GUID: dmGqTEhfLkY6zqXRRh9VKjKCglspLgDP
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23a50f cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-AxJskZD3sXZrpdiwCMA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: dmGqTEhfLkY6zqXRRh9VKjKCglspLgDP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035



On 12/16/2026 1:54 PM, Maharaja Kennadyrajan wrote:
> ath12k_thermal_cleanup_radio() calls hwmon_device_unregister() on
> ar->thermal.hwmon_dev unconditionally before resetting it to NULL.
> hwmon_device_unregister() dereferences the device pointer immediately
> via dev_name(), so if cleanup runs on a radio whose hwmon device was
> never registered, or runs a second time after a prior cleanup already
> set hwmon_dev to NULL, it crashes with a NULL pointer dereference.
> 
> This happens in practice: ath12k_core_reconfigure_on_crash() calls
> ath12k_thermal_unregister() unconditionally during crash/failed-resume
> recovery. If the rest of recovery then fails, thermal is never
> re-registered for that radio, and a later module remove runs thermal
> cleanup again via ath12k_core_pdev_destroy(), hitting the same
> hwmon_dev a second time.
> 
> Guard the call with a NULL check, matching the existing safety of the
> adjacent thermal_cooling_device_unregister() call.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Fixes: cd93e8c23ebb ("wifi: ath12k: refactor per-radio thermal hwmon setup and cleanup")
> Reported-by: Ondrej Machulda <ondrej.machulda@gmail.com>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222385
> Signed-off-by: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>
> ---
>  drivers/net/wireless/ath/ath12k/thermal.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/thermal.c b/drivers/net/wireless/ath/ath12k/thermal.c
> index 97fc49c40ac1..49c9a0854135 100644
> --- a/drivers/net/wireless/ath/ath12k/thermal.c
> +++ b/drivers/net/wireless/ath/ath12k/thermal.c
> @@ -260,8 +260,10 @@ static void ath12k_thermal_cleanup_radio(struct ath12k_base *ab, int i)
>  	if (!ar)
>  		return;
>  
> -	hwmon_device_unregister(ar->thermal.hwmon_dev);
> -	ar->thermal.hwmon_dev = NULL;
> +	if (ar->thermal.hwmon_dev) {
> +		hwmon_device_unregister(ar->thermal.hwmon_dev);
> +		ar->thermal.hwmon_dev = NULL;
> +	}
>  
>  	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
>  		  ar->hw_link_id);
> 
> base-commit: 177bc62afe97ffe44d9cc844859759ad14a98110

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
