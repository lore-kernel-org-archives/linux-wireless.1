Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425860;
	b=LWcAlWZXj8kLVCwwULXqusGSANJBmbvVe3UBj4EWpWSeesQkFibyD8XupubmwmzguhGd
	 4wxISFu8CzKnkDNWbNJ7op7/CFEwZ8w7XbiG1K7Q3jOHoeztV6kSmHPlq+3I6DBZIA4qb
	 UtAuZUVFfo5uo55snM3K5byu7O2NCgaEvujdwZbrHGkWzxveFFC1jSwjOa9FewB2mNFVt
	 i5im/pmPrU/iakWCF8DBkrhWfw26FFkqmyC4eB3DjqMiK71eJ3TzueDni3m1dxN1+fu7G
	 1cEzXs/LZklrn5VVmiRXKybpwUR+wSDpo2DwgnptWjc8lCLhPG6jVlA1nNAEooHIAdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425860;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=2F58jcjM/Y2GB7SKm9wRlCz/McWsj8VNmhSKPwhmkjM=;
	b=m6HiMZnR90nkpn9+vx7TsuHHOXmgDu2hsWI78ph9MqDEhz3GhVBM5+Ddn2M/8/CrhT63
	 SGV/P9jJUbg7bFSCQDMy1xW2rdY0hhATmiMF95+01kP+WJDZS/bj2wylqy/AwVeCdUjqk
	 SIKyyTQi1yecLRamBxaTGx+FuObXHKUqY2FTVrvIrkpaFpito48WEudvWrDY1g1NP3/UF
	 Ze15jYzKsaLcGay02vpw7O6SZSZrBPP5MQIlQ8QOd1ZTwt11XP2hvf0kJTvd4Zh3wywKG
	 G8uxZrSwOv86Ycl9MtQebvmoR0LdSn2hQ+qy1HU/YwhA8q28VoLQZCq3CWJIc/ELy+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FEyINon9;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B69606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 02:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FEyINon9
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS2iEzeD2099325, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798425855; bh=2F58jcjM/Y2GB7SKm9wRlCz/McWsj8VNmhSKPwhmkjM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=FEyINon9jQxjwTJQIGPir0CpbZSWsQiP3WPbqUwtzsS++n6KnqOfMGKKZxJ3g2b7c
	 uRA45abYrRALwdsbn++tR76Hsi+6SuHGHNTcYGpa+6/9dWiVJbRQ8/MD3HaZEWEIqy
	 C4bLvB/PhkeD/qQCshZsacQPcqH1xQ/KVVUriLg/4ah5u/bA2YP713x0dsUNzxY71S
	 xY5gNxkmSUDv3heMeLZJMhIX/1Qn+AXld4h6ion0gdxGnva2zSXi+93R7tKIZsUSaa
	 c1qrGf8e5fDP2yC8wtN6RXjJOgxEOabHfnyKpQNRuyakb7z2Ww44CzF/erRSXyAN2u
	 1ddKS/QoANB4w==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS2iEzeD2099325
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 10:44:15 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 10:44:14 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 10:44:14 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "kornel11051986@gmail.com" <kornel11051986@gmail.com>
CC: "Michael.Bentlage@web.de" <Michael.Bentlage@web.de>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18 works
Thread-Topic: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18 works
Thread-Index: AQHdkGWu2+7lg6HyMEytsUn87MkajrdnGftg//+1/ICAAK4N2IAAoVIAgAHD1LCAABLUkP//zLYAgACHCHD//4N7gABoXACAAJcuAIA=
Date: Mon, 28 Dec 2026 02:44:13 +0000
Message-ID: <d9b16c6b1e0c4b3a92aa5c569174c65d@realtek.com>
References: <73f1f337-bba2-464d-ba74-50e047d569d2@web.de>
 <242926879.0.1798194859090@localhost>
In-Reply-To: <242926879.0.1798194859090@localhost>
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

a29ybmVsMTEwNTE5ODZAZ21haWwuY29tIDxrb3JuZWwxMTA1MTk4NkBnbWFpbC5jb20+IHdyb3Rl
Og0KPiBJbiBhbGwgdGhyZWUgZ29vZCBjb25maWd1cmF0aW9ucyB3ZSBhbHNvIHNlZSBhIHN0ZXAg
b2YgYWJvdXQgLTgvLTkgZEIgaW4gQVAtc2lkZSBSU1NJIDUtNiBtaW51dGVzIGFmdGVyDQo+IHRo
ZSBkcml2ZXIgaXMgbG9hZGVkLA0KPiB3aXRoIHRoZSBzdGF0aW9uIHNpZGUgdW5jaGFuZ2VkLiBP
dGhlciBjbGllbnRzIG9uIHRoZSBzYW1lIEFQIGRvIG5vdCBzaG93IHRoaXMuIFdpdGggYQ0KPiBD
T05GSUdfUlRXODlfREVCVUdNU0cgYnVpbGQgKHBsYWluIHY3LjMuOSwNCj4gZncgMC4yOS4yOS4x
OCwgZGVidWdfbWFzayBSRktfVFJBQ0t8VFNTSXxUWFBXUnxQSFlfVFJBQ0spIHRoZSBzdGVwIGNv
aW5jaWRlcyBleGFjdGx5IHdpdGggdGhlIGZpcnN0DQo+IGJhY2tncm91bmQgc2Nhbg0KPiAod3Bh
X3N1cHBsaWNhbnQgYmdzY2FuIGZyb20gTmV0d29ya01hbmFnZXIsIGV2ZXJ5IDMwMCBzKToNCj4g
DQo+ICAgMTA6MDg6MjcgY2hhbmN0eCBwYXVzZSAocnNuOiAwKSAgICAgICAgPC0gSFcgc2Nhbg0K
PiAgIDEwOjA4OjMxIGNoYW5jdHggcHJvY2VlZCwgW1RYUFdSXSBzZXQgdHhwd3IgYnlyYXRlL2xp
bWl0L3JlZmVyZW5jZSBjaD01OCBidz0yLCB0c3NpX29mc3RfY3c9MTcyDQo+ICAgYmVmb3JlOiAg
W0RQS19UUktdIHR4YWdjX2JiX3RwIC8gdHhhZ2NfYmIgPSAweDAgLyAweDQuLjB4NSwgdHhhZ2Nf
b2Zmc2V0ID0gLTQgKFMwKSAvIDEzIChTMSkNCj4gICBhZnRlcjogICBbRFBLX1RSS10gdHhhZ2Nf
YmJfdHAgLyB0eGFnY19iYiA9IDB4MCAvIDB4MCwgICAgICB0eGFnY19vZmZzZXQgPSAtNjQgLyAt
NjQgIChhbGwgMjk4DQo+IHJlYWRpbmdzIHVudGlsIHVubG9hZCkNCj4gDQo+IEFQLXNpZGUgUlNT
SSBnb2VzIGZyb20gLTU4Ly01OSBkQm0gdG8gLTY3IGRCbSBhdCB0aGUgc2FtZSBtb21lbnQgYW5k
IHN0YXlzIHRoZXJlIHVudGlsIHRoZSBkcml2ZXIgaXMNCj4gcmVsb2FkZWQuDQo+IHJ0dzg4NTJi
X3Rzc2lfZGVmYXVsdF90eGFnYyhTQ0FOX0VORCkgd3JpdGVzIDB4YzAgdG8gMHg1ODE4LzB4Nzgx
OFs3OjBdIGFuZCB0b2dnbGVzIFRTU0lfT0ZUX0VOLiBJdA0KPiBsb29rcyBsaWtlIHRoZSBUU1NJ
IHRyYWNraW5nDQo+IGRvZXMgbm90IHJlc3VtZSBhZnRlciB0aGF0LiBXZSBjYW4gcmVwZWF0IHdp
dGggUlRXODlfREJHX1JGSyB0byBsb2cgdGhlIHJlZ2lzdGVyIHZhbHVlcyBiZWZvcmUgYW5kIGFm
dGVyDQo+IFNDQU5fRU5EIGlmIGhlbHBmdWwuDQo+IA0KPiBXb3JrYXJvdW5kIGNvbmZpcm1lZCBo
ZXJlOiB3aXRoIHRoZSBCU1NJRCBsb2NrZWQgaW4gdGhlIE5ldHdvcmtNYW5hZ2VyIGNvbm5lY3Rp
b24gKHNvIG5vIGJnc2NhbiBpcw0KPiBjb25maWd1cmVkKSwgdGhlcmUgYXJlIG5vDQo+IGJhY2tn
cm91bmQgc2NhbnMgYW5kIHRoZSBBUC1zaWRlIFJTU0kgc3RheXMgYXQgLTU4Ly01OSBkQm0gKGNo
ZWNrZWQgMTMgbWludXRlcyBhZnRlciBhc3NvY2lhdGlvbiwNCj4gdW5wYXRjaGVkIGRyaXZlciwg
ZncgLjE4KS4NCj4gTm90ZSB0aGF0IHRoZSBBL0IvQSBudW1iZXJzIGFib3ZlIHdlcmUgdGFrZW4g
d2l0aGluIHRoZSBmaXJzdCBtaW51dGVzIGFmdGVyIGVhY2ggcmVsb2FkLCBpLmUuIGJlZm9yZQ0K
PiB0aGUgZmlyc3QgYmFja2dyb3VuZCBzY2FuLg0KPiBJZiB5b3UgcHJlZmVyLCBJIGNhbiBzZW5k
IHRoZSBzY2FuIGlzc3VlIGFzIGEgc2VwYXJhdGUgcmVwb3J0Lg0KDQpQbGVhc2Ugb3BlbiBhbm90
aGVyIHJlcG9ydCB3aXRoIHByb3BlciBzdWJqZWN0IHRvIGJlIGVhc2llciB0byB0cmFjay4NCg0K
UGluZy1LZQ0KDQo=
