Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091447;
	b=MqFBGxUgTUnffTS51131pXcitgnUQd9FxgybMajvsYbloYz2YDp8OGbSr9aDTpjxDJRM
	 kXrLrJ+CEduZnWtgXqvtXqVwzLgs3uRs3qMFJ2bt5L1PQMhUMN7r0ymw8HdAPmnudtAmK
	 Vq7VuiTG9oOc0+dIiA8kdAnpzx/BsjSl9yyONBxvJ1e96ukt6rh/rvRq8arRnYeusxjo0
	 QM+we0urPvgmZODTomiAeNPFUjvVNYX7of9wbvyeG8ZzgY0DnHgRxQE69YlxKCE1pUiQ9
	 TPo90lRwJ2XotPVL47NzSh29GUhYLuznFMlR/Up69PFBDLx7ZmMrWsG5WCEA97DnfIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091447;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wl7ydv0DwFiitakpaoPjxkriHIppCLRCaQ1Ljeg1QG8=;
	b=Tat2hUS27wLox559LLankRVTMNRayVZ6IM8DTbd40Yql5qY5Fr8iQh7uEgjOyaSxQVnz
	 9uny7gRHL/AXLy1eEmZeyuSzLApC7F50csUJvbGnrzf/xpGBLG61m0WgKo7pgkfIfvwEb
	 ufSa4YoV/Hu8BxmTFDS3AhLV/WdENhtOYG1P9jGKA8BL419Yz+9SyUa0PXa7nOvQF1cor
	 eEe1jtNSnnnrmMLDAanewe4Kp873aeKqsz0Epp8l2A50Uksx47qEdSUdHT1nTDl8KPBJ2
	 6/plLmSUEQsAghiMjGl+XwL1GZa7jLasGE+Yy4+nEEOHYbwVvS9SYUnI+S12jO+qYlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Xp8llV5b;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA232606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 02:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA232606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Xp8llV5b
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B12HMe243847451, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796091442; bh=wl7ydv0DwFiitakpaoPjxkriHIppCLRCaQ1Ljeg1QG8=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Xp8llV5b44OclvOnqXTvg2gMARgbSGviEK2FgCV3Tmz7B26k2UqHYRzvcBUwvvOU9
	 ObD3uuWLUAgqu+1439+dUSvkfYv7CQM12G2AoxQM7bMyfOx4JMevsy2pMPZd6vEsjN
	 uhenr2WfS7DtuwJY6+mX8vze9WAta6Jz4sfDffkDGwp/atGqxLbPyAnS83KkLC3Lae
	 TUgOHtIIgwFqCXz78R9ipCKn0mH8SEfm8YZHvWI5TdGuBjqkn43z4ljyIG8DNIMyvq
	 E2w8Y4l32pPHZfG8h+tGdnhhVSxVgkKxTRKrkcK7t9zZs2tsycdkdTl8ZRbx0Qs/9t
	 baBeJPrheOmtQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B12HMe243847451
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 10:17:22 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:17:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:17:20 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 10:17:20 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?QW50b25pbyBNYXJ0w61uZXogUmFtw61yZXo=?=
	<antoniomartinezramirez@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtlwifi: rtl8192ce: report no signal for
 frames without PHY status
Thread-Topic: [PATCH rtw-next] wifi: rtlwifi: rtl8192ce: report no signal for
 frames without PHY status
Thread-Index: AQHdgK84benJThMKKk6NxmjpjYG8X7dHcZfg
Date: Tue, 1 Dec 2026 02:17:19 +0000
Message-ID: <533b6cd58ced4875832bb2518ab9348b@realtek.com>
References: <20261130094232.8734-1-antoniomartinezramirez@gmail.com>
In-Reply-To: <20261130094232.8734-1-antoniomartinezramirez@gmail.com>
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
Lg0KDQpUaGlzIGRlc2NyaXB0aW9uIGlzIGFsbW9zdCBlbm91Z2guDQoNCj4gDQo+IFRyYWNpbmcg
dGhlIG9yaWdpbmFsIGRyaXZlciBvbiBSVEw4MTkyQ0UgaGFyZHdhcmUgcmVjb3JkZWQgb25lIFJY
DQo+IGRlc2NyaXB0b3Igd2l0aCBubyBQSFkgc3RhdHVzLCB6ZXJvIHJlY3ZzaWduYWxwb3dlciBi
ZWZvcmUgYW5kIGFmdGVyDQo+IHRoZSBxdWVyeSwgc2lnbmFsICsxMCBkQm0gYW5kIFJYX0ZMQUdf
Tk9fU0lHTkFMX1ZBTCB1bnNldC4NCg0KUGx1cyAiLi4uIFJYX0ZMQUdfTk9fU0lHTkFMX1ZBTCB1
bnNldCIgdG8gcGFyYWdyYXBoIDEuDQoNCj4gDQo+IFNldCBSWF9GTEFHX05PX1NJR05BTF9WQUwg
d2hlbiBQSFkgc3RhdHVzIGlzIGFic2VudCBhbmQgcmV0YWluIHRoZQ0KPiBoaXN0b3JpY2FsICsx
MCBhc3NpZ25tZW50LiBGb2xsb3cgSG8gSmllIEZlbmcncyBSVEw4MTkyRCBjaGFuZ2UsDQo+IGQy
NWFkY2E3YThkNSAoIndpZmk6IHJ0bHdpZmk6IHJ0bDgxOTJkOiByZXBvcnQgbm8gc2lnbmFsIGZv
ciBmcmFtZXMNCj4gd2l0aG91dCBQSFkgc3RhdHVzIikuIExpbWl0IHRoaXMgZm9sbG93LXVwIHRv
IFJUTDgxOTJDRSwgZm9yIHdoaWNoDQo+IHBoeXNpY2FsIGhhcmR3YXJlIGFuZCB0aGUgb3JpZ2lu
YWwtZHJpdmVyIG9ic2VydmF0aW9uIGFyZSBhdmFpbGFibGUuDQoNCk5vIG5lZWQgdG8gcmVmZXJl
bmNlIG90aGVyIHBhdGNoLg0KDQo+IA0KPiBBbGwgZWlnaHQgcnRsODE5MmNlIEMgZmlsZXMgY29t
cGlsZWQgYW5kIHJ0bDgxOTJjZS5vIGxpbmtlZCB3aXRoDQo+IFc9MSBhbmQgbm8gd2FybmluZ3Mu
IEEgZnVsbCBtb2R1bGUgYnVpbGQgYW5kIHJ1bnRpbWUgdGVzdGluZyBvZiB0aGUNCj4gbW9kaWZp
ZWQgZHJpdmVyIGhhdmUgbm90IGJlZW4gY29tcGxldGVkLg0KPiANCj4gQ2hhdEdQVCBhbmQgT3Bl
bkFJIENvZGV4IGFzc2lzdGVkIHdpdGggUlgtcGF0aCBhbmFseXNpcywgYWRhcHRpbmcgdGhlDQo+
IFJUTDgxOTJEIGNoYW5nZSwgdGVtcG9yYXJ5IHRyYWNpbmcgYW5kIGRyYWZ0aW5nLiBUaGUgcmVx
dWVzdHMgd2VyZSB0bw0KPiBpbnZlc3RpZ2F0ZSB0aGlzIGhhcmR3YXJlIGFuZCBrZWVwIHRoZSBw
cm9wb3NlZCBjaGFuZ2UgbWluaW1hbC4NCg0KVGhlc2UgYXJlIG5vdCBuZWNlc3NhcnkuDQoNCj4g
DQo+IExpbms6DQo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXdpcmVsZXNzLzIwMjYx
MTMwMDA1MjA4LjMzNzUtMS1hbnRvbmlvbWFydGluZXpyYW1pcmV6QGdtYWlsLmNvbS8NCj4gTGlu
azogaHR0cHM6Ly9naXRodWIuY29tL3Brc2hpaC9ydHcvY29tbWl0L2QyNWFkY2E3YThkNTU2ZjI0
ODE2YjY3ZTZiOGU1YWFiNjJlOTIwZGUNCg0KTm8gbmVlZCB0aGVzZSB0d28gbGlua3MuDQoNCj4g
U2lnbmVkLW9mZi1ieTogQW50b25pbyBNYXJ0w61uZXogUmFtw61yZXogPGFudG9uaW9tYXJ0aW5l
enJhbWlyZXpAZ21haWwuY29tPg0KDQotLS0NCg0KSWYgeW91IHdhbnQgdG8gc2hhcmUgaW5mb3Jt
YXRpb24sIGFkZCB0aGVtIGhlcmUgYWZ0ZXIgYSAiLS0tIiBkZWxpbWl0ZXIuDQoNCj4gLS0tDQo+
ICBkcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0bHdpZmkvcnRsODE5MmNlL3RyeC5jIHwg
MiArKw0KPiAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQ0KPiANCj4gZGlmZiAtLWdp
dCBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnRsd2lmaS9ydGw4MTkyY2UvdHJ4LmMN
Cj4gYi9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0bHdpZmkvcnRsODE5MmNlL3RyeC5j
DQo+IGluZGV4IDk5NDcyMDUuLjAwNTA5M2MgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L3dp
cmVsZXNzL3JlYWx0ZWsvcnRsd2lmaS9ydGw4MTkyY2UvdHJ4LmMNCj4gKysrIGIvZHJpdmVycy9u
ZXQvd2lyZWxlc3MvcmVhbHRlay9ydGx3aWZpL3J0bDgxOTJjZS90cnguYw0KPiBAQCAtMzMxLDYg
KzMzMSw4IEBAIGJvb2wgcnRsOTJjZV9yeF9xdWVyeV9kZXNjKHN0cnVjdCBpZWVlODAyMTFfaHcg
Kmh3LA0KPiAgICAgICAgICAgICAgICAgX3J0bDkyY2VfdHJhbnNsYXRlX3J4X3NpZ25hbF9zdHVm
ZihodywNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgc2tiLCBzdGF0cywgcGRlc2MsDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIHBfZHJ2aW5mbyk7DQo+ICsgICAgICAgfSBlbHNlIHsNCj4gKyAg
ICAgICAgICAgICAgIHJ4X3N0YXR1cy0+ZmxhZyB8PSBSWF9GTEFHX05PX1NJR05BTF9WQUw7DQo+
ICAgICAgICAgfQ0KPiANCj4gICAgICAgICAvKnJ4X3N0YXR1cy0+cXVhbCA9IHN0YXRzLT5zaWdu
YWw7ICovDQo+IA0KPiBiYXNlLWNvbW1pdDogYWU2YjllOThiOTA0NWU0N2Y2MDllYzJhODE5N2Ez
ZjMxMDk2MjdjYg0KDQpwdy1ib3Q6IGNyDQoNCg==
