Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700868;
	b=HAeB0LQ1FdNsST67GlQtVHCtffvXGOJR6sIGOWxjMN3HpFvy0yG+iW3fNWCVBYgM+Mcg
	 LDjRbS43u7GOL8bBzyIZpZdfgu71QJ5yK9h+ZIDYJo5UdAJp509jd6335/iR1+w9gzu7h
	 mZOpNd+Z75ERy8GHAhqvzRxx6pF14Wz2ThpXkYaI2FN/BAgOtoAw5X9TD390GnsUyS7GM
	 FFqfo/cuDWcY1PXs32rDs+0WXpYadMhpFnXr8K73ABhCIOc2wHiT+VbcUmdw/M4ySapk6
	 rOia07Y5BH43sFYuEpGQPVSzCufJynzAXp0eJl+ujbgM4NnyxRW1VuP8KxvvhB4nPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700868;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=J7Ltqr0tEGPwjg0sfY9YNi7tSnlcxNKeHN844ymFhnk=;
	b=nKGRqtttRf78fh1oiiJF6qsX/6xvQRV+ywngcafIUOMRBUZsyYM2z9FKutGukM17aB3M
	 6M+pVZNH+5o5GD2qRtN7BYSGyFEDjwLfYxkzcbXBya0rrJJzqpLxBZ3iDj1CGii+FvsBE
	 YL8FRf4g3Gc3ObdqMXCIJg9h8qlrlujU/NH3UIz5vs5LpovJOvtlnMAY8M3z6I27yj6/C
	 fEiZvYVuHfuUri5tsl1imweRuUlSdlkUCS6ppVgpSzNR+Fj5fzAxg96i79chvlA1mu5UD
	 RhNj0hUvkWQEInEojYjqHY3GJJKWnbr4aLxd2mDjdJib/RNAsYDMZRyJ4+FrzWkJiRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=XeVZaDJt;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D903D606A68B
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 07:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D903D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=XeVZaDJt
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV77HvA4616759, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798700837; bh=J7Ltqr0tEGPwjg0sfY9YNi7tSnlcxNKeHN844ymFhnk=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=XeVZaDJtbU8gI2HfWsRZVRBBreu30SiIPRPVUnSlfddSmJwc/vVPZ55em51Bf7J4g
	 L8ilLnGswY0QRozTtLIzjOiSOPoNP15FkoHfciXQKpBf7/cscYAGZ/E6DSJ0v+QoNl
	 EiQxhQLtzf3QyBVkbSRh44d+RPCVTpyZoDnqakOzENxRvbTOv15xGC477fRvDEl66f
	 CvOjqmufElBgi2gpEdL/84PMr9pEY4wIz9f7e3hooCiWR90apCh2bcfXwIj8vfhieh
	 3w5Y6Gsm9QvokB/Geph+c8aKc7zAlKKH2M/LE6YJm/i6EMhmDbB3JyDJRw3xDB6qd7
	 TIEksJiD6MUvw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV77HvA4616759
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 15:07:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 15:07:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 15:07:18 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Jaeyeong Lee <lee@jaeyeong.cc>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH v2] wifi: rtw89: release scan packet offloads on setup
 failure
Thread-Topic: [PATCH v2] wifi: rtw89: release scan packet offloads on setup
 failure
Thread-Index: AQHdmPDVjT8RddcHWU2mI9H05Q+Lo7d2uEZw
Date: Thu, 31 Dec 2026 07:07:18 +0000
Message-ID: <1eab59e302b64ab28ab1df4ab6e68a5d@realtek.com>
References: <20261227.bug22.266b48aad3bde087@jaeyeong.cc>
 <dcbf7b311a7b49c6bdcd61c62c06a3af@realtek.com>
 <20261231.rtw89-scan.c02688001b0862cc@jaeyeong.cc>
 <cfca4d6fef304be78546ba07789e2547@realtek.com>
 <20261231.rtw89-scan-v2.e87bc60c1ae1ba93@jaeyeong.cc>
In-Reply-To: <20261231.rtw89-scan-v2.e87bc60c1ae1ba93@jaeyeong.cc>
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

SmFleWVvbmcgTGVlIDxsZWVAamFleWVvbmcuY2M+IHdyb3RlOg0KPiBAQCAtMTAwODAsMjIgKzEw
MDgyLDI4IEBAIHN0YXRpYyBpbnQgcnR3ODlfaHdfc2Nhbl91cGRhdGVfcHJvYmVfcmVxKHN0cnVj
dCBydHc4OV9kZXYgKnJ0d2RldiwNCg0KQ2hlY2sgdGhlIGNhbGxlciBvZiBydHc4OV9od19zY2Fu
X3VwZGF0ZV9wcm9iZV9yZXEoKSBhZ2Fpbi4NCk5vIG5lZWQgcnR3ODlfaHdfc2Nhbl9yZWxlYXNl
X3BrdF9saXN0KCkgZm9yIGVhY2ggZXJyb3IgY2FzZSwgYmVjYXVzZSANCnJ0dzg5X2h3X3NjYW5f
Y2xlYW51cCgpIHdpbGwgY2xlYW51cCBhbGwuDQoNCkkgdGhpbmsgd2UgY2FuIGNoYW5nZSBQTk8g
Y2FzZXMgdG8gdGhpcyBzdHlsZSwgYW5kIG5vIG5lZWQgdG8gY2FsbA0KcnR3ODlfZndfcmVsZWFz
ZV9wbm9fcGt0X2xpc3QoKSBtYW55IHRpbWVzLg0KDQpQbGVhc2UgcmVzcGluIHR3byBwYXRjaGVz
LCBhbmQgc2VuZCB0aGVtIGluIG9uZSBwYXRjaHNldC4NCg0KPiAgICAgICAgIGludCByZXQ7DQo+
IA0KPiAgICAgICAgIHJldCA9IHJ0dzg5X2h3X3NjYW5fYXBwZW5kX3dpbGRjYXJkX3Byb2JlX3Jl
cShydHdkZXYsIHJ0d3ZpZl9saW5rLCBtYWNfYWRkciwgZmFsc2UpOw0KPiAtICAgICAgIGlmIChy
ZXQpDQo+ICsgICAgICAgaWYgKHJldCkgew0KPiArICAgICAgICAgICAgICAgcnR3ODlfaHdfc2Nh
bl9yZWxlYXNlX3BrdF9saXN0KHJ0d2Rldik7DQo+ICAgICAgICAgICAgICAgICByZXR1cm4gcmV0
Ow0KPiArICAgICAgIH0NCj4gDQo+ICAgICAgICAgZm9yIChpID0gMDsgaSA8IG51bTsgaSsrKSB7
DQo+ICAgICAgICAgICAgICAgICBza2IgPSBpZWVlODAyMTFfcHJvYmVyZXFfZ2V0KHJ0d2Rldi0+
aHcsIG1hY19hZGRyLA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICByZXEtPnNzaWRzW2ldLnNzaWQsDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHJlcS0+c3NpZHNbaV0uc3NpZF9sZW4sDQo+ICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJlcS0+aWVfbGVuKTsNCj4gLSAgICAgICAg
ICAgICAgIGlmICghc2tiKQ0KPiArICAgICAgICAgICAgICAgaWYgKCFza2IpIHsNCj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgcnR3ODlfaHdfc2Nhbl9yZWxlYXNlX3BrdF9saXN0KHJ0d2Rldik7
DQo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiAtRU5PTUVNOw0KPiArICAgICAgICAg
ICAgICAgfQ0KPiANCj4gICAgICAgICAgICAgICAgIHJldCA9IHJ0dzg5X2FwcGVuZF9wcm9iZV9y
ZXFfaWUocnR3ZGV2LCBydHd2aWZfbGluaywgc2tiLCBpKTsNCj4gICAgICAgICAgICAgICAgIGtm
cmVlX3NrYihza2IpOw0KPiANCj4gLSAgICAgICAgICAgICAgIGlmIChyZXQpDQo+ICsgICAgICAg
ICAgICAgICBpZiAocmV0KSB7DQo+ICsgICAgICAgICAgICAgICAgICAgICAgIHJ0dzg5X2h3X3Nj
YW5fcmVsZWFzZV9wa3RfbGlzdChydHdkZXYpOw0KPiAgICAgICAgICAgICAgICAgICAgICAgICBy
ZXR1cm4gcmV0Ow0KPiArICAgICAgICAgICAgICAgfQ0KPiAgICAgICAgIH0NCj4gDQo+ICAgICAg
ICAgcmV0dXJuIDA7DQoNCnB3LWJvdDogY3INCg0KDQo=
