Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132438;
	b=x+Ff2Vi+Gozp/pVzqVGpU8XnST+XnApMW9HthOwcxJFKFWMfovOPPJSyei5qeqHGC2wo
	 ZAQkYRW5wj0sVi+hyC+6YX79za9zCqa/RFWQZ0X5GJeBXbisqdg9isXIKEwlU6gwMWu10
	 Q+8zdrv2lMGVpnA5I0bs6TJUVH6rcF2FTLGbOqiTDOJH0j6anXncWJMzORT59ugjE9CCD
	 svkCq4IeAXi+MfZhrzHBv92IDz500dM4+3BgjKRHq9pImasktpCr9SvBy+me3rO0nrT0e
	 px0V4N6PNLYCcIMHsIwGe7Kz7HsxkLL07rUoCECvcS9fzP99VE7Qy0OfDAfrFiYBPaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132438;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=UxNeRjgO2lTaZEVemln2alNZfOj6PRN5EvUKI9Ulr5I=;
	b=f7QDkW1EPZiV/Zr1T++WH2uPAUO0AvYemJsQej4w/CGB/sWJheSMUFaUueRXiQLLnH43
	 Pw5/OYAH6cAZzx/YWWbhKuADVFoCeBoQjdYjKIVWJZSuZPNpO7uUlGbYYbEskdYIgVuBv
	 8yprThcLbaR8+lGIzB9KSdQVwS+6eo88TQn8o791bCFXwjMrWWkxX0m4KZJ4pbRA/hHS9
	 +J3xRnHkPUkwOkvdmU1o7DnFSYyr50Sf5jDgU0CM/kGUJEZrCCVcSR0KzMR2aK5TRoFPv
	 0h1+kgZeK8IbNIt0BIZXCkAfo/FEdxRyZ76mkYjfNmnczuiwApno05EmPpLaJUUoFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sCpLnnSV;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A8A606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8A8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sCpLnnSV
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD3QozI61925144, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797132410; bh=UxNeRjgO2lTaZEVemln2alNZfOj6PRN5EvUKI9Ulr5I=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=sCpLnnSVeRSeBAO6XT9VTwxRNQgcfmVqGSANkcPpWU/QkDwC1XAs2l4yPO3FoH7y1
	 CpQiujiXzy29bxB2xIRp9gPNDX2V3HmUJt+ybEq8xLoD2eCG62kRRglj1jiDxKag7W
	 KQ/3XDG/DZb54qHGjQzs0ItacPM8j+LzR+GQmH5rRqAwePRuSMY8dlVX84ElacHlJZ
	 6XMSCIu8tz74g1v5W7s6hyxhlNgIaqnsBjUSZA7N+55MFiwGL+y9udTQOUH2/BS+Xe
	 IXQNNDjx40BhXscf5Mh0HEzWp1HREjlNOvAiltLYmAVzVkaSvbqLxBDUiSG1KWswkl
	 k8fc+Z69Bi/lA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD3QozI61925144
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 11:26:50 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 11:26:50 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 11:26:50 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v5 7/9] wifi: rtl8xxxu: keep the 8188e beacon in
 the queue
Thread-Topic: [PATCH rtw-next v5 7/9] wifi: rtl8xxxu: keep the 8188e beacon in
 the queue
Thread-Index: AQHdiMFAn3xdH1oPgUuzfc3yxABnnbdaUSBw
Date: Sun, 13 Dec 2026 03:26:50 +0000
Message-ID: <ffbcca56c18647129b364f0b6675f946@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
 <20261210161214.3325378-8-mehmet.fide@gmail.com>
In-Reply-To: <20261210161214.3325378-8-mehmet.fide@gmail.com>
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
> set, which rtl8xxxu never does.

We can define bits 3 and 4 as something like

#define  KEEP_BCNQ_PORT0 BIT(3)
#define  KEEP_BCNQ_PORT1 BIT(4)


