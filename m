Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131153;
	b=hN9+Z+XEkiPyZIn9RWwJDSt1l44Y9CZBRXTPR4G4jfAPdMukLQ+SuIpKHvR/41EGu/kF
	 moqDvULvPcikYmehZu8RlladTRqxGpLVao7b3aGooUNKNut7+99INDaxoEZKCk6epN43/
	 WTlLaqCmU/djZGQv3gVCyJsdY/N5bkZaOv3DYzYX/TKmtVww/9XXwYvao3RV73+ief6q9
	 2XMB+d2Szk8uuTp8tWeoVPPZYxZjITOnf6/86xio9r2UUW157dhY8i2x9tbx4AZgx+L3+
	 8zdrqm8eCUZh0xCn9guRSMDtzM3EEE2BG9s7dbApqp8vv6bnx5b42S9RZmTa7v8KCqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131153;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fWGku5Ghepo1ZELgDKG2pGMDSZtsl+MOJy8ywvoKIQM=;
	b=zpyXcZhogXISHlxvFIb44/Jd513lSS5dY8ffHrg9wL2E+OBoDK3tyyPSmMLNQR+7NOL0
	 tOF7IdEndPFRLMosjUGkVO9QU5JH3R+EB6W3MxPCh5+yfxf8PtHMLtoSYmS7pwYURd6r8
	 qDjeLxyRXJokpzshr0j/uTZK2t+aIrDqG0PCWLCKwiX1iIMVIROxPfQPMp7E1QsRopWhK
	 2BiSyFblq/4ifaFO1BqQlAOehfSyYrA/yQm1vQyi++OYvwgsTGygXJxXQUofYcdqv00Jw
	 CSISLxlFhxSUzhPrOgPoAR8uiDSJrxeJJRNsp23BLbPgbutfMs4RPcIoV/GSN9MD/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rmWjlxEw;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F057606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F057606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rmWjlxEw
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD35RymC1920080, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797131127; bh=fWGku5Ghepo1ZELgDKG2pGMDSZtsl+MOJy8ywvoKIQM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=rmWjlxEwkV8KazlvRB9XIF7I27cmerrjT7AlrADG7MI4AMWm3dA+ChpgtKpR5komM
	 7JWFbCuZ3VRfIdEaFYqg3Gftu0et7ZytPRA6Idj4hgUPN11ADEC1Qp+tuYlHAFBmOt
	 PQiKS8rRPmCpjJqTFisNSF0olul0vXljEzLOG1VjGbkXp8ttCeus5Vx2ZHaLwpQqSc
	 BROjAXnEki/Kc/6F4a5A43o4IH2br3AK2zanA6CH4qwcG/dwn6b9/1A7EtDo9tCTRd
	 RGPsqYWGtkzaEsI2GipjNzQd/fM1Lj3DwoLdqbFp4wQuuNl9PGgBsd1r5oj6qjyiMo
	 zDEMvofM5vTqA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD35RymC1920080
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 11:05:27 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 11:05:28 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 11:05:28 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?utf-8?B?R2VvcmcgTcO8bGxlcg==?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v5 5/9] wifi: rtl8xxxu: set macid in TX
 descriptor for 8188e
Thread-Topic: [PATCH rtw-next v5 5/9] wifi: rtl8xxxu: set macid in TX
 descriptor for 8188e
Thread-Index: AQHdiME+73XMqcEdTEKz+rNucFtnKrdaTAJQ
Date: Sun, 13 Dec 2026 03:05:27 +0000
Message-ID: <4b6938d0952543759fa71fc304ad648c@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
 <20261210161214.3325378-6-mehmet.fide@gmail.com>
In-Reply-To: <20261210161214.3325378-6-mehmet.fide@gmail.com>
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
IE3DvGxsZXIgPGdlb3JnbXVlbGxlckBnbXgubmV0Pg0KPiANCj4gcnRsOHh4eHVfZmlsbF90eGRl
c2NfdjMoKSBkb2VzIG5vdCBzZXQgdGhlIG1hYyBpZCBpbiB0aGUgVFggZGVzY3JpcHRvciwNCj4g
c28gdGhlIGhhcmR3YXJlIHRyZWF0cyBhbGwgZnJhbWVzIGFzIHNlbnQgdG8gbWFjIGlkIDAuIFRo
ZSB2ZW5kb3IgZHJpdmVyDQo+IHNldHMgaXQgaW4gdHhkdzEuDQo+IA0KPiBTZXQgaXQsIHNvIHRo
YXQgdGhlIFRYIHJlcG9ydCBhdHRyaWJ1dGVzIHRoZSBmcmFtZXMgdG8gdGhlIHJpZ2h0DQo+IHN0
YXRpb24gYW5kIHRoZSBwZXIgbWFjIGlkIHJhdGUgY29udHJvbCB3b3JrcyBpbiBBUCBtb2RlLg0K
PiANCj4gU2lnbmVkLW9mZi1ieTogR2VvcmcgTcO8bGxlciA8Z2VvcmdtdWVsbGVyQGdteC5uZXQ+
DQo+IFttZWhtZXQ6IG5vIHJhX2luZm8gZmFsbGJhY2ssIHJhX2luZm8gY29tZXMgZnJvbSB0aGUg
c3RhdGlvbiBvZiB0aGUNCj4gIGZyYW1lIG5vdyAoUGluZy1LZSldDQo+IFNpZ25lZC1vZmYtYnk6
IE1laG1ldCBGaWRlIDxtZWhtZXQuZmlkZUBzY3JlZW5pbmdlYWdsZS5jb20+DQoNClJldmlld2Vk
LWJ5OiBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4NCg0KDQo=
