Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383863;
	b=DmugGV1Ubikc7bbAlFgYgQRGEp4FFjO4OiDPgo8cvvIrlC/5y7EFvjFut6HTOfZaSiNn
	 6NIjK/GWKjuIi1jSFiCNeeG5RN2Fe5/j076XzIneJ3MFIT6djMR8PMGeyISPw/x4ibIOb
	 tQbn6B+UyRnUOFbStHV03iO5IEpl+Zj890uPdqNL5yMPIBcKQ1i56GyMc7JgozxqSE2KQ
	 +M/WmZgfhKugCoO6noMz89H9VJ9H7AVKOOENh5uAUZ8XeNKK9a19zD+C27ALgNq+wrsaz
	 j+wbdzNnV82llUp4ZmnDaVR/zlmIPqO1iK16uyk0jRPpByE0c4z+4AT8GXd/UezPQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383863;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=X/sgZ1ymJ9PefqDLfh5++jfEJaOJ90Tj12HrQRHgytI=;
	b=nhC22v7iZQ35jvAMNhAY3K9dKckk1hJgR9VoeGEXXGsWgH9BOrzAxUdL+dXSpCuGwJHl
	 b0CNYGMJQo1C22Kqp4Mwob7KymMf9yofjUPxn7GT3wHKG/+B7nBSqIdkdg3w4HMCz3wWj
	 NOimWOE+yx1YCrQAmrzEbjIA6aXl/zN5snxUUSQU5qOg6Cdq5VMlxuPr68ai4+FnCVdpT
	 pTS6Wl1/DhtYaP89uTYGp0otRPv6FkycukGMSq74QxTo9r8HTOO4JHKQRWWImIGLe8jhV
	 LuTtR/XcwH5mj3x/FdZJ/UnsHVANhF8ewdS8QDwLhsxMHpUPAY3jD9nP/UJZ4fHq9lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gtMIvVkK;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9332606A321
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 01:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9332606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gtMIvVkK
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BG1HaXW2347322, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797383856; bh=X/sgZ1ymJ9PefqDLfh5++jfEJaOJ90Tj12HrQRHgytI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=gtMIvVkKmEcvfa4g2JXnhx72GVw5IDbI7z1f/KLEmDm1GFeENDw8OXJY13ideGnqr
	 f2RpsuyVZofbU8jmaekZRlg2BLKxt/wqh2MKiAe23ZzNPq4Nl8OWyaTF2mh3cMEtJo
	 MBiJ36M4bdWarLvKr2V2KJHXf9ODGROVs54Ahvt75V9cHTFdQp1uwboBb465OqrSgQ
	 7EUKpvcVHtPfWVL2X3n07mn10/thC0BjikARYA2DPAKp02EjOgAWAHXbQ+/9VEjYo2
	 QhpyDTzeoU7eo56MFO60MIYHju0iXAHrHKdRNLGc/1GhBKKmU1rQYCNiS5ysCKsTJy
	 Iq01BMtUGD5Nw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BG1HaXW2347322
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 16 Dec 2026 09:17:36 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:17:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:17:36 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 16 Dec 2026 09:17:36 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Harish Kumar A <harish.a@phytecembedded.in>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtw89: use short LPS timeout only for USB and SER
Thread-Topic: [PATCH] wifi: rtw89: use short LPS timeout only for USB and SER
Thread-Index: AQHdjGN58A+jdrSxF0a2/GWw+WxWmLde3Ewg
Date: Wed, 16 Dec 2026 01:17:36 +0000
Message-ID: <f0c095f5cf064f0caee205ad605d2a15@realtek.com>
References: <PN3PR01MB7536BF606A8DFB7BC0D2908F885F2@PN3PR01MB7536.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To: <PN3PR01MB7536BF606A8DFB7BC0D2908F885F2@PN3PR01MB7536.INDPRD01.PROD.OUTLOOK.COM>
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

// in plain text please.

Harish Kumar A <harish.a@phytecembedded.in> wrote:
> Hi Ping-Ke,
> I would like to submit the following patch for review in the rtw89 driver=
.
> Description:
> This patch adjusts the C2H acknowledgment timeout handling when leaving f=
irmware=20
> power-save mode.
> The short timeout (5 ms) is retained for USB devices and during SER recov=
ery.=20
> For normal PCIe operation, the default timeout is preserved because certa=
in=20
> devices, including RTL8852CE, may require more than 5 ms to acknowledge t=
he=20
> power-save leave request.

I don't think PCI devices need more time than USB devices.=20

If you check the commit
  d38289fd1243 ("wifi: rtw89: refine C2H reg event polling timeout for LPS"=
)

I think there is no response from firmware when SER happens, so waiting for
longer time is useless.

Ping-Ke


