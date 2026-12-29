Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524326;
	b=Q0HZmZj4bYJs4Zuu7Q0XOzn7SSstn2erpGSqVuN7dLMBasWmv6/TFiHiXoBi7Rgd1CVu
	 GlZMedAbXLgiUHBgaHxced00Cq4gC7UbI5Rlp43aKtY4FMEcuH9Qd5PtZMmxBUzNTqwm5
	 uMksLatGupxYbzaNiQJ9Qw5a8Riumzfz5ppUvIUoxow5TVXaHm/LI/ie1IounZT1/Hd5/
	 +8IXoo9/xXCTBa3au46H0zSxmMPX0oV2fIqOkr/2aWupyaygY4lU2pQEQ7hm3xbAdrY06
	 MkYAe9UogxwQwDesgasCUZtZEJVx1/csr84Jqf6kLQiHn1YptkHqNUMK8pBOVMAz9fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524326;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=dsxQl+z1ce/cJL52OXeQCzPpit0HvZSAGKAs9bYXA5Q=;
	b=J4QTN3ZTIHR/Wk4BxAXqB0JilNjNOdRjq+94KUvS8Uprvbrn/vajar+3XHCZvyQGw0Aw
	 1W7rDklYBZ2fYvWSH/7peD4tBnxdBt4y7ImxSsevU35htPq3EJk3Oy9fk8xa4N3cRuUxY
	 I8Z5girGY0WiCznQvHCgCWzyhMMmYr0BdlTJjRVRe1mE8cIaj9SyygnrKJKtCAfBGqDKJ
	 iG5P4lpRtmcCcTAaMxGN0bPgF6lMMNb3xgUxD1crN02yvToANUuP8K8v5mO8zZlrgYiMq
	 hzXxgzhtdz9ywXTQ/i8RS8420iTX6in1hUDxCAu/8anppf8pTO3sDAao0pZ7xfUdg8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=f8KenffT;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8AB606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 06:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=f8KenffT
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT650Km83039377, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798524300; bh=dsxQl+z1ce/cJL52OXeQCzPpit0HvZSAGKAs9bYXA5Q=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=f8KenffTDcEzzGE/6rvJgZNmNi1s+ot+NO0CJkaoj7QB3KeOrVNvfrvw7X2uebbcF
	 iXd10rJka5psnJJ7DZFrE3Jvd/slgHW3mCRjLPttYgBqaeNxnlQu8rQHbTKye/6E9a
	 pDpcv+gO4ZXkk18qgRjElXk1DU+hkTGgJLbRo/YQV8nWkj7SeJwXoUK1fm3hbx8or0
	 hIsfXFETT+EWPzjR40NzaKIZnYODlYCIEc4/1txofHpGTkn81zIEHSJImgByxCNn2C
	 AdIJgF5gOTKq5fcNBt+O8bHtVXPg6P/PD0vOLlv9D2BXy+NVSePH3n8sUrZZervqP2
	 xfUpP2f7S+mQg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT650Km83039377
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 14:05:00 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 14:05:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 14:05:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 14:05:00 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v6 3/9] wifi: rtl8xxxu: handle rate control per
 station for 8188e
Thread-Topic: [PATCH rtw-next v6 3/9] wifi: rtl8xxxu: handle rate control per
 station for 8188e
Thread-Index: AQHdjJOgb7cPSc7DuUKSAWGoDQ42f7dzWX/w//+5dgCAAIhbcIAAAHTQ
Date: Tue, 29 Dec 2026 06:05:00 +0000
Message-ID: <a5875e32a9ef4609a141341b47cf3cd5@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-4-mehmet.fide@gmail.com>
 <1fa2210697c246a4ac1ee0f16b235b18@realtek.com>
 <20261229055453.3496407-1-mehmet.fide@gmail.com>
 <eef769182dce4e828cf9ab630e20792a@realtek.com>
In-Reply-To: <eef769182dce4e828cf9ab630e20792a@realtek.com>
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

> Mehmet Fide <mehmet.fide@gmail.com> wrote:
> > Hi Ping-Ke,
> >
> > > _rx_desc[4] and _rx_desc [5] should be __le32, not u32.
> >
> > rtl8xxxu_parse_rxdesc16() converts the words of the RX descriptor to
> > CPU order in place before it queues the report, so they are u32 here.
> > The expression is the existing one.
>=20
> Got it. I misread `struct rtl8xxxu_rxdesc16` which is just to define
> reverse bit order because of C language convention.

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>



