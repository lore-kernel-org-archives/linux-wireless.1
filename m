Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173784;
	b=EcTmE5yWWUZP0HgFUh0/wyTmzzUyKmGhPOeEK/deR/hypbcEoqTwpnnYYdziJm9gH/Iv
	 ZFAxx2bA3lD0PWPuVKEuy2Lhk3f3PE/jPUfITeC/ux0FdX1vdZLJ/aKEffvnS5IGou1Mm
	 qXAaoXoOUry0kJ24ZKwBQrUsp8UgfZRqvTWErj3fhmbrfs/FYFbxqtYbps7UB8KeM5yTX
	 ba8TI0+d5XKOWTb62qVhSCFzE170QLQVC6UjLIMFAM2CuS4G8xgmPKMVO9NLV5IU+wi8i
	 qUO/J3fi0EmYUXqdRKiFKfp4FyvLHuCnwQ0sbchxpfgzRP65GYDfJsfhsv8rXfBpMLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173784;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/7xghrgDutAwiv5e8b84lBXVAd92qtgq0o2xgEuVJQo=;
	b=0I/jhWTL5JJpHl5vX18N5wa+WsgXwNj2f0urS1ZlbAa8K1BUQ7IaYzac/eu9XaQtuzxf
	 UHPzKfs7HHdoCDEoLkLYmRykVwjqzGz8eAhnrYwEnBtihnx/+BO6BS0ATkST8Rf9iqnBq
	 GdnJUsVQfoF9wykiaMKsTCOrp28ALWxw6x7c8CtUXMU0aZ5qWfQSegSgdSPu9pt6MveU+
	 CHRsgpfASaAeMouFVkVlZMM+nAtkce2Fza76HgwNxtQFftZYVrmMVhMobFTb3/7Cua8qM
	 vFtYg+oFh2emgfS8cKllMuyHwplJXGHR+UEsjzK5kR6sflejE8n1V1c7kFHRvaEplMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=qEpbnyCl;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0CF606A323
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 01:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0CF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=qEpbnyCl
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B219CpxC521960, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796173752; bh=/7xghrgDutAwiv5e8b84lBXVAd92qtgq0o2xgEuVJQo=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=qEpbnyClBCu8mbB/uFP+O36E3wdnDoEPrhJApYYJWzp/uerP2PPpjpOYLJ7fPTLnK
	 1MV91uwJGWhy0OSgXk1ZbgofBSW4AOGtPrVwb8YXPQNl9zi0UhWD0cTcoJv8hGTaC2
	 4k6iZGnd0/us50kGD2jQwt0Oia7uRO+7u8M0MpxsU6EflvCYH4FuuR/5IZ7BB8SKpV
	 Qj+Buz82fOKgDFFQKiQH6zyG2lkHO7gC61nLFka7pSzUVZYDRQU9xUEH0Qrm+0qecA
	 LTfCc78kFFlHOu5K/dQ+68X2Ecz+mHC4/7srDHAcTLbMmPKxWi6q6DbTG1+o9ffjJD
	 uA6hCpz06K1mw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B219CpxC521960
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 09:09:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 09:09:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 09:09:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 09:09:12 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Kjell <thewizardofmagicalcolors@proton.me>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: "linux-firmware@kernel.org" <linux-firmware@kernel.org>
Subject: RE: rtw89: RTL8852CE firmware crash loop after linux-firmware
 20261124 (fw PC = 0x20150b6a)
Thread-Topic: rtw89: RTL8852CE firmware crash loop after linux-firmware
 20261124 (fw PC = 0x20150b6a)
Thread-Index: AQHdgDJjXmDkhDAskUiyl3tdrR0gmLdI8ukA
Date: Wed, 2 Dec 2026 01:09:12 +0000
Message-ID: <a165e10b9a9742be8d4c1f475d186a64@realtek.com>
References: <mWlUIGwzmjJrwQ283sGe75RpV_ecPn8t0wIWF4xRKnO2qQmQQQwH0sb2XVjBbcMpqGvYEhUImFvFoModvnUKRmdr4Q5Dget7lKhfZ6gS9Y4=@proton.me>
In-Reply-To: <mWlUIGwzmjJrwQ283sGe75RpV_ecPn8t0wIWF4xRKnO2qQmQQQwH0sb2XVjBbcMpqGvYEhUImFvFoModvnUKRmdr4Q5Dget7lKhfZ6gS9Y4=@proton.me>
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

S2plbGwgPHRoZXdpemFyZG9mbWFnaWNhbGNvbG9yc0Bwcm90b24ubWU+IHdyb3RlOg0KPiBIYXJk
d2FyZTogTGVub3ZvIFlvZ2EgU2xpbSA2IDE0QVBVOCAoODJYMyksIFJlYWx0ZWsgUlRMODg1MkNF
ICgxMGVjOmM4NTIpDQo+IEtlcm5lbDogNy4zLjYuYXJjaDEtMQ0KPiBsaW51eC1maXJtd2FyZTog
MjAyNjExMjQtMSAocmVncmVzc2lvbiBmcm9tIDIwMjYxMDE5LTEpDQo+IERyaXZlcjogcnR3ODlf
ODg1MmNlDQo+IA0KPiBTeW1wdG9tczogd2l0aCB0aGUgZmlybXdhcmUgc2hpcHBlZCBpbiBsaW51
eC1maXJtd2FyZSAyMDI2MTEyNC0xLCB0aGUgY2FyZCBlbnRlcnMgYSBjcmFzaCBsb29wIHdoZW5l
dmVyDQo+IGl0IHRyYW5zaXRpb25zIG91dCBvZiBsb3ctcG93ZXIgc3RhdGUuDQo+IFRyYWZmaWMg
ZHJvcHMgaW4gbXVsdGktc2Vjb25kIGJ1cnN0cy4gZG1lc2cgcmVwZWF0czoNCj4gDQo+ICAgW0VS
Ul1mdyBQQyA9IDB4MjAxNTBiNmENCj4gICBGVyBFUEMvUkEgPSAweDIwMTQ4YmIyDQo+ICAgU0VS
IGNhdGNoZXMgZXJyb3I6IDB4NDAwMA0KPiAgIGZpcm13YXJlIGZhaWxlZCB0byBhY2sgZm9yIGxl
YXZpbmcgcHMgbW9kZQ0KPiAgIGMyaCByZWcgdGltZW91dA0KPiAgIHJ0dzg5OiBmYWlsZWQgdG8g
bGVhdmUgbHBzIHN0YXRlDQo+IA0KPiBUaGUgc2FtZSBzaWduYXR1cmUgaXMgcmVwb3J0ZWQgYnkg
bXVsdGlwbGUgdXNlcnMgb24gdGhlIEFyY2ggZm9ydW1zOg0KPiBodHRwczovL2Jicy5hcmNobGlu
dXgub3JnL3ZpZXd0b3BpYy5waHA/cGlkPTIzMTUxNjENCj4gDQo+IFdvcmthcm91bmQ6IGJvb3Rp
bmcgd2l0aCBydHc4OV9jb3JlLmRpc2FibGVfcHNfbW9kZT1ZIChvcg0KPiAiaXcgZGV2IHdsYW4w
IHNldCBwb3dlcl9zYXZlIG9mZiIpIHN0b3BzIHRoZSBjcmFzaGVzIGVudGlyZWx5IGFuZA0KPiBy
ZXN0b3JlcyBzdGFibGUgY29ubmVjdGl2aXR5LiBVc2VycyB3aG8gZG93bmdyYWRlIHRvIGxpbnV4
LWZpcm13YXJlDQo+IDIwMjYxMDE5IGFsc28gcmVwb3J0IHRoZSBjYXJkIHdvcmtzIGFnYWluLg0K
DQpQbGVhc2UgdHJ5IGlmIHRlc3QgZmlybXdhcmUgWzFdIGNhbiBoZWxwIHlvdS4gDQoNClsxXSBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC13aXJlbGVzcy9jZGVhMGNhMGUxZjM0MzVmYWUy
MjBiMWE2MjRhZGI5OEByZWFsdGVrLmNvbS8NCg0KDQoNCg==
