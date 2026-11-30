Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031298;
	b=wmW2jK9+AHndUw5NMY1xYj2uqX+jJSBFbYs/I0XCSlDSlY27+XS4dglQ4sMXTQZ7Dc5p
	 TWNd6HWC0Dh6T1otHgA01DNaZU8yuEMnt6jukTZVYTQlzIHz9akC59l8pNJbegy0glYwe
	 2gnGeK3Lg/fzwa4eDGm7+AIkKdGv7SyoKceK19hLna5pMsba0YT56k1/Yr1L3Fiy9Xsee
	 PmKYstkM0K/OyRZHiO+al+/niRB9lV4TrvEcbyzJVh+Gs3hTIMxjFZ88zfspORn0UDj5y
	 vnSGXtCbsVnkHx8E+H9LBNiBUM4989O8tQfjUS4zwFw37X14Yxr/qbJbLHxbZ9J9pcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031298;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2VQ7o6lQdy8lUxmpVP6CNwF1nfIcEKSZnmSwqGNCJKs=;
	b=hXONODtNlZFuT3qV2t3l7TGUrv+jtS1O+5yKaoN3bVj8Omu3Ccfg2eqAK498CuHPtAY2
	 9VTI2zmRkQ5nFAgn/fszzgcc38amrT0LiB6pbrCMKQrcvVnQy8fS1jAloDJKJt3FLfV18
	 PosyglD6J0T5PxqI6vWHZnltk1+pyMa4Bt3ovNYS8xlu5VwtY62q4sGPenX3G1nU9Cw7a
	 z37JTf0FS6fthJOylGdiwdAHl1802kBSPaTUbzY6+z5EwqQC+XGclkj6TJFm00fI254Ae
	 qf4tZWqQfFxWKg7pqgnxNnZbMmn+XWw7zPTsNBg5EtG8nFKvYKKKKuQJAz03Wsb7BKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=plmKdKuf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UoDEgL7t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60546606A680
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60546606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=plmKdKuf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UoDEgL7t
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UvoK2612674
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2VQ7o6lQdy8lUxmpVP6CNwF1nfIcEKSZnmSwqGNCJKs=; b=plmKdKufiiAZHSkT
	S7IoYA5QcHbqtgTFvhMi5a1/gC7Zub1lkRmuUs6pagZ7okGx0jNfar4CW6Wme3wf
	ssEjgGLBwDbsGV/7Z7Q5GQpqrGzysm6HO65hgfgJcfg88NShI3ERtHFijJryFN+x
	1XeOnx5aQWiNS/3ilMibt7d04KMOWSKDcO3vgW1S55EZstWTT1mEasci7IHWLQuI
	0YpaX5hLoNN5jUcd5c6zbl7SC5W5+/ais2bKrG94X+S1XGhcsrQSLMIOjZukt5YS
	kuUtZ2UiJ7NCBtNxUJy8MG8kMTHdIcTIF+zcQftUCmuJmLN7QOQMBTV/Y0vIW30t
	dQD6Lw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus0jx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:34:57 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92114c39cadso187638126d6.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:34:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796031297; cv=none;
        d=google.com; s=arc-20260327;
        b=SFljLS1sLt7tcFZzp89H0NSIY0pXqRswRIs+fUwjgbqsvP91GyyvOETfSunKH/OAct
         bC271giDODv8yTC+qBH+ZDURfOJlWnErgq7nPFvZXWZLTn9DvfLrkHVcrfpVQgzkJSsr
         W85THK/mebaZDO7gNkgRSO98PkCC4K6egPDs5tjO27JdZBsANAeozn6qus3G5bYvf7Rr
         UMHaQmHRuQ4JnN5VIUnkmIheJyhR+GYMspVcruWxxzXwlI/T9NdgFepEpnLpFpDOvy0u
         G0VoQ43wi2UtQYi3sASbX/V7PkCAhiBrGnkuEVM6yRIn/plh3On6TbdesaFTqzXf+kpE
         5DNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2VQ7o6lQdy8lUxmpVP6CNwF1nfIcEKSZnmSwqGNCJKs=;
        fh=7NDfqXbxjgxMykIn03u+/mTKFumYcs5w5hDJa05fBV0=;
        b=LZgC9fZ/JqUd79ZG/TUDpMBDctSuLrg/K9fKj2vDi7SeaKdwcGVFj9SSNh2p0+LBn9
         TurWhwnWcxEwBEdKDtUvP31NbDMZAA7y602/Y0gXLDYfFuMT5MRUBpbxnVntSYm0LdHV
         +EqJvFnsOKSW3kz5lgig1QQXf9vm1ruKOSI+boSG7Eo8eSiBcvVMJAF6aNkSoM6aUJ1G
         8k6jcl3TB5s9DQY43KzCpPmTC0gwsdZDGHyQj4qmPPTRu54RZKjOMHpC+ff5XtKHHfug
         Z9IF4fe7qxM3d+oaNsufG3U1iXzOM1FVLpSuZZC8MbzmrX5kooT90rnEBaKdLmvyOfzl
         GPnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796031297; x=1796636097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2VQ7o6lQdy8lUxmpVP6CNwF1nfIcEKSZnmSwqGNCJKs=;
        b=UoDEgL7tUDUu8WXv0P1P/Io2nKojHEbGI+mL+eil7viP8lEp3AAd3Xu4Ddlxb944J9
         yx2FlWLJofrIXfM+s7mAl/WvlSQz/nOXeNIlirvyhN4G5lHNBsUD4XWyFgbBjzWfbr4L
         XEHrjffksKwxbaHmU7YS57GxdB+OeIQAqAFTuXiBg0d8eS0tu+XhOph8AxUr45tjPl5L
         tB/6cLSMbR9mBkNIKDoIwndLtkE+1YPoc+hKIp6YLbTCZkNDkX2avasYZ8MC8iyK/WDJ
         OIc2dOGegDhM0VVLPLyQw30Qjtnkv4+QfhrGl9ulZqIbtQUSySptt9pWqDKpqFMsoNLC
         kDbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031297; x=1796636097;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VQ7o6lQdy8lUxmpVP6CNwF1nfIcEKSZnmSwqGNCJKs=;
        b=fRSmsZHJ3Jn+AhzN7j52CbieZDPeTEzqMSCB1Gjmq0RUnXFdg3W1Bw25Z0Af6XStNg
         kww2aOPtQxmSVIFHx94wqYdVDQpRFyl2RCgx6F/pLfjL6OEe4iFpoaPCgRxUBUcNX06P
         R/aBq0+Ks/uJzzOHktibJUH8oruZCdE3QIHI+WKnnhf1ui7d8KiWylh4PJdZ8F4ZiqxP
         1SFcDU1ZagBpqeMW2bxRj1fnca6Fu7uylVNOeodcfa8r0qjElHlNCx7+VtcyFS6N7GGt
         T+dGYgHJdUAlHEVNxpxMep8JEqAFo4C9nKGMrqAjJAZpe/Wtb4MEMq7+Pd4djSNan+8a
         OpLg==
X-Forwarded-Encrypted: i=1; AL+hErHmXOU2zHCeCZ7X6YC5NvdaNIOqjerTW4thpK6sZ8fh4yHJlBfxtKLD5KrPKVEAOJJDb656F/Q/Ms+3UANpYQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+BUx1ec5Z3PfU9CMped6HTOPwwlhDrNLmMrJUpUEGFK6zbS33Y
	lZpFDtQqwo8w9LXBAia1/VkrvNJNLvwJHGoqlSsgNvJo0lJgUQYqhMqxTFZzWEV/k/rrZRiDcXT
	hP3qG7g/K0b56em9XZczgAXtoaTVtb7lZn1OM9p92boV0/kMMwMC0EYlIOd6oMoXSf6NGr68l9k
	vx+PAzKtWUyykbpWfPe2GBqrTrKU5rachlu4HbSLOVevJU
X-Gm-Gg: AZFdTZf9+quGDzUrK/rCPO1hj6P8o1QZukgqk0/H4RCXAOnowwRzcZ3f/Rm7ctGGYMe
	PxtZpyepW8pUd1CaFUAZgryPsujyCungtgNnjM72Xl6XB7X3QBvqtHIAwxI6mhVxxFRmU6nWyB2
	ICi2CN4HGmYagTZcaD4WR19AvGeGK/CDcgbZ0jfeXV0Y53eK0CkUWuXp6sEc1JIOs7kiwqMhcx3
	HwC+5xc3hlx0N2TXi97fB0ddyGDpl7ae1ZwCNbv1ZzJEWCXgopP9z7vVYnvDeaAhypAa6HlhU3A
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr5978414385a.4.1796031296641;
        Mon, 30 Nov 2026 01:34:56 -0800 (PST)
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id
 af79cd13be357-949ba7e2b4dmr5978410785a.4.1796031296177; Mon, 30 Nov 2026
 01:34:56 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130044146.2202310-1-fuwh1120@163.com>
In-Reply-To: <20261130044146.2202310-1-fuwh1120@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:34:44 +0100
X-Gm-Features: Aa3M54qC9pSOmoFDRjVnhNdgzxtTR_LV6XQej6pNepM02tnfIghtNDRfNM7vASQ
Message-ID: <CAFEp6-2e0pCLZfWnZX6_ZLvD9vHRkivGWRk1h9twhiW+M+NTnA@mail.gmail.com>
Subject: Re: [PATCH] wcn36xx: Drop SMEM state references on registration failure
To: Wanhui Fu <fuwh1120@163.com>
Cc: andersson@kernel.org, kvalo@qca.qualcomm.com, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: gArKZgPsDEFZBbikgPaCsRYcAXrs_1E4
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d4341 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=Byx-y9mGAAAA:8 a=BXGQlKYGt-l9U4M66foA:9
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXzsfcP1J1d7Iv
 PPXSjdhRGtyZBXTvXeoURsx9y8f/bAysZHHlmvyhBxnY3ZnmPymHU3gA+mL2goc1ytiqcqwNSFJ
 NZC3MBXcb77cC9zhpNdCfTBr5lKIzxJw7z3KJ/m7FKKL0cDJFUrfsJ2YVEH7LPDmuD4++JnvdTO
 o9js2K0G5s8GQ1lWGRbegaRnZLQy3sWLp09NGrFEEXnWvxFh18at8iCLdq2o5znzrNdoFmDXpcs
 6f2sfOHY280C1JI9V688I3m7jU2Z4Mxqu/3e4ALd6bKxx+TQTeiueAmpl0jvd/svSKeBk/gNftV
 y4KVX91AGlLRmBgwMzUU8etkG8r+ZKav+4FouAO/RNFrE0zskyBVOKClmQq2mcKVQZ2LjK9X/ga
 xAE8ID7evNHJO2PifwKhRKDfAm7F8iANG2mPiQyv7dbA2XuMNq4jEOvd1eEdPWPJ6XW3bpfIsQH
 Fpn07qof+aAaPu8ZbQg==
X-Proofpoint-ORIG-GUID: gArKZgPsDEFZBbikgPaCsRYcAXrs_1E4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX57wwiwfqJRPu
 A10agdTDIBPkbpdnXgE/EFDqLDX3KmMIxMd9R/6rBeUpMwy5tXF/86PWhy0xRvDCwISDgXcjqWj
 Q1ne+NBaqxpmaPH5sjVBt8men2hnBuI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300037

On Mon, Nov 30, 2026 at 5:42=E2=80=AFAM Wanhui Fu <fuwh1120@163.com> wrote:
>
> wcn36xx_platform_get_resources() acquires two state handles
> which should be released in case of error.
>
> Call qcom_smem_state_put() if ieee80211_register_hw() fails
> to prevent reference leak.
>
> Found it by a self-developed static analysis tool and compile-
> test passed.
>
> Fixes: f303a9311065 ("wcn36xx: Transition driver to SMD client")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/net/wireless/ath/wcn36xx/main.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wirele=
ss/ath/wcn36xx/main.c
> index ad8a4bd910d2..84a1f99f40a5 100644
> --- a/drivers/net/wireless/ath/wcn36xx/main.c
> +++ b/drivers/net/wireless/ath/wcn36xx/main.c
> @@ -1633,6 +1633,8 @@ static int wcn36xx_probe(struct platform_device *pd=
ev)
>         return 0;
>
>  out_unmap:
> +       qcom_smem_state_put(wcn->tx_enable_state);
> +       qcom_smem_state_put(wcn->tx_rings_empty_state);

This is done to undo what wcn36xx_platform_get_resources did, so you
should probably implement a wcn36xx_platform_release_resources()
instead to cover this.

>         iounmap(wcn->ccu_base);
>         iounmap(wcn->dxe_base);
>  out_destroy_ept:
> --
> 2.25.1
>
