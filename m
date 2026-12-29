Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506462;
	b=PWYUv91pRmpa5ZgolASpFOInR5gLJHe/zbC+bsQzn3MB7VeMbxrv+tT9649w+whuccPK
	 nC+xKvwS8hQERxwTedgfIMmd121HzjySIh4/2hbVurYX0zt0vHfH1J9I9D4wJnYHWEdlF
	 12o9i3/3uh8gV1swpPIoSa0Sc35Uj2nBJpG2gK7kiuhaxGXwefigz4F82hcA/STCvotHV
	 i7jNkR36FHDPczibkBmsR9HeU/6YWXQtQ2V+Fxn5E6hYToQyfxSGmsyq8d/l2NkI8J9yv
	 uNn5+wrN/OdiWg5LbjcTkx8PRWoawJ8Ogua7REDfT0xkFY0piSD1XqKqeHZQfMgqtYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506462;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=dVv84Dnv2QMSfs0ysZfpxXaoHkBYF9u79pwQX8r4E6Q=;
	b=IyxVSbeScZUo/dB7kVeP7G52PGvd1MRbtKLTD89Bx5yOlVSvBCwueZc0aUUmx2fr/7Bd
	 6JGCLY2VYxHshsvLCHAYkeWvv7bjHybFllwlTVnAYtnDmUGcK7a/9yHRFeiS0cy0vEMdl
	 0Trwo6yPCue8WkebfI+tbMfj5p/1SGngXcXdkifPcm6k/1EvO4clWYP8HbNTed+oUx6Pz
	 od/EkbjsIA6JyK3zxwjyesyPqIQCYDKOMH10lKgzfIKbu1mREUptaLc9YzXlg+MqaLaA0
	 hpWmkZ8y/tvCRKMbxTdS03SjZavGJ6qpyG30L6dEzbKxR7HBrYMtLs6p9ghNJcFN4Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Y5ynoh1N;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D043606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 01:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D043606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Y5ynoh1N
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT17L2s82857182, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798506441; bh=dVv84Dnv2QMSfs0ysZfpxXaoHkBYF9u79pwQX8r4E6Q=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Y5ynoh1NWG6cxUMyPvOTJNGH5NuXvAxoNt9p93WUmsqVE9ltXBgW0odZ7O6P+vTnm
	 91vbc+c92+BlGTXc1bZKlCioJY51K0n6Kxtt0b6Eg5wbLWFCWIIQdSIojtTdmRa/aw
	 mOYYMYiDycSXBd1d9svFlyEWXbHndHASjyUKweAXKTPf6Jf48eyuN2cHXybFUyEBCg
	 q+zGnjDsMyO59w1CwHFnuWQtZXzUUH2mR/VpVNfEoWIRPsFYtcUqieOKTKtY0I7Frd
	 GHICnRHlDVy+oWjZsPkpi7t5HhKF+KamPNcNqSB0Ao0D1lB9tJPTGOuxOhvZEPCGXu
	 yjP4ONcOsREyg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT17L2s82857182
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 09:07:21 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 09:07:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 09:07:22 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Luka Gejak <luka.gejak@linux.dev>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, =?utf-8?B?Sm9zdcOpIFJpdmFz?=
	<rivasjosue3242@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops
 sharply
Thread-Topic: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops
 sharply
Thread-Index: AQHdlDwvEYGIWFnWyUqF8j2ltU59KbdtUQ7xgACEWoCAA++9UP//tJEAgACHVyCAACF/gIABFpJA
Date: Tue, 29 Dec 2026 01:07:21 +0000
Message-ID: <06b8ecf651e542beb823b685857f1677@realtek.com>
References: <CACzZ0QFPsm1Zh3jHBo8Fmt0XzH0c4zc4iuabRx91-1oYneyONQ@mail.gmail.com>
 <ef15a00f38ef4e51bc742faaaa8ffe8f@realtek.com>
 <CACzZ0QGL-Pr8Mj_JqACgLUexVCw4cms1ysJZz1L+sUypFYnhuw@mail.gmail.com>
 <6e04766e45714dbf884e6d8a9765fb94@realtek.com>
 <CACzZ0QGj1eP_rZGCbSNDrwMqMrOZvJTOFnh2EabrK+KBaGr-+A@mail.gmail.com>
 <0bde745153594729b455d192035e9f6e@realtek.com>
 <E404E212-35B9-4944-8D83-3BE2864AAC84@linux.dev>
In-Reply-To: <E404E212-35B9-4944-8D83-3BE2864AAC84@linux.dev>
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

THVrYSBHZWphayA8bHVrYS5nZWpha0BsaW51eC5kZXY+IHdyb3RlOg0KPiBIaSBQaW5nLUtlLCBK
b3N1w6ksDQo+IA0KPiBPbiBEZWNlbWJlciAyOCwgMjAyNiA3OjM4OjEyIEFNIEdNVCswMTowMCwg
UGluZy1LZSBTaGloDQo+IDxwa3NoaWhAcmVhbHRlay5jb20+IHdyb3RlOg0KPiA+Sm9zdcOpIFJp
dmFzIDxyaXZhc2pvc3VlMzI0MkBnbWFpbC5jb20+IHdyb3RlOg0KPiA+PiBIaSBQaW5nLUtlLA0K
PiA+Pg0KPiA+PiBJIHRlc3RlZCBib3RoIGFudGVubmFzLg0KPiA+Pg0KPiA+PiBBbnRlbm5hIEIg
KDB4MiAweDIpOiBtdWNoIGJldHRlci4NCj4gPj4gRmlyc3QgcnVuOiAyMDAsIDc5LCA5NywgMTY1
LCAxNDkgYW5kIDEwOCBNYnBzLg0KPiA+PiBTZWNvbmQgcnVuLCBsYXRlcjogMTk5LCAxOTkuOCwg
MjAwLjksIDE5OS45IGFuZCAxOTUuOSBNYnBzLg0KPiA+Pg0KPiA+PiBUaGUgc2Vjb25kIHJ1biBt
YXRjaGVzIHRoZSBzcGVlZCBJIGV4cGVjdC4NCj4gPj4NCj4gPj4gQW50ZW5uYSBBICgweDEgMHgx
KTogdGhlIGxhcHRvcCBvZnRlbiBjYW5ub3QgY29ubmVjdCwgYW5kIHdoZW4gaXQNCj4gPj4gZG9l
cywgaXQgZGlzY29ubmVjdHMgYWZ0ZXIgYSBzaG9ydCB0aW1lLg0KPiA+Pg0KPiA+PiBJcyB0aGVy
ZSBhIHByb3BlciB3YXkgdG8gbWFrZSBhbnRlbm5hIEIgdGhlIGRlZmF1bHQgZm9yIHRoaXMgaGFy
ZHdhcmU/DQo+ID4NCj4gPlRoZSBtZWNoYW5pc20gaXMgZGV0ZXJtaW5lZCBieSBoYXJkd2FyZSBz
ZXR0aW5nIHByb2dyYW1tZWQgaW4gZWZ1c2UsIHNvDQo+ID5pdCBqdXN0IG9wZXJhdGVzIGxpa2Ug
dGhhdC4NCj4gPg0KPiA+SSBhc2tlZCBMTE0ncyBoZWxwIHRvIGFkZCBhIHJ1bGUgdG8gc2V0IGFu
dGVubmEsIGJ1dCBJIGRpZG4ndCB0ZXN0IGl0DQo+ID5wbGVhc2UgdHJ5IGl0IHlvdXJzZWxmLiBJ
ZiBpdCBkb2Vzbid0IHdvcmssIHlvdSBjYW4gdHJ5IExMTSB5b3Vyc2VsZi4NCj4gPg0KPiA+c3Vk
byB0ZWUgL2V0Yy91ZGV2L3J1bGVzLmQvOTktd2xhbjAtYW50ZW5uYS5ydWxlcyA8PCdFT0YnDQo+
ID5BQ1RJT049PSJhZGQiLCBTVUJTWVNURU09PSJuZXQiLCBLRVJORUw9PSJ3bGFuMCIsIFJVTis9
Ii91c3Ivc2Jpbi9pdyBkZXYNCj4gPiVrIHNldCBhbnRlbm5hIDB4MiAweDIiDQo+ID5FT0YNCj4g
Pg0KPiA+UGluZy1LZQ0KPiA+DQo+IA0KPiBMZXQgbWUgY2hpbWUgaW4sIHNpbmNlIEkgaGF2ZSB0
aGUgc2FtZSBjaGlwIGluc2lkZSBteSBsYXB0b3AgYW5kIGhhZCBhDQo+IHNhbWUgcHJvYmxlbS4g
VGhpcyBzZWVtcyB0byBiZSBzb2x2ZWQgYnkgQml0dGVyYmx1ZSdzIHBhdGNoIFsxXS4gU28gY2Fu
IHlvdQ0KPiB0cnkgdGhlIGxhdGVzdCBrZXJuZWwgb3IgYXQgbGVhc3QgNy40IHJlbGVhc2Ugd2l0
aCB0aGUgbGF0ZXN0IGZpcm13YXJlDQo+IHJldmlzaW9uPw0KPiANCj4gWzFdOmh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL2xpbnV4LXdpcmVsZXNzL2M2Zjg1NDQyLWRkMWUtNDk3MS05NDNhLTMxYmZi
NTRlYjBlZEBnbWFpbC5jb20vDQoNClRoYW5rIHlvdSwgTHVrYS4gSSBmb3Jnb3QgdGhlIHNwZWNp
YWwgUkZFIHR5cGUgNDEsIGFuZCB0aGUgcGF0Y2guDQoNClBpbmctS2UNCg0K
