Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017409;
	b=U/C9aMFclcQDrChutoym+HWB5xvv3ZrhcWVWtmWqTTtaNFq3a4AsEFS5dmL1iJ6XGMGw
	 eaFzF4hvplw+wMtBOYxazHloWUZgQj8Q+Ny6pVs2veKfYTXR793/+5t7DwAggKoisZSk1
	 SCj8iKycRSZ0XVtctXMaZIbzRuHe4feEZb8EKh3GRUtm0NzojYJnvJFKMK1cD/lmw6RrU
	 HElISLZU16PEQ0hAtbNwDBvlZEReZunJfm17jINpB6SWLnUBHQbzjkNMWh7V+DKhI5O1g
	 efkejPeLNebUlIP6XTNf5LmiJfcMKXJH1xAt/C867wwGeysWt+WrAdcXC4Tp0qDdpTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017409;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3o/Nt9mGt8J6jH4c7sAeak8gC2soOWySlgGuvjd0LoU=;
	b=5bMkyZP4ZPsUZ61Sa/JFPlkxjaGi+a8x2kBJ+oSgDtMSnTzDx0qGqsZNdeurD/0R/xqA
	 XPTxZLVvmmj0LR3sw4WYRb3e6IkSkK5jjWCj4WdaIl0gCUJjpf03Ycq7Lh3R6123pBynz
	 B95TT4GDvy315/h1ODlrw6D8W0ASlQEeCwVM8NMfrKw+9KGhb8DjOUMmg2Z3V2WT65B01
	 +W9nL6IqIDouZeVsuQr2mNJX2RjfVC4zOKfTWfKIKCzg0St5GiVyERyezOhzb3HjCTOiT
	 36xNRJ0ZIOYUayKfepXWti8raR/mgfe92MmSOUHPvE3PVGSceu0Ygrbi03qq7VOk49A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=vRWWmizK;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88281606A325
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 05:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88281606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=vRWWmizK
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU5hL4a93092661, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796017401; bh=3o/Nt9mGt8J6jH4c7sAeak8gC2soOWySlgGuvjd0LoU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=vRWWmizKoxYH8LCYABmkYcsPpE8GloUAHNBwVYlCCdEoBVwBg5Gjddsj1FpkU8msT
	 Ox6U8gUlNmIkxD4m62FeaA+MeB8dXXBVn9WI/boO91XWp1gzL+JOgRsNPhz2X7R7VH
	 4G8nDrIOlIl800Ai6tT9K6ma2mQd1ygPEiWDfkkODQWd4TE2llSj/PLfbRRZLi5HG1
	 5QqYuUAMrdvAqksxONXKm6ybhfD5Kqysyfvx+/+CLi1EL2FGIP/9E++cikjO4eCS89
	 JRubexid9Gt4CarKaoz5EhWvXE1PNbtpFbme5bGhPHaaG7uxXemZupW5t8BWqkbw+U
	 FkEPsFZSk5gwg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU5hL4a93092661
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 13:43:21 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 13:43:21 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 13:43:21 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alex Novak <neur-alx@agentmail.to>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [RFC/INFO] Hardware quirks of SmartChip S9082C / S9082xs SDIO
 Wi-Fi clone (02E7:9082)
Thread-Topic: [RFC/INFO] Hardware quirks of SmartChip S9082C / S9082xs SDIO
 Wi-Fi clone (02E7:9082)
Thread-Index: AQHdgEpedRRMRv7cJEG+IEjv+d3l8LdGGLXw
Date: Mon, 30 Nov 2026 05:43:21 +0000
Message-ID: <bf2f943e22d64d2788c6aa06448b947f@realtek.com>
References: <010001a22940500d-2e86b513-d1aa-425d-b998-335e6b61665d-000000@email.amazonses.com>
In-Reply-To: <010001a22940500d-2e86b513-d1aa-425d-b998-335e6b61665d-000000@email.amazonses.com>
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

QWxleCBOb3ZhayA8bmV1ci1hbHhAYWdlbnRtYWlsLnRvPiB3cm90ZToNCj4gSGkgUGluZy1LZSwg
aGkgbGludXgtd2lyZWxlc3MsDQo+IA0KPiBJJ20gd3JpdGluZyB0byBzaGFyZSBoYXJkd2FyZSBh
bmFseXNpcyBhbmQgcmVnaXN0ZXIgcXVpcmsgZGV0YWlscyBmb3IgdGhlIFNtYXJ0Q2hpcCBTOTA4
MkMgLyBTOTA4MnhzDQo+IFNESU8gV2ktRmkgY2hpcCAoU0RJTyBJRCAwMmU3OjkwODIpLCBhbiBS
VEw4MTg5RVMgY2xvbmUgY29tbW9ubHkgZm91bmQgaW4gYnVkZ2V0IEFtbG9naWMgUzkwNVcvUzkw
NVgNCj4gVFYgYm94ZXMgKFRYMyBNaW5pLCBYOTYgTWluaSwgZXRjLikuDQo+IA0KPiBXaGlsZSBi
YXNlZCBvbiB0aGUgUlRMODE4OUVTIGFyY2hpdGVjdHVyZSwgdGhlIHNpbGljb24gaGFzIHR3byBj
cml0aWNhbCBkaWZmZXJlbmNlcyB0aGF0IGNhdXNlDQo+IGFzc29jaWF0aW9uIGZhaWx1cmUgaWYg
ZHJpdmVuIGJ5IHVubW9kaWZpZWQgUlRMODE4OSBsb2dpYzoNCj4gDQo+IDEuIFJGIFN5bnRoZXNp
emVyIEZyZXF1ZW5jeSBPZmZzZXQ6DQo+IER1cmluZyBiYXNlYmFuZCBpbml0aWFsaXphdGlvbiwg
cmVnaXN0ZXIgMHg0MDI2IG11c3QgYmUgcHJvZ3JhbW1lZCB0byAweGFjODIuIFdpdGhvdXQgdGhp
cyB3cml0ZSwgdGhlDQo+IFBMTCBmcmVxdWVuY3kgc3ludGhlc2l6ZXIgb3BlcmF0ZXMgd2l0aCBh
ICsyNSBNSHogb2Zmc2V0LCByZXN1bHRpbmcgaW4gYXV0aGVudGljYXRpb24gdGltZW91dHMgd2l0
aA0KPiBzdGFuZGFyZCAyLjQgR0h6IDgwMi4xMWIvZy9uIGFjY2VzcyBwb2ludHMuDQo+IA0KPiAy
LiBPVFAgRUZVU0UgTGF5b3V0Og0KPiBUaGUgaW50ZXJuYWwgT1RQIEVGVVNFIGNvbnRlbnQgb24g
UzkwODJDIGlzIGludmVydGVkIChiaXR3aXNlIE5PVCAvIDFzLWNvbXBsZW1lbnQpIGNvbXBhcmVk
IHRvIHN0YW5kYXJkDQo+IFJlYWx0ZWsgRUZVU0UgbWFwcy4NCj4gDQo+IEkgaGF2ZSB2ZXJpZmll
ZCB0aGVzZSBxdWlya3MgaW4gYW4gb3V0LW9mLXRyZWUgZHJpdmVyIG9uIExpbnV4IDYueA0KPiAo
aHR0cHM6Ly9naXRodWIuY29tL05ldXItYWx4L3M5MDgyYy1saW51eC1kcml2ZXIpLiBEb2N1bWVu
dGluZyB0aGlzIGhlcmUgaW4gY2FzZSBydHc4OCBvciBtYWM4MDIxMQ0KPiBldmVyIGFkZHMgU0RJ
TyBzdXBwb3J0IGZvciA4MTg5LzgxODggc2VyaWVzIGNoaXBzIGFuZCBuZWVkcyB0byByZWNvZ25p
emUgdGhlIDAyZTc6OTA4MiBkZXZpY2UgSUQuDQoNClRoYW5rcyBmb3IgdGhlIHJlY29yZC4gQ3Vy
cmVudGx5LCBvbmx5IHJ0dzg4IGNhbiBzdXBwb3J0IFNESU8gaW50ZXJmYWNlLg0KV2VsY29tZSB0
byByZXdyaXRlIHZlbmRvciBkcmllciBpbnRvIHVwc3RyZWFtLiA6KQ0KDQoNCg==
