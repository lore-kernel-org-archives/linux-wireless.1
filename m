Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585207;
	b=ZVfmWLxh3mO0xM2mzdoexuiDDXG/NLV/6R1+nRMQuiF2LvnaEh3TrQk0ZknUj7islEUT
	 tZN08cPimun3qbj6cZsxI6idTvWpBkHBKkDMgi6bfrUATjm1MYLqB4OHo94scOBy6CYRO
	 1S8+Rigpll/c5AsMbgUgoAY6kYAABhcAauLN0A0Y8K/ik/lLc8Y98Op/i/9dwZwximPMn
	 ubnLuyle8GCnXVnMR9CJ5p9TZi/zCxJ459nrJaPOHYYOOMYRItMj86+HteV5GercpGX/I
	 08ZuPqsg+UXx98FzKxesLJmwuBgqs7boLy1xVzGGwqMTFGpaQ4Rw2g5YXjjgfyA83Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585207;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=MSF03xi4qQnIPduSt4TtVKZnnUqzyDW4GuzEJquFCY0=;
	b=xODkOMugDArNM7gG6dV3tt6x9CWE9NsankfLB7BNbjL2iaKe7rLXV7B++/bPFm80SEMx
	 mPX2j8f9mQvmEhfgk6KQzxpd6ZI7C7ZzwJYYP9Tng29WXVZQAAnQA3NOfmHSsXvo5fG3U
	 InSrsFMpBdgv3hn50aDuhHnjHYL39DB07Shp0O2Btf+BZJ5TUy+uxFT8NS9aVWcP5w0zY
	 39iGMl9dx/gq9j+mAO6knKgll9SSV3jubNtGJGgiFYr2Y5wYIu5dtBhsKdH3Sr40c/2UW
	 ZqteAGGum9y5ABlXyEVgL0UlFpkYlsCxhuOkwtXAMJ2PwLyoIhzwS2la7SALm+vklfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JVNyb3To;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF89C606A32E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF89C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JVNyb3To
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BI9DCvK42359794, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797585192; bh=MSF03xi4qQnIPduSt4TtVKZnnUqzyDW4GuzEJquFCY0=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=JVNyb3ToAds4tFk14fT4SjTjghNkplixIm78YuA04Dmuc2wXFkA1nyE+ElvgqXehy
	 e1O6XMytmxpTUawONEbDqRSMoeurPYRupZFrGaqcgdb7dX9Th1JelLdi+BgIoGmnrN
	 JSLHHUOeMhBwn12vkKpQC5uM+TBhswU30pZTDkoPZ0RKwF/Oml5TCfIePNTuB4vVwG
	 ExeRdTChta1kUu7cMfm/OrZIyzJlt4/XLmGLuVrDFSFDKsjI2xJi/xHyZpGBq9vuC6
	 6QM/ObC0yCi7VjrcS8aZF9DZ/fJTHd2e7/P6xl0UXbA3QTJjPt8tIIeIZ6pym2tpMt
	 eM1ErICaYZJgw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BI9DCvK42359794
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 17:13:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 17:13:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Fri, 18 Dec 2026 17:13:12 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mayank Raut <msingh2127@gmail.com>
CC: Luka Gejak <luka.gejak@linux.dev>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtw88: listen to every beacon in LPS without
 firmware beacon filter
Thread-Topic: [PATCH] wifi: rtw88: listen to every beacon in LPS without
 firmware beacon filter
Thread-Index: AQHdjWOcz0+KTmMTskCKXZ4iajOGgrdgvAcAgABkagCAAPyrYP//14qAgACMrhA=
Date: Fri, 18 Dec 2026 09:13:12 +0000
Message-ID: <0bf9e0f987e04234a21c628c3b108bb3@realtek.com>
References: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com>
 <20261217135648.27546-1-luka.gejak@linux.dev>
 <CAEsGsFnBV6eKN_LkGkaxA6M4+2LUVgwYaOrNc=X5pmgjeSw6Ug@mail.gmail.com>
 <7cb3200b375c4cc79f342d7a9a7822ae@realtek.com>
 <CAEsGsFneGHawebr4m_GWK9MKNJJrNb1UKJs95gzv4dK9LbLWQg@mail.gmail.com>
In-Reply-To: <CAEsGsFneGHawebr4m_GWK9MKNJJrNb1UKJs95gzv4dK9LbLWQg@mail.gmail.com>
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

TWF5YW5rIFJhdXQgPG1zaW5naDIxMjdAZ21haWwuY29tPiB3cm90ZToNCj4gSGkgUGluZy1LZSwN
Cj4gDQo+IFRoYW5rcy4gSSdsbCBtb3ZlIHRoZSBjaGFuZ2UgaW50byB0aGUgUlRMODgyMkUgc2Vy
aWVzIGFuZCBsaW1pdCBpdA0KPiB0byB0aGF0IGNoaXAuDQo+IA0KPiBXaXRoIHBvd2VyIHNhdmUg
ZGlzYWJsZWQsIEkgZGlkbid0IGNvbnNpc3RlbnRseSBzZWUgZXZlcnkgYmVhY29uLg0KPiBJIGFs
dGVybmF0ZWQgcG93ZXIgc2F2ZSBvZmYgYW5kIG9uIHdpdGggaXcgb24gdGhlIFJUTDg4MjJFUyBh
bmQNCj4gbWVhc3VyZWQgdGhlIGNoYW5nZSBpbiAiYmVhY29uIHJ4IiBmcm9tIGl3IHN0YXRpb24g
ZHVtcCBvdmVyIDYwIHMNCj4gZWFjaCB0aW1lLiBUaGUgQVAgd2FzIG9uIDU3NDUgTUh6IHdpdGgg
YSBiZWFjb24gaW50ZXJ2YWwgb2YgMTAwIFRVDQo+IGFuZCBEVElNIHBlcmlvZCAyLCBzbyBJJ2Qg
ZXhwZWN0IGFib3V0IDU4NiBiZWFjb25zIHBlciB3aW5kb3cuDQo+IA0KPiAgICAgICAgICAgICAg
ICAgICAgICAgIFBTIG9mZiAgICBQUyBvbg0KPiAgIFJvdW5kIDEgICAgICAgICAgICAgICAgIDU4
NiAgICAgIDM3NA0KDQpUaGUgUFMgb2ZmIG9mIGZpcnN0IHJvdW5kIGlzIGV4cGVjdGVkLiANCg0K
PiAgIFJvdW5kIDIgICAgICAgICAgICAgICAgIDQ2NCAgICAgIDM2OQ0KDQpEaWQgeW91IGp1c3Qg
cG93ZXIgb2ZmIGFuZCBvbiB3aXRoIGl3IHdpdGhvdXQgbmV3bHkgY29ubmVjdGluZz8NCklmIHlv
dSByZWNvbm5lY3QgdG8gQVAgd2l0aCBQUyBvZmYgaW5pdGlhbGx5LCB0aGUgY291bnQgbWF5IGJl
DQpleHBlY3RlZC4gDQoNCkFzIHRoZSByZXN1bHRzLCBJJ2QgZ3Vlc3MgeW91IG1heSBkbyBSRiBj
YWxpYnJhdGlvbiBhZ2FpbiAobmVlZCBsb2NhbA0KbW9kaWZpY2F0aW9uKSB0byBzZWUgaWYgUkYg
cGVyZm9ybWFuY2UgY2FuIGJlY29tZSBub3JtYWwuIA0KDQpQaW5nLUtlDQoNCg==
