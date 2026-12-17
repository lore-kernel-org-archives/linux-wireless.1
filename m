Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468443;
	b=bWnRvLP0mMoqkHowUhhl0Qz5pqBXUaObh8k3OIhaEuEW25WN22lnTEy6s+9hBo5MonvA
	 uahEOwm/PaUVCUQQk5/CXvWE98f43eOOroGSDtSjG9xuOxzLEQNPf6mos468dAzils1JK
	 yCZaZCO25Q18zIhWqVhdnv+HDoKiEt4otM3rGkfUhLCBjSI5HJvX3UsiBnVwcajrPXxWF
	 e2PXOf6GkL9+myepfp9mADoAzaYVdrbHAcinGkndjd/q2jGpjI0FCYHMUrkSNUhL/UkgQ
	 ckTehYnrBPrfF0geyDIy8MK1phiPIngTsr/mJ8S0oSZKT/AkeyFuTs7P3pxYvQZJ0yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468443;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=WVyQWVeOFJoq0UoZg7MzOCGJ11ab0FyVKb4zXi1+lzc=;
	b=cKjgtzpXrOm2+1eZg2jB9qCo5LqujHdITjM/H95C1zu/GfopSDkqN+chvmimoxDQMGYw
	 Jw7eYBm7O/ap3a6kkdB51mTWydO0b1QquoyVDvtD2VL/J1sqcEGUyXnqc1lNOAo1BGXoP
	 GKFcWfvYQyz2Bc22AatQO4wcKFRpsF1l/7rWu/rHQr6/j/QYlIdK3i8HCp7xV/3bHoLL6
	 3g8Fofyc3Tq+9ufWlJeQyd9bkE9f1INmZZZr+rFKEhVy8IvnulqUL/rbnBFCzEnBt1TFC
	 O+7Xg9qmS47BlXvo1HlpYGihINgJfQG73+eYRwnMqopWPJBVgT/hmUp3qArQvBh+EIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=wxMohF+c;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0F3606A332
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 00:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0F3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=wxMohF+c
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BH0lHcnD1138646, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797468437; bh=WVyQWVeOFJoq0UoZg7MzOCGJ11ab0FyVKb4zXi1+lzc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=wxMohF+c85DyjnuDDmNsQ6USQrPO7lvU+Nt05oNQp7TTOCVtd16gj3BGByT/oJs8H
	 0l8EN5EvNOgtFXRhOXairSQoKdTPts50tbtkS+oSQvF+jmwdAiOtT/zceDR+7lwnR0
	 2DnQhNtGtlFM/gJ5Z4AXKBUXROIAZ3OYm7VIuGExqKkAEdIEvtcWWcGYAUVzWPAbXA
	 qjYtf96GNfvuC2lqUUCZtWKAB7qTOsk1VyzC1X/8jNuIFuTBiMyoYkoSV8G+D0Xq9L
	 OgCp3eU4zN9vK6r4+3Bja2F1qxXWRy3SmEIB9nBcU/M7rnL8bPw4Ki8ffFMzqJUMQn
	 Ew/EFQgTnAU6Q==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BH0lHcnD1138646
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 08:47:17 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 08:47:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 08:47:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 17 Dec 2026 08:47:17 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Rahil Panchmatia <panchmatiarahil@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: wifi: rtw89: NULL pointer dereference in rtw89_ops_tx when
 injecting on a monitor interface (RTL8852CE)
Thread-Topic: wifi: rtw89: NULL pointer dereference in rtw89_ops_tx when
 injecting on a monitor interface (RTL8852CE)
Thread-Index: AQHdjbC6XnMx+/cw+E6LzAnou8iyRLdgZHug
Date: Thu, 17 Dec 2026 00:47:17 +0000
Message-ID: <312a910bef984d4c99d049015d8c9107@realtek.com>
References: <CALr+1TCgy1EfxY_NJXdrN9vZv5Af3VxAagph7dsz0tQCZ7geCw@mail.gmail.com>
In-Reply-To: <CALr+1TCgy1EfxY_NJXdrN9vZv5Af3VxAagph7dsz0tQCZ7geCw@mail.gmail.com>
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

UmFoaWwgUGFuY2htYXRpYSA8cGFuY2htYXRpYXJhaGlsQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEhh
cmR3YXJlIG5hbWU6IEdpZ2FieXRlIFRlY2hub2xvZ3kgQ28uLCBMdGQuIFo3OTAgR0FNSU5HIFgg
QVgvWjc5MA0KPiBHQU1JTkcgWCBBWCwgQklPUyBGMThiIDExLzA5LzIwMjYNCj4gUklQOiAwMDEw
OnJ0dzg5X29wc190eCsweDNlLzB4MTAwIFtydHc4OV9jb3JlXQ0KPiBDb2RlOiBkMyA0OCA4OSBm
MCA0OSA4OSBmZSA2NSA0OCA4YiAwZCAyNSBmNiBmZSBjZSA0OCA4OSA0YyAyNCAwOCA0Yw0KPiA4
YiA3ZiA2MCA0OCA4YiA3MiA0MCA0OCA4YiAxMCA4YiA0MyAyOCBjNyA0NCAyNCAwNCAwMCAwMCAw
MCAwMCA8ODA+IGJlDQo+IDkwIDBhIDAwIDAwIDAxIDc1IDU2IGE5IDAwIDAwIDAwIDAyIDBmIDk0
IGMwIDQ4IDg1IGQyIDBmIDk1DQo+IFJTUDogMDAxODpmZmZmY2MwYjZhNzEzODQ4IEVGTEFHUzog
MDAwMTAyODYNCj4gUkFYOiAwMDAwMDAwMDQwMDEwMDlkIFJCWDogZmZmZjhiMDYwNDUzYTcwMCBS
Q1g6IGJlZTU0OTZhNzliMDlmMDANCj4gUkRYOiAwMDAwMDAwMDAwMDAwMDAwIFJTSTogMDAwMDAw
MDAwMDAwMDAwMCBSREk6IGZmZmY4YjA1OGYzMDBhMjANCj4gQ1IyOiAwMDAwMDAwMDAwMDAwYTkw
DQo+IENhbGwgVHJhY2U6DQo+ICA8VEFTSz4NCj4gIGllZWU4MDIxMV90eF9mcmFncysweDIxNi8w
eDMxMCBbbWFjODAyMTFdDQo+ICBfX2llZWU4MDIxMV90eCsweDllLzB4MTAwIFttYWM4MDIxMV0N
Cj4gIGllZWU4MDIxMV90eCsweDExZi8weDE5MCBbbWFjODAyMTFdDQo+ICBpZWVlODAyMTFfbW9u
aXRvcl9zdGFydF94bWl0KzB4MmFmLzB4MzQwIFttYWM4MDIxMV0NCj4gIF9fZGV2X3F1ZXVlX3ht
aXQrMHg5MDAvMHg5YzANCj4gIHBhY2tldF9zZW5kbXNnKzB4MTc1Yy8weDE4ZTANCj4gIHNvY2tf
d3JpdGVfaXRlcisweDE1OC8weDFjMA0KPiAgX194NjRfc3lzX3dyaXRlKzB4MjUxLzB4NDcwDQo+
ICBkb19zeXNjYWxsXzY0KzB4OTMvMHgzOTANCj4gIGVudHJ5X1NZU0NBTExfNjRfYWZ0ZXJfaHdm
cmFtZSsweDc2LzB4N2UNCj4gIDwvVEFTSz4NCj4gS2VybmVsIHBhbmljIC0gbm90IHN5bmNpbmc6
IEZhdGFsIGV4Y2VwdGlvbiBpbiBpbnRlcnJ1cHQNCj4gDQo+IFJTSSBpcyBOVUxMIGFuZCB0aGUg
ZmF1bHRpbmcgbG9hZCBpcyBhdCBvZmZzZXQgMHhhOTAgZnJvbSBpdCwgc28gaXQNCj4gbG9va3Mg
bGlrZSB0aGUgdmlmIChvciBzb21ldGhpbmcgaGFuZ2luZyBvZmYgaXQpIGlzIE5VTEwgZm9yIGZy
YW1lcw0KPiBjb21pbmcgZnJvbSB0aGUgbW9uaXRvciBpbnRlcmZhY2UuDQoNCkkgdGhpbmsgWzFd
IGxhbmRpbmcgb24gdjcuNCBjYW4gZml4IGl0Lg0KDQpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5v
cmcvYWxsLzIwMjYxMTE5MDgwMzI4LjM5MS0yLW93bmVyQHBoNG50b20tcmV2LnV6Lw0KDQoNCg0K
