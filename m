Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680389;
	b=L9TDPFpqs7UTX7jdeRTrJsKwzw4FFSlpV57dpFUBg2ls2AsHarV1bndDNshytVqr29tE
	 zZAZgnU4CtZh3ah8De1PYlu797X21qKmWCTpNWL4wsj7dedwtwBodYdvMm7iqRfKU1sfZ
	 J9HHI3uv4mrNQt8qTNeQnGD/ndHff8wId3WKk30TvdHEv0C3JTT0NU4evg16XzS2xHIXs
	 IkWy1CU/K50OGQ/M487j3s+lgrKCrqvzCVVMHoj6nTswhCpk2yPttC0F/eEzBDaydeM/E
	 tN4/A1skvvO0kxZ26B8NmO7apuP2VC5b4e3kVFD/R+wKw0W69V7ILIk6Dab5rf0IAAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680389;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=n9MKKQmIY+7eZaZLUkGl52vnNCXfy+vLCnFMmrVgVxY=;
	b=LgRjeO/OzZNNnXGE7d1d+lvK0SfYXq5L7dLUHcM7fLGa0vrDRINZPLCfp8OuaisfCKIW
	 SDXq8arm4wwtQjaSb3NE1XwVU1rNo7h+TBDTbVu/MpeknAxwPIOlN0k210yVqU1NB5xsv
	 Uo3TFbiEbcJPpQB6gh/hqa5ZbJVM2826MDxyre/0E1j/ROPNdQ3yS9siWhyCaCjZFT7ZH
	 8vINgpvqF+HgG0YHjbMALYzY+3dd2NaNYZwuOtj+ls8IXL0Oc7e+61rOqkHGOBmIZX15r
	 b6I2LCz+bb2tTbAROnSlQtGl0it5+0lttqEE6yPlT4Ly5YfH4W0GigTkfnpN4loN1dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=tKXbIPAX;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A00A606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A00A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=tKXbIPAX
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV1QONM0416947, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798680384; bh=n9MKKQmIY+7eZaZLUkGl52vnNCXfy+vLCnFMmrVgVxY=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=tKXbIPAXZMsuXxVvW2/rgqMVnSQd+KAQsJXvie8muN4wvB4DBH3Ew15yT5Ag77mS7
	 aHOZGt9fa7N4VMgkbOGFrv2DE0AwkhK+HCcHmr0ASkESCbCelP/sjmeQG1ZLX4DA9r
	 CRH/rVwlRaLzlpza3CQmU3Q/lf1cQ6bqbktvx6UxauYgQxU46CuNkETkBsvvf99+CJ
	 lZ8e4I0C+DLbYYCjnoMnSfH30kCKCX9TjZ5yP2wnu3JrzYdRLlMlF0jB4lQ3Mh7A5Z
	 iuGZFdBKxyKX+U9hKmmaGFB8yOKQaXVUy2UAFznw9eGgyHuuhhf3S9ygQCtf5es6HP
	 ZwxRrJC8rFFbg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV1QONM0416947
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 09:26:24 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:26:24 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:26:24 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 09:26:24 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Meindert Krook <meindertkrook@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [BUG] wifi: rtw89: 8852ce: RX data dropped during hw scan, wrong
 channel index on return to operating channel
Thread-Topic: [BUG] wifi: rtw89: 8852ce: RX data dropped during hw scan, wrong
 channel index on return to operating channel
Thread-Index: AQHdmGhGXHDpdYZ23Eq1ZvgB1nP2Wrd2WmVA
Date: Thu, 31 Dec 2026 01:26:24 +0000
Message-ID: <fec47bf4c65041ce9822013e96cb8345@realtek.com>
References: <CALXJf4KM83xKcZ7TmXxS-SGDx2qEZf=2Crinq1N-oOM-70bmdA@mail.gmail.com>
In-Reply-To: <CALXJf4KM83xKcZ7TmXxS-SGDx2qEZf=2Crinq1N-oOM-70bmdA@mail.gmail.com>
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

TWVpbmRlcnQgS3Jvb2sgPG1laW5kZXJ0a3Jvb2tAZ21haWwuY29tPiB3cm90ZTogDQo+IEhpLA0K
PiANCj4gT24gbXkgTGVub3ZvIGxhcHRvcCB3aXRoIGFuIFJUTDg4NTJDRSwgYWxsIHJlY2VpdmVk
IHRyYWZmaWMgc3RvcHMgZm9yIGFib3V0DQo+IDQgc2Vjb25kcyBkdXJpbmcgZXZlcnkgc2NhbiB3
aGlsZSBjb25uZWN0ZWQuIE9uIG15IDgwIE1IeiBuZXR3b3JrIHRoaXMgbWFkZQ0KPiB0aGUgd2lm
aSBmcmVlemUgZXZlcnkgNSBtaW51dGVzLCBiZWNhdXNlIG9mIGJhY2tncm91bmQgc2NhbnMuDQo+
IA0KPiBXaGVuIHRoZSBzY2FuIHJldHVybnMgdG8gdGhlIG9wZXJhdGluZyBjaGFubmVsLCBCX0NI
X0lEWF9TRUcwIGluDQo+IFJfTUFDX1BJTl9TRUwgaG9sZHMgdGhlIGluZGV4IG9mIHRoZSBjZW50
ZXIgY2hhbm5lbCAoMTA2KSBpbnN0ZWFkIG9mIHRoZQ0KPiBwcmltYXJ5IGNoYW5uZWwgKDEwMCku
IFJYIFBQRFUgc3RhdHVzIGNvcGllcyBpdCwgc28gcnhfc3RhdHVzLT5mcmVxIGJlY29tZXMNCj4g
NTUzMCBpbnN0ZWFkIG9mIDU1MDAsIGFuZCBtYWM4MDIxMSBkcm9wcyB0aGUgZnJhbWVzIGFzIFJY
X0RST1BfVV9TUFVSSU9VUy4NCj4gDQo+IFJld3JpdGluZyB0aGF0IGluZGV4IG9uIHJldHVybiB0
byB0aGUgb3BlcmF0aW5nIGNoYW5uZWwgZml4ZXMgaXQgZm9yIG1lIGluDQo+IDQgb2YgNCB0ZXN0
IHNjYW5zLiBUaGUgY2hhbmdlIEkgdGVzdGVkIGlzIGF0dGFjaGVkIGFzIGZpeC5wYXRjaCwgYW5k
DQo+IGJ1Zy1yZXBvcnQubWQgaGFzIHRoZSB2ZXJzaW9ucywgc3RlcHMgdG8gcmVwcm9kdWNlIGFu
ZCBtZWFzdXJlbWVudHMuDQo+IA0KPiBUbyByZXByb2R1Y2U6IHBpbmcgdGhlIGdhdGV3YXkgZXZl
cnkgMjAgbXMgb24gYSBsaW5rIHdpZGVyIHRoYW4gMjAgTUh6IGFuZA0KPiBydW4gIm5tY2xpIGRl
diB3aWZpIHJlc2NhbiIuIFJlcGxpZXMgc3RvcCB1bnRpbCB0aGUgc2NhbiBlbmRzLg0KPiANCj4g
S2VybmVsOiA3LjQuMC02LWNhY2h5b3MgKG5vdCB0ZXN0ZWQgb24gYSBtYWlubGluZSBidWlsZCkN
Cj4gRmlybXdhcmU6IDAuMjcuMTM4LjMgKDg5MDMwNmEzKSwgYWxzbyBzZWVuIHdpdGggMC4yNy4x
MzguMSAoM2U2ZmU4MzgpDQoNCldlIGFkZHJlc3NlZCB0aGlzIGJ5IFsxXS4gVGhlIGNhdXNlIGlz
IG1hYzgwMjExIHZhbGlkYXRlIFJYIGZyZXEgYWZ0ZXINCmtlcm5lbCB2Ny40LCB3ZSB3aWxsIHBy
b2Nlc3MgcmVsYXRlZCBwYXRjaGVzIHRvIGZpeCA3LjQgc29vbi4gDQoNClsxXSBodHRwczovL2xv
cmUua2VybmVsLm9yZy9saW51eC13aXJlbGVzcy8yMDI2MTIyMTA3MDgxOC4yMTgyNC0xLXBrc2hp
aEByZWFsdGVrLmNvbS9ULyN1DQoNCg0K
