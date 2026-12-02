Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173818;
	b=3kRs3PrQRi2r0nk0hcj/H3RllGDcI2E2sozvSSPzZLVHE1vL/4q5op5wf4rP7J+9Kz0a
	 ZL0iaxQ6bUbPLPDZZkxzslO1BJr+HtNF0HcvMpn+GGX3GG6QDSSssRUJvjAPteX1EWSU5
	 VwVSiqxiHaOeBw7V/5d4RDRbqWP6R/2z6js6Vx532Bckv9a4+m/ieUANlxUQqiZrQZMK/
	 41NbB6sG3zs7acuuxDTZ353/Ld75Um3WDPWf8UaLCCkScyQgc9oEMn8lkExsETui3bYvY
	 ea1HyPEpzY3IZ+rGy1PGJwy4MFP8lU+Hr5l70vu4m49E3fOJVtfi8jDjLSs0qvmnqSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173818;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=x+0RNGSEShmy0mi72jpWjOjTCRTAtpEYbZVw3CsibQM=;
	b=LT7bzIS6SNl+gL4HsrEJf29qnOLoFR1XeLusN51s2gv3GmCEVwdtWiO04BQElOKRi+AV
	 8/65SIxBjGZaVjBQ/tWSkngG2HmnXSpt/0puekS8y2b370F/g9YsPyvogXiLYD9zDslvh
	 v6h/A1M6EhTzjdffdPTLyV4DpFYLZV2giLw8uGmgfPtxFV4RweCbTtzKexIXk/4WSnqSL
	 P/nTiRetxLnq8hLa92NfmD7ECs0X6y5R7M8QRVeFRitvXH1Q1bKFW244lCYU/+TfXS9i6
	 0Bs8Gu7vc8xgThyhfvYjQSmkTudg2ULhweK5HQfqzw7+mWaORcikVjGj3kt2P9HcgkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=YQgvpYYQ;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2333A606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 01:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2333A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=YQgvpYYQ
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B21A87U0522365, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796173808; bh=x+0RNGSEShmy0mi72jpWjOjTCRTAtpEYbZVw3CsibQM=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=YQgvpYYQYfYFGyZjp8/qAzwhwZ4AUjgCU/3A5+DoLFY6apHrtG42fv+ZXQphQSn2C
	 foMwgaifjRomOU2G5/T1/uLgQWRhoYQ320l+OvMyiSogASKOFnftTXhFQCdiOSQ5j0
	 ko3XJWdK/xt7hDl17yWkp9Qg+Qr/AAVaWRFSc4rpw2wFK69ZYG5sUGctu9YeFEOXxc
	 OHUEdfieM1hfSYs8kCCL/3cUObTwze1KR0sk+pZWSbamMa4uKSjCwQ+55/idDyPSBQ
	 vR//JJwj6y4TUeg+/+U1upSADUsZ1fhTaX0KA/gUjU1Jl3l1rtm+49OLDgjE2aFqyB
	 7Yp750/S/TczQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B21A87U0522365
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 09:10:08 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 09:10:09 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 09:10:08 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 09:10:08 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "lpx1@tuta.io" <lpx1@tuta.io>, Linux Wireless
	<linux-wireless@vger.kernel.org>
Subject: =?utf-8?B?UkU6IFtCVUddIFJUTDg4NTJDRSDigJMgZmlybXdhcmUgMC4yNy4xMzguMSBjcmFzaGVzIGFmdGVyIGxpbnV4LWZpcm13YXJlIHVwZGF0ZQ==?=
Thread-Topic: =?utf-8?B?W0JVR10gUlRMODg1MkNFIOKAkyBmaXJtd2FyZSAwLjI3LjEzOC4xIGNyYXNo?=
 =?utf-8?Q?es_after_linux-firmware_update?=
Thread-Index: AQHdgD/qksW4Voygb0mRaSmg1qt2bLdI8whA
Date: Wed, 2 Dec 2026 01:10:08 +0000
Message-ID: <ef355e61be6f4391adf452165dedf1fe@realtek.com>
References: <P7cz2aH----9@tuta.io>
In-Reply-To: <P7cz2aH----9@tuta.io>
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

bHB4MUB0dXRhLmlvIDxscHgxQHR1dGEuaW8+IHdyb3RlOg0KPiBbQlVHXSBSVEw4ODUyQ0Ug4oCT
IGZpcm13YXJlIDAuMjcuMTM4LjEgY3Jhc2hlcyBhZnRlciBsaW51eC1maXJtd2FyZSB1cGRhdGUN
Cj4gDQo+IEZlZG9yYSA0NSBMaW51eCBLZXJuZWwNCj4gDQo+IGJ1Y2lAZmVkb3JhOn4kIGxzcGNp
IC1ubmsgfCBncmVwIC1BIDQgLWkgbmV0d29yaw0KPiAwMTowMC4wIE5ldHdvcmsgY29udHJvbGxl
ciBbMDI4MF06IFJlYWx0ZWsgU2VtaWNvbmR1Y3RvciBDby4sIEx0ZC4gUlRMODg1MkNFIFBDSWUg
ODAyLjExYXggV2lyZWxlc3MNCj4gTmV0d29yayBDb250cm9sbGVyIFsxMGVjOmM4NTJdIChyZXYg
MDEpDQo+IFN1YnN5c3RlbTogUmVhbHRlayBTZW1pY29uZHVjdG9yIENvLiwgTHRkLiBEZXZpY2Ug
WzEwZWM6Yzg4Nl0NCj4gS2VybmVsIGRyaXZlciBpbiB1c2U6IHJ0dzg5Xzg4NTJjZQ0KPiBLZXJu
ZWwgbW9kdWxlczogcnR3ODlfODg1MmNlDQo+IDAyOjAwLjAgTm9uLVZvbGF0aWxlIG1lbW9yeSBj
b250cm9sbGVyIFswMTA4XTogTWljcm9uIFRlY2hub2xvZ3kgSW5jIDI1NTAgTlZNZSBTU0QgKERS
QU0tbGVzcykNCj4gWzEzNDQ6NTQxNl0gKHJldiAwMSkNCg0KUGxlYXNlIHRyeSBpZiB0ZXN0IGZp
cm13YXJlIFsxXSBjYW4gaGVscCB5b3UuDQoNClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9s
aW51eC13aXJlbGVzcy9jZGVhMGNhMGUxZjM0MzVmYWUyMjBiMWE2MjRhZGI5OEByZWFsdGVrLmNv
bS8NCg0K
