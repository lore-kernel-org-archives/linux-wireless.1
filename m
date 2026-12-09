Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779695;
	b=DTsgiet/seECSHBhR3rnZxVX2n6LhnL7GAVmz6WXOYSLuzzqTxks7I7Fup+jfHQ+PeL9
	 5K4r4eOigryGfMURTu5bdvNWTQyM8vIkkbho09obUNQ4DkDXKg4sLNy22OHFL06sXdYBs
	 SO6WrVF9OydXQE4TRRFLqAiC6EBJaGCuHwY/slzAi0kYoz4bKmAXqLKFbyODeKD5VgkzI
	 YqtiSkAz/Z/p9ITqtxYLXuM7wXNBF72PDwtAT/oWsa3sesm5koYB+mZ7EpSVN8Ks/WZCo
	 uCdIKi6tWhhv5NJXzlixTmEyMb/uhHMMH1sdrHa9CSYuY9XNno5ck3pFiDHZqLEVsCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779695;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GD0o/McikEN5FGqW+fkwI0jotP8SBbYNyRa2qQPHQNE=;
	b=P4P8EyFUa8NyO8Y0OZmS4mJMhbSiQ+bxvTU2mD1gB7K7nxnzXIq2mt1nIrhDLGcK+ZvY
	 MkuKUOuqUOf8hD9ADIgUz43MRYmka4VyDTW3BT+2lCTfT8o7ZLasz8gCbRHPwITFdv1m6
	 v51fllNj/oE27GiJXuruIkjbablg0a8k7Wi97vHI+RrPo9m1L/aiNcJLCAjjoBhW4hKiW
	 a5vSpUVewFhJMEIYQrwQkJvoP/ClabG9qcXjAZqo+8Kkcwg22gXuAkHNaO5kCeF9MZ2uO
	 mjcgfPxL82EVxyWguE7HfzawZymzSRh3W2AbgWXisljJwKiy2iApdZots2/6IuUHBMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Rng9goyI;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7379D606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 01:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7379D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Rng9goyI
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B91RkgL62365858, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796779666; bh=GD0o/McikEN5FGqW+fkwI0jotP8SBbYNyRa2qQPHQNE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Rng9goyI3Q2VJa1SYQY8v5ET1s7Hx/k4MqhW++mlcJ3fEXdCDVd6ijKnJAXq4VLX3
	 CnvqG1nIZwGPcW7qSK6++rJJlKniP25lBZ5Yv8INTefFcIuUpWSsP9q45cLb8MqzJX
	 o7JZqv2bYlAUcSs+5BKebukQPXShE9npMDgurztJQiiGh+B/mO5A88f6PqCz0PRcG4
	 JZ0aIt6oxBTy01uQvlJR/bt8c1fDWgtGlb+mkFW6ZB/wEevfd20a0UtdYlHvsgfeye
	 +R4aKN+UQZgoH/IxJLkUgi1tlkm5VRAOB7HBLyOO4/XWFLxNEDEfWub/roBAVDnDY7
	 E795mT4K7AsqQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B91RkgL62365858
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 09:27:46 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 09:27:46 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 09:27:46 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v2 2/2] wifi: rtl8xxxu: append the FCS to
 received frames
Thread-Topic: [PATCH rtw-next v2 2/2] wifi: rtl8xxxu: append the FCS to
 received frames
Thread-Index: AQHdgkwDj4fqtTUljE+6xm1QNs/cQ7dMNc6w//+wqQCABrYrAIABV0HAgAAAVrA=
Date: Wed, 9 Dec 2026 01:27:46 +0000
Message-ID: <bfb2b51f45e44f1da5ae0dd74643eff5@realtek.com>
References: <20261202105800.2584278-1-mehmet.fide@gmail.com>
 <20261202105800.2584278-3-mehmet.fide@gmail.com>
 <4788c46f2ab44f57b52275ddd06c4d83@realtek.com>
 <20261204062750.3882079-1-mehmet.fide@gmail.com>
 <20261208125724.1559200-1-mehmet.fide@gmail.com>
 <0393897dc1804154a7239fdd24e0005c@realtek.com>
In-Reply-To: <0393897dc1804154a7239fdd24e0005c@realtek.com>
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

Ping-Ke Shih <pkshih@realtek.com> wrote:
> Mehmet Fide <mehmet.fide@gmail.com> wrote:
> > Hi Ping-Ke,
> >
> > Tested on an RTL8192EU (TL-WN823N, 2357:0109) and an RTL8723BU
> > (EW-7611ULB, 7392:a611), rtw-next with 1/2, with and without this patch=
:
> >
> > - monitor: with the patch all 600 frames per chip carry a correct FCS,
> >   without it none carries one
> > - station, WPA2, 190 connects (8723BU), 30 (8192EU): no ARP frame
> >   shorter than 42 bytes either way. The 8723BU loses one ping in 5
> >   connects with the patch and 1 without; in each the AP's retries of
> >   that frame were never acknowledged on the air
> > - AP, WPA2, one client: ping 200/200 and TCP throughput the same with
> >   and without the patch
> > - no warnings with lockdep and kmemleak on
>=20
> Thanks for the testing.
>=20
> ---
> pw-bot: new

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>




