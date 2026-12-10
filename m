Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872539;
	b=V1J7Tv/7NJ4SdjY9uQfjLTrRWHNoEluta+DIrMLbFdLIpFqd4dsivqsWF1mit28PkfWt
	 KUQY0nDh4i5YvE1pF10kjhsbDUsR/UoovUSwz3OYHcQ2688yKZbvFR4H1s3ejtjMs1z9c
	 MCQybti//iW24zsAyl0RHkSDgbUjfStyKWvEwMyqFjVfTWPr6hh3FZP1WjOOPeLJBkj7P
	 ynaTbNLJhyyPzJu3FtGgiODEQo1mbRxRPbOFS30+O1o9aC9Tf4HDrP9ZtG7VcPUt1BSA8
	 yBecdLOCKy+sC5LrEUXTS/MlP5TGiZ9KZat0tE4rSyG6HML9dCPtPPfdW/vrkpDn2sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872539;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=XPG1825whBszr4cQH8cGhzHc0ACpPpLmzdOpoik/WGo=;
	b=ODdYmrRs5DCdXQ2BbZaGiL0dg9i/emNSuBz1cY/tRT/5Ba1W2pTfqO+YikdyVvwPjY4a
	 YTS33X3d9goKA++ab2P8zqfnq0SPXmYkP012EBO/pwhha8iklpaXQ9LVJ4YZdUKHlerwU
	 zfVmDza1e/p498TwWwNKlUtNEop3A77Lke6n5PCUkYD9hZxg3PBcqE6JjFjzQKqtwgegb
	 6v9MpIf2BJpFOn+bmFE++8oKnP9PeAdeXFuGDxY42i2fri9AwUDJATYOmgDBg+d44eURX
	 pbyHnTwYeSLm4cyImc7BzB362dRqLbJIv/Z9W1EzfzP1Zc2kXYAAF/FonhqW6KXDPSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=lnIYd4Z6;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5398A606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 03:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5398A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=lnIYd4Z6
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA3FXmH43284609, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796872533; bh=XPG1825whBszr4cQH8cGhzHc0ACpPpLmzdOpoik/WGo=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=lnIYd4Z6h1nh0rgL3HSArNAafjalouRhyiRM8zLInFqI4Vsv9bSDVxPChasEDq1Ot
	 CFDCklR1We1Nmn52uCqUEJ2bYyrcUZ0fhdOKLoXzEHb8myC2bkKSly0O3suQatV6NA
	 /OMZ91AfLJSafyC5ZsDw8D4qdxoAu691jaBao5Jt/N5e2lHshEeBp0QguEruurhXVy
	 CiCZMiCK9T2U0aKrhy/wRa9dng82eGgAzCRvo7rlzZMts1LyTWOBSif/Hy+LOoUYPV
	 8gQJcHB9LBWI41SK/DQ/0toNryi/9/Dvy7kxzWJ0k2Bq6lFkSYXhE4YiSrqmXGkUe0
	 /Rmac/AiP7T9A==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA3FXmH43284609
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 11:15:33 +0800
Received: from RTKEXHMBS03.realtek.com.tw (10.21.1.53) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 11:15:01 +0800
Received: from RTKEXHMBS03.realtek.com.tw ([fe80::1920:edfe:5bbf:bb01]) by
 RTKEXHMBS03.realtek.com.tw ([fe80::1920:edfe:5bbf:bb01%9]) with mapi id
 15.02.2562.056; Thu, 10 Dec 2026 11:15:01 +0800
From: Zong-Zhe Yang <kevin_yang@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>, Ping-Ke Shih
	<pkshih@realtek.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next v4 2/3] wifi: rtw89: share HE and EHT
 capabilities with P2P interfaces
Thread-Topic: [PATCH rtw-next v4 2/3] wifi: rtw89: share HE and EHT
 capabilities with P2P interfaces
Thread-Index: AQHdh/Hv356wELN2cE6+7bMvWDRp6LdVmTAQ
Date: Thu, 10 Dec 2026 03:14:59 +0000
Message-ID: <e19591c932e04ce4bc1c534c28189024@realtek.com>
References: <20261209152812.61713-1-pepe.schlehofer@gmail.com>
 <20261209152812.61713-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261209152812.61713-3-pepe.schlehofer@gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Josef Schlehofer <pepe.schlehofer@gmail.com> wrote:
>=20
> rtw89 registers its HE and EHT capabilities for station and AP
> interfaces only, so mac80211 finds none for a P2P client or a P2P GO.
> A station that joins a P2P GO is then handled as a station without HE.
> A GO on 5 GHz sent to an HE phone at HT rates.
>=20
> Let a P2P client use the station capabilities and a P2P GO the AP
> capabilities.
>=20
> Suggested-by: Zong-Zhe Yang <kevin_yang@realtek.com>
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> ---
>  drivers/net/wireless/realtek/rtw89/core.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/wireless/realtek/rtw89/core.c
> b/drivers/net/wireless/realtek/rtw89/core.c
> index 2ea4dec5e9e..edd350b8a21 100644
> --- a/drivers/net/wireless/realtek/rtw89/core.c
> +++ b/drivers/net/wireless/realtek/rtw89/core.c
> @@ -6461,9 +6461,16 @@ static int rtw89_init_he_eht_cap(struct rtw89_dev
> *rtwdev,
>                 return -ENOMEM;
>=20
>         for (iftype =3D 0; iftype < NUM_NL80211_IFTYPES; iftype++) {
> +               u16 types_mask;
> +
>                 switch (iftype) {
>                 case NL80211_IFTYPE_STATION:
> +                       types_mask =3D BIT(NL80211_IFTYPE_STATION) |
> +
> BIT(NL80211_IFTYPE_P2P_CLIENT);
> +                       break;
>                 case NL80211_IFTYPE_AP:
> +                       types_mask =3D BIT(NL80211_IFTYPE_AP) |
> +                                    BIT(NL80211_IFTYPE_P2P_GO);
>                         break;
>                 default:
>                         continue;
> @@ -6474,7 +6481,7 @@ static int rtw89_init_he_eht_cap(struct rtw89_dev
> *rtwdev,
>                         break;
>                 }
>=20
> -               iftype_data[idx].types_mask =3D BIT(iftype);
> +               iftype_data[idx].types_mask =3D types_mask;
>=20
>                 rtw89_init_he_cap(rtwdev, band, iftype,
> &iftype_data[idx]);
>                 rtw89_init_eht_cap(rtwdev, band, iftype,
> &iftype_data[idx]);
> --
> 2.54.0 (Apple Git-157)

Looks good to me.
