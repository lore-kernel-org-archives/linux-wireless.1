Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426740;
	b=qByKrj84/LRAmExpIVl8DaJ1g8DqeWyS+2u5Lgsq8mt9bseLW4zKe7wKzHFTAtV6xH9U
	 I4moz7uD66Zxcdbj+9xlEZ8g9KLULNhVCmabCdYZ8NX4osokTJDif9DZlWzvXcwms2nTj
	 J1dXVYuavxd8lyxj7XKLF3PahkzsptPG5Fzf3g0M9Tl50gkSdL2YsL4WsQ59bSABst4SK
	 BbXv4KZJ2sa7McGb8hhirM7atnTXfjU6R0g62yMTZh6/SUn7WPgvmiD6J1rfLpbNbgB6R
	 62ucq5op9hWpe8bHppf+DjDc+DUON9frK47Y5mod4oEc32ivHmRkwPX/0d8U97nScSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426740;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=es0rERFZ7CwdHGe8exj5rFUwK2uvvX7oZ+r6WBXUpAw=;
	b=sjn7f8SZd6DQ9FaqJ/roM+OWwzbHBFeM2mip7cKxON/YSNxLrOC0R5Yw0FOJ2Mj4O0Kd
	 atOcMzIE0AwRgEHizHcHETzGY8iOTBXmVqC5UUHLCMOhwX290flbJOXbckCtElhDXgOyD
	 2RROn8rJaY5eA9DYIXW/YMDsbpOyMwO7PNmtl0x4JNknLhXM0X6MVOURSb2efvRAsECND
	 P+7hbBQy+EE0f3JOO97RWQQxVw+/S6x2TMRVzYBAe4sNYoYjW2fBIRQwZgNfRIoFPgNKc
	 v+x67kcReWIvy+eoGedVyGMsQ3DvZI5CteOCfffvT5kVuJ7Vr1fohgl0r2BNmS4ilTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=l6MJPCiu;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C1B606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 02:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=l6MJPCiu
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS2wsxL72123138, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798426734; bh=es0rERFZ7CwdHGe8exj5rFUwK2uvvX7oZ+r6WBXUpAw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=l6MJPCiul3//feZJYxl4M6VNxjW6vRCdhQvbB1HdNklf7JDrxpQX40rZRl7DpYVtn
	 9QMjdrn49pbtVkBKmsidoYG4DYYyW9AhiCd8RumZdr7FRO9CGvZe4RT/BfuMM1flii
	 UUDNIRODcI0vN1ur9tzUVZ+3ARG3QWCDL0f0noXzRmoCB++LRTA56vNpLalUQR15tq
	 3ZqzUl3v9SrA5qfQZfrTlYkWs7YWGNsq6gL2aTd2Y2nLkX5H5ehQoawHNLUVXbFKUE
	 kCzE7glLDkWVdfTaWneh4dBwfxoDgS1ndtpnEVxxqbhAXJb2ME2SCwje4bnFXlLFJp
	 XodH/iTffUqAA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS2wsxL72123138
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 10:58:54 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 10:58:54 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 10:58:54 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?Sm9zdcOpIFJpdmFz?= <rivasjosue3242@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops
 sharply
Thread-Topic: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops
 sharply
Thread-Index: AQHdlDwvEYGIWFnWyUqF8j2ltU59KbdtUQ7xgACEWoCAA++9UA==
Date: Mon, 28 Dec 2026 02:58:54 +0000
Message-ID: <6e04766e45714dbf884e6d8a9765fb94@realtek.com>
References: <CACzZ0QFPsm1Zh3jHBo8Fmt0XzH0c4zc4iuabRx91-1oYneyONQ@mail.gmail.com>
 <ef15a00f38ef4e51bc742faaaa8ffe8f@realtek.com>
 <CACzZ0QGL-Pr8Mj_JqACgLUexVCw4cms1ysJZz1L+sUypFYnhuw@mail.gmail.com>
In-Reply-To: <CACzZ0QGL-Pr8Mj_JqACgLUexVCw4cms1ysJZz1L+sUypFYnhuw@mail.gmail.com>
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

Sm9zdcOpIFJpdmFzIDxyaXZhc2pvc3VlMzI0MkBnbWFpbC5jb20+IHdyb3RlOg0KPiBIaSBQaW5n
LUtlLA0KPiANCj4gVGhhbmsgeW91LiBJIGluc3RhbGxlZCBydHc4ODUyYl9mdy0yLmJpbiBmcm9t
IGxpbnV4LWZpcm13YXJlLCBhbmQgdGhlDQo+IGtlcm5lbCBsb2cgY29uZmlybXMgaXQ6DQo+IA0K
PiBGaXJtd2FyZSB2ZXJzaW9uIDAuMjkuMjkuMTkgKGI2NTM5NmRmKQ0KPiBGaXJtd2FyZSBlbGVt
ZW50IEJCIHZlcnNpb246IDAwIDI4IDAwIDAwDQo+IEZpcm13YXJlIGVsZW1lbnQgcmFkaW8gQSB2
ZXJzaW9uOiAwMCAzMiAwMCAwMA0KPiBGaXJtd2FyZSBlbGVtZW50IFRYUFdSIHZlcnNpb246IDAw
IDQzIDAwIDAwDQo+IA0KPiBSZXN1bHRzIG9uIDUgR0h6ICg1MjYwIE1IeiwgODAgTUh6KToNCj4g
DQo+IC0gRG93bmxvYWQ6IGFib3V0IDgxLCA5NCBhbmQgMTI4IE1icHMNCj4gLSBVcGxvYWQ6IDIw
MiBNYnBzDQo+IC0gc2lnbmFsOiAtNDIgdG8gLTQzIGRCbQ0KPiAtIHJ4IGJpdHJhdGU6IDMyNS4w
IE1CaXQvcyBWSFQtTUNTIDcgODBNSHogc2hvcnQgR0kgVkhULU5TUyAxDQo+IC0gdHggYml0cmF0
ZTogNDMzLjMgTUJpdC9zIFZIVC1NQ1MgOSA4ME1IeiBzaG9ydCBHSSBWSFQtTlNTIDENCg0KVGhl
IFBIWSByYXRlcyBsb29rcyBub3QgYmFkLiANCg0KPiANCj4gVGhlIHJ4IGJpdHJhdGUgc3RheWVk
IHN0YWJsZSBpbiB0aGUgc2FtcGxlcyBJIHRvb2ssIHNvIHRoaXMgbG9va3MNCj4gYmV0dGVyLiBI
b3dldmVyLCBkb3dubG9hZCBzcGVlZCBpcyBzdGlsbCB2YXJpYWJsZSBhbmQgYmVsb3cgdGhlDQo+
IDE3MC0yMDAgTWJwcyBJIGV4cGVjdC4NCg0KU2luY2UgUlRMODg1MkJFLVZTIGNhbiBlbmFibGUg
YW50ZW5uYSBkaXZlcnNpdHksIHdoaWNoIHN3aXRjaGVzDQphbnRlbm5hIGR5bmFtaWNhbGx5IHRv
IGNob29zZSB0aGUgYW50ZW5uYSB3aXRoIGJldHRlciBzaWduYWwsIGJ1dA0KdGhpcyBtaWdodCBj
YXVzZSB1bnN0YWJsZSBvciB3cm9uZyBjaG9pY2UuIA0KDQpVc2luZyBpdyB0byBmaXggdGhlIGFu
dGVubmEgd2hlbiBpbnRlcmZhY2UgaXMgZG93bjoNCg0KRml4IHRvIGFudGVubmEgQjogKHByZWZl
cikNCiAgc3VkbyBpdyB3bGFuMCBzZXQgYW50ZW5uYSAweDIgMHgyDQoNCkZpeCB0byBhbnRlbm5h
IEE6DQogIHN1ZG8gaXcgd2xhbjAgc2V0IGFudGVubmEgMHgxIDB4MQ0KDQpUZXN0IGVhY2ggb2Yg
dGhlbSB0byBzZWUgd2hpY2ggb25lIHdvdWxkIGJlIGJldHRlci4gDQoNClBpbmctS2UNCg0K
