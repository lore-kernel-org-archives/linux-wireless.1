Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383979;
	b=KEc704sMLeTLpjaQxbU2jWX3L+/I3t/TSsWxy3XQT0fInlLfy84okZi9nJ5OoWjvT7tG
	 YMkhFcwzmBtCQwKDDjc6w8JBXKWR5+8UyL5HYj7elDEaRWbF9EufksGjezot0pnz/x/to
	 GUhN9n1ueEBbwgA0MIlWLPMGy2wyuV7QaFjkNRmO5nPd68u7hP5mh+5pX/iZjpFDg3/6K
	 5gefHNGIsltkB/KxjoMsc90Y1IGKETGSpZAkTH2FQz0+furjmbIYKtA1aCvt/rx339c8a
	 FsxF4B9myQWTMSL/xbCpyXZYKYRg2u2llLUgOpHRCrXGd+XdaXEsYnbNzmxxQerdWKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383979;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=nFtkO3zi+y9XkxEu/oS64BlHCmUKtkIjepKiHqiBSPQ=;
	b=FpLe1ccf5o6VBbdKxF1I/Nys56NBJT+NFtjNF6GRqME/SfypECaNNIaKQcB0GwKa/1iS
	 nwji0etej2cjghsgvC+iCIgjA4pMWCkVrQE4HCGj9hsk+i55XDO9hhZ57WRE4UQ0gsvQW
	 Z12NHZz0eADWuH32FLQRvOD/gPvV/biCgvKuL+I+0T4SfenCDz+CSsWGAFk7YBAUskINH
	 y46QRi4dlcXCIVx6zk3PJmtPl1FiU8daxSLaWhF3yTxPyjlieounq5i8t4TlBdcQ+Hlao
	 owfK1g5knB/b1i0G7PW1hu1Kkr4FICKgx0Fler5jUPoO9Snb8xs8/mCe0Xll96QzYwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Mcfw5hpk;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C0F606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 01:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Mcfw5hpk
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BG1JWlZ4352768, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797383973; bh=nFtkO3zi+y9XkxEu/oS64BlHCmUKtkIjepKiHqiBSPQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Mcfw5hpknr+SB1lTDjVzMgREbdW//lEoyA99i+HTGthnsUEfItQn1NbGvhtUBrtu/
	 h2rmaaqG+mMsnK0ANZgYsJYmJhLrEO7cg94F4qTFcXqb8Kre7gPRyCVCK5L1hdOCrG
	 WJGeCVpl/C4USAwz0KzaRi2eCw5hjAbKD5TNfc28sDDGyMK39JVZTv2v8SGSwNvx++
	 SIdKaHXcnEdzLkH6IKLjbhO7H9/cApV5wplJmXMkdWqKyBBX5mXxtd9001mspN+CmN
	 NbGjamZfzKAXAhFW0BY4FDss5z1v0CYVOPteWurY6sUY181ueXluoTxVnlvCc8q2D3
	 07kR2nG26lwOA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BG1JWlZ4352768
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 16 Dec 2026 09:19:32 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:19:33 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:19:32 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 16 Dec 2026 09:19:32 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Harish Kumar A <harish.a@phytecembedded.in>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtw89: use short LPS timeout only for USB and SER
Thread-Topic: [PATCH] wifi: rtw89: use short LPS timeout only for USB and SER
Thread-Index: AQHdjGaGy4eWyI/AYkWCJ2cxh9m0sbde3cyA
Date: Wed, 16 Dec 2026 01:19:32 +0000
Message-ID: <94a52c4c6d154b6f9ad09757f9bf4cac@realtek.com>
References: <PN3PR01MB75361D5D85F421DE0F46B68F885F2@PN3PR01MB7536.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To: <PN3PR01MB75361D5D85F421DE0F46B68F885F2@PN3PR01MB7536.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Harish Kumar A <harish.a@phytecembedded.in> wrote:
> Hi Ping-Ke,
>=20
> I would like to submit the attached patch for review in the rtw89 driver.
>=20
> This patch updates the C2H acknowledgment timeout handling when leaving f=
irmware power-save mode.
>=20
> The short timeout of 5 ms is retained for USB devices and during SER reco=
very. For normal PCIe operation,
> the default transport-specific timeout is preserved, as certain devices, =
including RTL8852CE, may
> require more than 5 ms to acknowledge a power-save leave request.

(copy-paste from html thread)

I don't think PCI devices need more time than USB devices.=20

If you check the commit
  d38289fd1243 ("wifi: rtw89: refine C2H reg event polling timeout for LPS"=
)

I think there is no response from firmware when SER happens, so waiting for
longer time is useless.

Ping-Ke

--
pw-bot: reject



