Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331319;
	b=z1g+fpN6/HQ8kdehpcqpUqOtkBE4SWYrs+uqhulWXrC0dbg39Qv0rXo7TFM7JIFSfh+e
	 2SljIqSkIako1tkvACJjwC7+WRnZzpPh1Hh2qD7seol2JB7gR/woT/W76qiNRlGtfqP2C
	 k1N050c9IMaT7/FRuc+xQRCo4W3uNkJl7QhT9F6nPo97BNb14n3rKCLnCoflmf8Op4mM0
	 KGEFuU1OjO3cUd5DgNc6jRSTPyy5K3VEJLZdw4T5+oPQBANJBvr9CzEjIeV4UDGnpOJYA
	 +OSk+TALZhlJhz6zpDs1p/3D34YhUoM3NCEd/hTVZFJEll/rzPnMXa9U7iw2f99Tu5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C5hidsitudwcwdITSUzP89tpNWMxX3PXkNm0ttLNNiM=;
	b=008gKCcn5STrWzdcaXlxwAD1XZBFol7wAGFrW3RAeT88ikmGLLpIMKqmneqmMJurKMJM
	 0xyR8FvBoxw4LXVHHss5fqEjiG2MSdZitYp0ZaYu8IPD1nfdPURap09feFV1h6lULw/ix
	 CXQymTXsIDaFRdPhE7cVqzfz0tgOJNWx6KRtIHxJJDKCUZMaPOWBOkhjhktagjZJn/qcF
	 vU8L/Lo0tesuKz33ikVhn2A5MJHX582ed5iPkyqwBTYpdiCbKrZGE+TJuZ8zHIOAdGqRt
	 RPyVJvDj0SU2/hFZhwTnvrSZ7t+7evfTUhjJ5jho/7a2zSchp0eYk8N8EO+SLBDuYgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bww7yD9D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="M7ByTf/v";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2908606A32F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2908606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bww7yD9D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M7ByTf/v
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U24U2433778
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:41:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C5hidsitudwcwdITSUzP89tpNWMxX3PXkNm0ttLNNiM=; b=Bww7yD9DvRZJLIsP
	nus8nYaBh2in0LA3FxDQJiBnSvOUVdDcBB6FVzX+7HMfNxFDprP/blGHopnU96lF
	8tP2mbUAnvn0QyfB94xEpagjvpy+/nG7xtuBbCDLbpQIwh5P9GsOjMyTz2ztGape
	Ez5wGLs9Ljg3bmI78C2ixP7Nxfxz0EM6Qk6KHOUZrCf/5dEYz0PObjtBen38vLt6
	bEL97s6lqM4myvCDdnCDdx4dqtows1dK/HKPtYKWCO1UQt/9kZ0mMWGOsrZOMWBR
	cH8RXpskXyhHuOnJ3sapMZpY5YqohxYSa5JtGQfOoKOpWwqvpHgBHdLheMKK8qci
	lNfQ5g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0w2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:41:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so162068985a.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 02:41:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331316; cv=none;
        d=google.com; s=arc-20260327;
        b=q/Iloo8bxjfDc2RVReceM/v66QXW5Hz5V6nDoznd3nrDX0tFZ/k7cLyGZaGnVCXjyP
         ko7lMr78uhNnalFOJ2LN6ND3fzxFmNZPK2lGt6cqnvZjeUbxUMv8RAOwLL5d8N9hQdB/
         U95ZapK7vO1vuzCpE2rnnfOlz/MaZpie3V2ixcqcR62KwCQH1oTP4lElyCrRaqQKwxyw
         Q1Sq3cLFvLdhXjBwto3EmmYGQQU5o0DFMqEKs5MRbo5HAfwM+SH3VjqueTH1U3s5QXVn
         Ap4+gFOIWAjOjOfYyLaIUrTrbChVx0q2vXsHCcUCI9MJmKGOWTX9NZMJUrS1xdkxbRHr
         pKYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C5hidsitudwcwdITSUzP89tpNWMxX3PXkNm0ttLNNiM=;
        fh=LodgUpwYm+PzD27qzDWf2QAH+vieyyzPzVLgoxd7YJo=;
        b=oPlUrAVMyAVar10q+2ViV9bihLM7AiYcXnTZ41mubuOK17fBv23STGWxunixL/Dfg/
         qUJpwJrg60Z3rQpbP5/XV6A8ScflI7fdfnnqR5zzucUrBA8jnSNK3Z2DVRgEDCK/eJDF
         Gn8z0tQ/4JlllLZJl52CZik/DBBYEgSebgRgPiX9LIsJYBDcVpATWbIWIF+8Cn89Suhs
         E3YlQyhPwG8XjuI7dCwNb5aK5dlYuQudxlc7GXTdbI7P7FPIvVlr/bgiNbn+Kp4CoC93
         Us9S1OgZI+/OJ1qJvXneKoMfBu/ki6078P1CO5P5O3K1PtzVVzOhbIYBlQDd5Niehbvd
         t3YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331316; x=1797936116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C5hidsitudwcwdITSUzP89tpNWMxX3PXkNm0ttLNNiM=;
        b=M7ByTf/vmCV05vfSEMWe6qFDTvD4YELMoPThrxN1ZpohjKShtKbTxMIXHodpL7IeRs
         AzXjeAprS7T0QzfJzITFh7HhHM9zyEA74Ptq29Z0/xrOTk54Xaw5bWa/a2bCG/P5932D
         weRP1knrl8IMh3Ek/B01rWsTtvRG2alLwVxI8xddvIK7hIDOMwdbjodrZz08EaNtE0OU
         9HBCAab1CfeZIcHX4vS8TNyhNg2jpFM/T5ftqnTJgbsZZ7LVkBlb9Ho1Mox35oU8mP40
         nWd/c9CfLGOwzRCwFCb+Pim8wDayA3gaRBabaYiHPW/fUJHdiy8OL1/yB3d1UiH1i/9X
         ksZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331316; x=1797936116;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C5hidsitudwcwdITSUzP89tpNWMxX3PXkNm0ttLNNiM=;
        b=YuwzLPsEah/7UeFbGC7c+getMOYTy9R9aAgkkSEeXiAyU2pHo6FMpW0X8mGSPSHwJD
         9+UKfWcZrmqsj5mOU38AoToswvUnDBTPvyMQdCzie264xi0HvxMvku1FK6v5ziTSj0Be
         DzbX4x9O050H1NivlPYcmL/2IN5jty9OCzLKBMacT/zPx5qOfdpZXAtCPYr2PXgZq8RB
         y0FJ0g2bbemPa6VQGhk5DY/K3kfUoFHjzX1lOcbkGwU4JoovxBIFDSHa+E12ju6IFWh4
         k7ZHltJWh0AqGiho92rB8mi/peKM51uSMWFk4mvGnuD2AFk8nsgyrJsEWrP8v+zdmIY2
         gVfg==
X-Forwarded-Encrypted: i=1; AL+hErG6pDl5E3VT601RyRYnr/BJM7y5w9DjkU5UIv55FOXtGc5gj/23o6uktMQ6Ud3ZYK8l/0K5nLEN5QnfXIWv2Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9RRk0TMC8pTqeMHg72sjqWTqWfnkr7SKSbmR2X+XU0bq0RsAuQ
	KIncbQV6j9suL6g7c0Oio7INNhZZ/5RhkAsdDBYkvwhoBCMeSVXqL5OKSeeJI8oYvWBJISecSEn
	MwyU6HGDUcNYEfZH3UArPGmnEt1OuVAxbEyJyfnAaFPMqYC2WN5+tkuyO7GMBPSSyHBHVHULF/T
	+abBfNJ0ba/3d3M7dQPskfldHHn29ABjLWC0x+5d6gONgO
X-Gm-Gg: AZFdTZeuNbSeEyU0qcsWuB8ijOfohw3lxrKmqmrnc97meBS7WWeMzZvlKTflvWRyP0i
	pi5jskOwXPkLc1T3wAIr1gknYmroaVUaW8Eqf7/OM20nyVyozDJAngs8BCvHm+HKSMd6R4YPmpT
	kPpdMJRykkG7pSii/85RUfMivaihN4yAIXgERKt6rkAOTRCpAzHXD8Uitrr/CRpBeqX3ZgGipq0
	KA9mqQuMKLMFE+pTtfKKAZlbRS6w5ZQT9fD9aY9eYKOIT5+FWwpTkQPLnKk/nQ1P7iZv4WTsdyx
	ySwc6xRtZEBK9jxCEJCmKoffe0WuZGNWKz18/84=
X-Received: by 2002:a05:620a:4713:b0:949:6d95:f63a with SMTP id af79cd13be357-94caea83e8emr317021485a.78.1797331316511;
        Tue, 15 Dec 2026 02:41:56 -0800 (PST)
X-Received: by 2002:a05:620a:4713:b0:949:6d95:f63a with SMTP id
 af79cd13be357-94caea83e8emr317017685a.78.1797331315883; Tue, 15 Dec 2026
 02:41:55 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-5-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-5-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:41:44 +0100
X-Gm-Features: Aa3M54raLcYS7Gp2hQHSIQhaXCDE-B-JuWwokEp_nVa1IRYFP_R3je8Mkw12ujI
Message-ID: <CAFEp6-1fhPwPLrBZ4ELSrLf07Qcf4by_sbOaQttdt5Hc5rL6jA@mail.gmail.com>
Subject: Re: [PATCH ath-next 4/6] wifi: ath10k: usb: add hw_params for Atheros QCA9377-7
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX8c8WrpOmePz3
 EFla6Sg8VPARLUN3giPnII3amO8CFgFvtkDtpS976621LSH/djkKk6rKTrkk+5FWPptFcHgoSkp
 jxZaMvz5JZl8mCvZe2/zaozA+qXNOQQ=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b211975 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=vekOJo3bbQT-II49QkQA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 7XXOX9BRydkjuRExcwC6kOxezF2-85F8
X-Proofpoint-GUID: 7XXOX9BRydkjuRExcwC6kOxezF2-85F8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXy+N9GX1E6uTK
 LzWwVMsicPHSzjKTC1lhFbKvwHB8kJezHmp7gI/WF7SBBG/lB5gA4hwiECiaRqy+789sex3ABTy
 tqYNeGrF8zi4GMgocQcdAIGjVramj3fTIxTxGVBiLv7aF0uCK+wy1ZYX4N9t8ZySwTRFj7MXUYj
 U0A9hsdUcFh0emmjFU7p9BAQU/GkAGVQl7VOnfpBBwv3rpbttoXmEBZsI2K5Dh0GxFlnWdlvZwe
 8xN78ed4W8/So6GljsI5WN0Fj+yriraCz7HAFli/i+KY8N67d7BRs2jC9aOEEcEFv97sJLF4dVD
 9aVrhADv3kmWpQpsM2ua+d3FJ0qi9jGO9KB/r1h8BvO6h45q9IfNy814X7KC7OPI/hTZEIJ5nvo
 sYv4rCv0LBrzKpgUTRxNfowGc4QWjN4iVqHKSoUIhM6e8im0zeh4C1K3CR07W2PMhWORFhGh96o
 4PrR1hlBIsSSK0eT0PA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

On Sat, Nov 14, 2026 at 10:09=E2=80=AFAM Tomas Paukrt <tomaspaukrt@email.cz=
> wrote:
>
> Add hw_params for modules based on Atheros QCA9377-7 chipset like
> 8devices BLUE bean or SparkLAN WUBQ-159ACN.
>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 42 ++++++++++++++++++++++++++
>  1 file changed, 42 insertions(+)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index 0741b7ee073c..b7a84980a088 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -628,6 +628,48 @@ static const struct ath10k_hw_params ath10k_hw_param=
s_list[] =3D {
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
>         },
> +       {
> +               .id =3D QCA9377_HW_1_1_DEV_VERSION,
> +               .dev_id =3D 0x9378,
> +               .bus =3D ATH10K_BUS_USB,
> +               .name =3D "qca9377 hw1.1 usb",
> +               .patch_load_addr =3D QCA9377_HW_1_0_PATCH_LOAD_ADDR,
> +               .uart_pin =3D 6,
> +               .otp_exe_param =3D 0,
> +               .channel_counters_freq_hz =3D 88000,
> +               .max_probe_resp_desc_thres =3D 0,
> +               .cal_data_len =3D 8124,
> +               .fw =3D {
> +                       .dir =3D QCA9377_HW_1_0_FW_DIR,
> +                       .board_size =3D QCA9377_BOARD_DATA_SZ,
> +                       .board_ext_size =3D QCA9377_BOARD_EXT_DATA_SZ,
> +               },
> +               .rx_desc_ops =3D &qca988x_rx_desc_ops,
> +               .hw_ops =3D &qca6174_ops,
> +               .hw_clk =3D qca6174_clk,
> +               .target_cpu_freq =3D 176000000,
> +               .decap_align_bytes =3D 4,
> +               .spectral_bin_discard =3D 0,
> +               .spectral_bin_offset =3D 0,
> +               .vht160_mcs_rx_highest =3D 0,
> +               .vht160_mcs_tx_highest =3D 0,
> +               .n_cipher_suites =3D 8,
> +               .ast_skid_limit =3D 0x10,
> +               .num_wds_entries =3D 0x20,
> +               .target_64bit =3D false,
> +               .rx_ring_fill_level =3D HTT_RX_RING_FILL_LEVEL,
> +               .shadow_reg_support =3D false,
> +               .rri_on_ddr =3D false,
> +               .hw_filter_reset_required =3D true,
> +               .fw_diag_ce_download =3D false,
> +               .credit_size_workaround =3D false,
> +               .tx_stats_over_pktlog =3D false,
> +               .dynamic_sar_support =3D false,
> +               .hw_restart_disconnect =3D false,
> +               .use_fw_tx_credits =3D true,
> +               .delay_unmap_buffer =3D false,
> +               .mcast_frame_registration =3D false,
> +       },
>         {
>                 .id =3D QCA9377_HW_1_1_DEV_VERSION,
>                 .dev_id =3D QCA9377_1_0_DEVICE_ID,
> --
> 2.43.0
>
>
