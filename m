Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949474;
	b=rsMnHwJShtmdapGLUNQ5r/MWhHtuNWTpani4xinFZYT0IEmZOhKAl8sPZOfBNdaeWZhY
	 KONT+DVl+11toF/PGO5J0s30ffSKGvzBCmtQpOd5AQUAj8rUDhR4EPWGntTRQvalXsvMM
	 AddrfkEP0tjK9AAvVEum/nKDrOP4zZe2WXo0HVRZOMRvBUEpXTtP5ZiRGKtCmxMSyicLy
	 sv4tCAZO+XzHAB8lyXvX0T3v8N/juBB8UjHp9qQkWjCcu6m9lzoofO2UnCpInxubRuYCp
	 IOMPnpVsbFuSk2u08U3qGwTM7rCyBrjf7xYlW52PxD3d63J/ztfDqjHjT69YD3OP/HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949474;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=8eX5bIE1imtAn9zSycs0ZhSD9cP432zTaTjoy1DKpk8=;
	b=YzZujyckb+/m7P3DyPS0NBhki3aGHz649+QxiYpxj3HcQDbl4HGkpelIE/nPcWud4jfI
	 zC74fbor62E+ecUpyyg98w4Oz2lTozYM8wPpmQ7ywhj1P+8fbYs5pZ63/xG4dVdx2q3AT
	 +Xpg/j79dhecwVYMRxsYN6qe+Lhi+T0WIv02qOjrBNeIdve7to0LPfmM5WD9ugYfz7CTK
	 rjtultf355tExjsAN0VYIsx2Djv9RFthuZDnG9IhZ3mjkDo2gSXPe2ABrI1xgIs6WpFou
	 8yTKbZ9QZ3zWDpMe4kuQBNJMNrgkDOhWYdxojT5k9LExl2vZqjHgzCxRNpgnXS1trpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rcaStPWN;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E28606A325
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 00:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E28606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rcaStPWN
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BB0bmwjF4091347, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796949468; bh=8eX5bIE1imtAn9zSycs0ZhSD9cP432zTaTjoy1DKpk8=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=rcaStPWNlgyu4OM4xOgv/XupWZGbEhLieOqGoxhZaXA5mCHRYtyZ7gXzeK+KW9VcZ
	 jUv+g3Rk5/Va0qJO3yDpsQ+5oomHqAFhqV0+F//WbVusaddwlcDjC3oG3JFkp60HAA
	 absKXUzXS56F6xJv1A0wZcWgCLyUedE6gf+1QM2Q5Iz8DqIZykQGTTd5XHGM4C/qP9
	 opmsjFiTBIoksIQBJ8mO2yGTDhAmhnvDOVTpResO3QpI2xo/UQB1opBXqeLUL+v6oZ
	 2o33umX67KO7s5XHDn9He+s+3KsFL76aXkCCov+zkTWp0eYJIOLxtae8OtwjCzNp+G
	 Tl4B9XuvT1o8g==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BB0bmwjF4091347
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 08:37:48 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 08:37:47 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 11 Dec 2026 08:37:47 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Fri, 11 Dec 2026 08:37:47 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?546L6Ie057+U?= <marka8542@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: "guwolf@guwolf.com" <guwolf@guwolf.com>
Subject: RE: [Bug Report] RTL8851BE 5GHz Wi-Fi disconnects when Bluetooth
 headset is connected on SteamOS
Thread-Topic: [Bug Report] RTL8851BE 5GHz Wi-Fi disconnects when Bluetooth
 headset is connected on SteamOS
Thread-Index: AQHdiJtPzzTVMJTJNEOFkMFUGktzXLdW/lyQ
Date: Fri, 11 Dec 2026 00:37:47 +0000
Message-ID: <dc970e7e30f34fc9bf891221be4664f6@realtek.com>
References: <CAFnn3oO=TfR=-SmFO4StsdMOfKA05w4yvogcfkbxh+OiuqAo5A@mail.gmail.com>
In-Reply-To: <CAFnn3oO=TfR=-SmFO4StsdMOfKA05w4yvogcfkbxh+OiuqAo5A@mail.gmail.com>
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

546L6Ie057+UIDxtYXJrYTg1NDJAZ21haWwuY29tPiB3cm90ZToNCj4gSGVsbG8gUmVhbHRlayBh
bmQgTGludXggd2lyZWxlc3MgZGV2ZWxvcGVycywNCj4gDQo+IEkgd291bGQgbGlrZSB0byByZXBv
cnQgYSBXaS1GaS9CbHVldG9vdGggY29leGlzdGVuY2UgaXNzdWUgd2l0aCB0aGUNCj4gUmVhbHRl
ayBSVEw4ODUxQkUgd2lyZWxlc3MgYWRhcHRlciBydW5uaW5nIFN0ZWFtT1MuDQo+IA0KPiBIQVJE
V0FSRQ0KPiANCj4gTW90aGVyYm9hcmQ6IEFTVVMgUFJJTUUgQjU1ME0tSyBXSUZJDQo+IFdpcmVs
ZXNzIG1vZHVsZTogSW50ZWdyYXRlZCBvbmJvYXJkIFJlYWx0ZWsgUlRMODg1MUJFDQo+IFdpLUZp
IGFkYXB0ZXI6IFJlYWx0ZWsgUlRMODg1MUJFIFBDSWUgWzEwZWM6Yjg1MV0NCj4gU3Vic3lzdGVt
OiBBenVyZVdhdmUgWzFhM2I6NjExMF0NCj4gV2ktRmkgaW50ZXJmYWNlOiBQQ0llDQo+IEJsdWV0
b290aCBpbnRlcmZhY2U6IEludGVybmFsIFVTQiBpbnRlcmZhY2UgKG5vdCBhbiBleHRlcm5hbCBV
U0IgZG9uZ2xlKQ0KPiBXaS1GaSBkcml2ZXI6IHJ0dzg5Xzg4NTFiZQ0KPiBCbHVldG9vdGggZHJp
dmVyOiBidHVzYg0KPiBCbHVldG9vdGggZmlybXdhcmU6IHJ0bF9idC9ydGw4ODUxYnVfZncuYmlu
DQo+IFdpLUZpIGZpcm13YXJlOiBydHc4OS9ydHc4ODUxYl9mdy0xLmJpbg0KPiBXaS1GaSBmaXJt
d2FyZSB2ZXJzaW9uOiAwLjI5LjQxLjUNCj4gQmx1ZXRvb3RoIGhlYWRzZXQ6IEZpbmFsIFVYNTAw
MA0KPiANCj4gU09GVFdBUkUNCj4gDQo+IE9TOiBTdGVhbU9TDQo+IEtlcm5lbDogNy4yLjctdmFs
dmUyLTItbmVwdHVuZS03Mg0KPiANCj4gUFJPQkxFTSBERVNDUklQVElPTg0KPiANCj4gV2hlbiBj
b25uZWN0aW5nIG15IEJsdWV0b290aCBoZWFkc2V0IHdoaWxlIGNvbm5lY3RlZCB0byBhIDUgR0h6
IFdpLUZpDQo+IG5ldHdvcmssIHRoZSBXaS1GaSBjb25uZWN0aW9uIGJlY29tZXMgdW5zdGFibGUg
YW5kIGZyZXF1ZW50bHkNCj4gZGlzY29ubmVjdHMuDQo+IA0KPiBUaGUga2VybmVsIGxvZyBzaG93
cyByZXBlYXRlZCBhdXRoZW50aWNhdGlvbiBhbmQgYXNzb2NpYXRpb24gZmFpbHVyZXM6DQo+IA0K
PiB3bGFuMDogYXV0aGVudGljYXRlZA0KPiB3bGFuMDogYXNzb2NpYXRpbmcgdG8gQVAgd2l0aCBj
b3JydXB0IGJlYWNvbiBhbmQgcHJvYmUgcmVzcG9uc2UNCj4gd2xhbjA6IGFzc29jaWF0ZSB3aXRo
IEFQICh0cnkgMS8zKQ0KPiB3bGFuMDogYXNzb2NpYXRlIHdpdGggQVAgKHRyeSAyLzMpDQo+IHds
YW4wOiBhc3NvY2lhdGUgd2l0aCBBUCAodHJ5IDMvMykNCj4gd2xhbjA6IGFzc29jaWF0aW9uIHdp
dGggQVAgdGltZWQgb3V0DQo+IA0KPiBUaGlzIGhhcHBlbnMgd2hlbiBCbHVldG9vdGggaXMgZW5h
YmxlZCBhbmQgdGhlIGhlYWRzZXQgaXMgY29ubmVjdGVkLg0KDQpJdCBsb29rcyBsaWtlIFsxXSBj
YW4gZml4IHRoaXMuDQoNClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvRTY1NjhGNDcw
NjI0QzA3RSsxNzk0Mjk0Mjc1NDMuMTE2NTE0LjE0MzU1NjMwOTU4NjEzMDMzNjE0QGd1d29sZi5j
b20vDQoNCg0K
