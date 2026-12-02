Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171998;
	b=pSv8A6Dn3gWLocr8pXVONvKE5IMjZjCjJgh8Gm5szrKb6uves7XvBKkIxbx7QxsoC44Q
	 IwpACpyjeWICqCva1vtpUDZ3FJwH12wb/q/qORbLWOitpiG4E/gIlVM1ad+iFcAvAEzGq
	 56T5qLDd1qsqqYRhlXT5to3fpj6rh9nKNik94Ajt1tvoKMVIUTe9DD9yEZPIKBdgrHJrK
	 w+IAhrlqbrD463eg8aIZc07UmozL6KOTQF+1zzfvmzYySwEIhlpRSiBO+9ia1X7r9e7Vd
	 uWMkiLTIiZBsgs8hkZbEDrBwsAsTJWuRd/vHYoc4XRGKdhwsldK/4dYdEWq049Ht3ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171998;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=eWpvW2Y6mZRV6N8PPNShHR9kCoto/Q747/0ORT4x7B4=;
	b=hbW0pVTYtHtFreaq0dIrnABH2s1Q8aQCFqpVxANHg+sAR0IsVqJNClK7JGyKs7aQgM1q
	 PpX4Kll2ysvadQJDC7XsF4ofHb2OwsXPwOMitIbsd6Vr6abb2/1nI+bRAIohL9odGEcTP
	 Um8lZYLtlZ6sjjqTfrchLjK1nNha+ZEe33Yhg3YKMGdcPCqGfB6p9uFxk+DCQzXg4nJDP
	 xlUoFRgBnJMAPrTOciAK8c+c0yM1A/rXCEfjkLBhXYAk2B5gDjkRNhGp/d9NLRr+rovPF
	 tgBB/PwPRoeaqTXChecKuUi7Xi+ajFpZfkO73r3KbKmCvxpiiqh2xp2i8L74cKnvN3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=HrtRw8Ad;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD44606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 00:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=HrtRw8Ad
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B20dqrrF507603, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796171992; bh=eWpvW2Y6mZRV6N8PPNShHR9kCoto/Q747/0ORT4x7B4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=HrtRw8AdrBj4xxlK9ZQE7p8q4uocq0bj8xz3CuA4QUos3wacoTmI2TcRJMsO/cNrM
	 HF0PG9/T5x7wys2ibjkus7dlp1BvpLo5ZkWXZHGfoe5209kOFsgq8aKYjOtQ5c3Brl
	 1FYubwFZMy7Ph1KFRKBcXEP7Py0FbM4aVH5BJX7EABV9JBdqyz6aCLppNgkvDQDzWZ
	 N1oEnALUqy1cZH+pSqxWrHzHlUrrTb4P9ypdJvDF0XzsZOcAhfYX6FFqOBWxHkZHYS
	 GLnMmFY+H3DRIZKVlh8KIxfPcCCd9XGlDOhFHCDikw+MFmboLts72fU6CrsX7MRmRC
	 szKNflNLUT+iw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B20dqrrF507603
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 08:39:52 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 08:39:52 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 08:39:52 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 08:39:52 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
CC: Zong-Zhe Yang <kevin_yang@realtek.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next 0/2] wifi: rtw89: allow AP mode on 6 GHz
Thread-Topic: [PATCH rtw-next 0/2] wifi: rtw89: allow AP mode on 6 GHz
Thread-Index: AQHdf/pC9YPfl/SQtUK2ymTjHTO0BLdHiZgAgAFgdtA=
Date: Wed, 2 Dec 2026 00:39:52 +0000
Message-ID: <b744f128a44841488ae8982a6d0dce73@realtek.com>
References: <20261129120744.88178-1-pepe.schlehofer@gmail.com>
 <20261201113348.4128-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261201113348.4128-1-pepe.schlehofer@gmail.com>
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

Sm9zZWYgU2NobGVob2ZlciA8cGVwZS5zY2hsZWhvZmVyQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEhp
IFBpbmctS2UsDQo+IA0KPiB0d28gdGhpbmdzIEkgc2F3IHdoaWxlIHRlc3RpbmcgQVAgbW9kZSBv
biA2IEdIeiB3aXRoIHRoaXMgc2VyaWVzLg0KPiANCj4gSW4gMiBvZiAxMjEgQVAgc3RhcnRzIG9u
IDYgR0h6IGNoYW5uZWwgNSB3aXRoIDE2MCBNSHogYmFuZHdpZHRoDQo+IHRoZSBhZGFwdGVyIGRy
b3BwZWQgb2ZmIHRoZSBVU0IgYnVzLiBJdCBkaWQgbm90IGhhcHBlbiBpbiAxODEgQVANCj4gc3Rh
cnRzIG9uIDUgR0h6LCBvciBpbiA0MCBzdGF0aW9uIGNvbm5lY3Rpb25zIG9uIDYgR0h6IHdpdGhv
dXQNCj4gdGhlIHNlcmllcy4gQVAgbW9kZSBvbiA2IEdIeiBvbmx5IHJ1bnMgd2l0aCB0aGUgc2Vy
aWVzLCBzbyBJDQo+IGNhbm5vdCBjb21wYXJlIHRoYXQuIEJvdGggdGltZXMgaXQgd2FzIGFmdGVy
IHBvd2VyIG9uLCBhZnRlciBEQUNLDQo+IGFuZCBSWCBEQ0ssIGF0IHRoZSBzYW1lIHN0ZXA6DQo+
IA0KPiAgIHVzYiByZWFkMzIgMHgyMDc0OCBmYWlsIHJldD0tNzEgdmFsdWU9MHgwIGF0dGVtcHQ9
MA0KPiAgIHVzYiB3cml0ZTMyIDB4MjA3NDQgZmFpbCByZXQ9LTcxIHZhbHVlPTB4ZWFlYWVhZWEg
YXR0ZW1wdD0wDQoNCk1heWJlIHRoZXJlIGFyZSBzb21lIGJhc2ljIHByb2JsZW1zIG9uIFJUTDg5
MjJBVSwgYnV0IG5vdCBleGlzdGluZw0Kb24gUlRMODkyMkFFLiBJIGRpZG4ndCBnZXQgdGhpcyBr
aW5kIG9mIHJlcG9ydHMuIA0KDQo+IA0KPiBUaGUgYWRhcHRlciBjYW1lIGJhY2sgYnkgaXRzZWxm
LiBJdCBpcyBhIEN1ZHkgQkU2NTAwICgwYmRhOjg5MTIpDQo+IGluIGEgVVNCIDMgcG9ydCB3aXRo
IGZpcm13YXJlIDAuMzUuODAuMy4NCj4gDQo+IFRoZSBzZWNvbmQgdGhpbmcgaXMgZGlzY292ZXJ5
LiBUaGUgNiBHSHogQVAgcnVucyBhbG9uZSBoZXJlLCBhbmQNCj4gbXkgcGhvbmUgb2Z0ZW4gZGlk
IG5vdCBsaXN0IGl0IGZvciBtaW51dGVzLiBJdCBqb2lucyBmaW5lIG9uY2UgaXQNCj4gc2VlcyBp
dC4gSSBzZWUgbm8gRklMUyBkaXNjb3Zlcnkgb3IgdW5zb2xpY2l0ZWQgYnJvYWRjYXN0IHByb2Jl
DQo+IHJlc3BvbnNlIGluIHJ0dzg5LiBDYW4gdGhlIGZpcm13YXJlIHNlbmQgb25lIG9mIHRoZW0/
DQoNCkN1cnJlbnRseSwgaXQgY2FuJ3Qgc2VuZCBGSUxTIG9yIHVuc29saWNpdGVkIGJyb2FkY2Fz
dCBwcm9iZQ0KcmVzcG9uc2UgaW4gcGVyaW9kIG9mIDIwbXMuIFdlIGRpZCBjb25zaWRlciB0aGlz
LCBhbmQgZmlybXdhcmUNCmlzIHN0aWxsIGNvbnNpZGVyaW5nIGhvdyB0byBpbXBsZW1lbnQuIA0K
DQpQaW5nLUtlDQoNCg==
