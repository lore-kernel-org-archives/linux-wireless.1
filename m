Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104513;
	b=LjMVzlymxKfuNBWi6sCDFCF3+BUzD1KDvEB+/Bolm2uv9VaJWYRaDlvmWJSYAJnLsMON
	 1Grnm4OKpZ/RunooZIBfYJcrZAm6mQp9plkGUZOQpmY/UzCpdSneZDUNrMCsY8wDSnOGU
	 cW4o2A/uBHlCH1qLqruagfVvkclUyBSTTeC8xuGK8mycXAVux9zf2AbgN6Rb7EnbiB/b5
	 LFkjjYejbc2twulTq2FqtItoWCMQajPRkq3UGIusCYeNM49AQqjs05DScVSce2vk78Da0
	 ddqLsJBYDFvta5pyMiRpH1iInOhbeNRmE9+LJ8xZ+oaWXaYuQ64FN3pJaOHCCGk9pWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104513;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vHjQo96RhCE62axkuGmlm17bX5yM0LT70N4tq6dqVzY=;
	b=3v9y3t16TaMqc1Fm3Q9blIA7ujXbQvkW3Q2oa8ntsNinjwvYXZIsbSNLWwaw1G2meuuO
	 HqAbE8QTMqbAZCjKXud9uTj++lHqL1AAmxTmbNWkRga13mTiKEc6ZrsX/Pylpuae3Soig
	 8OujVLwrN39B1XLOp6Kuln1Nqkczj1O8CEKN4cHbGpHV22F45BnxaJ8FvW9YpUNUmgD0U
	 QUgxtiIlGBo58tVsRBEZCo+n53RnKqdAdgkXDgVNlJw4yEUBALW5HfWCLcG+Ys1Phkyzq
	 Xd1BuJRVtI4GqfiFYGeBElSbQMWtkp+FCQu/xnpU8BxQVBxGk96CD6F3cDzPkAgXUGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=DhpnrQVx;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE6F606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 09:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=DhpnrQVx
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BO9RIFJ03287377, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798104438; bh=vHjQo96RhCE62axkuGmlm17bX5yM0LT70N4tq6dqVzY=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=DhpnrQVxtUhz6KHMmhZH374S3g9wsMOYmtqinGLkAYetFKGhPKQk8ODzV3PuT8ur9
	 zovLHUingSoSS3R4qQNhYTlss/nVnR26SooqpT1TpUzZ/xyu5RkyLW2Ba18DiDCCc2
	 AZyTfLLKSqiz9rXB+HAwf7k5kXeOd15ZObnr/T5/pcWn23bsH+PARN0TzvwQIJjufi
	 idSxlnxF6vEwp9tuyoK+3pi9IfLd2f7rMn4p0wSi8PjC3ztjnWa2zi8KKfXDeDjNdZ
	 ycnjTP5q5ujOacsz5iyh4xTp31Zht49nqmlZfTtwt3AsOVeRWh9y5/3KKAa6S9cxe8
	 3w2o10kXPvUVg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BO9RIFJ03287377
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 24 Dec 2026 17:27:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 17:27:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 24 Dec 2026 17:27:18 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Martin <martin@rfdeck.de>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak
	<luka.gejak@linux.dev>, noliox <noliox@proton.me>, Sascha Hauer
	<s.hauer@pengutronix.de>, Hans Ulli Kroll <linux@ulli-kroll.de>, Kalle Valo
	<kvalo@kernel.org>
Subject: RE: [PATCH rtw-next v2] wifi: rtw88: usb: do not return stale data
 from a failed register read
Thread-Topic: [PATCH rtw-next v2] wifi: rtw88: usb: do not return stale data
 from a failed register read
Thread-Index: AQHdk4c6huM0sApin0OCaVIVUqwUDLdr6bdA
Date: Thu, 24 Dec 2026 09:27:18 +0000
Message-ID: <5d58d7352e5848219d486cb2a88fb540@realtek.com>
References: <20261224091324.458531-1-martin@rfdeck.de>
In-Reply-To: <20261224091324.458531-1-martin@rfdeck.de>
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


Martin <martin@rfdeck.de> wrote:
> --- a/drivers/net/wireless/realtek/rtw88/rtw8821c.c
> +++ b/drivers/net/wireless/realtek/rtw88/rtw8821c.c
> @@ -1217,6 +1217,9 @@ static void rtw8821c_led_set(struct led_classdev *l=
ed,
>         u32 ledcfg;
>=20
>         ledcfg =3D rtw_read32(rtwdev, REG_LED_CFG);
> +       if (ledcfg =3D=3D RTW_READ_FAILED)

How can you ensure this value is always invalid?

If it is wrong sometime, will WiFi become unusable without this check?
Or just LED display unexpected?=20

> +               return;
> +
>         u32p_replace_bits(&ledcfg, BIT_LED_MODE_SW_CTRL, BIT_LED2_CM);
>         ledcfg &=3D ~BIT_GPIO13_14_WL_CTRL_EN;
>=20


