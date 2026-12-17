Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474522;
	b=cnaWoZQBXLCV0l1SR87ptL9d3Ke1v0Mmaya5N8TLYZki8VxFUyuDg0qoYeb1znqfo8Kz
	 JE7W1IuSd3LG0ySSK2pkaaTG1X/ywepD0tREI4l9nAihbWiJzJazZis3i3WxeKLBxNAy5
	 A/tWBaXIGc3Ajg0iV1ikQOrKwWFk76izTFg7s6TF4ceKiKi1HAwBO7ND7RTkyFuhFl7IY
	 hMC6f2j+hN4ziu909Z2/gjaqa3ZmYOBg1aK35dEEogICuM989C7GUfp1HfDhsoVVLaTLd
	 vyO50cajBXpRQhYDFsgM64StVwu/HYSa5g09aI9rsNr6kS40kAjSEVKJXBp1Mn3JFwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474522;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=lHQaPyVByR4skoLXtC5gjLHfRnclkCGaUG3W6CIkmSI=;
	b=YIvCOlTVqaOZBinBpbPNyOQHpDjXjVqO0Lt/oY3gP63Fq7f3GO/ok8rb/+Eg1YW8adEm
	 4K3417UUHi7z4UxQh/VwlcoitvW0bC4UWWMssb3CDJgNn3z/cEwyKXMV9AMQSZQgkuE+z
	 KlU05V6kNKJBkZFuoF1Q/WyCccbSIfY/JSpB1HP4P14e1wYfU4ODG16ESOzckoKEwPdbH
	 BUSSbTpT7aRruvBtj6FB+KJ470x3V0e+/fbHWjwAK3k1hSsy1J6I4i5WxAVDe5NYblDfC
	 wGZ514PFWsxckQ4zEVCyVoRPOFItomo7KgcR/CVjbdn2JGfBE2ZW3LXneVsq85set4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=O9kQKWEW;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496C9606A320
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 02:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=O9kQKWEW
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BH2Sa2B21204133, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797474516; bh=lHQaPyVByR4skoLXtC5gjLHfRnclkCGaUG3W6CIkmSI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=O9kQKWEWa40K/TgH1EK6iMFxvULV7vzEaTwPtfXto8wzUVFdeXyycy1tg5DXP2TrK
	 Hx+Ubfzf0nfVQyDhpFWNodk2RLldaZhPnD280VPy3PvWbee6M3c2T2eqodWPm8RrDj
	 +QFu3ZqMFzBnnIm1XY7/GnclFayFn1G0H+lxf/cesCRnopl6Ae4no5r3vDhSx9Jtbq
	 5FPcEGXY0SWNNuFqh+Jkv3EOxjS5mVsE49+cvnf7yLJhqSer1BH8QG4j+ZLa3qrCo5
	 zsaU1m3iiMofopfWOFXWTBl2eQnvSPKGs+5/yU8TLlHhoeHmdNrFT5UVBpXJeYfm4f
	 TAOCbUu9qieBg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BH2Sa2B21204133
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 10:28:36 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:28:36 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 17 Dec 2026 10:28:36 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Rahil Panchmatia <panchmatiarahil@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: wifi: rtw89: NULL pointer dereference in rtw89_ops_tx when
 injecting on a monitor interface (RTL8852CE)
Thread-Topic: wifi: rtw89: NULL pointer dereference in rtw89_ops_tx when
 injecting on a monitor interface (RTL8852CE)
Thread-Index: AQHdjbC6XnMx+/cw+E6LzAnou8iyRLdgZHug//+EUoCAAJVDUA==
Date: Thu, 17 Dec 2026 02:28:36 +0000
Message-ID: <1d6c7df4f5944312be61a1af516be958@realtek.com>
References: <CALr+1TCgy1EfxY_NJXdrN9vZv5Af3VxAagph7dsz0tQCZ7geCw@mail.gmail.com>
 <312a910bef984d4c99d049015d8c9107@realtek.com>
 <CALr+1TC-mkiWgrLfJ8+VkGuxzoNZXnyFrNk4xDYp=Y7ULD_OZQ@mail.gmail.com>
In-Reply-To: <CALr+1TC-mkiWgrLfJ8+VkGuxzoNZXnyFrNk4xDYp=Y7ULD_OZQ@mail.gmail.com>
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

UmFoaWwgUGFuY2htYXRpYSA8cGFuY2htYXRpYXJhaGlsQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEhp
IFBpbmctS2UsDQo+IA0KPiBUaGFua3MsIHRoYXQgcGF0Y2ggbWF0Y2hlcyBteSB0cmFjZS4gSG93
ZXZlciwgaXQgZG9lc24ndCBmdWxseSBjb3Zlcg0KPiBteSB1c2UgY2FzZS4NCj4gDQo+IFdpdGgg
dGhhdCBmaXgsIGluamVjdGVkIGZyYW1lcyBnZXQgZHJvcHBlZCB3aGVuZXZlciBhIHN0YXRpb24N
Cj4gaW50ZXJmYWNlIGlzIHVwIGF0IHRoZSBzYW1lIHRpbWUuIENvdWxkIHJ0dzg5IHNlbmQgdGhl
bSBhbnl3YXksIGFzDQo+IGxvbmcgYXMgdGhlIG1vbml0b3IgaW50ZXJmYWNlIGlzIG9uIHRoZSBz
YW1lIGNoYW5uZWwgYXMgdGhlIHN0YXRpb24/IEkNCj4gYmVsaWV2ZSBtdDc2IGhhbmRsZXMgdGhp
cyBjYXNlIGJ5IGZhbGxpbmcgYmFjayB0byBhIGdsb2JhbCB3Y2lkIHdoZW4NCj4gdGhlcmUncyBu
byB2aWYuDQoNClRoZSBydHc4OSBkb2Vzbid0IHN1cHBvcnQgc3RhbmRhbG9uZSB2aWYgYXMgbW9u
aXRvciBtb2RlLCBzbyB3ZSBqdXN0DQpkcm9wIGluamVjdGVkIGZyYW1lcyB3aGljaCBTQSBhcmUg
bm90IGJlbG9uZyB0byBzdGF0aW9uIHZpZi4gDQoNCj4gDQo+IEknbSB3cml0aW5nIGEgdXNlcnNw
YWNlIEFXREwgaW1wbGVtZW50YXRpb24sIHNpbWlsYXIgdG8gT1dMLCBzbyBMaW51eA0KPiBtYWNo
aW5lcyBjYW4gZXhjaGFuZ2UgZmlsZXMgd2l0aCBBcHBsZSBkZXZpY2VzIG92ZXIgQWlyRHJvcC4g
Rm9yIHRoYXQNCj4gdG8gYmUgdXNhYmxlIGRheSB0byBkYXksIHRoZSBjYXJkIGhhcyB0byBpbmpl
Y3Qgd2hpbGUgc3RheWluZw0KPiBjb25uZWN0ZWQgdG8gdGhlIGhvbWUgbmV0d29yay4gT3RoZXJ3
aXNlIGV2ZXJ5IHRyYW5zZmVyIGN1dHMgdGhlDQo+IHVzZXIncyBpbnRlcm5ldC4gVGhlIFJUTDg4
NTJDRSBzaGlwcyBidWlsdCBpbnRvIGEgbG90IG9mIGRlc2t0b3ANCj4gYm9hcmRzIGFuZCBsYXB0
b3BzLCBzbyBzdXBwb3J0aW5nIHRoaXMgd291bGQgbGV0IG1hbnkgcGVvcGxlIHVzZSBBV0RMDQo+
IHRvb2xzIHdpdGhvdXQgYnV5aW5nIGEgc2Vjb25kIGFkYXB0ZXIuIFRvb2xzIGxpa2UgT1dMIHdv
dWxkIGJlbmVmaXQNCj4gdG9vLg0KPiANCj4gSSBjYW4gdGVzdCBwYXRjaGVzIG9uIG15IDg4NTJD
RSB3aGVuZXZlciB5b3UgaGF2ZSBzb21ldGhpbmcsIGFuZA0KPiByZXBvcnQgYmFjayBxdWlja2x5
LiBJZiB0aGUgZmlybXdhcmUgY2FuJ3QgZG8gaXQsIHRoYXQncyB1c2VmdWwgdG8NCj4ga25vdyBh
cyB3ZWxsLCBiZWNhdXNlIHRoZW4gSSdsbCBiZSBmb3JjZWQgdG8gcGxhbiBhcm91bmQgYSBzZXBh
cmF0ZQ0KPiBhZGFwdGVyLg0KDQpXZSBkb24ndCBoYXZlIHBsYW4gdG8gc3VwcG9ydCBzdGFuZGFs
b25lIG1vbml0b3IgbW9kZS4gDQoNCklmIHlvdSBjYW4gYWNjZXB0IGxvY2FsIGNoYW5nZXMsIGp1
c3Qgc2F2ZSB2aWYgcG9pbnRlciBvZiBzdGF0aW9uDQppbnRlcmZhY2UsIGFuZCByZXVzZSB0aGUg
cG9pbnRlciB3aGVuIHZpZiBvZiBpbmplY3RlZCBmcmFtZXMgaXMgTlVMTC4NCldpdGggYSByY3Vf
cmVhZF9sb2NrLCBpdCdkIGJlIHVzYWJsZSAoYnV0IHN0aWxsIG5vdCB2ZXJ5IHJlbGlhYmxlKSB0
bw0KeW91ciB0ZXN0IGNhc2VzLiANCg0KUGluZy1LZQ0KDQo=
