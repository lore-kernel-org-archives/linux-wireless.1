Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441070;
	b=5KcxzzuqoVLR76c0icOL4f04Vvyi8FIwHavNlMCcfo7oRBkbiVxz2MNo6kN+8NEBci1P
	 N3EoUvJkspg/tZnYEvBPmyRMJdtrCKTG5R+e+2f9BGNw/HbBPYpxbuuy5Zq0nqU8AufNh
	 kqugJsK4Ry0ZgWT0xyw/LIkPPg6Sm38YDGXrgQOqP/toKq7HdKj5Kvay+X1my04+s+YTe
	 09RpThvKx+yrbU3891K37m0seXEf/z7lEUZ455dPblglLz+gaR2V5bccfBOvvJAL+ATsd
	 gIaIpz9VbYFuzXFXTkhdbBf6A+or383FC2+yc//PddHuNYWMWzGDAHp2ZJl0kRqUT0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441070;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OvEsHqSt0kbAyOz4vapAMm38OREW0VxiEruvAhxOq68=;
	b=D4vl7agJ7qQcWMlBdg+bG93+dVWVrrZCbw6evKZ04rliiIaWA2ITHiX1uf7rAotkdgdH
	 h0Hb6nlQgm9c/UdKLIsXskiadkMq77kcvqztjL9mgQ+NmzrK9Z+bJG8H9dEDBZKGLZsRA
	 1KGMWIgnsBcCCML8Nr3lH6gISos18fvlzR2YuQOTGBS0p5/R/A3LYLmbMH+1f0u5zLtpc
	 CQXVb7fN5f8NLDaOSYt+TssGVMmCHX/3KdJnEqItBfG+X41wQJQmpyKv4go+t6Grdh9r2
	 gVakUG6pgKwRyy8kwm1J3l+Xvjm1dMF9uGbIvyvWFiFO7zGatG3+wALmgub545BlwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=TMhnONm5;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E623606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 06:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E623606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=TMhnONm5
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS6vSN812214796, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798441048; bh=OvEsHqSt0kbAyOz4vapAMm38OREW0VxiEruvAhxOq68=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=TMhnONm5h/ggF6v+O8vgNR9PHpbkVjUe/Ukp2AtcvBAVU/TPZiCQrPmGweYX0NcyL
	 AOHuKriwhHUBGwxEKTeMhZAlRarIzZ8E2MEKhnvWJLfZaNZFhVq9fYibWVEwLAubdZ
	 qyhxGAVOnuYnVGvyUdLOCrHxpGGn8nnaZpO8mcMbDGvvld1fSVUkHd/gjLyndXI7Qo
	 CjLsWXWIWdFjlAqI00fxJEsUcHedw/DYh8OmHOrfMZ3ie/DJjhe4HcmBGHciPLDe0Y
	 hSQL/OSBl9dreC4hg7gEJobn7SVfe7QIR/Dm4r25wHAyTPJU/dIEiMU8DKdsO35zwl
	 J3XYtvbh5kyrA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS6vSN812214796
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 14:57:28 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 14:57:28 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 14:57:28 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 14:57:28 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Jaeyeong Lee <lee@jaeyeong.cc>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtw89: release PNO packet offloads on setup failure
Thread-Topic: [PATCH] wifi: rtw89: release PNO packet offloads on setup
 failure
Thread-Index: AQHdldSfmcWzhsG2bUSU19XhmOwwfbdyAYLA
Date: Mon, 28 Dec 2026 06:57:28 +0000
Message-ID: <dcbf7b311a7b49c6bdcd61c62c06a3af@realtek.com>
References: <20261227.bug22.266b48aad3bde087@jaeyeong.cc>
In-Reply-To: <20261227.bug22.266b48aad3bde087@jaeyeong.cc>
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

SmFleWVvbmcgTGVlIDxsZWVAamFleWVvbmcuY2M+IHdyb3RlOiANCj4gUE5PIHNldHVwIGNhbiBh
bGxvY2F0ZSB3aWxkY2FyZCBhbmQgcGVyLW1hdGNoIHBhY2tldC1vZmZsb2FkIElEcyBiZWZvcmUN
Cj4gYSBsYXRlciBhbGxvY2F0aW9uIG9yIGNoYW5uZWwtbGlzdCBjb21tYW5kIGZhaWxzLiBUaGUg
d2lsZGNhcmQgaGVscGVyDQo+IGNhbiBhbHNvIGZhaWwgYWZ0ZXIgYWxsb2NhdGluZyBJRHMgZm9y
IGVhcmxpZXIgYmFuZHMuDQo+IA0KPiBUaGUgd2lsZGNhcmQtaGVscGVyIGZhaWx1cmUsIHByb2Jl
LXJlcXVlc3QgYWxsb2NhdGlvbiBmYWlsdXJlIGFuZA0KPiBjaGFubmVsLWxpc3QgY29tbWFuZCBm
YWlsdXJlIHBhdGhzIHJldHVybiB3aXRob3V0IHJlbGVhc2luZyB0aGUgSURzDQo+IGFscmVhZHkg
YWxsb2NhdGVkLiBQZXItbWF0Y2ggbGlzdCBlbnRyaWVzIGNhbiByZW1haW4gYWxsb2NhdGVkIHRv
by4NCj4gU3Vic2VxdWVudCBzZXR1cCBjYW4gbG9zZSB0cmFjayBvZiB0aGVzZSByZXNvdXJjZXMu
DQo+IA0KPiBSdW4gdGhlIGV4aXN0aW5nIHJlbGVhc2UgaGVscGVyIG9uIHRoZXNlIGZhaWx1cmUg
cGF0aHMsIGFzIGlzIGFscmVhZHkNCj4gZG9uZSBmb3IgcGFja2V0LW9mZmxvYWQgaW5mb3JtYXRp
b24gYWxsb2NhdGlvbiBhbmQgY29tbWFuZCBmYWlsdXJlcy4NCj4gTWFyayBlYWNoIHdpbGRjYXJk
IElEIHVudXNlZCBhZnRlciBkZWxldGluZyBpdCBzbyBsYXRlciBjbGVhbnVwIGNhbm5vdA0KPiBh
dHRlbXB0IHRvIGRlbGV0ZSB0aGF0IElEIGFnYWluLg0KPiANCj4gVGhpcyBpc3N1ZSB3YXMgZm91
bmQgd2l0aCBzdGF0aWMgYW5hbHlzaXMuDQo+IA0KPiBGaXhlczogYzBiYzFiY2UxMmU0ICgid2lm
aTogcnR3ODk6IHdvdzogYWRkIFdvV0xBTiBuZXQtZGV0ZWN0IHN1cHBvcnQiKQ0KPiBTaWduZWQt
b2ZmLWJ5OiBKYWV5ZW9uZyBMZWUgPGxlZUBqYWV5ZW9uZy5jYz4NCg0KQWNrZWQtYnk6IFBpbmct
S2UgU2hpaCA8cGtzaGloQHJlYWx0ZWsuY29tPg0KDQpCdXQgcGxlYXNlIHJlYmFzZSBvbnRvIHJ0
dy1uZXh0IGJyYW5jaCBvZiBydHcgdHJlZS4NCmh0dHBzOi8vZ2l0aHViLmNvbS9wa3NoaWgvcnR3
LmdpdA0KDQpCVFcsIHJ0dzg5X2h3X3NjYW5fcmVsZWFzZV9wa3RfbGlzdCgpIGhhcyBzaW1pbGFy
IHBhdHRlcm4uIENvdWxkIHlvdQ0Kc2VuZCBhIHBhdGNoIHRvIGZpeCBpdD8NCg0KcHctYm90OiBj
cg0KDQoNCg0K
