Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524046;
	b=Ud7qgeCLvuZYDQpONFS6xdJEJ+xWtsQMX/w8wYv2PkLGrghUmJXVBnaN4Yi94UzIplp3
	 rQNW8Z09UHAzGM+lyqzK15ETR/Hu9Ss7dVg30SNT/s7+oDmqifwd8Z07ZdIbWUooq+F5+
	 RFkZJkvOpyqbdG6FHvehfIErqi87GTIOn9mbQHS9ep8vMBFM/AqtRauLwW41ekBPApZq5
	 T4S6DfLUdTDouTZJwdLc8TNh63+l8h0K/eYH2U8G6nQAxJHj49dE4iEJveAzbBVuZBPig
	 +/UMF4/sZwi31uGl4Ottcq7vL2wIKXFWOdEoB8qONOv0Pa0TqefOj6OgdmJO3q8iq7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524046;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=xEn2cqdIuG1E8bCDuJ9T7KGMwQedam3n1GEHHu6XxWw=;
	b=AQNpQI3+d1WC39cqdUR0Oh8QxwLwaxKfzD42v73iRQHV8MIVezRtdpkWx7ZnYvFwv0MH
	 a/avvLAxpFHgczltyenJpv1iGfD4Rzj7AkjyRpULwzBPUpbXOR9ZvvsPrJcvpWj9tq2+C
	 YPfj9DSqi63c7CIMpvQ1gxpli1ElXehxAnwcPA6ltqk2cDuOwYBarwOTzc9o2jTXdJ4np
	 4IEEJRK1kfzQQR2YcLXVoMkOWnWcy99Ne2kEYKszx0jvSj+oDuyGnYSqSvOhwXDn4uDsP
	 4mxRNk5xrEaa90jv0SZqD4FMJwL4aaqhZep6iHn0EZzzD9o6Ckc52Jey5ofCPLggFhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=bSD56lHG;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A81A606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 02:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A81A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=bSD56lHG
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B62RMC104042277, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796524042; bh=xEn2cqdIuG1E8bCDuJ9T7KGMwQedam3n1GEHHu6XxWw=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=bSD56lHGzdkCn2aAKa2xMMONOlvK0t9Cocbgk8jDcTUO0GROQG00JYeg7REiH4wwC
	 ZzhovVqtnCBmvS/iDEoASiE4ejl4SXDzoyAtsvyeI4WjnmGd3o4oaSiLOgNJ+j/Okc
	 eHvv7pEE3YgrxS6Tww3myfJArEGOnu28OpAk1wpIA3FgKjGcxGCvHglTz7msaamOrD
	 KZb8GS8mF21qcn+NeERJcgklYSIflb4Xu6HtZB0CPcRDAGyfMQgBP/Ii6USfa+TYwA
	 LFdcPhKOR84v5tTBprnr2uUlj0BklGezrWq1ZJUE7KlaxjqBpEMbMISlFu2gTlfkiM
	 clpmdxLCaFbPw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B62RMC104042277
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 10:27:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 10:27:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Sun, 6 Dec 2026 10:27:22 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: usb: Avoid crash with dynamically
 added device ID
Thread-Topic: [PATCH rtw-next] wifi: rtw88: usb: Avoid crash with dynamically
 added device ID
Thread-Index: AQHdhDpHrXzHSnyoHkqbexiAWz9ay7dPSg+Q
Date: Sun, 6 Dec 2026 02:27:22 +0000
Message-ID: <53d7a19f0463462c84ecd77264d98679@realtek.com>
References: <a68a9a20-6d9b-4f0a-affe-f00cb04de00f@gmail.com>
In-Reply-To: <a68a9a20-6d9b-4f0a-affe-f00cb04de00f@gmail.com>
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

Qml0dGVyYmx1ZSBTbWl0aCA8cnRsODgyMWNlcmZlMkBnbWFpbC5jb20+IHdyb3RlOg0KPiBBZGRp
bmcgYSBkZXZpY2UgSUQgdmlhIHN5c2ZzIGNhdXNlcyBhIGNyYXNoIHdoZW4gdGhlIGRldmljZSBp
cyBwbHVnZ2VkDQo+IGluLCBiZWNhdXNlIHRoZSBkcml2ZXJfaW5mbyBwb2ludGVyIGlzIG51bGwu
DQo+IA0KPiBQYXNzIHRoZSBhcHByb3ByaWF0ZSBydHdfY2hpcF9pbmZvIHBvaW50ZXIgdG8gcnR3
X3VzYl9wcm9iZSgpIHVzaW5nDQo+IGEgd3JhcHBlciBpbiBlYWNoIGRyaXZlciBpbnN0ZWFkIG9m
IHN0b3JpbmcgaXQgaW4gZHJpdmVyX2luZm8uDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBCaXR0ZXJi
bHVlIFNtaXRoIDxydGw4ODIxY2VyZmUyQGdtYWlsLmNvbT4NCg0KQWNrZWQtYnk6IFBpbmctS2Ug
U2hpaCA8cGtzaGloQHJlYWx0ZWsuY29tPg0KDQo=
