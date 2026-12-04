Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354128;
	b=eyFkBiob1Zq9lliLZxSj1jS0LzBFJ2X193LNhq4wDrKcl7r//TB3Cp9egO/xW25kUhiy
	 BvBZeAVqz5YXdJBO7xtswIbYL5T7TLG8YWI1z25mQnNgbxW4yQWRFGBRwhQBODouYZXle
	 aNKiGZDjOo9tU2slfp36jPT7fYBzj4EBENms8sucDsrz7S+kMQlz4NflVEIcbKVCiddPg
	 COfYF/Xzz01qymMSOyUng9Er+N3YHz/2vNwD+B6TCAVvYxpW+fBb/n4CafL5Mpkl/S/oy
	 6TAccYfBqmdrQyd1ngPMsWUJumhfhfJrd0wwYz3fRfOcVxAhj4S7wen70NCtjLvb90A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354128;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=+2/sw+JVlufmLfNrJMmM603IhgCHW+dHUuVE8bM5KoU=;
	b=JrKMDd1/nVZPcIYf32PLiHCaWyUOT2z3R27J34XXhLZ4UemLyd4MhuOWQFvPFtFRXv5T
	 QwYlAlU7XVrhnHxbLDdVWJ9g+Wu6E/RZHlU112d8aU7uv13okKLDcyBpWpQlya1w50aId
	 vMJjinTTrmt9bz/f7ySA3RvQkfJjADIW8+3Gih7Job0lZEzKy8Q8S41ff1SkdTsCsW6Ho
	 i9uBTfxC+isqYG0GyFLiwldkwAMOAe02T0B6xsbR64/GCstLfa908kJVIUfkCWAFW28am
	 N17jEauc3Q+HFa7B6BFX3JSVHKTArJ7UcRUC0hXMkW166kg1U3mUzukPw1V2BVxKXvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=fDC2Rv6x;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F25F606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 03:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F25F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=fDC2Rv6x
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B43EfNO22514206, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796354081; bh=+2/sw+JVlufmLfNrJMmM603IhgCHW+dHUuVE8bM5KoU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=fDC2Rv6xHtdWkikkcfC04snb42x7DZ2qULqUiQ4Vg+7ELO5ryUtK/3ks7nxQH1FhP
	 xuhXk/lf3smWp3aRMBhVmvltCKBS+MtsnYVMa7DVZsAK6pPD5oeMNSe9hKttmMlPLz
	 1LhBzjuavXZjeKY8sxrQb8i1XTkOQ9JM/Icpmo5qa0DzAuj2IGscNlQBz4Zm2lbzbN
	 s1027H8qs+UWjwvnnCUX2EtE2QrwMXGntGspHLpXu3bJvo3BOxjU7+i1P56/DMiXql
	 zftGrFphSkwwMFSlabi76kJGGewnr/IZoPObEz/YKsL90LFK+LupvhJ/jIPj0WDLnO
	 tejzXZy0TylDQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B43EfNO22514206
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 11:14:41 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 11:14:41 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Fri, 4 Dec 2026 11:14:41 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v2 2/2] wifi: rtl8xxxu: append the FCS to
 received frames
Thread-Topic: [PATCH rtw-next v2 2/2] wifi: rtl8xxxu: append the FCS to
 received frames
Thread-Index: AQHdgkwDj4fqtTUljE+6xm1QNs/cQ7dMNc6w
Date: Fri, 4 Dec 2026 03:14:41 +0000
Message-ID: <4788c46f2ab44f57b52275ddd06c4d83@realtek.com>
References: <20261202105800.2584278-1-mehmet.fide@gmail.com>
 <20261202105800.2584278-3-mehmet.fide@gmail.com>
In-Reply-To: <20261202105800.2584278-3-mehmet.fide@gmail.com>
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
> Without RCR_APPEND_FCS the 8188e reports some MPDUs of an A-MPDU
> 4 bytes short, while their retries have the right length. With CCMP
> such a frame loses the last 4 bytes of its payload when mac80211
> strips the MIC.
>=20
> An RTL8188EU station of an MT7921AU AP with WPA2 got the ARP reply of
> the AP 38 bytes long after 5 of 45 connections, and could not reach
> the AP. As an AP, with the AP mode patches for it applied, the
> RTL8188EU got the ARP requests of two MT7921AU stations short after
> 21 of 45 connections.
>=20
> Let every chip append the FCS, and set RX_INCLUDES_FCS so that
> mac80211 removes it. A monitor interface then gets the FCS too.
>=20
> No ARP frame arrived short then, in 45 connections as a station and 45
> as an AP. A monitor interface got 300 frames with a correct FCS.
>=20
> Fixes: 3dfb8e844fa3 ("wifi: rtl8xxxu: Support new chip RTL8188EU")

It looks like you focus on RTL8188EU, but your change apply to all chips.

Could you at least test another one to confirm it works as before?

> Closes: https://lore.kernel.org/linux-wireless/bfe732f4-60dd-4d78-1259-5f=
9f6c11adbc@gmail.com/
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

pw-bot: needs-ack

