Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342055;
	b=r5qIX5jPX4VwewZt2FvWoSCgivPoC63h1HZ8La7pN1YOz+xLyulQE3uD58w2qQxJLhRD
	 X+bSfaGEcCYI/OoxlaMv3XwohRm7QpNIufMok9mRvWjmsFKJ+iS0PrHZeCz4CyVsPSPKo
	 Fk44yxSnD5lG/R8h/zo4CnkLa3K/x2cpMppz4xJ9NWwHcyFRfOVzHcQSQYDPUwgzDwsqK
	 PdwrK80EfxKimPEwsaFHcQzUZBf8A4IQxJV1FwT0kvC1jIRrX6600ogr3Kr9C6+5nApIH
	 N9GOey00ccvRwDSz0NYPitUjY7q8KTfWfYUufKr+HpZP17y3nYPPvl9D3/aLR3kw7kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
	b=Zt0DFDvfiH607O/HNflsza054APFwqcUuEIMMJUaL2EbbxN3pqrlRZ/KxeS2dw/rx5O0
	 Lynw5XpDjxsbZDMcxldWI0JRQKHwc8l6S9azEezHPKDcpWW0MEStLuFMzz7eV5Za6w3Em
	 ilwUOLKnRxt81/U64hraNnRft5mJTajjZqd5ZXAwe7Xe+uyrHuag6UITHansouLIgABcC
	 mTPQ11tSiuOsC1x6QWOxP8L5icYeZd1TGKyYAnsGdqilhhwrBZPxdoSEejAZFzrIGmGMO
	 qjVctSMu/igCZrMbOQ8tTPj2YFAGr1UZmHIDvro5Eo7cZZ1b472j78R81V1DjgGiBUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV2OMeoa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoYhVP22;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFC4606A324
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFC4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV2OMeoa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoYhVP22
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD16Q93191592
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:40:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=; b=JV2OMeoaz1ic3q3z
	+G5vD06nAAhIbC25vmyAgqspnZhJxmJL1nRGggATh3GPArzXFaKIYQEuvk1oOp+L
	/p2ziluEmkswuW1I34u74FFB4IBALidA5q2M2IGt7Arn1aLnkILyZjuDxckZsZ+S
	fTJzlZTvljOn0euJslyNB2H4G5txQn0Hq1rUdC5JHjz5janMZT0F+U35yQZTO9+y
	ZbOoU1+svMwaLeQhU2wk9NUZtjZPQyrIO3LDlehhn1uW67G5qrmBrPZuDPMGV0xH
	9aPeR52a2niiOdg8+nnnDkUrmCs/wftaROr3bnuYI7Nlk+O4LUYJ9eBVyaNHBBOc
	KkDa2A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1mmn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:40:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so1178643a91.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:40:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797342053; cv=none;
        d=google.com; s=arc-20260327;
        b=dxsv5YlYVYYl51ZkV019hi2orfc8EuDzrre+Nbf5I0i41lppbm6WhCDsPXS0yutwVE
         NWGbwcfeTKnHvRLyNyKAmk4rrEgzJcctCvbEx/m2IGI3N5LyzbwwVyr/fYwNk9+9I9Ig
         WMEzsCJRazf8RZMripEkQb2I0frmzWwqUiYBNDjsVCxmCx2vyTGbwgY5Hd6chw+XxDeE
         4n1N6VSGZwgcziAsEP4LdlKyIe1BTvZuEJNlajyQmppqyWvuhNUf74voTbAwE3k0h+KZ
         xW4Uh+DJsoyyCHmFiPpq3/Wq0PE966/NsGHbJ4pEW7jEDJy7B6zfHviBLhaqrGARcZ12
         mrLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        fh=skMsuVYNphTC84cTM06HptLf+N8oZ18NUt431to2wUg=;
        b=MajjrxWll4B0r9ZauRbvZMpG1VIQOGSW+y0ItHJRJpf39ltxnwriln6CIrja8eZ1dH
         7eaqT+21EhN19tF1MENitxgrUCjAoT4uLLGdn/w31/5tAfRuNAymXrVC/maM0P+TUkjv
         C5OiWpkp2WztjUQsM2Q3R6kwbWbuys9eypGcCMzU0IzpYdPL5HpluAbMJOcDvXldeubU
         suWWdc0Ql7LY57A3HvMzp4rCVVNQKDZTPEXAktummXUcJx+0d7EChDwamtpTOc1fAeeg
         XdXzBDSp7C5cssnczp6bxlTe1sJrwcfWotbuib/R0GEw20fbD2GudiSqy0fVF7Ws4nCd
         vDfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342053; x=1797946853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        b=AoYhVP22PzVtL3EhY8VO+3kpfIBrrOhoKMWJ2oe1pzZ4zNmXUIoxRG8c5Oior28Ob5
         SIp+JNXXJGrmHqo8iAGl4RUirWwosKPmbhUTkn6CPKm70y+0+EvZXEDrK2bv2NnMKEyM
         Swr5bnElFFJj+MpIy8hIwdGD7A/BaGO8MKM0TIrWD2tQlrm0c4yQtGluJiQ/r8TauZ4A
         gTs7mi/q001LCaBPJgZF4kYAl+tRlbXi6G20AbqsfYcUb04Z62kUwWv/KwWg1kIoey/Z
         xzTqpSGXVy86SCxGNlXs7/rFUnAJoxz6wQ28vzbgD7z1D7F7OcHzFFgPZxkgf3Zh7Ecz
         mzdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342053; x=1797946853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        b=x5xn8/c0IoFEK1jip857SoWbg7Q9hzFfPbQAjfukdrP2He+4mJdnZE/9zytxPPZExO
         VQgtYuBS0V5HvknAezB+VY+ZnoBZ8PGrlMXC9TMhRv93OLscw6y7nVACE+vT1orCEixb
         JMwsZQe/KzKpw1dTKf+5XZVSu5AJ3vLPwE2xo+xxyESl4N/x27Vyt795rtdI4UuCK5LF
         mLQKfJdTMmiee02V4kUR1zfPskd48Im4QQrQOHINKs/egbvnGcGHyC/cUsykbSdv44c+
         NF6RiurWBCZ9t3WZkyr385nVaSkgtC34dtHBytxCp7iiarAPcplQSoY2u4g//DlNoPcj
         oDsA==
X-Gm-Message-State: AB4q+uGIeXKUhFkA0yGdPStpDq4CyXdoNl1fQ5JDUg3YubyfidgsIbF+
	JQ8cLb3ausPzqAUszLeOVJpsKoCkveBHV74xivshqkwt8FKCIZ5H0LUZLDFd8Uzl7mnkEYuHB1u
	9J14bW3BUvfwyEDgt8xGWbb0kQSVDzpFcCBkPBmtVLqIjWWndFvGI37lNbqSB4GsC/7UnJTtqyc
	2Ym2W7K0L13AePZrovZrJNLkUBxyATC9ahAAdFB7XUiGiHZN0VdYHv
X-Gm-Gg: AZFdTZdfMpJRjNYZc5/keLgfH6xyyw8TR/QzGNvdiPs5Am9nAC6ODVtA9FrUIH5bPVS
	XWhZ0lQ7kRsyahdW27u/PZTsxdhLOgaKOobtxWnk1iTZk0JM4AiYSEfg2CdlIh6ZC0VLLbzVIVQ
	C2mOvTMqbWUYAlLZgSrtNivA3xEYGt9rNs4MBYZ9Xjh+WS9WdMPkLe8oYnhEFpwHfETNij
X-Received: by 2002:a17:90b:5630:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b8ea03101dmr7576440a91.67.1797342052976;
        Tue, 15 Dec 2026 05:40:52 -0800 (PST)
X-Received: by 2002:a17:90b:5630:b0:3b0:cc6f:1046 with SMTP id
 98e67ed59e1d1-3b8ea03101dmr7576415a91.67.1797342052503; Tue, 15 Dec 2026
 05:40:52 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202103431.3727508-1-arthur@aheymans.xyz> <20261202103431.3727508-13-arthur@aheymans.xyz>
In-Reply-To: <20261202103431.3727508-13-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:40:41 +0100
X-Gm-Features: Aa3M54qC0AatMh7Ya-OSRVbtw_lFed-rlst0Qmu11sdF_6cuZ7Kvw_fbum8dFR0
Message-ID: <CAPx+jO89M3-2B4pAgMk=_bw-AxMng_wCY0nh+Psh9qd=6T++3w@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 12/12] MAINTAINERS: add myself for the
 cw1200 driver
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>,
        Pablo Mazzini <pmazzini@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX4kBJlOFdXyb5
 9Pr6UuQbIGb5z8+UnGnc2e466wp4rYx5HdYHCKZB4JBgJ3kpsuI6Qba7ohrC0d5USuIs3Z4BpZ/
 hV45unhIXEUxrBjs/n5NUdUL49XK+PQ=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b214365 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=GV6kHvvFCn8kwrshgGQA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-ORIG-GUID: viWL8uq94IYtl5gyTWfgByYIj4nu1Nyb
X-Proofpoint-GUID: viWL8uq94IYtl5gyTWfgByYIj4nu1Nyb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX42cRQDL14Tp1
 i2chzzuQ20pHiHe0NP4UcY/bSOLx9+v3w2rWEDLS8bxHq0s2M7OLGhBzmE0Q+W+9WtCSDDc3h4J
 cHh0UgODrcq+e0GfIc6ZhW2RedfKzMNYa2xbld5dKvXfyFDgBItS1nHC3TTAYhrgYj+Iy/DZqjM
 quOAHG02XFDEBNgYFPwFHFddck5XiDsWZovBGLWiAZofmiYgz1GW2ooEWzMLmxNjhnyZH/XxWQW
 0ITIijVLox9OWUOuTHVwkXGgQh87rHT3IMEzKf4u+XSpSNvYvEVMqLO0JrHMR+KxSDCMBI7QLUS
 mSexSVNoZUK5+ppOqfVmmKLwKfZjXaJHO35jVTXEUtOIWtOqZCk4JTEMmZU7wKXVSmTFdJEqraT
 QizXF5+f8euVBweuOopttjx9ITZ2zL8xiZi3KMMgR4PyruUrnwXL1UXiKFpEIzM6GPaBvwF7bNL
 XVnofWhlMKwVlMzGoGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150054

On Wed, Dec 2, 2026 at 11:35=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz=
> wrote:
>
> The driver has been orphaned. I am adding XR819 support to it and can
> look after fixes, so take it over as Odd Fixes.

That's nice to see!

>
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

FWIW:
Acked-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  MAINTAINERS | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 6e7b5f6beba4..3ee6e717bfc2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -7209,8 +7209,9 @@ S:        Maintained
>  F:     Documentation/process/cve.rst
>
>  CW1200 WLAN driver
> -S:     Orphan
> +M:     Arthur Heymans <arthur@aheymans.xyz>
>  L:     linux-wireless@vger.kernel.org
> +S:     Odd Fixes
>  F:     Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
>  F:     drivers/net/wireless/st/
>  F:     include/linux/platform_data/net-cw1200.h
> --
> 2.56.1
>
