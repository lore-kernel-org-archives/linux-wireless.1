Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682383;
	b=D8w4bE+28hwVEqq2tS0A6oP5XdlM40skqwWcRFzEK/t3YyfiGM/AAWZQS+Z+WgbqNGne
	 p6rvOZ5JH+6lUNnF3GgGBO7t8jkQh3AGExswNMl6Vhjdlc8jKwHyMVBmQnC61JE6scxmo
	 kaeQNvtHfVfwFI5Cmm9ZcYfVslOmnGKxPYAxP8de6chZvePMuF3PT8vA3J0isL3G2LgAU
	 F+gBCnMWfELq/T80uO+v7nC4ZuxcUF++KZOTq1iW0mAgL32VRssfks6x8dOyy3UBNmW+I
	 XROUhPY/LpEmXujiiH5cdpa1QULL2LNzXDjudA+TJY59WObjeX4Au1q7todKajOQm1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682383;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=9ktFUG0gZ8AF+PsukD2MbPIJ20Wn0aw//RnFk2EQjt4=;
	b=I7F0bo6vM/GaPbBWiKyb0PturtZ1K7RU8y0AnFXzEZE7MsO1Unee0Er5dnepEPTosW9e
	 48E+rHPmtt2Zzyyn8pL+eerFUxqhaSO/KeSZI7dKHjrNxnDn5S0SpMmkCAWX2itdOv+P8
	 oBFOE4o+lewdRdGUhBzMsSsU5ad7WlqmPfckZABwhccF/7Lhfwa6xPCR6lMglmv9OvCGx
	 B+SkzH2o316tjQJSbgqhIUpPIyNf9qSQr3PxZOgX+IHaAg8AIC6G0AnpMK/h8Mblg3Qcd
	 aNGuBtYMvRHnPnKyVMdRrDwAX5jUUWylYexX1fqWo9sneHVvpNz3wFiZdtboKAacLFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="NAR6/qc1";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC1E606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=NAR6/qc1
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV1xWR91453790, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798682372; bh=9ktFUG0gZ8AF+PsukD2MbPIJ20Wn0aw//RnFk2EQjt4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=NAR6/qc1SdKwUUgqkHq3Jfrhwibfcert3AT/mEopKEnzjedPVWnj4EGGG6e1MRLPW
	 1UddzMOYo9/57tn8dvRFV2NPiQzu/CsRznsn4ZDKmM4kmzpYpYg9PJYN3jyjHmJW2f
	 kMGO2FbcmSzaUC5ytKFGtJiYHrK9m1A4WVgnKPZFqoKfWUxJj/zBLZI8rQIK6icXyv
	 e/aTUrOS0MSbMVOM0j0etcN/X2zFyJ714yGi7ExAOLCmIirmTm8eK9l8pp3Q/oDlS7
	 SnMmNdJaDkAlGZstkELoULaKKlRMU0HLLdK+ti4/MV+8K4BSafSfr/ASu+/jDvrRi5
	 7RpOfCMA/bp6w==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV1xWR91453790
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 09:59:32 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:59:32 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 09:59:32 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Luka Gejak <luka.gejak@linux.dev>, Abdelmalek AMIR HASSEN
	<abdelmalek.amirhassen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: 8822ce: disable PCIe completion
 timeout
Thread-Topic: [PATCH rtw-next] wifi: rtw88: 8822ce: disable PCIe completion
 timeout
Thread-Index: AQHdl6H1Bz8pak4Sek64fsq20vASHrd027kAgAAyowCAAUix8P//gY4AgACNB7A=
Date: Thu, 31 Dec 2026 01:59:32 +0000
Message-ID: <c695a64a710c4455901c4c1aa765bce7@realtek.com>
References: <B1681D09-C553-4E77-B410-0E7C29DACBE0@linux.dev>
 <20261230133000.7908-1-abdelmalek.amirhassen@gmail.com>
 <1433eed1441741b9a3840af0783ff988@realtek.com>
 <881D4C96-9534-4C76-A7C9-1672B11E5EBD@linux.dev>
In-Reply-To: <881D4C96-9534-4C76-A7C9-1672B11E5EBD@linux.dev>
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

DQpMdWthIEdlamFrIDxsdWthLmdlamFrQGxpbnV4LmRldj4gd3JvdGU6DQo+IE9uIERlY2VtYmVy
IDMxLCAyMDI2IDI6MjM6MDMgQU0gR01UKzAxOjAwLCBQaW5nLUtlIFNoaWgNCj4gPHBrc2hpaEBy
ZWFsdGVrLmNvbT4gd3JvdGU6DQo+ID5BYmRlbG1hbGVrIEFNSVIgSEFTU0VOIDxhYmRlbG1hbGVr
LmFtaXJoYXNzZW5AZ21haWwuY29tPiB3cm90ZToNCj4gPj4gSGkgTHVrYSwNCj4gPj4NCj4gPj4g
VGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KPiA+Pg0KPiA+PiA+IFdoaWNoIFBDSSBJRCBkb2VzIHlv
dXIgTGVub3ZvIGhhdmU/DQo+ID4+DQo+ID4+IDEwZWM6YzgyMiwgc3Vic3lzdGVtIDE3YWE6YzEy
My4NCj4gPj4NCj4gPj4gPiBEbyB3ZSBrbm93IGlmIHRoaXMgYWZmZWN0cyBSVEw4ODIyQ0UgaW4g
Z2VuZXJhbCBvciBvbmx5IGNlcnRhaW4NCj4gPj4gPiBwbGF0Zm9ybXM/DQo+ID4+DQo+ID4+IEkg
Y2FuJ3Qgc2F5IGZvciBzdXJlLiBJIG9ubHkgaGF2ZSB0aGlzIG9uZSBsYXB0b3AsIGFuZCBJIGhh
dmVuJ3QgdGVzdGVkDQo+ID4+IDB4YzgyZi4gVGhlIHRyaWdnZXIgaGVyZSBpcyBvbiB0aGUgaG9z
dCBzaWRlOiBSWCBnZXRzIHN0dWNrIHdoZW4gdGhlIENQVQ0KPiA+PiBlbnRlcnMgaXRzIGRlZXBl
c3QgaWRsZSBzdGF0ZSAoQzNfQUNQSSwgMTA0OCB1cyBleGl0IGxhdGVuY3kpLCBhbmQgaXQNCj4g
Pj4gZGlkbid0IGhhcHBlbiBpbiAxMCByb3VuZHMgd2l0aCB0aGUgc2xvdyBpZGxlIHN0YXRlcyBi
bG9ja2VkLiBTbyBJDQo+ID5leHBlY3QNCj4gPj4gaXQgdG8gZGVwZW5kIG9uIHRoZSBwbGF0Zm9y
bSwgYnV0IG5vdCB0byBiZSBsaW1pdGVkIHRvIHRoaXMgbGFwdG9wLg0KPiA+Pg0KPiA+PiBJIHdv
dWxkIHN0aWxsIHByZWZlciB0byBrZWVwIGl0IGZvciBib3RoIElEcy4gT3RoZXIgUmVhbHRlayBQ
Q0llIGRyaXZlcnMNCj4gPj4gYWxyZWFkeSBzZXQgdGhpcyBiaXQgcmVnYXJkbGVzcyBvZiB0aGUg
aG9zdDogcnRsd2lmaSBkb2VzIGl0IGZvciBhbGwgaXRzDQo+ID4+IFBDSWUgY2hpcHMsIGFuZCBy
dHc4OSBmb3IgYWxsIGV4Y2VwdCBvbmUgUlRMODkyMkQgdmFyaWFudC4gQ29tbWl0DQo+ID4+IDll
YmFjYjFlN2U3NSBhbHNvIGRpZCBpdCBmb3IgZXZlcnkgUlRMODgyMUNFLCBhbHRob3VnaCB0aGUg
dGltZW91dHMgd2VyZQ0KPiA+PiBvbmx5IHNlZW4gb24gImNlcnRhaW4gcGxhdGZvcm1zIi4NCj4g
Pg0KPiA+SSBsb29rZWQgdXAgdmVuZG9yIGRyaXZlci4gSXQgc2VlbXMgbGlrZSB2ZW5kb3IgZHJp
dmVyIGRvZXMgaXQNCj4gPnVuY29uZGl0aW9uYWxseToNCj4gPg0KPiA+ICAgICAgICAgICAgICAg
ICAgICAgICBSZXN1bHQgPSBwY2lfcmVhZF9jb25maWdfYnl0ZShwZGV2LCAweDk4LCAmdG1wKTsN
Cj4gPiAgICAgICAgICAgICAgICAgICAgICAgdG1wIHw9IEJJVDQ7DQo+ID4gICAgICAgICAgICAg
ICAgICAgICAgIFJlc3VsdCA9IHBjaV93cml0ZV9jb25maWdfYnl0ZShwZGV2LCAweDk4LCB0bXAp
Ow0KPiA+DQo+ID4+DQo+ID4+IElmIHlvdSBvciBQaW5nLUtlIHByZWZlciwgSSBjYW4gbGltaXQg
aXQgdG8gMHhjODIyIG9yIHVzZSBhIERNSSBxdWlyay4NCj4gPg0KPiA+VG8gYmUgY29uc2VydmF0
aXZlLCBlaXRoZXIgd2F5IGlzIG9rYXkgdG8gbWUuIE9yIGp1c3Qga2VlcCBhcyBjdXJyZW50DQo+
ID5wYXRjaCB3YXMuDQo+ID4NCj4gDQo+IEkgdGhpbmsgd2UgY2FuIGtlZXAgaXQgYXMgaXMuDQoN
ClRoZW4ganVzdCBjaGFuZ2UgdGhlIGNvbW1lbnQuDQoNCnB3LWJvdDogY3INCg0KDQo=
