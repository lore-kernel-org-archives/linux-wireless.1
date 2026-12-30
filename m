Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595560;
	b=4rd0eUTVs85nEfklyT7N0Z/rw5dsgqnyNC+7/vKg0zKEWEiNAGt2oxuAvsoPHH557LvI
	 CQFhTk1UUwpT68iYTSP0AQWq4/WU2cc+DLgsHANiubswzKdBER8Nr/f0G6KQoPHyLnW0K
	 +zIduk1bzynT/zumvgI5FLSnNKqqKZn6alJIESBOqGV6ny4y703sd3PaRsXoyAHDxZo+G
	 VuoNfq88xx+buXDM6LbYtqLyDKGykv4fqRqVnhOAwSBpt0w0/CHCGOeEpwZ4a3EXyLDVI
	 EgddlnwVyd8pW0+m0VHtCB/Rl+8XtxeHbEtuySFdCKHS5bk7Lmv8PZemk9bYu6SXvww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595560;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7qp4IJ4QDa37sbZ/yuhxc4Y/gfC02kA/clGxzJSq3ko=;
	b=InP9ip0dvArQiwB/q0Saxz9/0VBLe+weltbzOJQKw2x1I2Eh1oJH3uuh3vk7/K+Qfse6
	 NZk66GOL0zVRM17uedgG1ra4+u82b4FSQGc/b28haoqBNwH2MWW8rYf7yz8s2ESoihUTz
	 FkLS7vGPDHWvZyZgVqQypwY1htUBd4G1UjjjHDckInacok4XULnGZxMB0CtwgJ1u95gU1
	 Y/cb0rPkPuit+uOSnfcEsxIyvpuILn0MEtw/rOQ1jDMw39Wugw2kHkPXHhpyQoSSw1bAk
	 zshcjpQcUJNgxpwOxQtvvim53q8Rcbt/9a0e0G52vE1foX1XgQoHjO1EOESfVWHV55Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=F5EMSAn6;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781B2606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 01:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 781B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=F5EMSAn6
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU1qGGs93772351, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798595536; bh=7qp4IJ4QDa37sbZ/yuhxc4Y/gfC02kA/clGxzJSq3ko=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=F5EMSAn65j9at8i6nAMdSxzSqxjgYZ9H90uHR9SGkg2aEfPM972J7IjaCEqIrTnop
	 suucQRUkchZoRmEML/QDjBWUIb5W5vID037KZ6fOLBiGJ2WvomOmgfrvzJeKUaKqon
	 c4hq0OEvtOXieZTtFMJvIOPDxI26GH5Q2+MlYQ0xCjRVL9g8aBvQT6wImqNVAnzYDi
	 f+cpJtZVPSO9or326pHhcus8MoqthNq8TTjIszLrSIKv3g756NzGlkD3A3DUX/d91f
	 KVwQ9+Gz2TiswA3zvAWn5PhwHf72egEd5Vs5DxB8mU5P2oxyG+Jf3iyafQ+vyUSQeK
	 ehdbLBbnSeUFg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU1qGGs93772351
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 09:52:16 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 09:52:16 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 09:52:15 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 30 Dec 2026 09:52:15 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>, Alan Almeida
	<alan241093@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "mehmet.fide@screeningeagle.com"
	<mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v7 07/10] wifi: rtl8xxxu: keep the 8188e beacon
 in the queue
Thread-Topic: [PATCH rtw-next v7 07/10] wifi: rtl8xxxu: keep the 8188e beacon
 in the queue
Thread-Index: AQHdl8c6MwZqSKqRdUqLneL433EMCrd00SVQ
Date: Wed, 30 Dec 2026 01:52:15 +0000
Message-ID: <925714776b1e46949684c8578dc775b9@realtek.com>
References: <20261229190250.3651374-1-mehmet.fide@gmail.com>
 <20261229190250.3651374-8-mehmet.fide@gmail.com>
In-Reply-To: <20261229190250.3651374-8-mehmet.fide@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="iso-8859-1"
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


Mehmet Fide <mehmet.fide@gmail.com> wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>=20
> An 8188e AP sends a single beacon after it starts. The chip clears the
> beacon queue after each beacon unless bits 3 and 4 of REG_MBID_NUM are
> set, which rtl8xxxu never does. Clients then find the AP only by an
> active scan.
>=20
> Set the bits when an AP interface is added, as the vendor driver does
> in its AP mode setup.
>=20
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>

