Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563255;
	b=NIjDlT8JQ0661knTa90BHl/+gNw0fj57mSWkv1ll+waexUIwiVHnqyXW9eptfHPcuueQ
	 lSXFMs9yDtfK6GxLqpbgnzqhSYoz+cZ4qhUZUF4OSE3JwRQTNKShV2na1LfdrZReY/ils
	 3lgG0E3v1BmQ6wRve5wrrNPF2tMpHXTkovmXW+aT7yPnYdT2JqYMgp+DM4vSMf1RicWJx
	 8/cMMk7A2F3c8Eths+01lvP+soZpp1C5kX/gHZ5xpaorQmL8ZsOdCjfiLXfx3dCIJTRTI
	 EPHNWUT4/mHnKeAHfC0BSa8t8V+Hau7FXcxde04Ov7v6eejCFnUqdPLAJywljWYh2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563255;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=mJIDUKAqI0HwFthnRaLOxzJngBWffdeSSJ8P6zv4qIA=;
	b=kmMTNPvPQlj3DiD7XyP3tjEQalHI6xbebjAUkvLkNbJJRQ2U0NQBDt1A9ZVnYwEBT4r/
	 /LvlfL/Uwfe7hVHVjh/d7BV6+VdZdoZFQUtl8bX9OR2e7XI3JLID7J1tqADfdGbFkDYzq
	 WxUA7d6mbMRuF/e6NfPVN3NEdQmzGP9RmG2Szn18xIJMpMhmFUYNjd62AQWUzCk+UAFe5
	 /kRTwqMUPwjo15lsvUARJ+Otax56KMDHXnFwW0ctSO5ODwxsolCFnhLb6pyXaEbscl7ML
	 AO/1umAuU+khy4eEGTzdx/bmlnwzyRuHunc9ivxJZkzig+vJRvrm5TTiyPCO+ux+IFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ngYJW14r;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D6F606A681
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D6F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ngYJW14r
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BI37J4302157272, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797563239; bh=mJIDUKAqI0HwFthnRaLOxzJngBWffdeSSJ8P6zv4qIA=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=ngYJW14rqTjqUN1rjsfNC8g5jNOfEvkHsqm0GTbiWXCO3CZZjaie2Uyfcjp++KLGq
	 VE5GTMvPvoYDnnueIYglVAG4uO31aiMgXSSP/F2U1vUKK1c5EuDvVQjBkL5xFaB/Ci
	 kDGG7RTX4v7Dj9jvJZtozwpWNQF6JHwWa2VZUEneglLJK4Mfn4err8BrvlEZ05Ittf
	 hJpO9QQ5YGbTe9Zp0BxtnFeWJyBIuZbbFNSkmAt1gxL6eafQNtD/k55sO+Cz5JwGqO
	 m5n74Wbr5cGEfL+PiMzTnYH84jSe4RlwN7cK+1Khq+iHXJ24LEoFpn60KzyCGlOH7x
	 zHjPJoBEBViUg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BI37J4302157272
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 11:07:19 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 11:07:19 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Fri, 18 Dec 2026 11:07:19 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mayank Raut <msingh2127@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtw88: listen to every beacon in LPS without
 firmware beacon filter
Thread-Topic: [PATCH] wifi: rtw88: listen to every beacon in LPS without
 firmware beacon filter
Thread-Index: AQHdjWOcz0+KTmMTskCKXZ4iajOGgrdgvAcAgABkagCAAPyrYA==
Date: Fri, 18 Dec 2026 03:07:19 +0000
Message-ID: <7cb3200b375c4cc79f342d7a9a7822ae@realtek.com>
References: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com>
 <20261217135648.27546-1-luka.gejak@linux.dev>
 <CAEsGsFnBV6eKN_LkGkaxA6M4+2LUVgwYaOrNc=X5pmgjeSw6Ug@mail.gmail.com>
In-Reply-To: <CAEsGsFnBV6eKN_LkGkaxA6M4+2LUVgwYaOrNc=X5pmgjeSw6Ug@mail.gmail.com>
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

TWF5YW5rIFJhdXQgPG1zaW5naDIxMjdAZ21haWwuY29tPiB3cm90ZToNCj4gSGkgTHVrYSwNCj4g
DQo+IEx1a2EgR2VqYWsgd3JvdGU6DQo+ID4gQXMgZmFyIGFzIEkgY2FuIHNlZSwgdGhpcyBhbHNv
IGNoYW5nZXMgTFBTIG9uIFJUTDg4MjJCRSBhbmQgUlRMODgyMUNFLg0KPiA+IFdpdGggYSBEVElN
IHBlcmlvZCBhYm92ZSAxLCBpdCBhc2tzIHRoZSByYWRpbyB0byB3YWtlIGZvciBleHRyYSBiZWFj
b25zDQo+ID4gZXZlbiBvbiBsaW5rcyB3aGVyZSBtYWM4MDIxMSBhbHJlYWR5IGdldHMgYmVhY29u
cyBvZnRlbiBlbm91Z2guDQo+ID4NCj4gPiBIYXZlIHlvdSBzZWVuIHRoZSBzYW1lIGJlYWNvbiBs
b3NzIG9uIGVpdGhlciBvZiB0aG9zZSBkZXZpY2VzPyBJdCB3b3VsZA0KPiA+IGhlbHAgdG8ga25v
dyBob3cgdGhlIHBhdGNoIGFmZmVjdHMgdGhlIGdhcHMgYmV0d2VlbiBiZWFjb25zIGR1cmluZyBM
UFMNCj4gPiBhbmQgaWRsZSBwb3dlciBvbiBhIGxpbmsgdGhhdCB3YXMgYWxyZWFkeSBzdGFibGUu
DQo+IA0KPiBObywgSSBoYXZlbid0LiBJIG9ubHkgaGF2ZSB0aGUgUlRMODgyMkVTIChvbiBhIEpp
byBKTVNDMjAwQSksIHNvIEkgaGF2ZQ0KPiBubyBkYXRhIGZvciB0aGUgUlRMODgyMkJFIG9yIHRo
ZSBSVEw4ODIxQ0UsIGFuZCBJIGhhdmVuJ3QgbWVhc3VyZWQgaWRsZQ0KPiBwb3dlciBvbiBhbnkg
Y2hpcC4gWW91J3JlIHJpZ2h0IHRoYXQgdGhlIHBhdGNoIGNoYW5nZXMgdGhlbSB3aXRob3V0DQo+
IGV2aWRlbmNlIHRoYXQgdGhleSBuZWVkIGl0Lg0KPiANCj4gV2hhdCBJIG1lYXN1cmVkLCBvbiB0
aGUgUlRMODgyMkVTIG9ubHkgKGJlYWNvbiBpbnRlcnZhbCAxMDAgVFUsIERUSU0NCj4gcGVyaW9k
IDIsIGlkbGUgd2l0aCBwb3dlciBzYXZlIG9uKToNCj4gDQo+ICAgICAgICAgICAgICAgICAgICAg
ICAgICAgcmxibSAxICAgICAgICBybGJtIDANCj4gICBiZWFjb25zIGluIDMwIHMgICAgICAgICAx
NjYgb2YgMjkzICAgIDE3OCBvZiAyOTMNCg0KSWYgeW91IHRvdGFsbHkgZGlzYWJsZSBwb3dlciBz
YXZlLCB3aWxsIGl0IHJlY2VpdmUgYWxsIGJlYWNvbnM/IA0KDQpJdCBsb29rcyBsaWtlIFRTRiBz
eW5jIChUQlRUKSBpbiBmaXJtd2FyZSBpcyBub3QgYWNjdXJhdGUuIA0KDQpDYW4geW91IHRyeSBh
bm90aGVyIEFQPyBPciBtb3ZlIHRlc3QgZW52aXJvbm1lbnQgdG8gYSBjbGVhcmVyIHBsYWNlPw0K
V2l0aCBoZWF2eSBjb250ZW50aW9uLCBBUCBtaWdodCBub3Qgc2VuZCBiZWFjb24gb24gdGltZSwg
YW5kIGZpcm13YXJlDQpnb2VzIGludG8gc2xlZXAgd2hlbiAoZGVsYXllZCkgYmVhY29uIGlzIHNl
bnQuIA0KDQo+ICAgYmVhY29uIGxvc3MgaW4gMzAgcyAgICAgOSAgICAgICAgICAgICAwDQo+ICAg
ZGlzY29ubmVjdHMgaW4gMjAgbWluICAgMTkgICAgICAgICAgICAwDQo+IA0KPiBTbyB0aGUgcHJv
YmxlbSBpcyByZWFsIG9uIHRoaXMgY2hpcCBhbmQgZmlybXdhcmUsIGJ1dCBub3RoaW5nIHNob3dz
IGl0DQo+IGFmZmVjdHMgdGhlIG90aGVycy4NCj4gDQo+IFNpbmNlIFJUTDg4MjJFIHN1cHBvcnQg
aXNuJ3QgdXBzdHJlYW0geWV0LCBJIHRoaW5rIHRoZSBiZXR0ZXIgd2F5IGlzIHRvDQo+IGRyb3Ag
dGhpcyBwYXRjaCBhbmQgbWFrZSBpdCBhIHBlci1jaGlwIHNldHRpbmcgdGhhdCBvbmx5IHRoZSBS
VEw4ODIyRQ0KPiBzZXRzLCBhcyBwYXJ0IG9mIHRoZSBSVEw4ODIyRSBzZXJpZXMuIEFsbCBvdGhl
ciBjaGlwcyBrZWVwIHJsYm0gMSwgYXMNCj4gdG9kYXkuIA0KDQpBZ3JlZSB3aXRoIHlvdXIgYmV0
dGVyIHdheS4gOikNCg0KUGluZy1LZQ0KDQo=
