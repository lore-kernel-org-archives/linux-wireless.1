Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019981;
	b=f8zlI9T+bHQlEQA68rSP0QdZvuD4+Gs/8dgXs9g/dfDHW5IlXA5IBS+iyEQ+2Q+0cTuD
	 1g9hTQval6rJYAoC3WL3njqDfLLbUvSJcF8fSInGLbHbfkhcyvlWcXCLBVzJJDdtluOow
	 PUCVmuNT8v1I07HJu5O+Rfd402BuanHbivl+MJyfSAvfwd0L9OFrM4jqG5UBnqcyl9dkL
	 yo1I76QFnpyPApMMAVWYZoSLx+FrL3d9fsFM8ueRPogoJ14w0kF1ufpByDrhS5BbtfiK+
	 LLAVLAv4rP6e8bbvrjmhBFC79Cp7rESnSWbZoAYaVITJ7Wz9aEdJBSiEXQ5MhXFmF/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019981;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GsarpnzmFutYWGfC+85InXARdbZKx8Fm5fPazMa0kA0=;
	b=NIf0te9WxXJxHKQipVbIzWg0JecWY55x6kFXJl9aA2IQVVGRgKmCs4NBKb4o79wEyj6k
	 Is9drb3YnsOUiHQLx1bNCDJymwG9lqGvXOjcwJQG77nSPXUZBO+Onha7j2KHHskpLFiOL
	 9PskVQx0TMBuJPkLCayW7sRttISqbmT2LBtuNrBqUFcIe02Or8WKoL5VOCOtZ7j+KLl3M
	 GDov8yfEdDAMBrVK9410kr8I4p/q2mdesyStapShcnFjXLX2+RcnPgCx5c4/M+AFeDoFV
	 n9VfRj7x28lspARDahdoCfBLH6InwGF97yK4YJ6y6P98QFJuqzL8MLOEJ9StcxXopZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=NkkAKtjf;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1154606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 06:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1154606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=NkkAKtjf
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU6QGHp83110743, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796019976; bh=GsarpnzmFutYWGfC+85InXARdbZKx8Fm5fPazMa0kA0=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=NkkAKtjfggPdTHce+lbgeBNlfvG8/sS9b29EOpfrkNCbqT7Dt5QaEwXZWpZmqcEtx
	 W4N79VhzYXl/GVCb5txqRWmQzVpZEilJLFJa+RfLfbbPN6NjAIMI617rIIo5lhtdF0
	 EbcOPChpvZdKNFgNB6Wisy/9HVzdObcR8GeotQw/51jd+EtQfYKB+e+yZNqIfRryBB
	 SlHjmpvcS+O726dxEnWra/a5k5MDemfO740hFoWsQMflOAXDz3X1+W/W9RIrrmZhQu
	 kN8FA0s3YjNamQNgew6GTOAl+pAzsohaa0vWik/AXg3KML0S/Rhmaf1YFeMqZ/AJUP
	 NcQpGQjFyR39g==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU6QGHp83110743
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 14:26:16 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 14:26:16 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 14:26:16 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: RE: [PATCH rtw-next] wifi: rtw89: 8922a: redo channel RFK on a bad
 DPK result
Thread-Topic: [PATCH rtw-next] wifi: rtw89: 8922a: redo channel RFK on a bad
 DPK result
Thread-Index: AQHde4Gkl+Il4QXrZkCYQX08Pr8Px7dBgQ+ggALG14CAAeLIMA==
Date: Mon, 30 Nov 2026 06:26:16 +0000
Message-ID: <31b6a0c046fc4d6ea53b967c965abca5@realtek.com>
References: <20261123193413.71430-1-pepe.schlehofer@gmail.com>
 <e743abd631724374b35f7789143c11e7@realtek.com>
 <20261129091753.6977-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261129091753.6977-1-pepe.schlehofer@gmail.com>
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

Sm9zZWYgU2NobGVob2ZlciA8cGVwZS5zY2hsZWhvZmVyQGdtYWlsLmNvbT4gd3JvdGU6DQo+IFBp
bmctS2UgU2hpaCA8cGtzaGloQHJlYWx0ZWsuY29tPiB3cm90ZToNCj4gPiBDYW4geW91IHRyeSBp
ZiBhbnkgZGlmZmVyZW5jZSBmcm9tIGF0dGFjaGVkIG5ld2VyIGZpcm13YXJlPw0KPiANCj4gWWVz
LCBhbmQgcGF0aCBCIHN0aWxsIGNvbWVzIG91dCBiYWQuIFdpdGggNDAgQVAgc3RhcnRzIHBlciBm
aXJtd2FyZSwNCj4gMC4zNS44MC4zIGdhdmUgNCBiYWQgc3RhcnRzIGFuZCAwLjM1LjEyNC4xIGdh
dmUgMy4gSSBhbSBzZW5kaW5nIHlvdSB0aGUNCj4gbG9ncyBvZiB0aHJlZSBiYWQgc3RhcnRzIGFu
ZCBvbmUgZ29vZCBzdGFydCB3aXRoIDAuMzUuMTI0LjEgb2ZmLWxpc3QuDQo+IFRoZSBSRUFETUUg
aW4gdGhlIGFyY2hpdmUgc2F5cyBob3cgdGhleSB3ZXJlIG1hZGUuDQoNClRoYW5rcyBmb3IgdGhl
IGxvZ3MuDQoNCj4gDQo+IFlvdXIgZmlsZSBpcyBmb3JtYXQgNSwgYW5kIEkgbG9hZGVkIGl0IHVu
ZGVyIHRoZSBmdy00IG5hbWUgd2l0aA0KPiBtb3Jyb3duci9ydHc4OSwgYmVjYXVzZSB0aGUgcnR3
ODkgaW4gNy4yIGxhY2tzIHRoZSBmaXJtd2FyZSBmZWF0dXJlDQo+IGNoZWNrcyBmb3IgdGhpcyB2
ZXJzaW9uLiBJcyB0aGF0IGEgdmFsaWQgdGVzdD8gDQoNClllcy4gSXQgaXMgb2theS4gDQoNCj4g
VGhlIGRyaXZlciBhbHNvIGRyb3BzIHRoZQ0KPiBEQUNLIHJlcG9ydHMgKCJ1bmV4cGVjdGVkIFJG
SyBmdW5jIDIgcmVwb3J0IGxvZyB3aXRoIGxlbmd0aCAxMTciKSwgbWF5YmUNCj4gZm9yIHRoZSBz
YW1lIHJlYXNvbi4gV2hpY2ggZGVidWcgbWFzayB3b3VsZCBoZWxwIHlvdSBtb3N0Pw0KDQpDdXJy
ZW50bHksIEkgb25seSBhc2sgUlRXODlfREJHX1JGSyAoeW91IHR1cm4gaXQgb24gYWxyZWFkeSku
DQpMZXQgUkZLIGV4cGVydHMgY2hlY2sgdGhlIGxvZyB0byBzZWUgaWYgdGhleSBuZWVkIG1vcmUu
DQoNCj4gDQo+ID4gSXMgaXQgbmVjZXNzYXJ5IHRvIHJlZG8gd2hvbGUgY2FsaWJyYXRpb24/IENh
biBpdCBqdXN0IHJlZG8gRFBLPw0KPiANCj4gSSBoYXZlIG5vdCB0cmllZCByZWRvaW5nIG9ubHkg
RFBLLiBBIGZ1bGwgY2hhbm5lbCBSRksgZml4ZWQgZXZlcnkgYmFkDQo+IHN0YXJ0IEkgcmV0cmll
ZCBzbyBmYXIuIEkgY2FuIHRlc3QgRFBLIGFsb25lIGlmIHlvdSB0aGluayBpdCBzaG91bGQgYmUN
Cj4gZW5vdWdoLg0KPiANCj4gSSB3aWxsIHRha2UgeW91ciBjb2RlIGNvbW1lbnRzIGludG8gdjIg
b25jZSB3ZSBrbm93IHdoaWNoIGZpeCBpcyByaWdodC4NCg0KV2UgY2FuIHdhaXQgYSB3aGlsZSBm
b3IgYW5hbHlzaXMuDQoNCg0KQnkgdGhlIHdheSwgY2FuIHlvdSB0cnkgc3RhdGlvbiBtb2RlIHRv
IHNlZSBpZiBpdCBoYXMgc2ltaWxhciBzeW1wdG9tPw0KDQpQaW5nLUtlDQoNCg==
