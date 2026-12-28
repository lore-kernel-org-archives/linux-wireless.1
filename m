Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441881;
	b=0SlEy5gN17PCDR4HjUWzKfmoYl7lcq6z/kQ7vMG3etF+DD8Q+0Z9+625Zd8G/B76j6Qv
	 rCpiVE1G8zCHkK100JMhvn1JwVBgSOrZbgu0g0fbZuc79OccarKYPnrE3NhA2OlkiP/mB
	 bUlO+g3YgSwPdma/junXPWDK4Mhdzs0kDyRp1hEeYCvtYbLgwwLlNi546cZkcu9tS6X8w
	 2roXkNCg+NUkDsoM9oAn6+7vMvX4g3XHtty8PLEzL4Qqwh2xE4TyQkQidUCeMrk3fRvJ/
	 6Frci/cWwSkdeqEZzcfJ4usFVwm26jUt/NPuBtOg6pht3M1Kxo3NY2bW0MBTxvGJmZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441881;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Irie41OXZHlPn72L7qAKd1gnXG7NINNvDR/utMGQUkg=;
	b=0xJU5HseUJd+hbrvpyy9/LNUucwlRCgz7ICoFTK+7Qiz0frRcLEoy2W/7a3CTBcH4/J5
	 +JkXfwy9T9Lpo8IzZ5uLX33ua+bzbWhC72xLaU4NCU2WINCYkmfQ5J3BiNGm2iUWP2fvN
	 nuUsAgZtFas0zJM3h8/h9/wq2UYO0MEKOnRel7FaT34VuCcO4QCmcla3mrmYhU/UvMpgK
	 NO4exNzOaO9SDUpssYIsWpfXdyzBIERYAEdMoStNcjH1Ia2zVJfpouv1fwLM1C6MFPqyd
	 T4jM+7FaUBeD6thWHMkD/m462TiJSt4DnY/bGTUg7sCQUfZkfGyG76sboRo4p3spm+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=wTOQ6q1W;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C903606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 07:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C903606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=wTOQ6q1W
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS7B71Y02238720, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798441867; bh=Irie41OXZHlPn72L7qAKd1gnXG7NINNvDR/utMGQUkg=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=wTOQ6q1WDwknSPH6xnKwi22SBYOYA9CISbmoEOhT6vx5F6umOKMF/yctMw/KAJzvC
	 med5uUij9t/GjMkXTVK/zXURqpWjizwhQWkuW60E8KhEcyP6iJMBKY3V0qMshOjLnS
	 20T+U6O+ujrlDxHh6czy0QrzU2ojLAb7nkJcc01MP0cqAjSHgSmufUDV4qsOIvR6Dr
	 VyNIGonrM6BJi3EEvWCU5mA6RuEJshgKda/uh1VytBnPynln1ph922JH0ozLFHULmf
	 oKcccboXL4tAQmG9lbNYyklKodTSsQUFGJXB1+svawF0kzp1LBViT/dAeZfTRELwFc
	 oJrPrILsXyzpw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS7B71Y02238720
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 15:11:07 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 15:11:08 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 15:11:08 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "sanjusabu@proton.me" <sanjusabu@proton.me>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH 1/2] wifi: rtlwifi: btcoex: remove redundant max_interval
 branches
Thread-Topic: [PATCH 1/2] wifi: rtlwifi: btcoex: remove redundant max_interval
 branches
Thread-Index: AQHdleK2Glpc+gozT0irj1bieGLbHLdyCV4A
Date: Mon, 28 Dec 2026 07:11:08 +0000
Message-ID: <226c570ae102451f829d91d2a42aff57@realtek.com>
References: <20261227-rtlwifi-cleanup-2-v1-0-29a4763e4ecd@proton.me>
 <20261227-rtlwifi-cleanup-2-v1-1-29a4763e4ecd@proton.me>
In-Reply-To: <20261227-rtlwifi-cleanup-2-v1-1-29a4763e4ecd@proton.me>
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

U2FuanUgU2FidSB2aWEgQjQgUmVsYXkgPGRldm51bGwrc2FuanVzYWJ1LnByb3Rvbi5tZUBrZXJu
ZWwub3JnPiB3cm90ZToNCj4gRnJvbTogU2FuanUgU2FidSA8c2FuanVzYWJ1QHByb3Rvbi5tZT4N
Cj4gDQo+IFRoZSBtYXhfaW50ZXJ2YWwgPT0gMyBicmFuY2hlcyBpbg0KPiBidGM4NzIzYjJhbnRf
dGRtYV9kdXJhdGlvbl9hZGp1c3QoKSBhcmUgcmVkdW5kYW50Lg0KPiBSZW1vdmUgdGhlbS4NCj4g
DQo+IE5vIGZ1bmN0aW9uYWwgY2hhbmdlIGludGVuZGVkLiBOb3QgdGVzdGVkIG9uIGhhcmR3YXJl
Lg0KPiANCj4gU2lnbmVkLW9mZi1ieTogU2FuanUgU2FidSA8c2FuanVzYWJ1QHByb3Rvbi5tZT4N
Cg0KQWNrZWQtYnk6IFBpbmctS2UgU2hpaCA8cGtzaGloQHJlYWx0ZWsuY29tPg0KDQo=
