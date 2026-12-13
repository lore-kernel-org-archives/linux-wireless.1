Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128380;
	b=iwL5HX66lzPLNZBYVxC24xMuNPl4EalbHOOWd0iSHOAjbrobOxF2vdX1Kz4KQpT7jDkF
	 sYoBhkaC9oV82MX4qT3rlJExmQ176Fv7bbfsMXky8ByzB9MRQ0rVnqu8ZgnequuWhDHEa
	 IbonfuFGKZBgaTtdYoyDLl0qYeu/0fPT3arQau81Vzo6z0/6y0Pr8z6k2C9b2yJqOODId
	 JeUsKSPO7xIzPIjsNzkKBBuEiGTjTE+qcQ3WtFc18Mxt7fUr04ldL8QexJ/loCFTUSsua
	 K82f7pOz5ZLwAttopjsWONzlwWDeb+dIrgg8wdwfhZsNPSo5dqW7NAmzYQqtctdoObw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128380;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=lAN63U9lQ7iZZjHvJfmCw86JHwifQWheLzZ+TRKuer0=;
	b=P4utCco4uvmwHjwIqcgh+Dbw4atg/HOUKJ1iUhRpPmP3Irsj/HGTMsTV4wwhHECa8xt9
	 Vap3/80U2wMOLPU7hXPIOWhaNnfeU8jMyY7ojxFUZ7MIO8wn/d1FP8tB11YqAjFen5UU4
	 3oIV2YuiGmR7c3pMb4mb8+VBZ9+4wqRgBl8i/7Pf2ElKIHeTl+43KM/uxvvSf1kBHI4XQ
	 A1eZ6tEMOHqzjUNoblu82v2r9bD0fHHdGldiA3wzkwUrq4BitAplfPJ+jZBSbshe38+pO
	 8X5KaAPkKBs/a2OjxiStsn852gIjfpPq4vQh6VTGkM6b777MiWbu1+4uwKGXo39HZHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=EHIjBG8+;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBC0606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 02:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=EHIjBG8+
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD2JXIN01907549, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797128373; bh=lAN63U9lQ7iZZjHvJfmCw86JHwifQWheLzZ+TRKuer0=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=EHIjBG8+FMeTH50vtPbmticao1FjASveoQDBkaLAyMTfuwrsxKEInOpQN44BnLQZa
	 zXS/NdbpIwV+/jB45CpxkFWB75otprK8zjgRJK/FcZJQ8IFTnGAPrurhu+qSyWnnnL
	 41Bf14Jd1tRblOb0Zxr8ewbafGVI/wxEUH6CpwwryJD341RMY9rYUlhPBhfIFFpw4g
	 pTbzoaGljQe5fKU90lpXV49uPmiOCCZ/jlADE5qWRIRfyuvlPJrO1vJorsGJoAIdpC
	 hxVNtqcbDbcaBblaRLjADFD2qZnJFFml9FwFqZFI3clsUFEK0rE+MDciUoV0BVgvLC
	 1R6VOHjy3Z1jw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD2JXIN01907549
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 10:19:33 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:19:33 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:19:33 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 10:19:33 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "maoyixie.tju@gmail.com" <maoyixie.tju@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "Martin
 Blumenstingl" <martin.blumenstingl@googlemail.com>
Subject: RE: [PATCH rtw-next] wifi: rtw88: sdio: reject RX requests larger
 than the RX FIFO
Thread-Topic: [PATCH rtw-next] wifi: rtw88: sdio: reject RX requests larger
 than the RX FIFO
Thread-Index: AQHdhuj7AOp5qvH//EO/DHWfu9vU2LdaQtYg
Date: Sun, 13 Dec 2026 02:19:33 +0000
Message-ID: <0d5da4df1ea441e2b1a4ace62308acb7@realtek.com>
References: <20261208-rtw88-sdio-rx-len-v1-1-dcaca0b3067a@gmail.com>
In-Reply-To: <20261208-rtw88-sdio-rx-len-v1-1-dcaca0b3067a@gmail.com>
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
b20+DQo+IA0KPiBBIGZhaWxlZCAzMi1iaXQgcmVhZCBvZiBSRUdfU0RJT19SWDBfUkVRX0xFTiBy
ZXR1cm5zIDB4ZmZmZmZmZmYuIFRoaXMNCj4gbGVuZ3RoIHdyYXBzIHRvIDAgd2hlbiBhbGlnbmVk
LiBUaGUgUlggcGF0aCB0aGVuIHBhcnNlcyBzdGFsZSBieXRlcyBvZg0KPiBhbiBlbXB0eSBza2Ig
YXMgUlggZGVzY3JpcHRvcnMgYW5kIGNhbiByZWFkIHVwIHRvIGFib3V0IDExIEtCIHBhc3QgaXQu
DQo+IA0KPiBPbiBhIGNhcmQgd2l0aG91dCBtdWx0aS1ibG9jayBzdXBwb3J0LCBhIHJlcG9ydGVk
IGxlbmd0aCBzdWNoIGFzDQo+IDB4ZmZmZmZmYzAgd3JhcHMgaW4gdGhlIHNrYiBhbGxvY2F0aW9u
IGluc3RlYWQuIFRoZSByZWFkIGZyb20gdGhlIGNhcmQNCj4gdGhlbiB3cml0ZXMgcGFzdCB0aGUg
c21hbGwgc2tiLg0KPiANCj4gUmVqZWN0IGEgcmVxdWVzdCBsYXJnZXIgdGhhbiB0aGUgUlggRklG
Ty4gQSB2YWxpZCByZXF1ZXN0IHNob3VsZCBmaXQNCj4gaW4gdGhlIEZJRk8uDQo+IA0KPiBGb3Vu
ZCB3aXRoIGEgQ29kZVFMLWJhc2VkIHN0YXRpYyBhbmFseXNpcyB0b29sIHRoYXQgd2UgYXJlIGRl
dmVsb3BpbmcuDQo+IFJlcHJvZHVjZWQgaW4gYSB1c2Vyc3BhY2UgaGFybmVzcyB1bmRlciBBZGRy
ZXNzU2FuaXRpemVyLiBOb3QgdGVzdGVkIG9uDQo+IGhhcmR3YXJlLg0KPiANCj4gRml4ZXM6IDY1
MzcxYTNmMTRlNyAoIndpZmk6IHJ0dzg4OiBzZGlvOiBBZGQgSENJIGltcGxlbWVudGF0aW9uIGZv
ciBTRElPIGJhc2VkIGNoaXBzZXRzIikNCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4g
Q28tZGV2ZWxvcGVkLWJ5OiBLYWl4dWFuIExpIDxrYWl4dWFuLmxpQG50dS5lZHUuc2c+DQo+IFNp
Z25lZC1vZmYtYnk6IEthaXh1YW4gTGkgPGthaXh1YW4ubGlAbnR1LmVkdS5zZz4NCj4gU2lnbmVk
LW9mZi1ieTogTWFveWkgWGllIDxtYW95aXhpZS50anVAZ21haWwuY29tPg0KDQpBY2tlZC1ieTog
UGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+DQoNCg0K
