Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865896;
	b=fgLsUeFFg8W1YTYUY7XJmx21QOisEE8WD+GP7F01mkA4oWi5Sja/IMGOB0nzGKrxHJgq
	 wJwzGb0n+eGK70Ew30/eA8WobnH4ucsP858HEekkSNlmi4DUGzIiCvf6DDS64M+MM0kIT
	 gkg6/dHJ5IztJd3LKF07ZLvgiAAdUG0g2zoAVmJyU2af4tPbR5ZUzJKanaEq3VOJOsGQQ
	 u0PQdV2sGzB0viHCSf3a/YaEEANdQW0JBUMrWXG/J/po1LunQnSdMD3gVfE5v+hUsCKNa
	 5YDMetlkKdubVKkm84i0Rp1pDNN2o5oVbfsVlYA4VbwiOAano8fciqyaXAjG84WVK/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865896;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=PL0uXMVycYFT003atFJoIKx+cI3N2PSXVqTbY7xpdoE=;
	b=tRyzYln4qQ4Tux/QIBz4HzGf4rS8XMjJU1xboWcxNfv8EFhqLV3Z8Lv7bTDkaHqExSn7
	 q9XwmcCwQ8Yst+KdA1Vqkh3Sb+jrDfH+VOPozzMH3QawO+DwhvmkqdRoVg84F8nqF1sJe
	 z6wIzXkXy7k1g+uTZH3/EHmCFq7gBgRn9g1ZU1swqLrWnsQ6TCWzhnI12HbExlooTD224
	 j+BWjtcuWiMYfkMdHT+n9hrihr2HTU1fH+3V1/W11B7EMtBSIvbyim1vFXiK/aYg62Arp
	 SAGw0pKvDcXsjNHS0XRtUbFciHyrZCmerAgEIHZl7Suy8rImHxpB996gBTfcT87livA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=a9SwufSi;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2529A606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 01:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2529A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=a9SwufSi
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA1ObKfA3189360, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796865877; bh=PL0uXMVycYFT003atFJoIKx+cI3N2PSXVqTbY7xpdoE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=a9SwufSiDX+5Yc31E43jpXL6eZCZMEhoPN5uHeuj+XMysMzTr1xHk9gbAFCjvJjdF
	 bQNmG89b67Hr3b3V5EUTOlN6K0UsENXlcmSv0O10FR3kpnYLJA8d2yiLP8j+2RqsVd
	 3m6QownTFIrnuE7pXiGQyBOXKr9VP+M0FERRXahOu48w/0KbvOaX/s+1SddUNS/kuD
	 qBfbNzIAf9sZwD3J78rdrROs59KY6SV1i6NV/3bMQ2OCz+VJLSJ0EwJ00w3WAD0HiA
	 1vK+IV3ScMI2oGCxt7aRFyPcOOvPViYFvMJSMlo0iyD4UDDw2IdVcPZr/jFUSDvuzX
	 Kw9IdkpNDvb+A==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA1ObKfA3189360
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 09:24:37 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 09:24:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 09:24:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 10 Dec 2026 09:24:37 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alex Novak <neur-alx@agentmail.to>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"rtl8821cerfe2@gmail.com" <rtl8821cerfe2@gmail.com>, "luka.gejak@linux.dev"
	<luka.gejak@linux.dev>, "christianshewitt@gmail.com"
	<christianshewitt@gmail.com>
Subject: RE: [PATCH rtw-next v2 10/10] wifi: rtw88: add 8189es SDIO driver
Thread-Topic: [PATCH rtw-next v2 10/10] wifi: rtw88: add 8189es SDIO driver
Thread-Index: AQHdh+CotpYXc0ylS0a63bX5fR9B3LdVeR/A
Date: Thu, 10 Dec 2026 01:24:37 +0000
Message-ID: <d160fac0f1a34ab0af85d68fcd61d832@realtek.com>
References: <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
 <010001a25ada23b5-133823ef-08fb-459f-9390-2ead63e7044c-000000@email.amazonses.com>
In-Reply-To: <010001a25ada23b5-133823ef-08fb-459f-9390-2ead63e7044c-000000@email.amazonses.com>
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

QWxleCBOb3ZhayA8bmV1ci1hbHhAYWdlbnRtYWlsLnRvPiB3cm90ZToNCj4gQWRkIHRoZSBydHc4
OF84MTg5ZXMgU0RJTyBidXMgZ2x1ZSBkcml2ZXIgYmluZGluZyBTbWFydENoaXAgUzkwODJDIFNE
SU8NCj4gKDAyZTc6OTA4MikgdG8gcnR3ODE4OWVfaHdfc3BlYywgYWxvbmcgd2l0aCBLY29uZmln
IGFuZCBNYWtlZmlsZSBlbnRyaWVzLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQWxleCBOb3ZhayA8
bmV1ci1hbHhAYWdlbnRtYWlsLnRvPg0KPiAtLS0NCj4gIGRyaXZlcnMvbmV0L3dpcmVsZXNzL3Jl
YWx0ZWsvcnR3ODgvS2NvbmZpZyAgICB8IDEzICsrKysrKysNCj4gIGRyaXZlcnMvbmV0L3dpcmVs
ZXNzL3JlYWx0ZWsvcnR3ODgvTWFrZWZpbGUgICB8ICAzICsrDQo+ICAuLi4vbmV0L3dpcmVsZXNz
L3JlYWx0ZWsvcnR3ODgvcnR3ODE4OWVzLmMgICAgfCAzNSArKysrKysrKysrKysrKysrKysrDQo+
ICAzIGZpbGVzIGNoYW5nZWQsIDUxIGluc2VydGlvbnMoKykNCj4gIGNyZWF0ZSBtb2RlIDEwMDY0
NCBkcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg4L3J0dzgxODllcy5jDQo+IA0KPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OC9LY29uZmlnDQo+
IGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OC9LY29uZmlnDQo+IGluZGV4IDdh
OWRkYjdiLi5jMGRhNDRhOSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVh
bHRlay9ydHc4OC9LY29uZmlnDQo+ICsrKyBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsv
cnR3ODgvS2NvbmZpZw0KPiBAQCAtMjcwLDYgKzI3MCwxOSBAQCBjb25maWcgUlRXODhfODgxNEFV
DQo+IA0KPiAgICAgICAgICAgODAyLjExYWMgVVNCIHdpcmVsZXNzIG5ldHdvcmsgYWRhcHRlcg0K
PiANCj4gK2NvbmZpZyBSVFc4OF84MTg5RVMNCj4gKyAgICAgICB0cmlzdGF0ZSAiUmVhbHRlayA4
MTg5RVMgU0RJTyAoYW5kIFNtYXJ0Q2hpcCBTOTA4MkMpIHdpcmVsZXNzIG5ldHdvcmsgYWRhcHRl
ciINCg0KSSBwcmVmZXIgbm90IGFkZGluZyBTOTA4MkMgaW4gdGl0bGUuIElmIGFub3RoZXIgb25l
IGlzIGFkZGVkLCBJIGRvbid0IGV4cGVjdA0KdG8gdG91Y2ggS2NvbmZpZyBhZ2Fpbi4NCg0KPiAr
ICAgICAgIGRlcGVuZHMgb24gTU1DDQo+ICsgICAgICAgc2VsZWN0IFJUVzg4X0NPUkUNCj4gKyAg
ICAgICBzZWxlY3QgUlRXODhfU0RJTw0KPiArICAgICAgIHNlbGVjdCBSVFc4OF84MTg5RQ0KPiAr
ICAgICAgIGhlbHANCj4gKyAgICAgICAgIFNlbGVjdCB0aGlzIG9wdGlvbiB0byBlbmFibGUgc3Vw
cG9ydCBmb3IgUlRMODE4OUVTLWJhc2VkIFNESU8NCj4gKyAgICAgICAgIGNoaXBzZXRzLCBpbmNs
dWRpbmcgU21hcnRDaGlwIFM5MDgyQyBTRElPICgwMmU3OjkwODIpLCBhDQo+ICsgICAgICAgICBi
aXQtc2NyYW1ibGVkIFJUTDgxODlFUyBkZXJpdmF0aXZlLg0KPiArDQo+ICsgICAgICAgICA4MDIu
MTFuIFNESU8gd2lyZWxlc3MgbmV0d29yayBhZGFwdGVyLg0KPiArDQoNClsuLi5dDQoNCj4gKysr
IGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OC9ydHc4MTg5ZXMuYw0KPiBAQCAt
MCwwICsxLDM1IEBADQo+ICsvLyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMCBPUiBC
U0QtMy1DbGF1c2UNCg0KUGxlYXNlIGFkZCBhIFJlYWx0ZWsgY29weXJpZ2h0IGFjcm9zcyB3aG9s
ZSBwYXRjaHNldC4NCg0KQ29weXJpZ2h0KGMpIDIwMjYgUmVhbHRlayBDb3Jwb3JhdGlvbg0KDQo+
ICsvKiBDb3B5cmlnaHQoYykgMjAyNiBBbGV4IE5vdmFrIDxuZXVyLWFseEBhZ2VudG1haWwudG8+
ICovDQo+ICsNCg0KDQo=
