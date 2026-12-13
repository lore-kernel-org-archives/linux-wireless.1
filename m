Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129099;
	b=iOGFY5mxHneroRxYyMedr8lsEb01DLNYedaatgCysZQWWG2WPFQeXvM8sp6fRoIrk3lI
	 ERLYRi03ujKRPsc2s2m51Jag/lY+VBB1+hgS89wr1QRBmQDJiFSE5OjtZxg7L8W47ts4k
	 yv0CORO4fhWuzLdizItRi5eHtmrdn+Py3B1J9pvsTiMhKzVLBddkVC3LAO0LJe+DIWEmq
	 jtv5LGnRxkH9lETXF58FVXk9FPBZ1q5zQcy0WwdP/fN0MXaVbKoAF8vFVD0CEjKyGW6Wc
	 PGidWZXRvqLQdiepF3A8iBhAMIhI44itYsf/qBSY5i6DVzqEa57t4mMGg+XmnGkXU5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129099;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=p0NbPQtgBSSFJMVFZUR0j7vSznfzOAKJhUEDQEKmRAE=;
	b=L48zQ7HHi1nT8eXqSVodivqXigV0BsQWKXl8RSv8ekYQTd1YSJaEOGQjyS/f2Zgrb8Lk
	 47PTdG52lq7c9EDzRL4xBraZIt2Qa7xASNlgJzjt00RtC04An6pxnvWD87H/SCcUgyoOK
	 X266Ac8NCcJTZUKgZXgAJ/h/5ru0Zf7elQUlQUEdI9BJMHyhNYNPWpB17BCf+PfPG/r0D
	 a8PwAov34nMfcXi+7J/dIsjfqig72dKLD/MlorTRMIJOgbU2WJg8xxCr/Ogktw7FEhcJX
	 sL2eFIgCUuo/gkFCgP3p4vNT6lVDANA6WOCCZVODSax0q1iOL2Eb1qA0ZrleW35FskA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=F8ih2Cmk;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F477606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 02:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F477606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=F8ih2Cmk
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD2Ufb161909913, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797129041; bh=p0NbPQtgBSSFJMVFZUR0j7vSznfzOAKJhUEDQEKmRAE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=F8ih2Cmk9NuO6XaJUdQ3XeKsLLMRKApSsqlI6nkhlP074Lgxjx8eYsusWWrJ/X/Ga
	 7pqPOg/typvMnphSSZjCTSAc6cdM/Pl22KOgdjiWUdI4EjPfuLQevp0xqplfFwLBLi
	 nkQ69Q/m0xYn9LT59Q7zMDDf1k0H6UkKegqieMwcX1sOUW//nZ8jCHVpIfNYZxrOgE
	 DtDtmG9toslMPQiv9K2taqaWj95T8joE44v+4aV41lL6WvWZFyGMr81kSAMAsm+l13
	 wDWTy5jcae3FgRF7FTiinC34Si9UsZe7nTTXiiiGDS/qCee7SjIaUggkFHhAfo/5cn
	 eeGedRtPwpq7Q==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD2Ufb161909913
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 10:30:41 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:30:41 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:30:41 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 10:30:41 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v5 9/9] wifi: rtl8xxxu: Enable AP mode for
 RTL8188EU
Thread-Topic: [PATCH rtw-next v5 9/9] wifi: rtl8xxxu: Enable AP mode for
 RTL8188EU
Thread-Index: AQHdiMFB3VhCtbHLjEyIxv7qx+Yl9bdaQZRw
Date: Sun, 13 Dec 2026 02:30:40 +0000
Message-ID: <a6847e13fdaa45e9a174cf9b61ddd11e@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
 <20261210161214.3325378-10-mehmet.fide@gmail.com>
In-Reply-To: <20261210161214.3325378-10-mehmet.fide@gmail.com>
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
> From: Shreyansh Khajanchi <hi@shreyan.sh>
>=20
> With the per station rate control and the beacon fixes before this
> patch, the RTL8188EU can use the AP mode implementation in core.c that
> the other chips supported by this driver share. Advertise
> NL80211_IFTYPE_AP.
>=20
> Set max_macid_num to 32 as well, so that max_ap_assoc_sta is
> initialised. The vendor driver defines NUM_STA as 32, and starts
> station MAC IDs at 2 because 0 and 1 are reserved for
> broadcast/multicast. This matches RTL8192CU, which also sets
> max_macid_num to 32.
>=20
> Known limits:
> - rtl8xxxu keeps the initial gain at 0x1e and has no DIG, so many
>   frames to the 8188e are retried and some clients see duplicate
>   pings. Station mode has the same limit.
> - The DTIM count in the beacons does not change and the multicast bit
>   of the TIM is never set, so clients in power save miss most
>   broadcasts, such as ARP and mDNS.
>=20
> Tested with an RTL8188EUS (0bda:8179) on a Raspberry Pi Zero running
> 6.12 (armv6): hostapd serves a 2.4 GHz WPA2 network, clients associate
> and pass traffic.
>=20
> Signed-off-by: Shreyansh Khajanchi <hi@shreyan.sh>
> Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
> [mehmet: commit message: AP mode needs the patches before this one,
>  known limits]

It means that we need to wait for the patches, right?


