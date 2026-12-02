Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185567;
	b=WMU+VUefI5NwshK/QIaiUBDew3R578t6wSE7kYZzEQqjPt4izFSX7QAqIqfPwsd4YzNd
	 fbZ+xr6YV+1Q/3fodGgOJnsXpNKY6BCjVwzX2U7rZhzVtnWl00SHfLHrftPfafziZjM3c
	 zKpcSjXWDSscS+zxe8pptt1aBJER2xeJdsyO2qi6NmBTEyj8I7AorgrggFU+I7LkgAK1q
	 1qUVYS0kTy+p8Quzrarz1LyIqs1VXkuxVNpjrdc/XHG6Evx4NUmkkBVD+eXaMpPkUMzPE
	 fBHPZzF5hGzEGGV2SGeRAGvIHXzUEZXvGvPRB6Z029h72f4BGCKsVfT8FWXGDi16B7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185567;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=2hWWVc1cplvHMKj+cmvWCLyrP+4lyRuEGHG52Eo+7TI=;
	b=5qs6qIpBXTQYwF61lHlIBN8MePcNTXTpdcEFTCkxBArUjA6nGQS6067obwQoBH9ISm06
	 9U2av2mnWdj8ZVjeQXX02ZNpoX1CX6skUAH0HJgdWPrRzHsXCyo4v+uYwYxqw19uLptO8
	 Wh32sanz+N6wKmv1BUuTSkm7w85TFVQ4eOmsSTDHCWE/r4/QDfum9pRIvrkMWO1ali8Ud
	 euCevCYjCot1ZmWVbUArwHslPiWYpH8wSd5lMu7q6jWWq4LUWnU7U/f+jdMgvsTjvt4Sa
	 amoHJZn89YtP/S6nCuriNdV2EVxA1V+60dYbrxN8SwvowPUmDGijBQ2hwTw5flQDXQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="f4PjPD/I";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DDD606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 04:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=f4PjPD/I
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B24Ps1aA677501, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796185554; bh=2hWWVc1cplvHMKj+cmvWCLyrP+4lyRuEGHG52Eo+7TI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=f4PjPD/Ixx4mU/bVXQwjQ4xNltwKhX2JAuate3eTpFMxJoSNNIMSAlSAEVb/bVPPY
	 7Bifo2/odSjgP1iXDVfIZm/nDD3wcJqTFU1qxfpe2z72bEzOF+lQScDi4DYe5R+M6r
	 ZAhhciVWv05lO2cXLi5h13eFN3Iv9r6k7yGS29mYJz6eg9nbUcKVK1XZB1zwkSL2N5
	 +HAP4dKWkKJWTghIGvWPJ2NLita++2OeZfodrLHjrB5ZCvQAgQsjMKa/1jw48dufqI
	 eVApFTy2ptQbQ2dLjytkqnbUt5EYbAxlOzT4fTmlvyyGQDMVky/tjm8HliYIpN4MP9
	 J8+7Nnl6g1cbg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B24Ps1aA677501
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 12:25:54 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 12:25:54 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 12:25:53 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 12:25:53 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Jie Feng <hjf3108@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
Subject: RE: [PATCH rtw-next v5 7/7] wifi: rtw88: 8812a, 8821a: respect peer
 A-MPDU size limits
Thread-Topic: [PATCH rtw-next v5 7/7] wifi: rtw88: 8812a, 8821a: respect peer
 A-MPDU size limits
Thread-Index: AQHdfplLgVAB1KT0uU6izLYzrvCt4LdJEBwg//98uACAAJSroIAACpTA
Date: Wed, 2 Dec 2026 04:25:53 +0000
Message-ID: <837a1cef2cc54484afdb85226725d222@realtek.com>
References: <20261127180034.1058591-1-hjf3108@gmail.com>
 <20261127180034.1058591-8-hjf3108@gmail.com>
 <16c1929d64574a2b9b753f088bcbbaa2@realtek.com>
 <CABOQOSWra2vdMOqj3QtZ-j49sC_W2j5LjES8Us+3hNFG5_VWmw@mail.gmail.com>
 <ff7078f5da4d4301a852af4aa017d2ef@realtek.com>
In-Reply-To: <ff7078f5da4d4301a852af4aa017d2ef@realtek.com>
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

UGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+IHdyb3RlOg0KPiBKaWUgRmVuZyA8aGpm
MzEwOEBnbWFpbC5jb20+IHdyb3RlOg0KPiA+IE9uIFdlZCwgMiBEZWMgMjAyNiBhdCAxMDo0Miwg
UGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+IHdyb3RlOg0KPiA+ID4NCj4gPiA+DQo+
ID4gPiBIbyBKaWUgRmVuZyA8aGpmMzEwOEBnbWFpbC5jb20+IHdyb3RlOg0KPiA+ID4gPiArc3Rh
dGljIHZvaWQgcnR3ODgxMmFfc2V0X2FtcGR1X2ZhY3RvcihzdHJ1Y3QgcnR3X2RldiAqcnR3ZGV2
LCB1OCBmYWN0b3IpDQo+ID4gPiA+ICt7DQo+ID4gPiA+ICsgICAgICAgZmFjdG9yID0gbWluX3Qo
dTgsIGZhY3RvciwgSUVFRTgwMjExX1ZIVF9NQVhfQU1QRFVfMTI4Syk7DQo+ID4gPiA+ICsNCj4g
PiA+ID4gKyAgICAgICAvKiB0aGUgdmVuZG9yIGRyaXZlciBzZXRzIHRoZSB1bmRvY3VtZW50ZWQg
QklUKDMxKSAqLw0KPiA+ID4NCj4gPiA+IENhbiB5b3Ugc2hhcmUgdGhlIGxpbms/DQo+ID4gaHR0
cHM6Ly9naXRodWIuY29tL21vcnJvd25yLzg4MTJhdS0yMDIxMDgyMC9ibG9iL21haW4vaGFsL3J0
bDg4MTJhL3J0bDg4MTJhX2hhbF9pbml0LmMjTDQyNjkNCj4gDQo+IFRoYW5rcy4gSSBsb29rZWQg
dXAgbG9ncyBiYWNrIHRvIDIwMTQsIHRoZSBCSVQoMzEpIHdhcyBpbnRyb2R1Y2VkDQo+IGF0IHRo
ZSBmaXJzdCBjb21taXQuIExldCdzIGtlZXAgaXQgYXMgd2FzLg0KDQpJIGZvdW5kIGEgZGF0YSBm
cm9tIG15IGJvb2tzaGVsZi4gDQoNClRoZSBkZXNjcmlwdGlvbiBvZiAweDA0NThbMzFdIGlzIHRo
YXQgZW5hYmxlIFRYIHNpbmdsZSBBTVBEVSBvZiBRb1MtcGFja2V0LiANClRoaXMgaXMgUlRMODgy
MUEvODgxMkEgc3BlY2lmaWMsIHNvIHlvdSBjYW4gZGVmaW5lIGJpdCB3aXRoIF84ODEyIHN1ZmZp
eC4NCg0KDQoNCg0KDQoNCg==
