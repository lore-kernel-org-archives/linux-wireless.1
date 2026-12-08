Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693771;
	b=cKhbFJLUupY3Lbq4w5WmhX4LauUfB7buBCU+l691NiJKhx2UGvIkJky+5HSFBZfsDUAG
	 o7djFz6L9REij9KyKD+vbg85RaaO2rdHbjf3en4KMesF+EtZvHVVPHdeOK980GvxSAmdb
	 AybETjiKfBpBBw8upGOQ88QQGFKBK9MhghRyHG6xev3W9YJ9A44zTi7RmiTrttyYqD+x5
	 yDQKSID0ySE6UY6JJpvoUQaQvuP+f6uQB9k1pxSe7F9KLeYPdDPgJKeFQsWs5r8R/G7kF
	 C+LyoyOIGVaLrKeo4auTGHmKMzkZEkN4lja/NcDi+oAyW7rECp/3WeVnploTxNYQ2Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693771;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=hQPT2LAISIsCJXnAsZUIB8o0vY/yc6kvStARFT68iB0=;
	b=k1cSW6+Uo1JYvQHBeG1KWKagYbjTMv8Z9ASIuBaIYxs01JfXbvKSyDyz++Z44uwYa//j
	 4Yrk9XGOCiBauthkqwkANzBROBeR70dRrnln0PG+jjas1F5dxHKoMSAHr9o2kqos5po5O
	 J9dGY4PfLZ12GI8n+WZtcEh3stQoxR0a3Maql69qUB/s421MmprQOMrn13y7Kw0Rar0tj
	 RVLam61tWB+NkibSBD9o3bsyPpTHKynVGV9enHcirevNiFunbpXDNH7kYONMnv+SXeMWZ
	 PISzvxmFF9jvsNA1qR3e+3t/ILwEoWOiXVa6WhC0v8QOgteZ4OdRAsPKoG5e1BnI1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FwxIBC+k;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641D9606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 01:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 641D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FwxIBC+k
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B81ZqEK21383687, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796693752; bh=hQPT2LAISIsCJXnAsZUIB8o0vY/yc6kvStARFT68iB0=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=FwxIBC+kALUywSmuonQ5OV/JbATvETF5+rcrDwg+YV4KUBmt86aGrfSuL2F+VSZ3+
	 aM3XHNYFKqlBZJycfD+4ePymYy57vOjzsKH2iclwL3GQ9L6B516lFUCGDgks4xf/zc
	 OigCO2ZXqqJtKnQF3/gELRndjt7rZX3UKnJusxd6H3URFiof0BxpnAWij01sB+kGKT
	 Y2qFuloYsVr3i2Z/ivEnj2JyrxJuO7mvuRAmE+xR52EE8iXYsZMBp9LNSTpb/6YYNa
	 gAKQv+GgiR7K5qwJb5guynOe+8AQ5ywIw9g5vpmEQlAX6AcezcLdIcekHsOGiQSfre
	 PCf5jTL2ynD7A==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B81ZqEK21383687
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 8 Dec 2026 09:35:52 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 09:35:52 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 8 Dec 2026 09:35:52 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alex Novak <neur-alx@agentmail.to>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"rtl8821cerfe2@gmail.com" <rtl8821cerfe2@gmail.com>, "luka.gejak@linux.dev"
	<luka.gejak@linux.dev>, "christianshewitt@gmail.com"
	<christianshewitt@gmail.com>
Subject: RE: [PATCH rtw-next v1 0/8] wifi: rtw88: add SmartChip S9082C SDIO
 support
Thread-Topic: [PATCH rtw-next v1 0/8] wifi: rtw88: add SmartChip S9082C SDIO
 support
Thread-Index: AQHdhXYVgDIJWueUVk63QFYYcnid2rdSXFmw
Date: Tue, 8 Dec 2026 01:35:52 +0000
Message-ID: <363692bd0394429cbdd10f5fdc4e6201@realtek.com>
References: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
In-Reply-To: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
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

QWxleCBOb3ZhayA8bmV1ci1hbHhAYWdlbnRtYWlsLnRvPiB3cm90ZToNCj4gVGhpcyBzZXJpZXMg
YWRkcyBtYWlubGluZSBydHc4OCBzdXBwb3J0IGZvciB0aGUgU21hcnRDaGlwIFM5MDgyQyBTRElP
DQo+IDgwMi4xMW4gV2ktRmkgY2hpcCAoYWxzbyBtYXJrZXRlZCBhcyBTOTA4MnhzLCBTRElPIElE
IDAyZTc6OTA4MiksDQo+IGNvbW1vbmx5IGZvdW5kIG9uIEFtbG9naWMgUzkwNVgvUzkwNVcgVFYg
Ym94ZXMuIEl0IHVzZXMgdGhlIHN0YW5kYXJkDQo+IHJ0bHdpZmkvcnRsODE4OGV1ZncuYmluIGZp
cm13YXJlIGFscmVhZHkgc2hpcHBlZCBieSBsaW51eC1maXJtd2FyZSB3aXRoDQo+IG9uLXRoZS1m
bHkgbmliYmxlIHN3YXBwaW5nIGR1cmluZyBkb3dubG9hZC4NCj4gDQo+IENoYW5nZXMgc2luY2Ug
UkZDOg0KPiAtIERyb3BwZWQgdW50ZXN0ZWQgUmVhbHRlayBSVEw4MTg5RVMgKDAyNGM6ODE3OSkg
dG8gZm9jdXMgZXhjbHVzaXZlbHkNCj4gICBvbiBoYXJkd2FyZS10ZXN0ZWQgU21hcnRDaGlwIFM5
MDgyQyAoMDJlNzo5MDgyKS4NCj4gLSBTd2l0Y2hlZCBmcm9tIHVudXBzdHJlYW1lZCBydHc4OC9z
OTA4MmNfZncuYmluIHRvIHN0YW5kYXJkDQo+ICAgcnRsd2lmaS9ydGw4MTg4ZXVmdy5iaW4gKDE1
MjYyIGJ5dGVzIHdpdGggMzItYnl0ZSAweDg4ZTEgbGVnYWN5DQo+ICAgaGVhZGVyKSB3aXRoIGhl
YWRlciB2YWxpZGF0aW9uIGFuZCBvbi10aGUtZmx5IG5pYmJsZS1zd2FwIChyb2w4KSwNCj4gICBy
ZW1vdmluZyBmd19ub19oZHIuDQoNClsuLi5dDQoNCj4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBkcml2
ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg4L3J0d3M5MDgyYy5jDQo+ICBjcmVhdGUgbW9k
ZSAxMDA2NDQgZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OC9ydHdzOTA4MmMuaA0K
PiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGRyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODgv
cnR3czkwODJjX3RhYmxlLmMNCj4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBkcml2ZXJzL25ldC93aXJl
bGVzcy9yZWFsdGVrL3J0dzg4L3J0d3M5MDgyY190YWJsZS5oDQo+ICBjcmVhdGUgbW9kZSAxMDA2
NDQgZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OC9ydHdzOTA4MmNzLmMNCg0KSSdk
IHByZWZlciB1c2luZyBSZWFsdGVrIGluc3RlYWQgb2YgU21hcnRDaGlwIG5hbWUgYXMgZmlsZSBu
YW1lLiANCkl0IGlzIFJUTDgxODlFUyBjbGVhcmx5IGluIGRlc2NyaXB0aW9uLiBQbGVhc2UgdXNl
IGl0LiANCg0KSSB0aGluayBbMV0gaXMgeW91ciBnaXRodWIuIFRoZSBmaWxlbmFtZSBydGw4MTg5
ZXNfbGVkLmMgYWxzbyBwb2ludA0Kb3V0IHRoaXMuIA0KDQpJZiB5b3Ugd2FudCB0byBtZW50aW9u
ICJTbWFydENoaXAgUzkwODJDIFNESU8iLCBtYXliZSB5b3Uga2VlcCBpdA0KaW4gS2NvbmZpZyBo
ZWxwIHRleHQuDQoNClsxXSBodHRwczovL2dpdGh1Yi5jb20vTmV1ci1hbHgvczkwODJjLWxpbnV4
LWRyaXZlci90cmVlL21haW4vaGFsL3J0bDgxODhlL3NkaW8NCg0KDQo=
