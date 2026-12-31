Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681448;
	b=2YivzoecIawlnAH92LbhxdmywFdNJDKKzD8eO6D31X/BR2uuCgovpk6l9BVdrRox/Dsz
	 7j35N8n8q+RtFa1+LhKCNofbk8zzvu7IghNdZSyrCGZTrrdjOKHV8jdW2NojJRFEsn0J1
	 lsF+uRJdmsWDlh9jlsovOsgxqmSrdViCIte4EckWmnytslR74I/HFJ71pb0TtMIcgwWRM
	 /oPBqS5EIf4ck4l/WgdG7B5WhBgTbrL6rlGxwho8AcStwXW4iDbvWJZZuealDV2oeUZUj
	 kuoaFXb3PAzPG/roW5BBoGhWfW1R4q3fH0qgWqK+geuNFfdzCUngHMnwaErReXHQV6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681448;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=1pMLL9XoRYfGanTYChcH3t5vCIVhYF4Sx5cqHxBeR5k=;
	b=PX1wTsgGwJGblPGXjQ1skXIdUHWwDoZlknaUt0reXzBOsQ5mQrceBhpGhzLLbU4jI3Lj
	 aMCj7rhXyVCM1/Uga2ofOPW6JPQSZDYwIxjNe+HVoGatlNrBoP+VInj4vGOSNfp0VrGTe
	 tTYi7xeosdM1vW5RrctLkOnam0eupjW+cZkIM4hvGC1gowVD1iTEP0mLUKBkpWY/NOF4w
	 0IqsTdAwdnNtDzUu7foTOkGJBmdUlw3PlUKXqR+Wc6j7BP1H4bDktCNepi6+R69BcBx1I
	 bUOR9XB8jlPQ3oMc9cUSVXAdA4WPNQwNUUHcVuL9TuhVNGs8p67OHH++SFuMs27avMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=eo7r3PAG;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FE1606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=eo7r3PAG
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV1i31b9444767, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798681443; bh=1pMLL9XoRYfGanTYChcH3t5vCIVhYF4Sx5cqHxBeR5k=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=eo7r3PAG3phqEcEy+tsut0Vp9slr0C3993wVzqSXJBm8Ox6DgzOQ6I/39rRnf0/ma
	 ujsaacWl2bu+sMnJraFR9Hdo/UaVRnv8s7RkyOywtgcH8z+eGiZ7ny0KuNn5AyroZl
	 23n1UPAEeb59qAf2ZWFEtbIadKWyElbQnEtLenP0dox23jbmOKjQ6CusRG3wAbMOM8
	 weZsrp3ecAfEIDK5ZtyQEuTzSaG2KcEeeWAOhvolVMKT/327MsmKTXPnJAZen3/ls9
	 IgARUpxpoRRn+4Z+7ouASsyPq8RXQBw0X4ZsWYSxENmAHDTkne59d5VqbL2IcV69uR
	 U9qXxR/03i1DA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV1i31b9444767
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 09:44:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:44:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:44:02 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 09:44:02 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?THVpeiBNw6lnZGE=?= <luizmb@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: wifi: rtw89: 8852be: device not ready after s2idle resume (ASUS
 Vivobook S 14 S3407CA)
Thread-Topic: wifi: rtw89: 8852be: device not ready after s2idle resume (ASUS
 Vivobook S 14 S3407CA)
Thread-Index: AQHdmJAHC+qeimEpxUO624XcJ2kVJLd2XyjA
Date: Thu, 31 Dec 2026 01:44:02 +0000
Message-ID: <442810b565a54497b9197b7447d31ade@realtek.com>
References: <CAEZX4Rsd1VQwngGNzD_ijqqBv4KY=AqCP0CMMEEZiyhyGyG=EQ@mail.gmail.com>
In-Reply-To: <CAEZX4Rsd1VQwngGNzD_ijqqBv4KY=AqCP0CMMEEZiyhyGyG=EQ@mail.gmail.com>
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

THVpeiBNw6lnZGEgPGx1aXptYkBnbWFpbC5jb20+ICB3cm90ZToNCj4gSGVsbG8sDQo+IA0KPiBP
biBteSBBU1VTIFZpdm9ib29rIFMgMTQsIHRoZSBSVEw4ODUyQkUgc29tZXRpbWVzIGRvZXMgbm90
IGNvbWUgYmFjaw0KPiBhZnRlciBzMmlkbGUgcmVzdW1lLiBXaS1GaSBzdGlsbCBzaG93cyBhcyBl
bmFibGVkLCBidXQgbm8gbmV0d29ya3MgYXJlDQo+IGZvdW5kLiBUb2dnbGluZyBXaS1GaSBkb2Vz
IG5vdCBoZWxwOyBvbmx5IGEgcmVib290IHJlY292ZXJzIHRoZSBjYXJkLg0KPiANCj4gSGFyZHdh
cmUNCj4gLSBMYXB0b3A6IEFTVVMgVml2b2Jvb2sgUyAxNCBTMzQwN0NBLCBCSU9TIFMzNDA3Q0Eu
MzEwICgyMDI2LTA5LTIyKQ0KPiAtIFdpLUZpOiBSZWFsdGVrIFJUTDg4NTJCRSBbMTBlYzpiODUy
XSwgc3Vic3lzdGVtIEF6dXJlV2F2ZSBbMWEzYjo1NDcxXQ0KPiAtIFBDSSBhZGRyZXNzOiAwMDAw
OjAxOjAwLjAsIHJvb3QgcG9ydCAwMDAwOjAwOjFjLjAgWzgwODY6NzczOF0NCj4gDQo+IFNvZnR3
YXJlDQo+IC0gVWJ1bnR1IDI2LjA0LjEgTFRTDQo+IC0gS2VybmVscyBhZmZlY3RlZDogNy4wLjAt
MTAyMi1vZW0gYW5kIDcuMC4wLTEwMjUtb2VtIChVYnVudHUgYnVpbGRzKQ0KPiAtIERyaXZlcjog
cnR3ODlfODg1MmJlLCBmaXJtd2FyZSAwLjI5LjI5LjE1IChydHc4OS9ydHc4ODUyYl9mdy0xLmJp
bikNCj4gLSBTdXNwZW5kIG1vZGU6IHMyaWRsZQ0KPiAtIE5vIHJ0dzg5IG1vZHVsZSBvcHRpb25z
IGFuZCBubyBleHRyYSBQQ0llIGtlcm5lbCBwYXJhbWV0ZXJzDQo+IA0KPiBGcmVxdWVuY3kNCj4g
SW50ZXJtaXR0ZW50LiBNb3N0IHJlc3VtZXMgd29yay4gRmFpbHVyZXMgd2VyZSBsb2dnZWQgb246
DQo+IC0gRGVjIDE1LCBhZnRlciBhYm91dCAxLjUgaG91cnMgc3VzcGVuZGVkDQo+IC0gRGVjIDIz
LCBhZnRlciBhYm91dCA4MCBzZWNvbmRzDQo+IC0gRGVjIDMwLCBhZnRlciBhYm91dCAyNSBtaW51
dGVzDQo+IA0KPiBMb2cgb24gcmVzdW1lIChEZWMgMzApDQo+IA0KPiBydHc4OV84ODUyYmUgMDAw
MDowMTowMC4wOiBub3QgcmVhZHkgMTAyM21zIGFmdGVyIHJlc3VtZTsgd2FpdGluZw0KPiBbLi4u
XQ0KPiBydHc4OV84ODUyYmUgMDAwMDowMTowMC4wOiBub3QgcmVhZHkgNjU1MzVtcyBhZnRlciBy
ZXN1bWU7IGdpdmluZyB1cA0KPiBydHc4OV84ODUyYmUgMDAwMDowMTowMC4wOiBmYWlsZWQgdG8g
d3JpdGUgREJJIHJlZ2lzdGVyLCBhZGRyPTB4QjQ4DQo+IHJ0dzg5Xzg4NTJiZSAwMDAwOjAxOjAw
LjA6IGZhaWxlZCB0byB3cml0ZSBEQkkgcmVnaXN0ZXIsIGFkZHI9MHhCNDgNCj4gcnR3ODlfODg1
MmJlIDAwMDA6MDE6MDAuMDogZmFpbGVkIHRvIHJlYWQgUENJIGNhcCwgcmV0PTEzNA0KPiBQTTog
c3VzcGVuZCBleGl0DQo+IHJ0dzg5Xzg4NTJiZSAwMDAwOjAxOjAwLjA6IHh0YWwgc2kgbm90IHJl
YWR5KFcpOiBvZmZzZXQ9OTAgdmFsPTEwIG1hc2s9MTANCj4gcnR3ODlfODg1MmJlIDAwMDA6MDE6
MDAuMDogbWFjIHByZWluaXQgZmFpbCwgcmV0OiAtMTEwDQo+IA0KPiBXb3JrYXJvdW5kIGJlaW5n
IHRlc3RlZA0KPiBTaW5jZSBEZWMgMzAsIEkgc2V0IGQzY29sZF9hbGxvd2VkPTAgb24gYm90aCAw
MDAwOjAxOjAwLjAgYW5kDQo+IDAwMDA6MDA6MWMuMCB3aXRoIGEgdWRldiBydWxlLiBPbmUgc3Vz
cGVuZC9yZXN1bWUgY3ljbGUgKGFib3V0IDYNCj4gbWludXRlcykgd29ya2VkIHNpbmNlIHRoZW4s
IHdoaWNoIGlzIHRvbyBlYXJseSB0byB0ZWxsIHdoZXRoZXIgaXQgZml4ZXMNCj4gdGhlIHByb2Js
ZW0uDQoNClBsZWFzZSBzZW5kIGEgcGF0Y2ggdG8gYWRkIGEgcXVpY2sgbGlrZSBbMV0uIA0KDQpb
MV0gaHR0cHM6Ly9naXRodWIuY29tL3Brc2hpaC9ydHcvYmxvYi9ydHctbmV4dC9kcml2ZXJzL25l
dC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L3BjaS5jI0w0ODE1DQoNCg0KDQo=
