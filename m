Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554977;
	b=x3d0FQ7MN+grYLH/B7RlJ3vFyATA6w/XW/y0mYAAnwqbig2ZwQRFU94F2RYAhEy91Lyl
	 Q/pLGuCU+jAPEd4J09p0dFMz9URzaUBUPOg8qUgCwr29+DXU11Hd6WaLxXVVvcDyCd/mo
	 nKdpIx6/ea9J0OHrh7P0WVCxb25/8I6Bd+8BbS2rinpPm1tDPJtbwGpVLVLASSSSPHqYE
	 fdEj+2Mk0ZqEszfp+2KvGUFSmLyUhMVaRJ/gUlByYX7ULTX7LcFLfL0/RKkF+BnO4xb/2
	 QEu+ENogxCsenifd2H3zC25a41knpiPRDXOW7kALi4Muu1iQp8ili4o3dneFVR5/FJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554977;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Z+U0Sh81AWv+SjxvWuf/2SID58rx558k6uFZYLtXwgE=;
	b=jiokvjSZcJqrqVe33DSWz5kQxdMTR6eYJVoxrwjWgNAO5QUvzD/2l22pAS6cKQsWp4km
	 4e011UQgzw8bmUHpM31GOhBOjetanPPERDxn4DSHvlLsEZhUsji0SCgANi6eRWq6WApWa
	 3FTnPkF71pTSM34/96cV7ny/HHLK1I9roYmaAsbQrpRYEdaCkc95sFD14THEeBhboSM4k
	 +0OTopv2O2E87/n6ON8GvJeidVxTPZlG0JHC0AybQx/MlJqL5+ilc/oYZO23Uw+sGlqpT
	 cDqlPjbs00IPKxNEZxsnYJHDQe2JAk/LA7zs0bAQH3MWWbsQwQFNWi99pjmu2VgD59Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rOLtc+gG;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8831A606A686
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 00:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8831A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rOLtc+gG
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BI0nXxsD2089958, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797554973; bh=Z+U0Sh81AWv+SjxvWuf/2SID58rx558k6uFZYLtXwgE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=rOLtc+gGfsthc6LRBMZZHf++Q504lywpFk8gKvTXbJJTBDv/6hqJOp1icoRbYgdRd
	 nsoIHLitqGV+xC1GA5U7lOyej5nR8TiQ1qwmP8NIxvJMt1WhC/jkYivh0wOVLSPS3S
	 O4uls2pN0unG9+qG9GuapWyWSeG6tk05yfywN1O5Q415qKgYonkSe37yyMsmWSOMbi
	 EVPIwj/J6XFNlBevZ+4ua6YExd55waaubLwOyn1uMFrjbD9+AHQofFr2aB7W9AKADM
	 0mhPYys8Qj+APLo9K7ZB9BmwLNWX2iP8fq29s/DDlC937Ff3+hc0ZhcMlvLwRXqFhf
	 c0yeJrQl3ERgw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BI0nXxsD2089958
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:49:33 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 08:49:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 08:49:33 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Fri, 18 Dec 2026 08:49:33 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?U8O8dMWRIEfDoWJvcg==?= <sgabi.com@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"sxm.garbage@gmail.com" <sxm.garbage@gmail.com>
Subject: RE: [BUG] rtw89: 8852ce: firmware 0.27.138.1 crashes (SER 0x4000,
 failed to leave lps state), 0.27.129.4
Thread-Topic: [BUG] rtw89: 8852ce: firmware 0.27.138.1 crashes (SER 0x4000,
 failed to leave lps state), 0.27.129.4
Thread-Index: AQHdjlBcEhnL6qT7nUW6PB+zDAi2jrdh9iow
Date: Fri, 18 Dec 2026 00:49:33 +0000
Message-ID: <a486632f3f3a4c489d8ea9f48445f3f2@realtek.com>
References: <3d030a22c7c14c158e45daf6f30bd0f0@realtek.com>
 <7c498c5859cce24130245be1d661661de58cf66b.camel@gmail.com>
In-Reply-To: <7c498c5859cce24130245be1d661661de58cf66b.camel@gmail.com>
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

U8O8dMWRIEfDoWJvciA8c2dhYmkuY29tQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEhpIFBpbmctS2Us
DQo+IA0KPiBJIHNlZSB0aGUgc2FtZSBjcmFzaCBvbiBhIExlbm92byBUaGlua1BhZCBFMTQgR2Vu
IDYgKDIxTTMwMDNQSFYsDQo+IEJJT1MgUjJLRVQzNlcgMS4xOSkuDQo+IA0KPiAgIENhcmQ6ICAg
ICBSVEw4ODUyQ0UgWzEwZWM6Yzg1Ml0sIHN1YnN5c3RlbSBMZW5vdm8gWzE3YWE6NTg1Ml0NCj4g
ICBEaXN0cm86ICAgQ2FjaHlPUw0KPiAgIEtlcm5lbHM6ICA3LjMuOC0xLWNhY2h5b3MgYW5kIDcu
My45LTEtY2FjaHlvcyAoYm90aCBhZmZlY3RlZCkNCj4gICBGaXJtd2FyZTogMC4yNy4xMzguMSAo
M2U2ZmU4MzgpLCBydHc4ODUyY19mdy0yLmJpbiwNCj4gICAgICAgICAgICAgbGludXgtZmlybXdh
cmUtcmVhbHRlayAyMDI2MTEyNA0KDQpQbGVhc2UgdGFrZSAwLjI3LjEzOC4zIGZyb20gbGludXgt
ZmlybXdhcmUuIA0KDQpQaW5nLUtlDQoNCg==
