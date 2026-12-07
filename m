Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635242;
	b=2vPGCOI1AC4g/C2ZZgstwU2pdThXUUiDEDyG6NTxCP0x9y1NOx6oonVkv+HYRNocC5xC
	 8A98BL5z6iEt+ExFuBHOED+V7LJM2wDx7zBQ4KufQK6GpSjoLkczruvB/FG8c2m2BV+uq
	 L96bTEKbn/VDmYg4uKKaRDmHn25S2YRw8ftfxaJ/20Yx3WxepoAg7ygF7Tppcd42nn8ch
	 LAPKHs6RsqedADs7ADnqphBXbmMHZXaMUdmF+16/J5GKWPCsDG9XchjoroIwTbttHx3Vr
	 cMgY+dw5tCWOB9iWtzIIEldEUJVtEPQI4em++Phl6r09APsHJLnSnACe6ylET2uVCCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635242;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=K4ftTn8B241yk8VLw1WsYoaIB+aote3ArJ0LJhPAmkA=;
	b=C3AUDewZtKlZmT5YlKxx+0tsoJ3q7BTBDlTu7/KAyobhS4Cus58l5l9mJ9dHjgnvsC9v
	 Y7JZ9UvlKsb0ea3u5kefAz3JnHWiL3oOhC9D2CljWM8yMdYMbrlF+73yCpbBKG5mGBTfD
	 zTApoFhjRV8v14JJRBTMEEBzk+72Wcd6IcmZUzWTSl2yqpGMXGTS2AUcQbnkwobI1WrNV
	 QyIH20YOOZ6BphRN9wzvuoYMEsXZOB/fPOx1EqS3OgOnSk/F2Hv+Q9IMRFYsSUI9Fe6I+
	 kkrihOkVvmzH5AgNUoZy350tqr6EH50xIii6/pKGvKEHkmqdNSWvMpgv7/t5wxTqBjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=kdegcLnP;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169B3606A330
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 09:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 169B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=kdegcLnP
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B79KbIY2804169, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796635237; bh=K4ftTn8B241yk8VLw1WsYoaIB+aote3ArJ0LJhPAmkA=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=kdegcLnP6Nz0gYqmXGZr0si5rQulcjBJ4qxJHrSCSldsC9Gb7k9RQz2FqUNgKpVzj
	 41mEVO+LEruCvCQG4YVE2n5bfdJPuBALoy7h0sEIKADLY7Jx/pJz/ge1NQbZ1ZhE9b
	 cImnOax9yW5XM9nUBGVq+0u0PfplotxTaPGk6LkOPf6nxV5Q3CZRmLCPPhbySiVgdc
	 pJj3dNRENMiQSTslvxauZMFdUZMHRpugIVbPHP/TnhH6p6/sNtOvyLL09FkG2TfLV9
	 AXmafkZ5LdcHdGsN7Ocv0AYwjnlSjrTdrlRLlgpiZH/sSFubl/U3eyIemoWXGLf96u
	 21v0RRrrLJqig==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B79KbIY2804169
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 17:20:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 17:20:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 7 Dec 2026 17:20:37 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Jie Feng <hjf3108@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtl8xxxu: Advertise RX STBC
Thread-Topic: [PATCH rtw-next] wifi: rtl8xxxu: Advertise RX STBC
Thread-Index: AQHdhgRIJM74Z9oQvEinb8VnWLFYObdRDy0g//+1bICAAIehMA==
Date: Mon, 7 Dec 2026 09:20:37 +0000
Message-ID: <835c74d2c8a34817a6444dca313c54aa@realtek.com>
References: <20261207043311.618844-1-hjf3108@gmail.com>
 <a032559579ea40e4a94fe962e4bee2e3@realtek.com>
 <CABOQOSVbS3j1nYLkLHnENXUc6fJB-UBq0R+O03J0Yi_NweRm-Q@mail.gmail.com>
In-Reply-To: <CABOQOSVbS3j1nYLkLHnENXUc6fJB-UBq0R+O03J0Yi_NweRm-Q@mail.gmail.com>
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

SmllIEZlbmcgPGhqZjMxMDhAZ21haWwuY29tPiB3cm90ZToNCj4gT24gU3VuLCA2IERlYyAyMDI2
IGF0IDIxOjQ3LCBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4gd3JvdGU6DQo+ID4N
Cj4gPg0KPiA+IEhvIEppZSBGZW5nIDxoamYzMTA4QGdtYWlsLmNvbT4gd3JvdGU6DQo+ID4gPiBU
aGUgdmVuZG9yIGRyaXZlcnMgc3VwcG9ydCBSWCBTVEJDIGZvciBhbGwgdGhlIGNoaXBzLg0KPiA+
DQo+ID4gSSBsb29rZWQgdXAgdGhlIHZlbmRvciBkcml2ZXIgb24gbXkgaGFuZCwgYnV0IEkgY2Fu
J3QgZmluZCB0aGUgaW5mbw0KPiA+IGFib3V0IFJUTDg3MjNBIGFuZCBSVEw4MTkyQy4gQ291bGQg
eW91IHNoYXJlIG9yIGNvbmZpcm0gdGhhdD8NCj4gQm90aCBjYW4gc3VwcG9ydCBSWCBTVEJDIGFj
Y29yZGluZyB0byB0aGUgdmVuZG9yIGRyaXZlcnM6DQo+IFJUTDg3MjNBOg0KPiBodHRwczovL2dp
dGh1Yi5jb20vbHdmaW5nZXIvcnRsODcyM2F1L2Jsb2IvbWFzdGVyL29zX2RlcC9vc19pbnRmcy5j
I0wxMTINCj4gaHR0cHM6Ly9naXRodWIuY29tL2x3ZmluZ2VyL3J0bDg3MjNhdS9ibG9iL21hc3Rl
ci9jb3JlL3J0d19tbG1lX2V4dC5jI0w3MDU2LUw3MDU3DQo+IFJUTDgxOTJDOg0KPiBodHRwczov
L2dpdGh1Yi5jb20vcHZhcmV0L3J0bDgxOTJjdS1maXhlcy9ibG9iL21hc3Rlci9vc19kZXAvbGlu
dXgvb3NfaW50ZnMuYyNMMTE2DQo+IGh0dHBzOi8vZ2l0aHViLmNvbS9wdmFyZXQvcnRsODE5MmN1
LWZpeGVzL2Jsb2IvbWFzdGVyL2NvcmUvcnR3X21sbWVfZXh0LmMjTDc4MTktTDc4MjUNCg0KVGhh
bmtzLiANCg0KUmV2aWV3ZWQtYnk6IFBpbmctS2UgU2hpaCA8cGtzaGloQHJlYWx0ZWsuY29tPg0K
DQoNCg0KDQo=
