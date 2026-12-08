Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690800;
	b=L/nM9MmwhzTCwL4RV1SOSpjsjJhF+pERgbJSxn/0CSaQPGi39ORqFg9eECi/qYfiEhEM
	 SdUAA/xKsLhgZ9n+ImuuVo98VBsvuuG+QkTSMV2roWd0hWA7fQAQlCDUV+tsvW09dfG2l
	 GlGuD+bA87szAkx2Q72oxTMzAeJOiOCw2qSRKUeN/+4obKa93jU94g78TiMGMrEt3aoxs
	 Bv0eWd1HPgNOGSSSW6/EDEcG8n1bBfVi6lpTfEZ1Px3hkaevYPQIJZDAIywpl4Sb46JcP
	 71wu5cM1YW7eBxtp/pzrbTtC5+oA8FzJLty8myt6JeAx48jrqdp2mzP4mIHx+3eIl4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690800;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=X6DfrlaIm4QOlDWtVpN48itJpppoN+i2Co8gMDQFBzc=;
	b=FbP53pC2naMLLU3RbBke6lcxoezAvo6uCnA3FPYUnqa/sxssNMIfTnO9fQJcl9t69L6S
	 abHe2+MWB6RArnhJ5Vh7xhFeU/HNuiADcafevzRvEP/Oq6WKs/7mvpWVI0WZYKigAuPYN
	 fJgNkSs4wFT+t3cjS2rSHXksoQAN5wJfTEvXO7S8c0I9hpBiyjgsfDY0CoTBlHC2h6kGo
	 t1POghaq/fB38Np+naozcuG2k4oQ3wYGxxc/kywgEF7iUocBb4GQ6OVp5lgjPdjKVvLuw
	 jeXxcV+VsuVOsPTwxp2DjcBWs3Ar3EAVOKFTheU8nVV/gwYpxFlSKUqMmEc3oqJtKgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=vi81te3Z;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EF7606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 00:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74EF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=vi81te3Z
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B80kYjP51342219, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796690794; bh=X6DfrlaIm4QOlDWtVpN48itJpppoN+i2Co8gMDQFBzc=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=vi81te3ZB0hffBY9yOikA6BRZ3FMCFJLLCopyuR1xLEe5YCvD72JCpA/JJv/jiFio
	 bVc93MEbC2T4kb3RR0wzlx9L2TLKLLiF670zSYjud+30Vh+mCK49YZd7rw480HPKyd
	 chZfbw5GeBu664uYe8mnFSNp0D5gvxcZOIy4VXvaK7k3f6y0PAo1MPzWhRzWXE8KI9
	 IDu7cvbE/t1LhM2ZO5vGeVQckuDg2LYV5JBxZwBSKYbPTRvNReZaVQ1kDRAbaYdzEk
	 Szld60/uI8viFm6vBwFt3vunskbkwS2lLhxCvJ3oV1acIKfQvBjbJ67/fHhKoKuSrH
	 b+0MtT5gQ1KRg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B80kYjP51342219
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 8 Dec 2026 08:46:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 08:46:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 8 Dec 2026 08:46:34 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?5L2V5pys5Y2O?= <a2321117678@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Topic: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Index: AQHdhiHBoiwpeEautUiz/Oq22+l5OLdRTPvw
Date: Tue, 8 Dec 2026 00:46:34 +0000
Message-ID: <2e7f4f3bbec148fa8e9f0e29c772cadd@realtek.com>
References: <CAD2ExEhy9u1w=igS3=YrJw=xof0C8tcx9AVR9HRNQJbS+0a3TA@mail.gmail.com>
In-Reply-To: <CAD2ExEhy9u1w=igS3=YrJw=xof0C8tcx9AVR9HRNQJbS+0a3TA@mail.gmail.com>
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

5L2V5pys5Y2OIDxhMjMyMTExNzY3OEBnbWFpbC5jb20+IHdyb3RlOg0KPiBEb2VzIHRoaXMgZGlh
Z25vc2lzIGZpdCB0aGUgcnRsd2lmaSBVU0IgYnVmZmVyIHJlcXVpcmVtZW50cywgYW5kIHdoYXQN
Cj4gdXBzdHJlYW0gaW1wbGVtZW50YXRpb24gd291bGQgeW91IHByZWZlcjogYSBwZXItdHJhbnNm
ZXIgYWxsb2NhdGlvbiBhdA0KPiB0aGUgY29udHJvbCBoZWxwZXIgb3IgcmVtb3ZpbmcgdGhlIHNo
YXJlZCBzbG90IHBvb2wgZnJvbSB0aGUgSS9PIGNhbGxlcnM/DQoNClRoZSBiZXR0ZXIgd2F5IGlz
IGxpa2UgcnRsOHh4eHUgZG9lcyBbMV0sIHdoaWNoIG9ubHkgYWxsb2NhdGVzIG9uZSBzbG90LCBi
dXQNCml0IHNlZW1zIGxpa2UgdGhlIGRlc2lnbiBvZiBydGx3aWZpIGRvZXNuJ3QgZml0IHRoaXMu
IA0KDQpJIHByZWZlciBleHRlbmRpbmcgc2hhcmVkIHNsb3QgcG9vbCB0byBmaXQgY2FjaGUgbGlu
ZS4gSG93IGFib3V0IGRlZmluaW5nDQphIHN0cnVjdCB3aXRoIF9fX19jYWNoZWxpbmVfYWxpZ25l
ZD8NCg0KWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTAxMC1ydGw4eHh4dS11
c2ItZG1hLXYxLTEtZTY3MGQ5YzA4ZmRmQGtodS5hYy5rci8NCg0KPiBJIGNhbiBwcm92aWRlIGFk
ZGl0aW9uYWwgc2FuaXRpemVkIHRyYWNlIGV4Y2VycHRzIGFuZCB0aGUgZGlhZ25vc3RpYw0KPiBt
ZXRob2QgaWYgdXNlZnVsLg0KPiANCj4gVGhhbmsgeW91Lg0KPiANCj4gVGhlIGZvbGxvd2luZyBk
aWZmIGlzIHRoZSBleHBlcmltZW50YWwgY2hhbmdlIHRlc3RlZCBhZ2FpbnN0IHY2LjEyLjI4Lg0K
PiANCj4gLS0tDQo+IC0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnRsd2lmaS91
c2IuYw0KPiArKysgYi9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0bHdpZmkvdXNiLmMN
Cj4gQEAgLTI5LDEwICsyOSwyMCBAQA0KPiAgICAgdTE2IHZhbHVlLCB2b2lkICpwZGF0YSwgdTE2
IGxlbikNCj4gIHsNCj4gICB1bnNpZ25lZCBpbnQgcGlwZTsNCj4gKyB2b2lkICpidWZmZXI7DQo+
ICAgaW50IHN0YXR1czsNCj4gICBpbnQgdmVuZG9ycmVxX3RpbWVzID0gMDsNCj4gICBzdGF0aWMg
aW50IGNvdW50Ow0KPiANCj4gKyAvKiBQb29sIHNsb3RzIG1heSBzaGFyZSBhIGNhY2hlIGxpbmUg
d2l0aCBjb25jdXJyZW50IENQVSBhY2Nlc3Nlcy4NCj4gKyAqIFVzZSBhbiBpbmRlcGVuZGVudCBh
bGxvY2F0aW9uIGZvciB0aGUgY29tcGxldGUgRE1BIG93bmVyc2hpcCBwZXJpb2QuDQo+ICsgKi8N
Cj4gKyBidWZmZXIgPSBrbWVtZHVwKHBkYXRhLCBsZW4sIEdGUF9LRVJORUwpOw0KPiArIGlmICgh
YnVmZmVyKSB7DQo+ICsgZGV2X2Vycl9yYXRlbGltaXRlZCgmdWRldi0+ZGV2LCAiVVNCIGNvbnRy
b2wgYnVmZmVyIGFsbG9jYXRpb24gZmFpbGVkXG4iKTsNCj4gKyByZXR1cm47DQo+ICsgfQ0KPiAr
DQoNClBsZWFzZSBjb25maWd1cmUgeW91ciBtYWlsZXIgdG8gYXZvaWQgZWF0aW5nIHRhYnMuDQoN
Ci0tLQ0KcHctYm90OiBjcg0KDQoNCg==
