Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595220;
	b=Is3/SRE9WIe0+QlndLFhZiz93cu4bn5Stw3oR5UMMD0YrLBE6aa8gb5nQVmvvIq+db7b
	 QLgw0XPMyvLK7kFdn8rElRYEtFcQadLs0VU4LQI9JSW5z1W1Show99yVP9uXZGyFnrn7P
	 cGxpgvMreWI9UKuxLgLk0FUrngWhFhpxdbBDXpIFs6cyZARJdQjhYhCyBIe/tTLrFkpSX
	 vcWtdnaAUVC2mYnRAbSzHcM7fHGrsC/VGm/piNie/WyAG/nNwR5piUzXxZ5YVoQHVzK39
	 WDaqyoWJ2dH7eBB8mxWQD2+51kn2bVtxJf6WnZO3cUL5mhjPFckPpgOVAUmKiv5qwvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595220;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=MowNC8cVn1mbXIqbWfWB1n/UaUj6udRR37YMv8dN7nI=;
	b=W5LXgAETYI5RIPDMbrgBma1VX2GEETr03+Q0/0Pch5pxW2AmLiG0nlJw2c4AT9+wV+v8
	 0IMMP683JPDnrJGTpvPMcB3Lb9W/zL3zNMV13AL8MOyBDi/QZvV8rIzSqk5TNeeGWBTTS
	 6BCOUmbv01s4tYVY+aT5rwQqw4Dq25aaCRNZVM63WLt+04z9d34ckD7ekJNhtUfiRYYRL
	 cU5hFuhc8KoQ5cMpkLFR9Ae+4KMOtGmPh6r6tQmXmE+oKVBtHckP+N9Xz/l201dbmp9j8
	 Zuqe7gtl7AbYMI0kIUg5acrTwlW5Ez9R9BdeNS8unyr+/On7OqAqC2IYmKNdvs1txrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JNRJtMAO;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6127606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 01:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6127606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JNRJtMAO
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU1knjuF3768196, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798595209; bh=MowNC8cVn1mbXIqbWfWB1n/UaUj6udRR37YMv8dN7nI=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=JNRJtMAOz20eLAnZ3gzG1FnUmdhwiiSbC5RlfGC0gqTRjLUsvp8WAio5t/6pqSuID
	 VyKnY96vXVGAPhg3t8z7b6FA6sjRt9OPlZq5+ZE++28v2VeVH1PBMp+SFMKEKFSJYA
	 qpCD4gFKZuJB5wOnuHSgW6ctaoIc9mCLs2aLdeHF6PlhGx1rsXfl45Dq5vHEhan4zd
	 slDovabiQvh4nab7CEx32RxcuNcUVHuAuwhRnKSPOB6WfeL0Zj09y6+RHmyP2o6kIj
	 /G7I6G9G7L/Jt+erftD3WIJrA+Pjjh/h38cGRd0nR9BFnTII5RTK7wyMHXddqg98YY
	 AmdAFGITNDilQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU1knjuF3768196
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 09:46:49 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 09:46:49 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 09:46:48 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 30 Dec 2026 09:46:48 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: pci: Disable ASPM for ASUS VivoBook
 15 X540UAR
Thread-Topic: [PATCH rtw-next] wifi: rtw88: pci: Disable ASPM for ASUS
 VivoBook 15 X540UAR
Thread-Index: AQHdl9krhEOZvIEyJUelamr4NlEDbbd0zwSA
Date: Wed, 30 Dec 2026 01:46:48 +0000
Message-ID: <5dd4b0aeea334c7e817cd3f133b1daa1@realtek.com>
References: <d832464c-e80a-4b68-9f41-fb60242c7a93@gmail.com>
In-Reply-To: <d832464c-e80a-4b68-9f41-fb60242c7a93@gmail.com>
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

Qml0dGVyYmx1ZSBTbWl0aCA8cnRsODgyMWNlcmZlMkBnbWFpbC5jb20+IHdyb3RlOg0KPiBBIHVz
ZXIgcmVwb3J0cyBlcnJvcnMgd2hpY2ggZ28gYXdheSB3aGVuIEFTUE0gaXMgZGlzYWJsZWQ6DQo+
IA0KPiBbIDE0LjQ4OTI4NF0gcnR3ODhfODgyMWNlIDAwMDA6MDI6MDAuMDogUENJZSBCdXMgRXJy
b3I6IHNldmVyaXR5PUNvcnJlY3RhYmxlDQo+IFsgMTQuNDg5Mjg2XSBydHc4OF84ODIxY2UgMDAw
MDowMjowMC4wOiBkZXZpY2UgWzEwZWM6YzgyMV0gZXJyb3Igc3RhdHVzL21hc2s9MDAwMDAwMDEv
MDAwMGMwMDANCj4gWyAxNC40ODkyOTBdIHJ0dzg4Xzg4MjFjZSAwMDAwOjAyOjAwLjA6IFsgMF0g
UnhFcnIgfCBSZWNlaXZlciB8IFBoeXNpY2FsIExheWVyDQoNCk5vIHRpbWVzdGFtcCBpbiBjb21t
aXQgbWVzc2FnZS4gDQoNClJlc2VuZCBvciBJIGVkaXQgY29tbWl0IG1lc3NhZ2UgZHVyaW5nIGNv
bW1pdHRpbmcuIEVpdGhlciB3YXkgaXMgb2sgdG8gbWUuDQoNCj4gDQo+IGFuZA0KPiANCj4gWyAg
IDU5LjE5NDExN10gZmlybXdhcmUgZmFpbGVkIHRvIGFjayBkcml2ZXIgZm9yIGxlYXZpbmcgRGVl
cCBQb3dlciBtb2RlDQo+IC4uLg0KPiBbICAgNTkuMTk1MjA4XSBydHc4OF84ODIxY2UgMDAwMDow
MjowMC4wOiBmYWlsZWQgdG8gcmVhZCBBU1BNLCByZXQ9LTUNCj4gWyAgIDU5LjE5ODM5Nl0gcnR3
ODhfODgyMWNlIDAwMDA6MDI6MDAuMDogZmFpbGVkIHRvIHNlbmQgaDJjIGNvbW1hbmQNCj4gWyAg
IDU5LjMwNjE4Ml0gcnR3ODhfODgyMWNlIDAwMDA6MDI6MDAuMDogZmlybXdhcmUgZmFpbGVkIHRv
IGxlYXZlIGxwcyBzdGF0ZQ0KPiBbICAgNTkuMzA5NDA1XSBydHc4OF84ODIxY2UgMDAwMDowMjow
MC4wOiBmYWlsZWQgdG8gc2VuZCBoMmMgY29tbWFuZA0KPiBbICAgNTkuOTEyMDYwXSBydHc4OF84
ODIxY2UgMDAwMDowMjowMC4wOiBmYWlsZWQgdG8gc2VuZCBoMmMgY29tbWFuZA0KPiBbICAgNTku
OTE1MjY1XSBydHc4OF84ODIxY2UgMDAwMDowMjowMC4wOiBmYWlsZWQgdG8gc2VuZCBoMmMgY29t
bWFuZA0KPiBbICAgNTkuOTE4NDYxXSBydHc4OF84ODIxY2UgMDAwMDowMjowMC4wOiBmYWlsZWQg
dG8gc2VuZCBoMmMgY29tbWFuZA0KPiANCj4gQWRkIGEgcXVpcmsgdG8gZGlzYWJsZSBBU1BNIGZv
ciB0aGlzIGxhcHRvcC4NCj4gDQo+IExpbms6IGh0dHBzOi8vZ2l0aHViLmNvbS9sd2Zpbmdlci9y
dHc4OC9pc3N1ZXMvNDcxDQo+IFNpZ25lZC1vZmYtYnk6IEJpdHRlcmJsdWUgU21pdGggPHJ0bDg4
MjFjZXJmZTJAZ21haWwuY29tPg0KDQpBY2tlZC1ieTogUGluZy1LZSBTaGloIDxwa3NoaWhAcmVh
bHRlay5jb20+DQoNCg0K
