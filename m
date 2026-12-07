Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633810;
	b=jFrtDk1SGCNYeyb1Ch/F3JcdUHDQpThTDfgEJ1vlg8KHOeAI6Ckb7Cu3AubdqXHfeFDA
	 5U7PfoQUbqhfkp0uobAWOXRv4jclMv2f9fsRHt1LRztLWwvg+zvDos+4QMtQIZcYyRTrk
	 BNxh1NFvdIIBXUapTkh7ySxo12ufdSlfhbG/NJM6XL9c0bG13qtf9nA/Gp8mS6UEsR0QM
	 Yhf7tLiDhLIIO1tz8Uha2FGFeTxt++u78DEggKkWWNJWwrc+YNzc5q5njPs6wkxFM3aTk
	 CfPF+esivnJYYlbYMTneijWZC0ppJ7jSoKfKhMRmpz0/0OlTPpGEPU6+NdLA50/UoXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633810;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7tDpDzQp8KHkSWVGSllLRaHjN+zDVj+Tu6DG72Ei944=;
	b=SlHpml/miP966urwJ3mVY5YV7oTcW9iPsu7nELNGptvEb8hQXk6V/RVA45vRn8IVx8hI
	 h9ysabZIOmrEl3Aw3VK/qNZqblCknJ+TkvXiS2eOGFYGvD9JKL/PmcqDTrm1pj//a8Aoj
	 bhPW9EbLZ23UKQeQryPnRfEEzbPIMwSzmnih0w2ZZqQBBknsy6BwRmY9fNHb50sk8UWXU
	 XAEBEWXt+zQIoAmG38uu2H4LqKTkVE9GDkHA5s1JQm3CeiUq+VwHQUs1pkjRYBrkijt6l
	 NuCvkYVBA6ag50PCLP9E0GIzm/Qal3VKnT5mA1FDMRMm5UGbxtNPtcPsiohoTu+149Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=mbKof4Wl;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D74606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 08:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=mbKof4Wl
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B78uis17794534, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796633804; bh=7tDpDzQp8KHkSWVGSllLRaHjN+zDVj+Tu6DG72Ei944=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=mbKof4Wl9iqPknZbRjmBLvbxVvtcmu7Xlxheo55Mcqc14VP19O4LsbooaRAkf+TbS
	 H5G2IVB7ongjUerJrw6qAE6J04usk2NFa62/EkC4EmqukAjjBOIybzfC0CKIKXcIp6
	 3pQucRcctihNgJVP1mO1I/yZtjhmobjeVL9OLTc6v8MW6jNQ/uEmRN8kYwcr3MFayx
	 RRsdHGoXBxxCN7XpN6DWTOOveGiAsB14rH5vg1lMvrudv83tyXNpGbwX5J1qYGpSr2
	 xgsiJgBIdgcVdpHmgyR/RK84PtqAtNxsIvNkuIKIgoBHgNq1l3+VY3n3H6SMQDRGFs
	 ZIqfFnsK/jZig==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B78uis17794534
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 16:56:44 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 16:56:44 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 7 Dec 2026 16:56:44 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Serj Grey <sergio.greiner@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: BUG wifi: rtw88: 8821ce: hard freeze on HP All-in-One 24-f0xx,
 needs ASPM/LPS-deep quirk
Thread-Topic: BUG wifi: rtw88: 8821ce: hard freeze on HP All-in-One 24-f0xx,
 needs ASPM/LPS-deep quirk
Thread-Index: AQHdhiY7zzMXMA6v6UOpbvNvWtkszbdRRNrw
Date: Mon, 7 Dec 2026 08:56:44 +0000
Message-ID: <b32c6cb333bb4d348287ff535fcfb750@realtek.com>
References: <CAOTjg4xvfqc1HUwdapXO0X=h18ch6TWckfkg7Gge48ssy5+vcA@mail.gmail.com>
In-Reply-To: <CAOTjg4xvfqc1HUwdapXO0X=h18ch6TWckfkg7Gge48ssy5+vcA@mail.gmail.com>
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

DQpTZXJqIEdyZXkgPHNlcmdpby5ncmVpbmVyQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEhpIFBpbmct
S2UsDQo+IA0KPiBUaGUgUlRMODgyMUNFIGluIG15IEhQIEFsbC1pbi1PbmUgMjQtZjB4eCBoYXJk
LWZyZWV6ZXMgdGhlIHdob2xlDQo+IHN5c3RlbSBzaG9ydGx5IGFmdGVyIFdpLUZpIGFzc29jaWF0
ZXMsIHVzdWFsbHkgd2l0aGluIHNlY29uZHMgb2YNCj4gYm9vdC4gU29tZXRpbWVzIGl0IGVuZHMg
aW4gYW4gTUNFIGJyb2FkY2FzdCB0aW1lb3V0IHBhbmljDQo+ICgiQ1BVcyBub3QgcmVzcG9uZGlu
ZyB0byBNQ0UgYnJvYWRjYXN0IikuDQo+IA0KPiBSaWdodCBiZWZvcmUgdGhlIGZyZWV6ZSwgdGhl
IGxvZyBzaG93czoNCj4gDQo+ICAgcnR3ODhfODgyMWNlIDAwMDA6MDI6MDAuMDogZmFpbGVkIHRv
IGRlcXVldWUgNDAyNCBza2IgVFggcXVldWUgMSwNCj4gICAgIEJEPTB4ZmZmZmZmZmYsIHJwIDY5
IC0+IDQwOTUNCj4gICBwY2llcG9ydCAwMDAwOjAwOjFkLjE6IEFFUjogQ29ycmVjdGFibGUgRXJy
b3IgbWVzc2FnZSByZWNlaXZlZA0KPiAgICAgZnJvbSAwMDAwOjAwOjFkLjENCj4gICBwY2llcG9y
dCAwMDAwOjAwOjFkLjE6IFBDSWUgQnVzIEVycm9yOiBzZXZlcml0eT1VbmNvcnJlY3RhYmxlDQo+
ICAgICAoTm9uLUZhdGFsKQ0KPiAgIHBjaWVwb3J0IDAwMDA6MDA6MWQuMTogICBkZXZpY2UgWzgw
ODY6OWQxOV0gZXJyb3INCj4gICAgIHN0YXR1cy9tYXNrPTAwMDA0MDAwLzAwMDAwMDAwDQo+ICAg
cGNpZXBvcnQgMDAwMDowMDoxZC4xOiAgICBbMTRdIENtcGx0VE8NCj4gDQo+IEJvb3Rpbmcgd2l0
aA0KPiANCj4gICBydHc4OF9wY2kuZGlzYWJsZV9hc3BtPTEgcnR3ODhfY29yZS5kaXNhYmxlX2xw
c19kZWVwPTEgcGNpZV9hc3BtPW9mZg0KPiANCj4gZml4ZXMgaXQgY29tcGxldGVseTogc2V2ZXJh
bCBjbGVhbiByZWJvb3RzLCBhbmQgbm8gcnR3ODggb3IgQUVSDQo+IGVycm9ycyBzaW5jZS4gQ291
bGQgdGhpcyBtb2RlbCBiZSBhZGRlZCB0byB0aGUgcnR3X3BjaV9xdWlya3MgRE1JDQo+IHRhYmxl
IHdpdGggUVVJUktfRElTX0NBUF9QQ0lfQVNQTSBhbmQgUVVJUktfRElTX0NBUF9MUFNfREVFUCwg
bGlrZQ0KPiB0aGUgb3RoZXIgSFAgbW9kZWxzIGFscmVhZHkgdGhlcmU/DQoNClllcy4gUGxlYXNl
IG1pbmltaXplIHRoZSBxdWlya3MgYXMganVzdCBmaXggeW91ciBpc3N1ZS4gDQoNCj4gDQo+IFN5
c3RlbSBkZXRhaWxzOg0KPiAgIHN5c192ZW5kb3I6ICAgICBIUA0KPiAgIHByb2R1Y3RfbmFtZTog
ICBIUCBBbGwtaW4tT25lIDI0LWYweHgNCj4gICBwcm9kdWN0X3NrdTogICAgM0xBODVBQSNBQkEN
Cj4gICBwcm9kdWN0X2ZhbWlseTogMTAzQ181MzMxMU0gSFAgT1BQDQo+ICAgYm9hcmRfbmFtZTog
ICAgIDg0REUNCj4gICBCSU9TOiAgICAgICAgICAgRi41MyAoMDQvMTYvMjAyNSkNCj4gICBXaS1G
aTogICAgICAgICAgUlRMODgyMUNFIFsxMGVjOmM4MjFdLCBzdWJzeXN0ZW0gWzEwM2M6ODMxYV0N
Cj4gICBSb290IHBvcnQ6ICAgICAgSW50ZWwgU3VucmlzZSBQb2ludC1MUCAjMTAgWzgwODY6OWQx
OV0NCj4gICBGaXJtd2FyZTogICAgICAgMjQuMTEuMCwgSDJDIHZlcnNpb24gMTINCj4gICBLZXJu
ZWw6ICAgICAgICAgNy4zLjgtMzAwLmZjNDUueDg2XzY0IChGZWRvcmEgNDUpDQo+IA0KPiBJJ20g
aGFwcHkgdG8gdGVzdCBhIHBhdGNoLg0KDQpDYW4geW91IG1ha2UgYSBwYXRjaCB5b3Vyc2VsZj8g
T3IsIHlvdSBjYW4gY29weS1hbmQtcGFzdGUgdGhlDQplbnRyeSB5b3UgdGVzdGVkIGhlcmUuIEkg
Y2FuIG1ha2UgYSBwYXRjaC4gDQoNClBpbmctS2UNCg0KDQo=
