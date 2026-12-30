Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595543;
	b=OMYaT3YJ6qrLlkHyglmdQYw3wOaqZYhP4OYfckQE55ZnpdF1xUG1KfAoatdqCSu5/kaj
	 BaR991kfUUZyprcTYv+h0dTIi3YuddSl6+U620ABu8mFz9NrJ1I46hXM52v/TB8gVU2G6
	 WCSZGy5MBDP/pxxL7rtDNM8rXL7At2xBlsTGKVMXpHRKD+gYibQE/eTAm5+GxR+eV75YA
	 Uus43yy3da4vdceriZybEOyXV/LyvBjQ6yG3T7Odh1KcWK1ctit7kfzVNvYoFLfN3k6hH
	 Sp6tdNRGfApSZWjrjEAX3JMYkq0ii0cpGLksdpelzEW6ylh2n9gTvdr8M26I23NWSJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595543;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jDUIGrDIyzjNTf04RpvCsWLOb3lMiPZkjoaKkzJUh/w=;
	b=s0r95vcMLvNwHTWLPIpu25kP1Rgge9lQTx/NSTK+VTK7UEIej+khNcAl2wdVUuahexLh
	 bEqR5PcWxyWmSjCnw1UHBidcUAxaTuQdNrwKL7GSjkpYbe+9HQLIo4WOCgEdgC73x0wwj
	 xplUrnWGSapLNKXGiOoxQnckqI7dJLqHRM+bqJXyTSGnWj88g0sec2K2KCCQNxdQpI6Tm
	 SVtouH7PAGXrdjoggWioC/GA8soIa0KZPZKq7whMXzAu12x6sAXVSaJztB+B4und3OJO9
	 L8GORRsOtJUteGbXCzegNe4aaoU7ohlOCSzrBWdBBz5LtYG3KIeZpxMEJAFj7LZ4uHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=P3WCc04b;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C33F606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 01:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C33F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=P3WCc04b
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU1pdUV33771869, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798595499; bh=jDUIGrDIyzjNTf04RpvCsWLOb3lMiPZkjoaKkzJUh/w=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=P3WCc04bIdrfyIUYZ5YSOHoBWtuyM17aG2C/AXPB6uc0ON5VXlEV1K71ItjKS+ZfH
	 pOEHoANKe9Y7tcE8wIoHPUzKv+PqR9x8WdcfoZFs51uv+iSV1QZoYR5l99gUg1ZUxP
	 yhA4k2cJJo+GMgaDzzT6MkK2TgweVyrXgK3wKmTvD36KFSxDSW0hBzQ8emLDfMJXiu
	 QXvq6DhrXGlIOvp33a9Ya/J5g0TLuBfaPCd9x9rWFzVdT6yhyAZWXpYXdrXeCcpoBQ
	 Wo5lAjAQ4vo18OxpJuqM6l28utCQn+pj6QAEU4azBWoHbONjMKVZaI8NuUoJjZmgaH
	 r+KALDFAbNQTw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU1pdUV33771869
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 09:51:39 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 09:51:39 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 30 Dec 2026 09:51:39 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?utf-8?B?R2VvcmcgTcO8bGxlcg==?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>, Alan Almeida
	<alan241093@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "mehmet.fide@screeningeagle.com"
	<mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v7 05/10] wifi: rtl8xxxu: set macid in TX
 descriptor for 8188e
Thread-Topic: [PATCH rtw-next v7 05/10] wifi: rtl8xxxu: set macid in TX
 descriptor for 8188e
Thread-Index: AQHdl8dKdO3x8Q9U70m/+R+MvrRIWLd00PVA
Date: Wed, 30 Dec 2026 01:51:39 +0000
Message-ID: <fa9f9ee1347b450d94bbbd58eb63e6dc@realtek.com>
References: <20261229190250.3651374-1-mehmet.fide@gmail.com>
 <20261229190250.3651374-6-mehmet.fide@gmail.com>
In-Reply-To: <20261229190250.3651374-6-mehmet.fide@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

TWVobWV0IEZpZGUgPG1laG1ldC5maWRlQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEZyb206IEdlb3Jn
IE3DvGxsZXIgPGdlb3JnbXVlbGxlckBnbXgubmV0Pg0KPiANCj4gcnRsOHh4eHVfZmlsbF90eGRl
c2NfdjMoKSBkb2VzIG5vdCBzZXQgdGhlIG1hYyBpZCBpbiB0aGUgVFggZGVzY3JpcHRvciwNCj4g
c28gdGhlIGhhcmR3YXJlIHRyZWF0cyBhbGwgZnJhbWVzIGFzIHNlbnQgdG8gbWFjIGlkIDAuIFRo
ZSB2ZW5kb3IgZHJpdmVyDQo+IHNldHMgaXQgaW4gdHhkdzEuDQo+IA0KPiBTZXQgaXQsIHNvIHRo
YXQgdGhlIFRYIHJlcG9ydCBhdHRyaWJ1dGVzIHRoZSBmcmFtZXMgdG8gdGhlIHJpZ2h0DQo+IHN0
YXRpb24gYW5kIHRoZSBwZXIgbWFjIGlkIHJhdGUgY29udHJvbCB3b3JrcyBpbiBBUCBtb2RlLg0K
PiANCj4gU2lnbmVkLW9mZi1ieTogR2VvcmcgTcO8bGxlciA8Z2VvcmdtdWVsbGVyQGdteC5uZXQ+
DQo+IENvLWRldmVsb3BlZC1ieTogTWVobWV0IEZpZGUgPG1laG1ldC5maWRlQHNjcmVlbmluZ2Vh
Z2xlLmNvbT4NCj4gU2lnbmVkLW9mZi1ieTogTWVobWV0IEZpZGUgPG1laG1ldC5maWRlQHNjcmVl
bmluZ2VhZ2xlLmNvbT4NCg0KUmV2aWV3ZWQtYnk6IFBpbmctS2UgU2hpaCA8cGtzaGloQHJlYWx0
ZWsuY29tPg0KDQo=
