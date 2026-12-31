Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702593;
	b=v1GY7P4P8KfsFEt7lQuh93xtFqruMDGl+knXPGUYUS153Gg5d4SBw8CzIQn19ymazNZ2
	 qHr9Ovozk0EU9RF9EajBp/N3Eabs1P0kIrw1gXNDYHqk8SdJ1DC7LKlKklXT/JUw0MFw2
	 uHzzq4nm6VPgbMkrqlcX6zi7n5PL3IdgiNJWfQWyTb7dspAU/ndbuYdef4zPyNlD/Zfn2
	 IWZB5nHN5dlKbyYp3uZNtbf2qvUntWNrUvIKWTa1WhOZABM298JKgd2qw5ZQquFuxXPRf
	 pt9wXNpFWyKpdG2J4J1ugvA08DQrKYHEKB9T+fmCsP6qbdwSe7BYsEJpO6t/XQalY9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702593;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=IywCYdFKznwURvgLJJeeWLqReiwgbc2GqpmCrdkRrmc=;
	b=sakOL9ooXTW4o7EGnYIjkpEpm2j9Qr/RgoGRZWd1QSpEuh+BPUbB8VDDngSHI1I8CprM
	 VJRbGbHg6SskhJrgkdIsgkF8RWN7giCpIRMo+GgdrGC4l1vFwvm/E5VKqagExCxlD+pg5
	 RPDdLtWSQWWsqTZ4a1GtEhvmU8aoX/oF5yaWzuZzquRhuz6JNss8G27YqYxgtGGLzLUt2
	 fYc5pjWw3/HcQSpLzzyWjUeKRxiVG+nm+44p06m0B8RfZI/5JhRHS/cl4PRxBEhLJtX0g
	 KqgiK6p4/D1XUUvTBqqF0NLA9h7qeYu/HLwUm9Vv9qfe9JdQuOIsOoOZr9+/4EaFbkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=fD0atjbO;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9CD606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 07:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=fD0atjbO
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV7aJBw9635624, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798702579; bh=IywCYdFKznwURvgLJJeeWLqReiwgbc2GqpmCrdkRrmc=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=fD0atjbOmXBI8BZBC7PSLkX1186bDmGPvgX33gncLIE33bNcnJINplFV6Djthml1E
	 fGHa+BsWc6njHnmqJ7mkQzGAylbfXFg24pjrN1NJmXdl8vHwxvLfKT/u6ncwOE0gl5
	 tLPKOCxvwjlCvNB5DuZlzQmaNu2/c5wRksOP79BzLzB31SNE4kpkTGAf0+zKLylPZf
	 wV/oB8KxsWkfFEbJQ3XWm11m5j7JsuGT7O6Lq793jEOScjeyKGflOnM76ciWP+O/4N
	 IDOtTMywT0KjHLwH65xlAiBS/RZSYDcsh86Sk06oSP/Av6dHlyln39z/1/0d4So7v/
	 Vs7ft/EG0wMWg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV7aJBw9635624
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 15:36:19 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 15:36:19 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 15:36:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 15:36:18 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Jaeyeong Lee <lee@jaeyeong.cc>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH v3 2/2] wifi: rtw89: clear wildcard packet IDs after scan
 cleanup
Thread-Topic: [PATCH v3 2/2] wifi: rtw89: clear wildcard packet IDs after scan
 cleanup
Thread-Index: AQHdmPe1uHYNUgWZC0C3yeeL6CZL+bd2wDqw
Date: Thu, 31 Dec 2026 07:36:18 +0000
Message-ID: <7b0c3840dd8b40938155a117d14697d3@realtek.com>
References: <20261231.rtw89.v3.0.f435c9a963809121@jaeyeong.cc>
 <20261231.rtw89.v3.2.0a3de48918edd22e@jaeyeong.cc>
In-Reply-To: <20261231.rtw89.v3.2.0a3de48918edd22e@jaeyeong.cc>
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

SmFleWVvbmcgTGVlIDxsZWVAamFleWVvbmcuY2M+IHdyb3RlOg0KPiBUaGUgaGFyZHdhcmUtc2Nh
biBwYWNrZXQgcmVsZWFzZSBoZWxwZXIgcmVtb3ZlcyBwZXItU1NJRCBlbnRyaWVzIGZyb20NCj4g
dGhlaXIgbGlzdHMgYnV0IGxlYXZlcyB0aGUgZGVsZXRlZCB3aWxkY2FyZCBwYWNrZXQgSURzIGlu
IHNjYW5faW5mby4NCj4gQ2xlYXIgdGhvc2UgSURzIHRvIFJUVzg5X1NDQU5PRkxEX1BLVF9OT05F
IGFmdGVyIGRlbGV0aW9uIHNvIGEgbGF0ZXINCj4gY2xlYW51cCBjYW5ub3QgdHJ5IHRvIGRlbGV0
ZSBhbiBJRCB0aGF0IGhhcyBhbHJlYWR5IGJlZW4gcmVsZWFzZWQuDQo+IA0KPiBLZWVwIGNsZWFu
dXAgaW4gdGhlIGV4aXN0aW5nIGNhbGxlcnMuIEhhcmR3YXJlLXNjYW4gc2V0dXAgZmFpbHVyZXMN
Cj4gYWxyZWFkeSByZWFjaCBydHc4OV9od19zY2FuX2NsZWFudXAoKS4NCj4gDQo+IFN1Z2dlc3Rl
ZC1ieTogUGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+DQoNClNpbmNlIHRoZXJlIGlz
IG9ubHkgb25lIGVycm9yIGNhc2UgY2FsbHMgcnR3ODlfaHdfc2Nhbl9yZWxlYXNlX3BrdF9saXN0
KCksDQppdCBsb29rcyBsaWtlICJzY2FuX2luZm8tPndpbGRjYXJkX3BrdF9pZFtpZHhdID0gUlRX
ODlfU0NBTk9GTERfUEtUX05PTkU7Ig0KaXMgbm90IG5lY2Vzc2FyeS4gDQoNCk15IHN1Z2dlc3Rp
b24gd2FzIHdyb25nLiBUaGlzIHBhdGNoIHNob3VsZCBiZSBkcm9wcGVkLg0KDQpTaW1pbGFybHks
IHJ0dzg5X2Z3X3JlbGVhc2VfcG5vX3BrdF9saXN0KCkgZG9lc24ndCBuZWVkIHRvIHNldA0KUlRX
ODlfU0NBTk9GTERfUEtUX05PTkUgZWl0aGVyLiANCg0KcHctYm90OiBjcg0KDQo=
