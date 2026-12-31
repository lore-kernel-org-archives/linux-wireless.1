Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707317;
	b=CM2fkLek9p0XAPVN8I5WNPFUlvY54sVbqUDeVIamvP/Wtczje4rk9E4IZir16z0UN8e+
	 fX4MqKrWWrarwzaHdgfiyM9jJk6vwRcbMUQGfhZbddJrdjni5Y6U0L8SJ3Ib8koMFVUry
	 LKfJRAMyqs0IyFXqZgJkI5bkAOsCZuwrkpRPjwJFhyncep4stzth+XTo02TqW9snYKcOF
	 Q6oBxgwrcDVwoVHgKjobAhzfG0Dc5IPhVMFGUBqd7xmZwMgHY1kq7r+SXH/J38VtKi4cI
	 WM0VfAjKXJijThuAcS8hm2ctOM9hgpLz5SF0idsdnfZAtVxHBfksOIT6fdqT9H0ZHUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707317;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=c9E8lErdBwCzFFHGACwF+fxr28ECwrBNnd1OdyiEziI=;
	b=AtnWqDodA/SPCcn67te+sXHGR7uFC3uYE967r6ynoYTDMyZ62qbm2LV8jyQbxnAAkBN7
	 BYaF79Q0KgMcaMeeVXQkGhcdKTKTqpIeZW+Or470TExynRwKGTbBTfvFBOx8QiMs1EyTm
	 zPJWQETm3eKmy/PQ+3fJU0Qzxn2c0y1eP0CYuPfGkJZ/o//59Fhb5iK5K3jLV+AtqBB2F
	 lREl6ixvhownWtUwrjPEVURG4pohWbaAEEjUOeUa24AbwgGuPHvxv/Nmfz30iP/5jnbiY
	 gcDnqoAoyEfzsb19N6kqNc+8G7TyJpjuB7bQAbZ5WfBjHmsGC1W+VIEn6EPloHpWRdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=IxrrqDs6;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3253606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 08:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3253606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=IxrrqDs6
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV8tCdmD683523, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798707312; bh=c9E8lErdBwCzFFHGACwF+fxr28ECwrBNnd1OdyiEziI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=IxrrqDs69/VrZYy7O0trTR/nuLCJne2XC+Zf4vGnK1v2rdnGaIiAlDpvVOx6crGpN
	 wE8cKoVvgXWi+lyaPzWYeZmPHj0yW8UlHrbiZW66j9teHw206FCD2wXB8UPmX9MEw7
	 WeAiV46VbhB/KIPHl5rrGSF2uItDjRE6oh4YSfBo8nT67tl/Cdiu/m63cQgT7BnA9+
	 GFgj/3aW4YmKYYI7WlrHUMRvBP/zxcO3L4IPGTh2Ah4nv4YoMi0Ke8dp5Vj8s3rwsP
	 dLNDgiDFSVliXh8pzLqvfZWRlAIJWZX3DRKdjTi/KzHjYHQg3eA5ljcv1Y7IHO0y/P
	 EXQBsqeWrNoCg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV8tCdmD683523
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 16:55:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 16:55:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 16:55:12 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Michael Bentlage <Michael.Bentlage@web.de>, "kornel11051986@gmail.com"
	<kornel11051986@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [BUG] rtw89: 8852b: 5 GHz TX power drops ~8 dB after every scan
 until driver reload
Thread-Topic: [BUG] rtw89: 8852b: 5 GHz TX power drops ~8 dB after every scan
 until driver reload
Thread-Index: AQHdlnxlBXCtNOquMEWJZqyW6djrErdyG4eAgASrE8D//4wIgIAAiRLw
Date: Thu, 31 Dec 2026 08:55:12 +0000
Message-ID: <205cca6eff164641bed37be26196a5c0@realtek.com>
References: <e946d888-7ebc-4c4f-8855-441782108491@gmail.com>
 <d47b565a-9c13-479c-aff5-f8121c2c8ddd@web.de>
 <0fbe5dafdb2e4909a2caaed754e272af@realtek.com>
 <93d7b158-b724-4205-befb-9b4218998201@web.de>
In-Reply-To: <93d7b158-b724-4205-befb-9b4218998201@web.de>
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

TWljaGFlbCBCZW50bGFnZSA8TWljaGFlbC5CZW50bGFnZUB3ZWIuZGU+IHdyb3RlOg0KPiBIaSBQ
aW5nLUtlLA0KPiANCj4gdGhlIHBhdGNoIGZpeGVzIHRoZSBpc3N1ZSBoZXJlLg0KPiANCj4gU2Ft
ZSBzZXR1cCBhcyBiZWZvcmUgKFJUTDg4NTJCRSBbMTBlYzpiODUyXSwgUkZFIDEsIENWIDEsIGZ3
IDAuMjkuMjkuMTkNCj4gcm9sbGJhY2spLCBub3cgb24ga2VybmVsIDcuMy4xMS16ZW4xLCBjaGFu
bmVsIDQ0LCA4MCBNSHosIHNpZ25hbCBhcm91bmQNCj4gLTc2IGRCbS4gQm90aCBkcml2ZXJzIHdl
cmUgYnVpbHQgZnJvbSB0aGUgc2FtZSBzb3VyY2UsIHdpdGggYW5kIHdpdGhvdXQNCj4geW91ciBw
YXRjaC4gRHJpdmVyIHJlbG9hZGVkIGJlZm9yZSBlYWNoIHJ1biwgQlNTSUQgbG9ja2VkLCBpcGVy
ZjMgVENQDQo+IHVwbG9hZCAoNCBwYXJhbGxlbCBzdHJlYW1zLCA4IHNlY29uZHMsIGV4Y2x1ZGlu
ZyAyIHNlY29uZHMgb2Ygd2FybS11cCk6DQo+IA0KPiBydW4gIGRyaXZlciAgICAgc2NhbnMgIHR4
YWdjX29mZnNldCBhZnRlciAgICB1cGxvYWQgYmVmb3JlIC0+IGFmdGVyDQo+IDEgICAgdW5wYXRj
aGVkICAxICAgICAgLTY0IC8gLTY0LCBjb25zdGFudCAgIDEwNiAtPiA1IE1iaXQvcw0KPiAyICAg
IHBhdGNoZWQgICAgMSAgICAgIHZhcmllcyAgICAgICAgICAgICAgICAxMDYgLT4gMTA1IE1iaXQv
cw0KPiAzICAgIHBhdGNoZWQgICAgMyAgICAgIHZhcmllcyAgICAgICAgICAgICAgICAxMDUgLT4g
MTA1IE1iaXQvcw0KPiA0ICAgIHVucGF0Y2hlZCAgMSAgICAgIC02NCAvIC02NCwgY29uc3RhbnQg
ICAxMDQgLT4gNSBNYml0L3MNCj4gDQo+IFdpdGggdGhlIHBhdGNoLCB0eGFnY19vZmZzZXQga2Vl
cHMgdHJhY2tpbmcgb24gYm90aCBwYXRocyBhZnRlciB0aGUNCj4gc2NhbiwgYW5kIEkgc2F3IG5v
IHJ0dzg5IGVycm9ycyBpbiB0aGUga2VybmVsIGxvZy4NCj4gDQo+IE9uZSB0aGluZyBJIG5vdGlj
ZWQgd2hpbGUgcmVhZGluZyB0aGUgcGF0Y2g6IGluIHRoZSBTQ0FOX0VORCBicmFuY2ggb2YNCj4g
cnR3ODg1MmJfdHNzaV9kZWZhdWx0X3R4YWdjKCksIHRoZSBsYXN0IE9GVF9FTiB3cml0ZSBnb2Vz
IHRvDQo+IFJfUDBfVFNTSV9UUksgLyBCX1AwX1RTU0lfT0ZUX0VOIGFnYWluLiBTaG91bGQgdGhh
dCBiZSBSX1AxX1RTU0lfVFJLIC8NCj4gQl9QMV9UU1NJX09GVF9FTj8gQm90aCBwYXRocyBhcHBl
YXJlZCB0byB0cmFjayBub3JtYWxseSBpbiBteSB0ZXN0cw0KPiB3aXRoIHRoZSBwYXRjaCBhcyBw
b3N0ZWQuDQo+IA0KPiBUZXN0ZWQtYnk6IE1pY2hhZWwgQmVudGxhZ2UgPE1pY2hhZWwuQmVudGxh
Z2VAd2ViLmRlPg0KDQpUaGFua3MgZm9yIHRoZSB0ZXN0LiBJJ2xsIHNlbmQgcGF0Y2ggd2l0aCB5
b3VyIFRlc3RlZC1ieSBzb29uLiANCg0KUGluZy1LZQ0KDQoNCg==
