Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451901;
	b=w1lRu40jU4/wUa5JU7TLF9ck/ha54G119hM8U9G/NmWZYRge0NQXCPoKOM4frpW7zSXX
	 tr0hUN1XcSgoqWUgUlJ8o0dz2lWLGOzfHttP0nEY+a9Q6RC9y+8EIC0XMkAWqurEnmvnt
	 Z40vM/1jF6gAII07TGtmHDqx07TJ28Efg2uikoahCT9TvWGMQ7438NLtmJaIFlsM5p+QS
	 0jTvNkseukEjqwzbRvKifsaUrqEiBCPfWoUgoc0N/phikuHttDEtZHafJH2EcZV8f3TUe
	 y25sHL69YVMCGe5GsqyuzIBhilHIx6CV+3FufuCz9bhLzMzdzZt/Fw0jkABC77g6OJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KwNOCxhWrZ0Hqr8LE00+/Jy+ibNiJO+PWEvdQhoQtZ8=;
	b=1P1B0utZIXHoFfKYuw8DzQQ/bL+jswL32/opdCTOgusGX+Xx/KJYKzadPwARVNWVUZ8F
	 CbopTzjyP60YHQ2W5Hi1ng1HxdY/alQuUloNDNMF2vtCmgwWYw7iJdavgwvOW4s2Ef7/S
	 vpFXoP7lhmJJkEkRRsYuK4wCedqFQRYGIrNaQIa9sRMH+3OQri+gny3VBuMoQW4HaX8Hd
	 URc6F8PCkkOVgbbzyJ8+uFexwMUMrdQP865c9raGMgo+hfqhT5Gy766D1pOGHsvhaXkHK
	 FL5Buv40EYq7KntsvfItv6/wrZTSQVrKWpATwi2ol7pq/CK8s5d8rQ2I3yloPscerQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dD6hOs/o";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2i3NqGc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7478606A69D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 20:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7478606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dD6hOs/o;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2i3NqGc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6gSp1238314
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 20:11:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KwNOCxhWrZ0Hqr8LE00+/Jy+ibNiJO+PWEvdQhoQtZ8=; b=dD6hOs/oR68Bs/G5
	c9l3QFAL5uAzwmHnAlqUaEeqBxJ1EXnDx1Tvt19wiZ/YgfRrsZqXTe/fSkvRu/X9
	K2J4r2YRHV/nUPe6my6yaEoNJdgmejyGgTZ9hImF8O3Rh7Klwlci8mzg6QcPW7uK
	YSm9ucJaYc4BEHFSpCTbIQDy6DCo+kdCow8TWISpfss2+5oOuPit+FTDkYWBD+Qs
	tewKZbrMb4HisDZzr97ndH7pyMRt98UZYOoIfbLp7hjywKUmblWlK+k2zM7K1XX/
	PAxMbINGme7OFoZESm6kJ7GuveCmirxiLB6qB+fZKR+vTTULORwARaGiLqyNOg8g
	CayofA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e0eet-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 20:11:37 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a4824d836so4714871eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797451896; x=1798056696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KwNOCxhWrZ0Hqr8LE00+/Jy+ibNiJO+PWEvdQhoQtZ8=;
        b=B2i3NqGcURuSblpW0ml4yVqrQGQ0lX3jAX9bJx2nb0i/waXFyWMPYm9towKGrINj8w
         FuYOb1n5wpWNJEDUqw4bSBToPhjfGI2qfA5fmuCgLWRxhxcYkhsdQSR4Dp6GPVYpchgG
         k0vWuOcAvP15/N/fVQr4FDFNhaBTrU1vI354MLE4GLjsCMMzfKMas5P1gKlHDGEUw5JU
         AVjawK8qsh04beqfkpIGi8WL+pP6Fx2yJhzAfR1OgFt37/Et46VW/TjDtUH4D50Ac9QR
         4sKGz64KLAhEuy2OaJqUg6EH6SIOfBs4fPXN0im6qzj/0pp5llG/+NOcMzdwSLPJ7nWw
         jTmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451896; x=1798056696;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KwNOCxhWrZ0Hqr8LE00+/Jy+ibNiJO+PWEvdQhoQtZ8=;
        b=Tii6cN4Z7uWM8Qn2IIWeuLOj8Jlh/XRcU8YjditpMzlV+QQ4BUCeM3a2H1YA+dhEC+
         bx3r1D14NeVS6Hzfy40Hkxf9snBNZYjVE2kGMfNnzasXbGhwT3dW76/OePMSbsU5NlCR
         setyM50nWebuwTTWVHiWacgMJTUnR6ng86CV4oNKdQXjKIrY6LNsgZ29qC05MUHoFjKM
         TW4dTHoRWPvJejF4l3Vqg/WEJghubA/XqYs7ACPhjlKq8R8FojG8B4o84Z1dBi1aMD8M
         b/OBJAFM3QQg3TRfwcfcDDQU6CZwtmuEefo3NYnjjAeuCC7icRgGwP9x4YujrgFgMmfb
         db6A==
X-Gm-Message-State: AB4q+uFiFUKw6uHxOKqcAo5CJt+g5rVFXCYvyz3QMfdZTJBFpPyJiCuy
	CJt/f/MFFBkgJt3zQe1qYDLvMG6s3b9KXDEQdYUGtB4mUzXoAkzkUjJKZ4nxnxIbFGXWh0HUWFT
	FOjd3hdS4wW7pLAt4Qcpk5E94R0etw6PjZTt9i+Fp5xwHwBIx9KdxIzpWUu/HRQ2QcK17yA==
X-Gm-Gg: AZFdTZfSwpJzgCXuhPAvjFF+yaa2LTqySXlNiqbdC/a4qSySs1yMqfYk4GcQx/72Swn
	pcQaQIaRdAfgOjHGGlZTjqCTcpmp77xCVLoEY9P0j/Tb4KY1j9TC9ZgQZVAmK3k4dP5dw1XJtfi
	z07vBw1wP2daA1AaMslVyv4KMsnCZVZt1+qwNXwLD/nLxRh4v7ikWd3pB0E8fPkxfs6OS06WEdt
	B2x2U2KvWAVL/AIIdSfmpnduEuLyODYpj5HDYByfm7mAu6fg8AxTbiNs+JAy93RSpZznC1d7oeq
	G6H8HFmC4IoAEBF2R/A9AN8tYgVjOQepN3Go9qGJqku0EfyFdrIQcl8HQD0Xsg4V4obpIarErmx
	u7vgm4EtLl20ENK6NOSmq1ed+By84Zpa0nfSw92cL2PEI2HuTXb4EWQnkjyo4tQUCF927dTbg7v
	0MxxKH8kITUOnpKhDAdr1Ve71NW8s8i8dUN1NE3h7xlSmF
X-Received: by 2002:a05:7300:f691:b0:378:314:4042 with SMTP id 5a478bee46e88-38a57663874mr4475820eec.14.1797451896377;
        Wed, 16 Dec 2026 12:11:36 -0800 (PST)
X-Received: by 2002:a05:7300:f691:b0:378:314:4042 with SMTP id 5a478bee46e88-38a57663874mr4475783eec.14.1797451895672;
        Wed, 16 Dec 2026 12:11:35 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm4304210eec.16.2026.12.16.12.11.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 12:11:35 -0800 (PST)
Message-ID: <e89c50bb-7075-4a5b-9474-04423b2d8a72@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:11:34 -0800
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
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid unnecessary reference of hw
 object from ath12k radio object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b22f079 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Jz05plQ0Ym8rbQgmYxQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: AspOuyLcJVT2usI17ddX_0-FHkglhY72
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MCBTYWx0ZWRfX0Sag17GomN8a
 xlRf/erA+koOghH6DQE7FDyAwiPHl8vlU8jUsP7GlQzelw2aK/vj/R1eLoKn7DFhrpWgu3PUQIl
 f/2Ipo4c2TVU0QpSw8o2oxiDsCjKufg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MCBTYWx0ZWRfX6eiPqIGy3gVE
 zFOOhIHD6NCGvlbpkNbQFbNwnyyiHp8Q4PB7nVPFKrkIMXWsm+sh78wjkc+Qlwnt7uWNCrldKGO
 Ib4DH+CW1WQm/iIUIQZab4bcbA/Nes1yqtT7CGTyOLWwn1ahDQKDnDPUCjJOKBDqmndHZuJHv8p
 d9y3gvmxe1gN6Za3P4XozvFxsIwlCb0DPiEfjiAtRia+R2Tb3PqMQPXUi2tIfCoyW9+G93IxPYr
 a6Kgrt447sy7Hxri+8M1hLasbsj7VHVRkqm2N0i1YVqf799ZI7jt8INobx3PiYi4PdyV0BRZfHu
 l8BDdWwCRk9eooGryzieA/ifAsIIwRZiW7lq9MmojbaYQ7CjRfU2gTlqugpvOe+iYleIZnXTaWh
 NpWc1G8DubZjX4LT5kF3/gFvvYYba7+EAX8Hu0QVFDXpyo4/ZdDFs1cqlXjhYmANfhy85OiAV8/
 8PY8LMJKDR4gD6D+gtw==
X-Proofpoint-ORIG-GUID: AspOuyLcJVT2usI17ddX_0-FHkglhY72
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160080

On 12/11/2026 6:35 PM, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed through the ath12k
> radio object (ar). Avoid this unnecessary access, as hw is already
> available in this function.

My review agent notes this is not entirely accurate. In some of the places hw
is already available, but in other places you've changed the reference to use
ah->hw

> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
> ---
>  drivers/net/wireless/ath/ath12k/mac.c      | 23 +++++++++++-----------
>  drivers/net/wireless/ath/ath12k/wifi7/hw.c |  4 ++--
>  drivers/net/wireless/ath/ath12k/wmi.c      |  4 ++--
>  3 files changed, 16 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index fc0e30c5162a..5520079cba5d 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -1189,18 +1189,19 @@ static int ath12k_mac_set_kickout(struct ath12k_link_vif *arvif)
>  
>  void ath12k_mac_peer_cleanup_all(struct ath12k *ar)
>  {
> +	struct ath12k_hw *ah = ath12k_ar_to_ah(ar);
>  	struct ath12k_dp_link_peer *peer, *tmp;
>  	struct ath12k_base *ab = ar->ab;
>  	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
>  	struct ath12k_link_vif *arvif, *tmp_vif;
> -	struct ath12k_dp_hw *dp_hw = &ar->ah->dp_hw;
> +	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
>  	struct ath12k_dp_peer *dp_peer = NULL;
>  	u16 peerid_index;
>  	struct list_head peers;
>  
>  	INIT_LIST_HEAD(&peers);
>  
> -	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
> +	lockdep_assert_wiphy(ah->hw->wiphy);
>  
>  	spin_lock_bh(&dp->dp_lock);
>  	list_for_each_entry_safe(peer, tmp, &dp->peers, list) {

for future cleanup:
my review agent notes that there is logic afterwards in this function the uses
pointer chains for objects that now have local pointers:
		ath12k_dp_arch_peer_delete(ar->ab->dp, ar->ah, arvif->bssid,
 					   NULL);

