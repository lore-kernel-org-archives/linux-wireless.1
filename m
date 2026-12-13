Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129136;
	b=hM2saCAtKfWmU1mwql4Y2Xq3EsyTtZMcCtOl8d/cUfQeNUSCqjudMdOgVf9gsng9066f
	 uPgtpZFUvw7xMIe11IUlF9k11WjUdHRR6AB8kULzk0s4NllHwB0gwwqi9URxXF3WfQ6Tg
	 Z/+rc4y5OGAT4wXuTmuNsgqE3Io8cAr5aZt3cEpb/AIzgyYDw7LHPZgs82DGxtdWrIwlJ
	 DBOnISiXo1TZAZTDEOzr4R3LakP4E2W4Dmdp0D/TzNGsv5EH28nrvGcJU0d/QfBPviCiS
	 1KoLI6Ka3EPQFgQZnypyw/bPWZqW8a7zvJLhG8otrm6ZUust5yA2EICR9J8Fht7IBJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129136;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=e2UznQ2JfnFl701oJ+EF3SceR9ql1HsvwEXko5Z23qQ=;
	b=B5ffPhQB5T+Q3skSKKuQzTwc8YkKR835JofQTyvdvdL/KaZ5EhRsnZmPsdfdGtHo69yq
	 kYIravXqU9SP7v0EVtAIhBTCdVRN+10qR8yKmSy75oY9Imfg0MlvifY4Ssj8qTrtjjpVd
	 dS9va6eaat42K+qxD608j192TBEZML+/jNCsLe6E5PI3PD3bh0mAeF4MU/hgnbQC/envq
	 tIms1Lwck1cpsgDtVF8jBtp7HMuid9RM9XXWt2GSMzPfejgaLZbDocp20/3jOFgyHgjG6
	 TLp0bsN2HTAkqAMK+1GZ/QTJcr3z76XN6PYXbKqp+9lP6YmC+aqedhRV0FeBI8wYMvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=aoGXuyGV;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F5B606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 02:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=aoGXuyGV
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD2VnWaA1910310, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797129109; bh=e2UznQ2JfnFl701oJ+EF3SceR9ql1HsvwEXko5Z23qQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=aoGXuyGVI2lvFasH+I1yuGotVhvtLuGYBFcpe3WpqhKpAJQ+UEGyQr6k+tNAr35M+
	 k5MXWc7ingtpE3Y3lXEe6dWYpL5TV/fyaT19Poh0ztjIJRRe57Zp/aP6vEyzMVp1xe
	 gGMWiR3TyNLOLf/COh4pMp9jUlddB+ujDTT1/GUyA9VEVQ+WiqpQt9KSSv+WBnFIwk
	 cVaRrbY0uWjuQubcfhR13Uv2StxCiIrGnz+cx3jClA2cEHylS4rkOyZoGlS4Ng+jV7
	 7GdmiYUCButV6c4tdPGUHSvq3o7DHqZ+/zSlCos/8Jo+ck4Bmq+beGMzjbHoiUb3oy
	 9I4fHD2M0SJ+Q==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD2VnWaA1910310
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 10:31:49 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:31:49 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:31:49 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 10:31:49 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?utf-8?B?R2VvcmcgTcO8bGxlcg==?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v5 1/9] wifi: rtl8xxxu: move
 dynamic_tx_rpt_timing_counter from ra_info to priv
Thread-Topic: [PATCH rtw-next v5 1/9] wifi: rtl8xxxu: move
 dynamic_tx_rpt_timing_counter from ra_info to priv
Thread-Index: AQHdiME9wUxSWe7e7USklqNmHWDDrLdaQpfA
Date: Sun, 13 Dec 2026 02:31:49 +0000
Message-ID: <ee9e1fa06eb245ef82ed64c5be8bb73a@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
 <20261210161214.3325378-2-mehmet.fide@gmail.com>
In-Reply-To: <20261210161214.3325378-2-mehmet.fide@gmail.com>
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

DQpNZWhtZXQgRmlkZSA8bWVobWV0LmZpZGVAZ21haWwuY29tPiB3cm90ZToNCj4gRnJvbTogR2Vv
cmcgTcO8bGxlciA8Z2VvcmdtdWVsbGVyQGdteC5uZXQ+DQo+IA0KPiBkeW5hbWljX3R4X3JwdF90
aW1pbmdfY291bnRlciBpcyBub3QgcGVyIG1hY19pZCwgYnV0IHVzZWQgYWNyb3NzIGFsbA0KPiBt
YWNfaWRzLg0KPiANCj4gVGhpcyBpcyB0aGUgc2FtZSBhcyBpdCBpcyBoYW5kbGVkIGluIG90aGVy
IHVwc3RyZWFtIGRyaXZlcnMgWzFdWzJdIHdoaWNoDQo+IHN1cHBvcnQgQVAgbW9kZS4NCj4gDQo+
IFRoaXMgaXMgYSBwcmVwYXJhdGlvbiBmb3IgaGF2aW5nIG9uZSByYV9pbmZvIHBlciBtYWNfaWQu
IEl0IGRvZXMgbm90DQo+IGNoYW5nZSBhbnl0aGluZyBmb3Igc3RhdGlvbiBtb2RlLg0KPiANCj4g
WzFdIGh0dHBzOi8vZ2l0aHViLmNvbS9sd2Zpbmdlci9ydGw4MTg4ZXUvYmxvYi9tYXN0ZXIvaGFs
L0hhbDgxODhFUmF0ZUFkYXB0aXZlLmMjTDI0OA0KPiBbMl0gaHR0cHM6Ly9naXRodWIuY29tL2x3
ZmluZ2VyL3J0bDgxODhldS9ibG9iL3Y1LjIuMi40L2hhbDgxODhlcmF0ZWFkYXB0aXZlLmMjTDI4
NQ0KPiANCj4gU2lnbmVkLW9mZi1ieTogR2VvcmcgTcO8bGxlciA8Z2VvcmdtdWVsbGVyQGdteC5u
ZXQ+DQo+IFNpZ25lZC1vZmYtYnk6IE1laG1ldCBGaWRlIDxtZWhtZXQuZmlkZUBzY3JlZW5pbmdl
YWdsZS5jb20+DQoNClJldmlld2VkLWJ5OiBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNv
bT4NCg0KDQo=
