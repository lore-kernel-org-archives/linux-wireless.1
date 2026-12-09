Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798043;
	b=TGc8N/tlQ0uSaFgmxuZJd9LP2buLCn1h8vLqW+sC1cZ1dkim7NX2IWmponQznNzXxMYK
	 SYpSbg2PGr/9e+7Fvo1kQUlYQIE1SCdmby+/wRPxJD+uuBAK1jcz4rgbti/T3jgmS9qyL
	 BOekLy/lmRFeFKI+mdfhj5l3I2oM/JM42XMBWdQOSmaFX+nOPOueRGIZCCQEcZnXfRgxQ
	 VxBNQDJ8H0FvgQ+S6mcBXh4DH9NaVzReQGikuk0ZX4o4T5/7lyGZC05GsuTZn6P70MrFb
	 /XgjUld7+8JjI9XpKHdjveq7ysRWYStszvymc2uSfmcJlu0XxptAuu6XFbEEoe3ob/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798043;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ZVn7GotVbSs4ppdtMjplpj+cB//mIVGfzkCSU7EnxV4=;
	b=mcXnQiYVuqoCLvFVVx8ySC9KUacDPf3uKupMgYr3l18c1sWNOCM0cZ4bHNiVXpYGWJjl
	 gO0l7Lhe39HWF9ASYwkfhhJYlsYJzn6568U5WsBn1A/jk/ESjzF4BJEBvThe5729rgGrO
	 2kPjUQcSRnn3LoWBuT9hDg0GLmJr5PC49FRyUTwpGMyV4epzpF5SM/AUWL99V0JS+uZp3
	 j7bEoixVjurq73kx0NULb4h/ULDO6fgc6I7bn5kc+mEq5r4IlymLJzQaxwoydkWDb27hQ
	 BSGCSBxCq5FfTyM9g3OoW5MdoBiZ/6iekUzpaWNx+DSCa+kwehxFlsjF763nj/HgxJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=puFGdqNB;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA59606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 06:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=puFGdqNB
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B96XvKsA2536183, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796798037; bh=ZVn7GotVbSs4ppdtMjplpj+cB//mIVGfzkCSU7EnxV4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=puFGdqNB74ilJR7xsVAtx/scil19eTvhiSFDYkcLvJO7RvAiI0xcvXvdFgiwe31v7
	 r5ocAhHCe8k3V1XyM3rqVzYlNJ+vQeDYvMLQo635dB6TpkfCzz0F/GDcdMlSQ2c5KA
	 11udRhlR2peR3jR/MYd+pnqzbjEt1hi7mDvyZS7noGa9s8zE+coVnqcDZ4UXTr8NcA
	 gMgo1rfjy9ilYWpE8RLfwwkOXN0ogt4IFIlReGadwzkId/TWWc/XGRmKasW+29dW0T
	 Ilp+pYQz+sF7i8m1oNwyHv3REsV6/B6+EZ60FVtz1pW0McCri4DeXUofKDXLe2yJe7
	 uEuYJrNESfy5g==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B96XvKsA2536183
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 14:33:57 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 14:33:57 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 14:33:57 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?5L2V5pys5Y2O?= <a2321117678@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Topic: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Index: AQHdhiHBoiwpeEautUiz/Oq22+l5OLdRTPvwgAElz4CAAY+OoP//h64AgACJ2oD//6VzAIAAiJbA
Date: Wed, 9 Dec 2026 06:33:57 +0000
Message-ID: <39c1a0099bad4bdf8c63e7d19b54edc4@realtek.com>
References: <409a05d19f00469ebf8cbedc644345eb@realtek.com>
 <20261209062348.190322-1-a2321117678@gmail.com>
In-Reply-To: <20261209062348.190322-1-a2321117678@gmail.com>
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

5L2V5pys5Y2OIDxhMjMyMTExNzY3OEBnbWFpbC5jb20+IHdyb3RlOg0KPiBIaSBQaW5nLUtlLA0K
PiANCj4gQWdyZWVkLCBJIGhhdmUgcmVtb3ZlZCB0aGUgY29tbWVudC4gVGhlIHVwZGF0ZWQgY29t
cGxldGUgZGlmZiBhZ2FpbnN0DQo+IHY2LjEyLjI4IGlzIGluY2x1ZGVkIGJlbG93Lg0KDQpQbGVh
c2UgcmViYXNlIHRvIHRvcCBvZiBydHctbmV4dCBicmFuY2ggb2YgcnR3IHRyZWUgWzFdLg0KDQpb
MV0gaHR0cHM6Ly9naXRodWIuY29tL3Brc2hpaC9ydHcuZ2l0DQoNCg==
