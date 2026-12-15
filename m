Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331215;
	b=C9w5atb9QccjABMLii4QRIutW1Ww+jfFHfHACI/aAUYitdLib65ZyHryu+rCcOQHDf4f
	 WPu/3tGQ2CVa+3yrx24YqJTPLlvNru/J0VoTOYQAZGdo86hYGSDtJSrgKbdgk+jAo2Ijy
	 o10/JPZ7b6wlJSknRw70HbdI/fktXdzDhV/BoyZfaP8c6UDEa4NddhpIKjAxNvZPs09KB
	 xr2rxxYnhZ9kjbYhtCxCPjmUFTcyADYJxU4oKyZ4W52/qeqFM2tSc8d8bElIIVKKKL8J5
	 2FqxbM7ZVsiiKj18JGKsMvSvBMvDM1a94axfHkHinJ6pSelQelfn68DAt4SNYqXNS/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Sc0veU8+KNftN+XCLpVP9c99lVudv6l2Nn5UfwgE5x0=;
	b=GFADKA2uUlxBowHPyw9XJAq2725SnDyoYupyK+51fe0Y4LFrITkHWdhCo3AzONk3chwu
	 oiGZoi5e3Uv329miQm5nj3SYgid8slNPb4o+tTJQ1O1gcQtIZX6y+UDsfI9q1q0r5h36j
	 3UOamsdlEQQK1AQzXWkWtYoE9lIM7TKNpWWqgmRCSckNSTNgR/TTt0DFgmoKvu8tEV76h
	 UH/ysz0Tr5Lb4JUuSiAI+B/AU4jzDmfPPYSH/8JMvF6wDEzmJinEwOOMBrwkgRimAC6VS
	 25rsDZRH4BdZVJt2BPltz6M4mhBzIJIk2hXyrGrmgtDt5IEfGrgnorgSdgjHmGf3qgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NBt38VRq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NPxxV8FW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE458606A322
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE458606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NBt38VRq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NPxxV8FW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAQ6KV4029536
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:40:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sc0veU8+KNftN+XCLpVP9c99lVudv6l2Nn5UfwgE5x0=; b=NBt38VRqIJEfI310
	Db7fGRBIyi/6A9zesTOdeXMHsMqk3uux9k9qXLbmaMRuNwtp9n9GKjAA2Hh/bIft
	cMtiHIv/Lw1muMvi46Xzp06PTa0/eMiBkZ5tnkZO4nrO9L28XdEUsQ4lP9BgeOkd
	8QHdGBCXiT+n82CaaX3zoUfV5WIGFW95twi/y6Bo8CHAtD82VA4iYjTH1DxcwRZ7
	hLIpdbgWJS9y8Uo+cf6ohTQHkv1nFu9Tu21ITvVGHTjM/wZ11fW9N6F0XsoeFmbI
	YZ9sRsuzbgN3XgHJSNqYhbzPyR/tSpzXcOJdqq/ZC3DJgdyL1VdcSsFYztvPWMnv
	7HLgTQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09au5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:40:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso91813985a.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 02:40:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331213; cv=none;
        d=google.com; s=arc-20260327;
        b=JuULP9HUctVpKFr2PWWjPo6yvXyGxKxLQs6wD/+7laJr8CJys1m94IXHqUUyzFPC6q
         ZEPSf4j6/hduWJhtBTuuGu2I8hiWGuuflTFauf1CU316Vu5nxiDzSpSqxA7S0uZ41VHo
         CmdkvW2piUUfRveqO/+1omYGSN7jk5ZBFy6J/ORvYLwWPSjnrsZ/T+EVlR0VxFqIJ9JB
         KaVyLemeuiZn0YhXxFzaoFfBezEuRdFDKSTdhdt1pgkN3L8qFP9HkeDAvQNbz8l16uRR
         9xiAA+SidttZI5QmJajPeCa5PUsBfROTj0vJLDoDDdrZT+py2DiHjT57kXqV7wZReNi6
         wuzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Sc0veU8+KNftN+XCLpVP9c99lVudv6l2Nn5UfwgE5x0=;
        fh=Cm8sGf7Vyoguz6jAGNAS4kD8/v/igIPUtM4XPJyBetY=;
        b=RNVcOQT1Mdhox3pCymX5yT/o4Q1Ev6DSAxxowQuMB+SnUwEyJX4wEjuqFKf+xfAOzg
         4AJVzhx9TFrFEew7HfHA7sWEqeRcSw5f/8/ec1bdnY6ZeG0E7ARjD9LwaZY5mAMqR6Ph
         XsXrn/kU4PTRhDxR1H/xLra1UGU6/b+hSMFwmas5cMpriilJN0lR/Cjtzw0Vx211nkrd
         jfH9cFG6Cf3gJg5yCmfqiC3XEIGkMLUgmkXirSsLmQ9RNX5ky+NTckXJMtPcUEFWWTHI
         s/B+FijTVHNo1MlugqgLedJQ7auB7/nJxVR6P3A408k1JjD7w1vGxb0mUBRADLRL/u2p
         0wMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331213; x=1797936013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sc0veU8+KNftN+XCLpVP9c99lVudv6l2Nn5UfwgE5x0=;
        b=NPxxV8FWVrpKqgqywyEM2gep7ph8MAbJaweMRvZJdWq/9mtM+f8Jctyr+bePRytLvX
         MJt49GQOtjUtuYfpqgFMQvorU4W1rsitaGzaq8AH1nJdXR9fRPnG/Ps9+vz40BBNK2il
         EXYig1eeVYRr4RbyfcTLKep8dbvher72i5z/BPKNDaoNld7CP1VQ0cD05zA3mbtVlw4c
         cMtYrDMeAm6Ap/9hJqCxw+7FsrbU1vhhDKkJ/cy/O7sylS4LuU1TkO0u7vsJLGKM7CCZ
         dKtiDracwEuOaxBjbe044FrlOM+68EdEdS8oI4Vjf6uY3DgplhsHGHkTYmGP+pHctonT
         jFRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331213; x=1797936013;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sc0veU8+KNftN+XCLpVP9c99lVudv6l2Nn5UfwgE5x0=;
        b=vaURWlhB9bfMYYWOT/vynkQBeEytjwynLM0rkPcqohZIlBjs6DLfme0xNTuCKK4jeH
         Bmv1hTy6WlhjBa/78RzrP9rPEC6kr5FY2B3Xt0KLUn7nqiQMR2axeTF9oipJ0RER3LTi
         gCYpiCoYMD/SrK+AYlVG5olHYAGFt8ONQ8caMLtDKXd9Kjx18WPyShOQw2es6budZ3HO
         v+epO5DWRY5dtbAmV9kbUP8Nh4+CreBHt2gOg9/x4k0M3buOiRMkR7CzrzUMZzF9fl7W
         KU1FE6b7NGS2nS2qLmoXHm93PP8RYynkNktffFHLHgrpGJEeyBdC5qFkXfbSakuVlzEj
         Itsg==
X-Forwarded-Encrypted: i=1; AL+hErEeU8/D8+ZCcFPShoajGHj+V9JtPiG5gaFul+ETGWMz9yA3kMAms1yc37t41NaX886/SgsrWzxF1JvrEcApEA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/RfEA6Fwr4Jzb0VhmGm8PqtpAAIM12Pc4dMTLsISEXTRjVjsEO
	Wj/9k+yqDELsqxPIYrb/SInlXiyFdL48i1kMwiFMo8lYblJ5jqEJ562rx/F/Yx/1eMGwJqAfqwI
	NP7SgjkNPXDff4sql5adU+VaF+AnA9vRVLK5BgHz/iwWGGGZNwn4U1brVyIkRpGu2uAAXEcUfJS
	07tUNF3IiydPJ97S7bXOfdXcYmBD4wpoRqQpjCCFWV+weT0r5lfn0x1VU=
X-Gm-Gg: AZFdTZdgIod3zXQH/oVxJKPzyl4Gu21unGgyaESMNXEuFK2CbNOFlW5f8wlsLKTfGAv
	o5HZRTHp1utdJTkuOOkkRFY1yYjuv2Rf7I+p5SRA2RobG0D/AUyrCPwpINQKl7M5YS77x0ZOwzV
	vlBJsbPbZsuJnvdfOQ0GzDa5ASQOT4UhaVUC3P9MoWV1t6jrojDGBNB6SzIrHUEAtkZANLC3r7X
	OeR6Hzx22BgR/C+HJ/IZn1+udjuz5Gd+B8j6RktsJJt+Ex4jyIAuNUV2zyDz/KdmhYLNvclwZHY
	kc3KRXBS3jS/lHckPYeqKgtwJRBD3PjkTzUzJzQ=
X-Received: by 2002:a05:620a:a996:10b0:94b:fe90:8697 with SMTP id af79cd13be357-94caebfddbdmr204198185a.78.1797331212978;
        Tue, 15 Dec 2026 02:40:12 -0800 (PST)
X-Received: by 2002:a05:620a:a996:10b0:94b:fe90:8697 with SMTP id
 af79cd13be357-94caebfddbdmr204195485a.78.1797331212367; Tue, 15 Dec 2026
 02:40:12 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-3-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-3-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:40:00 +0100
X-Gm-Features: Aa3M54o1tIVhJ9poqP4Qis6CiPE9FpUnyV3pNXdMa4ESzFV_pXdTO1Lfc9LpXNY
Message-ID: <CAFEp6-1nC3sOuduQ4mcw18M4u+fQtE43W_qVVJurTR3z-SeoJA@mail.gmail.com>
Subject: Re: [PATCH ath-next 2/6] wifi: ath10k: usb: set soft_unbind
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXyR6UlhugBk2Q
 JxzYij/oVHMd1dEvLemk+MVEJtDcbyLrtbR3qNgXHbSnp88quVti+9g9qyezX7bd0DvshNexHYQ
 DiLLOCFV/1DrEhYlZOVBapOHwV/bw26BUIeyKuBJMSeab+dYAjkliAyBH/SVFAftQ0cW2jjNuyE
 jurzeciQTB0lFvjUbbXfh2kttqUQba/QaJzKI0O/PWeOHjjOLyA2SInPg2FdGRb/kfYd3C47PbR
 bOydGLJC3D6c16+o4sWZLtU8yPYZvc41c+1zRbJC3spNUG/BSzA/YPdPALN746BvUYxFp8lfzhC
 OGImdmx+5uuh0trTwwWzYYuBh+zIexJ/pGwpPdsFiaVDJqp3w8b8j7ia9cmSEHgjue+oCBA36oH
 34LVTe5Mk74Ur6W/wlo7/Ui4myKmssE8cjSX5QJ6TuB4UGdU7hhT5j7CFYU/dGJNrweJVBfp4xw
 3oE30lU6MEg5zF2FIjQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21190d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=O3qhsxRifS0T_qVB54kA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX+ybsTxhbLj05
 OP7SN/mShX4f5pMvvbhgufVaMy5uwUtHy4F3ooyEDeb3kArYtXnupokwdaxjA5RHrP1q+qyksTx
 /P//PaArEEgO5JwFXxLgkwXDZ6VVM/M=
X-Proofpoint-ORIG-GUID: PaHnGYrer9H0OITAfVvC7Jo3eG8NUDvt
X-Proofpoint-GUID: PaHnGYrer9H0OITAfVvC7Jo3eG8NUDvt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

On Sat, Nov 14, 2026 at 10:09=E2=80=AFAM Tomas Paukrt <tomaspaukrt@email.cz=
> wrote:
>
> The USB core disables the endpoints of an interface before it calls the
> disconnect callback, unless the driver sets soft_unbind. ath10k still
> sends WMI commands at that time, because mac80211 removes the interfaces
> during the unregistration, and these commands fail when the driver is
> unloaded:
>
>   usb 1-1.1: failed to delete WMI vdev 0: -22
>   usb 1-1.1: could not suspend target (-22)
>
> Set soft_unbind to keep the endpoints enabled until the disconnect
> callback returns.
>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/usb.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless=
/ath/ath10k/usb.c
> index 987d57a01ddf..c1ba30a1437d 100644
> --- a/drivers/net/wireless/ath/ath10k/usb.c
> +++ b/drivers/net/wireless/ath/ath10k/usb.c
> @@ -1116,6 +1116,7 @@ static struct usb_driver ath10k_usb_driver =3D {
>         .disconnect =3D ath10k_usb_disconnect,
>         .id_table =3D ath10k_usb_ids,
>         .supports_autosuspend =3D true,
> +       .soft_unbind =3D 1,
>         .disable_hub_initiated_lpm =3D 1,
>  };
>
> --
> 2.43.0
>
>
