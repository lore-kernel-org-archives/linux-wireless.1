Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524290;
	b=Wu7zj5/AvHKGjRwjCGvOio8dJl6hws01ahuwlPW5VebEMSizl0Yw1cPJOPCDNevnBHia
	 RloMTTyothdoVTilybrukrduO7sybHXueIz+4762mfSwmwZjcPmwVXHzrq2AVhsemTJsI
	 EQRP36T/71K3KBhzY+6egoGLqzEhuCp8T3kD78psl6P96q+a4BRudo9Ma1/I1nJDgqxGv
	 gdHUkdul5u8p8hPrgFuZ17Un+HbKlaHuMDqpJXaKAROPMvZFrgy+nPHxEipUg1qy2ch68
	 M7cXhfhlF71wnqGChU4B3k7aQ9GdZqMhEWjjwWBtiUyx6fy8jEUdeb0dzz+0E+8wYXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524290;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=MZv7uRxMyVlLkavbeq8/3vi153w5eSpoAMUh1rpA4NM=;
	b=MG0iL5a5+ZmU0nn52Kwr3A1DL1cC04VsjIzlYJoflnDmQvvGosnrJbQ1q1R1+dMLfGSe
	 eZ8CpV4kgRh5gJa+ODyxWmLILI9szDGD8oNB6ghlScfSufnzQ6y3ryGfOzXUfikMnSJjM
	 iGvjpLiBWqpwbH3rKQTzQCuBDA4pd715m0r3Mi8YJHIGVyz/3FaLUHClzKLW5qXw0axMQ
	 EaS9LS8CifHBEiSh7VihF2rxeLl+mcHkcsl6xVuOjc4TQv9xYfn95zczdTCle070Rztab
	 0Q5BQRj1Yi4+Dg11pVRkEk7xlnQlo4O8iiBhI0TxZduEME5iwtPcaP0+13cAtKJP9uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Z9ivaxlb;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2952A606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 06:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2952A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Z9ivaxlb
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT64HapC3039089, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798524257; bh=MZv7uRxMyVlLkavbeq8/3vi153w5eSpoAMUh1rpA4NM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Z9ivaxlb089PrW3HyY8zpmaiNis/jYKjZY2ARRNpm6EjQ0Ev3qlA0vWx+X7/6Mnxi
	 CkTLzWlt//fJ1T8G+JfejYpkBZvY4bX7IrCtJkwD7Mb0iRhpbc3dHgOxCgHCqCaxVr
	 cYqzFVAQFfaCFHtnVWddZ06UrmFB3apZogBN3yzDKzf1BAtZlvIamWGbVkkN3eHQ0Q
	 0e266D6TZzccLHZbOBLMkes7lXLY67FwbBKT5c1Qjj72pMqjJNObEgnDglbTa9UJBC
	 IEqmTubNe882kDbQ9anNJKrOzHGj3Pcd6u37GMvNje8mgkX5bEJlXx0CsGhiKhbGgP
	 dFeP/GQ86r8Dg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT64HapC3039089
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 14:04:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 14:04:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 14:04:18 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v6 3/9] wifi: rtl8xxxu: handle rate control per
 station for 8188e
Thread-Topic: [PATCH rtw-next v6 3/9] wifi: rtl8xxxu: handle rate control per
 station for 8188e
Thread-Index: AQHdjJOgb7cPSc7DuUKSAWGoDQ42f7dzWX/w//+5dgCAAIhbcA==
Date: Tue, 29 Dec 2026 06:04:17 +0000
Message-ID: <eef769182dce4e828cf9ab630e20792a@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-4-mehmet.fide@gmail.com>
 <1fa2210697c246a4ac1ee0f16b235b18@realtek.com>
 <20261229055453.3496407-1-mehmet.fide@gmail.com>
In-Reply-To: <20261229055453.3496407-1-mehmet.fide@gmail.com>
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
> Hi Ping-Ke,
>=20
> > _rx_desc[4] and _rx_desc [5] should be __le32, not u32.
>=20
> rtl8xxxu_parse_rxdesc16() converts the words of the RX descriptor to
> CPU order in place before it queues the report, so they are u32 here.
> The expression is the existing one.

Got it. I misread `struct rtl8xxxu_rxdesc16` which is just to define
reverse bit order because of C language convention.=20

Ping-Ke


