Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131113;
	b=e0p4+8v0o3jCxei1LxXwcAJXgtpyTPhqbkXzPnLKVpyt2XviaLvUnDt010sV2vS2snz+
	 lxyuEOpbOIhr4UeKcQdkQ4kfiAf7zKI1a1T8i3BJ87WXpGSndEyoqqVkiuX45vqpomqLq
	 Uk3OPJowU9gjLKUQlGkLbF8RrHb4+dIW4p8PLAuonUQHHYqbcrLpoxdczOYlnQCjzblAc
	 u6wJY8Xdg90obTJjvAXPQqGKuBqnQzcepz04BJYG7AcF1X8QopCF7FbSzI+rWxgXP2Dat
	 ZSjmfwx1Tm7MZBQCBDuFaEw1RdJem4vcH0wG1nKeDaxXlqpZyRlXUVll4QNaBV1DB4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131113;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OtgHpRWfVRlHK2GlZCuLGzzRrWqXfEDtf76d1mLsQVQ=;
	b=rzssfURZvhVn8sjvhLCJemeMtL3jWLFGwMWIcJgF7QNnlJQGqLY4TEXQLJ+FqWJMYmUx
	 RBdf4tPfeRhtFRIxY6/55GKlYESPccrTSEaK36dqFFPQDwEipOPj4jW191SYgJ/o16c04
	 Pb/cZQi8GS8P76Ib0puxu2qzpE1hF0GmJSoTPnHSaLEILrgE43rVteghoPlrb+GgVycnh
	 TFryxR96Te4W5xPjbVDD0pk6kJ37OuWM7OkvABF/MBGuoTpg/6JsPvWoHBX1QPFIakqLF
	 U6wdNMaX9IGk8JUhv1ASQRMod8q+IULoiv/rreSb5sp/49SZppfqPF1jyPehvKaBbew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ahynfuBF;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA345606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA345606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ahynfuBF
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD34inJ61919965, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797131084; bh=OtgHpRWfVRlHK2GlZCuLGzzRrWqXfEDtf76d1mLsQVQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=ahynfuBFcPD9H9axHquWBkqDyTP87zLge9BPSNdgVYI0THmrfjtkZjOrmit+uTm9u
	 TUgPqQUrqKx019hm8oYj0QSO6mQyi1wGEV9vAAU6XzLoPC3BawOkSI+6ZwmhynAFAn
	 Cf5SzcQLUdVHsYRr80bn0xgP8kGB4r1ClrOrlQ6Rqp7tYOKs4ExfE0+5i1e1hFsCBe
	 GkgucPhSovb2pvtkXbVwooUIk1IprmuDuZompoYAR19Ba18WWzHeKZUeIyw5NaAiar
	 31CXBlhwHqY5Iu3FrOzbXNQZViXSGr8lTZkAaL0Sz8o/iRQcXHeL10aQ8gf0q2UZ0R
	 XquV+R4KsAQPA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD34inJ61919965
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 11:04:44 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 11:04:44 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 11:04:44 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?utf-8?B?R2VvcmcgTcO8bGxlcg==?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v5 4/9] wifi: rtl8xxxu: update max report mac id
 on station add / remove for 8188e chips
Thread-Topic: [PATCH rtw-next v5 4/9] wifi: rtl8xxxu: update max report mac id
 on station add / remove for 8188e chips
Thread-Index: AQHdiME+/sYq6QfTk0afudzFIoOgs7daS7OQ
Date: Sun, 13 Dec 2026 03:04:44 +0000
Message-ID: <a84ee783611846dba22d536a96414ed6@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
 <20261210161214.3325378-5-mehmet.fide@gmail.com>
In-Reply-To: <20261210161214.3325378-5-mehmet.fide@gmail.com>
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

TWVobWV0IEZpZGUgPG1laG1ldC5maWRlQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEZyb206IEdlb3Jn
IE3DvGxsZXIgPGdlb3JnbXVlbGxlckBnbXgubmV0Pg0KPiANCj4gVGhlIDgxODhlIG9ubHkgaW5j
bHVkZXMgdGhlIG1hYyBpZHMgYmVsb3cgdGhlIHZhbHVlIGluDQo+IFJFR19UWF9SRVBPUlRfQ1RS
TCArIDEgaW4gaXRzIHR5cGUgMiBUWCByZXBvcnQsIHdoaWNoIGlzIHVzZWQgZm9yIHRoZQ0KPiBz
b2Z0d2FyZSByYXRlIGNvbnRyb2wuIHJ0bDh4eHh1X2luaXRfZGV2aWNlKCkgc2V0cyBpdCB0byAy
LCB3aGljaCBvbmx5DQo+IGNvdmVycyB0aGUgbWFjIGlkcyB1c2VkIGluIHN0YXRpb24gbW9kZS4N
Cj4gDQo+IEluIEFQIG1vZGUsIGV2ZXJ5IGNvbm5lY3RlZCBzdGF0aW9uIGdldHMgaXRzIG93biBt
YWMgaWQuIFNldCB0aGUNCj4gcmVnaXN0ZXIgdG8gdGhlIGhpZ2hlc3QgYWNxdWlyZWQgbWFjIGlk
ICsgMSB3aGVuZXZlciBhIHN0YXRpb24gaXMgYWRkZWQNCj4gb3IgcmVtb3ZlZCwgc28gdGhlIFRY
IHJlcG9ydCBjb250YWlucyB0aGUgZW50cmllcyBvZiBhbGwgY29ubmVjdGVkDQo+IHN0YXRpb25z
Lg0KPiANCj4gU2lnbmVkLW9mZi1ieTogR2VvcmcgTcO8bGxlciA8Z2VvcmdtdWVsbGVyQGdteC5u
ZXQ+DQo+IFttZWhtZXQ6IHJ0bDh4eHh1X3VwZGF0ZV9tYXhfcmFfcmVwb3J0KCkgYW5kIG5vIG1h
YyBpZCByYW5nZSBjaGVjaywgYXMNCj4gIHJhX2luZm8gaXMgcGVyIHN0YXRpb24gbm93IChQaW5n
LUtlKV0NCg0KU2FtZSBxdWVzdGlvbiBhYm91dCB0aGlzLiANCg0KPiBTaWduZWQtb2ZmLWJ5OiBN
ZWhtZXQgRmlkZSA8bWVobWV0LmZpZGVAc2NyZWVuaW5nZWFnbGUuY29tPg0KDQpSZXZpZXdlZC1i
eTogUGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+DQoNCg==
