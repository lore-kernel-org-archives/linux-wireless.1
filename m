Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692485;
	b=HowvxCI6wMCxRe8Aujvc2oFIpM9Yd/tTSvUrTAzUYW8VB47UIENvu7SXD3bHqWFe1s8a
	 kJkpGqbjh7xpMwFK5v1KxfuDX5VQbPY/R8edq1H7/eK9RGW/dZ4lck273TbHPxzULI1xe
	 P0IVhBe8kvNdaOdYHNphVFQZcKcnCLyWiAHz6B4y5bSHeIG+zu82q8bmVv/tQ/f8jPmww
	 G2M9ECthxafVX6s9E4TReBXVQ1LDRh7hUCgCpmrqZCJZGNzrOW44TfS3d2JgyVynG3N6l
	 B4zcL/IObtzeNMKpoIQOQrSOHVjbnqCKut+h+2Lt8zrUBqe+XdWGfxK1sJyg38/wDbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692485;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=DZ7cbL4y6eDshKpHTBWm2aRt+MnwIaU9F8X9aI3cOqs=;
	b=KIEusJs0utVS071GkEd2/blIn8P8761HHnnznbbJf/8XJFdoLwzU3rVDZPnKkJjOop5R
	 +bCRv3g8zd9j4jzmKhPNPrBuA0j/W5PV+SbzbYTEyx0jTXmUBZYJfl+nNqHTz2GRH/RkW
	 ReJTA1mIb4eHVU/MM/SjXVaOQd9libKmDkljwhdyp7QR5MRbyhyALDqi+Ahqm/eEjHE1e
	 awoCkxRacshgtYgOew0xoL7jwjHRFSYbK2IueBHwicv3VqRF6mVOTOrC7Vz7kofqgTdPT
	 AHAlBnGf6Mi3PzM9L+T/KTvn7v3vN9i6KgVyobICUKuZhm92uadTvoReuvIhjbF9pSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=h9FsOAaV;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9097C606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 01:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9097C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=h9FsOAaV
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B81Edp861375572, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796692480; bh=DZ7cbL4y6eDshKpHTBWm2aRt+MnwIaU9F8X9aI3cOqs=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=h9FsOAaVMsmRXSSUZLClfBHy4CG54LeawaePXv5D0TOiRPW9wIZEHD82afrcatDgF
	 cP9U1AM3tdAUE94bB8AAp/kKEBjzIhyHZxMwZZLXXqBv8RQqVmSDug6L1EWb1pgqry
	 AjX8Fc1NDL4i3pIA3PZV8XntZYNgxeIlWvcLMToa3iiejKaTHrWz8JpLndoxCPAef6
	 m8LS0fz7cMpv4npBbninpC9kSPzWIeTCI2kqZmefjAyhvOYVakVX7bs2TzpPPO4gng
	 VA2cZ32dFXKIaU0zgUdosd1aFeBJbLBiz1dIn7Y8zXuNi5f1oBoYofNTP6yUCl1a3B
	 MfqvLvhcBoGRg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B81Edp861375572
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 8 Dec 2026 09:14:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 09:14:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 09:14:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 8 Dec 2026 09:14:40 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Serj Grey <sergio.greiner@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: BUG wifi: rtw88: 8821ce: hard freeze on HP All-in-One 24-f0xx,
 needs ASPM/LPS-deep quirk
Thread-Topic: BUG wifi: rtw88: 8821ce: hard freeze on HP All-in-One 24-f0xx,
 needs ASPM/LPS-deep quirk
Thread-Index: AQHdhiY7zzMXMA6v6UOpbvNvWtkszbdRRNrw///+sgCAARLRwA==
Date: Tue, 8 Dec 2026 01:14:40 +0000
Message-ID: <4888e8903f6c41b9b7f0da5d086736ab@realtek.com>
References: <CAOTjg4xvfqc1HUwdapXO0X=h18ch6TWckfkg7Gge48ssy5+vcA@mail.gmail.com>
 <b32c6cb333bb4d348287ff535fcfb750@realtek.com>
 <CAOTjg4w+_trQkcJMGhg7j_Fq1v7sPonZS+Jiq+nSkmVTDe_BOQ@mail.gmail.com>
In-Reply-To: <CAOTjg4w+_trQkcJMGhg7j_Fq1v7sPonZS+Jiq+nSkmVTDe_BOQ@mail.gmail.com>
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

U2VyaiBHcmV5IDxzZXJnaW8uZ3JlaW5lckBnbWFpbC5jb20+IHdyb3RlOg0KPiBIaSBQaW5nLUtl
LA0KPiANCj4gVGhhbmtzISBIZXJlIGlzIHRoZSBlbnRyeSBtYXRjaGluZyB0aGUgY29uZmlndXJh
dGlvbiBJIHRlc3RlZA0KPiAocnR3ODhfcGNpLmRpc2FibGVfYXNwbT0xIHJ0dzg4X2NvcmUuZGlz
YWJsZV9scHNfZGVlcD0xKToNCj4gDQo+IHsNCj4gLmNhbGxiYWNrID0gcnR3X3BjaV9kaXNhYmxl
X2NhcHMsDQo+IC5pZGVudCA9ICJIUCBBbGwtaW4tT25lIDI0LWYweHgiLA0KPiAubWF0Y2hlcyA9
IHsNCj4gRE1JX01BVENIKERNSV9TWVNfVkVORE9SLCAiSFAiKSwNCj4gRE1JX01BVENIKERNSV9Q
Uk9EVUNUX05BTUUsICJIUCBBbGwtaW4tT25lIDI0LWYweHgiKSwNCj4gfSwNCj4gLmRyaXZlcl9k
YXRhID0gKHZvaWQgKikoQklUKFFVSVJLX0RJU19DQVBfUENJX0FTUE0pIHwNCj4gQklUKFFVSVJL
X0RJU19DQVBfTFBTX0RFRVApKSwNCj4gfSwNCj4gDQo+IEkgdGVzdGVkIGJvdGggcXVpcmtzIHRv
Z2V0aGVyIGFuZCBoYXZlbid0IHRyaWVkIGVhY2ggb25lIG9uIGl0cw0KPiBvd24sIHNvIEkgY2Fu
J3Qgc2F5IHdoZXRoZXIgYSBzaW5nbGUgcXVpcmsgd291bGQgYmUgZW5vdWdoLiBJIGFsc28NCj4g
aGFkIHBjaWVfYXNwbT1vZmYgc2V0IGR1cmluZyB0ZXN0aW5nLiBJJ20gaGFwcHkgdG8gdGVzdCB5
b3VyIHBhdGNoDQo+IG9uIHRoaXMgbWFjaGluZS4NCg0KQ2FuIHlvdSB0ZXN0IGVhY2ggb25lIGZp
cnN0PyANCg0KUGluZy1LZQ0KDQo=
