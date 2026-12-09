Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788152;
	b=ZYUZPcxowNQOSk9+6xw8eNnua31i6451ZE3vTulujeVLhccB3Hfa83Whr9rMpzEgYk11
	 7DGdDl7i6T82/u84MNLP4H2eBnRjExgjt1aOKa0nqEpPY2ppMYFKTGkmaADT5upHE6lqp
	 +De1b8CkOrf1UV196E5A58rqtMmju2ihrCnol04Ymr7Il2xqi7rWmIuFq3xwDIiKA1Ua4
	 SRvPPbNQtlz1ByAJ30vO7X/F0EbLQiokzmr9lYWDylPvYNFrcngRngonAwTru68EvyhjR
	 B21mPtPBHz4Mgvu0ILyEYDjxigOsNQafsPoDbK4GKi0sw2XZwuMGPMDNDp2zuf94/vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788152;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=UIUKXWNNuh2N+IdKuMeogO1sgorM+3Md13NUsTy0asg=;
	b=k+wI8NuzOHkRPNY8X5SofpakwmSJwCV5J+sdPPTwrl1DYWXLzR0WIiVgyN4z3MFE9KAc
	 0Ct0lWt9LSkAb5If5eQN3zxAhitzOjyQAcRCr6K/0YcjF199jc7xY06XQdmBbTme1I9rJ
	 EEEvY1UFDEbbzW2vF8VP0pkXKcwDoxgPCd8GUJa7XYIfpplof3rJuXWQTfsqHu7KZSB2f
	 Xh4gw3qvv6NO0mWTpV5KBK9A3WG2h6hW2Knc9jA7Kwt/FqH980M2DZJ98523op+Y7ZXXV
	 QZxrgJ8lz8iji9WPSyLXJHnBl7R0FffCoRVSLpZRzIl1CNeg6g2vK+wEMX3KMZzj1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=GxvoXNTX;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F6A606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 03:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=GxvoXNTX
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B93n6G112451932, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796788146; bh=UIUKXWNNuh2N+IdKuMeogO1sgorM+3Md13NUsTy0asg=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=GxvoXNTXLXO9Y7JQHhW70j/NOdWzIM6ab79AGC2ooZGSeSwKtO/pX958sDzMo/ftI
	 LJq1fn5I/rTKuBOGtJzPLeGGmaim7h9lPu6M9EEcMPRgl9SjRtOMJomo4xXiJ5kD7r
	 LbFJ63lHTPWJvAfuur0GYqo2xH5lTK/sKiZie1bfnK23/JqcdO3QTPE2Vz6UgpR20x
	 IZeeYgJmQc1gPLXSp01+7mzMi0Pxe1nNCJEMXMp7c56Sv6tFteD63KKCSBQz4GRiq2
	 MH38gUfyY8hKS+V4e/SYjAa9VoTc9H86VpqulaoRdWPb6gewY7bVhGVFGSBO8g2NRK
	 wqyuasc6CyUTA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B93n6G112451932
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 11:49:06 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 11:49:06 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 11:49:06 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?5L2V5pys5Y2O?= <a2321117678@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Topic: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Index: AQHdhiHBoiwpeEautUiz/Oq22+l5OLdRTPvwgAElz4CAAY+OoP//h64AgACJ2oA=
Date: Wed, 9 Dec 2026 03:49:06 +0000
Message-ID: <409a05d19f00469ebf8cbedc644345eb@realtek.com>
References: <c5ee63392c494db7920411c93a535f8c@realtek.com>
 <20261209033430.183678-1-a2321117678@gmail.com>
In-Reply-To: <20261209033430.183678-1-a2321117678@gmail.com>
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

5L2V5pys5Y2OIDxhMjMyMTExNzY3OEBnbWFpbC5jb20+IHdyb3RlOg0KPiBAQCAtMjY1NCw2ICsy
NjU1LDExIEBADQo+ICAgICAgICAgc3RydWN0IGxpc3RfaGVhZCBsaXN0OyAgLyogc29ydCBieSBh
Z2UgKi8NCj4gIH07DQo+IA0KPiArLyogR2l2ZSBlYWNoIFVTQiBjb250cm9sIGJ1ZmZlciB0aGUg
YXJjaGl0ZWN0dXJlJ3MgbWluaW11bSBETUEgYWxpZ25tZW50LiAqLw0KDQpUaGUgY29kZSBjYW4g
c2VsZi1leHBsYWluLCBzbyBubyBuZWVkIHRoaXMgY29tbWVudC4gDQoNCj4gK3N0cnVjdCBydGxf
dXNiX2N0cmxfZGF0YSB7DQo+ICsgICAgICAgX19sZTMyIGRhdGE7DQo+ICt9IF9fYWxpZ25lZChB
UkNIX0RNQV9NSU5BTElHTik7DQo+ICsNCj4gIHN0cnVjdCBydGxfcHJpdiB7DQo+ICAgICAgICAg
c3RydWN0IGllZWU4MDIxMV9odyAqaHc7DQo+ICAgICAgICAgc3RydWN0IGNvbXBsZXRpb24gZmly
bXdhcmVfbG9hZGluZ19jb21wbGV0ZTsNCg0K
