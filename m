Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949431;
	b=POe1g3wbeEaudU9nmBmABzNe06qUugPg7UWGk3yN9vw6BpzJ7sgiQdmFfFO6/bVbLFEe
	 t7v+oYrltmm/9QxEkT3lKz+TMQ/WiPM7ClJjCEACWqvNgYBN5iuFo1pjGCNnx54dSlf+N
	 rkFuV4K4LUU5FF9moRohfX7EGjEAkP22JUhd/92lSMC8g8OWjsW/VIR7PvEDc28iCFOCt
	 Cpl87CvVNedF1F0dnmOBB3yOxitash1w64Pn7fI+bHPU5KFQfotrwlmfdelnNxrbgiVue
	 ycbsMWxmHR/Ggoe8HPrQUUiOUKvHmPEUCsJwSSrO0KQJ2gfmc9GohmyE9EKIFawukgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949431;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ALbDq+2K2PWPLcy+/2fQS83ZV2T33R65tsDg+q4N0Sk=;
	b=JVWr8ywny+PUR1b2PW/HIPqfFoaNB32fQkp6LmCEzLcuaH4trgUBq6H/ABcUkTmkegp3
	 fWkGVGpT7UbVtV8OzYBx2pmf4FBZoy8p71gERYshsf13UtT9CKg+Xih9Pm/RctDAwofm2
	 vwdMjhk6/TiZ3bA224qwM572sDkTXVbz+6S2H5h2H08bp1eZUhkX9JPZKccjdmNfvG4s6
	 Nm3KCsxxZawSeW/eipfuOGExmK82Obv4ZynaVvM0Ka81i37OpQ+Dfjq3xGmrVQQZBF/L1
	 CKDi6AgGDuUGmtaEWUtFG47V0MPGPuI6mNkwSr/3V7xLhTxidDUToEQ5vz+AEdC9b+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jEGSTznp;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84279606A68C
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 00:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84279606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jEGSTznp
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BB0b3aeD4091103, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796949423; bh=ALbDq+2K2PWPLcy+/2fQS83ZV2T33R65tsDg+q4N0Sk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=jEGSTznpfemv8pqENsaTNgNPazyUBdFPUY7l81cDtrR++z2xnHTPfkjmubqnOC2mb
	 vb1NuI7LoYpnglIAYlfyUnfzKZtSnU57R2Dbi141dEJJmq0yvpxTQohR3Sg7VwJ3Ja
	 epYoVTPo+7X7ncRCE0fcm118cqw8gJOyBO5p2g6thaXcV9axxkwME6J2ZpHSp2hmEP
	 NTeGhOMO2jn/tFjUlstxQppRkNdqABDVhLxetWWUbBopv2q3ZrBBTNY+f6CdC0zFJ5
	 Mde1Rj67uasxox8Q8/jcHcGDNsc29ABo91LnsUu3+GPZcahyNTMtihXGBiQ7z9kEVW
	 hZaGdcpguVjKA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BB0b3aeD4091103
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 08:37:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 08:37:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 08:37:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Fri, 11 Dec 2026 08:37:03 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?546L6Ie057+U?= <marka8542@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: "guwolf@guwolf.com" <guwolf@guwolf.com>
Subject: RE: [Bug Report] RTL8851BE 5GHz Wi-Fi disconnects when Bluetooth
 headset is connected on SteamOS
Thread-Topic: [Bug Report] RTL8851BE 5GHz Wi-Fi disconnects when Bluetooth
 headset is connected on SteamOS
Thread-Index: AQHdiJoPwaGLzQG1/Uqv+/TDaEXZe7dW/Yfg
Date: Fri, 11 Dec 2026 00:37:03 +0000
Message-ID: <309fe1764bc445bea5aa9f5b2abd07ec@realtek.com>
References: <CAFnn3oP=T9QoUXEZDA8KBP+BPY=d2m-BH8=5Pf=zvCyfYHUHKw@mail.gmail.com>
In-Reply-To: <CAFnn3oP=T9QoUXEZDA8KBP+BPY=d2m-BH8=5Pf=zvCyfYHUHKw@mail.gmail.com>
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

Ly8gcGxlYXNlIHNlbmQgZW1haWwgaW4gcGxhaW4gdGV4dCBtb2RlDQoNCueOi+iHtOe/lCA8bWFy
a2E4NTQyQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEhlbGxvIFJlYWx0ZWsgYW5kIExpbnV4IHdpcmVs
ZXNzIGRldmVsb3BlcnMsDQo+IEkgd291bGQgbGlrZSB0byByZXBvcnQgYSBXaS1GaS9CbHVldG9v
dGggY29leGlzdGVuY2UgaXNzdWUgd2l0aCB0aGUgUmVhbHRlayA+IFJUTDg4NTFCRSB3aXJlbGVz
cyBhZGFwdGVyIHJ1bm5pbmcgU3RlYW1PUy4NCj4gSGFyZHdhcmUNCj4g4oCiIE1vdGhlcmJvYXJk
OiBBU1VTIFBSSU1FIEI1NTBNLUsgV0lGSSANCj4g4oCiIFdpcmVsZXNzIG1vZHVsZTogSW50ZWdy
YXRlZCBvbmJvYXJkIFJlYWx0ZWsgUlRMODg1MUJFIA0KPiDigKIgV2ktRmkgYWRhcHRlcjogUmVh
bHRlayBSVEw4ODUxQkUgUENJZSBbMTBlYzpiODUxXSANCj4g4oCiIFN1YnN5c3RlbTogQXp1cmVX
YXZlIFsxYTNiOjYxMTBdIA0KPiDigKIgV2ktRmkgaW50ZXJmYWNlOiBQQ0llIA0KPiDigKIgQmx1
ZXRvb3RoIGludGVyZmFjZTogSW50ZXJuYWwgVVNCIGludGVyZmFjZSAobm90IGFuIGV4dGVybmFs
IFVTQiBkb25nbGUpIA0KPiDigKIgV2ktRmkgZHJpdmVyOiBydHc4OV84ODUxYmUgDQo+IOKAoiBC
bHVldG9vdGggZHJpdmVyOiBidHVzYiANCj4g4oCiIEJsdWV0b290aCBmaXJtd2FyZTogcnRsX2J0
L3J0bDg4NTFidV9mdy5iaW4gDQo+IOKAoiBXaS1GaSBmaXJtd2FyZTogcnR3ODkvcnR3ODg1MWJf
ZnctMS5iaW4gDQo+IOKAoiBXaS1GaSBmaXJtd2FyZSB2ZXJzaW9uOiAwLjI5LjQxLjUgDQo+IOKA
oiBCbHVldG9vdGggaGVhZHNldDogRmluYWwgVVg1MDAwIA0KPiBTb2Z0d2FyZQ0KPiDigKIgT1M6
IFN0ZWFtT1MgDQo+IOKAoiBLZXJuZWw6IDcuMi43LXZhbHZlMi0yLW5lcHR1bmUtNzIgDQo+IFBy
b2JsZW0gZGVzY3JpcHRpb24NCj4gV2hlbiBjb25uZWN0aW5nIG15IEJsdWV0b290aCBoZWFkc2V0
IHdoaWxlIGNvbm5lY3RlZCB0byBhIDUgR0h6IFdpLUZpIG5ldHdvcmssID4gdGhlIFdpLUZpIGNv
bm5lY3Rpb24gYmVjb21lcyB1bnN0YWJsZSBhbmQgZnJlcXVlbnRseSBkaXNjb25uZWN0cy4NCj4g
VGhlIGtlcm5lbCBsb2cgc2hvd3MgcmVwZWF0ZWQgYXV0aGVudGljYXRpb24gYW5kIGFzc29jaWF0
aW9uIGZhaWx1cmVzLCA+IGluY2x1ZGluZzoNCj4gd2xhbjA6IGF1dGhlbnRpY2F0ZWQNCj4gd2xh
bjA6IGFzc29jaWF0aW5nIHRvIEFQIHdpdGggY29ycnVwdCBiZWFjb24gYW5kIHByb2JlIHJlc3Bv
bnNlDQo+IHdsYW4wOiBhc3NvY2lhdGUgd2l0aCBBUCAodHJ5IDEvMykNCj4gd2xhbjA6IGFzc29j
aWF0ZSB3aXRoIEFQICh0cnkgMi8zKQ0KPiB3bGFuMDogYXNzb2NpYXRlIHdpdGggQVAgKHRyeSAz
LzMpDQo+IHdsYW4wOiBhc3NvY2lhdGlvbiB3aXRoIEFQIHRpbWVkIG91dA0KPiBUaGlzIGhhcHBl
bnMgd2hlbiBCbHVldG9vdGggaXMgZW5hYmxlZCBhbmQgdGhlIGhlYWRzZXQgaXMgY29ubmVjdGVk
Lg0KDQpJdCBsb29rcyBsaWtlIFsxXSBjYW4gZml4IHRoaXMuDQoNClsxXSBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9hbGwvRTY1NjhGNDcwNjI0QzA3RSsxNzk0Mjk0Mjc1NDMuMTE2NTE0LjE0MzU1
NjMwOTU4NjEzMDMzNjE0QGd1d29sZi5jb20vDQoNCg==
