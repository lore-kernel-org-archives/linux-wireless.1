Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091550;
	b=NUrSj2dZ7MwDnhlZWcFb5sYAMw4+A8DaPwND8mJF+vIKMJ1Joq0uyuhDZ5Y8g0FCHSxx
	 /6KO89JeSdE6V6hD6ABvKCobL1Jk/Utj7DJz1DrdT5fHG0W8/ySZCEHxKkKdWEARJ6ya9
	 5ZUUNJvkjWlIKB18jNzDNG4+E7Fd2WIKd5D6iSG9VdwDf/OwNIScv9+zfyqMjZ5MPMDDk
	 9Wf8roR4860+ppal6Pe5++8DMd8aBuPy8idT9n20zFZjgN1p5z2Jp7+p14kt8S3XlJVlk
	 UOqW2OGlU3cWTV0qsL7fqkQaT0rdTl62kywQemW7J+F9n+NL1rrFwQkS1PgsIzKG4Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091550;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=UbhrKrOb8HdxdEvJQCHIQfcG3RcWy6jxcsIFpLajZLE=;
	b=ZSlfrQtV017qCyn6ok63zoFxIIErJCVA0goE/h+MEOh0SiNz5R/AkmZLMFi+LfUhphBi
	 na4ccOvp0FmORpChZKMk8gkn2GXbCvJTTwq/f8hZYElS2mwypFt4ChfWP2ujAyWJZU1Sx
	 DO5ICdgh+M9eLKP3rWFvTtSxMEaywTB+izhu/W7Spa932c0aPsti6htp9qG2z+9lC1V/V
	 yYj+p+tkrxSxhdsCTNZrjtxNh6P9w2qLg660VZpIFpdeFyFdwa6vTRIJoK1fDRah1YNYO
	 RfklsIEDJs27PmX3aaJc8qh5kTLfXRrnKvPM6WTYZ0+TN9H6/ZOizXi/alJUP11V/Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=W2kZOdn4;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8308606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 02:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8308606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=W2kZOdn4
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B12J5rJ43848424, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796091545; bh=UbhrKrOb8HdxdEvJQCHIQfcG3RcWy6jxcsIFpLajZLE=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=W2kZOdn4ImOVaEuuYrm3Xj+fskISOwVuUU/TFCdOGC5a4yu2SW1nqG4rxpseB11Gc
	 3FkwilXSETJnIn2uuI7XjSKBfpfgsXXD/g4RMGxlg/Pc0WaTo0jvgqruyxZRli9nDY
	 asPgUe8ueBHMPyYkuVWchH0ScFCzLRHBAsTKQfEDmD1Q3/1gdDotD8LNUOcbuV9bHU
	 tSOiLFBqZm1rFCYH0lk8Bde6Ppis8WG4RxaBAyEwA68rZAzS6gFninEZErWreIMz5o
	 89Gn7nr9+hFvxILyIdvQ9Er/aRfmkAgnp1snWLNHgkbZl0WNG8cgGDUMOjaDFE0R/P
	 bqsznZPx4DkZQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B12J5rJ43848424
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 10:19:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:19:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:18:48 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 10:18:48 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?QW50b25pbyBNYXJ0w61uZXogUmFtw61yZXo=?=
	<antoniomartinezramirez@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtlwifi: rtl8192ce: report no signal for
 frames without PHY status
Thread-Topic: [PATCH rtw-next] wifi: rtlwifi: rtl8192ce: report no signal for
 frames without PHY status
Thread-Index: AQHdgK84benJThMKKk6NxmjpjYG8X7dGFK0AgAFeJYA=
Date: Tue, 1 Dec 2026 02:18:48 +0000
Message-ID: <8a514d73680f48e985b727e5f5f3fa0a@realtek.com>
References: <20261130094232.8734-1-antoniomartinezramirez@gmail.com>
 <CAMy3UiF+-nh7ahgdoQsVyP=iFhzZhsTdgQSRAW6pu3uRAnLUAw@mail.gmail.com>
In-Reply-To: <CAMy3UiF+-nh7ahgdoQsVyP=iFhzZhsTdgQSRAW6pu3uRAnLUAw@mail.gmail.com>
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

QW50b25pbyBNYXJ0w61uZXogUmFtw61yZXogPGFudG9uaW9tYXJ0aW5lenJhbWlyZXpAZ21haWwu
Y29tPiB3cm90ZToNCj4gSGkgUGluZy1LZSwNCj4gDQo+IEEgZm9sbG93LXVwIG9uIHRoZSBoYXJk
d2FyZSB0ZXN0aW5nLg0KPiANCj4gSSBoYXZlIG5vdyB0ZXN0ZWQgYSBsb2NhbGx5IGJ1aWx0IFJU
TDgxOTJDRSBtb2R1bGUgY29udGFpbmluZyB0aGUgc2FtZQ0KPiB0d28tbGluZSBjaGFuZ2Ugb24g
bXkgcGh5c2ljYWwgUlRMODE5MkNFIChQQ0kgMTBlYzo4MTc4KSwgcnVubmluZw0KPiBEZWJpYW4g
MTMgd2l0aCBrZXJuZWwgNy4yLjItYW50b25pby4NCj4gDQo+IFVzaW5nIGFuIGVudHJ5IGtwcm9i
ZSBhbmQgYSBrcmV0cHJvYmUsIEkgY2FwdHVyZWQgdGhlIGZvbGxvd2luZyBtYXRjaGluZw0KPiBS
WCBkZXNjcmlwdG9yIHJlY29yZHM6DQo+IA0KPiAgICAgZW50cnk6ICBwaHlzdGF0dXM9MCwgcmVj
dnNpZ25hbHBvd2VyPTANCj4gICAgIHJldHVybjogcGh5c3RhdHVzPTAsIHJlY3ZzaWduYWxwb3dl
cj0wLCBzaWduYWw9KzEwIGRCbSwNCj4gICAgICAgICAgICAgUlhfRkxBR19OT19TSUdOQUxfVkFM
PTEsIHJldHVybiB2YWx1ZT10cnVlDQo+IA0KDQpUaGFua3MgZm9yIHRoZSBpbmZvLg0KDQpCeSB0
aGUgd2F5LCB5b3UgY2FuIHNoYXJlIHRoZXNlIGluZm9ybWF0aW9uIGFmdGVyICItLS0iIGRlbGlt
aXRlci4gDQoNCg0K
