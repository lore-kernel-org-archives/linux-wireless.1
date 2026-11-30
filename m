Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026198;
	b=QXqZjn5GpTtEKYrT7rHr9/jyLX1bSsHQAWOFJvJ7azK1LDHdCcAoAPK1VIqCVdbgceXT
	 XjVujvji0BgQbTaCnTerE7X4IwQDX26d9qWh9uKUsdf9+aQ1/aMKdRYdyJFcKfFwZzpu0
	 QkRmLvAQGTlF7smyPsVSh3CWMpEPUeAwtW5GPdLZeSRMrWw0miX8A6QZJWq0XCxTfjPfp
	 HPeStW5h1Vb2uAegfM2S+bAyHuJ11sBCCjiVwcMEIPLtbQQFmQ+GvST3eOOBsYmkb2x6j
	 r2MzjkDeibqpqAa/IqRJ+030Yh5C9WqG+nV2GWWjDOHMMh3ki6WV20WNo0p7RaCoZwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026198;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=i/oXWfe+yKal8BAvDqMT3VmkE9wFf9ZxwdZGrC/oqB8=;
	b=NfVmT9TToqc8Xyt8pIuXlsG04m19a2v+7SHWN9iX7vPjKRH80T69y1bkwtvY3JC6pB5G
	 TttWIW0V1P6LyT/gRAMUkZCHlavJmLVq/J5WR/RUZsmnKbeqxTHy94WFR+7S76PUhPzcP
	 +gjOOekWoAGde823moQGxFg/XZ+3drIQE9gRC7imvKikYf/oC4fjg1AjwEypJKQU3f4D5
	 zXy5hmbjNwX2HgPDacITAXdia0Xn0k/6Na+lILXKhSMn+6p9hdsYVxykvOw1xY7lwpHpV
	 Z0C/U6LemlFiJhIt2cm4n6TkvF6ELFSij9BsudPsuPPRrakFmhpwEfWCkMoPNZQr4lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=TQjEUwte;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D011606A325
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D011606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=TQjEUwte
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU89rbG63175820, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796026193; bh=i/oXWfe+yKal8BAvDqMT3VmkE9wFf9ZxwdZGrC/oqB8=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=TQjEUwteR4DdQTTmAfo3mn0bViP/YsdzZxqqtRhPVzsclXOp6K+zjxGrrWA2/zoOS
	 GRL7WkPx+vYWXbzgqPY699/zd75Sp+CXwOdfAemXSUOZaRB6hRau9TyQOdWiwUMz0r
	 flR8H7ycNFYb6la8Wan0C65QN454Jopfm3erkDGTsnBjOFAiVRakTxxOOVEZdZ30/N
	 K1ZoV0wl0oOxOP/VjzG2YVqvSWEo3Xv6VuAgqCYVRzT0t+H5puhlEdMyLRq+eooi6j
	 qYOyx1vsGN+2KRlxNKOi7XoRU++Q4tShi5QnQuWBEcnj/tA9lobhhjvRI1983PTH21
	 vd+aOfA1uNT9A==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU89rbG63175820
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 16:09:53 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 16:09:53 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 16:09:53 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 16:09:53 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Lucca Moura <luccazoppi@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: wifi: rtw89: 8852bt: "rf busy swsi" hang after AP channel switch
Thread-Topic: wifi: rtw89: 8852bt: "rf busy swsi" hang after AP channel switch
Thread-Index: AQHdfomja7EsF8JmdUKEA5GhMeY+l7dGRxdA
Date: Mon, 30 Nov 2026 08:09:53 +0000
Message-ID: <0e4a855e643c454cbee02e0cf972bef3@realtek.com>
References: <CAJC97KF1omvgtJ=jsQpauVhrTdpr_WgiVDxs5eRCby4fU415hA@mail.gmail.com>
In-Reply-To: <CAJC97KF1omvgtJ=jsQpauVhrTdpr_WgiVDxs5eRCby4fU415hA@mail.gmail.com>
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

THVjY2EgTW91cmEgPGx1Y2Nhem9wcGlAZ21haWwuY29tPiB3cm90ZToNCj4gSGkgUGluZy1LZSwN
Cj4gDQo+IE9uIGFuIFJUTDg4NTJCRS1WVCwgdW5pY2FzdCByZWNlcHRpb24gc3RvcHBlZCByaWdo
dCBhZnRlciB0aGUgQVAgc2VudA0KPiBhIGNoYW5uZWwgc3dpdGNoIGFubm91bmNlbWVudC4gSXQg
cmVjb3ZlcmVkIG9ubHkgYWZ0ZXIgYSBkaXNjb25uZWN0DQo+IDQ4IHMgbGF0ZXIuIFRoaXMgaGFw
cGVuZWQgb25jZS4NCj4gDQo+IC0gUlRMODg1MkJFLVZUIFsxMGVjOmI1MjBdLCBkcml2ZXIgcnR3
ODlfODg1MmJ0ZQ0KPiAtIEZpcm13YXJlIDAuMjkuMTIyLjIsIExpbnV4IDcuMy42IChBcmNoKSwg
aXdkIDMuMTINCj4gLSBDb25uZWN0ZWQgb24gMi40IEdIeiwgc2lnbmFsIC01OCBkQm0NCj4gDQo+
IExvZyAoMjAyNi0xMS0yNik6DQo+IA0KPiAwMTowMjoyOCB3bGFuMDogY2Fubm90IHVuZGVyc3Rh
bmQgRUNTQSBJRSBvcGVyYXRpbmcgY2xhc3MsIDQsIGlnbm9yaW5nDQo+IDAxOjAyOjI4IHJ0dzg5
Xzg4NTJidGUgMDAwMDoyYzowMC4wOiByZWFkIHJmIGJ1c3kgc3dzaQ0KPiAoMjE3IHN1Y2ggbGlu
ZXMgaW4gb25lIHNlY29uZCksIHRoZW46DQo+IHJ0dzg5Xzg4NTJidGUgMDAwMDoyYzowMC4wOiBy
ZWFkIHN3c2kgYnVzeQ0KPiAwMTowMjozMSBwaW5ncyB0byB0aGUgZ2F0ZXdheSBzdGFydCB0byBm
YWlsDQo+IDAxOjAzOjE1IHJ0dzg5Xzg4NTJidGUgMDAwMDoyYzowMC4wOiB0aW1lZCBvdXQgdG8g
Zmx1c2ggcXVldWVzDQo+IDAxOjAzOjE2IGxvY2FsIGRlYXV0aGVudGljYXRpb24sIHJlYXNvbiA0
IChpbmFjdGl2aXR5KQ0KPiAwMTowMzoxNyBhc3NvY2lhdGVkIGFnYWluOyB0cmFmZmljIHdvcmtz
DQo+IA0KPiBEdXJpbmcgdGhlIGhhbmcsICJpbmFjdGl2ZSB0aW1lIiBpbiB0aGUgc3RhdGlvbiBk
dW1wIHJvc2UgZnJvbSA0IHMgdG8NCj4gNDQgcywgd2hpbGUgcnggcGFja2V0cyAoYmVhY29ucykg
YW5kIHR4IHBhY2tldHMga2VwdCBpbmNyZWFzaW5nLg0KPiANCj4gSSBjYW4gc2VuZCB0aGUgZnVs
bCBsb2cgb3IgdGVzdCBwYXRjaGVzLg0KDQpQbGVhc2UgY2hlY2sgaWYgWzFdIHdvcmtzIHRvIHlv
dS4gDQpJZiBzbywgcGxlYXNlIGdpdmUgaXQgYSBUZXN0ZWQtYnkgdGFnLg0KDQpbMV0gaHR0cHM6
Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtd2lyZWxlc3MvMjAyNjExMzAwODA4MDguMTc3NDEtMS1w
a3NoaWhAcmVhbHRlay5jb20vVC8jdQ0KDQoNCg==
