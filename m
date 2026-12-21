Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813908;
	b=edj08FJbtyv+HPMvJNtU+30RIbJZCncF/elqPWDZCh2Moj4eJWNZBCSGFBfqAPwtbeY1
	 4DmR/cKK1uM/A5igaMncwR+RaKXvSmOyrkS2EzKyVIcYDFwXH+bkwzQgqmfEJz2Ew7mYb
	 0W/kuCb0VYohzMxxDxFoG/eXN0eXe+ABAMaMB47HrHG4TLSkC87SSrFEewPDuioi4wR5M
	 x+2Z3cGZTI90jEYPPftcHnciR4NaL0Mrnw2MYh1C8a0GcfvoqUJ3NaPukuFpzAbUsJx3F
	 O7/yL3/T4NkGcDN7vCYvm2RpcVr4xU16872I0my6drYEDimjIqhoQabjXyvabJi2p6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813908;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=R1POqs6wEGIZVrMcUfTu2iJAZYCd12qtszbcfDSxEIo=;
	b=RVsdDShUPNbj/ZNqY42EeYp1FRDpLcXPU6qf3xcjsY7K9sOKNhq0KtXlqWbt2tMNs2yc
	 TsHxRUNR3RQe9Sxh2KLPV524Cmc6dOkDzjU1JHAqFPFatKOI/KO3HvsBMXIzrB0jAgxNU
	 Crpb57NRnAN/i49wRG6M44ZpFiOw+f5sEXVntmf0szYJW9BuwsUgAq40qHa0gVT+QY6Te
	 LvFilz9vbgR4WM+izu/GnbGbSybkJjf+MNWVD7bEPW06ZL/TFhGbJCxdvllGLhlB+Zcls
	 0Tq7MtLGUxZI+zgxHSulcYlRfvZ7kBgc5i+IlpBlEspteRtb4vRHh+jmKj/TJpsTnwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=kUMnmtvO;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3648606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 00:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3648606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=kUMnmtvO
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BL0j37B1203569, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797813903; bh=R1POqs6wEGIZVrMcUfTu2iJAZYCd12qtszbcfDSxEIo=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=kUMnmtvOelp2mIGnNdr1Sz+fHb88Npuor/Bs4A3wwidcQkYZKhOpNcuxLKxdX0uAG
	 ysEu8R0zev7ul/hvz4dX7v1a3g/JneePjK+upGN3sG9vgV/8JDGHQMUAsg/i8fHF9f
	 eTU9SbhpTu8va9jVi0RMf3QIhmHoFh7gDo7Tc8Hn94wnr+aMYC8infh1sFawYSN3AJ
	 Zj/e1Xi/uVrW3tql/XZ/AA5sg1sgljqWVC0k3/FAKn6IF79FqALMNwLEGgzZ1VWZ//
	 dfpOEPfFEFojl55ylKYW1zIZ2DBUM2pDOQRQynP+S5jU7bxSQlKReHi3dVB/nyrjob
	 lGD3nqV+Veksg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BL0j37B1203569
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 21 Dec 2026 08:45:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 08:45:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 21 Dec 2026 08:45:03 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "krzysiek.sokolowski@gmail.com" <krzysiek.sokolowski@gmail.com>, "Jes
 Sorensen" <Jes.Sorensen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH v2] wifi: rtl8xxxu: keep group keys in the default key
 slots
Thread-Topic: [PATCH v2] wifi: rtl8xxxu: keep group keys in the default key
 slots
Thread-Index: AQHdkI0fpUfHtM/aSEiskLMO2N9vHLdmp9bg
Date: Mon, 21 Dec 2026 00:45:03 +0000
Message-ID: <01763eb3d4704c3ebd31263ede57e69b@realtek.com>
References: <20261220-rtw-next-v2-1-cd1e04506a1b@gmail.com>
In-Reply-To: <20261220-rtw-next-v2-1-cd1e04506a1b@gmail.com>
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

S3J6eXN6dG9mIFNva2/Fgm93c2tpIHZpYSBCNCBSZWxheSA8ZGV2bnVsbCtrcnp5c2llay5zb2tv
bG93c2tpLmdtYWlsLmNvbUBrZXJuZWwub3JnPiB3cm90ZToNCj4gRnJvbTogS3J6eXN6dG9mIFNv
a2/Fgm93c2tpIDxrcnp5c2llay5zb2tvbG93c2tpQGdtYWlsLmNvbT4NCj4gDQo+IHJ0bDh4eHh1
X3NldF9rZXkoKSBwdXRzIGV2ZXJ5IGtleSBpbnRvIHRoZSBmaXJzdCBmcmVlIHNlY3VyaXR5IENB
TQ0KPiBlbnRyeS4gUkVHX1NFQ1VSSVRZX0NGRyBzdGlsbCBzZXRzIFNFQ19DRkdfUlhCQ19VU0Vf
REVGS0VZLA0KPiBzbyB0aGUgY2hpcCBkZWNyeXB0cyBicm9hZGNhc3QgYW5kIG11bHRpY2FzdCBm
cmFtZXMgd2l0aCB0aGUgZGVmYXVsdA0KPiBrZXkgaW4gdGhlIGVudHJ5IHRoYXQgbWF0Y2hlcyB0
aGUga2V5IGluZGV4Lg0KPiANCj4gSW4gc3RhdGlvbiBtb2RlIHRoZSBncm91cCBrZXkgKGluZGV4
IDEpIHVzdWFsbHkgYXJyaXZlcyBmaXJzdCBhbmQgbGFuZHMNCj4gaW4gZW50cnkgMCwgYW5kIHRo
ZSBwYWlyd2lzZSBrZXkgdGhlbiB0YWtlcyBlbnRyeSAxLiBHcm91cC1hZGRyZXNzZWQNCj4gZnJh
bWVzIGFyZSBkZWNyeXB0ZWQgd2l0aCB0aGUgcGFpcndpc2Uga2V5IGFuZCBkcm9wcGVkLiBVbmlj
YXN0IHN0aWxsDQo+IHdvcmtzLCBidXQgdGhlIHN0YXRpb24gbmV2ZXIgc2VlcyBicm9hZGNhc3Qg
QVJQIHJlcXVlc3RzLCBzbyBvdGhlcg0KPiBob3N0cyBjYW4gcmVhY2ggaXQgb25seSB0aHJvdWdo
IGEgc3RhdGljIEFSUCBlbnRyeS4NCj4gDQo+IEluIHN0YXRpb24gbW9kZSwgc3RvcmUgZ3JvdXAg
a2V5cyBpbiB0aGUgZW50cnkgb2YgdGhlaXIga2V5IGluZGV4LCBhcw0KPiB0aGUgZHJpdmVyIGRp
ZCBiZWZvcmUgY29tbWl0IGI4MzdmNzhmYmZmYSwgYW5kIGFsbG9jYXRlIHRoZSBvdGhlciBrZXlz
DQo+IGZyb20gZW50cnkgNCB1cHdhcmRzIHNvIHRoZXkgY2Fubm90IHRha2UgYSBkZWZhdWx0IGtl
eSBlbnRyeS4gSWYgdGhlDQo+IGVudHJ5IGlzIGFscmVhZHkgaW4gdXNlLCByZXR1cm4gLUVPUE5P
VFNVUFAgc28gbWFjODAyMTEgaGFuZGxlcyB0aGF0IGtleQ0KPiBpbiBzb2Z0d2FyZS4NCj4gDQo+
IFRlc3RlZCB3aXRoIGFuIFJUTDgxOTJFVSAoMGJkYTo4MThiKSBpbiBzdGF0aW9uIG1vZGUgb24g
V1BBMi1QU0svQ0NNUDoNCj4gdGhlIGtleSBkZWJ1ZyBvdXRwdXQgc2hvd2VkIHRoZSBncm91cCBr
ZXkgaW4gZW50cnkgMCBhbmQgdGhlIHBhaXJ3aXNlDQo+IGtleSBpbiBlbnRyeSAxLCBhbmQgdGhl
IHN0YXRpb24gYW5zd2VyZWQgbm8gYnJvYWRjYXN0IEFSUCByZXF1ZXN0Lg0KPiBXaXRoIHRoaXMg
Y2hhbmdlIGl0IGFuc3dlcnMgdGhlbTsgcmVsb2FkaW5nIHRoZSB1bnBhdGNoZWQgbW9kdWxlIGJy
aW5ncw0KPiB0aGUgZmFpbHVyZSBiYWNrLg0KPiANCj4gRml4ZXM6IGI4MzdmNzhmYmZmYSAoIndp
Zmk6IHJ0bDh4eHh1OiBhZGQgaHcgY3J5cHRvIHN1cHBvcnQgZm9yIEFQIG1vZGUiKQ0KPiBTaWdu
ZWQtb2ZmLWJ5OiBLcnp5c3p0b2YgU29rb8WCb3dza2kgPGtyenlzaWVrLnNva29sb3dza2lAZ21h
aWwuY29tPg0KDQpSZXZpZXdlZC1ieTogUGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+
DQoNCg==
