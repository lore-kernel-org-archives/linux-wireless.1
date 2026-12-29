Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509686;
	b=XEvdtz9DNilSAHPcbIRZ5F6qFrWjFYFc2NWvksvstCt93MQUN3nsspclstbQ+tmrTLP5
	 7XRkyzGdM774WMxAgrasu4irGUogHZKOfU1JM8isLLy9dkpRNKA0sqgN6kwwUVyQdxev0
	 tZhIbs5AuWe7/L039PdqUx6WDrfnvUXJTyu+dFzWRpzGl2BK298sz6aaumtKve1Fr0hTO
	 9om556u+3N4EnUZQc8n19/wK+wQyLjXeArsHd1JUbQuvmwA3WAnYTYyglPNgfnf5u9ckq
	 lieqefAoo+NMRM4jPCprjurhHEBYwDYXMiwdhT8cd370/5arrYRtd2fozUBmwIw3NDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509686;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5Gb4ZpWfNbVlb0vTOjpMBdg6kQNsZnadaG+RRwgJEIc=;
	b=v52MGnFKBPvDiZlPfEy5VvML2mWeivwt3CGf/H5J/T2C+9nTtbfMtUQJZpCx8WlBWe7K
	 x5aMbCyxSWhS50HAVBC0xk8rsOgppKKH891cFGK+Te+AM/iQDnn8m9SMJ+TgXGbBDSt8e
	 GNQnN70axa3qWBSo+M85gAsim4wm44a11Wf8pMINIQwFmfaMIyayJzDQcj2tQhkvkJsoP
	 FQmKlaBZjNojC6uJrfgzy4Z6bKPMU2uIM3AMFvlcxZxMD10v9wyBpDSkgJcLgMjQOY2ym
	 3XHt91s5JSkNWwQK5Q7hmegG3fYVlrQJrxouuXrrHBcegrHsZIdbJ2jzWWNLQ9JVcOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=UIXOepNl;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F548606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 02:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F548606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=UIXOepNl
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT20txM62902193, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798509655; bh=5Gb4ZpWfNbVlb0vTOjpMBdg6kQNsZnadaG+RRwgJEIc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=UIXOepNlclNQw+hIIak7dhEXINehOTp9AZCfLfH3u3tu3qN8ENDN0TGnHyRbgI9dm
	 zv/wXSBsrg4HcISK2AFDjA0VOSNSEqLk8KYZARo4fU807uCEME4wakhRUtY8hTcMl0
	 Fvq75N99kmfIIe3U2iyCjRSiLoauQnmxgxTYcG9SXi5dGPKlem7EAJ5a9tDztpH4qZ
	 RmIntISNQXcC14zWwA3MCVioTWEGCTWqVRPYb2dTf6ZHI2NrksCI+i68Aau3fZMdpi
	 lw3On75qMY6IQ9EHvaUevdLG4xRXX09B2zK9LYqJWBefAeeN+ftlzBeyN2m9qH5+vT
	 qmQgU/9Xy/eAg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT20txM62902193
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 10:00:55 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:00:50 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 10:00:50 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v6 2/9] wifi: rtl8xxxu: pass the station to the
 rate and TX descriptor hooks
Thread-Topic: [PATCH rtw-next v6 2/9] wifi: rtl8xxxu: pass the station to the
 rate and TX descriptor hooks
Thread-Index: AQHdjJOfR3gEPLo6wU2yifRxj5hmVLdzV5qA
Date: Tue, 29 Dec 2026 02:00:50 +0000
Message-ID: <5d9ba6bd1fc54cc39a3d7cf114d8eca5@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-3-mehmet.fide@gmail.com>
In-Reply-To: <20261215125548.2635981-3-mehmet.fide@gmail.com>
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
> The 8188e does its rate control in the driver. To keep that state per
> station, in struct rtl8xxxu_sta_info, its update_rate_mask and
> report_rssi need the station rather than its mac id, and its
> fill_txdesc needs the station of the frame. Every caller already has
> the station, so pass it. The other chips look up the mac id from it,
> and their fill_txdesc ignores it.
>=20
> No functional change.
>=20
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>


