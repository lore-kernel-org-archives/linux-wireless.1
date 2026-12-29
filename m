Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512017;
	b=5mTju55taM+BaIrP3yOw0zuwiy1UxXyejwtI8SQ2oi/hxU3yhoB6GVAO+Nd16JhmpPXE
	 r83GpQo8T0sZ0Iy+HwTzitQXWoJYrhtKW8GYzp6YjrsebiM+vUDHKTVuaARhDSl67K4YN
	 s4aGIntnrZ1d7HsG4wMBd6mlFbMV6FgpQ6Kaa9uym/HvXIpzUBFygHQCe6PsTuqbWF8Fd
	 ilVNBnNuIjwHJPwGXhDdDW8Ss0uygtBKu+28n2zBzrOImEowE2LWIIln2j/kkZokbInNI
	 ZEBvV0P5UptgAxSxmIFF3NKGW9hiy837cAdz3Em1WflRANuJ6Am9miGaoEfqx32Jamw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512017;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=eIbxS5MLovIcaGID32u215x6weL9DjMBn8WpKsz/Lkg=;
	b=smFrtB3iKb9DzrMF7TOGdV3dlJfHC19cQ3qrOl+8CI37ZeIddxL1Z2K3QvZ0xFJ9T4eJ
	 gTBI9OlTKAloDT15wbjSE0d3V1tD4W5bbJ/7NR+1pkByi7mCfehAxvojf7H5YLMrqSa1I
	 ym+23GN++B4TYQVek3z6FxXMotNJ9UXUIaoYvm9NXU5kLDYo/670MQvg0gJMpZzS96PoA
	 WFPBxtbx52BlPhbAEWkEjnQNpF7mn/o4aQw7MhmKrpkpy/6A0eG/VnIdD/qehgK2aIE5r
	 tuTifMEhydCgNLE18OyhKd0UW8vEWsjIslfJdC0p0I2PhQfArPDPY5V2rA/fuys2s6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=LbP3hGoz;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F233606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 02:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F233606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=LbP3hGoz
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT2eCRi92920660, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798512013; bh=eIbxS5MLovIcaGID32u215x6weL9DjMBn8WpKsz/Lkg=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=LbP3hGozA8W84H6LKk2JcvtsYVPqv28QPLbxIA4pEx6FlDFijdgZ1Fwzb0tYB4QoT
	 O0if13sylpxJbut5R6Vt2w6c9U4X7RQ8tJogKg3AM8ZLl/c2sastl6X5nKLOBcpFXX
	 jyFdhKvXxQkxIL66T1V7Ry9D3/XOcRvnNFeJTjRtM/sRVjj4I3P1ntpmK/nRD7Kjt4
	 XvpJmJF/M9xiEQNuY+0sbBTHIF1I9vtlx/UgciyDFVb4EXKSOqv1ZS/pfaPsVqlrul
	 0CBmCxrTxVv5TRW9VMAIcza5UhDHezdbh6ugfuk7C2xmXVi13QFI/IUOZFik4WsaBn
	 5ofNVPQysc8pw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT2eCRi92920660
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 10:40:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:40:08 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 10:40:08 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "maoyixie.tju@gmail.com" <maoyixie.tju@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtl8xxxu: validate RX packet size in
 rtl8xxxu_parse_rxdesc16()
Thread-Topic: [PATCH rtw-next] wifi: rtl8xxxu: validate RX packet size in
 rtl8xxxu_parse_rxdesc16()
Thread-Index: AQHdjQVOz/DsUdXPgEuJn1IrLI+5WrdzYSMA
Date: Tue, 29 Dec 2026 02:40:07 +0000
Message-ID: <9063a3d4905e4f93ad5985f0ba0e0aff@realtek.com>
References: <20261216-rtl8xxxu-rxdesc16-size-v1-1-94bad6768047@gmail.com>
In-Reply-To: <20261216-rtl8xxxu-rxdesc16-size-v1-1-94bad6768047@gmail.com>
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

TWFveWkgWGllIHZpYSBCNCBSZWxheSA8ZGV2bnVsbCttYW95aXhpZS50anUuZ21haWwuY29tQGtl
cm5lbC5vcmc+IHdyb3RlOg0KPiBGcm9tOiBNYW95aSBYaWUgPG1hb3lpeGllLnRqdUBnbWFpbC5j
b20+DQo+IA0KPiBydGw4eHh4dV9wYXJzZV9yeGRlc2MxNigpIGRvZXMgbm90IGNoZWNrIHRoYXQg
dGhlIFVTQiB0cmFuc2ZlciBob2xkcw0KPiBlYWNoIHBhY2tldCwgb3IgdGhhdCB0aGUgZHJpdmVy
IGluZm8gaG9sZHMgdGhlIFBIWSBzdGF0dXMuIEEgc2hvcnQNCj4gdHJhbnNmZXIgb3IgYSBiYWQg
ZGVzY3JpcHRvciB0aGVuIG1ha2VzIGl0IHJlYWQgdXAgdG8gMjggYnl0ZXMgcGFzdCB0aGUNCj4g
ZGF0YSB0aGUgZGV2aWNlIHNlbnQuDQo+IA0KPiBEcm9wIHN1Y2ggYSBwYWNrZXQuDQo+IA0KPiBG
b3VuZCB3aXRoIGEgQ29kZVFMLWJhc2VkIHN0YXRpYyBhbmFseXNpcyB0b29sIHRoYXQgd2UgYXJl
IGRldmVsb3BpbmcuDQo+IFJlcHJvZHVjZWQgaW4gYSB1c2Vyc3BhY2UgaGFybmVzcyB1bmRlciBB
ZGRyZXNzU2FuaXRpemVyLiBOb3QgdGVzdGVkIG9uDQo+IGhhcmR3YXJlLg0KPiANCj4gU2lnbmVk
LW9mZi1ieTogTWFveWkgWGllIDxtYW95aXhpZS50anVAZ21haWwuY29tPg0KDQpSZXZpZXdlZC1i
eTogUGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+DQoNCj4gLS0tDQo+IFRoaXMgYWRk
cyBvbmUgY2hlY2sgcGVyIHJlY2VpdmVkIGZyYW1lLiBXb3VsZCB0aGF0IGJlIGZpbmUgaGVyZT8N
Cg0KVGhhdCBpcyBmaW5lLCBidXQgaXQnZCBiZSBiZXR0ZXIgdG8gdGVzdCBvbiByZWFsIGhhcmR3
YXJlLiANCg0KDQo=
