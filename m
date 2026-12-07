Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625265;
	b=ywq67BTpT5P2jjDlklLjNLAnDV0NjlL/IspTkLLo57Ud2UaWSEV6XnEzwfQExiJUDHtF
	 cKyVCljj0Exa8ccrDheX+ut2LsPAoksid8997X+uunUU/pt//Bq4qxno8qQOxkVkMsAlC
	 lrjretWbldDJKiiJTXdnAWT57ki0R6IorF6vSnS8Gebs3ih/s/1P6dxhqVRYpduMjj00c
	 8eaS5Pgo97g7logjUv6x7XK+Xurah/f2zkPERzU7aanoiIQbR0wlnOJjZpvOCjJG1W/5U
	 hFe58ZZx3E2ohe6Z64b9pv+DA/bji9w4URotkdbIm8bug0kiTfaLkN3S2tmkucJDK8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625265;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=K4GIoT/1DQgDFtKUUe+mE16McAqzpfGi5ftBlaQ+KsM=;
	b=iAM9McLhWtOQ/UTXcxy7a9ldnc5PGD4EK2Pdxi5NHXlfvKStQ0nNwo/3Rh2ytTx1Ccr8
	 QkkOkc7EE58ihesBHw28CNnF8Prnccn8CKboaK8bGJm9bT1FXX4vxAsc/5qhBkYTHsfdC
	 ICfl4AahQXVcpKVCp0N+FMwDzC5+dSKhX+WldBbJ6NZUEdKPk5qdCfCwyZQ9qo9XznTI8
	 3skgOxXPRGi8t7WEIhjRKrAiZGDXWlevAJOTDgT5mJ5PsUDW7p7ZATay6N3pCTzk7MgI6
	 RNPaX7XDG209ZPCRcx/ZrHTXfYc5VXb8QXkerp0qs8gjOjCHidjmHXxyulmEbGpfW9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Byaffleu;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94189606A31F
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 06:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94189606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Byaffleu
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B76YJc44695543, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796625259; bh=K4GIoT/1DQgDFtKUUe+mE16McAqzpfGi5ftBlaQ+KsM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=ByaffleuFegLlbCZhRqgMsosxRpDW0OHkSJXElvYt31ZINNybMqUYV7EyIjprY9F1
	 TwYfqidCcMTkjsmithIiQjmbiqkVwT9prsgFg9QDO1wnYrtk+6/zdYTw4TNwmADxGI
	 KSgrQ3/YFxFGn3ARXC9b6kuudgucBgGuK2qL1Op2U7GxPxL7yrW5nWzdXemsaZUchk
	 0zaHJ2rEjLreQ1f2Sf8UChE/xAXOFS5hPgsbsZHWOAvb68b8ydnAjwOYira8aRhjTf
	 lQD1wS1zuyX2i4upCY7X7dx3XgRa7+XdbTHfOFKQ02uQrUh2txWcrMzH3rShfKlc0s
	 etCfeHSzDwBrA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B76YJc44695543
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 14:34:19 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 14:34:20 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 14:34:19 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 7 Dec 2026 14:34:19 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: RE: [PATCH rtw-next] wifi: rtw89: 8922a: redo channel RFK on a bad
 DPK result
Thread-Topic: [PATCH rtw-next] wifi: rtw89: 8922a: redo channel RFK on a bad
 DPK result
Thread-Index: AQHde4Gkl+Il4QXrZkCYQX08Pr8Px7dBgQ+ggALG14CAAeLIMP//stmAgACHNnCAAS2/gIAJna4A
Date: Mon, 7 Dec 2026 06:34:19 +0000
Message-ID: <aad2213fb97c494c881c256a07db992e@realtek.com>
References: <20261123193413.71430-1-pepe.schlehofer@gmail.com>
 <e743abd631724374b35f7789143c11e7@realtek.com>
 <20261129091753.6977-1-pepe.schlehofer@gmail.com>
 <31b6a0c046fc4d6ea53b967c965abca5@realtek.com>
 <20261130092941.27672-1-pepe.schlehofer@gmail.com>
 <c91c3a9e2f5b44c4a1983f245a350037@realtek.com>
 <20261201113337.4073-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261201113337.4073-1-pepe.schlehofer@gmail.com>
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

Sm9zZWYgU2NobGVob2ZlciA8cGVwZS5zY2hsZWhvZmVyQGdtYWlsLmNvbT4gd3JvdGU6DQo+ID4g
Q291bGQgeW91IHNoYXJlIHlvdXIgaG9zdHBhZCBjb25maWd1cmF0aW9uIGFuZCB0aGUgc2NyaXB0
IHRvIGNoZWNrDQo+ID4gYmFkIERQSz8gVGhlbiBJIGNhbiBidWlsZCB0aGUgZW52aXJvbm1lbnQg
cXVpY2tseS4NCj4gDQo+IEJvdGggYXJlIGF0IHRoZSBlbmQgb2YgdGhpcyBtYWlsLiBUaGUgc2Ny
aXB0IHJlc3RhcnRzIGhvc3RhcGQgYW5kDQo+IHByaW50cyBwYXRoIEEgYW5kIEIgVFhBR0MgZnJv
bSB0aGUgRFBLIHJlcG9ydCBvZiBldmVyeSBzdGFydC4gSXQNCj4gb25seSBuZWVkcyBSVFc4OV9E
QkdfUkZLLiBJdHMgTE9XIGZsYWcgKHBhdGggQiBiZWxvdyAweDMyKSBpcw0KPiBtZWFudCBmb3Ig
Y2hhbm5lbCAzNi4gSSByYW4gdGhlc2UgdHdvIGZpbGVzIGhlcmUgYW5kIDEgb2YNCj4gMzAgc3Rh
cnRzIHdhcyBsb3cgKDB4MmEpLiBUaGUgcmF0ZSBjaGFuZ2VzIGEgbG90IGJldHdlZW4gcnVucywg
c28NCj4gcGxlYXNlIGdpdmUgaXQgNDAgc3RhcnRzIG9yIG1vcmUuDQoNCkkgdGVzdGVkIFJUTDg5
MjJBVSBhbmQgUlRMODkyMkFFIHdpdGggdGhlIHNjcmlwdCwgYW5kIGJvdGggY2FuIHNlZQ0KJ0xP
VycgZmxhZy4gDQoNClRoZSByZXByb2R1Y2UgcmF0ZSBpcyBhYm91dCAwLzQwIH4gMi80MC4gSXMg
dGhlIHJhdGUgc2ltaWxhciB0bw0Kd2hhdCBpbiB5b3VyIHNpZGU/DQoNCg0KSSBkaWQgYSBsaXR0
bGUgY2hhbmdlIHRvIHN0b3AgaXRlcmF0aXZlIGJ1dCBrZWVwIEFQIG1vZGUgd29ya2luZyB3aGVu
DQppdCBmbGFncyBMT1cuIChhcyBmb290ZXIpIEhvd2V2ZXIsIEkgc3RpbGwgY2FuIGNvbm5lY3Qg
dG8gQVAgZnJvbQ0KYW5vdGhlciBSVEw4OTIyQUUgY2xpZW50LCBhbmQgcGluZyBvayBmcm9tIGNs
aWVudCBzaWRlLiBTbyBteSBxdWVzdGlvbg0KaXMgdGhhdCBhZnRlciBpdCBmbGFncyBMT1csIGRp
ZCB5b3UgY2FuJ3QgY29ubmVjdCB0byBBUCBhdCBhbGwsDQpvciBob3cgYWJvdXQgdGhlIHJhdGU/
DQoNCkknZCBjbGFyaWZ5IHdpdGggeW91IGJlZm9yZSByZXBvcnRpbmcgbG9ncyB0byBSRiBleHBl
cnRzIHRvIGF2b2lkDQpjb25mdXNpbmcgdGhlbS4gVGhhbmtzLiANCg0KUGluZy1LZQ0KDQotLS0t
IGRwa2xvb3Auc2ggLS0tLQ0KDQpAQCAtNDcsOSArNDcsMTEgQEANCiAgICAgICAgICAgICAgICAg
QT0ke1RYJSAqfTsgQj0ke1RYIyogfTsgRkxBRz0iIg0KICAgICAgICAgICAgICAgICBbICQoKDB4
JEIpKSAtbHQgJCgoMHgzMikpIF0gJiYgeyBGTEFHPSIgTE9XIjsgbG93PSQoKGxvdyArIDEpKTsg
Y3AgJEtNIC90bXAvZHBrbG9vcC0kaS5rbXNnOyB9DQogICAgICAgICAgICAgICAgIGVjaG8gIiRp
IHR4YWdjIEE9JEEgQj0kQiBkcGtfbXM9JE1TJEZMQUciDQorICAgICAgICAgICAgICAgW1sgLW4g
IiRGTEFHIiBdXSAmJiBicmVhaw0KICAgICAgICAgZmkNCiAgICAgICAgIGk9JCgoaSArIDEpKQ0K
IGRvbmUNCiBlY2hvICJkb25lOiAkbG93IG9mICROIHN0YXJ0cyB3aXRoIGxvdyBwYXRoIEIsICRu
b25lIHdpdGhvdXQgYSByZXBvcnQsICQoaXcgZGV2ICRJRiBpbmZvIDI+L2Rldi9udWxsIHwgZ3Jl
cCBjaGFubmVsIHwgc2VkICdzL15bIFx0XSovLycpIg0KDQorW1sgLW4gIiRGTEFHIiBdXSAmJiBl
Y2hvICJhbnkga2V5IHRvIHN0b3BfYXAiICYmIHJlYWQNCg0KDQoNCg==
