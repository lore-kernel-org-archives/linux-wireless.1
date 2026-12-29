Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509413;
	b=q1B/1oijCMObCP+SoIVwCUc32xAjdDOXWk9QsIzBq0ALLvbqxTidK+NCc4RU0/O0hL2C
	 TTAv37ikgldYW/WFuBBIzZafZmSy2wRo61b8nfbeLyuSqW21ApfuyDVyOi7h1JH7Haw3S
	 C3SJJ+6RBHxIku8PPeTblcd3A3SzEKWzEAk3Ywe1L1PO6Zo9EEXfMPrgvSOy85T3Jdqdc
	 uTEL9JrEWpp7d4uQjwpGg6y2Khtb7rIY4nJLu4rhLxm+9+EGyRHbd5lUzF74A4a+NhWMY
	 HDczFOWABtCqHEnvodYTsrxqX4VmnoGqaA0AEbTruu0tGArO+J488vKBVc2PMRNXwHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509413;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=TzWquJEhWrX26/7kljXncAodgShyCVbiL3H7i+xoJEw=;
	b=NQ5w2jzvTDaZxQ76wnD9CK08/j/vJ1m6LAPr+QkBahGKcF5fjvCZrN5lPhA002OVEoZU
	 7AUvBztOSbo5E26mKDl9PfLG1OqvFX7koQKkeJX2ALS5gbW3FdIsDElajyOZ6dQTJ2N5y
	 XMa1DhmkZGLnuQ1LNQZ1WxHG4O8oSSFDUnZqSly1F3c4CCnKHUVcLtvRYK9T/C0oer1v0
	 HSoOVS6gw+G4QggsRDh3v2C34v0HwL/Ge0xJQq2ieBfgJtPvrBOlGC32vfH9SQFhTq6Yc
	 PuCwjkO7liGmVH30PdFWGPLzA0Q6q/fbfap/7Bc9S9dX2kzuIbYcjd/Q88drqCZXgsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="Yny/Gcdm";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257AF606A685
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 01:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 257AF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Yny/Gcdm
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT1uHbyD2897758, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798509377; bh=TzWquJEhWrX26/7kljXncAodgShyCVbiL3H7i+xoJEw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Yny/GcdmWNbx813OMYh0X2V8SW6jh54VgCJxjoZLZckym6oDUhO72/Wcpia288X6L
	 2PNgAW+eY1zu8Kz1Dyj/YVmpIrunPgFJF1hOne7GxZmGBE6PtMIMLLWt66Y1cogMY7
	 e9rjikDey8+GQbIwbDfTFVG4MiLOwdaAAJ5fy08F7V8kiOm+uQPbZC/aKU1iadxYc1
	 FttWsHDBFvGcJrpw1XcOqhEGpmVmmqJDckJ7ViUx/CdbHMSk3yep6MFyhEB9QULYs+
	 jC7okhJpa0AK+QxbzqoUS+EkU45/TNCYgWc9cow3bdP/rY5yNQAAvm0RyDmuSr0Iu6
	 cim/Th7m8/wNQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT1uHbyD2897758
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 09:56:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 09:56:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 09:56:17 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?utf-8?B?R2VvcmcgTcO8bGxlcg==?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v6 1/9] wifi: rtl8xxxu: move
 dynamic_tx_rpt_timing_counter from ra_info to priv
Thread-Topic: [PATCH rtw-next v6 1/9] wifi: rtl8xxxu: move
 dynamic_tx_rpt_timing_counter from ra_info to priv
Thread-Index: AQHdjJOfIpjU93gbU0yoEjb5FEc90rdzVleQ
Date: Tue, 29 Dec 2026 01:56:17 +0000
Message-ID: <95bbba8a6bf24446b4070306f3e28d52@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-2-mehmet.fide@gmail.com>
In-Reply-To: <20261215125548.2635981-2-mehmet.fide@gmail.com>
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

TWVobWV0IEZpZGUgPG1laG1ldC5maWRlQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEZyb206IEdlb3Jn
IE3DvGxsZXIgPGdlb3JnbXVlbGxlckBnbXgubmV0Pg0KPiANCj4gZHluYW1pY190eF9ycHRfdGlt
aW5nX2NvdW50ZXIgaXMgbm90IHBlciBtYWNfaWQsIGJ1dCB1c2VkIGFjcm9zcyBhbGwNCj4gbWFj
X2lkcy4NCj4gDQo+IFRoaXMgaXMgdGhlIHNhbWUgYXMgaXQgaXMgaGFuZGxlZCBpbiBvdGhlciB1
cHN0cmVhbSBkcml2ZXJzIFsxXVsyXSB3aGljaA0KPiBzdXBwb3J0IEFQIG1vZGUuDQo+IA0KPiBU
aGlzIGlzIGEgcHJlcGFyYXRpb24gZm9yIGhhdmluZyBvbmUgcmFfaW5mbyBwZXIgbWFjX2lkLiBJ
dCBkb2VzIG5vdA0KPiBjaGFuZ2UgYW55dGhpbmcgZm9yIHN0YXRpb24gbW9kZS4NCj4gDQo+IFsx
XSBodHRwczovL2dpdGh1Yi5jb20vbHdmaW5nZXIvcnRsODE4OGV1L2Jsb2IvbWFzdGVyL2hhbC9I
YWw4MTg4RVJhdGVBZGFwdGl2ZS5jI0wyNDgNCj4gWzJdIGh0dHBzOi8vZ2l0aHViLmNvbS9sd2Zp
bmdlci9ydGw4MTg4ZXUvYmxvYi92NS4yLjIuNC9oYWw4MTg4ZXJhdGVhZGFwdGl2ZS5jI0wyODUN
Cj4gDQo+IFNpZ25lZC1vZmYtYnk6IEdlb3JnIE3DvGxsZXIgPGdlb3JnbXVlbGxlckBnbXgubmV0
Pg0KPiBTaWduZWQtb2ZmLWJ5OiBNZWhtZXQgRmlkZSA8bWVobWV0LmZpZGVAc2NyZWVuaW5nZWFn
bGUuY29tPg0KDQpSZXZpZXdlZC1ieTogUGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+
DQoNCg0KDQo=
