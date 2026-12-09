Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777498;
	b=YELKiCLFFWo/uZScXS0MANSgcdQt3gec9DtpKOXxzUVQ120rHzKimFj4Tshtumu9GGgi
	 EkjgWKX1VjiFeSePJ2DHX8F1KZV7iEQug6BSlnyZtWpEzfBv57zR/wKpC2N3ECQNBhl+A
	 o5MhxKK/zRyPV8EGwFJfzxXul31IWtMwpPS2GOeMyPKKWOF1ONM0TppyA83Z8Qhiyl7db
	 l+sbJTqczNkNRF1ZvzvPLSIQk1kkyIKa6Xbqe1U/LAk2zgllFF6l4MdKnx12EVRsPL3lE
	 847VnY0eJnjgoU5DW5wLZvz2A4PF6FA4NSEzjVh3SMOGA9Xpb5twqWlWbybitBcjEUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777498;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=SdDVY7xSSaJSOC75hUuNgy/tTBgaZv+9oMrNaF8naHs=;
	b=o2Tmn9GX9j74DYE6EhOFA1oW5y23WjCT8KHpRcRujb8YyjU5WMrpz8ibhPjVvcslgf8+
	 b64u2SDt0bFLPnYniw9YHroiXImv520J05sQw8cbG27hOVYGhWHbIJV287EaqDV21MBdn
	 gmBBHC0mWwsdHAQ6efko1DVnH9rgqO10YNh24LisOpJOPtgrbm2h3sAUEBlJQD7WDWBVL
	 bHi6t3/AQpC52bCx6OIgGx+aVohMsNyvYtlEzBfIChwt9sywXKah0NC0gmehmYs4p0jAE
	 7hBEexHmmH1nu7/VcP7tJbzp+cqdc3LPZljoD8VyNM398tpKi3e8DN7DwKPf41LW76Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=A8M12DoK;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CDE606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 00:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=A8M12DoK
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B90pW4s92350757, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796777492; bh=SdDVY7xSSaJSOC75hUuNgy/tTBgaZv+9oMrNaF8naHs=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=A8M12DoK/mRRgv5a4NssPezPjx/BhJzz5I9GoRPGgdOAjg5Q28RFxnkQ7s7md6MHp
	 r6Yey3HyRYHw8ZLd+t2D68aUN94JWkQWlERA0CbiNxgcnYDmGZC75KHgaEJAkmmL4n
	 t+/dshoPp/FYQuIQs3TC2pdk4jLoMaHUR1vU5zzQPiNRppFknp+5lMJw9JohVZXnM3
	 K5Q7O7i9vXVY2CsGxQBzJO7w6QHhozmorFF7Z2uHjUoSpiL81KFGVQYNdpU+IRdRi9
	 36hvurKtznqYBUWprbq5SxllIlJ0axByTz17kj+rsv0eWIimBAQhjzZ96iRt3P7iB3
	 Z3fkzX2GHhRuA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B90pW4s92350757
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 08:51:32 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 08:51:32 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 08:51:32 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Michael Mithis <m.mithis@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: rtw88_8822bs (RTL8822BS SDIO): beacon loss and "failed to get tx
 report from firmware" on 6.18 and 7.3, stable on 6.12
Thread-Topic: rtw88_8822bs (RTL8822BS SDIO): beacon loss and "failed to get tx
 report from firmware" on 6.18 and 7.3, stable on 6.12
Thread-Index: AQHdh2KG82fRRGGz+E+Ms3JApCe52LdT2q6Q
Date: Wed, 9 Dec 2026 00:51:32 +0000
Message-ID: <741c9efd2f944b77b6a95cf665e9a947@realtek.com>
References: <CA+=ojJCNTo_VFmdy-O9KMRGKR_k=0wq1e2OcZOgWhcZ_krVcKg@mail.gmail.com>
In-Reply-To: <CA+=ojJCNTo_VFmdy-O9KMRGKR_k=0wq1e2OcZOgWhcZ_krVcKg@mail.gmail.com>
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

TWljaGFlbCBNaXRoaXMgPG0ubWl0aGlzQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEhhcmR3YXJlOiBU
YW5peCBUWDYgKEFsbHdpbm5lciBINiksIFJUTDg4MjJCUyBTRElPIFdpLUZpLCBmaXJtd2FyZSAz
MC4yMC4wDQo+IERpc3RybzogQXJtYmlhbiAoRGViaWFuIDEzKSwga2VybmVscyBmcm9tIEFybWJp
YW4gcGFja2FnZXMNCj4gDQo+IFByb2JsZW06DQo+IE9uIDYuMTguNjQgYW5kIDcuMy44LCB0aGUg
bGluayBkcm9wcyBldmVyeSBmZXcgc2Vjb25kcy4gd2xhbjAgYXNzb2NpYXRlcywNCj4gdGhlbiBh
Ym91dCAyLTUgcyBsYXRlcjoNCj4gICBDUU0gZXZlbnQ6IGJlYWNvbiBsb3NzDQo+ICAgZGlzY29u
bmVjdGVkIChsb2NhbCByZXF1ZXN0KSByZWFzb24gNA0KPiBhbmQgZG1lc2cgc2hvd3MgcmVwZWF0
ZWRseToNCj4gICBydHc4OF84ODIyYnMgbW1jMTowMDAxOjE6IGZhaWxlZCB0byBnZXQgdHggcmVw
b3J0IGZyb20gZmlybXdhcmUNCg0KVHJ5IHRvIGRpc2FibGUgQmx1ZXRvb3RoIGVudGlyZWx5IHRv
IHNlZSBpZiBhbnl0aGluZyBkaWZmZXJlbnQuIA0KDQo+IA0KPiBPbiA2LjEyLjEyMSB0aGUgc2Ft
ZSBoYXJkd2FyZSwgcm91dGVyIGFuZCBjb25maWd1cmF0aW9uIGFyZSBzdGFibGUNCj4gd2l0aCBu
byBiZWFjb24gbG9zcy4gVGhlIG1vZHVsZSBmaWxlIGRpZmZlcnMgaW4gc2l6ZQ0KPiAocnR3ODhf
ODgyMmJzLmtvOiA1MDg5NiBCIG9uIDYuMTIuMTIxLCA1MTYwOCBCIG9uIDYuMTguNjQpLCBhbmQg
dGhlDQo+IGRyaXZlciBuYW1lIHByaW50ZWQgaW4gZG1lc2cgaXMgcnR3Xzg4MjJicyBvbiA2LjEy
IGFuZCBydHc4OF84ODIyYnMNCj4gb24gNi4xOC83LjMuDQo+IA0KPiBSdWxlZCBvdXQ6DQo+IC0g
U2lnbmFsIC00MSBkQm0sIDIuNCBHSHogY2hhbm5lbCA2LCAyMCBNSHosIFdQQTItUFNLL0FFUw0K
PiAtIFJlZ3VsYXRvcnkgZG9tYWluIHNldCAoR1IpLCBwb3dlciBzYXZlIG9mZiwgZGlzYWJsZV9s
cHNfZGVlcD15DQo+IC0gUE1GL1NBRSBkaXNhYmxlZCB3aXRoIGEgbWluaW1hbCB3cGFfc3VwcGxp
Y2FudCBjb25maWcNCj4gLSBTYW1lIHJvdXRlciwgc2FtZSBzZXR0aW5ncyB3b3JraW5nIG9uIDYu
MTINCj4gDQo+IFJlcHJvZHVjZXMgd2l0aCBuZXRwbGFuL3N5c3RlbWQtbmV0d29ya2QgKyB3cGFf
c3VwcGxpY2FudC4NCj4gSGFwcHkgdG8gdGVzdCBwYXRjaGVzIG9yIGJpc2VjdCBiZXR3ZWVuIDYu
MTIgYW5kIDYuMTggaWYgcG9pbnRlZCB0bw0KPiBsaWtlbHkgY29tbWl0cy4NCg0KSSBxdWlja2x5
IGNoZWNrZWQgY29tbWl0cyBiZXR3ZWVuIDYuMTIgYW5kIDYuMTguIE5vIG9idmlvdXMgaWRlYS4N
CkNhbiB5b3UgYmlzZWN0IHRoZSBjb21taXRzPyBPciBiaXNlY3Qga2VybmVsPw0KDQoNCg==
