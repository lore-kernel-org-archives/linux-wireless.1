Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336019;
	b=2zPuzP+UkiOJMOBfngCFt2WD39WGnVEz4Y7NC5OKdT0378PcgyOGoET/aKV+/bbe6tuk
	 OTPCxxM5NfVkjjDOST9pM9mg+FhvKHVZKVugEzNNg8eGOi0A5EvvY3ZVhygvC/mnr4f1l
	 c18z3B3OhTxq6YBZC5F/XZGq83W2MB30/HCEeHmXelBxKOpCNPd3DFGCtM3OB4B69X0c9
	 SY1EbGJfQR+Z0I4a4a5d9e7Ic5BAD00kgbqWaxIhSuXr3x5QPVUoHCJkpyoWnf0G7AEvP
	 ODCVgjqvZ2sJ922JdzAqTZtEQ4Ssr+SuHmmyMbWBBAX0q7Os/9VGZbncc5ZJHmxvYhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336019;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=e/8fmgXHUycwamkm87p7nXetElL4U2FwW2/txbtLpcY=;
	b=Z4o0sfdyQ/NS5LdReL0RscHSWUyKQ6rF3yxStrMzJb2uXVaDrmfYZaOZXCjg2joD4ma9
	 abRDDtujl79mbskV/NoI12F2flUXR6HnyA6XueBWvvFZcQ9CyGdqOG5YuqIHfJzRkA4CI
	 ifkhxj8NuUE2sSNXkApKdyJiB2ZZamJhnVfrIH9/HpwJfqhn26cVePKtbFbfNOI3v+c8i
	 gG0Aevc4naoWhHBAjzFLPB//+wyR6KhhaeFGIA8LdAtYXz1dFCCIG52FgoyDfiVAsr9cW
	 1116delsylCtdeX1+/3w9e51hDW0rIBbuVEqcsZU809Cl6ew1w9tO2DpX/e6ohe/3kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=PzJzxIW+;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDDF606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFDDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=PzJzxIW+
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BFC0DY903979626, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797336013; bh=e/8fmgXHUycwamkm87p7nXetElL4U2FwW2/txbtLpcY=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=PzJzxIW+gauF//hijPIPtNTZ8iCMl18GJ8AtcWliFiD5XPElf/dAUUHozpDNWArgv
	 nuRvCCu+Ba2RIAc7xdjq48LVVppI6GlOWsm7hpcQg/8CNdWwhNyzsZ989ktzBvuDHg
	 zYDWIHdysXHiEQs1ERZTdobVjhyOZ/3UtyG5L1zRMBlS3f9teG6W+qBKfWXF+QZ1Lz
	 KdQaZ7PT2+Oc6K9z+RNb3jq8WMNLZgbEhOlQKPOYa4aKg6PxOOftUXPCFYVU4Bqrby
	 EQqtF04wN7TpVAAUqnwvAn/mFPBZ3xDx3+xq8g2d/yBb7BfVun/SCmncDhe28WS5BZ
	 0b6+kYDgf1xhw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BFC0DY903979626
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 15 Dec 2026 20:00:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 20:00:13 +0800
Received: from RTKEXHMBS03.realtek.com.tw (10.21.1.53) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 20:00:13 +0800
Received: from RTKEXHMBS03.realtek.com.tw ([::1]) by
 RTKEXHMBS03.realtek.com.tw ([fe80::8451:22aa:4043:1ecd%9]) with mapi id
 15.02.2562.058; Tue, 15 Dec 2026 20:00:13 +0800
From: Zong-Zhe Yang <kevin_yang@realtek.com>
To: Andrea Pesaresi <andreapesaresi82@gmail.com>, Ping-Ke Shih
	<pkshih@realtek.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next v2] wifi: rtw89: run RF calibration after a
 channel switch
Thread-Topic: [PATCH rtw-next v2] wifi: rtw89: run RF calibration after a
 channel switch
Thread-Index: AQHdjGcw7GHcrRNdNUSFAZhcUSh1jrddNpkAgADHYUA=
Date: Tue, 15 Dec 2026 12:00:13 +0000
Message-ID: <fc40c6161e5f4ffeab0912bb6d1a72be@realtek.com>
References: <20261215073614.2273048-1-andreapesaresi82@gmail.com>
 <CAJnxiU9SErKRdR2o1+XmNVLcOu9qS_E7RetizdG9wG-P+kVNQA@mail.gmail.com>
In-Reply-To: <CAJnxiU9SErKRdR2o1+XmNVLcOu9qS_E7RetizdG9wG-P+kVNQA@mail.gmail.com>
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

QW5kcmVhIFBlc2FyZXNpIDxhbmRyZWFwZXNhcmVzaTgyQGdtYWlsLmNvbT4gd3JvdGU6DQo+IA0K
PiB2MiBpcyBub3cgdGVzdGVkIGluIHN0YXRpb24gbW9kZSB0b28sIHdpdGggdGhlIHNhbWUgY2hh
bmdlIG9uIHRoZQ0KPiBvdXQtb2YtdHJlZSBtb3Jyb3duci9ydHc4OSBkcml2ZXIgYW5kIGtlcm5l
bCA3LjAuDQo+IA0KPiBSVEw4ODUyQ1UgYXQgODAgTUh6LCBBUCBtb3ZlZCBiZXR3ZWVuIGNoYW5u
ZWxzIDM2IGFuZCAxMDAgd2l0aCBjaGFubmVsDQo+IHN3aXRjaCBhbm5vdW5jZW1lbnRzLCBmaXZl
IHN3aXRjaGVzIGluIGEgcm93Og0KPiANCj4gICB1cGxpbmsgVENQIGJlZm9yZSwgb24gY2hhbm5l
bCAzNjogICAgICAgICAgIDg5NS04OTkgTWJpdC9zLCBIRS1NQ1MgMTENCj4gICBhZnRlciB0aGUg
Zmlyc3Qgc3dpdGNoLCBvbiBjaGFubmVsIDEwMDogICAgIDg4NCBNYml0L3MsIEhFLU1DUyAxMQ0K
PiAgIGFmdGVyIHRoZSBsYXN0IHN3aXRjaCwgb24gY2hhbm5lbCAxMDA6ICAgICAgODk3IE1iaXQv
cywgSEUtTUNTIDExDQo+IA0KPiBUaGUgc3RhdGlvbiBhc3NvY2lhdGVkIG9ubHkgb25jZSwgYmVm
b3JlIHRoZSBmaXJzdCBzd2l0Y2gsIGFuZCBkaWFnX3JmDQo+IHNob3dzIG9uZSBuZXcgUkYgY2Fs
aWJyYXRpb24gZW50cnkgcGVyIHN3aXRjaC4gSSBkaWQgbm90IG1lYXN1cmUgb24NCj4gY2hhbm5l
bCAzNiBhZnRlciBhIHN3aXRjaC4gT24gcnR3LW5leHQgaXRzZWxmIHYyIGlzIHN0aWxsIGJ1aWxk
IHRlc3RlZA0KPiBvbmx5Lg0KPiANCj4gDQo+IElsIGdpb3JubyBtYXIgMTUgZGljIDIwMjYgYWxs
ZSBvcmUgMDg6MzcgQW5kcmVhIFBlc2FyZXNpDQo+IDxhbmRyZWFwZXNhcmVzaTgyQGdtYWlsLmNv
bT4gaGEgc2NyaXR0bzoNCj4gPg0KPiA+IEEgc3RhdGlvbiBydW5zIHRoZSBSRiBjYWxpYnJhdGlv
biBvZiBpdHMgY2hhbm5lbCB3aGVuIGl0IGFzc29jaWF0ZXMuDQo+ID4gV2hlbiB0aGUgQVAgbW92
ZXMgdGhlIEJTUyB3aXRoIGEgY2hhbm5lbCBzd2l0Y2ggYW5ub3VuY2VtZW50LA0KPiBtYWM4MDIx
MQ0KPiA+IHJlYXNzaWducyB0aGUgY2hhbm5lbCBjb250ZXh0IG9mIHRoZSBsaW5rIGFuZCBydHc4
OSBvbmx5IHNldHMgdGhlIG5ldw0KPiA+IGNoYW5uZWwsIHNvIHRoZSBsaW5rIGtlZXBzIHRyYW5z
bWl0dGluZyB3aXRob3V0IGEgY2FsaWJyYXRpb24gZm9yIGl0Lg0KPiA+DQo+ID4gV2l0aCBhbiBS
VEw4ODUyQ1UgZm9sbG93aW5nIGFuIEFQIGZyb20gY2hhbm5lbCAxMDAgdG8gMzYgYW5kIGJhY2sg
dG8NCj4gPiAxMDAsIGJvdGggYXQgODAgTUh6LCB1cGxpbmsgVENQIGRyb3BwZWQgZnJvbSA3MzQg
dG8gMTA1IE1iaXQvcyBhbmQgdGhlDQo+ID4gQVAgcmVjZWl2ZWQgSEUtTUNTIDEgaW5zdGVhZCBv
ZiBIRS1NQ1MgOS4gSXQgc3RheWVkIHNvIHVudGlsIHRoZQ0KPiA+IHN0YXRpb24gcmVhc3NvY2lh
dGVkLiBSdW5uaW5nIHRoZSBjYWxpYnJhdGlvbiBvbiB0aGUgc2FtZSBhc3NvY2lhdGlvbg0KPiA+
IHRocm91Z2ggdGhlIGRpYWdfcmYgZGVidWdmcyBlbnRyeSBicm91Z2h0IGl0IGJhY2sgdG8gNjM0
IE1iaXQvcyBhbmQNCj4gPiBIRS1NQ1MgOS4gQSBzZWNvbmQgY2xpZW50IG9uIGFub3RoZXIgY2hp
cHNldCBrZXB0IGl0cyByYXRlIHRocm91Z2ggdGhlDQo+ID4gc2FtZSBjaGFubmVsIHN3aXRjaGVz
Lg0KPiA+DQo+ID4gUnVuIHRoZSBSRiBjYWxpYnJhdGlvbiBvZiB0aGUgbGluayBvbmNlIGl0cyBj
aGFubmVsIGNvbnRleHQgaXMNCj4gPiByZWFzc2lnbmVkLCBhcyBvbiBhc3NvY2lhdGlvbi4NCj4g
Pg0KPiA+IFdpdGggdGhpcyBjaGFuZ2UgdGhlIHNhbWUgY2hhbm5lbCBzd2l0Y2hlcyBsZWF2ZSB1
cGxpbmsgYXQgNjQ5IE1iaXQvcw0KPiA+ICg2MzggYmVmb3JlIHRoZW0pIHdpdGggSEUtTUNTIDks
IGFuZCB0aGUgUkYgY2FsaWJyYXRpb24gaGlzdG9yeSBzaG93cyBhDQo+ID4gbmV3IGVudHJ5IGZv
ciBjaGFubmVsIDM2IGFuZCBmb3IgY2hhbm5lbCAxMDAuDQo+ID4NCj4gPiBGaXhlczogZWRiYTNm
MTA3ODQ0ICgid2lmaTogcnR3ODk6IGltcGxlbWVudCBjaGFubmVsIHN3aXRjaCBzdXBwb3J0IikN
Cj4gPiBTaWduZWQtb2ZmLWJ5OiBBbmRyZWEgUGVzYXJlc2kgPGFuZHJlYXBlc2FyZXNpODJAZ21h
aWwuY29tPg0KPiA+IC0tLQ0KPiA+DQo+ID4gTm90ZXM6DQo+ID4gICAgIHYyOg0KPiA+ICAgICAg
LSBydW4gdGhlIGNhbGlicmF0aW9uIGZyb20gdGhlIGNhbGxlciBpbiBtYWM4MDIxMS5jLA0KPiA+
ICAgICAgICBydHc4OV9vcHNfc3dpdGNoX3ZpZl9jaGFuY3R4KCksIGluc3RlYWQgb2YNCj4gPiAg
ICAgICAgcnR3ODlfY2hhbmN0eF9vcHNfcmVhc3NpZ25fdmlmKCkgKFpvbmctWmhlKQ0KPiA+ICAg
ICAgLSBkcm9wICJjaGFuOiIgZnJvbSB0aGUgc3ViamVjdCBhY2NvcmRpbmdseQ0KPiA+DQo+ID4g
ICAgIFRoZSBmaWd1cmVzIGFib3ZlIHdlcmUgbWVhc3VyZWQgd2l0aCB2MSBpbiBzdGF0aW9uIG1v
ZGUsIG9uIHRoZQ0KPiA+ICAgICBvdXQtb2YtdHJlZSBtb3Jyb3duci9ydHc4OSBkcml2ZXIgYW5k
IGtlcm5lbCA3LjAuIHYyIG1ha2VzIHRoZSBzYW1lDQo+IGNhbGwNCj4gPiAgICAgYXQgdGhlIHNh
bWUgcG9pbnQsIHNpbmNlIHJ0dzg5X29wc19zd2l0Y2hfdmlmX2NoYW5jdHgoKSBpcyB0aGUgb25s
eQ0KPiA+ICAgICBjYWxsZXIgb2YgcnR3ODlfY2hhbmN0eF9vcHNfcmVhc3NpZ25fdmlmKCksIGJ1
dCB2MiBpdHNlbGYgaXMgYnVpbGQNCj4gPiAgICAgdGVzdGVkIG9ubHkuIEEgY2hhbm5lbCBzd2l0
Y2ggaW4gQVAgbW9kZSBnb2VzIHRocm91Z2ggdGhlIHNhbWUNCj4gZnVuY3Rpb24sDQo+ID4gICAg
IGFuZCBJIGRpZCBub3QgdGVzdCBpdC4NCj4gPg0KPiA+ICBkcml2ZXJzL25ldC93aXJlbGVzcy9y
ZWFsdGVrL3J0dzg5L21hYzgwMjExLmMgfCAyICsrDQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAyIGlu
c2VydGlvbnMoKykNCj4gPg0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC93aXJlbGVzcy9y
ZWFsdGVrL3J0dzg5L21hYzgwMjExLmMNCj4gYi9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVr
L3J0dzg5L21hYzgwMjExLmMNCj4gPiBpbmRleCBhZWEwNjI3MmIuLjAxMGQ1Njk4YiAxMDA2NDQN
Cj4gPiAtLS0gYS9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L21hYzgwMjExLmMN
Cj4gPiArKysgYi9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L21hYzgwMjExLmMN
Cj4gPiBAQCAtMTUyOCw2ICsxNTI4LDggQEAgaW50IHJ0dzg5X29wc19zd2l0Y2hfdmlmX2NoYW5j
dHgoc3RydWN0DQo+IGllZWU4MDIxMV9odyAqaHcsDQo+ID4gICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZXBsYWNlKTsNCj4gPiAgICAgICAgICAg
ICAgICAgaWYgKHJldCkNCj4gPiAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gcmV0Ow0K
PiA+ICsNCj4gPiArICAgICAgICAgICAgICAgcnR3ODlfY2hpcF9yZmtfY2hhbm5lbChydHdkZXYs
IHJ0d3ZpZl9saW5rKTsNCj4gPiAgICAgICAgIH0NCj4gPg0KPiA+ICAgICAgICAgcmV0dXJuIDA7
DQo+IA0KDQpMb29rcyBnb29kIHRvIG1lLg0KDQpSZXZpZXdlZC1ieTogWm9uZy1aaGUgWWFuZyA8
a2V2aW5feWFuZ0ByZWFsdGVrLmNvbT4NCg0K
