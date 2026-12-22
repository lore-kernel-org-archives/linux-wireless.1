Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903055;
	b=Cb3IOM3W8THW6G8KEmV42DmZk58M+ttPzE6LcKRQOJIFeHz8+/6Ymb3hSbsN9jdi3w1N
	 CZkT+vLCznEPFbf0cI0/AAK8JQsDa9Kiz5HtboxJNXLmLolEsafV3yYyGwcuCBo40T77P
	 3is1768yEoD+Zf5BVpjef6IfNRqaOCUCG/pg3PhyKX4UdA28EQab1PYByzRztOVW6OlyK
	 CPPfGhAm8VgEitxf6ywUVe1st9sF17TVvoa4q6lkjrlTKeqibouKstkTjbEgxQmmeCsso
	 4IMSsU5uVq4OHyraB9ijGrH+Zw40T1Y4KLKK2HRN2oTQOHBpsKAUvp/CDMRhNk261pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903055;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KRslVnCLuiUAPm7nUaQvOFcn237F7qqZTVI50nhXCpw=;
	b=2Nw6lfj97KVqxmE//nWWHMoFWJ7C8pqQ+4ZTtfqvbtmQqeHXXjj0bbi//XcqTA7J+AsF
	 DrqjbKLdCbC6U7cJmYWYiQSh3x5H5cTum/RWw6r//TWHiQjBV7LerUSlMYUEjZ0sIDJ/Y
	 uNGwfjDDUSuGeBDTfxQDkE9obaS6x9m7cYKSlS63EO0JN1pJwYhno2nKnk05unpmknJ9p
	 8AVlCyEwKKHKHM3fxC9BldOCMzlu8znHaODAdtT5ZxPWyzY0I8rPJIpWE4Edrd2hVz8Dy
	 C0/Ib/RvIay1mj2cQVlTLWKK1x8Mcrei6L6skQRFKt3/AnzRqHEJ0+TvKSlWe/ffpwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=T5QS5QuD;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1390606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 01:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1390606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=T5QS5QuD
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BM1UpDzA1285322, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797903051; bh=KRslVnCLuiUAPm7nUaQvOFcn237F7qqZTVI50nhXCpw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=T5QS5QuDZhQN1ZsuQtwszM8/9FMkTTn3+Frq3i4ZWMf+18Bf8vV5vN39wwd2gfB8h
	 Zy/wqpR68OVHgEBXFxkdGABXRNr9xA7avrVZRtzDStVdH+f0xrvdIU4/1pKUm4xHKv
	 uegfxnShuPwYhWRJeOXJrQCnUlaiNOuc5t9bfvM6zpMoltSYDX/5pTytw0UnrzQXrM
	 I81sGwrgWOGy8js7QDebvyGJlaoB7tev3IzxyjRUINBuc+ZR/qRMw8YNvf053SZIb9
	 ItKy2PpPL03cESnk556LToSIbkwRemZ4/6qIkijjLELXIaScKO4EUIgaZKgzh7bvto
	 f2f1dk+g9u/9A==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BM1UpDzA1285322
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 09:30:51 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 09:30:51 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 09:30:50 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 22 Dec 2026 09:30:50 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Michael Bentlage <Michael.Bentlage@web.de>
CC: Timlee <timlee@realtek.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18 works
Thread-Topic: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18 works
Thread-Index: AQHdkGWu2+7lg6HyMEytsUn87MkajrdnGftg//+1/ICAAXZUsA==
Date: Tue, 22 Dec 2026 01:30:50 +0000
Message-ID: <2138e955412b413caec370be2106da83@realtek.com>
References: <6697c6dd-10c4-4e99-a486-db5c5f3bd2e3@web.de>
 <646e44b1181a4733bbeae96281e65e78@realtek.com>
 <9b2106c2-6f93-4c83-acf6-64f282c46c3b@web.de>
In-Reply-To: <9b2106c2-6f93-4c83-acf6-64f282c46c3b@web.de>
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

TWljaGFlbCBCZW50bGFnZSA8TWljaGFlbC5CZW50bGFnZUB3ZWIuZGU+IHdyb3RlOg0KPiBTbyB0
aGUgZmFpbHVyZSBzdGFydHMgd2l0aCB0aGUgc3RlcCBmcm9tIGZpbGUgMyB0byBmaWxlIDQsIGku
ZS4gdGhlDQo+IG5ldyBSRiBwYXJhbWV0ZXJzIChyYWRpbyBBIDB4MzIgLT4gMHg0NCwgTkNUTCAw
eDBhIC0+IDB4MGIpLiBXaXRoDQo+IGZpbGVzIDEtMyB0aGUgY29ubmVjdGlvbiBjb21wbGV0ZXMg
aW4gYWJvdXQgNCBzLCBzYW1lIGFzIHdpdGggMC4NCg0KSSBzZW50IGEgc2V0IG9mIGZpbGVzIHRv
IGJpc2VjdCByYWRpbyBhbmQgTkNUTCB2ZXJzaW9uIHZpYSBwcml2YXRlIG1haWwNCmJlY2F1c2Ug
dGhlIHRhciBmaWxlIGlzIGxhcmdlLiBJZiB5b3UgZG9uJ3QgcmVjZWl2ZSB0aGF0LCBwbGVhc2Ug
bGV0DQptZSBrbm93Lg0KDQo+IA0KPiBXaXRoIGZpbGUgNCwgYXMgYmVmb3JlLCBNMSBvZiB0aGUg
NC13YXkgaGFuZHNoYWtlIGFycml2ZXMgYnV0IE0yIGlzDQo+IG5vdCBhY2tub3dsZWRnZWQgKDgg
eCAiYWNrPTAiLCBubyAiYWNrPTEiKSBpbiBvbmUgYXR0ZW1wdDsgaW4gdGhlDQo+IG90aGVyIGF0
dGVtcHQgbm8gTTEgYXJyaXZlZCBhdCBhbGwgYW5kIHRoZSBrZXJuZWwgbG9nZ2VkOg0KPiANCj4g
ICAgcnR3ODlfODg1MmJlIDAwMDA6MDM6MDAuMDogcnR3ODlfaHdfc2Nhbl9vZmZsb2FkIGZhaWxl
ZCByZXQgLTExMA0KDQpMZXQncyBjbGFyaWZ5IHJhZGlvL05DVEwgcHJvYmxlbSBmaXJzdC4gDQoN
ClBpbmctS2UNCg0K
