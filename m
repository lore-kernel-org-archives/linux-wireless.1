Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680206;
	b=XR+UY63RCy+6dWfUQLFS7vsFYSenOYaF2Fl1nw+7RMVcEx0mxX+xB3ANtUt9fTSSR4A+
	 FMhBAZeP8w18mYCGzvEJ6eUs85SnCthcajHjdmfetnCqrZY6PD3sM4z4n+xboPqTlIl65
	 N96rcjxmtgmO/e+dizqCh96Y0dNNtG+kEKTnpErHqkuU0n1sQ0ENpCBrU7NaJXdi+XWhq
	 4QF+u7wtaAU7TTXBRX6boANRReyWUBVkjCGhpVVWG1HiN/ZpKnmqZHZwEl2j4DB2Rv9yk
	 8VLC9HG4uwS0f3p6l20cKfRDdMGB7+BJ2OuYZEoBcSVIyJvjg6oove5duBIfJruGoXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680206;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=eTn30wJoQZ4rHdThldKDRXFeey63ZbtMam+1VI3QV+4=;
	b=p/RLG0usX9kNYjSvq9DtQ0hOFdndsk5I1EZBoRUzamRdDe49h/7s6IEbwTkDzfV6dxTp
	 +iK5nY7+SpjNUtnU5YdWqvaBetMXkPnsGLWZFXEz+wuwrhbhMXzlNjJNY7nM9sKLaOFkr
	 NnT0H5JcFcty4nCwOjGwifUQFzdlXw4jaAXSoi8t2NwWy7SPcK82+bIhWfssZkanfrkv4
	 p4UAT0s4guRkElPNuDKumiK/AqNJrQpIGJpk7pamILHAJ0tLOFP5/NaIfXGZoP4xJEI8W
	 SHEcX65bocgYpCybnRqT2/KoxHXlXt8eMq8y+n/m/Z/4vGQU6p8aSgQFt668Tlh+wVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="WZWk/sxM";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76DD606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C76DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=WZWk/sxM
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV1N4ajC415434, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798680184; bh=eTn30wJoQZ4rHdThldKDRXFeey63ZbtMam+1VI3QV+4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=WZWk/sxMQPdkkwZLoismR9w8joOjawjy4hYLrvM6YOFQZC/7X9wl2NrXEq2+HZP7+
	 PuWv0b7+5jurpTe58M3HE2ZnH3WD9DoyPIjWLw+6GK5TOjSh1ElYuUD31mghqJ+XPq
	 /JhB8MES9DC7rUJwt9mtNSrYv4LVr/EL39I8NOOPlouphJ9V9oAfGsF/RI1J8keg1H
	 CZwKCX0EerBEXMksI8yr6vH9bIUP4AlwhH5yAJuTVFS8oVWbivrMmnoEhobs3NwFg/
	 IJQZ6wlTLN+FD9S290R4dMhVjhwIqT/yWTZAoQez3P1RPsSIsFNLKynWRBNd6uiwrF
	 21mRj63KjaYFA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV1N4ajC415434
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 09:23:04 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:23:04 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:23:04 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 09:23:04 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com>, Luka Gejak
	<luka.gejak@linux.dev>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: 8822ce: disable PCIe completion
 timeout
Thread-Topic: [PATCH rtw-next] wifi: rtw88: 8822ce: disable PCIe completion
 timeout
Thread-Index: AQHdl6H1Bz8pak4Sek64fsq20vASHrd027kAgAAyowCAAUix8A==
Date: Thu, 31 Dec 2026 01:23:03 +0000
Message-ID: <1433eed1441741b9a3840af0783ff988@realtek.com>
References: <B1681D09-C553-4E77-B410-0E7C29DACBE0@linux.dev>
 <20261230133000.7908-1-abdelmalek.amirhassen@gmail.com>
In-Reply-To: <20261230133000.7908-1-abdelmalek.amirhassen@gmail.com>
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

Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com> wrote:
> Hi Luka,
>=20
> Thanks for the review.
>=20
> > Which PCI ID does your Lenovo have?
>=20
> 10ec:c822, subsystem 17aa:c123.
>=20
> > Do we know if this affects RTL8822CE in general or only certain
> > platforms?
>=20
> I can't say for sure. I only have this one laptop, and I haven't tested
> 0xc82f. The trigger here is on the host side: RX gets stuck when the CPU
> enters its deepest idle state (C3_ACPI, 1048 us exit latency), and it
> didn't happen in 10 rounds with the slow idle states blocked. So I expect
> it to depend on the platform, but not to be limited to this laptop.
>=20
> I would still prefer to keep it for both IDs. Other Realtek PCIe drivers
> already set this bit regardless of the host: rtlwifi does it for all its
> PCIe chips, and rtw89 for all except one RTL8922D variant. Commit
> 9ebacb1e7e75 also did it for every RTL8821CE, although the timeouts were
> only seen on "certain platforms".

I looked up vendor driver. It seems like vendor driver does it
unconditionally:

			Result =3D pci_read_config_byte(pdev, 0x98, &tmp);
			tmp |=3D BIT4;
			Result =3D pci_write_config_byte(pdev, 0x98, tmp);

>=20
> If you or Ping-Ke prefer, I can limit it to 0xc822 or use a DMI quirk.

To be conservative, either way is okay to me. Or just keep as current
patch was.=20


