Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439897;
	b=kcsag5JUmnOyZK16/GlDUTR1HsfaSQSYVvMkPpxRBmka5ALFpxSLb2I7QMp9a40d2Bxf
	 c5NuFHnR02w6z8JdESunpXegVYsLe6+uNxKJBMCPaJsxFHoT7b7rprc/gDmkszgNxFK0b
	 TUS+C+Ym9V+SRsbOUFVs96SGwEJguLwaYsV61GMfBDSwOmjW2/nAkNECbM1OBqQ9O4WqY
	 j7yCXMElK0lzGO2fA/2WQO3zIixL347ECFNYkjqcQ0L7nLSjSNMSYjHMCOncBDCD0UEl2
	 N2trh3rnLAkuJlrv7UuA+8yxj9c+4gVBqI416EpNquKzZ0Qv2/M+HKKOi9j403r2Wyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439897;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=aqu5WRatPtW4/GhAKHyW1RSWRN83CTNrHMyJsHC1HDk=;
	b=tD112m+HbdTgATvcSzL+KLM6Pn41EzHuC2XeyR11zG0KTQDJrsF6XraJ9yuQH1AP+01C
	 Y9vvi+uEII/2ysc8QvGK+NKDjWYU/cMluC/W9jL8Mu67nf6ppVQoApk2FFmxWQYvX3bhP
	 eT7MgHjsnUcb5Z1ZLLh2NL+w0jWv/A6umSUlxtil0y6zYB1ZKxM+CiY7SmCn6PKlojF9j
	 5DPfH8yfwp6yayAKFKMZ0Iswql8EqMd7UOgIiW+45J+EB1j+slCWHWau5pFJ7C26007Ob
	 0dcTzxi5asiNne8VYbcJMwp21wVYKI/vs1FqTaTm6fPf88zZtV96lnJq5BfYoBVXhcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="vP5ixUq/";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B084606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 06:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B084606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=vP5ixUq/
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS6cBQj92207419, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798439891; bh=aqu5WRatPtW4/GhAKHyW1RSWRN83CTNrHMyJsHC1HDk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=vP5ixUq/rI5+KFduLo6o8TdjlkVKDPORK0XFnHp5JKR+Q8Ahhb/bGgvSZUq5wIqKU
	 JPK+tFgpjnAdj7BImkW3QUzjMn4q4Axls7m1zoTirswycZiHNNjNz7LW/Kk7bgFNtf
	 lDk1e+a53j4T+Z/nyMCphQsf2LuWasL9cWWx34oucvtAMhlZ1yx+cbNQjLV/HgDpzn
	 NyBOGDx/NP08e8OiTMgRkdu5JcAJT5SHQ82bELMnmbytvIj4SBvDmYmyGfc0Bvi1EO
	 C4xlSBvqAiQSe6LdtSvhzng+76/kkdIbMz469IPyVDLHsbT3KRuISXhjjTw7LqySIG
	 XpMcS8OhI6xtA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS6cBQj92207419
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 14:38:11 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 14:38:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 14:38:12 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?Sm9zdcOpIFJpdmFz?= <rivasjosue3242@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops
 sharply
Thread-Topic: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops
 sharply
Thread-Index: AQHdlDwvEYGIWFnWyUqF8j2ltU59KbdtUQ7xgACEWoCAA++9UP//tJEAgACHVyA=
Date: Mon, 28 Dec 2026 06:38:12 +0000
Message-ID: <0bde745153594729b455d192035e9f6e@realtek.com>
References: <CACzZ0QFPsm1Zh3jHBo8Fmt0XzH0c4zc4iuabRx91-1oYneyONQ@mail.gmail.com>
 <ef15a00f38ef4e51bc742faaaa8ffe8f@realtek.com>
 <CACzZ0QGL-Pr8Mj_JqACgLUexVCw4cms1ysJZz1L+sUypFYnhuw@mail.gmail.com>
 <6e04766e45714dbf884e6d8a9765fb94@realtek.com>
 <CACzZ0QGj1eP_rZGCbSNDrwMqMrOZvJTOFnh2EabrK+KBaGr-+A@mail.gmail.com>
In-Reply-To: <CACzZ0QGj1eP_rZGCbSNDrwMqMrOZvJTOFnh2EabrK+KBaGr-+A@mail.gmail.com>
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
LUtlLA0KPiANCj4gSSB0ZXN0ZWQgYm90aCBhbnRlbm5hcy4NCj4gDQo+IEFudGVubmEgQiAoMHgy
IDB4Mik6IG11Y2ggYmV0dGVyLg0KPiBGaXJzdCBydW46IDIwMCwgNzksIDk3LCAxNjUsIDE0OSBh
bmQgMTA4IE1icHMuDQo+IFNlY29uZCBydW4sIGxhdGVyOiAxOTksIDE5OS44LCAyMDAuOSwgMTk5
LjkgYW5kIDE5NS45IE1icHMuDQo+IA0KPiBUaGUgc2Vjb25kIHJ1biBtYXRjaGVzIHRoZSBzcGVl
ZCBJIGV4cGVjdC4NCj4gDQo+IEFudGVubmEgQSAoMHgxIDB4MSk6IHRoZSBsYXB0b3Agb2Z0ZW4g
Y2Fubm90IGNvbm5lY3QsIGFuZCB3aGVuIGl0DQo+IGRvZXMsIGl0IGRpc2Nvbm5lY3RzIGFmdGVy
IGEgc2hvcnQgdGltZS4NCj4gDQo+IElzIHRoZXJlIGEgcHJvcGVyIHdheSB0byBtYWtlIGFudGVu
bmEgQiB0aGUgZGVmYXVsdCBmb3IgdGhpcyBoYXJkd2FyZT8NCg0KVGhlIG1lY2hhbmlzbSBpcyBk
ZXRlcm1pbmVkIGJ5IGhhcmR3YXJlIHNldHRpbmcgcHJvZ3JhbW1lZCBpbiBlZnVzZSwgc28NCml0
IGp1c3Qgb3BlcmF0ZXMgbGlrZSB0aGF0Lg0KDQpJIGFza2VkIExMTSdzIGhlbHAgdG8gYWRkIGEg
cnVsZSB0byBzZXQgYW50ZW5uYSwgYnV0IEkgZGlkbid0IHRlc3QgaXQNCnBsZWFzZSB0cnkgaXQg
eW91cnNlbGYuIElmIGl0IGRvZXNuJ3Qgd29yaywgeW91IGNhbiB0cnkgTExNIHlvdXJzZWxmLiAN
Cg0Kc3VkbyB0ZWUgL2V0Yy91ZGV2L3J1bGVzLmQvOTktd2xhbjAtYW50ZW5uYS5ydWxlcyA8PCdF
T0YnDQpBQ1RJT049PSJhZGQiLCBTVUJTWVNURU09PSJuZXQiLCBLRVJORUw9PSJ3bGFuMCIsIFJV
Tis9Ii91c3Ivc2Jpbi9pdyBkZXYgJWsgc2V0IGFudGVubmEgMHgyIDB4MiINCkVPRg0KDQpQaW5n
LUtlDQoNCg0K
