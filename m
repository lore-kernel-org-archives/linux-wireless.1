Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210826;
	b=FjJNet3VkhYgaFdXTno3lWnL293xo1Lv3SvWVoIUEXtGyT0NCIK1/1HSPt/m/e62+Tkm
	 0meWWDny89pHndVVlvobYvPhqjIY0EcYvOx07opB6kpf/Ob6HDbfssRKz+qa5oyVOSbQq
	 KPffO00GkHbz24KLu3CdwLB4uBES0FpgMDN17T6gA2NLelKbtBS0tpvujzEJ1G9BQmA5W
	 9k68ZZLdAGYcQr8rJi4UxuV8d2fpOK1wvOg6w6A1IHTNhgt0uV9bYZXOb7KEabYC+mqDA
	 jKzWwBsO+ccYybtUlw0aw0VzxoZ0uyE881TA4jBHvmkx+XkUphdvmo9o5dGLDnRhghw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210826;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=yd5kXAM/sLVqvd5jZQV1H3Qriwrn3B1ZV0qvEcmBogk=;
	b=0/D0aJmbumDBdxxKzZRunVgH+Oud4XUc4yS4gcYiFuhvdeh/Y9PPTqsm9ztuwCZ/nRLn
	 nGpbIa1nBFd975OlYDT9VMAP3oY+0VvAZztFme4fd/THXUvRDopgbbB2BP3mpw0eEO82A
	 0qWHAQVGwrt55KRjNaHWo2LMbf5po5z8sreuBOf3RPitvtAGMgJPUeP0N11sP13Od8uhE
	 6+PxCd7OO1yrHbNCygPJHuqukTajDtkz+9p7JdQ6sQRS+HA1+uLM9+ltsQDj1G6psugqw
	 EnA0dSu5xKJ/HKjLL63xyckpTyMFB5+GmXVTXZZrYsmV+rQPQ2b61xqCpV+XjqPUrrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=V4gHL+9H;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7D1606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 01:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C7D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=V4gHL+9H
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BE1DegsE2680345, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797210820; bh=yd5kXAM/sLVqvd5jZQV1H3Qriwrn3B1ZV0qvEcmBogk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=V4gHL+9H97Hz4o7bw28VPQfs38S6P0nHPXXfIFgqFqwBJ2wHiUFQokM87Hf6XT0IT
	 r8QKweW00P41J31ECr9sc7XdwLLSGPsJcrs89wEXqnK8Hb2j0tOJl13/n+YxpD3hfM
	 0FADFs89wbAxG+i0OEDJK0pbA+xasu/z7N5rjOKd6ibcqeJZBWCErfZsqPBOGU53rC
	 OIhmILVEGW8YvQMFB0GzGpeA83HLsAeq9nJdrFzzZwGr1rQJNFC6lWrlEXe1rxLs2/
	 oTnj2TvGMVj1+1TyJD53owGDRX4cTGClfteaBUHugq5rQdHP3glYMW8PfozHh48yoH
	 6SZuuSH59rgyA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BE1DegsE2680345
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 09:13:40 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 09:13:41 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 09:13:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 14 Dec 2026 09:13:40 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "maoyixie.tju@gmail.com" <maoyixie.tju@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtlwifi: rtl8821ae: fix the thermal delta
 clamp
Thread-Topic: [PATCH rtw-next] wifi: rtlwifi: rtl8821ae: fix the thermal delta
 clamp
Thread-Index: AQHdis2f5tb04LdWI0mfjstRedKsNbdbuvsw
Date: Mon, 14 Dec 2026 01:13:40 +0000
Message-ID: <646c411b1e58464fb911634c8ff24b59@realtek.com>
References: <20261213-rtl8821ae-thermal-delta-v1-1-e5c11bce8f87@gmail.com>
In-Reply-To: <20261213-rtl8821ae-thermal-delta-v1-1-e5c11bce8f87@gmail.com>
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

TWFveWkgWGllIHZpYSBCNCBSZWxheSA8ZGV2bnVsbCttYW95aXhpZS50anUuZ21haWwuY29tQGtl
cm5lbC5vcmc+IHdyb3RlOg0KPiBGcm9tOiBNYW95aSBYaWUgPG1hb3lpeGllLnRqdUBnbWFpbC5j
b20+DQo+IA0KPiBydGw4ODIxYWVfZG1fdHhwb3dlcl90cmFja2luZ19jYWxsYmFja190aGVybWFs
bWV0ZXIoKSBsaW1pdHMgdGhlDQo+IHRoZXJtYWwgZGVsdGEgdG8gVFhTQ0FMRV9UQUJMRV9TSVpF
IC0gMSAoMzYpLiBUaGUgZGVsdGEgc3dpbmcgdGFibGVzDQo+IGl0IGluZGV4ZXMgaGF2ZSBvbmx5
IFRYUFdSX1RSQUNLX1RBQkxFX1NJWkUgKDMwKSBlbnRyaWVzLiBBIGRlbHRhIG9mDQo+IDMwIHRv
IDM2IHJlYWRzIHBhc3QgdGhlIHRhYmxlcy4NCj4gDQo+IFVzZSBUWFBXUl9UUkFDS19UQUJMRV9T
SVpFLCBhcyB0aGUgUlRMODgxMkFFIHBhdGggZG9lcy4NCj4gDQo+IEZvdW5kIHdpdGggYSBDb2Rl
UUwtYmFzZWQgc3RhdGljIGFuYWx5c2lzIHRvb2wgdGhhdCB3ZSBhcmUgZGV2ZWxvcGluZy4NCj4g
UmVwcm9kdWNlZCBpbiBhIHVzZXJzcGFjZSBoYXJuZXNzIHVuZGVyIEFkZHJlc3NTYW5pdGl6ZXIu
IE5vdCB0ZXN0ZWQgb24NCj4gaGFyZHdhcmUuDQo+IA0KPiBGaXhlczogMjFlNGIwNzI2ZGM2ICgi
cnRsd2lmaTogcnRsODgyMWFlOiBNb3ZlIGRyaXZlciBmcm9tIHN0YWdpbmcgdG8gcmVndWxhciB0
cmVlIikNCj4gU2lnbmVkLW9mZi1ieTogTWFveWkgWGllIDxtYW95aXhpZS50anVAZ21haWwuY29t
Pg0KDQpBY2tlZC1ieTogUGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+DQoNCg==
