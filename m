Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183178;
	b=fBiJU9WAdMariVqcHRq2SuEZQbC5ZT+rvt9fsJQ/TeR5VmdINPWD9QecZTWfSr5OYQp5
	 P6B7hwtk3bftJYz9HflOKJaaWcTinAzlM9q7cWMKow1QR+2Gctz7kkYNFDbBuI+MoAHEJ
	 OztEZjlI/qC9Dq3hWnRYQAGleQa4l+7eM0X7jgPVTuoPqHbgFV1zO1xc0509gmIkJ0wh0
	 dSTASkS7+aBlQsxlf71HEPhw+Hxs0gKudUpdTfTXiwdig0wYGpXYMqk15eM46OgZo4pk2
	 z6zcoyPyrNZcISRXRXKH7tYZf1QMv0lcvQXIsJJpF5Sq2jDyq4SPT1UGMnnjzKj5FNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183178;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=hdO+UH7B9B5R2ZckgfGVC7Pstg9PJ5Cq7GyE8iRWvZw=;
	b=qgUsrEyy4vh1oYi2TtlG/2h9E97qL6HuBTmPjetaisqsCpIakckUel7MgKhdQQar6GMa
	 54gejOlV/L0NkK18v6OYubfmNDOrT5Jp77TgSddAsnqLE1xmocuO3htpBynIsnmB09WyG
	 ckd88DcHowyJPMHa9j10k3GI/7nFyxAoC1G+tOlvt5I5Lph96GUfiiOcltIQY1+bjZk9/
	 6NTwg2C0iZBk04mEWrUU3lLem/1RZL3qFxOz5lU1dIMJ0HkQF0bPrwxAJDFSrKXsJLH1k
	 GA0p8SCLvznhrsIUBfRXMaSPwzZGpo+7U12dLnvGSNUAmnb1hy+YtcegwMwaacpOKMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=oe9EhDB1;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C29D606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 03:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C29D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=oe9EhDB1
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B23k0iR5662691, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796183160; bh=hdO+UH7B9B5R2ZckgfGVC7Pstg9PJ5Cq7GyE8iRWvZw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=oe9EhDB1nnr1JhaWsvxI7FXv6OOKID2M4eoAVIlgGmwF3gP7vQBOniTtSnrg+Nb8F
	 MO7F2XNn9Hhlkck/kzd32EScGtLeKuK2DuvoG4qEfcrtsOk7KUriNhnY764FUEyptF
	 XSh17U1xRXHHbFQkhIn7HbObZ2XSZoVlRF0q7W+cT1LEfXBAxjxqdbbJuC9XmChGlx
	 9eIMR1pJZW8IFPr836/WelLYgnwghMOr05cn0OYTeD+YlY+266rL//AEJjv3r4G4BZ
	 v15Dr8TvgRKJMSJxJEbGm3dAZtIRn0pfXyhqbNm3Db2uuE+F2lBlMmXYVbuNHouEHV
	 VzA9epoYqzDPg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B23k0iR5662691
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 11:46:00 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 11:46:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 11:46:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 11:46:00 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Jie Feng <hjf3108@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
Subject: RE: [PATCH rtw-next v5 7/7] wifi: rtw88: 8812a, 8821a: respect peer
 A-MPDU size limits
Thread-Topic: [PATCH rtw-next v5 7/7] wifi: rtw88: 8812a, 8821a: respect peer
 A-MPDU size limits
Thread-Index: AQHdfplLgVAB1KT0uU6izLYzrvCt4LdJEBwg//98uACAAJSroA==
Date: Wed, 2 Dec 2026 03:46:00 +0000
Message-ID: <ff7078f5da4d4301a852af4aa017d2ef@realtek.com>
References: <20261127180034.1058591-1-hjf3108@gmail.com>
 <20261127180034.1058591-8-hjf3108@gmail.com>
 <16c1929d64574a2b9b753f088bcbbaa2@realtek.com>
 <CABOQOSWra2vdMOqj3QtZ-j49sC_W2j5LjES8Us+3hNFG5_VWmw@mail.gmail.com>
In-Reply-To: <CABOQOSWra2vdMOqj3QtZ-j49sC_W2j5LjES8Us+3hNFG5_VWmw@mail.gmail.com>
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

SmllIEZlbmcgPGhqZjMxMDhAZ21haWwuY29tPiB3cm90ZToNCj4gT24gV2VkLCAyIERlYyAyMDI2
IGF0IDEwOjQyLCBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4gd3JvdGU6DQo+ID4N
Cj4gPg0KPiA+IEhvIEppZSBGZW5nIDxoamYzMTA4QGdtYWlsLmNvbT4gd3JvdGU6DQo+ID4gPiAr
c3RhdGljIHZvaWQgcnR3ODgxMmFfc2V0X2FtcGR1X2ZhY3RvcihzdHJ1Y3QgcnR3X2RldiAqcnR3
ZGV2LCB1OCBmYWN0b3IpDQo+ID4gPiArew0KPiA+ID4gKyAgICAgICBmYWN0b3IgPSBtaW5fdCh1
OCwgZmFjdG9yLCBJRUVFODAyMTFfVkhUX01BWF9BTVBEVV8xMjhLKTsNCj4gPiA+ICsNCj4gPiA+
ICsgICAgICAgLyogdGhlIHZlbmRvciBkcml2ZXIgc2V0cyB0aGUgdW5kb2N1bWVudGVkIEJJVCgz
MSkgKi8NCj4gPg0KPiA+IENhbiB5b3Ugc2hhcmUgdGhlIGxpbms/DQo+IGh0dHBzOi8vZ2l0aHVi
LmNvbS9tb3Jyb3duci84ODEyYXUtMjAyMTA4MjAvYmxvYi9tYWluL2hhbC9ydGw4ODEyYS9ydGw4
ODEyYV9oYWxfaW5pdC5jI0w0MjY5DQoNClRoYW5rcy4gSSBsb29rZWQgdXAgbG9ncyBiYWNrIHRv
IDIwMTQsIHRoZSBCSVQoMzEpIHdhcyBpbnRyb2R1Y2VkDQphdCB0aGUgZmlyc3QgY29tbWl0LiBM
ZXQncyBrZWVwIGl0IGFzIHdhcy4gDQoNCkFja2VkLWJ5OiBQaW5nLUtlIFNoaWggPHBrc2hpaEBy
ZWFsdGVrLmNvbT4NCg0KDQo+ID4gPiArICAgICAgIHJ0d193cml0ZTMyKHJ0d2RldiwgUkVHX0FN
UERVX01BWF9MRU5HVEgsDQo+ID4gPiArICAgICAgICAgICAgICAgICAgICgoODE5MiA8PCBmYWN0
b3IpIC0gMSkgfCBCSVQoMzEpKTsNCj4gPiA+ICt9DQo+ID4gPiArDQo+ID4NCj4gPg0K
