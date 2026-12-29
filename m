Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511294;
	b=Miz4YxIiMu3TBmaKI1iF5veMJLzz3Sfiz+zpvSmEzwZ7D/faNPfqFWZNoFlE5z3EeH4G
	 3YwnlUYGrlA0iGsGH7h13PLmNax+b8ohFYQ6jrcqn2Do4IZvHiqVhYGpNF616IBxLWUA6
	 GU1UeHbWGgORE1mjo9BPtkltiWKgplRydO+XydReVhDeUzJUHyEQ1wj8DsBhOVVK+yDpM
	 HDGkPapg5efco4hWxjn9DlsYRCOJdJ9gsezc6FnGKK/9IZKpuSKLpAi38sExov0wHGahp
	 3GC5cUNzB6xM98x7F+0FYsFXAcPkewRyVDj8ODfz3X5DXEZq0eM2aI9orgIalNPRbbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511294;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=dCJNQXkjV56IiABTY6oHjyJmCV0Bkpob6GiBl4Xsgdc=;
	b=We3SvTOq9tpPpvTUSIXsTOB8XrPTk+nA6mCLIZZYjF4gAxVLnBwfRIiOPuZj3xxhdHy6
	 llQPXIvKfzr+lvicKQw4oU3YoVBsQ3j7fu664mkTVwiV+Yw4bkW07cCEDMLc3rAt4Q17U
	 EbX24hFxtVtVHnSlqXk9P1B6WUhruyBrdFKb86RQQoWggwEg6wrLuvyCKr+jKPTvmpL+k
	 86gjRuiZWuczdnG89aWTR0cN04FdTGQNT42e33Qp6Ox4QTYt4UUkfQ2JizCG+aCJ+xJWz
	 67xJyiC0lbSeY6/Pppyc1+B27C/DCK2MyHNaWig1SUqTZSufiiivYqvADUVYAXVvPxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=pMe6dKO0;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84529606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 02:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84529606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=pMe6dKO0
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT2Ri5hA2916478, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798511264; bh=dCJNQXkjV56IiABTY6oHjyJmCV0Bkpob6GiBl4Xsgdc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=pMe6dKO0dKDMCHgvM9qlIg2j7BV8Q5QEiod8xvZEZaBT6Vnt82NArssXAou7xTn2h
	 p4EpNm5Q+/yxhP4wIQOQbFFQ3aOwNHYg8kE/1O14K/OEcd0yvIxLv/GdUhc+6dTqJM
	 Aj7kdF2YFI94jRaBIYjh0Ob3zFiszY7ZLN+LkndusVzg+1gzy1ev6SnNgpQbxZ0ncV
	 Kv+bDE5uSIuPRy6+OWl3QjZPtS8knj90JTooQAIiCC2VX/QTXk/FtBPlfi0AR1titG
	 J3AVqRCV+fQz2HD4wZr8/tIfit2bgMHE5uCCzFg87Z5DRaGKs0fQLSndLd2FM75VCw
	 tnr+K6AIOIafA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT2Ri5hA2916478
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 10:27:44 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:27:43 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 10:27:43 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v6 8/9] wifi: rtl8xxxu: use the vendor TBTT hold
 time on the 8188e
Thread-Topic: [PATCH rtw-next v6 8/9] wifi: rtl8xxxu: use the vendor TBTT hold
 time on the 8188e
Thread-Index: AQHdjJOjvHO5p0FpwEGrTN8R8Y/ro7dzXb0g
Date: Tue, 29 Dec 2026 02:27:43 +0000
Message-ID: <c5240acc91f842fe98b6fde43e1ab6b9@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-9-mehmet.fide@gmail.com>
In-Reply-To: <20261215125548.2635981-9-mehmet.fide@gmail.com>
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
> @@ -1154,10 +1154,17 @@ static void rtl8xxxu_start_tx_beacon(struct rtl8x=
xxu_priv *priv)
>         val8 |=3D EN_BCNQ_DL >> 16;
>         rtl8xxxu_write8(priv, REG_FWHW_TXQ_CTRL + 2, val8);
>=20
> -       rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0x80);
> -       val8 =3D rtl8xxxu_read8(priv, REG_TBTT_PROHIBIT + 2);
> -       val8 &=3D 0xF0;
> -       rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 2, val8);
> +       if (priv->rtl_chip =3D=3D RTL8188E) {
> +               rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0xff);
> +               val8 =3D rtl8xxxu_read8(priv, REG_TBTT_PROHIBIT + 2);
> +               val8 |=3D BIT(0);
> +               rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 2, val8);

rtl8xxxu_write8_set(priv, REG_TBTT_PROHIBIT + 2, BIT(0));

> +       } else {
> +               rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0x80);
> +               val8 =3D rtl8xxxu_read8(priv, REG_TBTT_PROHIBIT + 2);
> +               val8 &=3D 0xF0;
> +               rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 2, val8);

rtl8xxxu_write8_clr(priv, REG_TBTT_PROHIBIT + 2, 0x0F); // 0x0F =3D ~0xF0

> +       }
>  }
>=20
>=20
> --
> 2.56.0

