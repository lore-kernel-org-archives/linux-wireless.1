Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798420746;
	b=jjxzNUxrsUbsVmbCVcP6y11cAA2rDkof6ZiUYt7tE7uz+/zT+P4ttP9vxJZgtDy4aCIA
	 VFOjdCxkgQ1AytMUdyW/CvEyMw4uE+bESMZcx1ohh7n9Q5NJQUO7Gt9XaPwJ73fpGIcEx
	 BsAYSFsV4IeKmZmtxbbowseoF/1tgMgxtXCqHDn85bqUUjfTHnW10gfo1otkPdh0DjDtV
	 HCzQNaKyDY77EOGVSUQbgwD3WgVKU1xksvL+rRMHKEUmPgi0Dkj6AivqweYz7cugpQB4a
	 J+xQf3wEIJHM/8jXE8A0rSA4VGyNFtpauTk2IQbcdnvNNN5eZ9GBWNnK4UFjNeDX44A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420746;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=zLhqUs1kgTd1cbv0F4mvNwObhUmP1ChRrz1GlETRYig=;
	b=UNohKtu/oUYJDNdbGQT7qact3MJz96LLOWSdcjd+bEm6OUHo/likE642F+vaLivWDc90
	 ufyja+w7eqE+1+mVZlpg0aQIjVE5l69K8SDLp1r5XjHR2FLRcrMsdf27BD9UfViwje0eg
	 PWM8Ll/KuoQa87eFrSYN8DqiLM4fAhgBqrSXTxv3ssay0vYPK8PVvNum09vHc/MZ5GuJ6
	 MI8nsnjWkRmbJLQGvUH3aiPXntzAmcpbcMoR5wf8jA97q9Mo+/e2h1PjobifKRgpm68aW
	 D/zwgJ+owKS4jimCOVpngXcLfNnFSSrluv3whC3Yvtm3cexfYAN46AVHzyO7fhvHXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=VIhu4vGc;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B459606A33C
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 01:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B459606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=VIhu4vGc
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS1HWXB02051068, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798420652; bh=zLhqUs1kgTd1cbv0F4mvNwObhUmP1ChRrz1GlETRYig=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=VIhu4vGc5seHRKs6nF7ojGIdJ7nErthmqy6612hps/RH7fvb7VSXV9N1nUnM7hUeJ
	 JqMXP4JbhwksqGyfZC0xn0neIjBTNjk2MMDAwVIqzXSfLS+o7Xrsn0X+cnHWKF9pSr
	 YIc2Y8876PJDDnj5gKEeEt+Zh9zPsEFbQVRwCUaFCwLkoBsr+zr+SU637oYlh2vECU
	 Ktu2l8KLt1ay8Xn2tGE979Br+H6i0WmF7oelaH+JmE9jRJDxRwjxzkxfCUS4oWL0l0
	 WnzGPCldVrnnaiZfeLNFRulJcdEZoKxWmG56+qmMLL3cszrLC/arZrxO+ZlE6cWhrx
	 hxZvRr7r0DEuQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS1HWXB02051068
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 09:17:32 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 09:17:33 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 09:17:32 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 09:17:32 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "martin@rfdeck.de" <martin@rfdeck.de>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak
	<luka.gejak@linux.dev>, noliox <noliox@proton.me>, Sascha Hauer
	<s.hauer@pengutronix.de>, Hans Ulli Kroll <linux@ulli-kroll.de>, Kalle Valo
	<kvalo@kernel.org>
Subject: RE: [PATCH rtw-next v2] wifi: rtw88: usb: do not return stale data
 from a failed register read
Thread-Topic: [PATCH rtw-next v2] wifi: rtw88: usb: do not return stale data
 from a failed register read
Thread-Index: AQHdk4c6huM0sApin0OCaVIVUqwUDLdr6bdA//+AcYCABjr8wA==
Date: Mon, 28 Dec 2026 01:17:32 +0000
Message-ID: <7a652558287f411d8a408958ed9c140b@realtek.com>
References: <20261224091324.458531-1-martin@rfdeck.de>
 <5d58d7352e5848219d486cb2a88fb540@realtek.com>
 <20261224104635.Horde.kqvK6yQp8vlNlmXVwchImrX@mail.your-server.de>
In-Reply-To: <20261224104635.Horde.kqvK6yQp8vlNlmXVwchImrX@mail.your-server.de>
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

bWFydGluQHJmZGVjay5kZSA8bWFydGluQHJmZGVjay5kZT4gd3JvdGU6DQo+IEhpIFBpbmctS2Us
DQo+IA0KPiA+IEhvdyBjYW4geW91IGVuc3VyZSB0aGlzIHZhbHVlIGlzIGFsd2F5cyBpbnZhbGlk
Pw0KPiANCj4gSSBjYW4ndCBzdHJpY3RseSwgYnV0IEkgZG9uJ3QgZXhwZWN0IGl0IGluIG5vcm1h
bCBvcGVyYXRpb246DQo+IDB4ZGVhZGRlYWQgaGFzIEJJVF9MTkFPTl9TRUxfRU4gYW5kIEJJVF9Q
QVBFX1NFTF9FTiBzZXQsIGFuZA0KPiBydHdfbWFjX3ByZV9zeXN0ZW1fY2ZnKCkgY2xlYXJzIGJv
dGggYXQgc3RhcnQuIElmIGl0IGV2ZXIgbWF0Y2hlZCBieQ0KPiBhY2NpZGVudCwgb25lIExFRCB1
cGRhdGUgd291bGQgYmUgc2tpcHBlZCwgbm90aGluZyBlbHNlLg0KPiANCj4gPiBJZiBpdCBpcyB3
cm9uZyBzb21ldGltZSwgd2lsbCBXaUZpIGJlY29tZSB1bnVzYWJsZSB3aXRob3V0IHRoaXMgY2hl
Y2s/DQo+ID4gT3IganVzdCBMRUQgZGlzcGxheSB1bmV4cGVjdGVkPw0KPiANCj4gTW9yZSB0aGFu
IHRoZSBMRUQsIGJ1dCBwcm9iYWJseSBub3QgdW51c2FibGUuIFdpdGhvdXQgdGhlIGNoZWNrLA0K
PiBsZWRfc2V0KCkgd291bGQgd3JpdGUgMHhkZWE4ZGVhZCBvciAweGRlYTBkZWFkLCBzbyBpdCB3
b3VsZCBzZXQNCj4gQklUX0xOQU9OX1NFTF9FTiBhbmQgQklUX1BBUEVfU0VMX0VOIGFuZCBjbGVh
ciBCSVRfRFBEVF9XTF9TRUwuIExhdGVyDQo+IExFRCB1cGRhdGVzIGtlZXAgdGhlc2UgYml0cywg
c28gdGhleSB3b3VsZCBzdGF5IHVudGlsIHRoZSBuZXh0IHBvd2VyIG9uDQo+IG9yIGxvbmdlci4N
Cj4gDQo+IEkgaGF2ZSBub3QgdGVzdGVkIHdyaXRpbmcgdGhpcyB2YWx1ZS4gQnV0IHdoZW4gdGhl
IGNoaXAgaXRzZWxmIHNldA0KPiBCSVRfTE5BT05fU0VMX0VOICh3aXRoIGJpdHMgMzEsIDI5IGFu
ZCAyOCkgb24gb3VyIFJUTDg4MTJCVSwgb25lIHJlY2VpdmUNCj4gY2hhaW4gYmVjYW1lIGFib3V0
IDggZEIgd2Vha2VyIGFuZCB0aGUgZG93bmxvYWQgZHJvcHBlZCBieSBhYm91dCAzMCAlLg0KPiBu
b2xpb3ggc2VlcyB0aGUgc2FtZSBjaGFpbiBkcm9wLg0KPiANCj4gSXQgbmVlZHMgYSBmYWlsZWQg
cmVhZCBmb2xsb3dlZCBieSBhIHN1Y2Nlc3NmdWwgd3JpdGUsIHNvIGl0IHNob3VsZCBiZQ0KPiBy
YXJlLg0KPiANCj4gSWYgeW91IGRvbid0IGxpa2UgdGhlIGNoZWNrLCBsZWRfc2V0KCkgY291bGQg
dXNlIDgtYml0IGFjY2VzcyB0bw0KPiBSRUdfTEVEX0NGRyArIDIgaW5zdGVhZCwgbGlrZSBydHc4
ODIxYV9sZWRfc2V0KCkuIEFsbCBiaXRzIGl0IGNoYW5nZXMNCj4gYXJlIGluIHRoYXQgYnl0ZSwg
c28gYml0cyAyNCB0byAzMSB3b3VsZCBuZXZlciBiZSB3cml0dGVuLiBBZnRlciBhDQo+IGZhaWxl
ZCByZWFkIGl0IGNvdWxkIHN0aWxsIHNldCBCSVRfRFBEVF9TRUxfRU4gYnkgbWlzdGFrZSwgYW5k
IGl0DQo+IGNoYW5nZXMgdGhlIG5vcm1hbCBwYXRoLCBzbyBJIHdvdWxkIGhhdmUgdG8gdGVzdCBp
dCBmaXJzdC4NCj4gDQo+IEkgd291bGQga2VlcCB0aGUgY2hlY2ssIGJ1dCBJIGNhbiBhbHNvIGRy
b3AgaXQgb3Igc2VuZCB0aGUgOC1iaXQNCj4gdmVyc2lvbiBhcyB2My4gV2hpY2ggZG8geW91IHBy
ZWZlcj8NCg0KTGV0J3MgbWUgY2xhcmlmeSBob3cgZnJlcXVlbnQgdGhlIHJlYWQgdGltZW91dCBo
YXBwZW5zPw0KQWZ0ZXIgaXQgaGFwcGVucywgV2lGaSBjYW4gc3RpbGwgd29yaywgcmlnaHQ/IA0K
DQpJIGFsc28gd29uZGVyIGlmIHRoZSB0aW1lb3V0IGlzIGJlY2F1c2Ugb2YgdGhlIFVTQiBwb3J0
PyBIYXZlIHlvdQ0KdHJpZWQgYW5vdGhlciBVU0IgcG9ydD8gSWYgdGhpcyBpcyBhIHNwZWNpZmlj
IGhhcmR3YXJlIGlzc3VlLCBJIHRoaW5rDQp3ZSBtaWdodCBqdXN0IHByZXZlbnQga2VybmVsIGNy
YXNoLg0KDQpCdXQgaWYgdGhlIGZhaWxlZCByZWdpc3RlciByZWFkIHJlYWxseSBib3RoZXJzIHlv
dSwgSSB3aWxsIGNvbnNpZGVyDQp0aGlzIHBhdGNoLiANCg0KUGluZy1LZQ0KDQo=
