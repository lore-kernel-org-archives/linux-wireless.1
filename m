Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796280269;
	b=qy8bJhVP9GWUd2kzIjmHjOC2d0YL43O1RPIixQyUJNct8h1sjblxcgh+pkAk+zHiY1AW
	 FWerNeWvbrbYw0UtVzRelSasAdh/wHCW9sNmy3a0Dd1KI/vO2KH8+txjrwBlKwNl11BC8
	 dWj61HaVKNBVoOAHPrTRflY3GSGq2WBX3zRoq6Sj30wo79J/3WqkMEK41cZv5n2XeFJIm
	 +yg0oFHwcD29JIiklV0PwniHR183w+PA70YtFyl7n1CXOivY6Lwxj6l3vV9w4KvXrvgJW
	 056rWwVi5xvVCOmTCqTmuuJ9L4lJjvsWZeA9WeRlTBR/o0ofkFx9pUkt7y3gjKrl+BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
	b=hEdpApAWyG5a5G1AmO/NBs+q9g6yTgXBQT75WdkRBhCbst6k9IGjtWHuVJMEhGR+WK3+
	 sxwE5rg6diaFtne3YsmEYZmEO5IaJV0tq3fsYBfBsxmekatka8q4eJoZ9VAx3MGXOdmGI
	 mOxXe/2myqm6RmzSuZaWAA/UOps/45AgepRTOOErJt4up3ogdDq2YVg+E1A5vueGPUAu7
	 ZnsS8NTsWAlObFx5EURxAr6atML1bfq3GFdfXcrcqxBhBYLgkHtAosWQtSQNUSqhYsEFY
	 1TVCvEa7qpUDoFWbmHFVkC3XKZhHfULNiIqZvF9Fu9TE0SnfavPYymu/Geq7zDYwspw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C88D606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 06:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C88D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336K3N098657
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 06:44:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=; b=NMz5P7cQTwj/+5BP
	Y9ZBtBKMSXOYtWJ2E87CxRSqhLh5t5EJaQRQwXUoq4CVBQ3J8+C+lAYy2Lr1i8yC
	3ZVShWVdBDbvAX+VobIH4+Czwgt9jL0FMW3JyfgJkfHIsXSx7iJBvOmZeUDG1jnG
	E4aMMbUl8Dla6EZxKWLUw3t9xiVB8aTV9shlbQtrYl+geJlyq+oTOPOX889mbR8n
	NJI7OUSYqTeS+d+lMWXkBypOQEj39SbohrRagxtB2UVOYZ0CRGzTtcb0wxf/Vgry
	d8D8srH6uDXsh4eyZhkt40f+AbNcHJ8WGC9u88XNEplfTj0U/hVKi83djQEjK1Sa
	+c61iA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjds30n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 06:44:27 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-836c416b236so242784657b3.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 22:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796280267; cv=none;
        d=google.com; s=arc-20260327;
        b=sM1Z+fpzJpSr2CNQCLcOToum8t+mbTMz0P+QKryMcVWBakdMYhKvbVrJH1RymqEePI
         k2ZyL1SBEIROaY0YrU7E8GPeuf7YWhEzGy8ZSUqRbAtz9CM+0jXKpLogvkaFMBckOK5Y
         Pm1L+wRFkDUJttMm2ni8MPCboOTw6Cpne4GNujN43aLing8/vQ82OxFpgmFOJ1/t3fOb
         vW/MqTZn4aB5z8rddMqsdyDvrzFQYx4oWHjLsEGDIMJqiHKDrsiioCUasSX7XpYujczo
         vKniQJLukkYvOmSdT3hqJXUKd7AtB0XcwtdU/QsXcMN66hE382WBauutOYJa3YKrd+1g
         je7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        fh=wtT1dND9NoePA4UHnLOYkfyih7qUGBvCEzgxkTMtJz0=;
        b=PqNYWJ4tLpespkEUT+T5BimQPzt9bz91z5zQ9VMCk0PnlxM510Fi7vmQhBT3aCUK4q
         hVA/O024roJQFQfP0Wrmx5G9yTZpL2qZ/VcfsLO0aSab5DpGqRA1Yvo+ASLqoDs1W/fy
         EVUzJK4OZq77gKEYH2Ks97fYwi5lkvvq9VElBoeu8Sx6dgXDDU2XIPvqUlVYmF8qiwLu
         VxKfaOsx5dZneit0TQonvYyy2ULhPMuUw4z8TAl2fnsedDtuIEI9Ri2ULz5OozHHIVdN
         KGo6RuwNQHXQxuIOsRAoGeQ56gT8/dhoHhaIM45rXW5XOkBKlZYE1k3ciVioVNkNL5W9
         9vtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796280267; x=1796885067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=HvrKxyZHA8P8bdq0+U2HFT5aidZbS2leDlusFjk9LOvIVyNcxjz2oCytXuykxEIQRJ
         ytfQNre4TjINJH8BpPqBPkFabhLoL48nqd2UGbTRIFOKH+XEOVtiPYSwFznfsfYu978h
         Lu+qYDJhSMCktu5P+IbZcIsNoV+zQ3WzYTQfMLMwwMASRlOAy3GpUqmtlZKViiR7mLfb
         CFyzwcpdHhuN1074jHIaoR7ItD6OXpqOgmjmCAXYXHQM3TKlyuVMh8LFN9viyl2JsYjx
         8jSwBehWEDsuol/2gtgpe3yWfTbZxGxhdYowC57QASdIjkLHjq1Tr2KKV3jnoNGs08UR
         4ISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280267; x=1796885067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=csDmBOf0ycA1ufFcYcGoaYApPTHQAbde5L7SpKmOW8LN4E3IBqrNE5Z/4tXdT2KNYc
         qrtxqTGhoymaVRzBGuFZ7P1lEiKPIizDV89S4/86X4Z4RmJxdyTGunCOMhcBEmwPYkBZ
         OsVIKvCmJATIoIz3PYRwQkscFQ2BxFGXPV/DT/iX6LBaruxrGNQ2VRpp+T0a8JivtJjq
         3yKIpBSaGNfiPJT4RnvzLtcPqCWN9Pv0qw1K95KR35Gh6Zp942H+A6dwXn0Xxz4IJpKD
         KR62zKcIf7ceNkeUr+lE2kMoRY0kKdR18+DvGBuNcGEA8/ahgFz0hWtbLpnfyLDZWSp2
         32hw==
X-Forwarded-Encrypted: i=1; AL+hErGQvMEYLinhvRCxo+7LNs6aHi0UNnIIIF0zeCuJJ6Q3T/XAgMvOfepstZydpKdFtcTq6+4jUwUr8mb1gQ0dWA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ibCFT2BxiCjOKpKv8YbulBH2izl5+AN7tcOTdB6qSjlzn77MK
	F+QAsgVYG/ljZDIeLEI7MpXpJnGtua6K9JT55t8dtcccO4wnt2rOQvos9FcGP2jeuK/dP/9LIUa
	FtI1kJEl3vDnyLumkTPBBwnX+gtQ0e3ITtJy9sp2YZDhG+3/4LF4zdmlJ7umidVo/6bFUajtbup
	mwFwbgrOZ9/aMT/VHAE5QRQbHbcuTiapersvsg34qLPkC9
X-Gm-Gg: AZFdTZdC15llmZtyS47UObjgzEqoFi1Crw9dBFUwpa3AoDXLMjBkZCaWGz0m/NRzY/3
	F2SIySb5P1d8BSi4LHi28NevSQj3KisqdXz3/eMGF8JqCraWrDtEnSfEXLvsbHs5HuVLeoQ7smc
	j01Ei8OoW4itwOcky4ibpAxGgzIN3AfBqycvIRaiQyZ/ypB9cvMtV/OnhJtQ==
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id 956f58d0204a3-67e8a56393cmr6062416d50.156.1796280266849;
        Wed, 02 Dec 2026 22:44:26 -0800 (PST)
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id
 956f58d0204a3-67e8a56393cmr6062408d50.156.1796280266444; Wed, 02 Dec 2026
 22:44:26 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
In-Reply-To: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:14:15 +0530
X-Gm-Features: Aa3M54pCcydkJ-vKt-pZjD57HrWz73ChIvZIpjgfLRVnzhpN5FP4g04TvlGSzD0
Message-ID: <CAGptzHOqYRK9c4iQTzX9rpwWuiy2u84CUwOtC=jSSg3_FS7L-A@mail.gmail.com>
Subject: Re: [PATCH v10] media: qcom: Pass proper PAS ID to set_remote_state API
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, bod@kernel.org
Cc: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        akhilpo@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, vikash.garodia@oss.qualcomm.com,
        mchehab@kernel.org, elder@kernel.org, andrew+netdev@lunn.ch,
        davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
        jjohnson@kernel.org, mathieu.poirier@linaro.org,
        trilokkumar.soni@oss.qualcomm.com, mukesh.ojha@oss.qualcomm.com,
        pavan.kondeti@oss.qualcomm.com, jorge.ramirez@oss.qualcomm.com,
        tonyh@qti.qualcomm.com, vignesh.viswanathan@oss.qualcomm.com,
        srinivas.kandagatla@oss.qualcomm.com,
        amirreza.zarrabi@oss.qualcomm.com, jenswi@kernel.org,
        op-tee@lists.trustedfirmware.org, apurupa@qti.qualcomm.com,
        skare@qti.qualcomm.com, linux-kernel@vger.kernel.org,
        gourav.kumar@oss.qualcomm.com, Eric Dumazet <edumazet@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 4-ODuCdCTdSuChVNJm-L0jVt4h_Up0D4
X-Proofpoint-GUID: 4-ODuCdCTdSuChVNJm-L0jVt4h_Up0D4
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b110fcb cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iTN_uy6KaVb--KMa9i0A:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX/xLwdfJKUcmz
 x8kh2OKat1B+K8IMGPyQO78nBUlGbRgbGFyI00LozVVVP7z87/xSkDy4HCcwRlAWXPHZ5CZ6Kql
 z2dy3NVWb3ORKKwAWeo+JyJpKk8TFK0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX0sgzTtf1D5W7
 +X3gsxG3SeJCqxjZBQFbT1Y8UEs7eOx8lFVlLotWkXB5NLqrJxRFeDV7rZrLLPZ1V7ze/jsvTwQ
 WukBB8U4eIQgNVpposJ+ynfR/MxVumtRkmT2riE7UyZcV1KHhlxCy7uFC7pqohNAJWlJaQv9Jqp
 qQa4DjljfSYzMPoC42GbhpIAN0OoKmzsfOziMOH3Jq5FusDctx0dsfuuG2oTFPDgaHfv3w5l90J
 OM4CsOSo6G597dJFVCHt4hHMjLrdO7UUeBz8rZxF1aoVcWG05J6bhZLCaO7kwPoZgYl8xm5cScS
 f3FoGws6xiqhSc6EJAm6yUfKrXfVlRrM2hn8PP78DR5OVfWahEDak1skCGDZJgyB08adNVfl/AC
 jYwhsYEoPMeYbFfu0SKmAMCqHsS3FrGUEgtWcHhtUG7xUNEBKbCHx06gschFE5snNQuYHJsocvm
 Up1iiKiFGEi/roEFkoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030026

Hi Bryan,

On Tue, Oct 27, 2026 at 5:32=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> From: Sumit Garg <sumit.garg@oss.qualcomm.com>
>
> As per testing the SCM backend just ignores it while OP-TEE makes
> use of it to for proper book keeping purpose.
>
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> # Lemans
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> ---
> Changes in v10:
> - Resent standalone, as all the earlier patches of the series are merged.
> - Link to v9: https://lore.kernel.org/all/20260702115835.167602-11-sumit.=
garg@kernel.org/
> ---
>  drivers/media/platform/qcom/iris/iris_firmware.c | 2 +-
>  drivers/media/platform/qcom/venus/firmware.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>

This small patch has missed multiple release cycles and not been
picked up. Are you fine for Bjorn to pick it up via qcom tree instead?

-Sumit

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 21f57d37da18..ed2bd0e83797 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -262,5 +262,5 @@ int iris_fw_unload(struct iris_core *core)
>
>  int iris_set_hw_state(struct iris_core *core, bool resume)
>  {
> -       return qcom_pas_set_remote_state(resume, 0);
> +       return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
>  }
> diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media=
/platform/qcom/venus/firmware.c
> index 3a38ff985822..3c0727ea137d 100644
> --- a/drivers/media/platform/qcom/venus/firmware.c
> +++ b/drivers/media/platform/qcom/venus/firmware.c
> @@ -59,7 +59,7 @@ int venus_set_hw_state(struct venus_core *core, bool re=
sume)
>         int ret;
>
>         if (core->use_tz) {
> -               ret =3D qcom_pas_set_remote_state(resume, 0);
> +               ret =3D qcom_pas_set_remote_state(resume, VENUS_PAS_ID);
>                 if (resume && ret =3D=3D -EINVAL)
>                         ret =3D 0;
>                 return ret;
>
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261027-pas-id-media-7cc70fc5716f
>
> Best regards,
> --
> Sumit Garg <sumit.garg@oss.qualcomm.com>
>
