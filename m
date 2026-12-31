Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681260;
	b=CXNB34P10bOAajl2nhfbXYRVPaP9P7w7n6ontNgCy4t87tKS9R+IZ8O8+Rl5eDqBYDgp
	 b+eCze6J0oFVlx/nH8Q7DRsjV9fPSCWz/6kW3TY2txmpCg6HOiCEmL1DAmtYf9DY4SCGq
	 C6G098z+cZJKrRPTizaunG9awxgRKZVvzI9Uh832Q4lYsloS7bfX0AxH/zndA9qIO0nJe
	 asrizda7Xkk45u/g+BSNwzv767Rvlp5jUq4D1VH2+uEqFez26EaPfFgDf/mlOkBk9Iqbv
	 K2zq4N0FwGMtOKmYfMR2Y2kS6vJqC+Tt08eaVA44NPRKpJorh7P47L7z0LHsbOgEmmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681260;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=gUbs6U7oDkwkSUbcX6k5wiT/qJ4x4eZ89GE1daHN8MU=;
	b=eecti1OP7Pi1VMB4wo0ylpNufkAA6fhMrcCvLzllbF8fnDPkchkJzHp48aj7LT86Y7FI
	 ldMSLRKA7zn8bRXEMJJViAbzHTRc4xmfdMc9NLSEp+W5sdrU1JQBSWsyhwDlehBrSUNhv
	 6BLqKJyTKxEgokU32bJe6f63BmyaAIeUxRyqzQKhJmwX0pRPckyvj3qzhIps1xAlNU2qr
	 TdVbvuojcbzObOcFcLAgdQDBNYZc1O0I9+1+tXVLtHHxFdCFpd0rLhzU2ulBiefWWvwx/
	 Qql1FhEN4ijq28B50d6iDyb2RfejJtmeI4FVhgCiR4MRHq9dXragY/jwYO41VrUNQwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gnNgVx9A;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52515606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52515606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gnNgVx9A
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV1eUp45423541, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798681230; bh=gUbs6U7oDkwkSUbcX6k5wiT/qJ4x4eZ89GE1daHN8MU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=gnNgVx9A1smKK/cGxCP5vUASG5FxLEsR9KZLY4cxHEt9DxPXNd2ZYZwFO+U3Rq5/B
	 6PAfikThq0/568HXYBO2RdgGdYKKL1wuyhTBm/oMDwBHnJlqZBD1WrDaeshg2eNVHU
	 KTR62YoSUj4g9ocJAIPt53IsVHzxFZEzrbkeBo96vXnWXzYUsKtaWt5GCsNORifiU8
	 uPvE+881cjawCxA3O/yrT5cdrtmJfxODtdDGmP31dDjX9MtwFZHOn4VCsPoilspfVP
	 B+12CESULE3ag06buEhVFHY/RVgE7JuPENgEsnzFEU8IhNvx5Trx7Kl/lF6QrqTwti
	 anc5V0Irw+qCQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV1eUp45423541
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 09:40:30 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:40:30 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 09:40:30 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "sanjusabu@proton.me" <sanjusabu@proton.me>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtlwifi: btcoex: merge identical coex
 table cases
Thread-Topic: [PATCH rtw-next] wifi: rtlwifi: btcoex: merge identical coex
 table cases
Thread-Index: AQHdmHhPaifgbT6Pb0OK/ARlqX60Ord2Xofg
Date: Thu, 31 Dec 2026 01:40:30 +0000
Message-ID: <e92ff2fd6f1e4f8681b1edee4f0ab2e3@realtek.com>
References: <20261230-fix-coex-table-cases-v1-1-26005fe8e2c5@proton.me>
In-Reply-To: <20261230-fix-coex-table-cases-v1-1-26005fe8e2c5@proton.me>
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

DQpTYW5qdSBTYWJ1IHZpYSBCNCBSZWxheSA8ZGV2bnVsbCtzYW5qdXNhYnUucHJvdG9uLm1lQGtl
cm5lbC5vcmc+IHdyb3RlOg0KPiBTdWJqZWN0OiBbUEFUQ0ggcnR3LW5leHRdIHdpZmk6IHJ0bHdp
Zmk6IGJ0Y29leDogbWVyZ2UgaWRlbnRpY2FsIGNvZXggdGFibGUgY2FzZXMNCg0KSSdsbCBjaGFu
Z2Ugc3ViamVjdCB0byBwb2ludCBvdXQgZnVuY3Rpb24gZHVyaW5nIGNvbW1pdHRpbmcuIA0KDQp3
aWZpOiBydGx3aWZpOiBidGNvZXg6IG1lcmdlIGlkZW50aWNhbCBjb2V4IHRhYmxlIGNhc2VzIGlu
IGJ0Yzg3MjNiMmFudF9jb2V4X3RhYmxlX3dpdGhfdHlwZSgpDQoNCj4gSW4gYnRjODcyM2IyYW50
X2NvZXhfdGFibGVfd2l0aF90eXBlKCksIGNhc2VzIDcgdG8gMTIgdXNlIHRoZQ0KPiBzYW1lIGNv
ZXggdGFibGUgdmFsdWVzLiBMZXQgdGhlbSBzaGFyZSBvbmUgYm9keS4NCj4gDQo+IE5vIGZ1bmN0
aW9uYWwgY2hhbmdlIGludGVuZGVkLiBDb21waWxlIHRlc3RlZCBvbmx5Lg0KPiANCj4gU2lnbmVk
LW9mZi1ieTogU2FuanUgU2FidSA8c2FuanVzYWJ1QHByb3Rvbi5tZT4NCg0KQWNrZWQtYnk6IFBp
bmctS2UgU2hpaCA8cGtzaGloQHJlYWx0ZWsuY29tPg0KDQo=
