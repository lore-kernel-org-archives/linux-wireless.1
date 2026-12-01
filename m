Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114876;
	b=LT1yJloXxkX3KH9gRttZAoueT5HsV8cnrdTJbPWmdUvvB0PnUWjdfC+bgIE+GNyLoF0S
	 VPS+pkcGxO3mBFdERI1wjM1fVieqRlEY37ENpC31BIrC3kxyxcmyG6LXSLNMqfFAlrqaB
	 f7iI5yWNL6cHkkpg2uELzRCf/1G7lLGXJUMwYrjLYw+EtaHMC7ypy3552DzXLvPr+XY60
	 +hDwyW1jC/zdpNAmFn1+MEVNOSlhjbLqVKgfGbwZl93xGNciT9yxjX/0hciqiZ6gjeaA/
	 37OoLLmxI/yvaX451ebV+y04UzDm0ve/OlD4d+bobSzywW7fiaI37HIdr6IGi6Ywh4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
	b=gFcuHhwGKi2dKNHOTPMSAZcvDwmAWd7nj9Lfgtfn4pX0kaxhH28XQTigC5IODSwiWHlK
	 Two/JlVhwgb7VgoD/RwX0IZkBNmKkSRhZ+h7mw+XxTk0uyNWTV2Z+gx0ltrA2kMtZl8Ni
	 s0sVKEjR7ZJgHl8zfnQ+4kDHXP+tpXMJldqxTDkZv0wFeYA3g3JsQOtqncnBYUtlvoPBd
	 DO9HA4/p0XbKJt6tPTAgH+hj74s0EZLL5x/XLNYlkqUBgZH9DUNLmHDj2LK3cAc8RZPdj
	 5ry2LzHL4gWd3pFkOvltDtLSf6Cz9QHMCqz5ppA226cu0aMCqYXzW6WxWmE4yP1fUJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Je1zTvUm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0+qo9S7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4554D606A336
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4554D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Je1zTvUm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0+qo9S7
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mlvg469224
	for <linux-wireless@vger.kernel.org>; Tue, 1 Dec 2026 08:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=; b=Je1zTvUmgWp0qv7Q
	f7R50132i4bR8pUr7TSYcEszRTLqyVr9W8kgLULFCSDmiQQkbVNNo1SqAzR/ZbSe
	y98sSwxmH2l8TK/ND5hDMnPSq8q4HLqcT9/68DsLSmCMe7TSt9GW81Nh+fy/aaXI
	up2zo9QZWtiJ8l5wiEYFrXbCr+gr+phqfJhVvdYGTP+4iU868MOny0MYeOQG0Vhk
	IuWd2AEnKFxYFDeHFtTCrBiT9lIuimEML/RQ6zb3LIGGorGXKAcOmHqB+0K8vkqu
	BsLBBnVKIeSVLfPPlBd+a8j3t8ljctiI69PSlwHHn9kg/hsaAJ/SXNBNoennTUlA
	0svVOA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20fv1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 08:47:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3f3e256e8so10520644a91.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:47:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114873; cv=none;
        d=google.com; s=arc-20260327;
        b=AhL62TtuLinOKpAM54u188PJPxj44F6jE4Wmu4hcVAzZmyApgoq/t6UWWk14NB4yck
         xoHlKxo5fd7CaC8Z6FW9cFoJQ0AehnQUCP4jyNzZFt2iU5YdiI/pQw/p64ADwuLCeB96
         sJLxbSfTgi44fXP1CGBFMNYdjFsNah9ugZve5mxpXc8nfFlEHydBTAHk9THFRamZdBis
         LeSlW38nyj2Qbjzjxbd9HHiw8AHNJ06h7t7FbmSWBdU8Fu/NdA1v2zMArr5h5gmyDkcR
         9h2BQkWKSdVzp/SnpQ8oqJ5UTllx6bYiu3MWUXGxX5/YaZRvCkAUaxfGW/ETEe1IbK6v
         +kPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        fh=ZKkrvmiYVSLFVAghT7NUZwvy2QT6uPh56abVMXtPc60=;
        b=amlPVo1NCoVq57TWpDq1Voi5VloT9pMBMnOvh3X+r3FhzCsQA3aRcbJkDcvDvio11H
         yusaTw5HFXv607yv5y2nKy25rlwg7dt4FyR71U0V5wF2HhGxqNaJ0jLnYTfRT3B9zloc
         hVKb40XAWK98Vj+6XiBlaCrYdbAv/+LcHEd8UqX3pUwLob4r9zcfk+nXfY1+iUs2TnIH
         r7B+E56IoK4m2bueF6gAs8IQbmS41V6vx+aM3xtUW4l9fVM0Rt+NPFbJ1VRKBJ8v+2xV
         5z5TIvbsEXVn0o1nRfkIRa1YWVtyQgBwjqDEbMBTzuqO6iioiLE3TJrx5lYRtCw0PFzt
         S1PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114873; x=1796719673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        b=G0+qo9S7H7EAxbccgrJpUpI32O66JZl5KodUt4OLYmsptzUajcINpNhy3V5LsNSiDF
         y4/BH4wzST6QWj18Cf7CZmtIuzHEmps5ySoqO+uQumTzNK/x714FT4cDKj6JGXUO07h6
         TAUShm+ssIS++/BZTFoJIM7sL5HK62UuPd6+QnQRzfZxmDpbeTyjg2Pzn+Elh6umsXqq
         us9hmBZ5lEGIyPEO2MEgpp2N961hRxOWEREyvqcpoPtxOTTLRVE4yM6gcK2Kbo8G1+jB
         pI463fKqsUOXpS/ONZiYFCZteEBRkxZBVZTrusu9mMeLtLO6R25fv1YageOzDsYuD6vX
         EJMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114873; x=1796719673;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        b=eJ+oghTgoTJFELiBJmhmbWxqji0nq8EMWxZIuhP2Dv08iqjXTAyN8hdol0YmVmt31W
         stdM56ErqNWpwIAqY3/mHuv3tB2eGgmW2rVcJCWQ1I4kWWQrWNTJlLI0pthRKEZvCvnZ
         ueLjWZSNaIlDou306UZEKJSG3yoDw33M29iYGqhyi8VloBo+ioCdzV4DLaiksjUyo5N/
         Gm4qBan/9LXS5lR/+yJa1byeAWiy/VNR0FDXnDclAuDIb8K+6w845hPE2s1bnja79kSV
         GYpyIGAIX9xpXBDeMXkb07v4y2qOMUYfMbi/7UiiRqFPT6/Q29YwFUZbf1g71Hj+7xsI
         Gswg==
X-Gm-Message-State: APuU4Z+P5LAoz3Spy4u+qWHI9NT6xj3IssihAl9zRXdrGfU1ke5F0q33
	cFde7JecMCMQJabfW5jrqGdaOiPKOQGOE1oYRLC76+0wqxWkX2FUeSOlnQasWo17WvavLn//eso
	2H1YNlTfANhv91AM2KJmtcP4ab1PXv3OXa7Jzm2u0rmvaWtgzGOOCEn/Quv1IdKyurAvxFHveCq
	sN0K33YBgbauQOCa4bhl2RtBuY1ksaLRb46ooaPCnstQ89
X-Gm-Gg: AZFdTZf/BioyhK6ggv5urbOClJkGMRmdfq8j95mvYoetT1G2rPpjeQ9p+G3O7PX5nH1
	h8ev28eHOwHTPDT9fRgcB9t4IeXg5YvOVv3Dy4KG88FyvHnM0ne28hYOELx6qawtjP0fF2Wd4Hi
	eOmGNa/DvmH1Njr33dneqYmXWJjUkvMbN1FHHhs7QDSXdVXB/nCP5m2GrA7A==
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b41c95e7cbmr37814450a91.48.1796114872823;
        Tue, 01 Dec 2026 00:47:52 -0800 (PST)
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id
 98e67ed59e1d1-3b41c95e7cbmr37814420a91.48.1796114872332; Tue, 01 Dec 2026
 00:47:52 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201083948.2283803-1-arthur@aheymans.xyz> <20261201083948.2283803-11-arthur@aheymans.xyz>
In-Reply-To: <20261201083948.2283803-11-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:47:41 +0100
X-Gm-Features: Aa3M54otC15hf7tNVGpPwS2afXes-UDDoqx5xlWBQhP0rqPRYhQWoesYmH-Jf7E
Message-ID: <CAPx+jO9jNVnbUbfmn8FQRG87ML-PrnJvLAOXry-qf0SW6AW94w@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 10/12] wifi: cw1200: check
 sdio_enable_func() and IRQ subscribe errors
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e89ba cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=xu3WEwhe1dJh1zfISB8A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-GUID: 2eH2JfEq37auo8wpdTIU-gvkwYOMvjjq
X-Proofpoint-ORIG-GUID: 2eH2JfEq37auo8wpdTIU-gvkwYOMvjjq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX7HN39SspTzIF
 3P0R74wKmehaFTg7MCw91WInaymFhFkQeaoovJ4wryQMB9YsN6F+ToFjEjc1PQg3WwuFTxCQnwE
 ce8KfRGLKPR40c2Q/e4/Nael2Ccha58=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXxPxNLspAM69j
 0LAC/7Jh42pqy1ogC9GwssFC2fd/RMDcKZQJY5LajDCIxZzyDD1an4jtoaQS7coZHNG3yE8MGtT
 wnlHQ4wTELWdMlBjPqwG5QBGHBn3hV5aIrEax7DCSYjs9ilnZcqLlAnfdt4YCn+ndVL2WIEbwZj
 Aq9wzakx1IKq5knFlEm0tBo4pgfAJnSSpM+WMtgmk9xMwU7zGJ17jpuJMtcCIctoZNsPiKou0P3
 0PHgJuq0/ZDqtoCsqzO/HbMmvFQrk/dJMkconHj2dRKJGV8EhRknQkg5zNGC+KKFppLJK8NS9w+
 T/jBjEDYgumnKQeZbdbRgIA+ubbQIELs8ZmSplRWmOisPHypV109xvtBIRQQezNonfkTVDzA8BV
 bqO9mbg3aiXWua+gHZ1SuX2EDcjr9WwKlvo+j/+3ODrrLdAYubfkbamYv0qD0aPuAoN8NILIgfE
 0wKkcuqUMtk2uDzl+oA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On Tue, Dec 1, 2026 at 9:40=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> cw1200_sdio_probe() ignores the return value of sdio_enable_func() and
> overwrites the status from cw1200_sdio_irq_subscribe() before checking
> it. Handle both errors and unwind setup on failure.
>
> Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLA=
N chipsets")
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  drivers/net/wireless/st/cw1200/cw1200_sdio.c | 24 ++++++++++++--------
>  1 file changed, 15 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/w=
ireless/st/cw1200/cw1200_sdio.c
> index 2f25cf0028eb..b992f6cd6e79 100644
> --- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> +++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> @@ -330,10 +330,14 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>         self->func =3D func;
>         sdio_set_drvdata(func, self);
>         sdio_claim_host(func);
> -       sdio_enable_func(func);
> +       status =3D sdio_enable_func(func);
>         sdio_release_host(func);
> +       if (status)
> +               goto clear_drvdata;
>
>         status =3D cw1200_sdio_irq_subscribe(self);
> +       if (status)
> +               goto disable_func;
>
>         status =3D cw1200_core_probe(&cw1200_sdio_hwbus_ops,
>                                    self, &func->dev, &self->core,
> @@ -341,15 +345,17 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>                                    self->pdata->macaddr,
>                                    self->pdata->sdd_file,
>                                    self->pdata->have_5ghz);
> -       if (status) {
> -               cw1200_sdio_irq_unsubscribe(self);
> -               sdio_claim_host(func);
> -               sdio_disable_func(func);
> -               sdio_release_host(func);
> -               sdio_set_drvdata(func, NULL);
> -               kfree(self);
> -       }
> +       if (!status)
> +               return 0;
>
> +       cw1200_sdio_irq_unsubscribe(self);
> +disable_func:
> +       sdio_claim_host(func);
> +       sdio_disable_func(func);
> +       sdio_release_host(func);
> +clear_drvdata:
> +       sdio_set_drvdata(func, NULL);
> +       kfree(self);
>         return status;
>  }
>
> --
> 2.56.0
>
