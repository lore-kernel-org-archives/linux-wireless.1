Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274878;
	b=HFtLXu8rkqh3b4zkbOVnoQjVdshu+w9CM0fuYRt86UbLg1Z08nWIuJKDvNqe8CyZrQ4V
	 Mt5OZpzMblF/48tAwEpDQcv6kBNKhXuSNKPVokWkuHimorlDmcKAWTj5OeU2/TN294cc+
	 QMxsNy+xZrdSOQhFLVt11YRuQhffS2S4ccgQNarc2BKHmOvbhZgh/idsZbh9KLuOAgkex
	 3Cr+5t7O5ERUBm+gVYb/zh0zDPRICJhqMIuhhSUzcUYBY8lpUiwLjskl2F1+jqNPGtfDu
	 MeiWXOUBpNSSPDHC6I1ZfDJSXC+YA7idqPtjg/4vnBQ2kD4J4FXiNtr1JxO+Qr5E+2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274878;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ie0kJO282iwS6QtKgnS6q5rZTzB6/suF01laS9XZ7rY=;
	b=goMB0F6/oVx9F+4Isq71akaJxd71FX46351jfEQ+oeW5N/x99kwFaIe3t+2Mjf95seLE
	 rYQDsUiGkjqDUxOZQwexhRHeY5QEbCaTdXfb8FvHpXj+nhM7UzrgHhfwGAfqGx1ZkTTJJ
	 OoxVH8T4jLfWOMn0gKUAUrMbKAqLEbvd2f6d1DvWYMHMOrsPSn3qPRKwTICwv1Y5eMP8m
	 uruUyBA3w4VUrHJZsIzD9T1qKYPIlWQ9wRv7dJ97akm2ZrA/o0OBvM2+pHrvXbElsdpGE
	 TvHNFEu5xl5EhtV8SsE+z4aBxRsGnYrOkOyr1mAb15OfUINyLiaptK4h1Q2S/h6f/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FD8K51Xl;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47140606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 05:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47140606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FD8K51Xl
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B35EWurC1648094, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796274872; bh=ie0kJO282iwS6QtKgnS6q5rZTzB6/suF01laS9XZ7rY=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=FD8K51XlNc90hiZIisOUjLkO64CxuO+tLkj2JMZd1nSbSg6kHgkVdaOP9cflgwj7J
	 65vvH3pq0cc6hGtNmB05WJ4BYDNOHpznIpccEtMeNDyoOeg7DN0cUcKsNKm//JsLFk
	 MUOynoe3YWz5gP7+ilKTcUU4ACqh9moXXdrYYQXYDxBd1wzLRCj/t2lp2PPLP/vZ6O
	 pp7FVoBC0/fAOU3Ft6vELLlHRtUi/zfeOjU43SprUqmOou41wJF1XKkAkp0EnrB9OZ
	 zppiMQCXRD5pqQNw8kZFv63WTE5oqEH4M0MxE4T3nWJiILxJEifn+67m5qCyR8b4/l
	 Bfe9j9encIoMw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B35EWurC1648094
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 13:14:32 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 13:14:32 +0800
Received: from RTKEXHMBS03.realtek.com.tw (10.21.1.53) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 13:14:32 +0800
Received: from RTKEXHMBS03.realtek.com.tw ([fe80::1920:edfe:5bbf:bb01]) by
 RTKEXHMBS03.realtek.com.tw ([fe80::1920:edfe:5bbf:bb01%9]) with mapi id
 15.02.2562.056; Thu, 3 Dec 2026 13:14:32 +0800
From: Zong-Zhe Yang <kevin_yang@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
CC: Ping-Ke Shih <pkshih@realtek.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next 2/2] wifi: rtw89: allow AP mode on 6 GHz
Thread-Topic: [PATCH rtw-next 2/2] wifi: rtw89: allow AP mode on 6 GHz
Thread-Index: AQHdf/pDYAcGMbvVd0yehgFIRy1gfbdJcZdwgABcR4CAAOAvUA==
Date: Thu, 3 Dec 2026 05:14:32 +0000
Message-ID: <f6b5a5193dbb4e08b9bb457b0159aed5@realtek.com>
References: <20261129120744.88178-1-pepe.schlehofer@gmail.com>
 <20261129120744.88178-3-pepe.schlehofer@gmail.com>
 <ff6c7422b44d4b2eaab4b558c00d5b61@realtek.com>
 <20261202221041.40494-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261202221041.40494-1-pepe.schlehofer@gmail.com>
Accept-Language: zh-TW, en-US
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

Sm9zZWYgU2NobGVob2ZlciA8cGVwZS5zY2hsZWhvZmVyQGdtYWlsLmNvbT4gd3JvdGU6DQo+IA0K
PiA+IENvdWxkIHlvdSByZXVzZSByZWdfNmdoel9wb3dlciBmb3IgQVAgbW9kZSA/DQo+IA0KPiBZ
ZXMsIHYyIGRyb3BzIGFwX3JlZ19wb3dlci4NCj4gDQo+ID4gR2l2ZW4gdGhhdCBvdXIgcDJwIGhh
cyBubyBoZSBjYXAsIHdvdWxkIHRoaXMgY2FzZSByZWFsbHkgaGFwcGVuID8NCj4gDQo+IFllcy4g
V2l0aG91dCB0aGUgY2hlY2ssIHdwYV9zdXBwbGljYW50IHN0YXJ0cyBhIFAyUCBncm91cCBvbiA2
IEdIeg0KPiAocDJwX2dyb3VwX2FkZCBmcmVxPTU5NzUgaGUgYWxsb3dfNmdoeikgYW5kIHRoZSBH
TyBiZWFjb25zLiBBIHBob25lDQo+IHRoYXQgam9pbnMgaXQgZ2V0cyBubyBIRSwgdGhlIEdPIHNl
bmRzIHRvIGl0IGF0IDU0IE1iaXQvcy4gV2l0aCB0aGUNCg0KR290IGl0Lg0KDQo+IGNoZWNrIFNU
QVJUX0FQIGZhaWxzIHdpdGggLUVPUE5PVFNVUFAsIGFzIGJlZm9yZSB0aGlzIHBhdGNoLiBJIHdv
dWxkDQo+IGtlZXAgaXQsIGJ1dCBJIGNhbiBkcm9wIGl0IGlmIHlvdSBwcmVmZXIuDQoNCkNvdWxk
IHlvdSBhZGQgYSBwYXRjaCB0byBtb2RpZnkgcnR3ODlfaW5pdF9oZV9laHRfY2FwIGZpcnN0ID8N
CkZvciBleGFtcGxlOg0KICAgIFsuLi5dDQogICAgICAgIHUxNiB0eXBlc19tYXNrOw0KDQogICAg
ICAgIHN3aXRjaCAoaWZ0eXBlKSB7DQogICAgICAgIGNhc2UgTkw4MDIxMV9JRlRZUEVfU1RBVElP
TjoNCiAgICAgICAgICAgIHR5cGVzX21hc2sgPSBCSVQoTkw4MDIxMV9JRlRZUEVfU1RBVElPTikg
fA0KICAgICAgICAgICAgICAgICAgICAgICBCSVQoTkw4MDIxMV9JRlRZUEVfUDJQX0NMSUVOVCk7
DQogICAgICAgICAgICBicmVhazsNCiAgICAgICAgY2FzZSBOTDgwMjExX0lGVFlQRV9BUDoNCiAg
ICAgICAgICAgIHR5cGVzX21hc2sgPSBCSVQoTkw4MDIxMV9JRlRZUEVfQVApIHwNCiAgICAgICAg
ICAgICAgICAgICAgICAgQklUKE5MODAyMTFfSUZUWVBFX1AyUF9HTyk7DQogICAgICAgICAgICBi
cmVhazsNCiAgICAgICAgZGVmYXVsdDoNCiAgICAgICAgICAgIGNvbnRpbnVlOw0KICAgICAgICB9
DQogICAgWy4uLl0NCiAgICAgICAgaWZ0eXBlX2RhdGFbaWR4XS50eXBlc19tYXNrID0gdHlwZXNf
bWFzazsNCiAgICBbLi4uXQ0KDQpUaGVuIGFmdGVyIHlvdSB0cnkgR08gb24gNkdIeiBhZ2FpbiBh
bmQgY29uZmlybSB0aGluZ3MgYXJlIHJlc29sdmVkLA0KeW91IGNhbiBkcm9wIHRoZSBQMlAgY2hl
Y2sgaW4gdGhpcyBvbmUuDQoNCj4gDQo+ID4gRm9yIEFQIG1vZGUsIGdldCBwb3dlcl90eXBlIGZy
b20gcnR3ODlfYXBfNmdoel9wb3dlcl90eXBlKCkgaGVyZS4NCj4gPiBBbmQgZGVhbCB3aXRoIGFu
b3RoZXIgc3ViLWZ1bmN0aW9uIGluIHJ0dzg5X3JlZ182Z2h6X3JlY2FsYygpIGZvciBBUCBtb2Rl
Lg0KPiA+IFRoZW4sIHJlcGxhY2UgcnR3ODlfYXBfNmdoel9wb3dlcl91cGRhdGUgd2l0aCBydHc4
OV9yZWdfNmdoel9yZWNhbGMoKS4NCj4gDQo+IE9LLCB2MiBkb2VzIHRoYXQuIEkgd2lsbCBzZW5k
IGl0IG9uY2UgdGhlIFAyUCBjaGVjayBpcyBzZXR0bGVkLg0KPiANCj4gSm9zZWYNCg==
