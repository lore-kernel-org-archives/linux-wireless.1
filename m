Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173708;
	b=ymhVTem1kJASngg2viDjJWEw8vQ4SzK/XCwi4Un3lRQ6uDE1YB5NqRvpRP0Xf2jDXKxZ
	 7QZymLfj9le58BBCXWoR3dRuXLykzsfmXoW37j21fQle+b3ACSPrjOgiSP7WND9cR1+o9
	 4IJsVwgIfBm9sxdUgwhbBK01LnyhABBQUgiuxuatiCSLgsFeKC0/D7QRQVa/cD1EJiMPu
	 UZGRH2mi8m0gj8uxsnXfCJC78ayOmvulTQOgwb7IBVZOo5cW3BcT22ABc66fe6cminv6L
	 XIBHDclhsGayAiZ0rA3GIOOtDqMBHm++bNVp2BZJFhnJI3jIRwgbm/Ou4O6SQzvvWUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173708;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7PSjyrox2WPTJwHRhJRBiJNlstL0jk9V8pgosUIzoKg=;
	b=1Y3RxGFOffCkSMOW0I8Y4nC+ZQ1BpjBdgDGBFKuHAm55kyf3pPgcoDpT3XoBzyyHpOkf
	 CmjwrJ8Vg9ZhSzyai7buhU3fkxqonfUWiJI6yEpw7f0ypJK1u6wvAAYUPKnsHawNpDajV
	 FIZ0wGR3OQdoPnomeYO+PRq9WfwUMRc65xIhZ6iohvWDM9L+BLKO8g/llUom0/Gk0jeT0
	 lAuiR0JZ4HxB64gEyPraExwELksOJoYMWmGagiQjzeJ83kyQ9ks4p+OC02+4NPABbrkM1
	 jrhvoeb6nZhR9LaYs9ayaw6ZOlJHNFppATgnwo04MaQcR5nAw6+GGV7VK52ffYKwYLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=CPQ4YmjU;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DE4606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 01:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=CPQ4YmjU
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B218N5P0521820, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796173703; bh=7PSjyrox2WPTJwHRhJRBiJNlstL0jk9V8pgosUIzoKg=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=CPQ4YmjUk3/uzrf9BoPKHjwWDk/g8C4q5GYvjOX6EbA2c/Yt+tOkkx+NQP0NKIpJ5
	 7RLXomMOWeZHPRiBj/BTkm/RTIVCijCkqdfEQrxtDRUwjWQgKjXh6llEt8VpnCU9RC
	 CcjJ+cUqTgcT5ME3Ucmzpaw+xgeiYEw56Z+nhXbzZnDfMG9M34mKjr2LyoidmcNnK2
	 3Tz7+Ahz/LuEscVxiF51VjEsL0M+VLR+D6Z3Txu2L+IzMN3SIQgMnQdf53H2r0za5H
	 /F7yIydZS+9Z/TNMCQ8KKgdr2meRfvY3cMx4m27OO98DwfC1vSUZVo33Oi5w8jdi7k
	 Flc6c/3z+sypw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B218N5P0521820
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 09:08:23 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 09:08:23 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 09:08:23 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: SXM RULEZ <sxm.garbage@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [BUG] rtw89: 8852ce: firmware 0.27.138.1 crashes (SER 0x4000,
 failed to leave lps state), 0.27.129.4 works
Thread-Topic: [BUG] rtw89: 8852ce: firmware 0.27.138.1 crashes (SER 0x4000,
 failed to leave lps state), 0.27.129.4 works
Thread-Index: AQHdfl0g8JkO5zHb7EuiV85L8yERirdI9hOQ
Date: Wed, 2 Dec 2026 01:08:23 +0000
Message-ID: <3d030a22c7c14c158e45daf6f30bd0f0@realtek.com>
References: <CA+qHB0qP9Bm2noNr2Z0M2mCE0YwGOL5tjFFCkjOGT8EsLxF9hw@mail.gmail.com>
In-Reply-To: <CA+qHB0qP9Bm2noNr2Z0M2mCE0YwGOL5tjFFCkjOGT8EsLxF9hw@mail.gmail.com>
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

U1hNIFJVTEVaIDxzeG0uZ2FyYmFnZUBnbWFpbC5jb20+IHdyb3RlOg0KPiBIaSwNCj4gDQo+IEFm
dGVyIHVwZGF0aW5nIGxpbnV4LWZpcm13YXJlIG9uIEFyY2ggTGludXgsIG15IFJUTDg4NTJDRSBz
dGFydGVkDQo+IGNyYXNoaW5nIHJlcGVhdGVkbHkuIERvd25ncmFkaW5nIG9ubHkgdGhlIGZpcm13
YXJlIGZpeGVzIGl0Lg0KPiANCj4gSGFyZHdhcmU6IFJlYWx0ZWsgUlRMODg1MkNFIFBDSWUgKHJ0
dzg5Xzg4NTJjZSwgMDAwMDowOTowMC4wKQ0KPiBLZXJuZWw6ICAgNy4zLjYtYXJjaDEtMQ0KPiBQ
YWNrYWdlOiAgbGludXgtZmlybXdhcmUtcmVhbHRlay0yMDI2MTEyNC0xLWFueS5wa2cudGFyLnpz
dCAoYmFkKSAvDQo+IGxpbnV4LWZpcm13YXJlLXJlYWx0ZWstMjAyNjEwMTktMS1hbnkucGtnLnRh
ci56c3QgKGdvb2QpDQo+IA0KPiBCYWQ6ICBydHc4ODUyY19mdy0yLmJpbiAgRmlybXdhcmUgdmVy
c2lvbiAwLjI3LjEzOC4xICgzZTZmZTgzOCkNCj4gR29vZDogcnR3ODg1MmNfZnctMi5iaW4gIEZp
cm13YXJlIHZlcnNpb24gMC4yNy4xMjkuNCAoM2YxYTUzMDIpDQo+IA0KPiBMb2cgd2l0aCAwLjI3
LjEzOC4xOg0KPiAgIHJ0dzg5Xzg4NTJjZSAwMDAwOjA5OjAwLjA6IFtFUlJdZncgUEMgPSAweDIw
MTUwYjZhICAocmVwZWF0ZWQpDQo+ICAgcnR3ODlfODg1MmNlIDAwMDA6MDk6MDAuMDogU0VSIGNh
dGNoZXMgZXJyb3I6IDB4NDAwMA0KPiAgIHJ0dzg5Xzg4NTJjZSAwMDAwOjA5OjAwLjA6IGZpcm13
YXJlIGZhaWxlZCB0byBhY2sgZm9yIGxlYXZpbmcgcHMgbW9kZQ0KPiAgIHJ0dzg5Xzg4NTJjZSAw
MDAwOjA5OjAwLjA6IGMyaCByZWcgdGltZW91dA0KPiAgIHJ0dzg5Xzg4NTJjZSAwMDAwOjA5OjAw
LjA6IHJ0dzg5OiBmYWlsZWQgdG8gbGVhdmUgbHBzIHN0YXRlDQo+ICAgaWVlZTgwMjExIHBoeTA6
IEhhcmR3YXJlIHJlc3RhcnQgd2FzIHJlcXVlc3RlZA0KPiANCj4gUmVsb2FkaW5nIHRoZSBtb2R1
bGUgd2l0aCAwLjI3LjEyOS40IG1ha2VzIHRoZSBlcnJvcnMgZGlzYXBwZWFyLg0KDQpQbGVhc2Ug
dHJ5IGlmIHRlc3QgZmlybXdhcmUgWzFdIGNhbiBoZWxwIHlvdS4NCg0KWzFdIGh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL2xpbnV4LXdpcmVsZXNzL2NkZWEwY2EwZTFmMzQzNWZhZTIyMGIxYTYyNGFk
Yjk4QHJlYWx0ZWsuY29tLw0KDQoNCg==
