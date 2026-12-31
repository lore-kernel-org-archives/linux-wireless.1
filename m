Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683792;
	b=ltRZJMo8J3ptRC7FVDPUuxJ7GQQW6eodkUVfxnI2dLMUWNZqwVkctl1gz6RtPrxC/xO1
	 W+SksTAZbP2/aKepY97dy/yyDgaNX01Ut7GZpqgXVNGZAS0+vE5sBOSm6p6f7YAR43EUy
	 NP5sjHW1pHq5wOaDAF3CaDRkpZh34cEvdUumsIYYA/vfT2rJixnof1jBEkY64TbJt5LuF
	 XJayxvkr6LMiqhHUP20b52vb1SmvfBYMT812bxBPwLQvBKNMqMHUfeDrxYCRAK+BmDiAT
	 pXEGRkXLb7JLqtrQvu1DXwrikwuwjWK1q1rfTrf4Vu485rju7C8f1+T/3NKCwyGwNuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683792;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=1Jt20og7mLtkaPnnSEy+gACIU9U1mXDcP5iHUhID2mw=;
	b=dlW0kWxAKt3P3yQv2+Xd8irfXAIPVGb9BgZ4YQlvhdNdbYZIm2IXZKTvmWhJf10IgeZS
	 6QMRciJrQC7a6WAh9D/Y1HPAlmsdp9z1/C8pa/B42mHSQ43+OiwDBZJ2gvBaS5kgQCXn4
	 p5HYDXQ+6Yb0xvSbD20xMrIMR4M+goO0abiiz+AbTmfzKDIA1VgjIzgP1r5K9wspsfEyL
	 5hm1qpsIpCTaOIL83cUe4YaRM2AsDGPoCOACxVj560CHbbWE0KkTStAKMEcBSNKFWrlef
	 tGDnTtKAcljHmvTvUcIbvRlvuBtUwBI9KlT3ReTUvpsipnrqMIlNXt942SY7McAN39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gXUuH4oa;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFAA606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 02:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CFAA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gXUuH4oa
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV2MSAn8464496, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798683748; bh=1Jt20og7mLtkaPnnSEy+gACIU9U1mXDcP5iHUhID2mw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=gXUuH4oa9oMWf8IlglLSPPTGhSly/ce86qQpr8h6XmlyWZy13p+ZfuKcXrAAz43SS
	 SVXSDRa8rMHPYs4dfLCiA+9M+FadH5FTDXsvsE1zFmGMbR9FtYCHNuIpYOrZyh9PmW
	 5DTG//kRL6FCEofva6ZePTMbjasrWbQejovyzjPx7cqxZljOX9N63w9JW9DG1HLGUu
	 cuU+nq8HL/pUMcrl4pgsysGyEHUfujHmvnJG/8VDYi4RQY1NKFTajTNOXs2vti3iYc
	 YYr5q935uGxQ3jWTEwfa39zoDLeYCGViSJCqpyqHJYXp0xvgvQ+3rL7AG6ghLrBo/L
	 QwAI1037zAvpQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV2MSAn8464496
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 10:22:28 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 10:22:28 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 10:22:28 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Luka Gejak <luka.gejak@linux.dev>, Abdelmalek AMIR HASSEN
	<abdelmalek.amirhassen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: 8822ce: disable PCIe completion
 timeout
Thread-Topic: [PATCH rtw-next] wifi: rtw88: 8822ce: disable PCIe completion
 timeout
Thread-Index: AQHdl6H1Bz8pak4Sek64fsq20vASHrd027kAgAAyowCAAUix8P//gY4AgACNB7D//3vRgIAAh7bg
Date: Thu, 31 Dec 2026 02:22:27 +0000
Message-ID: <e2d7e4573e14494faa1292f4b7d7fe5d@realtek.com>
References: <B1681D09-C553-4E77-B410-0E7C29DACBE0@linux.dev>
 <20261230133000.7908-1-abdelmalek.amirhassen@gmail.com>
 <1433eed1441741b9a3840af0783ff988@realtek.com>
 <881D4C96-9534-4C76-A7C9-1672B11E5EBD@linux.dev>
 <c695a64a710c4455901c4c1aa765bce7@realtek.com>
 <DC48EB56-5382-4DED-AFC9-19D0D69AF739@linux.dev>
In-Reply-To: <DC48EB56-5382-4DED-AFC9-19D0D69AF739@linux.dev>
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

THVrYSBHZWphayA8bHVrYS5nZWpha0BsaW51eC5kZXY+IHdyb3RlOg0KPiBPbiBEZWNlbWJlciAz
MSwgMjAyNiAyOjU5OjMyIEFNIEdNVCswMTowMCwgUGluZy1LZSBTaGloDQo+IDxwa3NoaWhAcmVh
bHRlay5jb20+IHdyb3RlOg0KPiA+DQo+ID5MdWthIEdlamFrIDxsdWthLmdlamFrQGxpbnV4LmRl
dj4gd3JvdGU6DQo+ID4+IE9uIERlY2VtYmVyIDMxLCAyMDI2IDI6MjM6MDMgQU0gR01UKzAxOjAw
LCBQaW5nLUtlIFNoaWgNCj4gPj4gPHBrc2hpaEByZWFsdGVrLmNvbT4gd3JvdGU6DQo+ID4+ID5B
YmRlbG1hbGVrIEFNSVIgSEFTU0VOIDxhYmRlbG1hbGVrLmFtaXJoYXNzZW5AZ21haWwuY29tPiB3
cm90ZToNCj4gPj4gPj4gSGkgTHVrYSwNCj4gPj4gPj4NCj4gPj4gPj4gVGhhbmtzIGZvciB0aGUg
cmV2aWV3Lg0KPiA+PiA+Pg0KPiA+PiA+PiA+IFdoaWNoIFBDSSBJRCBkb2VzIHlvdXIgTGVub3Zv
IGhhdmU/DQo+ID4+ID4+DQo+ID4+ID4+IDEwZWM6YzgyMiwgc3Vic3lzdGVtIDE3YWE6YzEyMy4N
Cj4gPj4gPj4NCj4gPj4gPj4gPiBEbyB3ZSBrbm93IGlmIHRoaXMgYWZmZWN0cyBSVEw4ODIyQ0Ug
aW4gZ2VuZXJhbCBvciBvbmx5IGNlcnRhaW4NCj4gPj4gPj4gPiBwbGF0Zm9ybXM/DQo+ID4+ID4+
DQo+ID4+ID4+IEkgY2FuJ3Qgc2F5IGZvciBzdXJlLiBJIG9ubHkgaGF2ZSB0aGlzIG9uZSBsYXB0
b3AsIGFuZCBJIGhhdmVuJ3QNCj4gPnRlc3RlZA0KPiA+PiA+PiAweGM4MmYuIFRoZSB0cmlnZ2Vy
IGhlcmUgaXMgb24gdGhlIGhvc3Qgc2lkZTogUlggZ2V0cyBzdHVjayB3aGVuIHRoZQ0KPiA+Q1BV
DQo+ID4+ID4+IGVudGVycyBpdHMgZGVlcGVzdCBpZGxlIHN0YXRlIChDM19BQ1BJLCAxMDQ4IHVz
IGV4aXQgbGF0ZW5jeSksIGFuZCBpdA0KPiA+PiA+PiBkaWRuJ3QgaGFwcGVuIGluIDEwIHJvdW5k
cyB3aXRoIHRoZSBzbG93IGlkbGUgc3RhdGVzIGJsb2NrZWQuIFNvIEkNCj4gPj4gPmV4cGVjdA0K
PiA+PiA+PiBpdCB0byBkZXBlbmQgb24gdGhlIHBsYXRmb3JtLCBidXQgbm90IHRvIGJlIGxpbWl0
ZWQgdG8gdGhpcyBsYXB0b3AuDQo+ID4+ID4+DQo+ID4+ID4+IEkgd291bGQgc3RpbGwgcHJlZmVy
IHRvIGtlZXAgaXQgZm9yIGJvdGggSURzLiBPdGhlciBSZWFsdGVrIFBDSWUNCj4gPmRyaXZlcnMN
Cj4gPj4gPj4gYWxyZWFkeSBzZXQgdGhpcyBiaXQgcmVnYXJkbGVzcyBvZiB0aGUgaG9zdDogcnRs
d2lmaSBkb2VzIGl0IGZvciBhbGwNCj4gPml0cw0KPiA+PiA+PiBQQ0llIGNoaXBzLCBhbmQgcnR3
ODkgZm9yIGFsbCBleGNlcHQgb25lIFJUTDg5MjJEIHZhcmlhbnQuIENvbW1pdA0KPiA+PiA+PiA5
ZWJhY2IxZTdlNzUgYWxzbyBkaWQgaXQgZm9yIGV2ZXJ5IFJUTDg4MjFDRSwgYWx0aG91Z2ggdGhl
IHRpbWVvdXRzDQo+ID53ZXJlDQo+ID4+ID4+IG9ubHkgc2VlbiBvbiAiY2VydGFpbiBwbGF0Zm9y
bXMiLg0KPiA+PiA+DQo+ID4+ID5JIGxvb2tlZCB1cCB2ZW5kb3IgZHJpdmVyLiBJdCBzZWVtcyBs
aWtlIHZlbmRvciBkcml2ZXIgZG9lcyBpdA0KPiA+PiA+dW5jb25kaXRpb25hbGx5Og0KPiA+PiA+
DQo+ID4+ID4gICAgICAgICAgICAgICAgICAgICAgIFJlc3VsdCA9IHBjaV9yZWFkX2NvbmZpZ19i
eXRlKHBkZXYsIDB4OTgsICZ0bXApOw0KPiA+PiA+ICAgICAgICAgICAgICAgICAgICAgICB0bXAg
fD0gQklUNDsNCj4gPj4gPiAgICAgICAgICAgICAgICAgICAgICAgUmVzdWx0ID0gcGNpX3dyaXRl
X2NvbmZpZ19ieXRlKHBkZXYsIDB4OTgsIHRtcCk7DQo+ID4+ID4NCj4gPj4gPj4NCj4gPj4gPj4g
SWYgeW91IG9yIFBpbmctS2UgcHJlZmVyLCBJIGNhbiBsaW1pdCBpdCB0byAweGM4MjIgb3IgdXNl
IGEgRE1JDQo+ID5xdWlyay4NCj4gPj4gPg0KPiA+PiA+VG8gYmUgY29uc2VydmF0aXZlLCBlaXRo
ZXIgd2F5IGlzIG9rYXkgdG8gbWUuIE9yIGp1c3Qga2VlcCBhcyBjdXJyZW50DQo+ID4+ID5wYXRj
aCB3YXMuDQo+ID4+ID4NCj4gPj4NCj4gPj4gSSB0aGluayB3ZSBjYW4ga2VlcCBpdCBhcyBpcy4N
Cj4gPg0KPiA+VGhlbiBqdXN0IGNoYW5nZSB0aGUgY29tbWVudC4NCj4gPg0KPiA+cHctYm90OiBj
cg0KPiA+DQo+IA0KPiBJbiB5b3VyIG9waW5pb24sIGRvZXMgY29tbWl0IG1lc3NhZ2UgbmVlZCB0
cmltbWluZz8gVG8gbWUgaXQgc2VlbXMgcmF0aGVyDQo+IGV4dGVuc2l2ZSwgZm9yIHRoaXMgY2hh
bmdlIGF0IGxlYXN0Lg0KDQpUaGUgY29tbWl0IG1lc3NhZ2UgZG9lc24ndCBpbmNsdWRlIHVubmVj
ZXNzYXJ5IGNvZGUgZmxvdyB3aGljaCBMTE0gYWx3YXlzDQpnZW5lcmF0ZSB0aGF0IGtpbmQgb2Yg
bWVzc2FnZS4gSW5zdGVhZCwgaXQgcG9pbnRzIG91dCB0aGUgcmVnaXN0ZXIgc3RhdHVzDQooSSBk
b24ndCBrbm93IGhvdyBBYmRlbG1hbGVrIGR1ZyB0aGlzKSwgbG9nLCByZWxhdGVkIGNvbW1pdCAo
bWF5IG5vdA0KbmVjZXNzYXJ5KSwgdGVzdC1vbiAobWF5YmUganVzdCBtZW50aW9uIHRlc3RlZC1v
biBSVEw4ODIyQ0UpLCBhbmQgZGlzY2xvc2UNCnVzZSBvZiBMTE0gdG9vbCAocGVyc29uYWxseSBJ
IHRoaW5rIG1vc3QgcGVvcGxlIHVzZSBMTE0gdG9vbCBhbHJlYWR5LCBzbw0Kbm8gbmVlZCB0aGlz
IHBhcnQuIEhvd2V2ZXIga2VybmVsIERvY3VtZW50YXRpb24gd2FudCBwZW9wbGUgdG8gZGlzY2xv
c2UNCnRoaXMsIHNvIGVpdGhlciB3YXkgaXMgb2sgdG8gbWUpLg0KDQpJbiBzaG9ydCwgdGhpcyBj
b21taXQgbWVzc2FnZSBpc24ndCB0b28gbG9uZyB0byBtZSwgYnV0IHNob3J0ZXIgaXMgYmV0dGVy
Lg0KQXQgbGVhc3QsIGl0IGRvZXNuJ3QgZXhwbGFpbiB1bm5lY2Vzc2FyeSBjb2RlIGZsb3cuDQoN
ClBpbmctS2UNCg0KDQo=
