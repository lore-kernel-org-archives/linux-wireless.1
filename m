Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510539;
	b=zjSs7zJhwpxfNEiaIxifSJ9/3yErZoCokuAPlEA2bfc9SfMyqW1mGVKx+4ISK7yF9gYL
	 k+ICcjc1WxbXpugI/vfIVHUUUSAat/NdDicledVb4X0WyvjJimNTKMGvNCFfJNDQUi1fO
	 f2YEJP4mad/RkMPEDpsS536Bok4E3e7AW/uc6x0pXhKIUvB6rCAMat2+TiUpKZv1kQ4Vw
	 0inQSeF7wqEBisV543WQcK7ocrP+R2RaN/eD+8hh2xrFZXl5gcU1rWSgjtfzXNEMNOzoD
	 Jk2eknNES2FAEaE+niP/GKwtT6akETieMyNNGNcEwr6ieOBSVSeBUnJVU2nzdh6fniQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510539;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=sKpwy2GZcoirCeGv34b+XrTpptDbaJwXYZEr5BB12RQ=;
	b=a5SHsJrsqMPD5DOmDNOCuLg6++LYOpV32qk4zqx4rhlcWqxcxiU1U/NHEZSGowSsJse0
	 A/WQ6dScX8F+eQgQtSSEwHxcei+8oylm6IR8vUQJ184+2nxDjIifgGhp4LWc/ky51CnZF
	 vS4/kslXawwiOIjlx6WZQzAvlbMYj4AX3zOfKZlo5X6OKZzDqzCqfCehH/0AMCNPj5aaM
	 25jhZtPqW46PIU53E+DLcPt1U4nL3StBAwf1jg50BFq6ceXed0RQKY52HTncD2WF6+WRk
	 Ld+NuoetH7Yl6ed73OJl8GZzwM+w9+JBWNO1mhvm+4LQD2BCrcRP9d9GSsowF1pwvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=MCaqnVjS;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4665606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 02:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4665606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=MCaqnVjS
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT2FD5j82908384, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798510513; bh=sKpwy2GZcoirCeGv34b+XrTpptDbaJwXYZEr5BB12RQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=MCaqnVjSqG91osMYZcQOA1fWfRcjc1JYejxrS5Lm8QtLzdjYQiL0UpqkFL6sv3cSG
	 Az3rphkVyYBP7mtceVeeYX+4ICaMNreSj2rItwYY+pm7yWG3edXR4snFSai2ZIHUse
	 bnAhwcT82EM2Q0oU/rAVigyQT2I4ATlIhLQ5bnh7sILkI7kycboNma/AvZw25MBxt6
	 aKEEUeAxFdtFPCAwW6ebk3RS9ta7DhoQaYFmTnKwMRtogP88jI5Mu2WgVqGj3ZWxjU
	 NBkxmICgKhWIeHygVpx81Rj1RzI1NM/o778qaU5hiTuVLUDK9q6z8KuSU2HkkCjuIi
	 +HJS6de1OLN2w==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT2FD5j82908384
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 10:15:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:15:10 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 10:15:10 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?utf-8?B?R2VvcmcgTcO8bGxlcg==?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v6 4/9] wifi: rtl8xxxu: update max report mac id
 on station add / remove for 8188e chips
Thread-Topic: [PATCH rtw-next v6 4/9] wifi: rtl8xxxu: update max report mac id
 on station add / remove for 8188e chips
Thread-Index: AQHdjJOhhGLnh0NOQEKFb5F4Y9SX+rdzW54Q
Date: Tue, 29 Dec 2026 02:15:10 +0000
Message-ID: <96aa2fdb514d4ca1951a1895375a0b88@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-5-mehmet.fide@gmail.com>
In-Reply-To: <20261215125548.2635981-5-mehmet.fide@gmail.com>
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
ZXQ+DQo+IENvLWRldmVsb3BlZC1ieTogTWVobWV0IEZpZGUgPG1laG1ldC5maWRlQHNjcmVlbmlu
Z2VhZ2xlLmNvbT4NCj4gU2lnbmVkLW9mZi1ieTogTWVobWV0IEZpZGUgPG1laG1ldC5maWRlQHNj
cmVlbmluZ2VhZ2xlLmNvbT4NCg0KUmV2aWV3ZWQtYnk6IFBpbmctS2UgU2hpaCA8cGtzaGloQHJl
YWx0ZWsuY29tPg0KDQo=
