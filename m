Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524208;
	b=ZGr6T9njqMWm7YADcGKfUgssZLEn+MtjEtfRVavJFv7SmIZ9ANwvjRwX0o5ImQ0AQkzW
	 Dbxh3wRmkEWMZpRSoZ4wwFGWM/5JtZacMGoILxqqOucAuljBQJ2AlktgM5RqhraTsXTYq
	 WBRe167WABxNTQOcVgknDf6lBOdopxRuNL4hoISb4o/VNKtrwmyoX2uCPquGPQfiQ9Okb
	 tBRo4dE0HU+68p54gnUOdQZkOILNy2vm2mVp0Bo/WCYA//KUoZgEN0+nJzKi0nWzDIVLE
	 o7YzsWHeUVb/Tnm1d1oZoRxrXL1SKoZLUdqswdBSQWA5En6i23Zr8nbbRt8kwpKe6EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524208;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ldvHk+aUVimtKmw7rjU1sn/SB8et0RF6WfxU1x+nlsE=;
	b=msGhBOnH3tmwbKRBbNxQXPsRdoY9r4xNmOpRRxOCfWJC2FFVo4XkidYuGHLJPwCX/lWe
	 7R4/l7ml1QYTigaA1053Vqxw6niuatTnT5NDrl/0wjXS86PGFuQqdFF0G0jcIO4mnRZRv
	 yBfwF/RA6oM5EinCRo/kRqUJg7DeutTD40JYdmZfOwwYhaIb0Z/KUTEL2bQhk5XE63z0Q
	 1JFX/5enGfkZXzUCKWAdhiGpxeWW4KDgRbtNx2m05pEEED6PZHiYGWNR6SWBSj/TR/98I
	 UG2YbY6Bu7wdOZ4n5D3dVql0yFSkpKJmmfAcrJBKC5WdOxa6hpd6tjkca3vXKrSKc/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=oQyJPNA7;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A014606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 02:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A014606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=oQyJPNA7
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B62U4B504042747, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796524204; bh=ldvHk+aUVimtKmw7rjU1sn/SB8et0RF6WfxU1x+nlsE=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=oQyJPNA71E8SyE7pj1i0fIabwWdr+IREjJtFUPUafeoyPUFMlRtdu8nNnr3TnZZau
	 wGv+ckGOb+pg3WW95aYI6tMNbBYmGD2UHYdX1qDfogjaO7B9ErDAe/xehKUQrZXtYk
	 rtmyOl/meOc334RUYgAj0jHUgdwIANrLmzMIZ+NnWvBbrnLESNJ+Guv4Uw8Yxjm9YS
	 q2a3jURZSDng6Zm4vJUzS9hUqU/jZKBMdn/qpCxjyCUxMc8oNdvMx6xB31YGt1qsWu
	 2sTw3dVGspS/3MWHuvnm6FWhi9w8X4YNVRK5b3HaEf2KJ7GPCGPAtif3+faQWUb+Yx
	 L0S+Mb4AscFIQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B62U4B504042747
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 10:30:04 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 10:30:04 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 10:30:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Sun, 6 Dec 2026 10:30:03 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: Iterate stas non-atomically in
 rtw_wow_fw_media_status()
Thread-Topic: [PATCH rtw-next] wifi: rtw88: Iterate stas non-atomically in
 rtw_wow_fw_media_status()
Thread-Index: AQHdhDtEotK6ltPtik23+X5tRduRtrdPStaw
Date: Sun, 6 Dec 2026 02:30:03 +0000
Message-ID: <07a4745f521e4b68a6b9576966449f6c@realtek.com>
References: <7c0b56be-d941-4fc8-b1c5-999d0c254d6e@gmail.com>
In-Reply-To: <7c0b56be-d941-4fc8-b1c5-999d0c254d6e@gmail.com>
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

Qml0dGVyYmx1ZSBTbWl0aCA8cnRsODgyMWNlcmZlMkBnbWFpbC5jb20+IHdyb3RlOg0KPiBydHdf
d293X2Z3X21lZGlhX3N0YXR1cygpIGNhbGxzIGllZWU4MDIxMV9pdGVyYXRlX3N0YXRpb25zX2F0
b21pYygpIHdpdGgNCj4gYW4gaXRlcmF0b3Igd2hpY2ggYWNjZXNzZXMgaGFyZHdhcmUgcmVnaXN0
ZXJzLiBUaGlzIGRvZXNuJ3Qgd29yaw0KPiAoIlZvbHVudGFyeSBjb250ZXh0IHN3aXRjaCB3aXRo
aW4gUkNVIHJlYWQtc2lkZSBjcml0aWNhbCBzZWN0aW9uISIpIGZvcg0KPiBVU0IgYW5kIFNESU8g
YmVjYXVzZSByZWdpc3RlciBhY2Nlc3NlcyBjYW4gc2xlZXAuDQo+IA0KPiBVc2UgdGhlIG5vbi1h
dG9taWMgcnR3X2l0ZXJhdGVfc3RhcygpIHdyYXBwZXIgaW5zdGVhZC4gSXQgbmVlZHMNCj4gcnR3
ZGV2LT5tdXRleCB0byBiZSBoZWxkLCB3aGljaCBydHdfb3BzX3N1c3BlbmQoKSBhbmQgcnR3X29w
c19yZXN1bWUoKQ0KPiBib3RoIGRvLg0KPiANCj4gSXQgbXVzdCBoYXZlIGJlZW4gZm9yZ290dGVu
IGZyb20gNzhkNWJmOTI1ZjMwICgid2lmaTogcnR3ODg6IGl0ZXJhdGUNCj4gb3ZlciB2aWYvc3Rh
IGxpc3Qgbm9uLWF0b21pY2FsbHkiKSBiZWNhdXNlIG5vIG9uZSB0ZXN0ZWQgV293bGFuIHdpdGgN
Cj4gVVNCIGRldmljZXMuDQo+IA0KPiBGaXhlczogNzhkNWJmOTI1ZjMwICgid2lmaTogcnR3ODg6
IGl0ZXJhdGUgb3ZlciB2aWYvc3RhIGxpc3Qgbm9uLWF0b21pY2FsbHkiKQ0KPiBDYzogc3RhYmxl
QHZnZXIua2VybmVsLm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBCaXR0ZXJibHVlIFNtaXRoIDxydGw4
ODIxY2VyZmUyQGdtYWlsLmNvbT4NCg0KQWNrZWQtYnk6IFBpbmctS2UgU2hpaCA8cGtzaGloQHJl
YWx0ZWsuY29tPg0KDQoNCg==
