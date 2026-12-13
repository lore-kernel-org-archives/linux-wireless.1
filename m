Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131373;
	b=4NERISetJmCeSz0r7JzyMQ2lXDiOApCpPnVHAYLdSfwKRk+QUn76pBXKZUE+w1xz5Pcq
	 xURGQvIS2ZKOisB0kl8EHF6mkvXLAvs7RsmbQbwjY1HzSsq6lsUDcW+Pt8Dj/5frrPjOh
	 1xj48Y5v3WOC6DT1JXzvcKObCA1Suri7f90U/kS8hIbh8SnWD/z+dsY80cfRWlC0fFq5e
	 jvHFBrx216v09q1sfAvVHYNP+50P4u9JfcGXRhvLH1+SaY7TpoAGpfxb7bBTrG8UHxIch
	 dpD7/GA3wGJTdMAX90/I3WX/vObBaXzFdtyEozgDRS/PtoMdMxj1ejrAkRzR/anP5/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131373;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pZvQX6yxbuD4VdfFt/vdhhDZHldPPKpDJjXm/JrdlV4=;
	b=pQ9jHgBzZqKZKZav/kJivD22feVwWuxaLn+4oVg6UCHgDEs8HfhBgkEUW8nJM1w2oGho
	 4O9AVBaIPys4b33fbpuRLChS1+jNJ4TZGr6QQO/kakeljoZDzk1GRfBbbguy5UBzoLGKe
	 sED7X0GC+I5bWwU6CUvYsXQF+PJMOx2pU9ryrT0WYaSj77z+/1rWRy26emsicQfNyweVD
	 gPDwCMMDEdiMm8RabqbyZwyFSQA1hxhkFo6i/P0pmUNp9x7LFLMt8gV2l0wtEnF9ViOo0
	 c0vf/s/0OaoHDgA3Ylub9H+ATDWD1KNe7iCGgeIrQaNacwHnwiqouxsL/ctrRhW7E4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nhnDqYvp;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB2E606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nhnDqYvp
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD3952701920935, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797131345; bh=pZvQX6yxbuD4VdfFt/vdhhDZHldPPKpDJjXm/JrdlV4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=nhnDqYvpb7iS3CmBgMwIlJKWtXUnNtcdnurcCi6akpfzdobaV7+SJJt4Jkb7uQb2T
	 ydK9PskhsAD+PRHPJpri0lXfM5APAGKef9ieG3ITiH5XfGgP7bh30v6eGVoI9GpIVu
	 iY74bE0ShqcF9+grGvjb0UUZ6inI3imNZnk3Dkf9fzkqrzyupnXR6lJHgCuiFldp38
	 sbfPmvZDgxRycUEuSY6pT6J/ofYImObUJcf5eAp6wT8nZAUTvRimIJT8jrFdD67Q+q
	 KWV6sVZ4+9IPNWh1XI5Vav/jdHtTbvVYps9gRbB4YQrmt7IbJwa5aWpftMfVoQkt2G
	 +SUqnOUKrFiug==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD3952701920935
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 11:09:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 11:09:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 11:09:05 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v5 6/9] wifi: rtl8xxxu: warn about an invalid
 8188e TX report only in station mode
Thread-Topic: [PATCH rtw-next v5 6/9] wifi: rtl8xxxu: warn about an invalid
 8188e TX report only in station mode
Thread-Index: AQHdiMFAX+YnY6P1sUu/eJKQ3mU/3rdaTHEQ
Date: Sun, 13 Dec 2026 03:09:05 +0000
Message-ID: <3ee0e78ba92e488a9a523f9bde7d2ab7@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
 <20261210161214.3325378-7-mehmet.fide@gmail.com>
In-Reply-To: <20261210161214.3325378-7-mehmet.fide@gmail.com>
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
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>=20
> In AP mode mac id 0 is the broadcast and multicast mac id, and a TX
> report has no valid item for it whenever no such frame was sent in the
> report period. rtl8188e_handle_ra_tx_report2() then warns about it
> about once a second.
>=20
> Warn about the invalid item 0 only in station mode, where mac id 0 is
> the AP.
>=20
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>

> @@ -1740,11 +1740,14 @@ void rtl8188e_handle_ra_tx_report2(struct rtl8xxx=
u_priv *priv, struct sk_buff
> *s
>                 .macid_valid =3D ((u64)_rx_desc[5] << 32) | _rx_desc[4],
>                 .min_rpt_time =3D 0x927c,
>         };
> +       bool sta_mode;
>=20
>         dev_dbg(dev, "%s: len: %d items: %d\n", __func__, tx_rpt_len,
>                 tx_rpt.items);
>=20
> -       if (tx_rpt.items && !(tx_rpt.macid_valid & BIT(0)))
> +       sta_mode =3D !priv->vifs[0] ||
> +                  priv->vifs[0]->type =3D=3D NL80211_IFTYPE_STATION;
> +       if (sta_mode && tx_rpt.items && !(tx_rpt.macid_valid & BIT(0)))
>                 dev_warn(dev, "%s: TX report item 0 not valid\n", __func_=
_);

Will it happen frequently? Will it cause device unusable if it happens?
I'm thinking is dev_dbg() more suitable?

>=20
>         ieee80211_iterate_stations_atomic(priv->hw,
> --
> 2.56.0

