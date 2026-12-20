Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734344;
	b=plSI/hVo28UJJB6Zpy52sMpOT92SksaR8PkqRm74uC4zPeC/2ygNQ/hw/EbYoAilnKuT
	 yCPPa2g8h0sMiiiBihJEQtLxwgyiYxmCkGqW5JbRhzXJ95TVMZoxv8HheLQYfmnV4N7uU
	 E7ZwCSVPO7Xs3ky1GStFMfY00q3sGad7mpCVNl9DjYoxTMLk6CQjUn7NS0nfCz2Z7P979
	 MawQu4BksIfP6dSIAr2KbuPWohu2+vX/9TiHVr+W6quIzgALLD6Xc0dVsBozwucHHPvnT
	 vyveELqkWZySGGTugL7MBa54+7ENx+fYwWghKSjV7eje1FwRwNhO74pP9Sk6jXN6I4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734344;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=UXk9R3uxcid94iOZfS6XUyMTZMuJzWjSpbcJlIByf2A=;
	b=jaondb9QOG+1GoaB9VmY0LZz+5h80CWfAi3KTfu3PWK3qDfKpYWe6IThW4suz6p03Dpp
	 vbsfRUP4gWq7kEQcqkxatiwzTduPUBMcKaG3IEjMIoK+6DYQi/N7XDxJm/wmrD6+/yvvV
	 jfzokT7k3jQ/e9UuHz8HrK4No60+bciqASDJJ4wjRn3OAITsabCNZr7CQ9EmP0/6V7lgT
	 ILR2IZCLye2nZwgg8uyN0C02X3V/uaqeA2JGuYBMejVeqve86repbn55q5fCqOFbw2PIh
	 EJJ6iItXBrIHKP1OXfpbWG2Vg6zz8gSGH7e5EyvnGfP1RBbkRVnbsx8LTrfgLJO/RRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=HIKdDpXX;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE7460A260D
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 02:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE7460A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=HIKdDpXX
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BK2cjjtF3756395, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797734325; bh=UXk9R3uxcid94iOZfS6XUyMTZMuJzWjSpbcJlIByf2A=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=HIKdDpXXWM1HwAOLwS1FQEzR/7LdBfXbmbKKboY/zDBdJW5BVlc81DAKaZuG9Ccja
	 b7yILaJo215xLIqTVU5Gtn85NjWy7K2Lvl+qYiJ7X7ZalPmjhGn7yghnmfzD0VQkOe
	 ke7F6nwpaXETKj1frjWBRJUREWNkGjcUGcOLheBoRlnPd+XvOnW4gpwQxgWHv2RQ2l
	 tyOYQkzDWtflWw/jZDnINoyCyeO3AGWOa3K4S0QdGwMf5T3QPcYlYDyBKC2dMHL+9j
	 /AEDNFlkrb7QXQ2j0/kEtGNkGqcQDMGOO3nXRBKFYCHIi6Yi5zmk8BxMy2AtAJJikO
	 6bQ+9kIDMP8Jw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BK2cjjtF3756395
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 20 Dec 2026 10:38:45 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 10:38:45 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 10:38:45 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 20 Dec 2026 10:38:45 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Luka Gejak <luka.gejak@linux.dev>, Seimon Williams <seimon@mobot.uk.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: splice C2H events queue to local to
 prevent racing
Thread-Topic: [PATCH rtw-next] wifi: rtw88: splice C2H events queue to local
 to prevent racing
Thread-Index: AQHdjwFdggKaU4JT3ke8xz75xaNfLbdi1qmAgAJhi0A=
Date: Sun, 20 Dec 2026 02:38:45 +0000
Message-ID: <c48e186b635e435bbe37eb900bf1499a@realtek.com>
References: <20261218-rtw88-c2h-race-v1-1-ca2ee9adf1f5@mobot.uk.com>
 <AC4F94ED-6A8F-468D-BA39-AF278FA4E279@linux.dev>
In-Reply-To: <AC4F94ED-6A8F-468D-BA39-AF278FA4E279@linux.dev>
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

THVrYSBHZWphayA8bHVrYS5nZWpha0BsaW51eC5kZXY+IHdyb3RlOg0KPiBIaSBTZWltb24sDQo+
IA0KPiBPbiBEZWNlbWJlciAxOCwgMjAyNiA0OjA2OjExIFBNIEdNVCswMTowMCwgU2VpbW9uIFdp
bGxpYW1zDQo+IDxzZWltb25AbW9ib3QudWsuY29tPiB3cm90ZToNCj4gDQo+IFsuLi5dDQo+IA0K
PiA+U3BsaWNlIHRoZSBxdWV1ZSB0byBhIGxvY2FsIGxpc3QgdW5kZXIgaXRzIGxvY2ssIHRoZW4g
d2FsayB0aGF0LCBhcw0KPiA+Y29tbWl0IGI0N2Q3NDgxMTBmZCAoIndpZmk6IHJ0dzg5OiBzcGxp
Y2UgQzJIIGV2ZW50cyBxdWV1ZSB0byBsb2NhbCB0bw0KPiA+cHJldmVudCByYWNpbmciKSBkb2Vz
IGZvciBydHc4OS4NCj4gPg0KPiANCj4gVGhpcyBwYXRjaCBzaG91bGQgaGF2ZToNCj4gDQo+IEZp
eGVzOiBlMzAzNzQ4NWM2OGUgKCJydHc4ODogbmV3IFJlYWx0ZWsgODAyLjExYWMgZHJpdmVyIikN
Cj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4gDQo+IGFzIHdlbGwuIFBpbmctS2Ugd291
bGQgeW91IG1pbmQgYWRkaW5nIHRoZW0gd2hlbiBhcHBseWluZywgaWYgeW91IGFyZSBvaw0KPiB3
aXRoIHRoZSByZXN0IG9mIHRoZSBwYXRjaD8NCg0KWWVzLiBJIGNhbiBkbyBpdCwgYW5kIHBhdGNo
IGlzIGdvb2QgdG8gbWU6DQoNCkFja2VkLWJ5OiBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVr
LmNvbT4NCg0KDQo=
