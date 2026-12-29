Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509194;
	b=aMoHxYQ7x0VChDs/UlXuv+D/z/bslmHIfhXAJSys4Qt26nUK46nNwt5qJI0sw8nBJEiB
	 6euq/BWpdHvWTZt4Kj6a/2lUmGMnDtUeO0Yydsz2YYKcCtD7saR6v5fXz81MFd4acSwr/
	 FgoK3rJGeiPCE5AewmcAXM0qUoPHjjxBSIY6lH1V4IbjiieD364iNuJgbq1eF93mLYQWt
	 v/EskYeUSOITUiOrLVgLiqe8yNV1BgpYY8S3xk/oYNAvFkT9v9tXJ6PHMuuKdcQAOCiVf
	 gyNGuW5gd20tbZj4feY4LNXJvx8QfdOnAHDf+QFg5OBYYEdNgOrN8hItpL1xPYDKHiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509194;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vdCTZDJHXzU5llKrbqEvnlyFbsRsOnFT5fW9DJgbnl4=;
	b=GW8LLwE8TdapCweCGILpe5bmgYsa5eWKBT+QtsFgUO8Es5RXSGSOzME8EH3jyXg7XQsS
	 +nGor8wvWBvp7fDLPlqwZFw9voYWYEGDVRwIF4JTdrLQMR8G8Q1WPny19MURu+auH7OLv
	 auK1iEfKVx/X2qliBGaOvginwPcBfzVzZHGfIotzaeMNjHSmIUzIBPpUCmAp0/vki9elr
	 zXOlW2wa8C+xoy8FoL24SNrKHgpkZtqZxxeNaNnM+zBCpeg+4PzSJZuVsJ5UA2+c+lHgh
	 r8Sm6qfM/zTW7nS53UAKyj+0LJlVZxdF5cWwTJ0sK/duIpeQbrJyZgMSDGrbJRF9Asw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=a6T6JCxq;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A629F606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 01:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A629F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=a6T6JCxq
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT1qcfL72896474, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798509158; bh=vdCTZDJHXzU5llKrbqEvnlyFbsRsOnFT5fW9DJgbnl4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=a6T6JCxqxyqsZuR42QXK7oCgJYliIVSngaPEvbppI25ZYGU3G2Mm6hwdNC+SzuICY
	 rngE2dgkAxc2hujpuY71jdmXqmKdR7ACBVxSlS8uiJQiHwdmP6fj5F84Uiwa/hWy28
	 N5gBB3DXYglhAy7/5oa5NGPqjfsNdY4HCO2InLlqrW1wkjg9TNhUGmggYV12IaXpnn
	 /RBPLYfmQn2W2swhKDVLTGu6HqT5vJ5YNVTnLYxumHwJ6zInwPIfVP9mXq64ffPzRt
	 wdE3WhrX0GHeWhfk3SxuuSZ2YJ4vhfU7XjSp2Z30laeoewUg/CDqeQrhtKMg7kRwZd
	 twUITz5gjVO/g==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT1qcfL72896474
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 09:52:38 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 09:52:38 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 09:52:38 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>, Bitterblue Smith
	<rtl8821cerfe2@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>,
	=?iso-8859-1?Q?Georg_M=FCller?= <georgmueller@gmx.net>, Shreyansh Khajanchi
	<hi@shreyan.sh>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "mehmet.fide@screeningeagle.com"
	<mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v6 9/9] wifi: rtl8xxxu: Enable AP mode for
 RTL8188EU
Thread-Topic: [PATCH rtw-next v6 9/9] wifi: rtl8xxxu: Enable AP mode for
 RTL8188EU
Thread-Index: AQHdjJOjOBbXhsQHx0adYVsfLM9OGbdhGHUAgAAs5ICAABrygIAAr92AgBFECGA=
Date: Tue, 29 Dec 2026 01:52:38 +0000
Message-ID: <b7948be9c6dc40fd9b96865cf4e385f5@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-10-mehmet.fide@gmail.com>
 <dc5695fc-5222-4324-983a-355bcce85f26@gmail.com>
 <20261217220229.3634540-1-mehmet.fide@gmail.com>
 <9c1aed32-9c2b-412e-aa0c-10bc4b1d2e8e@gmail.com>
 <20261218100821.3705698-1-mehmet.fide@gmail.com>
In-Reply-To: <20261218100821.3705698-1-mehmet.fide@gmail.com>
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
> Hi Bitterblue,
>=20
> > > - core.c reserves mac ids 0 and 1 and sets max_ap_assoc_sta to
> > >   max_macid_num - 1.
> >
> > Hmm, that sounds like a bug. What if you set max_ap_assoc_sta to
> > the correct number?
>=20
> Yes, v7 will have a patch that sets it to max_macid_num - 2.

Please remember to fix this.

>=20
> Should max_macid_num stay 32 then, or shall I set it to 64 as I wrote
> in November? I can test with ten stations at most.

Personally staying 32 is fine to me, because it is enough for daily use.
(just my personal opinion.)

Ping-Ke

