Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446167;
	b=NwC6LpD8PIOoGG66Hxik8Ia5UEzBXS6B1lANufsY/kjbnG7NRYJBY1A7bcnae6Km9bmU
	 qQ3M/JeqpeAhxvBBbxqh+q9HTXCBUjsvCX0E0fC49GPoY8n96CXbFcd9RxxFDZ9jSnGcp
	 /7vBoJcO9u8AoHhwdWWuECxtx3ZhuJvVsE/WWv+FFXe/piSx+Um8C3nOyqFLYvWLFM7Oe
	 oqZSzU43w1T/wZn3l4sA4IW1BB4OYzM6aUkgbix/9MIfBBDUIvVY+olGfUuPe7evh/h+F
	 8M2pzy3E/Hj+XW+hebFdSPodf5rj0vaGDPIEd+UAOWS6eC0RMfcg5iqnIqR1VlBQE1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446167;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=VWFOKiHmViK4w/iuS0QxUuw19LbJ7+NUSd3XuSmTAks=;
	b=kI3xQd28F8e/2/GZTXycgIf4uv0S5e+C+BJyAcg1tE8GXzQQ61l+YXuLST8vR36QLL99
	 5wLlYonLPeeSzzD7W5L7k7n/+ieCwvs9aEbzHjMMHBxVNh4z2og7bTTNZuJ29CO3lsKAU
	 GNlGOgUZRmJnLdt4rEeEUNRHXn3SKQwGOsmzTAngLTqFEUsKA3MFTPlCuFJymVU2VKrqU
	 bXgnKdLMkpiOov3EScZpPNyy1lrOro5nfMKHufZCS18JMSgwCD/APxx9RhjIb8Hakv2cj
	 ngjHyN1cavHkJ2cZ4KC5cHBSEIs82gDrynNyx0E9FWwjS/HQiD5EwDmZNgjZHSbbNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="E8hz/nRa";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51B2606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 08:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C51B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=E8hz/nRa
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS8MgWkA2287094, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798446162; bh=VWFOKiHmViK4w/iuS0QxUuw19LbJ7+NUSd3XuSmTAks=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=E8hz/nRaunZCYFG0hgiwkhzmaf57IHdW20nnXDT+mPoKN2G5gdDJJ2W9vSw0KhPQC
	 5ufUIeuBNQiDtrPEn76S5sYpM+IaaBL181swBjXfN/UMerSrFteG+EChL+Dl/NOFLf
	 eZgHGPoy+WBBQdW+6mkLXIYwTKzRNekJs1F7C/cisj+Y3jI4ZNVI+Fmr37bnNo75En
	 RS0JtmE0cYHFokkFZkv3phXtJmm+GlB1dtsnOee7EQLDOj+PPqRgX1/xhtzP0cb4xT
	 RlviR9SErRknLR+GqJMhBJhnT5Jv31Wk6tBNJgzqVcM9jFPggXPT7LBEYvCRjr+qz1
	 tkhNCM56mC0ZQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS8MgWkA2287094
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 16:22:42 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 16:22:39 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 16:22:39 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Matt <4lannan@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [BUG] rtw89_8852bte (10ec:b520): all-ones SER reads followed by
 TXWD log flood
Thread-Topic: [BUG] rtw89_8852bte (10ec:b520): all-ones SER reads followed by
 TXWD log flood
Thread-Index: AQHdlMFbMm2g75rkkUWdtOYMLu0dd7dyHlkA
Date: Mon, 28 Dec 2026 08:22:39 +0000
Message-ID: <becd13e606b74d8fa3a91759f999ad3c@realtek.com>
References: <CA+3dwq=qWQYcONsCD6NqQkuu6anNYU4r0FyZX0N5fLmjcO-iSg@mail.gmail.com>
In-Reply-To: <CA+3dwq=qWQYcONsCD6NqQkuu6anNYU4r0FyZX0N5fLmjcO-iSg@mail.gmail.com>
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

TWF0dCA8NGxhbm5hbkBnbWFpbC5jb20+IHdyb3RlOg0KPiBIaSBQaW5nLUtlIGFuZCBsaW51eC13
aXJlbGVzcywNCj4gDQo+IE15IEhQIE9tbmlEZXNrIGJlY2FtZSB1bnJlc3BvbnNpdmUgb24gRGVj
ZW1iZXIgMjUgd2hpbGUgdGhlIFJlYWx0ZWsNCj4gV2ktRmkgZHJpdmVyIGZsb29kZWQgdGhlIGtl
cm5lbCBsb2cuIEnigJltIHJlcG9ydGluZyB0aGUgb2JzZXJ2ZWQNCj4gZmFpbHVyZSBhbmQgd291
bGQgYXBwcmVjaWF0ZSBndWlkYW5jZSBvbiB3aGF0IHRvIGNhcHR1cmUgaWYgaXQgaGFwcGVucw0K
PiBhZ2Fpbi4NCj4gDQo+IEhhcmR3YXJlOiBIUCBPbW5pRGVzayBEZXNrdG9wIE0wMi0weHh4LCBi
b2FyZCA4RDMyLCBCSU9TIEYuMTIuDQo+IEFkYXB0ZXI6IFJUTDg4NTJCRS1WVCBbMTBlYzpiNTIw
XSwgSFAgc3Vic3lzdGVtIFsxMDNjOjg4ZTldLCBQQ0kgMDAwMDowNDowMC4wLg0KPiBTb2Z0d2Fy
ZTogWm9yaW4gT1MgMTguMiAoVWJ1bnR1IDI0LjA0IGJhc2UpLCBVYnVudHUgSFdFIGtlcm5lbA0K
PiA3LjAuMC00NC1nZW5lcmljICg3LjAuMC00NC40NH4yNC4wNC4xKSwgaW4tdHJlZSBydHc4OV84
ODUyYnRlLg0KPiBGaXJtd2FyZTogcnR3ODkvcnR3ODg1MmJ0X2Z3LmJpbiwgMC4yOS4xMjIuMCAo
NTY1OTE5N2QpLg0KPiANCj4gVGhlIGZpcnN0IGVycm9ycyBhdCAxMzo0MzoxOCBDU1QsIHdpdGgg
dGhlIGhvc3RuYW1lIGFuZCByZXBlYXRlZCBwcmVmaXggb21pdHRlZDoNCj4gDQo+ICAgICBGVyBz
dGF0dXMgPSAweGZmZmZmZmZmDQo+ICAgICBGVyBCQURBRERSID0gMHhmZmZmZmZmZg0KPiAgICAg
RlcgRVBDL1JBID0gMHhmZmZmZmZmZg0KPiAgICAgRlcgTUlTQyA9IDB4ZmZmZmZmZmYNCj4gICAg
IFJfQVhfSEFMVF9DMkggPSAweGZmZmZmZmZmDQo+ICAgICBSX0FYX1NFUl9EQkdfSU5GTyA9IDB4
ZmZmZmZmZmYNCj4gICAgIFtFUlJdZncgUEMgPSAweGZmZmZmZmZmDQo+ICAgICBTRVIgY2F0Y2hl
cyBlcnJvcjogMHhmZmZmZmZmZg0KPiAgICAgU0VSIGNhbm5vdCByZWNvZ25pemUgZXJyb3I6IDB4
ZmZmZmZmZmYNCj4gICAgIE5vIGJ1c3kgdHh3ZCBwYWdlcyBhdmFpbGFibGUNCj4gICAgIHF1ZXVl
IDAgdHh3ZCAxNSBpcyBub3QgaWRsZQ0KDQpCeSB0aGVzZSAweGZmZmZmZmZmLCBJIHRoaW5rIFdp
RmkgY2FyZCAoUENJIGxpbmspIGdldHMgbG9zdC4NCg0KPiANCj4gVGhlIFRYV0Qgd2FybmluZ3Mg
ZG9taW5hdGVkIC92YXIvbG9nL2tlcm4ubG9nIGFuZCAvdmFyL2xvZy9zeXNsb2csDQo+IHdoaWNo
IGdyZXcgdG8gcm91Z2hseSAyNDQgR2lCIGNvbWJpbmVkLiBUaGUgcHJldmlvdXMgYm9vdCdzIGpv
dXJuYWwNCj4gc3RpbGwgc2hvd3MgdGhlIHdhcm5pbmdzIGF0IDE1OjQyOjQwIENTVCwganVzdCBi
ZWZvcmUgdGhlIDE1OjQzDQo+IHJlYm9vdC4gRXhpc3RpbmcgYXRvcCBzYW1wbGVzIGF0dHJpYnV0
ZSByb3VnaGx5IDMzIEdpQiBvZiB3cml0ZXMgcGVyDQo+IHRlbi1taW51dGUgaW50ZXJ2YWwgdG8g
cnN5c2xvZ2QgYXQgdGhlIGhlaWdodCBvZiB0aGUgZmxvb2QuDQo+IA0KPiBUaGUgdHJpZ2dlciBi
ZWZvcmUgdGhlIGZpcnN0IGZhaWxlZCBkZXZpY2UgcmVhZHMgaXMgdW5rbm93bi4gT2xkZXINCj4g
bG9ncyBzaG93IG90aGVyIFNFUiBlcnJvcnMgKDB4MTAwMCBhbmQgMHg0MDAwIGFtb25nIHRoZW0p
IG9uIGJvdGgNCj4gNy4wLjAtNDMgYW5kIDcuMC4wLTQ0LiBJIGhhdmUgbm8ga25vd24tZ29vZCB2
ZXJzaW9uIG9yIHJlbGlhYmxlDQo+IHJlcHJvZHVjZXIsIGFuZCBJIGhhdmUgbm90IHRlc3RlZCA3
LjAuMC01NiBvciBhIGN1cnJlbnQgbWFpbmxpbmUNCj4gYnVpbGQuDQo+IA0KPiBBZnRlciB0aGUg
cmVib290IEkgdGVtcG9yYXJpbHkgZGlzYWJsZWQgUENJZSBMMSBBU1BNIG9ubHkgb24gdGhpcw0K
PiBXaS1GaSBsaW5rIHVzaW5nIGl0cyBwZXItZGV2aWNlIHN5c2ZzIGNvbnRyb2wuIE5ldHdvcmtN
YW5hZ2VyJ3MgV2ktRmkNCj4gcG93ZXIgc2F2aW5nIHdhcyBhbHJlYWR5IGRpc2FibGVkIHdoZW4g
Y2hlY2tlZC4gR2F0ZXdheSB0cmFmZmljIGFuZA0KPiBMQU4gcmVhY2hhYmlsaXR5IHdvcmtlZCBi
ZWZvcmUgYW5kIGFmdGVyIHRoZSBMMSBjaGFuZ2UsIGFuZCB0aGUNCj4gd2FybmluZ3MgZGlkIG5v
dCByZWN1ciBkdXJpbmcgdGhlIG9ic2VydmVkIHRlc3Qgd2luZG93LiBBIHJlYm9vdCBoYWQNCj4g
YWxyZWFkeSBjbGVhcmVkIHRoZSBhY3RpdmUgZmF1bHQsIHNvIHRoZSB0ZXN0IGhhcyBub3QgZXN0
YWJsaXNoZWQgdGhhdA0KPiBMMSBjYXVzZWQgaXQuDQoNClRoZXNlIGFyZSBvcHRpb25zIEknZCBz
dWdnZXN0IGRpc2FibGluZy4gDQoNCj4gDQo+IElzIHRoZXJlIGEgcmVjb21tZW5kZWQgZmlybXdh
cmUva2VybmVsIGJ1aWxkIG9yIGEgZm9jdXNlZCBkaWFnbm9zdGljDQo+IHRvIGRpc3Rpbmd1aXNo
IGEgUENJZSBsaW5rIGZhaWx1cmUgZnJvbSBhIGZpcm13YXJlIGZhdWx0IGhlcmU/IEEgcmF0ZQ0K
PiBsaW1pdCBmb3IgdGhlIHJlcGVhdGVkIFRYV0Qgd2FybmluZyB3b3VsZCBhbHNvIGhlbHAgY29u
dGFpbiB0aGUgZGlzaw0KPiBpbXBhY3QgaWYgcmVjb3ZlcnkgZmFpbHMuDQoNClRvIGRpYWdub3Nl
IFBDSWUgbGluaywgd2UgbmVlZCBDQVQtQyB0byBtZWFzdXJlIHRoZSBzaWduYWxzLCBzbw0KSSBz
dWdnZXN0IGtlZXBpbmcgdGhlIG9wdGlvbnMuIA0KDQpQaW5nLUtlDQoNCg==
