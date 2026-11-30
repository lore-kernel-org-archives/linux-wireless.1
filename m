Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007083;
	b=OKWCYxenZgwNTcb3HoZKkswAgB9t/MS0RUUC8q6CZo6wNhuLeIrLr/Dr1d5r58Fr2GB1
	 NnHZEzwUioTusqluJBkDTbsPYBjHBqQawPVTSf0G3pW1uYrKYrsgp7+N8Hj70j4TZma3h
	 RxzvBGgmfzxiO0kQJp+xYh3kVP9Tn+exT/Iuv6Zuhf3alOIvRYR3RgyUGt0IQV+x3BJ/K
	 R5TrrHPxoA92jhAVN+Ikt2CXbSjh/LEe0CNKVld0ckeTh9ZrDt/kXiODGqjl2kvW4tXmb
	 UQs3x7V8KRRBykMED1zahJHn63e7NIyEa8xNHULESt5RTN4ZYMTXya3TzTy4JlaZaCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007083;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=6FUEm+XBM/nGcRutTpKEp+ElM63X5zjAIs3v3wAD78I=;
	b=sUndWNyDaGKPGXsV1zE/PggAdb0t/FPOpQnIfWuSBMPgQT19w96MdMTgVCY+a+oQUWpf
	 owRk+YOf2/KgJLQUIP8dbwEZWy1dJF0Sgk71hN9jVw1JwGK3jyynMeJ9eMOf2HjJ+fRXU
	 tL+gNi3cqRPzZx5G7qKUBZyTYO9ZR1VZuJNY04mBXGwcR++J7tepDd716APsb5awPX+PA
	 vQQYuKotfBNNM101lp7NpB4qIPgSbE3YpuFaYEAWKP0xU/qeXgFYNkfvsdM4JOZU0wKq3
	 NdOgog5BPT2dZWgngOoKfjw5PVAuA6NmicCtPm/FjFluYtqPHMd3pxOjhlvDUU3Lvfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=E0Og7K1R;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C464606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 02:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C464606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=E0Og7K1R
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU2pHpC53000388, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796007077; bh=6FUEm+XBM/nGcRutTpKEp+ElM63X5zjAIs3v3wAD78I=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=E0Og7K1RgeoVSXV06LDhd/MtkHhgP0hAzv8Y9V3Gz94iQaeAxhAAIG0jtle8upJ24
	 PwLZ3WtfSZ9EBshJKOeSBQIrHEJcAod6907OJ2ZTGSbeWstzivLAOAMpJ355zxGW7e
	 MP2hzsw4qs7fYNL+uqdtHNG/n9Ex3kKAI3YLQNc2eF7wsKorbsNKyNqBmfCK+mht6l
	 KcOCToAGujrSO/ntVA4tvoTJlyTNV79nnTBHVHrO3VesoGc1V6sBp8AC/hJa3hBqLf
	 xY5fqkkJe73f/+KNLByjzZhPMQx2BUsnfOacSzQZPPnu5L9qH1Z8OSRG9eX+Z+5+Dm
	 AYxkFKDQtf0UQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU2pHpC53000388
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 10:51:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 10:51:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 10:51:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 10:51:17 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Lucca Moura <luccazoppi@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: wifi: rtw89: 8852bt: frequent SER halts (DMAC_ERR_ISR 0x40/0x2)
Thread-Topic: wifi: rtw89: 8852bt: frequent SER halts (DMAC_ERR_ISR 0x40/0x2)
Thread-Index: AQHdfomTyjJCb3PvK0KX1skLVgbzxbdF7bIw
Date: Mon, 30 Nov 2026 02:51:17 +0000
Message-ID: <e8ad540c32214ff7a4bf6c2b1b601068@realtek.com>
References: <CAJC97KF=gFLoe_6pu07QzprMqYiCgcnRGe8yKAMQcnwVV5BD7g@mail.gmail.com>
In-Reply-To: <CAJC97KF=gFLoe_6pu07QzprMqYiCgcnRGe8yKAMQcnwVV5BD7g@mail.gmail.com>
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

THVjY2EgTW91cmEgPGx1Y2Nhem9wcGlAZ21haWwuY29tPiB3cm90ZToNCj4gSGkgUGluZy1LZSwN
Cj4gDQo+IE9uIGFuIFJUTDg4NTJCRS1WVCwgdGhlIGZpcm13YXJlIGhhbHRzIHNldmVyYWwgdGlt
ZXMgYSBkYXkgYW5kIFNFUg0KPiByZWNvdmVycyBpdC4gSSBzZWUgdGhpcyB3aXRoIGZpcm13YXJl
IDAuMjkuMTIyLjIgYW5kIDAuMjkuMTIyLjMuDQo+IA0KPiAtIFJUTDg4NTJCRS1WVCBbMTBlYzpi
NTIwXSwgZHJpdmVyIHJ0dzg5Xzg4NTJidGUNCj4gLSBGaXJtd2FyZSAwLjI5LjEyMi4yLCBhbmQg
MC4yOS4xMjIuMyBzaW5jZSAyMDI2LTExLTI3DQo+IC0gTGludXggNy4zLjQgdG8gNy4zLjYgKEFy
Y2gpDQo+IC0gTGFwdG9wOiBBU1VTIEV4cGVydEJvb2sgUDM0MDZDQ0ENCj4gDQo+IEkgbG9nZ2Vk
IDMwIGV2ZW50cyBmcm9tIDIwMjYtMTEtMTcgdG8gMjAyNi0xMS0yNywgcmVjZW50bHkgNi0xMSBw
ZXINCj4gZGF5LiBFYWNoIGxvZ3MgIlNFUiBjYXRjaGVzIGVycm9yOiAweDEwMDAiLCAweDEwMDEs
IDB4MTAwMiwgYW5kIHRoZQ0KPiBjb25uZWN0aW9uIHN0YXlzIHVwLiBOb3RoaW5nIGVsc2UgaXMg
bG9nZ2VkIGJlZm9yZSBhbiBldmVudC4NCj4gDQo+IFR3byBzaWduYXR1cmVzOg0KPiAtIDIxIGV2
ZW50czogUl9BWF9ETUFDX0VSUl9JU1I9MHgwMDAwMDA0MA0KPiAtIDkgZXZlbnRzOiBSX0FYX0RN
QUNfRVJSX0lTUj0weDAwMDAwMDAyLA0KPiBSX0FYX1NFQ19FUlJfSU1SX0lTUj0weDAwMDAwYmJh
DQo+IA0KPiBJbiAyIGV2ZW50cyB0aGUgZHJpdmVyIGFsc28gbG9nZ2VkICJmaXJtd2FyZSBmYWls
ZWQgdG8gYWNrIGZvciBsZWF2aW5nDQo+IHBzIG1vZGUiIGFuZCAiU0VSIGNhdGNoZXMgZXJyb3I6
IDB4NDAwMCIgZHVyaW5nIHRoZSByZWNvdmVyeS4NCj4gDQo+IEV4Y2VycHQgb2Ygb25lIDB4MiBl
dmVudDoNCj4gDQo+IEZXIHN0YXR1cyA9IDB4ODUwMDExMDANCj4gRlcgQkFEQUREUiA9IDB4MWVl
ZWUNCj4gRlcgRVBDL1JBID0gMHgwDQo+IEZXIE1JU0MgPSAweGI4OTg3ODVkDQo+IFJfQVhfSEFM
VF9DMkggPSAweDEwMDANCj4gUl9BWF9TRVJfREJHX0lORk8gPSAweDEwMDAxMDENCj4gW0VSUl1m
dyBQQyA9IDB4Yjg5ODgwZjEsIDB4Yjg5ODgxNjEsIDB4Yjg5ODgwZmQsIDB4Yjg5ODgwZjUsIC4u
Lg0KPiBSX0FYX0RNQUNfRVJSX0lTUj0weDAwMDAwMDAyDQo+IFJfQVhfU0VDX0VSUl9JTVJfSVNS
PTB4MDAwMDBiYmENCj4gUl9BWF9TRUNfRU5HX0NUUkw9MHg4MDAwMmYwZg0KPiBSX0FYX0xCQ19X
QVRDSERPRz0weDAwMDAwMDgxDQo+IA0KPiBJIGNhbiBzZW5kIHRoZSBmdWxsIGR1bXBzIG9yIHRl
c3QgcGF0Y2hlcy4NCg0KUGVvcGxlIHJlcG9ydGVkIHNpbWlsYXIgaXNzdWUgWzFdWzJdLCBhbmQg
d2UgYXJlIGRpZ2dpbmcuDQoNClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC13aXJl
bGVzcy8xOGM1ZTlmYTJmN2I3ZjVlLmY1NTM2MWIxMTdlOTVhYTIuNDYwY2ZkOWZkMTFmNWU5YUBu
b2JhcmEtcGMvDQpbMl0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtd2lyZWxlc3MvQ0FE
cDRybStHbVRqQ29GWHZUOFdwaUxOb2huUkVxZlI5ejc4UGZIMW0ycnhzMDBqTVVRQG1haWwuZ21h
aWwuY29tL1QvI3UNCg0KDQoNCg==
