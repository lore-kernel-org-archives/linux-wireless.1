Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815584;
	b=FjdndIaZJ8maawQ9ZMVbDhjoGrHbA4aylvosHwHL+Kzx5nPMWvq/Cant0n7hRW/YYHFm
	 u4mds0A8FimqO6b25zQ3BLa8XiWs2vlrmK+O6X0ZxsSJCyLprgS+opN+vwNpR2v9T0/sL
	 oCW8/axIYm8DfhaqkIODbY/KDkyf8EaH51hJ4QwJMAjGfXb9ozfW5TgAEDRSKGuI0ay8x
	 H6Z1EHPt+LKlwFXr8dYui3Ghzz1ZDYcb+Jl05MmE38Dr32vdFs2B9JDV/QohbDSSzrZne
	 NIKyuHZfhL82LskKIA3VJ/9rSBTdw7d1p+rP8ztvir5gkaY/qrBDU1kYcLk9lgccsSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815584;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=BSMKaIaxW544alemobsfznm+KyQwFB+vEp+2EMvb220=;
	b=P7LpU6YC4AwTlaSgEzcNbNGhNougDbpLRMXFSHfPrfu9HyMr1ADA+mCXonKSwB3iuNT+
	 NuiaKkThrm19r7+emzGq3VeXTelpw5agW9e12jzUXOAmeAyx9qSjTON1zt8tDsG6gcI8i
	 vCOpS7DnjGEM5Nh2Z9V+vR1wrWxQaXqH7VEm0W2Q+73mAdJEmnXP1sTV7R8EH3C3mZBYf
	 vppUsDOMAvLUGurrdri9zUYdvAJAAuUubOu5F5VFKqBH6fYNpWsc5C5M9QfQPsmh7jYs7
	 XG/mcaTFOncM+myuJEDxX0sZbU3syQKMnSdG7wJznnz6LvcKLfR4nWo0MPHY0xpFDug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="dIshIH/P";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C504606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 01:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C504606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=dIshIH/P
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BL1CXj24235534, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797815553; bh=BSMKaIaxW544alemobsfznm+KyQwFB+vEp+2EMvb220=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=dIshIH/Pi7F2oVe9RsR2QCtamaK443bnVu3XDZ8XJ+jfThwy58V/AByCsZtgMRqHJ
	 u6Amumz/ovh1Llleq4lV2Poa6uT0OSpZiB6jnH1kPsNQeWiVYgxjO52n37Eol/P3X2
	 yCJxWGYryWB6G3tYIiGxNX4vd3DnwU3M3+gQ/tXrM0Waomv9HBkVaU5oxKef3nF/M7
	 9wYyri6qRM7m7MIzmF15YKCuIfyjIMMmb793WcOwGlsMyu1rXgQRrjREmWFyYY+S2y
	 ZWtfSA+a9SpEND5z6HpJYh2OOsscpHRWiKuWhcoJ93kVVsVmaK5Mo5+XJ6oHOgMyX8
	 eKE1txKNHFvNA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BL1CXj24235534
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 21 Dec 2026 09:12:33 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 09:12:27 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 21 Dec 2026 09:12:27 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: LordSpoon <lordspoon@protonmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: rtw89: 8922ae: invalid kfree() in rtw89_regd_setup() corrupts
 slab at probe (Lenovo ThinkBook 16 G7+ AKP)
Thread-Topic: rtw89: 8922ae: invalid kfree() in rtw89_regd_setup() corrupts
 slab at probe (Lenovo ThinkBook 16 G7+ AKP)
Thread-Index: AQHdkH0560pLoABE2ki0T+GWVpLRpbdmrv3w
Date: Mon, 21 Dec 2026 01:12:27 +0000
Message-ID: <e64928977d9a494584967125796cae14@realtek.com>
References: <lf4dTZypfiTNx96pEJvaBSCPh7wf_Jby3MhL9RG8g8Ta06Imm4TIAPCAFJTN0bPFPfDNFDwRSP2YGPYNVj1ax4dgqSLQGwqpWJnKYiCAE_A=@protonmail.com>
In-Reply-To: <lf4dTZypfiTNx96pEJvaBSCPh7wf_Jby3MhL9RG8g8Ta06Imm4TIAPCAFJTN0bPFPfDNFDwRSP2YGPYNVj1ax4dgqSLQGwqpWJnKYiCAE_A=@protonmail.com>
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

TG9yZFNwb29uIDxsb3Jkc3Bvb25AcHJvdG9ubWFpbC5jb20+IHdyb3RlOg0KPiBSZXBvcnQgKDcu
My44LCBzbHViX2RlYnVnPUZaUFUsIHJlcHJvZHVjaWJsZSBvbiBldmVyeSBib290KQ0KPiAtLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQ0K
PiBCVUcga21hbGxvYy01MTIgKE5vdCB0YWludGVkKTogSW52YWxpZCBvYmplY3QgcG9pbnRlciAw
eGZmZmY4YjUzZjkxZjgyMzgNCj4gLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0NCj4gU2xhYiAweGZmZmZm
YTlmODRlNDdlMDAgb2JqZWN0cz0yMSB1c2VkPTIwIGZwPTB4ZmZmZjhiNTNmOTFmYmUwMA0KPiBm
bGFncz0weDE3ZmZmZmMwMDAwMjQwKHdvcmtpbmdzZXR8aGVhZHxub2RlPTB8em9uZT0yfGxhc3Rj
cHVwaWQ9MHgxZmZmZmYpDQo+IFdBUk5JTkc6IG1tL3NsdWIuYzoxMjY5IGF0IF9fc2xhYl9lcnIr
MHgxOS8weDIwLCBDUFUjMTA6ICh1ZGV2LXdvcmtlcikvNTM3DQo+IENQVTogMTAgVUlEOiAwIFBJ
RDogNTM3IENvbW06ICh1ZGV2LXdvcmtlcikgVGFpbnRlZDogRyAgICBCICAgICAgICAgICAgICAg
Ny4zLjgtYXJjaDEtMSAjMQ0KPiBQUkVFTVBUKGZ1bGwpDQo+IEhhcmR3YXJlIG5hbWU6IExFTk9W
TyAyMVRKL0xOVk5CMTYxMjE2LCBCSU9TIFJQQ04yMldXIDEyLzI2LzIwMjUNCj4gQ2FsbCBUcmFj
ZToNCj4gIDxUQVNLPg0KPiAgc2xhYl9lcnIrMHg2Yy8weDhiDQo+ICBmcmVlX3RvX3BhcnRpYWxf
bGlzdC5jb2xkKzB4ZTcvMHgxNDQNCj4gIGtmcmVlKzB4MjM2LzB4NDMwDQo+ICBydHc4OV9yZWdk
X3NldHVwKzB4NGMxLzB4ODQwIFtydHc4OV9jb3JlXQ0KPiAgcnR3ODlfY29yZV9yZWdpc3Rlcisw
eDJkZC8weDk3MCBbcnR3ODlfY29yZV0NCj4gIHJ0dzg5X3BjaV9wcm9iZSsweDhmYy8weGIzMCBb
cnR3ODlfcGNpXQ0KPiAgbG9jYWxfcGNpX3Byb2JlKzB4NGEvMHg5MA0KPiAgcGNpX2NhbGxfcHJv
YmUrMHg1NS8weDE1MA0KPiAgcGNpX2RldmljZV9wcm9iZSsweGRiLzB4MTgwDQo+ICByZWFsbHlf
cHJvYmUrMHhlOS8weDNhMA0KPiAgWy4uLl0NCj4gIF9feDY0X3N5c19maW5pdF9tb2R1bGUrMHg3
Zi8weDExMA0KPiAgZG9fc3lzY2FsbF82NCsweGNlLzB4NTgwDQo+ICBlbnRyeV9TWVNDQUxMXzY0
X2FmdGVyX2h3ZnJhbWUrMHg3Ni8weDdlDQo+ICA8L1RBU0s+DQo+IEZJWCBrbWFsbG9jLTUxMjog
T2JqZWN0IGF0IDB4ZmZmZjhiNTNmOTFmODIzOCBub3QgZnJlZWQNCg0KSSB0aGluayBbMV0gZml4
ZWQgdGhpcyBhbHJlYWR5LiANCg0KWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2
MTEyOTA4NDQzOC41NzgxMi0xLXBlcGUuc2NobGVob2ZlckBnbWFpbC5jb20vDQoNCg0KPiBTZWNv
bmQgaXNzdWU6IHJlc3VtZSBmYWlsdXJlIChvbmNlIGluIDE4IHJlc3VtZXMpDQo+IC0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tDQo+IEFmdGVyIGEgc2hv
cnQgc3VzcGVuZCB0aGF0IGNhbWUgc3RyYWlnaHQgYWZ0ZXIgYSBzcG9udGFuZW91cyB3YWtlICg2
LjE4LjY4KSwNCj4gdGhlIGRldmljZSBzdG9wcGVkIHJlc3BvbmRpbmcgb24gUENJZSBhbmQgZGlk
IG5vdCByZWNvdmVyIHVudGlsIHJlYm9vdDoNCj4gDQo+ICAgcnR3ODlfODkyMmFlIDAwMDA6NjE6
MDAuMDogW0VSUl0gUENJRSBTRVIgY2xlYXIgcG9sbGluZyBmYWlsDQo+ICAgcnR3ODlfODkyMmFl
IDAwMDA6NjE6MDAuMDogZmFpbGVkIHRvIHJlYWQgUENJIGNhcCwgcmV0PTEzNA0KPiAgIHJ0dzg5
Xzg5MjJhZSAwMDAwOjYxOjAwLjA6IHh0YWwgc2kgbm90IHJlYWR5KFcpOiBvZmZzZXQ9OTAgdmFs
PTEwIG1hc2s9MTANCj4gICBydHc4OV84OTIyYWUgMDAwMDo2MTowMC4wOiBtYWMgaW5pdCBmYWls
LCByZXQ6LTExMA0KPiAgIFdBUk5JTkc6IG5ldC9tYWM4MDIxMS91dGlsLmM6MTgyMSBpZWVlODAy
MTFfcmVjb25maWcrMHhjMS8weDFiMTAgW21hYzgwMjExXQ0KPiAgIGllZWU4MDIxMSBwaHkwOiBQ
TTogZHBtX3J1bl9jYWxsYmFjaygpOiB3aXBoeV9yZXN1bWUgW2NmZzgwMjExXSByZXR1cm5zIC0x
MTANCj4gICBpZWVlODAyMTEgcGh5MDogUE06IGZhaWxlZCB0byByZXN1bWUgYXN5bmM6IGVycm9y
IC0xMTANCj4gICAodGhlbiAieHRhbCBzaSBub3QgcmVhZHkiIC8gIm1hYyBpbml0IGZhaWwsIHJl
dDotMTEwIiBldmVyeSB+MyBzKQ0KDQpUcnkgaWYgZGlzYWJsaW5nIGQzY29sZCBbMl0gY2FuIGhl
bHAgeW91Lg0KDQpbMl0gaHR0cHM6Ly9naXRodWIuY29tL3Brc2hpaC9ydHcvd2lraS9UaGUtUmVh
bHRlay1XaUZpLWRyaXZlci1ub3RlcyMxLWZhaWxlZC10by1yZXN1bWUNCg0KDQo=
