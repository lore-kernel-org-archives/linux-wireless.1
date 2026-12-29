Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510763;
	b=13PaVMScTMA7vJxwDWxftqcO/pkSfgcLLrD+2wqhF36pKtoGjw3wtf4hhYRPjA3fWtid
	 +4J/kfZ0BlektJMP3jrVCytJWrb0pTlfetRf5eQlM82YoHzNDUY1C70cMr0tlx6FivJzz
	 oTU5QNijfrN9yFdjXV/jBl/Erk+gquFpZhy7MnLY7YUVJ9L/xwuHh9/clOsRc9DxGmDSz
	 8IykONNhw0V3gtzr8Rruho4pUsLGZkHPHqR0cxbOo2/AWz/PEz/gFbBL//Va0L6vnQmY9
	 1Duz5GTTeGt4opRKe/1nHskktUS/Po/laJj95pi7uHIRTwwItwx0V/Wbg+8svYEtePA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510763;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=T/nVv0C8aHJ5kFUpMib0gzrbG4Or0b/i+keaqMshfXs=;
	b=H8ZihSGe7lUwPgrQu9HwTAIQGpQkd69Gdu6ZNv63QRAZXQpQBXYzmZQQOWU0mPpTZfau
	 9fR5iIYNpF81o/meF2q1k8OrBXG+Ze6RJcctQ+guvO3MiM6x23FveqxmdlooAlbf7bMXB
	 vP3OapEUCo/0nm4cJl16GXEHvZw02OVD4xEk3Smq/cNqPzhmcMaL6Yek13J08BCFJpZ0M
	 +xbloHTgksInKjN/44T0XQc7x2HNhuNoNzkMz9xJq9c+Z8KQdzNCCB0S29Gl1cluvF0kU
	 XAqjeqP4EZYedHYJ4UZI7GM3iIUQQ1LIwry7Mlr8AAtg3h3GRWbG0537Boszx5DGb3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=uQmb8LkT;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BC5606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 02:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=uQmb8LkT
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT2ItcdE2912185, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798510735; bh=T/nVv0C8aHJ5kFUpMib0gzrbG4Or0b/i+keaqMshfXs=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=uQmb8LkTve42FH6e3tO66yjJBeUDubXlqRttynU0le5zox5MPSPJD+TWTgI4oDU2a
	 zJumaEJisCwE8x2Nq/HbHJgUU5eojjvPjv61w0hRpkC4K+GTdPqKa3V+xyxgUweVKe
	 F/pqzh5uvz8ONt6b32TgZf/PiZUZGM/IJ2o5+dGbC8+KCXvPiFtNC1UKFoyIvDR8LJ
	 3T9WD5MXA7Wji1E89H4vHcB0jWhalfg44eYX96mBdfbcbzA1TxkT+UYBzAxAF/CxvV
	 k0s/zxAsxZf18QpnQzma771vBX8g6EO+CJwu4EtDbS86Z9mH9C/s6NjgFEXjMXWCJQ
	 bCMSsjzz6xD+w==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT2ItcdE2912185
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 10:18:55 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:18:54 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 10:18:54 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?utf-8?B?R2VvcmcgTcO8bGxlcg==?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v6 5/9] wifi: rtl8xxxu: set macid in TX
 descriptor for 8188e
Thread-Topic: [PATCH rtw-next v6 5/9] wifi: rtl8xxxu: set macid in TX
 descriptor for 8188e
Thread-Index: AQHdjJOhgB1uTdsyf0eRuhJ3TK92TrdzXA3Q
Date: Tue, 29 Dec 2026 02:18:53 +0000
Message-ID: <a03e3cfed3f44308a5cc3daa059656e1@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-6-mehmet.fide@gmail.com>
In-Reply-To: <20261215125548.2635981-6-mehmet.fide@gmail.com>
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

TWVobWV0IEZpZGUgPG1laG1ldC5maWRlQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEBAIC01NTc1LDYg
KzU1NzUsOCBAQCBydGw4eHh4dV9maWxsX3R4ZGVzY192MyhzdHJ1Y3QgaWVlZTgwMjExX2h3ICpo
dywgc3RydWN0IGllZWU4MDIxMV9zdGEgKnN0YSwNCj4gDQo+ICAgICAgICAgc2VxX251bWJlciA9
IElFRUU4MDIxMV9TRVFfVE9fU04obGUxNl90b19jcHUoaGRyLT5zZXFfY3RybCkpOw0KPiANCj4g
KyAgICAgICB0eF9kZXNjLT50eGR3MSB8PSBjcHVfdG9fbGUzMihtYWNpZCA8PCBUWERFU0M0MF9N
QUNJRF9TSElGVCk7DQo+ICsNCg0KI2RlZmluZSBUWERFU0M0MF9NQUNJRF9TSElGVAkJMA0KI2Rl
ZmluZSBUWERFU0M0MF9NQUNJRF9NQVNLCQkweDAwZjANCg0KVGhlICh1bnVzZWQpIFRYREVTQzQw
X01BQ0lEX01BU0sgaXMgY29uZnVzaW5nIG1lLiBTaG91bGQgaXQgYmUgMHgwMDBmPw0KDQpJIGp1
c3Qgd2FudCB0byBzZXQgdHhkdzEgYnkgbGUzMl9lbmNvZGVfYml0cygpLCBsaWtlDQoNCiAgICB0
eF9kZXNjLT50eGR3MSB8PSBsZTMyX2VuY29kZV9iaXRzKG1hY2lkLCBUWERFU0M0MF9NQUNJRF9N
QVNLKTsNCg0KPiAgICAgICAgIGlmIChpZWVlODAyMTFfaXNfZGF0YShoZHItPmZyYW1lX2NvbnRy
b2wpKSB7DQo+ICAgICAgICAgICAgICAgICBpZiAoc3RhX2luZm8pIHsNCj4gICAgICAgICAgICAg
ICAgICAgICAgICAgcmF0ZSA9IHN0YV9pbmZvLT5yYV9pbmZvLmRlY2lzaW9uX3JhdGU7DQoNCg0K
