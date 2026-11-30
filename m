Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024632;
	b=HAee02fEpruaK6+L0wMYeYHiteFGOw+3WvhQglKPugMKzL0LM2r8f/jAuT7NCtBe2BVY
	 H/Pg8ACklXh4q4/bjIm4wXyq/fPIAjUwurdYGqlcA2Y9WM8Lv4Sb83E0hIprMEWmE0lP5
	 i6dIZnve3NDurQRgcNV2kXbg8gk2iV+6ZP6UerXp+Yz+1qzWK98WzanUT38551yaMRTwo
	 hkyb5rXTbEmr6Nhr35E2Ly6GUhCKv+mDyCl5OIxrqy9qoXx+ixejTc91LbuAw1hvG0x94
	 DUv4MBz78Il889mc3WYhcsIigF9VQa7RevD4MjI6069r1NYYYy4Uf6ymeOH862noeIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024632;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:x-originating-ip:Content-Type:MIME-Version;
	bh=NWmEBJFNE2q+Q7D3D+kq7HnbZRJDpynD6Lls25DOKKg=;
	b=MmvO1ojd+VIhiDOAo2HMfH+qkT1iGUvLSUA4o0BcDj911eI+UJL+gy2WNlS9WnmzK87E
	 XTCj1Cwwrb5QIcS9GovRHPSVn1VtaIQqFnmaCVEmq/WFw8nHqBpVnXnp9pKxscURW41QL
	 3rbCkb1Ys9y6dFYCcxZE2o2qpdEH9+rdYZ0q+l2XSYo+x/p8UN/TxeM/NPf8eenfBbqxH
	 jAYstqMpUFWiApzY+whihv9a5v6KTtyp3sVsrdeGDhl/PG1XM9aN8GOFkL3mfOPUMwQCd
	 PKY7VZtG66FtnC+3PIpBFTgznMaqPmIXaQA39gTerWeizxXqUYCl+kZfUkiRaJBy5zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rrBYQ179;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D840F606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 07:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D840F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rrBYQ179
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU7hdeR73164265, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796024619; bh=NWmEBJFNE2q+Q7D3D+kq7HnbZRJDpynD6Lls25DOKKg=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version;
	b=rrBYQ1792kAi7eQeaxlw/Vy6mPApP51NcSRcrWr+R7nP7Mku0Fq7vXrTzOy4PYMJ6
	 W4KFiO9Pc+DiliiEfT7VdMzHuw9KFTpg1frUcdECvgpJcQa/fZDdMoxh99pxXvYMQW
	 CozvuYmc02K6KHEl8zRnxvkzHMet38y9rQwfPWrwAIjPrlI9nUv7OEr3uW8wDiE2xm
	 GUv9wJVoxSs7tqXD4JKEQus1KR0UY23xvGbAma9CbKJTMKEUBZUYJyrJaT0jTelACs
	 0GVJEZKo6TQp10wAtXEEPIHFXODZJ19xpf0pSjFTm4c1sHMD9fPacyiLDD8pO1bFiX
	 oxNd4IVLdHA9A==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU7hdeR73164265
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 15:43:39 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 15:43:39 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 15:43:39 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 15:43:39 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Janderland <janderland@proton.me>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: wifi: rtw89: 8852ce: firmware crash with v0.27.138.1
Thread-Topic: wifi: rtw89: 8852ce: firmware crash with v0.27.138.1
Thread-Index: AQHdf11RcRPZSO85CU+XdeOQsWZIfbdGPZNA
Date: Mon, 30 Nov 2026 07:43:38 +0000
Message-ID: <57e439acf2f242658a24218ce0749b43@realtek.com>
References: <aMbkCjwx2a_a2S2WTeeGSBqtBdcoMBQllfpHQHMj8uNfjhmnLdZWoK8cNQqvMtoOLaUmMfpfa7-kRZmlX7-oE1gF93yUNDgs6-QKPE2AVqM=@proton.me>
In-Reply-To: <aMbkCjwx2a_a2S2WTeeGSBqtBdcoMBQllfpHQHMj8uNfjhmnLdZWoK8cNQqvMtoOLaUmMfpfa7-kRZmlX7-oE1gF93yUNDgs6-QKPE2AVqM=@proton.me>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
X-MS-Has-Attach: yes
Content-Type: multipart/mixed;
	boundary="_002_57e439acf2f242658a24218ce0749b43realtekcom_"
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--_002_57e439acf2f242658a24218ce0749b43realtekcom_
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64

SmFuZGVybGFuZCA8amFuZGVybGFuZEBwcm90b24ubWU+IHdyb3RlOg0KPiBIaSwNCj4gQWZ0ZXIg
dXBncmFkaW5nIGxpbnV4LWZpcm13YXJlLXJlYWx0ZWsgZnJvbSAyMDI2MTAxOSB0byAyMDI2MTEy
NCBvbg0KPiBBcmNoIExpbnV4LCBteSBSVEw4ODUyQ0UgKEF6dXJlV2F2ZSBzdWJzeXN0ZW0pIGZp
cm13YXJlIGNyYXNoZXMuDQo+IA0KPiBLZXJuZWw6IDcuMy42LWFyY2gxLTENCj4gQmFkIGZpcm13
YXJlOiB2MC4yNy4xMzguMQ0KPiBHb29kIGZpcm13YXJlOiAwLjI3LjEyOS40DQo+IA0KPiBEb3du
Z3JhZGluZyB0byAyMDI2MTAxOSByZXN0b3JlcyBXaUZpLiBJdCBzZWVtcyBzdGFibGUgZm9yIG1v
cmUgdGhhbiAyNCBob3Vycy4NCj4gDQo+IEFmdGVyIHRoZSBkb3duZ3JhZGUsIHRoZSBjYXJkIHdh
cyBtaXNzaW5nIGZyb20gdGhlIFBDSSBidXMgdW50aWwgSSBmdWxseSByZW1vdmVkIEFDIHBvd2Vy
Lg0KPiANCj4gUmVsZXZhbnQgZG1lc2c6DQo+IFsgIDkwMy41Mjg0MjFdIGllZWU4MDIxMSBwaHkw
OiBIYXJkd2FyZSByZXN0YXJ0IHdhcyByZXF1ZXN0ZWQNCj4gWyAgOTA1LjgwNjEyMV0gcnR3ODlf
ODg1MmNlIDAwMDA6MDg6MDAuMDogRlcgc3RhdHVzID0gMHhjYjAwMTIyOA0KPiBbICA5MDUuODA2
MTMxXSBydHc4OV84ODUyY2UgMDAwMDowODowMC4wOiBGVyBCQURBRERSID0gMHgwDQo+IFsgIDkw
NS44MDYxMzVdIHJ0dzg5Xzg4NTJjZSAwMDAwOjA4OjAwLjA6IEZXIEVQQy9SQSA9IDB4MjAxNDhi
YjINCj4gWyAgOTA1LjgwNjEzOF0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogRlcgTUlTQyA9
IDB4MA0KPiBbICA5MDUuODA2MTQxXSBydHc4OV84ODUyY2UgMDAwMDowODowMC4wOiBSX0FYX0hB
TFRfQzJIID0gMHgzMDAwMDAzNg0KPiBbICA5MDUuODA2MTQ0XSBydHc4OV84ODUyY2UgMDAwMDow
ODowMC4wOiBSX0FYX0hBTFRfQzJIX0NUUkwgPSAweDANCj4gWyAgOTA1LjgwNjE0N10gcnR3ODlf
ODg1MmNlIDAwMDA6MDg6MDAuMDogUl9BWF9IQUxUX0gyQyA9IDB4MA0KPiBbICA5MDUuODA2MTQ5
XSBydHc4OV84ODUyY2UgMDAwMDowODowMC4wOiBSX0FYX0hBTFRfSDJDX0NUUkwgPSAweDANCj4g
WyAgOTA1LjgwNjE1Ml0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogUl9BWF9TRVJfREJHX0lO
Rk8gPSAweDANCj4gWyAgOTA1LjgwNjE1OF0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogW0VS
Ul1mdyBQQyA9IDB4MjAxNTBiNmENCj4gWyAgOTA1LjgwNjE3Ml0gcnR3ODlfODg1MmNlIDAwMDA6
MDg6MDAuMDogW0VSUl1mdyBQQyA9IDB4MjAxNTBiNmENCj4gWyAgOTA1LjgwNjE4NV0gcnR3ODlf
ODg1MmNlIDAwMDA6MDg6MDAuMDogW0VSUl1mdyBQQyA9IDB4MjAxNTBiNmENCj4gWyAgOTA1Ljgw
NjE5OF0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogW0VSUl1mdyBQQyA9IDB4MjAxNTBiNmEN
Cj4gWyAgOTA1LjgwNjIxMl0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogW0VSUl1mdyBQQyA9
IDB4MjAxNTBiNmENCj4gWyAgOTA1LjgwNjIyNV0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDog
W0VSUl1mdyBQQyA9IDB4MjAxNTBiNmENCj4gWyAgOTA1LjgwNjIzOV0gcnR3ODlfODg1MmNlIDAw
MDA6MDg6MDAuMDogW0VSUl1mdyBQQyA9IDB4MjAxNTBiNmENCj4gWyAgOTA1LjgwNjI1Ml0gcnR3
ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogW0VSUl1mdyBQQyA9IDB4MjAxNTBiNmENCj4gWyAgOTA1
LjgwNjI2Nl0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogW0VSUl1mdyBQQyA9IDB4MjAxNTBi
NmENCj4gWyAgOTA1LjgwNjI3OV0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogW0VSUl1mdyBQ
QyA9IDB4MjAxNTBiNmENCj4gWyAgOTA1LjgwNjI5Ml0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAu
MDogW0VSUl1mdyBQQyA9IDB4MjAxNTBiNmENCj4gWyAgOTA1LjgwNjMwNl0gcnR3ODlfODg1MmNl
IDAwMDA6MDg6MDAuMDogW0VSUl1mdyBQQyA9IDB4MjAxNTBiNmENCj4gWyAgOTA1LjgwNjMxOV0g
cnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogW0VSUl1mdyBQQyA9IDB4MjAxNTBiNmENCj4gWyAg
OTA1LjgwNjMzMl0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogW0VSUl1mdyBQQyA9IDB4MjAx
NTBiNmENCj4gWyAgOTA1LjgwNjM0Nl0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogW0VSUl1m
dyBQQyA9IDB4MjAxNTBiNmENCj4gWyAgOTA1LjgwNjM1OF0gcnR3ODlfODg1MmNlIDAwMDA6MDg6
MDAuMDogU0VSIGNhdGNoZXMgZXJyb3I6IDB4NDAwMA0KPiBbICA5MDUuODUzMjg1XSBydHc4OV84
ODUyY2UgMDAwMDowODowMC4wOiBmaXJtd2FyZSBmYWlsZWQgdG8gYWNrIGZvciBsZWF2aW5nIHBz
IG1vZGUNCj4gWyAgOTA1Ljg1MzI4OF0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogU0VSIGNh
dGNoZXMgZXJyb3I6IDB4NDAwMA0KPiBbICA5MDUuODY4MDg0XSBydHc4OV84ODUyY2UgMDAwMDow
ODowMC4wOiBjMmggcmVnIHRpbWVvdXQNCj4gWyAgOTA1LjkxODM5N10gcnR3ODlfODg1MmNlIDAw
MDA6MDg6MDAuMDogcnR3ODk6IGZhaWxlZCB0byBsZWF2ZSBscHMgc3RhdGUNCj4gWyAgOTA1Ljk2
ODE5MF0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogZmlybXdhcmUgZmFpbGVkIHRvIGFjayBm
b3IgbGVhdmluZyBwcyBtb2RlDQo+IFsgIDkwNS45NjgxOTJdIHJ0dzg5Xzg4NTJjZSAwMDAwOjA4
OjAwLjA6IFNFUiBjYXRjaGVzIGVycm9yOiAweDQwMDANCj4gWyAgOTA1Ljk4Mjk2NV0gcnR3ODlf
ODg1MmNlIDAwMDA6MDg6MDAuMDogYzJoIHJlZyB0aW1lb3V0DQo+IFsgIDkwNS45ODI5NjZdIHJ0
dzg5Xzg4NTJjZSAwMDAwOjA4OjAwLjA6IFNFUiBjYXRjaGVzIGVycm9yOiAweDQwMDANCj4gWyAg
OTA2LjAzMzI4OF0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAuMDogcnR3ODk6IGZhaWxlZCB0byBs
ZWF2ZSBscHMgc3RhdGUNCj4gWyAgOTA2LjAzMzI5MF0gcnR3ODlfODg1MmNlIDAwMDA6MDg6MDAu
MDogU0VSIGNhdGNoZXMgZXJyb3I6IDB4NDAwMA0KPiANCg0KWy4uLl0NCg0KPiANCj4gSWYgdGhl
cmUgaXMgYW55IG90aGVyIGluZm9ybWF0aW9uIEkgY2FuIHByb3ZpZGUsIEknZCBiZSBoYXBweSB0
byBoZWxwLg0KDQpQbGVhc2UgYXBwbHkgYXR0YWNoZWQgcGF0Y2ggdG8gY29sbGVjdCByZWdpc3Rl
cnMgMHg1MTh+MHg1MzQsIGFuZCByZXBvcnQNCnRoZSBkbWVzZyBsaWtlIGFib3ZlIChvciBmdWxs
IGRtZXNnKS4gDQoNClBpbmctS2UNCg0K

--_002_57e439acf2f242658a24218ce0749b43realtekcom_
Content-Type: application/octet-stream;
	name="0001-RFT-dump-0x518-to-0x534-when-SER.patch"
Content-Description: 0001-RFT-dump-0x518-to-0x534-when-SER.patch
Content-Disposition: attachment;
	filename="0001-RFT-dump-0x518-to-0x534-when-SER.patch"; size=1037;
	creation-date="Mon, 30 Nov 2026 07:41:22 GMT";
	modification-date="Mon, 30 Nov 2026 07:34:48 GMT"
Content-Transfer-Encoding: base64

RnJvbSAxNTI2ODE1YjZiZjVlN2Q1MDk1Zjc4NjJmMjRlY2U0ZGIxZThmMWVmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4KRGF0
ZTogTW9uLCAzMCBOb3YgMjAyNiAxNTozNDoyNCArMDgwMApTdWJqZWN0OiBbUEFUQ0hdIFtSRlRd
IGR1bXAgMHg1MTggdG8gMHg1MzQgd2hlbiBTRVIKClNpZ25lZC1vZmYtYnk6IFBpbmctS2UgU2hp
aCA8cGtzaGloQHJlYWx0ZWsuY29tPgotLS0KIGRyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsv
cnR3ODkvZncuYyB8IDQgKysrKwogMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKQoKZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvZncuYyBiL2RyaXZl
cnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvZncuYwppbmRleCA4OTU1OTQ1NGViZTIuLjgy
NjRmMThlNjg0MiAxMDA2NDQKLS0tIGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4
OS9mdy5jCisrKyBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvZncuYwpAQCAt
OTg5NCw2ICs5ODk0LDEwIEBAIHZvaWQgcnR3ODlfZndfc3RfZGJnX2R1bXAoc3RydWN0IHJ0dzg5
X2RldiAqcnR3ZGV2KQogCQlyZXR1cm47CiAJfQogCisJZm9yICh1MzIgYWRkciA9IDB4NTE4OyBh
ZGRyIDw9IDB4NTM0OyBhZGRyICs9IDQpIHsKKwkJcnR3ODlfaW5mbyhydHdkZXYsICIweCV4ID0g
MHglMDh4XG4iLCBhZGRyLCBydHc4OV9yZWFkMzIocnR3ZGV2LCBhZGRyKSk7CisJfQorCiAJcnR3
ODlfaW5mbyhydHdkZXYsICJGVyBzdGF0dXMgPSAweCV4XG4iLCBydHc4OV9yZWFkMzIocnR3ZGV2
LCBSX0FYX1VETTApKTsKIAlydHc4OV9pbmZvKHJ0d2RldiwgIkZXIEJBREFERFIgPSAweCV4XG4i
LCBydHc4OV9yZWFkMzIocnR3ZGV2LCBSX0FYX1VETTEpKTsKIAlydHc4OV9pbmZvKHJ0d2Rldiwg
IkZXIEVQQy9SQSA9IDB4JXhcbiIsIHJ0dzg5X3JlYWQzMihydHdkZXYsIFJfQVhfVURNMikpOwot
LSAKMi41My4wCgo=

--_002_57e439acf2f242658a24218ce0749b43realtekcom_--
