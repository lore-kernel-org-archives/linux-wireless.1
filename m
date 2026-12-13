Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129547;
	b=UPXnVHbifLZJGKZ4yejJISKpR9QYPUFTTF9Ym6I7h8m512TDUtaz7eKAg9xBvw4UGRuI
	 EVBNqQvOcPrI6Slulz6unp9CbJ0dbz5xdVLCG0Z4oO7YLBV59I1M2et/I4f2SCEkNt6im
	 j7ICJkVgfHkNqL1awrehJnP1e2Vu1lvHtOGhntBgUzlmQeH7PrJJUKEEdXnOu7KwF/qrF
	 Xp4UL6vKKGF6lvJkg+vT7ZGn2NsGBwyACv+u89uJxf/6o3jsSoxYQ8YNIwCuSKeFgCjsQ
	 aS4wmWnP04bd0xqWuJv9PzsInmOGxS9mptZ8TqEDrlvNzI3zFuAwWILedM3d5MtIaGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129547;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=FCPD/JUNyEoGfuCulyjDb6kxv1qtWLIZTjgzOHXGx7o=;
	b=gvRAonPGDBO19sm1ZhGh3Ln/NrLeLCYTo4MiVbuuj8qcEAhWCkn+qJHrbAmD44PpZa4Y
	 23rg2EcRZEYTEtC8gHDF0aIiCgaybHHtepLOIj+gBiIgeBpgSIbLqW5h6DLIjQpRnSU7s
	 97M42pnlfo1AAmbheEgFGkQR8zK9cuCLG7WDRMkrILCsBhz/Ws0xwNTJ3nGpRSEepIptK
	 T6LHEwgC974oIlqwr72mhn/3snZSOOVBUgT74jpmv5WoM7GGMriw2cCtNLCpMx1MTOFKw
	 4fV3eL901nxCRKFBgXFONj9PP6dyn1eX779JeaOK8TTFt1XQOzkO8ZnOz7emeH8WxQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=UB+UGUMI;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D15D606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 02:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D15D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=UB+UGUMI
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD2ccwnF1911826, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797129518; bh=FCPD/JUNyEoGfuCulyjDb6kxv1qtWLIZTjgzOHXGx7o=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=UB+UGUMI4yTm+wlbu/x30/rJD5ho7IFoiMkUPW6fC2zm+mUY0QvQ2t6z4fdYgsHlW
	 BoeumeRKhJix5CopWae8vK65394S2J91OdBypn7rFwnZlEU4gKIj35hepeNWrKpfp3
	 ZCIodY+moYwB1RSybNt6DQlDhhMT1Yy/SuBoNBd7ivZNmNj+6FjBX5K4mA8+DFhvgp
	 Eq7d4GLNpaGVPwYjXnl+wHq4mhVTtVVgBDHqHXi/NkhqXu/dWhpAYob4ccLtVHuPuK
	 bX8n0mF3U0Pbcm08fsbDJDJZmSiVFJZkxbV+++632sA7ZAdYK8Zj2UyglVbj8ajXgN
	 EyEyM5ZSqCFrw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD2ccwnF1911826
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 10:38:38 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:38:38 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 10:38:38 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v5 2/9] wifi: rtl8xxxu: pass the station to the
 rate and TX descriptor hooks
Thread-Topic: [PATCH rtw-next v5 2/9] wifi: rtl8xxxu: pass the station to the
 rate and TX descriptor hooks
Thread-Index: AQHdiME9keSobzoprUefL2AyRwVp5rdaQ2qg
Date: Sun, 13 Dec 2026 02:38:38 +0000
Message-ID: <19045560fc2a4f39a17140fab15abbfa@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
 <20261210161214.3325378-3-mehmet.fide@gmail.com>
In-Reply-To: <20261210161214.3325378-3-mehmet.fide@gmail.com>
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
> @@ -1779,7 +1779,7 @@ static void rtl8188e_arfb_refresh(struct rtl8xxxu_r=
a_info *ra)
>  static void
>  rtl8188e_update_rate_mask(struct rtl8xxxu_priv *priv,
>                           u32 ramask, u8 rateid, int sgi, int txbw_40mhz,
> -                         u8 macid)
> +                         struct ieee80211_sta *sta)

Prefer putting sta context ahead as second argument.=20

>  {
>         struct rtl8xxxu_ra_info *ra =3D &priv->ra_info;
>=20
> @@ -1790,7 +1790,8 @@ rtl8188e_update_rate_mask(struct rtl8xxxu_priv *pri=
v,
>         rtl8188e_arfb_refresh(ra);
>  }
>=20

[...]

> @@ -4544,7 +4544,7 @@ static void rtl8xxxu_sw_scan_complete(struct ieee80=
211_hw *hw,
>=20
>  void rtl8xxxu_update_rate_mask(struct rtl8xxxu_priv *priv,
>                                u32 ramask, u8 rateid, int sgi, int txbw_4=
0mhz,
> -                              u8 macid)
> +                              struct ieee80211_sta *sta)

ditto.

>  {
>         struct h2c_cmd h2c;
>=20
> @@ -4564,9 +4564,10 @@ void rtl8xxxu_update_rate_mask(struct rtl8xxxu_pri=
v *priv,
>  }
>=20
>  void rtl8xxxu_gen2_update_rate_mask(struct rtl8xxxu_priv *priv,
> -                                   u32 ramask, u8 rateid, int sgi, int t=
xbw_40mhz,
> -                                   u8 macid)
> +                                   u32 ramask, u8 rateid, int sgi,
> +                                   int txbw_40mhz, struct ieee80211_sta =
*sta)

ditto.

>  {
> +       u8 macid =3D rtl8xxxu_get_macid(priv, sta);
>         struct h2c_cmd h2c;
>         u8 bw;
>=20

[...]

> @@ -4892,7 +4897,7 @@ rtl8xxxu_bss_info_changed(struct ieee80211_hw *hw, =
struct ieee80211_vif *vif,
>         struct rtl8xxxu_sta_info *sta_info;
>         struct ieee80211_sta *sta;
>         struct rtl8xxxu_ra_report *rarpt;
> -       u8 val8, macid;
> +       u8 val8;
>         u32 val32;

Reverse X'mas tree when you churn it.

>=20
>         rarpt =3D &priv->ra_report;

[...]

> @@ -5383,7 +5387,7 @@ rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, st=
ruct ieee80211_hdr *hdr,
>                         struct ieee80211_tx_info *tx_info,
>                         struct rtl8xxxu_txdesc32 *tx_desc, bool sgi,
>                         bool short_preamble, bool ampdu_enable, u32 rts_r=
ate,
> -                       u8 macid)
> +                       u8 macid, struct ieee80211_sta *sta)
>  {
>         struct rtl8xxxu_priv *priv =3D hw->priv;
>         struct device *dev =3D &priv->udev->dev;
> @@ -5477,7 +5481,7 @@ rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, st=
ruct ieee80211_hdr *hdr,
>                         struct ieee80211_tx_info *tx_info,
>                         struct rtl8xxxu_txdesc32 *tx_desc32, bool sgi,
>                         bool short_preamble, bool ampdu_enable, u32 rts_r=
ate,
> -                       u8 macid)
> +                       u8 macid, struct ieee80211_sta *sta)

Move sta context to second argument.

>  {
>         struct rtl8xxxu_priv *priv =3D hw->priv;
>         struct device *dev =3D &priv->udev->dev;



