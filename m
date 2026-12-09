Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784412;
	b=g9TMNG0f8sA6miPvk3UD4ms/UFcq50CCoEXumOYtxceZVky+GKyn9RFi9DALExMgBheQ
	 m0izXCrXfPFg6cuyrbW9RNvrAkpTSwwvhFeYqfBJk+ol1vfVYfaBfFRfW/S3relk8AVyf
	 3Pgt1EdkBlYY1SHTm6b1RzaCbfD78N/6ALI9CMmlGWX+8iiggux/+4aRpMsrwkaXjNstT
	 NrNKzPXZWdeiRFk7FCwL/UMgx6+DmuonDfUvRjfoL4pyDxMHAy5Oh/Nm+TWHvmdmD2q2t
	 K0XGcnxwnF6QSUslkB6ZlSAMeFlYLSke4rDz+Y/2AYGVZMWmJsh/WvaxAUgOt1Vx7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784412;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=8k4b6kswomVQLUX7QxWf11qWxJK1fglaJ3kf1w8Krp4=;
	b=GDCWWsNe/tkw4dwgHmivcheB5tcZ/Xs7XREArvbDdbm5tKfa7GCQok2IBClS1moOh/CP
	 t7W8pfurmYEAh3M0o1sOMifcPayHrYC3ZqJ9IuVWgSQ5QN2QZ1OQf+8ZiqwzAWvYs1139
	 h7O51T64dQbnrkLTjEKpFoDE+kk7T2Gry36lNlYCgqukVACWm80vAM2QamLof4VnTCmhV
	 d7oRhQXAa4pO+aOaAkuriS2NJICAFxUk0tX4ZZZxcWEMi08EgHiL4+iqPij412u9c/Oo8
	 6DN50wpvtzs22JQm08xSvMrQURqnqCANx0DWHscxWDmPEbQfA1+vT9osFwV46qcU5Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="MAA0d/Mw";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A96606A32D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 02:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A96606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=MAA0d/Mw
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B92kkVP32424221, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796784407; bh=8k4b6kswomVQLUX7QxWf11qWxJK1fglaJ3kf1w8Krp4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=MAA0d/MwarsNXKFQo91yHGaEgV+yYnbmim8ZM2vo8BdHODoNGhwijzQbWeIAeXhLr
	 9z5Anhahfc4CaA7TqlNKHyaiuueHOxih8VFUEaPRUPfkZWFGWcxvGlC+ZhNfU+6F9W
	 DOww7/s/p2oBnBnXMHA1PYub7kHUen65VvEoFs1MEqkYM0R8B0uKkkeBtqbIUhTgum
	 elnM9wuMiik+6rKPPgyWYRTcSvTmAag8eWsT0o3oWSULSCLnRsOT1pRsnTxJbryENb
	 bobIuVOiWD9PirmaxqVr93YlbJFgb/qO1Mp6C53z8+4LcWbhZIqX8DD3+lucgwDiiM
	 AOltbnkY0Thaw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B92kkVP32424221
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 10:46:47 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 10:46:46 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 10:46:46 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 10:46:46 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?5L2V5pys5Y2O?= <a2321117678@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Topic: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Index: AQHdhiHBoiwpeEautUiz/Oq22+l5OLdRTPvwgAElz4CAAY+OoA==
Date: Wed, 9 Dec 2026 02:46:45 +0000
Message-ID: <c5ee63392c494db7920411c93a535f8c@realtek.com>
References: <CAD2ExEhy9u1w=igS3=YrJw=xof0C8tcx9AVR9HRNQJbS+0a3TA@mail.gmail.com>
 <2e7f4f3bbec148fa8e9f0e29c772cadd@realtek.com>
 <CAD2ExEgUJeqmy3qr-W3+tNhQAzOu3d-cXqGuyehjxhDkWHVTMw@mail.gmail.com>
In-Reply-To: <CAD2ExEgUJeqmy3qr-W3+tNhQAzOu3d-cXqGuyehjxhDkWHVTMw@mail.gmail.com>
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

5L2V5pys5Y2OIDxhMjMyMTExNzY3OEBnbWFpbC5jb20+IHdyb3RlOg0KPiBJIGZvdW5kIHRoYXQg
dGhlIEdtYWlsIHdlYiBlZGl0b3Igd2FzIGNvbnZlcnRpbmcgdGFicyB0byBzcGFjZXMuIA0KDQpG
b3Jnb3QgdG8gdGhhdCBpdCdkIGJlIGVhc3kgdG8gdXNlICdnaXQgc2VuZC1lbWFpbCcgdmlhIGdt
YWlsIGFjY291bnQuDQoNClBpbmctS2UNCg0K
