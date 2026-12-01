Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088138;
	b=vlbRz0n3vAh6O4xxtFnTvnxDS5iACd+dzeLaifpqRVJtPhVuVt047fQlX5o+A7wn+4YJ
	 up89z1+W4VNIyjFWg3pl7NTdhZBQBYu1rGEiTX4YkL58SsdvuSmdPUZ+KdNULWvdzQDCd
	 3gCEMXXNAs9UbY24oMeuePV3k4v7ka9iyQTw80wEXr22jQkN95hsKdPeTBHyETDInN8ER
	 SVfCNF6TEj8KjPljHJF8ts1glefzDs0DCX7WSP+u259VCYeXM9HJC6OvNngUMQrQYC0Zb
	 2TOFdskxyWB0hq/BLJXxxKwaSeNLccdJ64/sCEFUeGKiFJiQ1Y2QF0hFX4B5S3QnR5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088138;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:x-originating-ip:Content-Type:MIME-Version;
	bh=CwwQJGcjOWgrpQjThGcD6kMujyGEGX508IBs+rsBLlw=;
	b=E69URlwW50lRD2XAEMUaTMGy8qk6wmHjo5q/gj0ihrA0H13NOeFohEPz273BTPnR/n4K
	 f0GDyZ8sNAYZHMBmKEdmkN1dq+RjHWzjNLd16tLiZf4DCuMLLnt32et2SHyc5gckmjgDf
	 c1Ee3UUnbgZyEvVCrvaq637N0xJJ+afOBU91nhkUFg+OvMfX7Qz0T8lZKgNEUuxhweEZE
	 c5QseWVKruq5iDiRAZAOZdmj8tdWJlGNgxFRPLeUEzGqEyKvgY6ehrC7vLs/10zVbkYse
	 GZEKS6WN8AfgU8LfTwDXKLsImrBG8UCA+kknJJYU39ZForQBAqEUGFMk3dg9Pd8MouA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=B72hHlgY;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D70606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 01:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=B72hHlgY
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B11M66103813501, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796088126; bh=CwwQJGcjOWgrpQjThGcD6kMujyGEGX508IBs+rsBLlw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version;
	b=B72hHlgYd6zr2I3IruNZObK4rToraVz1o1bpQwXX+LzGyLyLzBou7PAf9fArUMbdm
	 N/RPqg53obQUzVPS7XO722XUxtSdxfVTNdjf60naFRk4erOWliCos7X00LvkYYvqe4
	 BaTna6HACkR0W+moKaYoof+9pTTEQmGY326diq5Lt1BTUFSW6kKBfOYsRvNPCtgLH7
	 Svy6Z/RsvtXNbkMJyyCQCAb/Uet1IV7O9BLrE3qZGJX/9sweLDMbuvQXNdjD3q5RMh
	 0r1dNyuQYKfOvfkUT8id9mm/LRoFovkAuAIvNIRnTh5LljM6azi2FrDQHZtjsEkpWi
	 d5sYyEYrcPH4A==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B11M66103813501
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 09:22:06 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 09:22:06 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 09:22:06 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 09:22:06 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Dimitar Kosev <buboleck@gmail.com>
CC: Chris Vitalos <cvitalos@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "rtl8821cerfe2@gmail.com"
	<rtl8821cerfe2@gmail.com>
Subject: RE: rtw89_8852bte (RTL8852BE-VT): recurring SER
 0x1000/0x4000/0x1001/0x1002 on fw 0.29.122.1/.2; question on
 rtw8852bt_fw-1.bin
Thread-Topic: rtw89_8852bte (RTL8852BE-VT): recurring SER
 0x1000/0x4000/0x1001/0x1002 on fw 0.29.122.1/.2; question on
 rtw8852bt_fw-1.bin
Thread-Index: AQHdcvZyezorIXmrF0q/5jdQlxC1rrdHfnAQ
Date: Tue, 1 Dec 2026 01:22:06 +0000
Message-ID: <dcd65b8db14a48b2a6669d42be29937c@realtek.com>
References: <CAHG2zsxXDV1sfYdKzt5W7iWBj=QriJTJK4=eqSsGzXHAX-PyJw@mail.gmail.com>
In-Reply-To: <CAHG2zsxXDV1sfYdKzt5W7iWBj=QriJTJK4=eqSsGzXHAX-PyJw@mail.gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
X-MS-Has-Attach: yes
Content-Type: multipart/mixed;
	boundary="_002_dcd65b8db14a48b2a6669d42be29937crealtekcom_"
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--_002_dcd65b8db14a48b2a6669d42be29937crealtekcom_
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64

RGltaXRhciBLb3NldiA8YnVib2xlY2tAZ21haWwuY29tPiB3cm90ZToNCj4gSSBnb3QgYW5vdGhl
ciBkdW1wLCB0aGlzIHRpbWUgdGhlIHdpZmkgY29tcGxldGVseSBsb2NrZWQgdXAgYW5kIEkgaGFk
DQo+IHRvIHJlYm9vdCwgYXR0YWNoZWQgdGhlIGRtZXNnIGR1bXAuDQoNClBsZWFzZSBhZGRpdGlv
bmFsbHkgYXBwbHkgYXR0YWNoZWQgYnVnIHBhdGNoIGFuZCBzZWUgaWYgaXQgYmVjb21lcyBiZXR0
ZXIuDQpJZiBub3QsIHBsZWFzZSBzaGFyZSBkdW1wIGFzIGJlZm9yZS4gDQoNClRoYW5rcw0KUGlu
Zy1LZQ0KDQoNCg==

--_002_dcd65b8db14a48b2a6669d42be29937crealtekcom_
Content-Type: application/octet-stream;
	name="0001-wifi-rtw89-clear-reports.patch"
Content-Description: 0001-wifi-rtw89-clear-reports.patch
Content-Disposition: attachment;
	filename="0001-wifi-rtw89-clear-reports.patch"; size=1106;
	creation-date="Tue, 01 Dec 2026 01:20:57 GMT";
	modification-date="Tue, 01 Dec 2026 01:06:37 GMT"
Content-Transfer-Encoding: base64

RnJvbSBkZGYyZDhjNTBjMWRiOThjMGFiYzIyZmJjNzY1YmMwMzAwMjNiZTcxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4KRGF0
ZTogVHVlLCAxIERlYyAyMDI2IDA5OjA2OjE3ICswODAwClN1YmplY3Q6IFtQQVRDSF0gd2lmaTog
cnR3ODk6IGNsZWFyIHJlcG9ydHMKClNpZ25lZC1vZmYtYnk6IFBpbmctS2UgU2hpaCA8cGtzaGlo
QHJlYWx0ZWsuY29tPgotLS0KIGRyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvbWFj
LmMgfCA4ICsrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspCgpkaWZmIC0t
Z2l0IGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS9tYWMuYyBiL2RyaXZlcnMv
bmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvbWFjLmMKaW5kZXggNTk4Y2U1ZTkzYWQ3Li4xMzIx
NDM0ZDRhYTAgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkv
bWFjLmMKKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS9tYWMuYwpAQCAt
NTEzOSw2ICs1MTM5LDE0IEBAIGludCBydHc4OV9tYWNfcG9ydF91cGRhdGUoc3RydWN0IHJ0dzg5
X2RldiAqcnR3ZGV2LCBzdHJ1Y3QgcnR3ODlfdmlmX2xpbmsgKnJ0d3ZpCiAJcnR3ODlfbWFjX3Bv
cnRfY2ZnX2Jjbl9lYXJseShydHdkZXYsIHJ0d3ZpZl9saW5rKTsKIAlydHc4OV9tYWNfcG9ydF9j
ZmdfYmNuX3Bzcl9ycHQocnR3ZGV2LCBydHd2aWZfbGluayk7CiAKKwlwcmludGsoImNsZWFyIFJQ
VFxuIik7CisJcnR3ODlfd3JpdGUzMl9jbHIocnR3ZGV2LCAweEM0MDAsIEJJVCgxKSk7CisJcnR3
ODlfd3JpdGUzMl9jbHIocnR3ZGV2LCAweEM0NDAsIEJJVCgxKSk7CisJcnR3ODlfd3JpdGUzMl9j
bHIocnR3ZGV2LCAweEM0ODAsIEJJVCgxKSk7CisJcnR3ODlfd3JpdGUzMl9jbHIocnR3ZGV2LCAw
eEM0QzAsIEJJVCgxKSk7CisJcnR3ODlfd3JpdGUzMl9jbHIocnR3ZGV2LCAweEM1MDAsIEJJVCgx
KSk7CisJcnR3ODlfd3JpdGUzMl9jbHIocnR3ZGV2LCAweEM2NjAsIEJJVCg4KSk7CisKIAlyZXR1
cm4gMDsKIH0KIAotLSAKMi41My4wCgo=

--_002_dcd65b8db14a48b2a6669d42be29937crealtekcom_--
