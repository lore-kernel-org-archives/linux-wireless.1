Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991842;
	b=VfAf35OJPT4Ulq8Yep6IZyGnG+SYKDzDQJmpOlQFP6/cUUHrsyLIhU++HXC6o2vz5vwI
	 OSuKoEgkezR1Ij5429angTnsezeB95rAq1QZ0Ylx5eheOkYtVKsEGdB11/e5Bd2UnVHQ0
	 dw4D/IxmhaF7H7S6wF2fAdxr1ahiHJx9FtnpzYhRtyO+VsFKhvp/SH8GzuEPaIusFTi/3
	 RMeUarw2iXbN+TGEk2RqRTH4DvdE3WapWn21/MXTOI1tptC47wcwTsHL/0uttstX3Csx4
	 ScK7ADE4aPU7xFu49nIkECiB0vHRHmTOICcb7LevuCTQqAINNQjYOLI2zhUOoYZ1EvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991842;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Bz8aC5DTYhlIcFrT9x4Pip6dzNIbz2io62/NQTtRY98=;
	b=zDa+uLi+eZgvi7D7VIgHbRP/BabE2Sh8S/v3tlolLGcXqrJbBg/iizxdFMwEBgJIp9WC
	 55CM6VYAOakmfb2yaKIKUU/W36uftDrwHrkH1SBpDkkuE7rKpRLr5YG4EDyRyiVOhN+Kc
	 liFhnxfigvA9QcxePoD6y3wKhDO5ULFck8tsw6sIipnpqYYL1Vu7wFEw95U8iSzDpii/h
	 mx2T4A4nKu/Y7037TW+aNksPenCq+mDeBFUOU1gIDdrJrn8tiSfuUIsuAY0fPivd3r5ip
	 hxC3VRtN0p0dbrwcVl7596sLHVvQFPm+Bx7f1fSRA2gAt9aHqDAXl0flPpS/93IXUqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="Ubknl/pb";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C45606A689
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 02:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C45606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Ubknl/pb
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BN2AcBE22195970, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797991838; bh=Bz8aC5DTYhlIcFrT9x4Pip6dzNIbz2io62/NQTtRY98=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Ubknl/pbOU6JR8XgMuef1oxOmVRIIHDKvzO2vxj3jpT5WAVixRoXWpkyPa3FC7IMS
	 7gN4wqsZxawl8VmDK9RdlqSMnvJBQLiwh/EIyJMoL0IPkt0YlYhhp5qTLwmOM//7Ww
	 1mTer8hl1RTn4Hb8fzS+c2XlkOwRIYw2YnGL4kqR87tLCjaQ9ZxX2gWzzHYV6Dzi3i
	 08rqz3p+PEELQ09zNYjgheb1HUyoxWFiu/L0Og3OFdmCjAxWVtfVaKgapzxm9MhUgK
	 wzM3KeJZoCleCUslQA5uDi2l2TGIS1mXQ6yp7nOIIKMsHZuVjk0y0G60lk9qZbQGZz
	 Zv5ZtK47UhOXA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BN2AcBE22195970
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 23 Dec 2026 10:10:38 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 10:10:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 23 Dec 2026 10:10:37 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Michael Bentlage <Michael.Bentlage@web.de>
CC: Timlee <timlee@realtek.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18 works
Thread-Topic: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18 works
Thread-Index: AQHdkGWu2+7lg6HyMEytsUn87MkajrdnGftg//+1/ICAAK4N2IAAoVIAgAHD1LA=
Date: Wed, 23 Dec 2026 02:10:37 +0000
Message-ID: <def95e0983694aabb404497e4c1f031f@realtek.com>
References: <6697c6dd-10c4-4e99-a486-db5c5f3bd2e3@web.de>
 <646e44b1181a4733bbeae96281e65e78@realtek.com>
 <9b2106c2-6f93-4c83-acf6-64f282c46c3b@web.de>
 <1a5224f2eae442f280b71fab84dabb5a@realtek.com>
 <80e6b0a2-716b-4f19-bdca-31972251ca36@web.de>
In-Reply-To: <80e6b0a2-716b-4f19-bdca-31972251ca36@web.de>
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

TWljaGFlbCBCZW50bGFnZSA8TWljaGFlbC5CZW50bGFnZUB3ZWIuZGU+IHdyb3RlOg0KPiBQaW5n
LUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4gd3JvdGU6DQo+ICA+IEkgYXR0YWNoIG1vcmUg
ZmlsZXMgdG8gYmlzZWN0IHRoZSByYWRpbyBBIGFuZCBOQ1RMIHZlcnNpb24uDQo+ICA+IFBsZWFz
ZSBoZWxwIHRvIHRlc3QuDQo+IA0KPiBSZWNlaXZlZCwgdGhhbmtzLiBTYW1lIHNldHVwIGFzIGJl
Zm9yZSAoZHJpdmVyIHJlbG9hZCB3aXRoIHRoZSBmaWxlIGluDQo+IC9saWIvZmlybXdhcmUvdXBk
YXRlcy8sIHdwYV9zdXBwbGljYW50LCA1IEdIeiBBUCBvbiBjaGFubmVsIDUyLCBWSFQ4MCwNCj4g
U0FFLCBzaWduYWwgLTc0IHRvIC03NiBkQm0sIHBvd2VyIHNhdmUgb2ZmKS4gVHdvIHJvdW5kcywg
dGhlIHNlY29uZCBpbg0KPiByZXZlcnNlIG9yZGVyLCBwbHVzIDAuMjkuMjkuMTkgZnJvbSBsaW51
eC1maXJtd2FyZSBhbmQgbXkgZmlsZSAzIGZyb20NCj4geW91ciBmaXJzdCBzZXQgYXMgY29udHJv
bHM6DQo+IA0KPiAgICByYWRpbyBBICByZXN1bHQNCj4gICAgNDQgICAgICAgMC8yIGNvbm5lY3Rl
ZCAgICgwLjI5LjI5LjE5IGZyb20gbGludXgtZmlybXdhcmUpDQo+ICAgIDQzICAgICAgIDAvMiBj
b25uZWN0ZWQNCj4gICAgNDIgICAgICAgMC8yIGNvbm5lY3RlZA0KPiAgICA0MSAgICAgICAwLzIg
Y29ubmVjdGVkDQo+ICAgIDQwICAgICAgIDAvMiBjb25uZWN0ZWQNCj4gICAgMzkgICAgICAgMi8y
IGNvbm5lY3RlZA0KPiAgICAzOCAgICAgICAyLzIgY29ubmVjdGVkDQo+ICAgIDM3ICAgICAgIDIv
MiBjb25uZWN0ZWQNCj4gICAgMzYgICAgICAgMi8yIGNvbm5lY3RlZA0KPiAgICAzNSAgICAgICAy
LzIgY29ubmVjdGVkDQo+ICAgIDM0ICAgICAgIDIvMiBjb25uZWN0ZWQNCj4gICAgMzMgICAgICAg
Mi8yIGNvbm5lY3RlZA0KPiAgICAzMiAgICAgICAyLzIgY29ubmVjdGVkDQo+ICAgIDMyICAgICAg
IDIvMiBjb25uZWN0ZWQgICAoZmlsZSAzIG9mIHRoZSBmaXJzdCBzZXQsIE5DVEwgMGEpDQo+IA0K
PiBBbGwgZmlsZXMgbG9hZGVkIGFzIGV4cGVjdGVkOiBmaXJtd2FyZSAwLjI5LjI5LjE5IChiNjUz
OTZkZiksIEJCIDMxLA0KPiBUWFBXUiA0NCwgUFdSX1RSSyA0NCwgUkVHRCAwMCA0OSAwMCAzMywg
cmFkaW8gQSBhcyBpbiB0aGUgZmlsZSBuYW1lLA0KPiBhbmQgTkNUTCAwYiBpbiBhbGwgZmlsZXMg
b2YgdGhpcyBzZXQuDQo+IA0KPiBTbyB0aGUgZmFpbHVyZSBzdGFydHMgd2l0aCByYWRpbyBBIHZl
cnNpb24gMHg0MCwgd2hpbGUgMHgzOSB3b3Jrcy4NCj4gTkNUTCAweDBiIHNlZW1zIGZpbmUsIHNp
bmNlIHJmLTMyIHRvIHJmLTM5IHdvcmsgd2l0aCBpdC4NCj4gDQo+IFdpdGggMHgzOSBhbmQgYmVs
b3csIGV2ZXJ5IGF0dGVtcHQgY29tcGxldGVkIGluIDMuNiBzIGFuZCB0aGUgQVANCj4gYW5zd2Vy
ZWQgQVJQLiBXaXRoIDB4NDAgYW5kIGFib3ZlLCBldmVyeSBhdHRlbXB0IHNob3dlZCB0aGUgc2Ft
ZQ0KPiBwYXR0ZXJuOiBNMSBhcnJpdmVzICg0IHRvIDExIHRpbWVzKSwgTTIgaXMgbmV2ZXIgYWNr
bm93bGVkZ2VkIChvbmx5DQo+ICJhY2s9MCIpLiBObyBydHc4OSBlcnJvcnMgaW4gdGhlIGtlcm5l
bCBsb2cgZHVyaW5nIHRoaXMgcnVuLg0KDQpJIGZvdW5kIGl0IG5lZWRzIHNvbWUgY2hhbmdlcyBp
biBkcml2ZXIgc2lkZSwgcGxlYXNlIHRlc3QgUkZUIFsxXS4gDQoNClNpbmNlIGN1cnJlbnQgZHJp
dmVyIGNhbid0IHN1cHBvcnQgMC4yOS4yOS4xOSB3aXRoIHJhZGlvIDB4NDAsDQpJJ2QgY2hhbmdl
IDAuMjkuMjkuMTkgdG8gcnR3ODg1MmJfZnctMy5iaW4gKGZyb20gLTIgdG8gLTMpIGluDQpsaW51
eC1maXJtd2FyZS4gDQoNClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC13aXJlbGVz
cy8yMDI2MTIyMzAyMDMyNi4yMDY5Mi0xLXBrc2hpaEByZWFsdGVrLmNvbS9ULyN1DQoNClBpbmct
S2UNCg0K
