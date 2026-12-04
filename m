Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370161;
	b=Lg3IgoH65glzxNInlxnt8JXSfjbwWOSahzqYTzW1DwQrWZzepAoRukQnjNx/N0REsTzZ
	 7ki9sLlYlSArNijbhzz3GRsPvaGT9joem/FPALyAfOmcqSzyEm02Iu/wIzii6Sqn5jPWS
	 wITrvWuYpQPSbJiawvrCs4uIokQKn5OkGHkTzZqN2x7VW7EnzjKWjRLKsn4yQ07EOIJB6
	 77wp+Lr41NjRLulNvC2PC4QaxVTPVu7JaZ6iJeVnf2uNF2DBg4LXYvM8HuCEQgfUhiEEU
	 bzu4u8kKlx/S1AS09OdnoULaxn1JexoR7XR7qSgQthP3mF6QD7i7z1KLazaETgiQlbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370161;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=it0913WicVtHzBXjvHLKjZx/XXLkjf/lPyA2ZuPkvGQ=;
	b=QQNjMdQNkUdPY42c/leM8/QSAXG3RpibLCwtBKwGTZdYvJSNEzZAmVV5e8NCfyD3RFVX
	 2OI0DFXEHlVYplO2Ou3O3WN1VE9jUkBbCbQvbUqH0pPxP/TgLdp9B4D5WZYcpp6hCDrTJ
	 W7LvF+n1ZrnyUegs7Ei8QFK4ujdfUsgxaww8a8zZzg9pDsk39F3zDCs+IySGhag78AoP/
	 td6cKlH1gGkO7CIXIofLGMCsYPIPjpPWdvU+4AGQ/a1HnE14vUSO8EtjOvO6BNKx/B6T9
	 xOtPmlWzI3XAxkYwp+Z1VQy0D4Q3LQ3c7ufOnghxKqfw+BfK2HImq+mOPprMMOToiig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="IpwAYhb/";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F20606A33D
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 07:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F20606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=IpwAYhb/
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B47gMBH12632254, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796370142; bh=it0913WicVtHzBXjvHLKjZx/XXLkjf/lPyA2ZuPkvGQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=IpwAYhb/vuN6Hem3mUhc44hQl98VH72sCnnvsfP8ITK6fID0l/2lKNRLQMuG7/rds
	 qOxBYPgBbCKApfDD5wwJkHpPfGtAbprJaBGi/oEJ5KdsUBXCDiOUKdcIJwQ4s3nlEn
	 gWFdCCEz7L0DFqRV9ZAfFuC4h93W4V2J1Z0OfjFn32iA3KREGygjvogtZJ6qEprf68
	 lc0cMdo3zsVO+2nB0KJSZBFiZqSbeGdwjtCSs9SozjS8nzzATlYHSq1c0Tz2/qUI2s
	 6huJe3rGp8UTWIz+ajevuWGQQw3vjuu9MKWaMOl61V0F9popRudzHlqzJfZK0lojKq
	 Cfw2erRHcpgxA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B47gMBH12632254
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 15:42:22 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 15:42:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 15:42:21 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Fri, 4 Dec 2026 15:42:21 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Robert Beckett <bob.beckett@collabora.com>
CC: Luka Gejak <luka.gejak@linux.dev>, Bernie Huang <phhuang@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, "matthew.leach@collabora.com"
	<matthew.leach@collabora.com>, "kernel@collabora.com" <kernel@collabora.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next 3/3] wifi: rtw88: add a module parameter to leave
 crypto to mac80211
Thread-Topic: [PATCH rtw-next 3/3] wifi: rtw88: add a module parameter to
 leave crypto to mac80211
Thread-Index: AQHdg2LpmN0bteMhSE6vwmV7jsgFu7dMfhsg
Date: Fri, 4 Dec 2026 07:42:21 +0000
Message-ID: <2f87b62e747e4d478511152841f99fb9@realtek.com>
References: <20261203-bob-rtw-next-pn-guard-v1-0-49f5fb2b7473@collabora.com>
 <20261203-bob-rtw-next-pn-guard-v1-3-49f5fb2b7473@collabora.com>
In-Reply-To: <20261203-bob-rtw-next-pn-guard-v1-3-49f5fb2b7473@collabora.com>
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

Um9iZXJ0IEJlY2tldHQgPGJvYi5iZWNrZXR0QGNvbGxhYm9yYS5jb20+IHdyb3RlOg0KPiArbW9k
dWxlX3BhcmFtX25hbWVkKHN3X2NyeXB0bywgcnR3X3N3X2NyeXB0bywgYm9vbCwgMDY0NCk7DQoN
ClRoZSBtb2R1bGUgcGFyYW1ldGVyIGlzIGRlcHJlY2F0ZWQgYW5kIGRpc2NvdXJhZ2VkIEFQSS4g
UGxlYXNlIGF2b2lkIHRoaXMuDQpGb3IgZGVidWcgcHVycG9zZSwgYWRkaW5nIGEgZGVidWdmcyBl
bnRyeSBtaWdodCBiZSBhIHBvc3NpYmxlIHdheS4NCg0KUGluZy1LZQ0KDQo=
