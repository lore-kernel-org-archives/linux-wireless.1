Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510488;
	b=fMNBBCTmW1Dep2MukXQPf+nQ0ufTXphHslmy7oz0cQp0++EDJYvzVl8B9hXafLrzmway
	 G7uMhzHqvsZgQNn0vNH/lZM8lSLIxpwu0tpXKTc/tacLYtuWUFXM6wa7N7MnmCMbMRQL2
	 hPIb1xKeBWLwoqFgwd/32S2NOnqy0Smx3hzyjPrk8aGvI7WzuUGE3ACeYbCOJlNsaTozZ
	 VNBn8TE3KLdwHHtzKfmL+oy6ZoQdfMgps0sQEVc1WX2xgw0EyI5rLLyS6EzpEDVqZqvyy
	 tSjfDAMhpty/FsVhbe32T4fINACSIP9Ed8GPGpArX9MndwH5l1+QwAPT3gefIWLaexQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510488;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=QohowrKJgeJ/uOrvpEIZSYiMmwivEdxnhb0Tt1U00+c=;
	b=vfJENIt37ADVz4HepB8pw79hpEWsVYC5ZZVQ/s8rfbt19eGfWjVv78snChU+IjUcQ7mw
	 reDosZzXD9BC7Bo+AsxdI8ppObvnzJ40Wsr7e0dkjSxVV46o89Eo3tHMkBAwC7DLhlhvb
	 u+mxrexNlt4mFVpouKcJvZxx8OUdbm8U/CFK5X8nc2KP3+kIEpv97Lds3TgFVkQTRBKpK
	 AilRO2vRf0+WgtLxmvNHsdolt0l/LZDrKMml1jGTT4ow2KbcUPImcJtxfkjdUsPrEkwHZ
	 gKhVBXv7KfTfciIazBWWKYwYFJIeKkPu7AN6uWzboUj415EhIljo3BGmNVwM0dC793A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="hfA+fKW/";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2FF606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 02:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=hfA+fKW/
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT2EMoL42908203, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798510462; bh=QohowrKJgeJ/uOrvpEIZSYiMmwivEdxnhb0Tt1U00+c=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=hfA+fKW/DxTDyM8kP60oteNZZXopcTj/yCSoTNnW6O4z1wVUpk0vlqXNXgaV90xSL
	 UHvtGgynoU1OgFoRfAIqE4fZ+kg94jZYkPPR3C+jOFZsMV8jKO3sikS5hIilvyHF8F
	 AsoLMzTikGw1AIyqe2yKWLalRDb1O1U4x3sfZ6h6oZoFeDIBJROwWy5iJq04+nO7l6
	 RJf/70AZeZHdjpj2LafRT5TYAPneIhYaLvShRp/pMU4wg+Hlzcw0T6R3N45CtDQ0KI
	 JkYJl38UiNGAmhSAWGOkRa9SU3gE5eDJ4l9Ocy7bgYbavy4dqg2a8ux3eA6H/7Dn0u
	 rqgb9ZRC/mHUw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT2EMoL42908203
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 10:14:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:14:21 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 10:14:21 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?utf-8?B?R2VvcmcgTcO8bGxlcg==?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v6 3/9] wifi: rtl8xxxu: handle rate control per
 station for 8188e
Thread-Topic: [PATCH rtw-next v6 3/9] wifi: rtl8xxxu: handle rate control per
 station for 8188e
Thread-Index: AQHdjJOgb7cPSc7DuUKSAWGoDQ42f7dzWX/w
Date: Tue, 29 Dec 2026 02:14:21 +0000
Message-ID: <1fa2210697c246a4ac1ee0f16b235b18@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-4-mehmet.fide@gmail.com>
In-Reply-To: <20261215125548.2635981-4-mehmet.fide@gmail.com>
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

TWVobWV0IEZpZGUgPG1laG1ldC5maWRlQGdtYWlsLmNvbT4gd3JvdGU6DQo+ICB2b2lkIHJ0bDgx
ODhlX2hhbmRsZV9yYV90eF9yZXBvcnQyKHN0cnVjdCBydGw4eHh4dV9wcml2ICpwcml2LCBzdHJ1
Y3Qgc2tfYnVmZiAqc2tiKQ0KPiAgew0KPiAgICAgICAgIHUzMiAqX3J4X2Rlc2MgPSAodTMyICop
KHNrYi0+ZGF0YSAtIHNpemVvZihzdHJ1Y3QgcnRsOHh4eHVfcnhkZXNjMTYpKTsNCj4gICAgICAg
ICBzdHJ1Y3QgcnRsOHh4eHVfcnhkZXNjMTYgKnJ4X2Rlc2MgPSAoc3RydWN0IHJ0bDh4eHh1X3J4
ZGVzYzE2ICopX3J4X2Rlc2M7DQo+ICAgICAgICAgc3RydWN0IGRldmljZSAqZGV2ID0gJnByaXYt
PnVkZXYtPmRldjsNCj4gLSAgICAgICBzdHJ1Y3QgcnRsOHh4eHVfcmFfaW5mbyAqcmEgPSAmcHJp
di0+cmFfaW5mbzsNCj4gICAgICAgICB1MzIgdHhfcnB0X2xlbiA9IHJ4X2Rlc2MtPnBrdGxlbiAm
IDB4M2ZmOw0KPiAtICAgICAgIHUzMiBpdGVtcyA9IHR4X3JwdF9sZW4gLyBUWF9SUFQyX0lURU1f
U0laRTsNCj4gLSAgICAgICB1NjQgbWFjaWRfdmFsaWQgPSAoKHU2NClfcnhfZGVzY1s1XSA8PCAz
MikgfCBfcnhfZGVzY1s0XTsNCj4gLSAgICAgICB1MzIgbWFjaWQ7DQo+IC0gICAgICAgdTggKnJw
dCA9IHNrYi0+ZGF0YTsNCj4gLSAgICAgICBib29sIHZhbGlkOw0KPiAtICAgICAgIHUxNiBtaW5f
cnB0X3RpbWUgPSAweDkyN2M7DQo+IC0NCj4gLSAgICAgICBkZXZfZGJnKGRldiwgIiVzOiBsZW46
ICVkIGl0ZW1zOiAlZFxuIiwgX19mdW5jX18sIHR4X3JwdF9sZW4sIGl0ZW1zKTsNCj4gKyAgICAg
ICBzdHJ1Y3QgcnRsODE4OGVfdHhfcnB0IHR4X3JwdCA9IHsNCj4gKyAgICAgICAgICAgICAgIC5w
cml2ID0gcHJpdiwNCj4gKyAgICAgICAgICAgICAgIC5pdGVtID0gKHN0cnVjdCBydGw4MTg4ZV90
eF9ycHRfaXRlbSAqKXNrYi0+ZGF0YSwNCj4gKyAgICAgICAgICAgICAgIC5pdGVtcyA9IHR4X3Jw
dF9sZW4gLyBzaXplb2Yoc3RydWN0IHJ0bDgxODhlX3R4X3JwdF9pdGVtKSwNCj4gKyAgICAgICAg
ICAgICAgIC5tYWNpZF92YWxpZCA9ICgodTY0KV9yeF9kZXNjWzVdIDw8IDMyKSB8IF9yeF9kZXNj
WzRdLA0KDQpfcnhfZGVzY1s0XSBhbmQgX3J4X2Rlc2MgWzVdIHNob3VsZCBiZSBfX2xlMzIsIG5v
dCB1MzIuDQoNCj4gKyAgICAgICAgICAgICAgIC5taW5fcnB0X3RpbWUgPSAweDkyN2MsDQo+ICsg
ICAgICAgfTsNCg0KcHctYm90OiBjcg0KDQo=
