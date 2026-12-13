Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132573;
	b=BbolOXjutM5Cd2sXXb7ZJVgwI+IviT+h7UxGnr2FyopFab/uzVMnxGAL5pgsII0lT226
	 VexmHqTq9VIowuUNE/HURFOnxct8tt72o2xd5CbXl8ZkOIplcO16n2grsTy3RLEazaU7P
	 8m8UG8p8ZeQFiB9KErvaXlLVDxHDJh2zaeHXPWvPQNpAaXTTj4IVoADUeLMsz4l9HKuAW
	 a1ihh6WMs8E6hhL1bYQoPnRab1y01cXTdGO0aYBo5ObnBteOsaG6yw3upfGg1Q53lBqdG
	 xi3A4EGsl+BhWlHUGOSjMZ6p61xSyeRby6JpwfQTIoyQ6exqL99YCsqC6Gz6cEbEHQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132573;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ZIzmtf5BhJL2/ACgQDLOtgeX7FPa/HRie/GY2Dc5EAI=;
	b=ZhFzMER84qzKSoMLT1z9KNsK8qGo/loDt6CdauOfFPL40ibjWoXqUKoKwb7CXkVrgg9h
	 arpkvdQEcB3T+1m9m/KFHHITo1QHQLrdx9u90BkKfEoPWkYqli9N11ZD3gXadagJI7pRe
	 zPLuo2UdDACa20hN9Nu2pDTwbJiZQjMcvi+foQUqtTUFSvuUIJrK4Rpw+HTBQHQDtns8m
	 yDnMJozSMbdU/idJWOMRq4DwaTj5qDeGvSr+k9ihgcyTPZDPFJLYX6/Mj8HXHLOYyuf1f
	 4hGT1S5Uz8qu+3MLytvlUH41czHHuIYmR+46Z+OYsierofCcikOZGlXZ0T1OiKlkdcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ZoQCQ1yg;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B918606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B918606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ZoQCQ1yg
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD3T8i041925543, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797132548; bh=ZIzmtf5BhJL2/ACgQDLOtgeX7FPa/HRie/GY2Dc5EAI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=ZoQCQ1ygO29q7Cun5uwIxNChNmp8SGBnZ1xNvI/3qDWDycycQ1Lkk7R8K0OIKm2Vm
	 sL+q9g248eYQnZYgc2+gLa7bq0HVJfKl7qLE0S2Byj78MHCi6cI0+SyoyAt6/3GLyG
	 LJMONYQBTGFIDlw84D60bIBuooD243BJAywUmFDo7SrI1iyk4RLvk+QgTS84BSrL/c
	 ADnlfignT71f2tjxRkB/DHFwlyGS1aKg2G/PJYV3xsGrjKkU3d+OguRluWc68KVN4X
	 zRrqoc0cGbbQTCnxtEl9tqcguxHSyDOl4I0QZYVQVyl3nTulX+dQ4/bICLMkXwrvUT
	 HINVv0DfBnvkQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD3T8i041925543
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 11:29:08 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 11:29:08 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 11:29:08 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v5 8/9] wifi: rtl8xxxu: use the vendor TBTT hold
 time on the 8188e
Thread-Topic: [PATCH rtw-next v5 8/9] wifi: rtl8xxxu: use the vendor TBTT hold
 time on the 8188e
Thread-Index: AQHdiMFAkKiWUtNO5EKEQjkxGs56UbdaUksQ
Date: Sun, 13 Dec 2026 03:29:08 +0000
Message-ID: <b522301766f541d89c375f66b023dab9@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
 <20261210161214.3325378-9-mehmet.fide@gmail.com>
In-Reply-To: <20261210161214.3325378-9-mehmet.fide@gmail.com>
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
> @@ -1154,6 +1154,14 @@ static void rtl8xxxu_start_tx_beacon(struct rtl8xx=
xu_priv *priv)
>         val8 |=3D EN_BCNQ_DL >> 16;
>         rtl8xxxu_write8(priv, REG_FWHW_TXQ_CTRL + 2, val8);
>=20
> +       if (priv->rtl_chip =3D=3D RTL8188E) {
> +               rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0xff);
> +               val8 =3D rtl8xxxu_read8(priv, REG_TBTT_PROHIBIT + 2);
> +               val8 |=3D BIT(0);
> +               rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 2, val8);
> +               return;
> +       }
> +
>         rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0x80);
>         val8 =3D rtl8xxxu_read8(priv, REG_TBTT_PROHIBIT + 2);
>         val8 &=3D 0xF0;

I think this existing chunk is also for TBTT hold time, so

if (RTL8188E) {
	// new you are adding
} else {
	// existing chunk
}


