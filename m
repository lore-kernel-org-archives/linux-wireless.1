Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170921;
	b=gJYV83BZgmH8g2JXcPcxunhcE6x17anaKye/9KSk9Xv6h+Z9kzmWPig9apBAuDTQ0ln3
	 9B4TC/fa+evAFyERig77J68Vr+EE2kNNBx2y3yr/PNcZD2FPtl2jhumrm4P/dkd4PFSPE
	 G1dNYwcyWkqJ9XI5x7J/rF08+hXpswq0E2j276n61r+vDwAo0sDfoAAcx+S1o7fLiJqZ6
	 asOlLEybKJVjdxDWnPpOJSv6j1Zksci22fNbppjgTDCO6T8RRJ/4XhZvhRsQdZCuJpnhj
	 82RWGBL9pwBH4oQjILNUS7Vfm2qE37CGB9WdSdIn80mv4+U+Cx05xiF8c1yBdiT6MJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170921;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=tlzbiF+3oXxM44ne6UZw+5Pbd0zCVSxG+0UYZYBpvR8=;
	b=CuT8wgD/fQRF+JXlt7GG/2m3P+xqHsGN3GQJ1pDahe2QTHRZjGxDvserLbEtJrtYE0Ln
	 /JuuZ2ZVCiAmO9nM6ELbnuZGEIhiAvILLtzFzyv0d12St3KWr/cNUbb8iNQyl4wZy4+c3
	 Wn26Qb0LQGlhMPKKTZJo6jRiic3ezE5169C8Rp9bPL464HlytGNSIPjjF3tW9C+vP0AHH
	 bhxKPC8MjYjx+Yst98Aic0aXeTxBSJshl8pDrqC29rm2cfhxL21X4uJc2h9a4LEOrtleg
	 8EUGphaaz1UL9CI44YYcdcQdo9OT5Nunalj833PqJxtH0/nXqo0c45h6QtxGFbtraAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Ok2bvt10;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889F6606A320
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 00:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 889F6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Ok2bvt10
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B20LsX62501804, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796170915; bh=tlzbiF+3oXxM44ne6UZw+5Pbd0zCVSxG+0UYZYBpvR8=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Ok2bvt10Txujct82uToqhCd71l029STSrfvALflItuQjMGUWW7ip4OxsGdi1h1uG0
	 mbaKDYiU0xUq8E2lAoTaGL1hMKvWxzWCIt/jYdtJIerbRtWoumyNVMygGxu/faNaZQ
	 7JsLhDxMVB0qQI+qkwGy5rOrrdbou57BPIgoWunWipZhBYJTxIPvrJJGnyVi8PUR46
	 o0e18nwxN5ozE5SpT6tX67O9+RO02q0p4jN/aeiPCxD7VnpzBesBOqV2KuNxlgxg8a
	 hEEDOYy/W01NF6I0ZQc8BOY6L5hpW723BLgZ1hBDHTz3mQeDxiZql/AZbFsELe+egj
	 bR2XfMtomp78A==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B20LsX62501804
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 08:21:54 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 08:21:55 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 08:21:54 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 08:21:54 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?QW50b25pbyBNYXJ0w61uZXogUmFtw61yZXo=?=
	<antoniomartinezramirez@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
CC: "hjf3108@gmail.com" <hjf3108@gmail.com>, "hemanth.selam@gmail.com"
	<hemanth.selam@gmail.com>
Subject: RE: [PATCH rtw-next v2] wifi: rtlwifi: rtl8192ce: report no signal
 for frames without PHY status
Thread-Topic: [PATCH rtw-next v2] wifi: rtlwifi: rtl8192ce: report no signal
 for frames without PHY status
Thread-Index: AQHdgXlRDhDDxk3PRUaMAu8PXAU8ULdI4znA
Date: Wed, 2 Dec 2026 00:21:54 +0000
Message-ID: <efd1b5c9fda549f6a842eebed1b79ce5@realtek.com>
References: <20261201094926.19406-1-antoniomartinezramirez@gmail.com>
In-Reply-To: <20261201094926.19406-1-antoniomartinezramirez@gmail.com>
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

QW50b25pbyBNYXJ0w61uZXogUmFtw61yZXogPGFudG9uaW9tYXJ0aW5lenJhbWlyZXpAZ21haWwu
Y29tPiB3cm90ZToNCj4gV2l0aG91dCBQSFkgc3RhdHVzLCBydGw5MmNlX3J4X3F1ZXJ5X2Rlc2Mo
KSBza2lwcyB0aGUgUEhZIHRyYW5zbGF0b3IgYnV0DQo+IHN0aWxsIGFzc2lnbnMgcmVjdnNpZ25h
bHBvd2VyICsgMTAgdG8gdGhlIFJYIHNpZ25hbC4gVGhlIFBDSSBSWCBsb29wDQo+IHJldXNlcyBz
dGF0cyBhbmQgY2xlYXJzIHJ4X3N0YXR1cyBmb3IgZWFjaCBkZXNjcmlwdG9yLCBzbyBhIG1pc3Np
bmcNCj4gbWVhc3VyZW1lbnQgY2FuIGJlIHJlcG9ydGVkIGFzIGEgdmFsaWQgc2lnbmFsIHZhbHVl
IHdpdGgNCj4gUlhfRkxBR19OT19TSUdOQUxfVkFMIHVuc2V0Lg0KPiANCj4gU2V0IFJYX0ZMQUdf
Tk9fU0lHTkFMX1ZBTCB3aGVuIFBIWSBzdGF0dXMgaXMgYWJzZW50IGFuZCByZXRhaW4gdGhlDQo+
IGhpc3RvcmljYWwgKzEwIGFzc2lnbm1lbnQuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBBbnRvbmlv
IE1hcnTDrW5leiBSYW3DrXJleiA8YW50b25pb21hcnRpbmV6cmFtaXJlekBnbWFpbC5jb20+DQo+
IFJldmlld2VkLWJ5OiBIbyBKaWUgRmVuZyA8aGpmMzEwOEBnbWFpbC5jb20+DQoNCkFja2VkLWJ5
OiBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4NCg0KDQoNCg==
