Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179522;
	b=D7vo6gzdcI9fcc4SGe8E+mGOfzCZ0sar2w/P8QDuryXTiDXxYYZY+ZNf3Whx985JalFu
	 wWoHyFrjbt/uJ1wn/Zy6zkcNG+GxTX1bjlH8FR3OYTImXO/aey+HhM90h4+ICYk5SpVrR
	 ahXtNCafrxksCbIn+AjNqqF6ZMOqPpnfKWJTafNOXQFwlwkBJKmRJQpae+o7O/6rLuvSu
	 H4cQgeTKu0vwYl9LKQDwl5nK/vGLC52t4MJBJidbAZ4gnZaxnwkDR6/quqhlgy46gmTUL
	 2sHJ/8cvjEjAERdEgZ9pI7WZ2YCqsMRIEX0DC5phBZDvYEhszrUdXqnNmONsUKEpsaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179522;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=mrOEX3sNlz13QQ2rzTQVyJcivZHvGwqGHLGzRi5AEpI=;
	b=pwqFawQRKTtXU+AlfPchWbLxtfHXGfgsfHGhncB6ER/7FefzPLk3sCOr3KwyDCnp+fYK
	 w8UR8wokohidanV3fBf8DR2R3VUmuR9Hb5yzArRtwcW5V+viklvMvHdvidbuRgjRiiAih
	 cJhVcSwO0/5SRv4Na7iE8FRea/3NKDTNqD4fPvd0cR9YAY27SgiuxiGarFkEglFxzlL4y
	 KmbgImqzUU8AyQMYl8EhKXMEQhz/v6bcfV+AYDknBDeUrfNOcAz3Ng1PkFn5v/KuPduf6
	 MeCdRYNfJEJnjwL7TOM3OXbFwkGLzQ2enxtC+fBnADnru9GtqozID26DLCywbtgm1Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=YiKsd1vW;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB1D606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 02:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB1D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=YiKsd1vW
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B22jH0B1638582, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796179517; bh=mrOEX3sNlz13QQ2rzTQVyJcivZHvGwqGHLGzRi5AEpI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=YiKsd1vWRrC969H91/EXNJzLC3UhGYJ6J+IWfjCBm0Rm26QxcG8T9t96hp1a3Slnm
	 Fa5DiFhHgn33bIWyYCFgu6ETnsiJLxfhTsMG0i5M0XmuGQmGQNaGWPlLGpJH+LdYYp
	 oHnDpOtVTic8U03HJDo+9i5e1JbMtdBcmGTDILDSu3fxZIUMoMwKahxU7K9Sh/oCIv
	 3gWjOMtgHm+iUOO3+MSJqznx3X0xRqut/uv+ocF7Anc9fSP4sZalA2l9L18VlYvjPc
	 kdT4hGHUHp7rFiwnOu9dcUepNhqUlEvQjpquNfKqccXvmmqjb2dZm7tjc4oNTLBerd
	 d7Vk8ZU5WHL0w==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B22jH0B1638582
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 10:45:17 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:45:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:45:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 10:45:17 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Artem Dinaburg <artem@trailofbits.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtw89: usb: cancel TX URBs on probe failure
Thread-Topic: [PATCH] wifi: rtw89: usb: cancel TX URBs on probe failure
Thread-Index: AQHdgdH54FklFnFSdkWw3Vot6FtntrdI+ckQ//+JYICAAIcaAA==
Date: Wed, 2 Dec 2026 02:45:17 +0000
Message-ID: <236dba9694974061803b5a1808704445@realtek.com>
References: <20261201202421.32470.11331.01-rtw89-usb-probe-tx-anchor-patch@trailofbits.com>
 <9515171c935b4f3989a9b693e953c328@realtek.com>
 <CAP3zxaDMM5Dv0wz33X99Rv26+F_G9KMHiMEMz0CBROp9qJWx2Q@mail.gmail.com>
In-Reply-To: <CAP3zxaDMM5Dv0wz33X99Rv26+F_G9KMHiMEMz0CBROp9qJWx2Q@mail.gmail.com>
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

QXJ0ZW0gRGluYWJ1cmcgPGFydGVtQHRyYWlsb2ZiaXRzLmNvbT4gd3JvdGU6DQo+IFBpbmctS2Ug
U2hpaCB3cm90ZToNCj4gPiBBdCBwcm9iZSBwYXRoLCB0aGVyZSBpcyBubyB0cmFuc21pdHRpbmcg
ZGF0YS4gSG93IGNvdWxkIGEgVFggVVJCcyBpbiBmbGlnaHQ/DQo+ID4gQ2FuIHlvdSBwb2ludCBv
dXQgd2hpY2ggcG9pbnQgY2F1c2VzIEtBU0FOIHJlcG9ydD8NCj4gDQo+IEhpIFBpbmctS2UsDQo+
IA0KPiBUaGlzIHdhcyBub3QgYSBwaHlzaWNhbCBkZXZpY2UuIEl0IHdhcyBhbiBlbXVsYXRlZCA4
ODUyQlUgdGhhdCB3ZSBidWlsdA0KPiBmb3IgdGVzdGluZyBVU0IgZHJpdmVycywgYW5kIGl0IGRp
ZCBub3QgY29tcGxldGUgdGhlIGJ1bGstT1VUDQo+IHRyYW5zZmVycyBpdCB3YXMgc2VudC4NCj4g
DQo+IFRoZXJlIGlzIG5vIGRhdGEgdHJhZmZpYyBkdXJpbmcgcHJvYmUsIGJ1dCBmaXJtd2FyZSBk
b3dubG9hZCBnb2VzDQo+IHRocm91Z2ggdGhlIHNhbWUgVFggcGF0aCBhbmQgYW5jaG9ycyBpdHMg
VVJCcyBvbiB0eF9zdWJtaXR0ZWQ6DQo+IA0KPiAgIHJ0dzg5X3VzYl9wcm9iZSgpDQo+ICAgICBy
dHc4OV9jaGlwX2luZm9fc2V0dXAoKQ0KPiAgICAgICBydHc4OV9jaGlwX2VmdXNlX2luZm9fc2V0
dXAoKQ0KPiAgICAgICAgIHJ0dzg5X21hY19wYXJ0aWFsX2luaXQoKQ0KPiAgICAgICAgICAgcnR3
ODlfZndfZG93bmxvYWQoKSAgICAgICAgICAgICAgLyogdXAgdG8gNSBhdHRlbXB0cyAqLw0KPiAg
ICAgICAgICAgICBfX3J0dzg5X2Z3X2Rvd25sb2FkX2hkcigpDQo+ICAgICAgICAgICAgICAgcnR3
ODlfaDJjX3R4KCkgICAgICAgICAgICAgICAvKiBSVFc4OV9UWENIX0NIMTIgKi8NCj4gICAgICAg
ICAgICAgICAgIHJ0dzg5X3VzYl9vcHNfdHhfa2lja19vZmYoKQ0KPiAgICAgICAgICAgICAgICAg
ICBydHc4OV91c2Jfd3JpdGVfcG9ydCgpICAgLyogdXNiX2FuY2hvcl91cmIodXJiLA0KPiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgJnJ0d3VzYi0+dHhfc3Vi
bWl0dGVkKSAqLw0KPiANCj4gRWFjaCBkb3dubG9hZCBhdHRlbXB0IHRpbWVkIG91dCB3aXRoIGl0
cyBVUkIgc3RpbGwgYW5jaG9yZWQuIA0KDQpUaGFua3MgZm9yIHRoZSBleHBsYW5hdGlvbiBpbiBk
ZXRhaWwuIEkgbWlzc2VkIHRoaXMgcG9pbnQgdGhhdCBpdCBtaWdodCANCmJlIHRpbWVkIG91dCBk
dXJpbmcgZG93bmxvYWRpbmcgZmlybXdhcmUuIA0KDQpBY2tlZC1ieTogUGluZy1LZSBTaGloIDxw
a3NoaWhAcmVhbHRlay5jb20+DQoNCg0K
