Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989157;
	b=mlFFBjdIg2wf5YcfiaSaRL06Ck3uBuQM2fE9dh3dvJNNl27NWX/VmLRyKEMWdPixaOF7
	 36GRoX12uaS6M8DaxwMpkfc9xCPJ7n8h8uGXFkU51gcNXOciYRznuNXbAzTvY5Zr9TItC
	 5F3eRVbhsLyR9Lvft2c74tO+OX5gHKD3ua7O7RLt5ABIqWmBFn+wBuUGMjKdYOo//Z2Ec
	 NhT8XbBAxdApSkHw0WM8W+YjuiMJVElzxsjSB543iZy3qjujvjKZ8Ir7Jst+H0ZB8gr0a
	 6aN4uLPYyVxkIknENwgBMKqZ/MSAmCjNvZNz253dyFriQYvg7eovyKUddLNkN8rOZoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989157;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=mukzm7LtLvBVgU4HUsVcaIhSPUe1ygy8kWF+/wV4xvU=;
	b=qFK6JAC6hOUgBqUe/SRHnL35954B9y8o3lLxPKWzhr9+d5fiU5jM1r9JZjtnYKOjJFnY
	 SkBq3Hn1Fj4H+glRguKjsNwm6Z9787JC/7FlCULdMgPx9bRU4HfccvPStavWpn83YMoAz
	 V7PWfpw6WgUraTfQMPwBYVyEoGorm9Rj0gkPmOX2q9FmZllmoiObVNUuu1L+642TFnfUj
	 p8Y53swYlvUkSHIuDc0MellRYEszv6V5UvRKuIkjTwiIeX4yQhHCrS/6s1qYDLfoLkyvd
	 ppH67VCwmvsDLe7EFnFBwyZ5cSYQdrajxNrJH80dz2+QtOGAcgq9izw6b3o71EwIYUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=IhaSSkI1;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F45B606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 01:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F45B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=IhaSSkI1
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BN1Ol6X22175500, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797989087; bh=mukzm7LtLvBVgU4HUsVcaIhSPUe1ygy8kWF+/wV4xvU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=IhaSSkI1h+TqXhYeqF87wQTAIp8Yq1RkeFuwnfhYyqBQ0zod7b/IWvs70R8Oqp2yB
	 RlV8HeU/Z9MwPxCRxs9UcVJGhlIN86zUw1qgLYS+/QxPXpoBvpp4VQ0pEDE6uriJvT
	 b12LS0b48JNWxdhHSuX9FuBDA8IkkNQwJL2lTVCldDxStkmiaQgn47lIlq8w99FEot
	 Zd9cgmOzNC//JPj3LSjkhCwa9YsyM/PQtrg+lgMhek75RFkjvkLfMxjSrGJGu3liH1
	 o9n9XQh8RowzXRNrxPEvUfenU7tRBucve/9uNP3nptHbRhigUUV1m8UwXWd60Q5WZp
	 b52Lx2q0ACu2Q==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BN1Ol6X22175500
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 23 Dec 2026 09:24:47 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 09:24:47 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 09:24:47 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 23 Dec 2026 09:24:47 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "martin@rfdeck.de" <martin@rfdeck.de>, Luka Gejak <luka.gejak@linux.dev>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, noliox <noliox@proton.me>, Sascha
 Hauer <s.hauer@pengutronix.de>, Hans Ulli Kroll <linux@ulli-kroll.de>,
	neo_jou <neo_jou@realtek.com>, Kalle Valo <kvalo@kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: usb: do not return stale data from
 a failed register read
Thread-Topic: [PATCH rtw-next] wifi: rtw88: usb: do not return stale data from
 a failed register read
Thread-Index: AQHdkZIP6UtYFdMehkC2cxCVr6Tr67dob4+AgAA/qQCAASQWoA==
Date: Wed, 23 Dec 2026 01:24:46 +0000
Message-ID: <54d67eecb9f749479b6977e2364bcd4a@realtek.com>
References: <20261221212500.297849-1-martin@rfdeck.de>
 <20261222120307.70290-1-luka.gejak@linux.dev>
 <20261222165058.Horde.n1VmAI1_6n1q3Geh53EOVwu@mail.your-server.de>
In-Reply-To: <20261222165058.Horde.n1VmAI1_6n1q3Geh53EOVwu@mail.your-server.de>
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

DQptYXJ0aW5AcmZkZWNrLmRlIDxtYXJ0aW5AcmZkZWNrLmRlPiB3cm90ZToNCj4gSGkgTHVrYSwN
Cj4gDQo+IHRoYW5rcyBmb3IgdGhlIHJldmlldy4NCj4gDQo+ID4gT24gUlRMODgyMkNVLCBhIGZh
aWxlZCByZWFkIG9mIFJFR19TVEFUX1JQVCBjYW4gbm93IGxlYXZlDQo+ID4gcnR3ODgyMmNfZHBr
X2NhbF9ncygpIHN0b3JpbmcgYSB6ZXJvIGdhaW4uIEEgYml0IGZ1cnRoZXIgZG93biwNCj4gPiBy
dHc4ODIyY19kcGtfY2FsX2NvZWYxKCkgZGl2aWRlcyBieSBpdC4NCj4gPiBbLi4uXQ0KPiA+IEkg
Y2FuIHNlbmQgYSBmaXggZm9yIGl0LCBvciB5b3UgY2FuIGlmIHlvdSBwcmVmZXIuDQo+IA0KPiBZ
b3UncmUgcmlnaHQsIEkgbWlzc2VkIHRoYXQuIFBsZWFzZSBnbyBhaGVhZCB3aXRoIHRoZSBmaXg6
IEkgaGF2ZSBubw0KPiBSVEw4ODIyQ1UgdG8gdGVzdCBpdCBvbi4gTXkgcGF0Y2ggc2hvdWxkIHRo
ZW4gb25seSBnbyBpbiBhZnRlciB5b3Vycy4NCj4gDQoNCk1heWJlIHdlIGNhbiByZXR1cm4gbWFn
aWMgbnVtYmVyIHN1Y2ggYXMgMHhkZWFkZGVhZCBpbnN0ZWFkIG9mIDB4MCB0bw0KcHJldmVudCBk
cml2ZXIva2VybmVsIGNyYXNoLiANCg0KPiA+IEkgdGhpbmsgeW91ciBzdWdnZXN0aW9uIGluIHRo
ZSBlYXJsaWVyIHRocmVhZCB0byBsZXQgdGhlIGNhbGxlciBza2lwDQo+ID4gdGhlIHdyaXRlIG9u
IGEgZmFpbGVkIHJlYWQgbWFrZXMgc2Vuc2UgaGVyZS4NCj4gDQo+IEFncmVlZCwgMCBpcyBvbmx5
IHByZWRpY3RhYmxlLCBub3QgY29ycmVjdC4gVGhlIGNhbGxlciBjYW4ndCBzZWUgdGhlDQo+IGZh
aWx1cmUgdG9kYXksIHRob3VnaCwgYmVjYXVzZSByZWFkOC8xNi8zMiByZXR1cm4ganVzdCB0aGUg
dmFsdWUuIFRoZQ0KPiBzYW1lIGdvZXMgZm9yIGV2ZXJ5IHJ0d193cml0ZTMyX21hc2soKSBhbmQg
cnR3X3dyaXRlMzJfc2V0KCkuDQoNCkxpa2UgYWJvdmUgc3VnZ2VzdGlvbi4gDQoNCj4gDQo+IFBp
bmctS2UsIGhvdyB3b3VsZCB5b3UgbGlrZSB0byBoYXZlIHRoYXQ/IEkgY291bGQga2VlcCB0aGlz
IHBhdGNoIGFzIGl0DQo+IGlzIGFuZCBhZGQgYSBzZWNvbmQgb25lIHRoYXQgcmVwb3J0cyB0aGUg
ZXJyb3IgZm9yIHRoZSBMRUQgcmVhZCBvbmx5LA0KPiBzbyB0aGF0IGxlZF9zZXQoKSBza2lwcyB0
aGUgd3JpdGUuIE9yIHdvdWxkIHlvdSByYXRoZXIgaGF2ZSBpdCBzb2x2ZWQNCj4gaW4gdGhlIHJl
YWQgb3BzIGZvciBhbGwgY2FsbGVycz8NCg0KSWYgYWJvdmUgc3VnZ2VzdGlvbiBjYW4ndCBmaXgg
YWxsIHRoZSBjYXNlcyAob3IgaW50cm9kdWNlIG90aGVyIGlzc3VlcyksDQpqdXN0IHZhbGlkYXRl
IHRoZSByZXR1cm4gdmFsdWVzIGZvciBlYWNoIG9mIHRoZW0uIChJIGhvcGUgbm90IG11Y2gpLg0K
DQpQaW5nLUtlDQoNCg0K
