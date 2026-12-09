Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779653;
	b=TmhGeFsaBczSWrG4ibtuKgLEm0ROwweYLna/qnppdjdan6lbAg8F6MTdy0EQvlyRM7H0
	 XFluawSh/yjj8e3EKxqn9f7kN8P4w0gMUwo54xzXYPLv5ZpGV2/ruSYKJyOjlQNaYNQMW
	 vxt+W2ACG4h4tTLkwoSg9wGBfffYh/i3PXGbUO1BIAMCdWvXFpPbPWD82Hc7uOZts4ozA
	 TSgf+jJU1g67bKyZ6lVjOOdSlpfhkGfrUm9GynXl0tT5dEp1fDh69UABU9BCwkGdQMjS3
	 P3uN/mTku3L1f7Ac+LNDDlkW+UM20qsYv2kA45Sj0Ek+Uy7TRJRdJVK/HRxJFS/3Y6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779653;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=P/GYKtphiJ8v2PhjIxpGVujiWIfC2/z/5ADmUcbJeIM=;
	b=i8vBc6q2ugSN8i1mAntR8IGndRx+Dmb0iFnMXEu+InRIlSVyuzqscyYi5CnFOA+Eyalx
	 MEOOJe2Nzs9lhKEq/9cCqcL5LHa5QuIRDdabKRG1IdH28bqk60STS0e4g6u/bIPDXpwxa
	 LdvjjsONjp1fntGO29fYTB+orn51agmKgy9z1yiCpOhDSZUlQPapcy4OEYHJlG9SQV/iw
	 DzP/vCBM5kqWt0MgOA3EJy8JbDSs0vQw6cqb/Lxr3pJo4R1nXQY+9OB3TtsSmFKTSzaSy
	 pU5wKelYSRm/NPhqNMfuWwcrlLcOqF92c7dTkx9ANlzwYyZxkfy1ko1EApYlwPLDkWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jlcQaylF;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A22C606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 01:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A22C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jlcQaylF
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B91QkQM22365646, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796779606; bh=P/GYKtphiJ8v2PhjIxpGVujiWIfC2/z/5ADmUcbJeIM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=jlcQaylFJCB2aJ2p8r/FxmgvTKm99AOltlQlH2txQx0amAb1iEpxnIQ7goVaaoz51
	 yI1VeIEGPQJSc4pJTUikpsifYBWkKmNDNEMZJCx8XcNTUZ3I3C34JgwGXFT4u93sJV
	 2JEV2ZhUm3iddG8c/nvtdrA2R6QE6B2fFCDjBIkk4xD//FzeNoMT4zM5yBf0MEWRdT
	 C/8xxh/cav8noMAzqetiVgZ3Wi2A0ja/ajG3PHrM08haQce3CrqAKjj6AuxOSqwamP
	 QJJtJttlHLDpHjcPAzwXJtjVgqKsPcn7P/MXOlQLnRyp7RXjTmOfSL3cG3O2J1g7hx
	 2N0KNORS2sGuQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B91QkQM22365646
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 09:26:46 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 09:26:46 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 09:26:46 +0800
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
Thread-Index: AQHdgkwDj4fqtTUljE+6xm1QNs/cQ7dMNc6w//+wqQCABrYrAIABV0HA
Date: Wed, 9 Dec 2026 01:26:46 +0000
Message-ID: <0393897dc1804154a7239fdd24e0005c@realtek.com>
References: <20261202105800.2584278-1-mehmet.fide@gmail.com>
 <20261202105800.2584278-3-mehmet.fide@gmail.com>
 <4788c46f2ab44f57b52275ddd06c4d83@realtek.com>
 <20261204062750.3882079-1-mehmet.fide@gmail.com>
 <20261208125724.1559200-1-mehmet.fide@gmail.com>
In-Reply-To: <20261208125724.1559200-1-mehmet.fide@gmail.com>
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
> Hi Ping-Ke,
>=20
> Tested on an RTL8192EU (TL-WN823N, 2357:0109) and an RTL8723BU
> (EW-7611ULB, 7392:a611), rtw-next with 1/2, with and without this patch:
>=20
> - monitor: with the patch all 600 frames per chip carry a correct FCS,
>   without it none carries one
> - station, WPA2, 190 connects (8723BU), 30 (8192EU): no ARP frame
>   shorter than 42 bytes either way. The 8723BU loses one ping in 5
>   connects with the patch and 1 without; in each the AP's retries of
>   that frame were never acknowledged on the air
> - AP, WPA2, one client: ping 200/200 and TCP throughput the same with
>   and without the patch
> - no warnings with lockdep and kmemleak on

Thanks for the testing.

---
pw-bot: new

