Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442348;
	b=TgIw/7etlwdqMpzydgRyU8XOIwX0CERmt3VDD3x77Aa5lQnWRD7KgcFHDs8dO/AXQ/HW
	 xpY1x056uU44xbqsT+SOt5F04Xy8ZWDrRm874WKcgdju6K+dhS7E/ocgPybO9XfuuOgBn
	 ey/gd7rcl3Ppz7yKSNoEZoKnSl2ofUYTa6QAX6oS1uc+vgOwu0hpISe87LbGAjUZxa4SW
	 xyHvx/BnYLP+mpswOaPE0Na+s8g3D3EVFIej8Vw8Rs6un255l0y4mdYa2FpXUj04DMNtv
	 3whoycYMMglW1tcA8padDE3np/UPBZ4RRZmKFqRQHXrPvDNPOFVuhKFTfXvtoGYZTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442348;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=oQ16eWgL4CGPNX8Qu/iS8pRe2viSKc1yWLnXVdfnl6o=;
	b=yxsXPtE2ZXrv5zCTmg1NGIi1zkM08eYgoePb2+mWnV5JBKlDYt2hPYuGQVIZRzMcUYTE
	 Fj8RL5mYpL6mW4uBY7r+HqlQQZwbkf/vCxcv7vmFIrZJ4IDEnPuLLEIQ1VPda8PSINMpv
	 JIaa1l1b6dQ5hAzTH8Ma7K4kv2r3dekom1qjM/ln5x+XGxLi4R6xWziPl3v0proVwByxz
	 fTlDZoC3p26KgK1hfSjUFrq6VBRr6yVa/Upw22El3QPGG8VfEuRzcC47jM9AHt9sFMim0
	 MQES5nxQ+9K0o8H9Sow+Au3jRQQwRJ5IPlfoCL9emGFzua5sr3ckL/hIsT8bJrI3RkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=U8FAMh9E;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2503606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 07:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2503606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=U8FAMh9E
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS7IrBT22242360, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798442333; bh=oQ16eWgL4CGPNX8Qu/iS8pRe2viSKc1yWLnXVdfnl6o=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=U8FAMh9E0uHS2KLpZGmL2lwzYEkkqqIpINSzOCzOZiY5HguYDfh95DnCf8UPNFo2i
	 3wJQy0ZaUENeWM5rTS+lV8SY/sy6yhQR2/Q6/Z9uT4ivYfH0g30TXVadtpfWNnvvo+
	 jiSQbyl8SzJHr52kAxkP5QzUGRgHN1porjIhuFupLmn3pDTaTxI+os1z2YN37zFWgt
	 3dxVixeO97bZtaFl8nIOhhh4EUroXVOEEEjWCnOt+REmnNKW1fHmLLzmKb2Tpe1duN
	 X5/HM8jQPFqVfiYybwwCnI+sLECSdVSkLTtSlbLkalQwW41Mtzg3p3fDjapJfAI74d
	 IurQb+6WuOTsQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS7IrBT22242360
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 15:18:53 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 15:18:52 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 15:18:50 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 15:18:50 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "sanjusabu@proton.me" <sanjusabu@proton.me>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH 2/2] wifi: rtlwifi: btcoex: merge identical cur_ps_tdma
 branches
Thread-Topic: [PATCH 2/2] wifi: rtlwifi: btcoex: merge identical cur_ps_tdma
 branches
Thread-Index: AQHdleK2d6CfOS7d2Uq3b+x/xsZ36LdyCvbQ
Date: Mon, 28 Dec 2026 07:18:50 +0000
Message-ID: <28a7d535fed6432096d78f5e1066b925@realtek.com>
References: <20261227-rtlwifi-cleanup-2-v1-0-29a4763e4ecd@proton.me>
 <20261227-rtlwifi-cleanup-2-v1-2-29a4763e4ecd@proton.me>
In-Reply-To: <20261227-rtlwifi-cleanup-2-v1-2-29a4763e4ecd@proton.me>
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
Cj4gDQo+IEluIGJ0Yzg4MjFhMmFudF90ZG1hX2R1cmF0aW9uX2FkanVzdCgpLCB0aGUgYnJhbmNo
ZXMgZm9yDQo+IGN1cl9wc190ZG1hIHZhbHVlcyAxMiwgMTEgYW5kIDEwIGhhdmUgaWRlbnRpY2Fs
IGJvZGllcy4NCj4gQ29tYmluZSB0aGVtIGludG8gYSBzaW5nbGUgY29uZGl0aW9uLg0KPiANCj4g
Tm8gZnVuY3Rpb25hbCBjaGFuZ2UgaW50ZW5kZWQuIE5vdCB0ZXN0ZWQgb24gaGFyZHdhcmUuDQo+
IA0KPiBTaWduZWQtb2ZmLWJ5OiBTYW5qdSBTYWJ1IDxzYW5qdXNhYnVAcHJvdG9uLm1lPg0KDQpB
Y2tlZC1ieTogUGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+DQoNCg==
