Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595680;
	b=1HvjFvtklxKE2O3zyToHfjUoK9YO8wfAIIBVz7XA/kCk577d/O13w3f9HdzEjrQg+y9P
	 4tuYQYWOfOYz5tzuH0h6c7bDKSYv0a5Lmb7UJYrrm8jrRabE3xFfz0Y2jv4X66PFpVrAo
	 AFEFUpmUs8EeVuSq1o1AubX1wEPDl2dUiedKt+b7ZZhcKr4RbhiWmwZmCuG1zG7wyXWKx
	 0C9CosDKl5KahHehIOrnc4Tg97x1Xe5RdNaQrODspHA8n3xa36HGPInaC9heAlAMspqPU
	 2e7iIS2O9cP9L0VTCVN8nYrkbU/M/NQoXvkmAEc2XTi6dYP5ucSduSYUwfqM5zqBi5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595680;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=9WphovbqT2jooZ6dFQmJIq1StKrHfupMU3O5GwqpdYA=;
	b=rkc/GxSiPCxSLaZuBRP9l/731rxZQrQTIFWSbeLTsgpnuk556ddsY5LaNSieXYi0IV7v
	 R0J/iH05MeCbak/eVAxZMehIXd5Njk9tHA+NH+t8H2rW8TqGGcAI0JPUSRGV5R5Ka/R2g
	 9ragYJNNqDRlOfgTCyePngvnTxB0xF+vCU66bu+lYrrsA5RvKeG/d6wcZw6CDf9HOIrtP
	 W4dkYh/Mad3oTq5Tm/hPn4tz/udQp3BcfP8E1Wr19NJ6iYTutjY5q+xwDi21oN2Pl4lb/
	 4KAEuSWGHvArZzTC6kwAyxTlHSgjJ6WDoAgslyhLEeS4jJS/PZAEF/+fThQo/CVgfXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=PzIKmBwY;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A900606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 01:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A900606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=PzIKmBwY
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU1sDSf93772944, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798595653; bh=9WphovbqT2jooZ6dFQmJIq1StKrHfupMU3O5GwqpdYA=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=PzIKmBwY8OKyLHp7uzREFSqd01oVdyYVagT4D44OLeSwZ6RW6vceUbbAImdeC+WHI
	 VaReJB1VaWyV7ZRV8G9v/T8uzMDwWZWGCdHLooR8TCT4prAjt2H99Ez9RgxhaPmUGR
	 JxO/eqbW/UrZ8uukOQaF2Asi845XxRBbVEiRKH9rK4kjulqjKI8HQfiSWGTyQewzDL
	 Nhabl2NT6A7rFEHSORJxNmXEBZOhVS2Mwi6XpPgkCm2R+DUSy6mqH6g/v4n9lEv3fw
	 QRRTBORkcp8Dfkk00qLxESu/Jr1bbCbcMVTImS8vjRpgmVcJe/mgvL+L9r+CN/KNL5
	 LS1hR6+qSmCMA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU1sDSf93772944
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 09:54:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 09:54:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 30 Dec 2026 09:54:13 +0800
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
Subject: RE: [PATCH rtw-next v7 09/10] wifi: rtl8xxxu: fix the maximum number
 of stations in AP mode
Thread-Topic: [PATCH rtw-next v7 09/10] wifi: rtl8xxxu: fix the maximum number
 of stations in AP mode
Thread-Index: AQHdl8c7QBkrP8+ceUm/HPFu3btteLd00bSg
Date: Wed, 30 Dec 2026 01:54:13 +0000
Message-ID: <f5c6505825c54406bfec319672d6ecd5@realtek.com>
References: <20261229190250.3651374-1-mehmet.fide@gmail.com>
 <20261229190250.3651374-10-mehmet.fide@gmail.com>
In-Reply-To: <20261229190250.3651374-10-mehmet.fide@gmail.com>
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
> max_ap_assoc_sta is max_macid_num - 1, but mac id 1 is reserved as well
> since the driver supports a second interface, so the stations start at
> mac id 2. The last station an AP accepts would need mac id
> max_macid_num, which the chip does not have.
>=20
> Set max_ap_assoc_sta to max_macid_num - 2.
>=20
> Fixes: 5ce0d7e8aee0 ("wifi: rtl8xxxu: add macids for STA mode")
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>

