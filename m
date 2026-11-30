Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004890;
	b=W6nS+LzUiaymC/IKGRcqymoWi6DvDnJx3Tj2Kp3yR20CYpEr/N4kohoEmNnSoVFgmReJ
	 8SESPubxC37oxc/UKg4RiuBUOFQjVuz/ZpWKTQx3SQlTJU7cdpmWV6xFzo+C6ikvskyJR
	 OwB0r3zkrUtobVlqnSU2u0EBV2mWexPFSU3Ua2ShweOUzQog93MabX2DE8SorMPgtMII2
	 9V2mhr8qR81mUS/HyDTaRmSsnFnMCzcdQm6nKKYKLIusLiMaRBHAtrAZYJH1fpoe/jn22
	 /8x6XbQA0OKKq5ILxS6WJRXflqgv8t8BXCkBJ7/UCUvaz6OjEaumNxXlEV2KL/ABCpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004890;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Z6hP7HhBz0jYt39yT+uFKetMFEgWypynjWkdfOYozlk=;
	b=INDvPYD7SgXZvfrng1CSqzRfVETM7pwkNAc4L0Zm9WSDXdmso6X/S/vle7Z3SbtkzWeP
	 kYUHJIgWocIjbYoIR5vwOczkbfYUGwBlf2QKLTrNt04CSZZGj+Lu9jLhvUL9d2Y4AhLft
	 0HFHSLnhWz3ulK357dCKHc8tMzj4/T5ZBW7kKrOppsJDpTU31xYjNuDoTgj3KAqObrDRM
	 jkpuKbNwIcCsZa/AEn2bTArnX9r1WgzYRIkM1llj+3A44CGxL5L5F9KPfqggdGQQM67j7
	 mNsAu3u4k1aD558Sh5BwvLLDtZHu4frKa4PISSKHZpcWPqgdIl/SWXPZUkLpMJKJNig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=BGrAWSCk;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE0A606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 02:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE0A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=BGrAWSCk
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU2ETqpC2982938, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796004869; bh=Z6hP7HhBz0jYt39yT+uFKetMFEgWypynjWkdfOYozlk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=BGrAWSCkxzyIwlQPa8PyVyeQpupZdVR2XkG/IJkqk5yLGDo+lmZLu2PyRfQvkZHMO
	 QoHcHArmpxIsEN/RRw1/VIRxl6LE73NRlr3S152w3G0FOeMfV8eqvX+dhsa4fp6Ha8
	 2wEtNZqFf7LC2lUeA1vJ8hf/PYx5+NLYRjQWIQRXx4XMxQ22AgB8X8DZ1MF5Hqqau4
	 KFATxvCQyR6L6yoQLATvG34RMjNSz69Hi1+EpX+N19nrksyj/CiyCqktVxG/5TS8dR
	 aTDXXmK3D3IGcnDsCvCQRXvO0b+9ByASpDsLjwk+CabOfpgMyiIut8YlEGHnZM8cTP
	 ce9QPC2Ut6otw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU2ETqpC2982938
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 10:14:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 10:14:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 10:14:26 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 10:14:26 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "niko3x@proton.me" <niko3x@proton.me>, Jes Sorensen
	<Jes.Sorensen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "Luka
 Gejak" <luka.gejak@linux.dev>
Subject: RE: [PATCH rtw-next 2/2] wifi: rtl8xxxu: limit the retry count in the
 TX report
Thread-Topic: [PATCH rtw-next 2/2] wifi: rtl8xxxu: limit the retry count in
 the TX report
Thread-Index: AQHdfqCalek9X9CTLEeeTyQqOFcnn7dF47Hg
Date: Mon, 30 Nov 2026 02:14:26 +0000
Message-ID: <981f188b55da4b068ed3b0bb38389d2e@realtek.com>
References: <20261127-b4-rtl8xxxu-retry-v1-0-b263ab1e0d1b@proton.me>
 <20261127-b4-rtl8xxxu-retry-v1-2-b263ab1e0d1b@proton.me>
In-Reply-To: <20261127-b4-rtl8xxxu-retry-v1-2-b263ab1e0d1b@proton.me>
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

QWhtZXQgWmVyZW4gdmlhIEI0IFJlbGF5IDxkZXZudWxsK25pa28zeC5wcm90b24ubWVAa2VybmVs
Lm9yZz4gd3JvdGU6DQo+IEZyb206IEFobWV0IFplcmVuIDxuaWtvM3hAcHJvdG9uLm1lPg0KPiAN
Cj4gVGhlIENDWCBUWCByZXBvcnQgaGFzIGEgNi1iaXQgcmV0cnkgY291bnQsIGJ1dCB0aGUgY291
bnQgcGFzc2VkIHRvDQo+IG1hYzgwMjExIGlzIG9ubHkgNSBiaXRzIHdpZGUuIEEgZnJhbWUgc2Vu
dCB3aXRoIHRoZSBkZWZhdWx0IHJldHJ5IGxpbWl0DQo+IG9mIDQ4IGlzIHJlcG9ydGVkIHdpdGgg
MTYgcmV0cmllcy4NCj4gDQo+IExpbWl0IHRoZSByZXBvcnRlZCBjb3VudCB0byBJRUVFODAyMTFf
TUFYX1RYX1JFVFJZLg0KPiANCj4gVGVzdGVkIG9uIFJUTDgxOTJDVSAoMGJkYTo4MTc4KTogYSBm
cmFtZSB0byBhbiBhYnNlbnQgc3RhdGlvbiBzZW50IHdpdGgNCj4gdGhlIGRlZmF1bHQgcmV0cnkg
bGltaXQgaXMgbm93IHJlcG9ydGVkIHdpdGggMzAgcmV0cmllcyBpbnN0ZWFkIG9mIDE2Lg0KPiAN
Cj4gRml4ZXM6IDhiMjlmZDk1ZTJkMyAoIndpZmk6IHJ0bDh4eHh1OiByZXBvcnQgcmVhbCBUWCBz
dGF0dXMgb24gUlRMODE4OENVL1JUTDgxOTJDVSIpDQo+IFNpZ25lZC1vZmYtYnk6IEFobWV0IFpl
cmVuIDxuaWtvM3hAcHJvdG9uLm1lPg0KDQpSZXZpZXdlZC1ieTogUGluZy1LZSBTaGloIDxwa3No
aWhAcmVhbHRlay5jb20+DQoNCg0K
