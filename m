Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521955;
	b=wuFWZEVHSBIwlmWcqR6OmoUpeBAiF+UMJTA6E1l9IXRENRII0kCrEa/Acx7b/vLwu8IZ
	 LM0NBc1z5Lef2lzayufA8Qy9vd+odA0quLjT5lKb6tBxJLYy8k21BmHOHvy8i2wete285
	 eDYbJZfCoX1MMNGXydwKZ4Asef1urJe5NgVjkSPTN7Si0VhtRAXaIEpw1FnPkXqZz3lfd
	 eB7dRvebiT5mj+7JNyL2j5BYK2Ng/ADHJ8v8x7e4+uHZwwPeEu5XkI84YK9Gy4HxCngmL
	 z8XH0OyjyMuqUcd14Ezbj2hggyIm/4HAQnC8gNsdkqfkGUQ6GS4crxCYJ0+V8U3yD2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521955;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=aOj2nWZ4iEEyBIhrGoK1RgijLtMuCckVF8sg/JA+EiA=;
	b=0FkBtqc8wb9ARjmjdnCOMTDT2Z0Nfj3INW0zxwhA4SFS/IlZxgc0rOc2j9Ld9Ao4D2zR
	 1B18qRvXVvn91Cnapw9tG+2suxEZ4HKI5xKh6BLM/j//DmzxBQbiV5FILxKPTB36qpvLX
	 tYuwrx5g8er5+Vo5Qgwqx/I2t7+feBk5YoRJZ0WNO2GeaKbqsjXze1aYgTGLBUi818PY/
	 +VUgOqCH1ZM/MzukO1zjaRk8CKqz5j87MAyJu2BHSTXdpv9hqQW0ATy6ZpWLx9lo0Kne0
	 DI+Ex3GWZsRWBlVjnaMdg8q+wz2lI8QGeoQlb3u/zQ6S8Ky1IDc9o21g04XI753j6QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=RAr0kYa2;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD82606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 01:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=RAr0kYa2
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B61pvpsF4033596, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796521917; bh=aOj2nWZ4iEEyBIhrGoK1RgijLtMuCckVF8sg/JA+EiA=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=RAr0kYa299UViqN1RhwqsseqdtLmYAmXx1xyLF3IiztjL29Q0z+1xLRsEXbJppYKv
	 EPS2zMO7NAQ8hklsfcNyHR6W2u2DQaXXRgigR8OEve4mRsjB3/fobO4hYQ9N6Tyx25
	 cqKUlb1HyshJNZavQ8Keq6vAyNh0V4K0ZshT70eRy8BZZN9yNfoaOXqHrdDIhmo51k
	 gI7tpwL9Xnu1Ha1p62Bbc3UeSs4bj5UuhtJDduW8j9Y+qM7m2ZjsbV8Glczsgaa4FK
	 jm2ArSJrAsu68W7VWgQTa6h9RUMaW4aRUvsP13eBr5QuWxq2WVxP5Inmlnj484+7cp
	 KN6HXt7E99jiA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B61pvpsF4033596
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 09:51:57 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 09:51:57 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 09:51:57 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Sun, 6 Dec 2026 09:51:57 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Piyush <neonblade018@proton.me>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: Subject: rtw89_8852bte (RTL8852BE-VT): ~5-10x throughput loss
 with power save on [bugzilla 222387]
Thread-Topic: Subject: rtw89_8852bte (RTL8852BE-VT): ~5-10x throughput loss
 with power save on [bugzilla 222387]
Thread-Index: AQHdhIR/h14XURuZWEu2vFBs3f13T7dPPzag
Date: Sun, 6 Dec 2026 01:51:57 +0000
Message-ID: <e85f3f17777549d4b08ca95ba1231e08@realtek.com>
References: <o3EcNWdSelfxNAqQa-5seWK4XJORFkO9rLjKd_T0TWSS-a4Wb4zZsVEjE6cQ7z73qb5kCm4AYyKXidiWGvuQjoX4Y38fzHt3vKYqFUh66NM=@proton.me>
In-Reply-To: <o3EcNWdSelfxNAqQa-5seWK4XJORFkO9rLjKd_T0TWSS-a4Wb4zZsVEjE6cQ7z73qb5kCm4AYyKXidiWGvuQjoX4Y38fzHt3vKYqFUh66NM=@proton.me>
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

UGl5dXNoIDxuZW9uYmxhZGUwMThAcHJvdG9uLm1lPiB3cm90ZToNCj4gICAgIEhpLA0KPiANCj4g
ICAgIEkgZmlsZWQgaHR0cHM6Ly9idWd6aWxsYS5rZXJuZWwub3JnL3Nob3dfYnVnLmNnaT9pZD0y
MjIzODcNCj4gDQo+ICAgICBPbiBhbiBSVEw4ODUyQkUtVlQgKDEwZWM6YjUyMCkgd2l0aCBrZXJu
ZWwgNy4zLjYgYW5kIGZpcm13YXJlDQo+ICAgICAwLjI5LjEyMi4zLCBlbmFibGluZyBtYWM4MDIx
MSBwb3dlciBzYXZlIGRyb3BzIHN1c3RhaW5lZCBkb3dubG9hZA0KPiAgICAgdGhyb3VnaHB1dCBm
cm9tIH4yNS0yOSBNYml0L3MgdG8gMS04IE1iaXQvcywgYW5kIHBpbmcgdG8gdGhlIEFQIGdvZXMN
Cj4gICAgIGZyb20gMS4yIG1zIGF2ZyB0byAyNSBtcyBhdmcgKDExMSBtcyBtYXgpLiBMaW5rIHJh
dGUgYW5kIHNpZ25hbCBzdGF5DQo+ICAgICB0aGUgc2FtZS4gVHVybmluZyBwb3dlciBzYXZlIG9m
ZiBmaXhlcyBpdCBpbW1lZGlhdGVseS4NCg0KSGF2ZSB5b3UgdGVzdGVkIGVhcmxpZXIga2VybmVs
IHN1Y2ggYXMgNy4yPyBJZiB5b3UgY2FuIHNoYXJlIGdvb2QNCnZlcnNpb24geW91IHVzZWQsIEkg
Y2FuIGNoZWNrIHRoZSBjb21taXRzIHF1aWNrbHkuIA0KDQpQaW5nLUtlDQoNCg==
