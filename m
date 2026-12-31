Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681068;
	b=MgITPyMJn/t39eg3b8fkXGiic6CUcxbOqivDcH/css6HavHoOaKb71WgNYVIcqzLtG6G
	 fyLq+pbR4gy893gDRgmRR/De16/rL44omaoKZtlYV7v8w3G+NNqTUxh4Jv6RCd5qDh3s5
	 GKGkLRR8l41VsyIQ2t2eBlj2RVtW0mThmyhjQtocDv3gbhYIHyBcXSBXdAq3TdOxeCUed
	 u+7UB0DXd2WJecQ38gysUB7N0gUz9rSUlC/vHv757fR+NXkgd2vFVrWI0rXLrA3F9/Zso
	 UjPdZr/9huQnEczb9awPurWydhxYwFv3aZ/Tel6oWyTs/tsERHDV1mgnmVtUlKavKig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681068;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=MF4zdsu2crPjXmwGJacTOG1n0VW9tiGsr+B8bxYEIHA=;
	b=ySbE8LaUCXMnmnZdphQsc3DN/IDQXMAZHaGUC5yEqNdlP/gmYAQ2qbL41Lqjf1ljorrx
	 HfYy1BBEbZQoHbB4pxixBQDPSY9dGmEbAF8DkbdxDRVP4RuTHRG3wfaG5Mf2VqSj1JVkA
	 ENxtdPW6GWYaI8qajujWqqebXxyHchvYKJC9QkNmfIPhvd74QpMJlYXV7rC3fa/5h9MqV
	 0Z5sm1dAGkzqY67pPzWa910bGyADyYFSlSeI3rv5sRw0zmcSkpIcpoJEwKJh+j2uX3j8g
	 rnDjPq5o13xdUnH098NIVpnr/OyXYe3Pn5OhT/96/wD3RZ+aIHkVkR0esIjHH+2t4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SUvTqgl5;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEC0606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBEC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SUvTqgl5
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV1bH8P1421472, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798681038; bh=MF4zdsu2crPjXmwGJacTOG1n0VW9tiGsr+B8bxYEIHA=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=SUvTqgl5VWDA7w+OSGPgnNAwKJSggozcrxcwzItpDp198IP1KltZj00OUPejoGCXh
	 8zPv+g9+QUnNCr8FFC6paQHEzBoFPFX6mQ2YpZPu0LnTYuTf+7GntpB77w4OdAq/5U
	 3lySA98DEaOBJj49Zz0Qb+C2eSoyIO/Ts0ssn/I1Wnv3MtNzsiQosiHok3NvAV4e4B
	 C/txpA4N60gEjS6p7RZNCayT7KrTeKKcrn8lTS9lYSDCMYBniFA8EiCy71trx56TlA
	 AdRaWWcnUn2+H3ff29+Iqv6th1F0mKZDGaD/P7/nFxILDMvs9Igx9b0fwLKktzg0Tp
	 Z7enyYNgEU7qA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV1bH8P1421472
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 09:37:17 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:37:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:37:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 09:37:17 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "sanjusabu@proton.me" <sanjusabu@proton.me>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtlwifi: btcoex: fix unreachable
 a2dp_bit_pool check
Thread-Topic: [PATCH rtw-next] wifi: rtlwifi: btcoex: fix unreachable
 a2dp_bit_pool check
Thread-Index: AQHdmHPG/AI3mSJ5dkyK7joyjWc0tLd2XNLw
Date: Thu, 31 Dec 2026 01:37:17 +0000
Message-ID: <977fce365ee7456d9e22f7cc3c8d6bd8@realtek.com>
References: <20261230-fix-btcoexist-conditions-v1-1-40d0bc1addc5@proton.me>
In-Reply-To: <20261230-fix-btcoexist-conditions-v1-1-40d0bc1addc5@proton.me>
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

U2FuanUgU2FidSB2aWEgQjQgUmVsYXkgPGRldm51bGwrc2FuanVzYWJ1LnByb3Rvbi5tZUBrZXJu
ZWwub3JnPiB3cm90ZToNCj4gRnJvbTogU2FuanUgU2FidSA8c2FuanVzYWJ1QHByb3Rvbi5tZT4N
Cj4gDQo+IEluIGhhbGJ0Yzg3MjNiMWFudF9wc190ZG1hKCksIGEyZHBfYml0X3Bvb2wgPj0gMzUg
aXMgdGVzdGVkIGJlZm9yZQ0KPiA+PSA0NSwgc28gdGhlID49IDQ1IGJyYW5jaCBjYW4gbmV2ZXIg
YmUgdGFrZW4uIFRlc3QgdGhlIGhpZ2hlcg0KPiB0aHJlc2hvbGQgZmlyc3QsIHNvIHRoYXQgYSBi
aXQgcG9vbCBvZiA0NSBvciBtb3JlIHNldHMNCj4gd2lmaV9kdXJhdGlvbl9hZGp1c3QgdG8gLTE1
IGluc3RlYWQgb2YgLTEwLg0KPiANCj4gQ29tcGlsZSB0ZXN0ZWQgb25seS4NCg0KU2luY2UgeW91
IGNoYW5nZSB0aGUgbG9naWMsIEkgbmVlZCBhIHRlc3Qgb24gcmVhbCBoYXJkd2FyZS4NCg0KQnkg
dGhlIHdheSwgdGhlIHZlbmRvciB1c2VzIHRoZSBzYW1lICh3cm9uZz8pIGxvZ2ljLiANCg0KcHct
Ym90OiByZWplY3QNCg0KDQo=
