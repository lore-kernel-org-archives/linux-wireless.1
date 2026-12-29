Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510914;
	b=fZ9G+JTjExVseM/Wezj8cq3HH1QGOiRdR7HOEl6Vxxkzs0LVCxG/CFoKLwzvvYS2mRmZ
	 XVfCvy7ro4Gz5ShLZJMg+hDPmj5/vVYJilAjFE7UEDzxw9DVpLeeydrKLQ/6zjNbhPDtH
	 3dKG69DZ6IeVk1xrViaMaiksgpfEoA50aFMRyqojN1MkFu3zHLMM0q8JEuWCTwdCR9rFx
	 O+7WVbVf+3KosbKlSaU5UfuNp97GBcuy4V3MSgrmjxPmM3Svsni+44W5tRJV1CjMBQcq+
	 MONuqOXEQF1IT9S0gmR0rmCWFt/ZXeuwWLxtMFSEsxDGJWfs/DrsST+IGEYoybCsmyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510914;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7SOQcZzl6M7MRmhxxGzoGqWiFOHgEAazP996Z3aOd4A=;
	b=k+yRQUCaQ5NM44zWaiKwfDUAKR8LNL3J1uWSX9waFQl2KmNhjCTXVDYoHkpeWzS06kaU
	 2+vXBIQ2MPT3TSQw4nvg3i3KsWS9s3kRkP+lBVyHWfqtvu0AV8R4ZF/nJ4VDXHb8p5RAN
	 vNEWx7y7nqkbrOlp8srJ+xhOSeLHNzf2viiqsyvonfqaOLwOLFmShP9YG7KsTwY/BbJsq
	 IlvXxHYa6+pryGfqjP6UBcGtjgiKiJgs4NhIxqwQYPSx8JfqtlvQr/9Zu7C8cf+gLnfII
	 eZSYPyx1fbzzMR31WRs9iIngmePchH9awUmfXHZuvooSs4r10bwF3+u9jfqSeXw36ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=NOeEjcb9;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14118606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 02:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14118606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=NOeEjcb9
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT2LPDs82912961, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798510885; bh=7SOQcZzl6M7MRmhxxGzoGqWiFOHgEAazP996Z3aOd4A=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=NOeEjcb9IbEp5OYI5bK1y10HJzHtwlbXf5IIpUnnJHF9vWZYgtCUb2mwq9JPWLAuu
	 3HR4Etugf0j9SgihzA28QGOGZUkaGpK0FyC60Oq9S60KxsL78ayGEp2Go5zP9loIXn
	 1vu91XpPFvLsZpkXEuklFI4CpCH4pWnRlrI+OKs5xyQJk+4gM8x2g1WHqJSeB4AyDE
	 lU8mH4SKnIssfx6XUvZEKgXpOVj+6A1OUWdKh4pED9A/EZVYQlf1U/KftZpex+TnlG
	 UOo/gzPsStQIugg0o3PeFPg1ID5+mhb6Bv1csYVTfunKRaQisLWHFEe8AMsGytiqgj
	 DzIswxcc/zZfA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT2LPDs82912961
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 10:21:25 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:21:25 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 10:21:25 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v6 7/9] wifi: rtl8xxxu: keep the 8188e beacon in
 the queue
Thread-Topic: [PATCH rtw-next v6 7/9] wifi: rtl8xxxu: keep the 8188e beacon in
 the queue
Thread-Index: AQHdjJOjwC0eLFteuk2khzwYnYI7ZLdzXT0w
Date: Tue, 29 Dec 2026 02:21:25 +0000
Message-ID: <6bf10c2afede4c30b6647a1f569cabc2@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-8-mehmet.fide@gmail.com>
In-Reply-To: <20261215125548.2635981-8-mehmet.fide@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="iso-8859-1"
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

Mehmet Fide <mehmet.fide@gmail.com> wrote:
> @@ -7004,6 +7004,12 @@ static int rtl8xxxu_add_interface(struct ieee80211=
_hw *hw,
>                 rtl8xxxu_write16(priv, REG_TSFTR_SYN_OFFSET, 0x7fff); /* =
~32ms */
>                 rtl8xxxu_write8(priv, REG_DUAL_TSF_RST, DUAL_TSF_RESET_TS=
F0);
>=20
> +               if (priv->rtl_chip =3D=3D RTL8188E) {
> +                       val8 =3D rtl8xxxu_read8(priv, REG_MBID_NUM);
> +                       val8 |=3D KEEP_BCNQ_PORT0 | KEEP_BCNQ_PORT1;
> +                       rtl8xxxu_write8(priv, REG_MBID_NUM, val8);

rtl8xxxu_write8_set(priv, REG_MBID_NUM, KEEP_BCNQ_PORT0 | KEEP_BCNQ_PORT1);

> +               }
> +
>                 /* enable BCN0 function */
>                 rtl8xxxu_write8(priv, REG_BEACON_CTRL,
>                                 BEACON_DISABLE_TSF_UPDATE |

