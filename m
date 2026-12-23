Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013895;
	b=YXnER+G+2fsSS0j/2zbsq1Kax5lAeCjRbzw/rsvQ4cts/4UufxdmiAfNtfZNspbiRvMF
	 72M5czqtlVQRMEgC6IVLQIfY8v76wErsTFl9OZIU853ngAJVtfp/yQKYEhPHeg+0eIG2R
	 tGaV6gk95M71ichS6/AUOXtqzNLZnjg+BlW2i3DMOPjF7OSO6ZRW4QHbkjZRJVVF8q8nn
	 tliJJGIMIp2Aei62Hw0k6+DVMqWwHeJF6DgWVWIAlMezXZmaWjH8klJRVaVDfDPpi4QkD
	 NkAnAO2+c5wwWIbyXVcg0ZKVkqEeariJuKnbHNuk67D4/5ulQFxxdxtZwxSQ7Yf8Ugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013895;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=zldoAeYy9HdVTwyqDdUXnUVW3uVlumxR40DjCBkJuoc=;
	b=I4mbFEeS0TftNqEPjimeZeEY/A/8OpjVfZw/v549OP/L69NpSK4d6eDPxKB8DGNHlpql
	 0hmPawfDGWBP+EkjAI3ZyX35yHx08lmjF3Avs0tEatwFK9c9gVNKn7fHP4dfQKjG88gAH
	 E4MZYDXZRWfTJ1G1f4SSBi8S1Eg627+RhO/9rwl3R80UtbtND4/soxlhq4Ruh6n//DAGN
	 b3BkYkMekn+Konj+p7MfpDVMl3mN17pSrSbcNNc9zBxR9WNyAG7eTfKNOFCiMaVg0QDbP
	 fsAFl0ADQQg/uzSX3L9KA6af6RKkS6aQoPe4x+FZb4CoC4+w4PkHy1GjkkqEaoud4Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=C7VMUDQx;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1167606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1167606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=C7VMUDQx
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BN8I5auC2395048, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798013885; bh=zldoAeYy9HdVTwyqDdUXnUVW3uVlumxR40DjCBkJuoc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=C7VMUDQxG3xkcUIfPXEKEskA10zS4fBKZhlquGD8sqLPyxre8mVx8BAwBpZz4Gpyn
	 UJNWBAmowzZ5S1mHd3j1rNp5fQlkqQvcCEvc+2UhEnDr9gCkO8rpAkMMKfhXkQBL/5
	 YTNCCc4MTemn//RvXNxBh8E9lc/kmUPyiU5QO8Il5mqMVy6wIs6YOs6uRhK4NyOdpi
	 iPJyWomINOtp+pVrdGHnYD+FOEFo/ZU5lSyp6lQfvHB++QtACABNRd673OdogosGmz
	 bplbSj3F2mbugn/mgL/5Gnq8iohDtShvgOIaSPpocGH+5Kr6zN5gCaqObbsQSydme+
	 2/ETkF2lFVH7A==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BN8I5auC2395048
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 23 Dec 2026 16:18:05 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 16:18:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 16:18:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 23 Dec 2026 16:18:05 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Michael Bentlage <Michael.Bentlage@web.de>
CC: Timlee <timlee@realtek.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18 works
Thread-Topic: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18 works
Thread-Index: AQHdkGWu2+7lg6HyMEytsUn87MkajrdnGftg//+1/ICAAK4N2IAAoVIAgAHD1LCAABLUkP//zLYAgACHCHA=
Date: Wed, 23 Dec 2026 08:18:05 +0000
Message-ID: <7073e1848b914718ba04631b27bf379d@realtek.com>
References: <6697c6dd-10c4-4e99-a486-db5c5f3bd2e3@web.de>
 <646e44b1181a4733bbeae96281e65e78@realtek.com>
 <9b2106c2-6f93-4c83-acf6-64f282c46c3b@web.de>
 <1a5224f2eae442f280b71fab84dabb5a@realtek.com>
 <80e6b0a2-716b-4f19-bdca-31972251ca36@web.de>
 <def95e0983694aabb404497e4c1f031f@realtek.com>
 <4e19bcbddaf54fb897ea5169780a8a2f@realtek.com>
 <0dab841f-82d8-439f-98f2-a882137955a0@web.de>
In-Reply-To: <0dab841f-82d8-439f-98f2-a882137955a0@web.de>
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

TWljaGFlbCBCZW50bGFnZSA8TWljaGFlbC5CZW50bGFnZUB3ZWIuZGU+IHdyb3RlOg0KPiBQaW5n
LUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4gd3JvdGU6DQo+ICA+ID4gSSBmb3VuZCBpdCBu
ZWVkcyBzb21lIGNoYW5nZXMgaW4gZHJpdmVyIHNpZGUsIHBsZWFzZSB0ZXN0IFJGVCBbMV0uDQo+
ICA+ID4NCj4gID4gPiBTaW5jZSBjdXJyZW50IGRyaXZlciBjYW4ndCBzdXBwb3J0IDAuMjkuMjku
MTkgd2l0aCByYWRpbyAweDQwLA0KPiAgPiA+IEknZCBjaGFuZ2UgMC4yOS4yOS4xOSB0byBydHc4
ODUyYl9mdy0zLmJpbiAoZnJvbSAtMiB0byAtMykgaW4NCj4gID4gPiBsaW51eC1maXJtd2FyZS4N
Cj4gID4gPg0KPiAgPiA+IFsxXQ0KPiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC13aXJl
bGVzcy8yMDI2MTIyMzAyMDMyNi4yMDY5Mi0xLXBrc2hpaEByZWFsdGVrLmNvbS9ULyN1DQo+ICA+
DQo+ICA+IEFub3RoZXIgcGxhbiBpcyB0byByb2xsYmFjayBwYXJhbWV0ZXJzIGluY2x1ZGluZyBS
RiByYWRpby4gUGxlYXNlDQo+ICA+IHRlc3QgYXR0YWNoZWQgZmlybXdhcmUgd2l0aCBjbGVhbiBk
cml2ZXIgKG5vIGFueSBwYXRjaCkgdG8gc2VlDQo+ICA+IGlmIGl0IGNhbiBhbHNvIHdvcmsgdG8g
eW91Lg0KPiANCj4gSSB0ZXN0ZWQgYm90aCwgYW5kIGJvdGggd29yayBmb3IgbWUuDQo+IA0KPiBT
ZXR1cDoga2VybmVsIDcuMy45LXplbjEsIDUgR0h6IEFQIG9uIGNoYW5uZWwgNDQsIFZIVDgwLCBT
QUUsIHNpZ25hbA0KPiBhYm91dCAtNjcgdG8gLTc1IGRCbSwgcG93ZXIgc2F2ZSBvZmYsIGRyaXZl
ciByZWxvYWRlZCBmb3IgZXZlcnkgYXR0ZW1wdC4NCj4gDQo+IDEpIFJvbGxiYWNrIGZpcm13YXJl
IHdpdGggY2xlYW4gZHJpdmVyIChpbi10cmVlLCBubyBwYXRjaCkNCj4gDQo+ICAgICBmaXJtd2Fy
ZSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZXN1bHQNCj4gICAgIDAuMjkuMjkuMTkg
cm9sbGJhY2sgICAgICAgICAgICAgICAgICAgIDQvNCBjb25uZWN0ZWQNCj4gICAgIDAuMjkuMjku
MTkgZnJvbSBsaW51eC1maXJtd2FyZSAgICAgICAgIDAvMiBjb25uZWN0ZWQNCj4gICAgIDAuMjku
MjkuMTggICAgICAgICAgICAgICAgICAgICAgICAgICAgIDIvMiBjb25uZWN0ZWQNCj4gICAgIDAu
MjkuMjkuMTkgMDItYmIgKHlvdXIgZmlyc3Qgc2V0KSAgICAgIDIvMiBjb25uZWN0ZWQNCj4gDQo+
IFRoZSByb2xsYmFjayBmaWxlIHdhcyBsb2FkZWQgYXMgZXhwZWN0ZWQ6IGZpcm13YXJlIDAuMjku
MjkuMTkNCj4gKGI2NTM5NmRmKSwgQkIgMjgsIHJhZGlvIEEgMzIsIE5DVEwgMGEsIFRYUFdSIDQz
LCBQV1JfVFJLIDMyLA0KPiBSRUdEIDAwIDQ5IDAwIDMzLg0KPiANCj4gMikgUkZUIGRyaXZlciBw
YXRjaA0KPiANCj4gSSBhcHBsaWVkIHRoZSBwYXRjaCB0byB0aGUgcnR3ODkgc291cmNlcyBvZiA3
LjMuOS16ZW4xLiBPbmx5IHRoZSBlbnVtIGluDQo+IGNvcmUuaCBuZWVkZWQgYSBtYW51YWwgY2hh
bmdlLCBiZWNhdXNlIHRoZSBsYXN0IGVudHJpZXMgZGlmZmVyIGZyb20NCj4gcnR3LW5leHQuDQo+
IA0KPiAgICAgZHJpdmVyICAgICAgICAgICAgZmlybXdhcmUgICAgICAgICAgICAgICAgICAgICAg
ICAgcmVzdWx0DQo+ICAgICBwYXRjaGVkICAgICAgICAgICAwLjI5LjI5LjE5IGZyb20gbGludXgt
ZmlybXdhcmUgICA0LzQgY29ubmVjdGVkDQo+ICAgICBwYXRjaGVkICAgICAgICAgICAwLjI5LjI5
LjE4ICAgICAgICAgICAgICAgICAgICAgICAyLzIgY29ubmVjdGVkDQo+ICAgICBwYXRjaGVkICAg
ICAgICAgICAwLjI5LjI5LjE5IHJvbGxiYWNrICAgICAgICAgICAgICAyLzIgY29ubmVjdGVkDQo+
ICAgICBpbi10cmVlICAgICAgICAgICAwLjI5LjI5LjE5IGZyb20gbGludXgtZmlybXdhcmUgICAw
LzIgY29ubmVjdGVkDQo+ICAgICBzYW1lIGJ1aWxkLCAgICAgICAwLjI5LjI5LjE5IGZyb20gbGlu
dXgtZmlybXdhcmUgICAwLzIgY29ubmVjdGVkDQo+ICAgICAgIHdpdGhvdXQgcGF0Y2gNCj4gDQo+
IFRoZSBkZWJ1ZyBsb2cgc2hvd3MgX3Rzc2lfYWxpbWVudGtfdjEgd2l0aCAwLjI5LjI5LjE5IGFu
ZA0KPiBfdHNzaV9hbGltZW50a192MCB3aXRoIDAuMjkuMjkuMTguDQoNClRoYW5rcyBmb3IgdGhl
IGRldGFpbCB0ZXN0aW5nLiA6KQ0KDQo+IA0KPiBPbmUgb2JzZXJ2YXRpb246IHRoZSBwYXRjaGVk
IGRyaXZlciBhbHNvIHVzZXMgdGhlIHYxIGZsb3cgd2l0aCB0aGUNCj4gcm9sbGJhY2sgZmlybXdh
cmUsIGFzIGJvdGggZmlsZXMgaGF2ZSB2ZXJzaW9uIDAuMjkuMjkuMTkuIFNvIHRoZSBvbGQgUkYN
Cj4gcGFyYW1ldGVycyAocmFkaW8gQSAzMikgcnVuIHdpdGggdGhlIG5ldyBUU1NJIGFsaWdubWVu
dC4gSXQgY29ubmVjdGVkDQo+IGhlcmUgKDIvMiksIGJ1dCBJIGNhbid0IGp1ZGdlIHdoZXRoZXIg
dGhpcyBjb21iaW5hdGlvbiBpcyBmaW5lLg0KDQpUaGUgY29tYmluYXRpb24gaXMgbm90IGV4cGVj
dGVkLiBJIHdpbGwgYXZvaWQgdGhhdC4gDQoNCkN1cnJlbnRseSB0aGUgZXhpc3RpbmcgY2hlY2tp
bmcgY29kZSBvZiB2ZXJzaW9uIGlzIG9ubHkgZm9yIGZpcm13YXJlDQp2ZXJzaW9uLCBubyBSRiB2
ZXJzaW9uLCBzbyBpdCBsb29rcyBhIGJpdCB3ZWlyZC4gDQoNCj4gDQo+IFRocm91Z2hwdXQgd2l0
aCBpcGVyZjMsIG1lYW4gb2YgMiBydW5zIGVhY2gsIGRvd24vdXAgaW4gTWJpdC9zOg0KPiANCj4g
ICAgIGRyaXZlciAgICBmaXJtd2FyZSAgICAgICAgICAgICAgICA1IEdIeiAgICAgICAgMi40IEdI
eg0KPiAgICAgcGF0Y2hlZCAgIDAuMjkuMjkuMTkgICAgICAgICAgICAgIDE1MiAvIDEyMCAgICAz
MyAvIDUyDQoNCk5vdCBzdXJlIHRoZSAiMTIwIiBpcyBvY2Nhc2lvbmFsLCBvciBwZXJzaXN0ZW50
PyANCkp1c3Qgc29uZGVyIGlmIG5ldyBSRiBwYXJhbWV0ZXIgcGVyZm9ybXMgYmV0dGVyIHRocm91
Z2hwdXQ/DQoNCj4gICAgIHBhdGNoZWQgICAwLjI5LjI5LjE4ICAgICAgICAgICAgICAxNTAgLyA5
OCAgICAgLQ0KPiAgICAgaW4tdHJlZSAgIDAuMjkuMjkuMTkgcm9sbGJhY2sgICAgIDE1MCAvIDg5
ICAgICAzMCAvIDU5DQo+IA0KPiBXaXRoIG9ubHkgMiBydW5zIGVhY2gsIEkgd291bGQgbm90IHJl
YWQgbXVjaCBpbnRvIHRoZSBkaWZmZXJlbmNlcy4gVGhlcmUNCj4gd2VyZSBubyBydHc4OSBlcnJv
cnMgaW4gdGhlIGtlcm5lbCBsb2cuDQo+IA0KPiBGb3IgdGhlIFJGVCBwYXRjaCAodGVzdGVkIG9u
IDcuMy45IGFzIGRlc2NyaWJlZCBhYm92ZSk6DQo+IA0KPiBUZXN0ZWQtYnk6IE1pY2hhZWwgQmVu
dGxhZ2UgPE1pY2hhZWwuQmVudGxhZ2VAd2ViLmRlPg0KPiANCj4gT25lIGNvcnJlY3Rpb24gdG8g
bXkgbWFpbCB3aXRoIHRoZSByYWRpbyBBIGJpc2VjdDogdGhlIEFQIHdhcyBvbg0KPiBjaGFubmVs
IDM2IGR1cmluZyB0aGF0IHJ1biwgbm90IG9uIGNoYW5uZWwgNTIuIFNvIDAuMjkuMjkuMTkgaGFz
IGZhaWxlZA0KPiBoZXJlIG9uIGNoYW5uZWxzIDM2LCA0NCBhbmQgNTIuDQo+IA0KPiBUaGFuayB5
b3UgdmVyeSBtdWNoIGZvciB0YWtpbmcgdGhlIHRpbWUgdG8gbG9vayBpbnRvIG15IGlzc3VlLCBh
bmQgZm9yDQo+IHRoZSBxdWljayBmaXghDQoNClRoYW5rcyBmb3IgeW91IHF1aWNrIHRlc3Qgc28g
dGhhdCB0aGUgc29sdXRpb24gY2FuIHNldHRsZSBkb3duIHF1aWNrbHkuDQoNClBpbmctS2UNCg0K
