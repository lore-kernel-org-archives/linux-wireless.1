Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090589;
	b=gvqDlkT8BmQc5OsMBn8BXpJPa4SameHSxjHYx91l6/MdzqDtrFc5hfEdA0+bZoAMb9cv
	 FiU2kjzVZlMu0EC01FAK9telm9Knta0+/ULtG4iIowdolI552d60D4eEqLNF5cuTPwCfq
	 4fjR46n4Oc/t90mnwADrgS5xICIgikkSiGkt5N0JYWVUli1dO28lPWTfaCCilituH4gng
	 i4gbISnenvg4Ce5fGAOUOipN1wodw5DNS8+Apw4nL5Qp/vozTv1X3ilAWIQi6tfw7uAfb
	 mai4+OlXGDoshMk/WOxsyUp37m7prkgoff1SK7/FFsmfHVUe4fUfF5hAvpy2DSrWBwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090589;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5qJ6FKQXCY1u4pDvVDXzLP6flBTZoGRIdqgCbhAf9OU=;
	b=pobDfij1cp8GgSA6hGg0H9JXKlf7rPsDiUKDwkEEscF8t6v0MkCRCm0p6Nn2v7JHxNdC
	 0vYa7Q+IXkZDILIBQRmbKhX+T+jLUQFwSmsLGrgFYmmTCOIzQPuiU233PBJGR7syqiajm
	 FS0ENnPHHV8k+1RrggUTXCdIS/ceYGz1yKKdCeqtJByWc8iPxwXMZb/mooWm4lU1xc7hc
	 IUM3rThy2//Pq5sPFIHpbwMPvdX5u1aZd8Zmdz0RyqQg+BrYO/gDE6NJVJFMjYcqLP3rd
	 vICbcFePcab70ZMMZ8FYmaeIE7+nQlmVcA2Hv2Bh36bwFzY+0Qt5VilJZLUk2C3aflQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=GtTuHjI4;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B253606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 02:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B253606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=GtTuHjI4
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B1233A603839526, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796090583; bh=5qJ6FKQXCY1u4pDvVDXzLP6flBTZoGRIdqgCbhAf9OU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=GtTuHjI4GIRaYsLzhn6ZrpTBCX/lACOMb1UiWLU10V6Btshi1lUNUh+uUn1t53uJm
	 GxuzSLmoGx+igKaH9JmsWuqxgUV1f8QDQWYA+gSde+zWHQ8iWeu4a2Lhc00y4KGpMc
	 rKBBnT636AZanf3ultIf44NHaBX1CI0N2q3PZbEl9cqaFs3LpsbZQWoLyctN0u0Apv
	 jnKbcU4Btyue+D0hc9X9IhBAJ9gqQU7cyOHWNvArN9tpjo1gQiPiHLG7vebiBvPC5Q
	 SSgg1D33zgeBzC36+WSAfF77MbX4hoz0RouTz90uQ8RV63LeHXhVvFug2Cn9unaLBi
	 KY5TR0RcGlxxw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B1233A603839526
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 10:03:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:03:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:03:02 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 10:03:02 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: RE: [PATCH rtw-next] wifi: rtw89: 8922a: redo channel RFK on a bad
 DPK result
Thread-Topic: [PATCH rtw-next] wifi: rtw89: 8922a: redo channel RFK on a bad
 DPK result
Thread-Index: AQHde4Gkl+Il4QXrZkCYQX08Pr8Px7dBgQ+ggALG14CAAeLIMP//stmAgACHNnA=
Date: Tue, 1 Dec 2026 02:03:02 +0000
Message-ID: <c91c3a9e2f5b44c4a1983f245a350037@realtek.com>
References: <20261123193413.71430-1-pepe.schlehofer@gmail.com>
 <e743abd631724374b35f7789143c11e7@realtek.com>
 <20261129091753.6977-1-pepe.schlehofer@gmail.com>
 <31b6a0c046fc4d6ea53b967c965abca5@realtek.com>
 <20261130092941.27672-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261130092941.27672-1-pepe.schlehofer@gmail.com>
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

Sm9zZWYgU2NobGVob2ZlciA8cGVwZS5zY2hsZWhvZmVyQGdtYWlsLmNvbT4gd3JvdGU6DQo+IFBp
bmctS2UgU2hpaCA8cGtzaGloQHJlYWx0ZWsuY29tPiB3cm90ZToNCj4gPiBCeSB0aGUgd2F5LCBj
YW4geW91IHRyeSBzdGF0aW9uIG1vZGUgdG8gc2VlIGlmIGl0IGhhcyBzaW1pbGFyIHN5bXB0b20/
DQo+IA0KPiBPbiA1IEdIeiBjaGFubmVsIDM2IGluIHN0YXRpb24gbW9kZSwgcGF0aCBCIFRYQUdD
IHdhcyAweDMzIG9yDQo+IDB4MzQgaW4gYWxsIDQwIGNvbm5lY3Rpb24gYXR0ZW1wdHMuIEluIEFQ
IG1vZGUgZHVyaW5nIHRoZSBzYW1lDQo+IGJvb3QsIGl0IHdhcyAweDMzIG9yIDB4MzQgaW4gMzEg
b2YgNDAgc3RhcnQgYXR0ZW1wdHMsIDB4MjkgaW4gNywNCj4gYW5kIDB4MDAgaW4gMi4gSW4gdGhl
IGNoYW5uZWwgMzYgc3RhdGlvbiBydW4gdGhlIEFQIHdhcyBhIHNlY29uZA0KPiBhZGFwdGVyIGEg
ZmV3IGNlbnRpbWV0cmVzIGF3YXksIGFuZCB0aGUgQVAgcnVuIGhhZCBubyBjbGllbnQuIE9uDQo+
IGNoYW5uZWwgMTQ5LCBwYXRoIEIgVFhBR0Mgd2FzIDB4MzQgb3IgaGlnaGVyIGluIGJvdGggc3Rh
dGlvbiBtb2RlDQo+IGFuZCBhbiBlYXJsaWVyIEFQLW1vZGUgcnVuLg0KDQpDYW4gSSBzYXkNCg0K
ICAgICAgICAgICAgICAgICAgIGNoMzYgICAgICAgICAgICAgIGNoMTQ5DQpzdGF0aW9uIG1vZGUg
ICAgICAgZ29vZCAgICAgICAgICAgICAgZ29vZA0KQVAgbW9kZSAgICAgICAgICAgIE5HICAgICAg
ICAgICAgICAgIGdvb2QNCg0KDQo+IA0KPiBPbiA2IEdIeiBjaGFubmVsIDUgd2l0aCAxNjAgTUh6
IGJhbmR3aWR0aCwgaW4gc3RhdGlvbiBtb2RlDQo+IGNvbm5lY3RlZCB0byBhIHBob25lIGhvdHNw
b3QsIHBhdGggQiBUWEFHQyB3YXMgMHgzMCBvciAweDMxIGluDQo+IDggb2YgNDAgY29ubmVjdGlv
biBhdHRlbXB0cyBhbmQgMHgzOSBvciAweDM0IGluIHRoZSBvdGhlciAzMi4NCj4gVGhvc2UgOCBj
b25uZWN0aW9ucyBzdGlsbCBwYXNzZWQgdHJhZmZpYyBkdXJpbmcgYSBicmllZiB0ZXN0Lg0KDQpB
bmQsIA0KDQogICAgICAgICAgICAgICAgICAgY2gzNiAgICAgICAgICAgICAgY2gxNDkgICAgICA2
R0h6LWNoNQ0Kc3RhdGlvbiBtb2RlICAgICAgIGdvb2QgICAgICAgICAgICAgIGdvb2QgICAgICAg
Z29vZA0KQVAgbW9kZSAgICAgICAgICAgIE5HICAgICAgICAgICAgICAgIGdvb2QNCg0KSG93IGFi
b3V0IEFQIG1vZGUgb24gNkdIej8gDQooSSB0aGluayBpdCBuZWVkcyBsb2NhbCBwYXRjaDsgbWF5
YmUgeW91IGNhbiB0cnkgWzFdLCBidXQgSSBzdGlsbCBjb25zaWRlcg0KIHRoZSBwYXRjaHNldCkN
Cg0KWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXdpcmVsZXNzLzIwMjYxMTI5MTIw
NzQ0Ljg4MTc4LTEtcGVwZS5zY2hsZWhvZmVyQGdtYWlsLmNvbS8NCg0KPiANCj4gQmVmb3JlIGVh
Y2ggY29ubmVjdGlvbiBhdHRlbXB0IG9yIEFQIHN0YXJ0LCBJIGJyb3VnaHQgdGhlIHJhZGlvDQo+
IGRvd24gYW5kIGJhY2sgdXAuIFRoaXMgd2FzIHRoZSBpbi10cmVlIHJ0dzg5IGRyaXZlciBpbiBP
cGVuV3J0DQo+IG1haW4gd2l0aCBmaXJtd2FyZSAwLjM1LjgwLjMsIG5vdCB0aGUgbW9ycm93bnIg
ZHJpdmVyIGZyb20gbXkNCj4gcHJldmlvdXMgZW1haWwuIEkgY2FuIHNlbmQgdGhlIGxvZ3MgaWYg
eW91ciBSRksgZXhwZXJ0cyB3b3VsZA0KPiBsaWtlIHRvIHRha2UgYSBsb29rLg0KDQpUaGV5IGFy
ZSBzdGlsbCBpbiBkaXNjdXNzaW9uLiANCg0KQnV0LCB0aGV5IGFza2VkIG1lIGlmIEkgY2FuIHJl
cHJvZHVjZSB0aGUgc3ltcHRvbSB5b3UgZW5jb3VudGVyZWQsIHNvDQpJIHBsYW4gdG8gcHJlcGFy
ZSB0aGUgZW52aXJvbm1lbnQuIA0KDQpDb3VsZCB5b3Ugc2hhcmUgeW91ciBob3N0cGFkIGNvbmZp
Z3VyYXRpb24gYW5kIHRoZSBzY3JpcHQgdG8gY2hlY2sNCmJhZCBEUEs/IFRoZW4gSSBjYW4gYnVp
bGQgdGhlIGVudmlyb25tZW50IHF1aWNrbHkuIA0KDQpJIGhhdmUgb25seSBSVEw4OTIyQUUgKFBD
SSkgb24gbXkgaGFuZC4gU28gSSdkIHdhbnQgdG8ga25vdyBpZiB5b3UNCnRlc3RlZCBSVEw4OTIy
QUUgdG9vPyBJZiBub3QsIEkgd2lsbCB0cnkgdG8gYm9ycm93IGEgUlRMODkyMkFVIGZyb20NCm90
aGVyIHRlYW0uDQoNCkJ5IHlvdXIgdGVzdCByZXN1bHRzLiBJdCBsb29rcyBsaWtlIHN0YXRpb24g
bW9kZSB3b3JrIHdlbGwuIEknbQ0KdGhpbmtpbmcgd2hhdCB0aGV5IGFyZSBkaWZmZXJlbnQ/IA0K
DQpQaW5nLUtlDQoNCg==
