Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621937;
	b=GcDZ4nasRtP+0fdR9h9mJZ7wbnljywsYQv/bIObNaM3gaLlQu9q5ga+m1NQ23aOIswaB
	 AhFi9HOScN34x2xU2MTneWJZRoyhD2c20jep8j4E6gPJwm10qpZ4f5mDTXWAj0hlzctOk
	 AXQKX9olP5gbzINkKitI598x+Oac4cBlhP10F2i55S3PTaku+RbuQTdsxE8pPWDwxF0NH
	 vOvmHvd4r7tdFeaV2RrkDpOOpYE/viEQXhlnTnd3q8aYD/Mk9O+OKD0WWcHT8lwU28t7e
	 mEqIaf5frZBJFbDnojBD1C4a8n6nElCGN6FaVlu/EPJUTfDSv7aA5Jn8TmauI0vLMXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621937;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7XOpsCBxZTY1Cb82PC1+bRmQGnZD6pcPO+aDDKwlfaA=;
	b=kwTZfjVmTlFjOQ1DpHQK1KChdu38DMcVuwJtPWvqYIzrt5kgQBpcRzEYXvyRmG93tzqu
	 smH/OlDlqBhKBPi4sIjcDBuI4CsjRiF//YpiuD+PGFJ9EYkETDbpAf1xZ7xTHYrZ8syDu
	 hl9jpUf5JKCKCDdxWc37k/3ARS44IzMxH/v4pbcZec5nhV682iKzhF4CjB2ZTsSSVFxof
	 yC98Xkz+sRqnEmc+QtlTYrTR2SzjAFXR11grgRh+NxAn9ATz2BhL4HpNKWzoq1EYWmZ5d
	 M7v9d80cs0RFR7HaK+bTbaqaqn/2u1kU/vOYEopq+fqhbFQvNa0lCg5T6DhJ1/0fQ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=eB2Djjuo;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7E2606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 05:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=eB2Djjuo
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B75cpbaF670610, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796621931; bh=7XOpsCBxZTY1Cb82PC1+bRmQGnZD6pcPO+aDDKwlfaA=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=eB2Djjuo1iXgKFqxuX8lcl+wiQ7ff2Jg9vSzIAx0D9aeQRmORF5WodEm/X4wnILvE
	 pgUuggx8joBcqNqSwtL40MrT3yxJIklImOhlH8vO19Pp3+BW7796pDKun9Qlw77EIu
	 XAoYpQXkUzsK9XYLrn1C9v30qER11z9SyKTLQJ/yyQhZEX8zJANpRdN+C+BwvEwBpr
	 vGMFtZi+eVMepjDiX43lOCub2WhMnFomzgLAVOXl1YyF/ZAGmi9dsHVIVwi/b+BIFY
	 Wo0vLVEIXnKG2xV5IjIDimu9WAhE9IxZWlRpwZUZpluq69cP2dy51t3SMe5ekIXVmU
	 rxT+OV6iTYWhA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B75cpbaF670610
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 13:38:51 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 13:38:52 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 13:38:51 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 7 Dec 2026 13:38:51 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Andrea Lodi <andrealodi85@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [BUG] wifi: rtw89: 8851be: "c2h reg timeout" adds ~14 s to S3
 suspend and resume when WoWLAN is enabled
Thread-Topic: [BUG] wifi: rtw89: 8851be: "c2h reg timeout" adds ~14 s to S3
 suspend and resume when WoWLAN is enabled
Thread-Index: AQHdhVuLqhqJs4YHGESbby/sBnW7J7dRD3ng
Date: Mon, 7 Dec 2026 05:38:51 +0000
Message-ID: <9187b4e4b4114ad0ae39c7a69e90e785@realtek.com>
References: <3c426714-0aaf-4a63-a6c4-e4615823661b@gmail.com>
In-Reply-To: <3c426714-0aaf-4a63-a6c4-e4615823661b@gmail.com>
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

QW5kcmVhIExvZGkgPGFuZHJlYWxvZGk4NUBnbWFpbC5jb20+IHdyb3RlOg0KPiAgICBXb1dMQU4g
b246ICAgcnR3ODlfODg1MWJlIDAwMDA6MDM6MDAuMDogYzJoIHJlZyB0aW1lb3V0ICAgKHgzKQ0K
PiAgICAgICAgICAgICAgICAgUE06IHN1c3BlbmQgZGV2aWNlcyB0b29rIDEzLjk5NyBzZWNvbmRz
DQo+ICAgICAgICAgICAgICAgICBydHc4OV84ODUxYmUgMDAwMDowMzowMC4wOiBVbmtub3duIHdh
a2V1cCByZWFzb24gMA0KPiAgICAgICAgICAgICAgICAgcnR3ODlfODg1MWJlIDAwMDA6MDM6MDAu
MDogYzJoIHJlZyB0aW1lb3V0ICAgKHgzKQ0KPiAgICAgICAgICAgICAgICAgUE06IHJlc3VtZSBk
ZXZpY2VzIHRvb2sgMTQuMTIyIHNlY29uZHMNCg0KUGxlYXNlIHRyeSB0aGUgcGF0Y2ggWzFdIHdl
IHNlbnQuDQoNClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjA5MTYwNzQwMDAu
NjU5NjAtMS1wa3NoaWhAcmVhbHRlay5jb20vDQoNCg0K
