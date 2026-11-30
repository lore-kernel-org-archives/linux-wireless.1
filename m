Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011389;
	b=xEa/lxdGf4QzAH5rjMBxMQBDOnlctZsdGZV+c76M2H95W/TC3hE5uEvWucRIT0pka1y4
	 jDPhYlc3m7bVGRtql9dpmy94XbAc+TQDqKlogwh0pQaTQ9M5dv3zI4mJ+FtvQEBfIaZRp
	 ONRNTfYrnPJmFzmhJTgsghnwznzwT5LllnyStlth04kGUQkMWR6dEuNGU4xPmE0ulkbg3
	 VtTnaM2cH72YtK1kqL76FEVbbIGMde7TWXikohX2EX3Fqc+BbDqSRGXGqM12tDZVx5JgH
	 Rhc/DDZdwtcu0tJ+spfRnVgUU6yh82a4wNBPIkFI+YyobZtri2Ll7HxCD2BpFC6f6ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011389;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/jg7jn1lmLbZSPXF4JWbKhkGr+/tYyjiNcBVxudre/o=;
	b=nYtcTKMK2d65TIhp+XFfauTO5DVimib+2BpY7D+O1nzJ5TudyQjiUJJlVV1wg2tEG1xs
	 NUW3zneq5E1GKRbMrGvlsCfvu1BYYjE+IkMMq37uVu6LlR15lc6RkDr9oVXMuGtD6Tl6t
	 IFHzwi6xVc32WebsqODCesCPCpnqbnR2mWxmfRP5Hs6lyOZABp97NJsTMoV5rGWSqlEJD
	 wThmPeXA/m0Y/l0nTai1u0/xVbhtcYiB99uPIUxca3uRXRoFif9txD/SkXw+MGp76TOMx
	 H8Uw+be0RT6PZ2ixYbdQxVC81iBQZBV02HWpvQNh64oHlizxlpcanFLe0JqeE/UPKnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=pSYC1eFl;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE62606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 04:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE62606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=pSYC1eFl
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU433pjC3036868, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796011383; bh=/jg7jn1lmLbZSPXF4JWbKhkGr+/tYyjiNcBVxudre/o=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=pSYC1eFlHY3qJksnePh+h0o97jfr920rNlej50Bu+QO7Q1q71qNl4QfGYbR4c3Xb2
	 9ex9pyNvgxDElrxWAw3VZJtdi1GxdDx4ppMAVHkonyrCJ6yo/bALlEaMwFQMjtrslq
	 y5Mt5593u+R3bVrrXiykoyaFcjd0mWkJ3pGH+mI0pIQiBGbmQ3q+eSKgUqQ1ueBkZe
	 ZGIBsiyhkRFoHWNIM0/oVXwvLQ3yVtb6jtscyDdDGlXh1vQY3PANiwg2jHOxT1JT4v
	 drbp2Wc0YI3zzoK+mJfN/c4cfM0tkFJILbUulXmhtQyIFLTL4gGdDGQCPVFGgu2l0c
	 0DsWLRTBqkm0w==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU433pjC3036868
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 12:03:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 12:03:04 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 12:03:04 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw89: regd: avoid freeing devm-allocated
 6 GHz band
Thread-Topic: [PATCH rtw-next] wifi: rtw89: regd: avoid freeing devm-allocated
 6 GHz band
Thread-Index: AQHdf93jcXplLni7L0KWVgSxRwLkG7dF/1Sg
Date: Mon, 30 Nov 2026 04:03:04 +0000
Message-ID: <eca612db16f74dbb8298f43b2bacc6f4@realtek.com>
References: <20261129084438.57812-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261129084438.57812-1-pepe.schlehofer@gmail.com>
Accept-Language: en-US, zh-TW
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
> When ACPI disallows 6 GHz, rtw89_regd_setup_6ghz() frees the band and
> its iftype data with kfree(), even though both are devm-allocated.
> Devres then frees them again during device teardown.
>=20
> Only clear the wiphy band pointer and leave the allocations to devres.
>=20
> Fixes: 145df52a8671 ("wifi: rtw89: Convert rtw89_core_set_supported_band =
to use devm_*")
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>


> @@ -635,13 +634,7 @@ static void rtw89_regd_setup_6ghz(struct rtw89_dev *=
rtwdev, struct wiphy *wiphy)
>                 return;
>         }
>=20
> -       sband =3D wiphy->bands[NL80211_BAND_6GHZ];
> -       if (!sband)
> -               return;
> -

nit: I'd like a comment here to be clear that bands allocated by devm.=20

>         wiphy->bands[NL80211_BAND_6GHZ] =3D NULL;
> -       kfree((__force void *)sband->iftype_data);
> -       kfree(sband);
>  }
>=20
>  #define RTW89_DEF_REGD_STR(regd) \
> --
> 2.54.0 (Apple Git-157)

