Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595634;
	b=UUxAUR6R7DXpTaTlPYNVfeaSxSv0rKPTtLhy1KVaap4MDRki4Gh5wpz7qR7UllQY+/X4
	 c7uK46lpUsy7WVSep9BeBHjRgNF/GTfaWnN29M2lu9evCKqEDtQR1Kwrd3pecNLEwMZMl
	 q0ZqanMuRjwD8qe3jY0hA2H9g5TbG43c6rnPyGzdUZqnwwxNntPnOLH9DSpdC3Uv7u+Hu
	 MNwk4Bf3fbMuIUKSo/FOnvVJbXMOvevBwYR7MT8V9opOGABWcgDY7UbmnK+JPfV0IwlL3
	 j2pZ8/d5chpbeyuR/qf4XJiUAOvrPHNl7C0NQ0NMMoOvEyK+zUH0T6ylQ5i7eoKBo4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595634;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=JJydenU3foWqLnsGaJC0IEQfuGgVE377Ui4gHT2Bulk=;
	b=JFFPOWbb6M3uvDEsG9jWmktm+kAwHeqPrL/mqh558NtjgHGv6a7TEfPc7fS3bRva3fyf
	 Xgb/3ZvXV72O+b2BkGSNoW63ZZFAve64N+LAzjsSB+vhjitV2Ah4OBQhrJPt5oJTfNyAN
	 szuR3LNbgAfaexy16QXxBNP356A5aifHZr+982g98BnqfmHV50vS5ShBfiDzXd0cNWOii
	 VmWu8hrkXL1Tr4dJG8Im71vXMf7mpGu+ggnLYy06fTt3oHbUPZu13CMIj1cedJJpcUA25
	 YRSugYErHHtamyHp7zi2LNcDt9/91SI7+L87e0us9AsYbqFbr25gHmBh/64KoDP/LzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=F80Y+zj0;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABECA606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 01:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABECA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=F80Y+zj0
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU1rLwgD3772761, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798595602; bh=JJydenU3foWqLnsGaJC0IEQfuGgVE377Ui4gHT2Bulk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=F80Y+zj0HnErV+nlw89/vr4N8qn/N1iGHOcwlXhz9rGjSX4Bi5Zs/cLmY67zD84W5
	 Z72vrP9N67I0ABTMODCm3dcQqzt8tnY5WCISOjDA2meugrl53KKLPzSpAAs9ptjFd5
	 gpAikO+8D1fBbHvTJbpRnooxU6GTmEbfCwbNzH1v+0t1p8EHRhckKKhNxGUIKFu6YF
	 I+w3+B3RlIcQe5IFD3zJd+g3fOzYqE86qzjv8sNs7r8hSdgY2Wge2nX5pofkpWypD7
	 AzSOuHQySDKuCssPY6+9FZNUJdPfFaCWc1BFGUrCsoI7F9kMGV1aje6+oEw6aMDSdp
	 tZeO+Qfl/AUPQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU1rLwgD3772761
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 09:53:21 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 09:53:21 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 09:53:21 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 30 Dec 2026 09:53:21 +0800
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
Subject: RE: [PATCH rtw-next v7 08/10] wifi: rtl8xxxu: use the vendor TBTT
 hold time on the 8188e
Thread-Topic: [PATCH rtw-next v7 08/10] wifi: rtl8xxxu: use the vendor TBTT
 hold time on the 8188e
Thread-Index: AQHdl8c6MeCAm4bjWUi0w2bKfvEZALd00Wsg
Date: Wed, 30 Dec 2026 01:53:21 +0000
Message-ID: <1d00f871376944eb92e9a339dbe2ef34@realtek.com>
References: <20261229190250.3651374-1-mehmet.fide@gmail.com>
 <20261229190250.3651374-9-mehmet.fide@gmail.com>
In-Reply-To: <20261229190250.3651374-9-mehmet.fide@gmail.com>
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
> With the hold time rtl8xxxu sets in REG_TBTT_PROHIBIT, an 8188e AP
> misses 2 to 5 % of its beacons. Use the value of the vendor driver,
> 0xff in the second byte and bit 0 of the third byte set, which brings
> the misses to 0 to 3 %.
>=20
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>

