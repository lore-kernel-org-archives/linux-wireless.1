Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004736;
	b=AUOFTcevY3SY3ws0f7H75wZroisDFV4Z2meXDFtDP1CCFwP6gFmJbLwPvsbkNUok2f/i
	 qxL+53gCs4sUlfCAC86lS7u47JQEq3hQUk3LQbtcCY4LaUKq/ONVzIzuB8ApBMzfD9FYz
	 LpmApTmECS/uO52jy24il3hs1lNDhSpLtqu/4GBJ8PfvwMdIQG0NRvGGibaCoEr5oQ+IW
	 5cvpUw0ORBobHM+HpWHGBmy8ANMzLh7Q2HszHHXNCPshMs84yyv1PA08tDqpQzKcRHo9K
	 Y6/jdHXW/RDMDUyvWZoo7+IOuf7yQW07OdXmbNtygfxWwamTpkSgjwPRMhYJsKsouPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004736;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=M/+Y6kLHuOYonBdwT6DIcyt2L3b2YPAPgkmuZuEhHSU=;
	b=OZlrg0q9zHoQkoFqZ8HCoAeBuiRfXca0RkRhkOYlhPtiWwA0b2UOKSmss5mXiMbCaMAS
	 OWtwWLQ4xKYS5PVJ978bNHb+cLs6042h19cHqQg0lh6y+W4racopoGTJAaeg66a20VMM+
	 CZFcCrSonWB7rNKIIedBoUxmMc+VdkWfwZua4GWspTYabze5K05jr9l9bMdvtLmfLdDjW
	 JwZ7U0w4RQpM/vE47ffjOdG1fEpFAuWSQNU6VD7VSTkKsWzFmPSjAKx4ru7b3+ZlR/Zq6
	 eIUyu2K80xEO6HG83Py8hPc+FMuspNBXj4q7Nl+QcolOAl4klIhNYItphLCIcwNKiMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sruJAeF1;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B29606A331
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 02:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B29606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sruJAeF1
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU2BtLH22981606, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796004716; bh=M/+Y6kLHuOYonBdwT6DIcyt2L3b2YPAPgkmuZuEhHSU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=sruJAeF1MJLeyEfqDaevDDi7yhOJd744autTh6pMkJaOr/+P9A44T65IjBxtjyMeE
	 yjI2OwjSMYqjfiu5HfNON8hsP8mMPopC56/wmYqHUD2VWOS3MFzeuWDnSi41VCv31r
	 r/3Dm5eklS2fpHFri5FaBK/f57xMU/yU4gOvp9pAGQFj0VKDS5Lkf4ATk3Lzk325qb
	 J7BE1+dcyqiz/R7AJXQK9Pp7ln9ApprMWPw8b9Ka7tv2ckhL3xZGr6R/00IyLS2VFf
	 QOvyzYXhKQKBKL5hgE4/SsXAUZzBqIxUxuyvbO8XDoCLfK7FCt33cNuI3GNmaWnX/r
	 azLdRqEoIMAig==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU2BtLH22981606
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 10:11:55 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 10:11:55 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 10:11:55 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "niko3x@proton.me" <niko3x@proton.me>, Jes Sorensen
	<Jes.Sorensen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "Luka
 Gejak" <luka.gejak@linux.dev>
Subject: RE: [PATCH rtw-next 1/2] wifi: rtl8xxxu: limit max_rate_tries to what
 mac80211 can pass
Thread-Topic: [PATCH rtw-next 1/2] wifi: rtl8xxxu: limit max_rate_tries to
 what mac80211 can pass
Thread-Index: AQHdfqCZ14XvvM0Qj02JRX0sZGoNtLdF4v4A
Date: Mon, 30 Nov 2026 02:11:55 +0000
Message-ID: <919f452e60f8473ca84a31dfcbac340c@realtek.com>
References: <20261127-b4-rtl8xxxu-retry-v1-0-b263ab1e0d1b@proton.me>
 <20261127-b4-rtl8xxxu-retry-v1-1-b263ab1e0d1b@proton.me>
In-Reply-To: <20261127-b4-rtl8xxxu-retry-v1-1-b263ab1e0d1b@proton.me>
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

QWhtZXQgWmVyZW4gdmlhIEI0IFJlbGF5IDxkZXZudWxsK25pa28zeC5wcm90b24ubWVAa2VybmVs
Lm9yZz4gd3JvdGU6DQo+IEZyb206IEFobWV0IFplcmVuIDxuaWtvM3hAcHJvdG9uLm1lPg0KPiAN
Cj4gVGhlIHJldHJ5IGNvdW50IG9mIGEgcmF0ZSBpcyBhIDUtYml0IGZpZWxkIGluIG1hYzgwMjEx
LCBzbyBpdCBjYW5ub3QNCj4gaG9sZCB0aGUgNjQgdHJpZXMgc2V0IGFzIG1heF9yYXRlX3RyaWVz
LiBSYWRpb3RhcCByZXRyeSBjb3VudHMgYWJvdmUgMzANCj4gd3JhcCBhcm91bmQ6IDMxIHJldHJp
ZXMgZmFsbCBiYWNrIHRvIHRoZSBkZWZhdWx0IHJldHJ5IGxpbWl0IGFuZCA0MA0KPiByZXRyaWVz
IGJlY29tZSA4Lg0KPiANCj4gTGltaXQgbWF4X3JhdGVfdHJpZXMgYnkgSUVFRTgwMjExX01BWF9U
WF9SRVRSWSBhcyB3ZWxsLg0KPiANCj4gVGVzdGVkIG9uIFJUTDgxOTJDVSAoMGJkYTo4MTc4KSB3
aXRoIGluamVjdGVkIGZyYW1lcyB0byBhbiBhYnNlbnQNCj4gc3RhdGlvbiwgcmVhZGluZyB0aGUg
cmV0cnkgY291bnQgZnJvbSB0aGUgVFggcmVwb3J0OiAzMSBhbmQgNDANCj4gcmVxdWVzdGVkIHJl
dHJpZXMgYXJlIG5vdyBjYXBwZWQgYXQgMzAuDQo+IA0KPiBGaXhlczogYjJjY2I2YTA0NzYxICgi
d2lmaTogcnRsOHh4eHU6IGhvbm91ciB0aGUgcmV0cnkgY291bnQgb2YgaW5qZWN0ZWQgZnJhbWVz
IG9uIGdlbjEgY2hpcHMiKQ0KPiBTaWduZWQtb2ZmLWJ5OiBBaG1ldCBaZXJlbiA8bmlrbzN4QHBy
b3Rvbi5tZT4NCg0KUmV2aWV3ZWQtYnk6IFBpbmctS2UgU2hpaCA8cGtzaGloQHJlYWx0ZWsuY29t
Pg0KDQo=
