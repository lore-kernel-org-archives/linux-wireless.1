Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028703;
	b=ZvDg8x1dwidCeGgeCh053kTnqtIqG7K8H/W+bRudVUvfsJoCXHEDMjftnTLGEXt/IK8O
	 xRT/ZUUVvNGP2rGMv2q5ELIbr+1+cutWVKhmGoy4dMoCStTZ25Zmgqoc6YTyJcV/byHkQ
	 1GdQjUOi8ye3KP4yEAkDT7L9yPy6yLiNlf9RNRG4AWmSVPEy3ycId9Ym6maSpYC1NwLeG
	 zHucSrBq8YcYu7dka8L3ChsMjyBYwDXwlMZeaFcj0KYznOdNIq9KnuUiMuoSs8uCH819m
	 ockfwmt2WtNZmbO9q8INj9/ExWeq3A4S6u3GD818IZM/gdaP1IdeZVJ1vLJVAeNYshA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028703;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=0tnTjFGQxoZ739H5bvrTLr8t0f9jFx9ro59JXtS0roM=;
	b=SgOsl33CipdIvcnsmZsanKC+/86WGhttBOMINgUGUQj1qNj9dX46sNt5BTGepwQWBr97
	 xOYqfLHmgS0amddC1+sitGWZ6u7zsqiMuqp5rWUcTlTHnHipnmGnHewX56qDQOdJpc8im
	 9SJXBoxS41i2JeOcsvxMsW07h3LPuqO5Uy6ymVEcnypwdtaqZaVqFXjWRKel6ol8jUO9/
	 /gaAvmnZZScVn+6F4+9lykx80zTJj4gJESyfAKEBwXXpp5JJLBDXaTw6oneyjSQjZhWNe
	 M0m/z6eJK1/PVcB1ZMzHyGjtabwFBcb2eALVmB6B9PpOE/xz/qnlSSqdPtb7hOX1QBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nqNKhdrh;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C26F606A330
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C26F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nqNKhdrh
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU8pZpJ53209362, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796028695; bh=0tnTjFGQxoZ739H5bvrTLr8t0f9jFx9ro59JXtS0roM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=nqNKhdrhUaWneRIkJiEN7XXi6QZnebNmc+WsHNO5uhJcqoq3fe/OWcNUsDVoDgwkx
	 0+4THBVdcv7V1k5d1RE1tsH95/o79UCGc+CivyO3sOm12Sqrt0Qz4YHyy0SKTl3e70
	 iZRfygfZqzwO9IwkvMAHfX7bnMZ/dThKnjvkn0ichmA0bqNJSYwDVBrp9az1dq418K
	 +uGiUQP86Vubalnr8/YbGW+a9cXV98iUk6MW70XahF05wMD1ZgEbSQ8BkXc3k//Wmb
	 rK8H/CnLOPbMY7GtzYY9UO2Uc0MhYLPYrXK/nm5Zr/6pvuP/eWHKUmMrh0Vp0rWiua
	 yp5+iE9yZEP9A==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU8pZpJ53209362
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 16:51:35 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 16:51:35 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 16:51:35 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 16:51:35 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alex Novak <neur-alx@agentmail.to>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: RE: [RFC/INFO] Hardware quirks of SmartChip S9082C / S9082xs SDIO
 Wi-Fi clone (02E7:9082)
Thread-Topic: RE: [RFC/INFO] Hardware quirks of SmartChip S9082C / S9082xs
 SDIO Wi-Fi clone (02E7:9082)
Thread-Index: AQHdgEpedRRMRv7cJEG+IEjv+d3l8LdGGLXw//+mfICAAI6WoA==
Date: Mon, 30 Nov 2026 08:51:35 +0000
Message-ID: <0ad27b6d483647ed985b4237a0a9f587@realtek.com>
References: <010001a22940500d-2e86b513-d1aa-425d-b998-335e6b61665d-000000@email.amazonses.com>
 <bf2f943e22d64d2788c6aa06448b947f@realtek.com>
 <010001a22b85d8f9-d39c2e66-89fc-4cd7-838d-4d0b88c0eae6-000000@email.amazonses.com>
In-Reply-To: <010001a22b85d8f9-d39c2e66-89fc-4cd7-838d-4d0b88c0eae6-000000@email.amazonses.com>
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

DQoNCkFsZXggTm92YWsgPG5ldXItYWx4QGFnZW50bWFpbC50bz4gd3JvdGU6DQo+IEkndmUgcHV0
IHRvZ2V0aGVyIGFuIHVwc3RyZWFtIGFyY2hpdGVjdHVyYWwgcm9hZG1hcCBhbmQgcmVnaXN0ZXIg
bWFwcGluZyBpbiANCj4gZG9jcy9SVFc4OF9VUFNUUkVBTV9ST0FETUFQLm1kIChodHRwczovL2dp
dGh1Yi5jb20vTmV1ci1hbHgvDQo+IHM5MDgyYy1saW51eC1kcml2ZXIvYmxvYi9tYWluL2RvY3Mv
UlRXODhfVVBTVFJFQU1fUk9BRE1BUC5tZCkuDQoNClNvbWUgcXVpY2sgZ3VpZGVzIHRvIHJld3Jp
dGUgYSBuZXcgZHJpdmVyOg0KMS4gcGF0Y2hlcyB0byBleHRlbmQgY29tbW9uIGZsb3cgdG8gc3Vw
cG9ydCBuZXcgY2hpcC4gDQogICBtb3N0bHksIEkgcHJlZmVyIGFkZCBjaGlwX3tvcHMsaW5mb30g
dG8gc3VwcG9ydCB0aGVtLg0KMi4gYWRkIGNoaXAgc3BlY2lmaWMgZmlsZXMuDQoNCkJhc2ljYWxs
eSwgaXRlbSAxIHNob3VsZCBiZSBtaW5pbWl6ZS4gDQoNCj4gDQo+IFNpbmNlIHJ0dzg4IGFscmVh
ZHkgcHJvdmlkZXMgdGhlIFNESU8gYnVzIGluZnJhc3RydWN0dXJlIChydHc4OF9zZGlvLmMpLCB0
aGUgDQo+IHByaW1hcnkgdGFzayBpcyBkcmFmdGluZyB0aGUgODE4OUUgLyBTOTA4MkMgY2hpcCBv
cHMgbW9kdWxlIChydHc4MTg5ZS5jKSANCj4gY292ZXJpbmcgODAyLjExbiAxVDFSIGRlc2NyaXB0
b3IgcGFyc2luZyBhbmQgYmFzZWJhbmQgcmVnaXN0ZXIgdGFibGVzLCANCj4gYWxvbmdzaWRlIHRo
ZSAweDQwMjYgUExMIHJlZ2lzdGVyIGZpeCBhbmQgaW52ZXJ0ZWQgRUZVU0UgaGFuZGxpbmcuDQoN
Ckp1c3QgYWRkIHRoZW0gYXMgeW91ciBwZXJzcGVjdGl2ZS4gV2UgY2FuIHJldmlldyB0aGVtIGlu
IGRldGFpbC4gDQoNCj4gDQo+IEknbGwgc3RhcnQgc3RhZ2luZyB0aGlzIGFnYWluc3QgeW91ciBy
dHcuZ2l0IHRyZWUgb24gR2l0SHViIGFuZCB3aWxsIHN1Ym1pdCBhbiANCj4gUkZDIHBhdGNoIHRv
IHRoZSBsaXN0IG9uY2UgdGhlIHNrZWxldG9uIHByb2JlcyBhbmQgZW51bWVyYXRlcyBvbiBBbWxv
Z2ljIFNESU8gDQo+IGhhcmR3YXJlLg0KDQpPa2F5LiANCg0KUGxlYXNlIHJlbWVtYmVyIHRvIHNl
bmQgbWFpbCBpbiBwbGFpbiB0ZXh0IG1vZGUuIA0KDQpQaW5nLUtlDQoNCg==
