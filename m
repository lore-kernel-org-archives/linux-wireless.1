Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344711;
	b=O8IHY1eYSPWyLxWHYyGL2KIx+PK+fQPkun0tbWFegdkOj2JI/guwNONUDdEUboU/zo9L
	 3+gJG756EHiS+ts5CSOKdaN8SU/BE27O53VF92/zC94Z8+vKxZPel7VtEfafrzoYx7iyu
	 YcyYWpaBnUJSrzzZhgSbUt5NiS8ITzHRRVTyo47vIrKX5ZIg5D4LG7ZB5SFAdg7MbKdnB
	 404F+bgyQtQC0CO+RAkNtqTJH0RS2gfnGQRYfCxyKLUO8pWmX20cBADU9fB5+4SHF+xR9
	 qGd+hlsItJwt6FYcpuffPVpLjcJ8ViqxApPaPD3vNRqefoct06IWd6mf8g3h/+lJL5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344711;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pUlmGYerOJFO7mM1dFRBhKEoXhljvT/FCyXXukPOGSQ=;
	b=Krj/sS9PFkyUXX6nHtpYqUBg5OSyqA254LFg6Oif5nQm91tZ8x3uDzfeZD9bmvDaRokW
	 alMbntIyRG25P2pWeuFpvyAluLisylZ1n1m1tEww+CnqUS4gMj+7v/SzZ/TTWLoejI1Pd
	 yX4q/F5uhiB4G/4HVKBicicmRoG8geJ51QfH0ocLfFXeSvk+g79LaXnLZ3edEoiyq21A0
	 u133q7ZmtrDLxn5SXI7m5Arfeb3AIxnKL022g9eHC+Q/gVXRFaPCTcJTwNXVkVsVt+HNM
	 0Z9BIypaZOS1TuoD0MSn+p+TeCK2ZqLluE+KY9Nn9DCa7y2YL1TKS3S+rni7jpk6inA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=VvUKYtkH;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBFA606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 00:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EBFA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=VvUKYtkH
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B40cOZm92394937, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796344704; bh=pUlmGYerOJFO7mM1dFRBhKEoXhljvT/FCyXXukPOGSQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=VvUKYtkHvT8rVJ9j7UTz+K13KONOpF1s/pP/XYXDa+NBtOw1ukEosDnt+YaRrMIQC
	 hEg3PEaAU0+T6vfY6n8EdGccc+o8WSTvCvvlCitAeSmFgrww/dld8a1TZ9WGOV+ySq
	 Es5T/bhbZRlanyrFM5Xr/RAO81KaT/NURvWx5YShPjHvS4db2+932dULK9fD4RNzTA
	 nXFO0b9J1mbEmPeKD2TWRPobPokPP+/u5ut83d1pl9jbzxhjM6EoLfkeTlQVTameY7
	 eaN6ugie+NMpbCPblJJKyNpFjnQCXDRFkMbTyfd0fn8EV4E+zVkIsthHNMkD6UHCJX
	 mV4d2d6WcG2NA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B40cOZm92394937
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 08:38:24 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 08:38:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 08:38:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Fri, 4 Dec 2026 08:38:22 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next v2 1/4] wifi: rtw89: pci: reject oversized RX
 packets
Thread-Topic: [PATCH rtw-next v2 1/4] wifi: rtw89: pci: reject oversized RX
 packets
Thread-Index: AQHdgjw/MrpDLAOVsUiCNbuKUlbyxLdLBL4g//+Za4CAAWuzUA==
Date: Fri, 4 Dec 2026 00:38:21 +0000
Message-ID: <910e0b25dc5a425fbaa522873ebad7df@realtek.com>
References: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
 <20261202090507.1613331-2-maoyixie.tju@gmail.com>
 <405b118715c246289e3b80b4cc2f717f@realtek.com>
 <CAHPEe=GZXNAzrwVQHpV2zJz9ugAATNvo0dbHw=90HzLe5S3RFQ@mail.gmail.com>
In-Reply-To: <CAHPEe=GZXNAzrwVQHpV2zJz9ugAATNvo0dbHw=90HzLe5S3RFQ@mail.gmail.com>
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

TWFveWkgWGllIDxtYW95aXhpZS50anVAZ21haWwuY29tPiB3cm90ZToNCj4gUGluZy1LZSBTaGlo
IDxwa3NoaWhAcmVhbHRlay5jb20+IHdyb3RlOg0KPiA+ID4gKyAgICAgICBpZiAodW5saWtlbHko
b2Zmc2V0ICsgY29weV9sZW4gPiBSVFc4OV9QQ0lfUlhfQlVGX1NJWkUpKSB7DQo+ID4NCj4gPiBZ
b3UgaGF2ZSB2YWxpZGF0ZWQgJ3J4X2luZm8tPmxlbiA8PSBSVFc4OV9QQ0lfUlhfQlVGX1NJWkUn
LCBhbmQNCj4gPg0KPiA+IHUzMiBjb3B5X2xlbiA9IHJ4X2luZm8tPmxlbiAtIG9mZnNldDsNCj4g
Pg0KPiA+IEkgdGhpbmsgdGhpcyB2YWxpZGF0aW9uIGlzIHVubmVjZXNzYXJ5Lg0KPiANCj4gV2hl
biByeF9pbmZvLT5sZW4gaXMgYmVsb3cgb2Zmc2V0LCBjb3B5X2xlbiB3cmFwcy4gRm9yIGZzICYm
IGxzLCB0aGUNCj4gY29kZSB0aGVuIGNvcGllcyBkZXNjX2luZm8tPnBrdF9zaXplIGJ5dGVzLCB3
aGljaCB0aGUgcnhfaW5mby0+bGVuDQo+IGNoZWNrIGRvZXMgbm90IGJvdW5kLg0KPiANCj4gV291
bGQgYSBjaGVjayBpbiB0aGF0IGJyYW5jaCBiZSBmaW5lIGluc3RlYWQsIGxpa2UgYmVsb3c/DQo+
IA0KPiAgICAgICAgICAgICAgICAgaWYgKGZzICYmIGxzICYmDQo+ICAgICAgICAgICAgICAgICAg
ICAgb2Zmc2V0ICsgZGVzY19pbmZvLT5wa3Rfc2l6ZSA8PSBSVFc4OV9QQ0lfUlhfQlVGX1NJWkUp
IHsNCg0KRGlkIHlvdSBtZWFuIHRoaXM6DQoNCiAgICAgICAgICAgICAgICAvKiBsZW5ndGggb2Yg
YSBzaW5nbGUgc2VnbWVudCBza2IgaXMgZGVzY19pbmZvLT5wa3Rfc2l6ZSAqLw0KLSAgICAgICAg
ICAgICAgIGlmIChmcyAmJiBscykgew0KKyAgICAgICAgICAgICAgIGlmIChmcyAmJiBscyAmJg0K
KyAgICAgICAgICAgICAgICAgICBvZmZzZXQgKyBkZXNjX2luZm8tPnBrdF9zaXplIDw9IFJUVzg5
X1BDSV9SWF9CVUZfU0laRSkgew0KICAgICAgICAgICAgICAgICAgICAgICAgY29weV9sZW4gPSBk
ZXNjX2luZm8tPnBrdF9zaXplOw0KICAgICAgICAgICAgICAgIH0gZWxzZSB7DQoNCkl0IGlzIGlu
IGFuIHVubGlrZWx5IHBhdGgsIHNvIGZpbmUgdG8gbWUuIA0KDQpCeSB0aGUgd2F5LCBpbiBkYXRh
IHBhdGgsIEknZCBtaW5pbWl6ZSB2YWxpZGF0aW9ucy4gSSB0aGluayBoYXJkd2FyZSB3aWxsDQpy
ZXBvcnQgY29ycmVjdCB2YWx1ZXMgYXMgZGVzaWduLiBJZiBub3QsIGhvdyBjYW4gaXQgd29yay4u
LiANCg0KUGluZy1LZQ0KDQo=
