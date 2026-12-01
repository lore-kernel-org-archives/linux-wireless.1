Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117193;
	b=uiChX7OhDX7tEdXq/f9Mx5HSKhLFjadUMvm+nspteJlpQhl/KaupmaoHWKAnnYZYZv28
	 Sawds0yz7Hy1uVo3yHyEjRSs2zltJsTeYS/abqT7QFreVwetVMBgaHDzGuTF3ZfLU0wPo
	 KjNDa4P3YNi87Yx+ItL5CL3OW2EdfNgj9mg0y/nS4GJFI1rDlpWUIkxXfxsU7xZHAjmRX
	 MUwwUM5B96+xrbHFIe/AOoM1z4tIqNDLlc6DyNN7ZYyBRKKgDvOa2ADKaxyA/Nre1Taod
	 N0r0UPwunZaVVv2LG7rTPFIUzv+1k/ho1zQW0YJ2NFfhlIN4CiG3fDKvSimlYvZNzuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117193;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mCg6Tp10BetwIiQ3TzFH5mqKIIweleS2Qp9BleS2B4M=;
	b=C+NPE494yYbLkBaVq0QD4BY3upUrAshDfNWSQCP1goOxQ4FAURFKJ+1ysf69yAa0IQiM
	 hNt+ySvbWAvcjRAaKhIrV18xUxcRLcbVfy1TX4u9EtoR/KIOUvlThaQBFc/7tHbrLFntf
	 1YGjauWx5ceMnJTA+5yU+qQojZ21aZC9pHvWV85TkxpzCFWxgkdBJ3ujX0Q4fHE1+NYz6
	 e6x/QZPlCnJ9f/KTn3tNcOTE/WWM5KGerWQvGNkcyWnLMSxAN+GlosBMVUgbDgj/zq7wg
	 co61AjmWBXzcl6Hkg1UiNxj3/ra0tBt1Ye4UXHVPFY2d00aChzXBUnVuP8i5RViyBFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvA0sYdt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WCHiTbqA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AD8606A686
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AD8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvA0sYdt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WCHiTbqA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18LORw3573200
	for <linux-wireless@vger.kernel.org>; Tue, 1 Dec 2026 09:26:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mCg6Tp10BetwIiQ3TzFH5mqKIIweleS2Qp9BleS2B4M=; b=TvA0sYdtB3UHjzF9
	DCWRKnDwtmC6GU/+5ZcXebAU5DPJ9MLXwu4k8D/aQyer5sYpN9ustqyXL+b+B69B
	1Ef/Kg690/CafhUi7Rym3zTrC3S/IM0ui1SYvwbW6AB+5LIkMy7h5OFM7uop8VkH
	YY8qOvRcwqQvDvCdLR6OT4mV7+qUN/H90rCtWPAujzyod+ogidxtOSMFAznwZ1jK
	HU6khE5sz0vdYKn9/NdWHz/Vl93GJhieQbIXPDEoO445RC8qH8clitICTofFW8WZ
	JaPRN9HWt0PESS6avWSVMMQZaSSps4NH4dfmVZlXtGp9V0l3yDxk8T2FBpUUcJ69
	Dn39dA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng09xu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 09:26:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94970ad532bso1071529885a.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:26:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796117190; cv=none;
        d=google.com; s=arc-20260327;
        b=M96goSTegf/tZhKCZGWgMEq4jpP9T7dGWEI41zOrhCr6X7mAxmSHPCEjb/fCTLy2EQ
         dX3g7YRwNTsXcBF2vYb00FxVs3LK+i4MYYM7R6vZALsZM3ffYXaJTzy6cm799C5RIg0C
         4MurpJWEDQdq1ehuieu1qisGFa18EuK+vP556OVQ5gEhc3IWSeeTXIGusZQeK1RnS7Os
         E+txHPlqwLJvqrA++jljk8FZjW+IHS63YmgRidTb/iNhIrnwKS5tlvzlmWw9LRsPMHnH
         i8SIok3gT8ZiXPimkZQktCz5CADgtpFD3FMHxumXE7PHLfEM6OQBNhJcMDyAYBoGssz9
         vxWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mCg6Tp10BetwIiQ3TzFH5mqKIIweleS2Qp9BleS2B4M=;
        fh=5HypSTScVCEVk2NnkhclveTbBqXhH9g3QdccYxyIVvY=;
        b=ZAc4OR3hhJp+Rjh/Q6h5RyZ0TLeyDYlxBNZHyZ45Z7h+dK1viyCPFS1PrQbVg0q7kh
         qPZrSt1qNZhMAYlCMhvSIylWIsBS16yfY2rsQTA0i8kEn9XqM5v/0b02lmOqCuL2pz5V
         VvWwEsQ8u/xOSbbS1slvep2FQFPqYACajZVFC0WD44PgIOPayWsxz6G67PRNAfs+ZZTQ
         A9Sr9R37LPIt++8M1kaBCyAMqoYfUat6FVQ29Ti3jfowhiTg4YkDZNVQPJFSjzS7698h
         k/G14je9XWDajAItaYKJq8qON110BVt4OmH2IET7RU368iQXBgk9nuADxGtuVfXVvZaA
         93IQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117190; x=1796721990; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mCg6Tp10BetwIiQ3TzFH5mqKIIweleS2Qp9BleS2B4M=;
        b=WCHiTbqAscqiDCzG90Dm381bOCa+0eOs1gI8Khv6gl4O0aI/t1KgBEn5XgS/aUbwAh
         utWwcnVNAyFisyGbGlJ1d1t/npcm+et/yxovAevQ2J5l9T9FKFMNY5HQerDH04Bba2Gq
         snNuJ9Z6Artz1tIHpvY4y/+E2Rh8zZ2v/ILiWmgBIOu6gsRZ6RLk/H/hEUc5NuYwhLH/
         jrsEoESS/fZHw2PONbifEXFwXo6mdLUqlP/tNhP2Rejy5uY2bWrL9V/YgkFZ3NutboKn
         QAhtRrfOLd8qIiYfpxisST4I+rOFtd7fts/rP+AOl2M95aXvnVH85yMQleqeAfb6q/12
         Tquw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117190; x=1796721990;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mCg6Tp10BetwIiQ3TzFH5mqKIIweleS2Qp9BleS2B4M=;
        b=ZJixzz0AWmE9fjG8ykuYG5v5LBTORXRAGrWmMc71acCUCyzdHIuFyrX5uixitMVsqa
         Lqzp6mhFM99tCpVOqJ5IjD0mQmEGot9io0OACn+3Vvu47s2DG5bqETmwx8OBAqUlVT6I
         SpK1eGuTmRTFZEGo9KPfSDzNhdEj/R3lBo0D92ObrY6thaq1FLA/mkvCZ//sFVHWEfoQ
         I9tGiI58he+oCycEusMCqlnUAOV4lCXm7Gm+Ajgp0igC6+vYCpjdntynEBUkUWtdE7to
         T1tnBf3ol9oJtHTnovC8VznXnAYCrgJIQbTi/9rSt7K+3mJo+aJv6cL5ynbhYUX+NFV2
         rEgA==
X-Forwarded-Encrypted: i=1; AL+hErHedID4wSmqXwW5ivZQR/phGKe33bBvu3Jh584DCCnA0OHK45D2hI3frtKmzcA2SY4IP7wnEKXI4R6l1ihGvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8tnKjk9uDACJt9edfgFMwqkUJG8wvCi0Ne8DKXSc6enJE6Gv+l
	BGzr5nvW5lolSipb7jUum0jemInRELlTXfMn5JPogW4Kv13PRreijFCFKfBRH/2G2gfOqEVVcuA
	XXLv7YSYU8MvR0pNzO8ybYF3QC2c7N2q1qN/6nuqf3KbJ40Yr18ozzHhdxRTGg3I7KjQZroLoT0
	aWRxuqpJztKYoGTKc8HSbVFvQBRbbRMZRrt+z509bN4t1jvcn6bln4E5U=
X-Gm-Gg: AZFdTZeIjgmI68Bv7dgmDLLLoPRgevTAB/uQ0a3tcToqgTtBC2DTZlHfOIjXO0+eZYu
	mFztet85kbAEQmYKXpKI3shfbhmZteO+qXLc09LAdbx/UKrbqCdrv35cRCQFBMKxfUBkH+emrCT
	mrYrwk+CXQX9NEiQQ0uI9gsr3wrXZrU/qjYSzj0LJzqxbpQ6C/z7tkwyaj2y/j/P8pPEmbZIMpt
	VWeMPsO1J2He0I9AVcwwRWAVi6/9c5y0kIyzNZpquIkWWHoqn0xiGIpWSJea3e5q92UB7pRZkSf
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id af79cd13be357-949bba7874bmr4697602185a.56.1796117190287;
        Tue, 01 Dec 2026 01:26:30 -0800 (PST)
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id
 af79cd13be357-949bba7874bmr4697600185a.56.1796117189866; Tue, 01 Dec 2026
 01:26:29 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201065117.3097669-1-fuwh1120@163.com> <20261201065117.3097669-2-fuwh1120@163.com>
In-Reply-To: <20261201065117.3097669-2-fuwh1120@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:26:18 +0100
X-Gm-Features: Aa3M54pbvmWU9CztTeWiI8DOIw0lT7KoNgg9KS3Wu_TJW5H_BZ127FO7TIi1xjc
Message-ID: <CAFEp6-2a2NoCWn0F=MTkea8M2nELGtDvsu6yAyZTshiYb-6oNA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] wifi: wcn36xx: fix reference leaks in wcn36xx_platform_get_resources()
To: Wanhui Fu <fuwh1120@163.com>
Cc: andersson@kernel.org, kvalo@qca.qualcomm.com, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: bSSdj0_5n14U6xUe8LSdVMFNXaQ9aTwU
X-Proofpoint-GUID: bSSdj0_5n14U6xUe8LSdVMFNXaQ9aTwU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX9kGln5mEfpHN
 yqY3FSiqG/ykp2nM8O3WZs5zzFudt/kyG/vu3HpE8x9/YkFnWALh85yF7Bx/ybrcaJDA2d4KhbG
 Yg5CXLKXyePOnzZF7BJ8/gRuphRr35RqWdCrRISZ0/4akwZeLqggMBZcLns8L6fqpniTpBtB5ID
 otOvouRdnEbXnPxo2KcmCYq+1BzJJvWMVnoSy0oP29/q4ilQ3SfjhhZVVd3pu0F66BudR2Ag3Ha
 lu5D4R9Q6PGcfW5WqvVbi3u8M+5JpMA43WyUCHTt6JqoRLp9NLsp8Wi/ZHa8CF59TBFy0EA6Mf/
 SJJwQoCFRoK2jb5DNIAoURxGLNCS6N71Zgur09nFhVolkWMIs5hIJkk73hdLsfRgjnZuEAYQjou
 eBqLBW7DfdHzbj9uS+fv/WD351tXxDYh+hIsVxUO+4BTBOXAAUCdj/OQV0HWXNVDK/DA2c88VAz
 811ayK2z/l+d3XJnRgQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfXzBHOo2FoJOoF
 8bLaDXKXTAXP+JpTAVFz1S9Cdu6AoQU2k0ePfwCgQj+0XlbGBOnaroRXDW89pQxzHlb9lwSYx0S
 hXOoAqB/o95O6dn1RtIkO/uRLwdOBAI=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0e92c7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8
 a=D0WLD6EO1tKF99wtcxYA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010037

On Tue, Dec 1, 2026 at 7:52=E2=80=AFAM Wanhui Fu <fuwh1120@163.com> wrote:
>
> wcn36xx_platform_get_resources() acquires two SMEM state handles. If
> acquiring the second handle fails, the first reference is leaked. Failure=
s
> when looking up or mapping the MMIO resources also leave both state
> references held.
>
> Release the successfully acquired handles on these error paths.
>
> Found by code inspection.
>
> Fixes: f303a9311065 ("wcn36xx: Transition driver to SMD client")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/wcn36xx/main.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wirele=
ss/ath/wcn36xx/main.c
> index ad8a4bd910d2..fa3e86f442a6 100644
> --- a/drivers/net/wireless/ath/wcn36xx/main.c
> +++ b/drivers/net/wireless/ath/wcn36xx/main.c
> @@ -1502,13 +1502,15 @@ static int wcn36xx_platform_get_resources(struct =
wcn36xx *wcn,
>                         "tx-rings-empty", &wcn->tx_rings_empty_state_bit)=
;
>         if (IS_ERR(wcn->tx_rings_empty_state)) {
>                 wcn36xx_err("failed to get tx-rings-empty state\n");
> -               return PTR_ERR(wcn->tx_rings_empty_state);
> +               ret =3D PTR_ERR(wcn->tx_rings_empty_state);
> +               goto put_enable_handle;
>         }
>
>         mmio_node =3D of_parse_phandle(pdev->dev.parent->of_node, "qcom,m=
mio", 0);
>         if (!mmio_node) {
>                 wcn36xx_err("failed to acquire qcom,mmio reference\n");
> -               return -EINVAL;
> +               ret =3D -EINVAL;
> +               goto put_empty_handle;
>         }
>
>         wcn->is_pronto =3D !!of_device_is_compatible(mmio_node, "qcom,pro=
nto");
> @@ -1552,6 +1554,10 @@ unmap_ccu:
>         iounmap(wcn->ccu_base);
>  put_mmio_node:
>         of_node_put(mmio_node);
> +put_empty_handle:
> +       qcom_smem_state_put(wcn->tx_rings_empty_state);
> +put_enable_handle:
> +       qcom_smem_state_put(wcn->tx_enable_state);
>         return ret;
>  }
>
> --
> 2.25.1
>
