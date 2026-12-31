Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696622;
	b=OGqT8qmhU7m4zv1mVD98NSEjHdIQ1VOix0rbDa4Bhu58zyMFoEvto3yrRpbrIvoA4a2w
	 BemACGRUWOgSpKojcAqUDbvCAAGBo9Kee3q+PpzudjqWoFXohUfyFjOLZQYy+WZj9CqH4
	 S7vnWVvjrBZSL95l5UV32L86Qih/ULey2BQ/9Xd+2ntcVffkO13FK1UnbFXfoFR/FBO6Q
	 f1ks8ma3QVMxUx5NZBrpcsiG4ROtMiNPHywaeitkVoXYzTvQ5CYGFLzb1H29A/0kiSrcM
	 anotugqttQC3UlkaQ7EsfuAwOudYlRrNdfTpRC+8hY5oSFthOSbScXlhupsBKx0lGAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696622;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ojqizNl8ZAUNrh5e4IU7FwjyFCc22VKMtA7qzl2wokA=;
	b=sDkKVFO7pZP54WjhibL1sdRJqU624/gpe3HmQgdmVxKfxSAw5ywA5XMkTI2adwkrBsS/
	 aZlrXzlPDsREtpvITwk6QQe9ClLJlNhwBsSXGpIXSHipoyKpdJ41lM8ZUKvjumJ0w1pxK
	 d1ePOnXb7YcjgJzmv1ggfwYPlHzwDpQft1lpx+Mn1Dhtn1iIRAA4980EVCXID0sir1aHk
	 DRmwcmp7xDIX4vXdRzG5OQTaxp2P2YyHLvcwK3P/xG6bgaV7rJJ+256cUd5SXc/1mvcwt
	 jb2VFzNNOS8PcOZ7vGuv+QE9NhSZOgMu2OXf2qbXz6ACgUhJiWMCRrKfnra8oirscDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Ej9G7bNO;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1A0606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 05:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D1A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Ej9G7bNO
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV5uUSl9588475, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798696591; bh=ojqizNl8ZAUNrh5e4IU7FwjyFCc22VKMtA7qzl2wokA=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Ej9G7bNO9Iw728/OOBcoCWQqbXiGnN8NTs/Uhb82ym1P2qPdoVVEi0uHfdCd8nh5+
	 QnKKVHPLwtyks6mHIONmJcT0SSyFQqzGR5PHtc5ELQSkvANJKrS4iG3r/6mS4dN19C
	 hKO5ZuMUrdMs8od3zuHlTxzVXzJVUa8PCXgLzL7pFm6C0uBJGOt7XByfOWmcQKC1kL
	 bEsKSKv5zzzdjSO2WEoz4i7+kDSj6yNmA3Ka6n0fEV2p8LEYK7l9OVy+CakiCFhdgd
	 Fk+tFcUO7JreaLwl+l3Cc27Y7QEzOKeqFdL1LgNuczC5zVFhgjUg6h+EjR6v/PsMsQ
	 D1St+rExMX6kQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV5uUSl9588475
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 13:56:30 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 13:56:31 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 13:56:31 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Jaeyeong Lee <lee@jaeyeong.cc>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtw89: clear wildcard packet IDs after scan cleanup
Thread-Topic: [PATCH] wifi: rtw89: clear wildcard packet IDs after scan
 cleanup
Thread-Index: AQHdmOkX6XVApwjyY0Wdw4x3F+JRfrd2pOhQ
Date: Thu, 31 Dec 2026 05:56:30 +0000
Message-ID: <cfca4d6fef304be78546ba07789e2547@realtek.com>
References: <20261227.bug22.266b48aad3bde087@jaeyeong.cc>
 <dcbf7b311a7b49c6bdcd61c62c06a3af@realtek.com>
 <20261231.rtw89-scan.c02688001b0862cc@jaeyeong.cc>
In-Reply-To: <20261231.rtw89-scan.c02688001b0862cc@jaeyeong.cc>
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

SmFleWVvbmcgTGVlIDxsZWVAamFleWVvbmcuY2M+IHdyb3RlOg0KPiBydHc4OV9od19zY2FuX3Jl
bGVhc2VfcGt0X2xpc3QoKSBkZWxldGVzIHdpbGRjYXJkIHByb2JlLXJlcXVlc3QgcGFja2V0DQo+
IG9mZmxvYWRzIGJ1dCBsZWF2ZXMgdGhlaXIgSURzIGluIHNjYW5faW5mby0+d2lsZGNhcmRfcGt0
X2lkLiBUaGUNCj4gcGVyLVNTSUQgbGlzdCBlbnRyaWVzLCBpbiBjb250cmFzdCwgYXJlIHJlbW92
ZWQgZHVyaW5nIGNsZWFudXAuDQo+IA0KPiBTZXQgZWFjaCB3aWxkY2FyZCBzbG90IHRvIFJUVzg5
X1NDQU5PRkxEX1BLVF9OT05FIGFmdGVyIHJlbGVhc2luZyBpdHMNCj4gcGFja2V0IG9mZmxvYWQg
c28gc3Vic2VxdWVudCBjbGVhbnVwIGRvZXMgbm90IGF0dGVtcHQgdG8gZGVsZXRlIHRoZQ0KPiBz
YW1lIElEIGFnYWluLiBUaGlzIG1hdGNoZXMgdGhlIFBOTyBwYWNrZXQtb2ZmbG9hZCBjbGVhbnVw
Lg0KPiANCj4gU3VnZ2VzdGVkLWJ5OiBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4N
Cg0KSSBtZWFudCB0aGUgc2FtZSBwYXR0ZXJuLCBidXQgbm90IF9wbm9fIGNhc2UuIFRoZSBwYXRj
aCBjb250ZW50IHNob3VsZA0KYmUgdGhlIHNhbWUgbGluZSBudW1iZXJzIG9mIGNoYW5nZXMuDQoN
CnB3LWJvdDogY3INCg0K
