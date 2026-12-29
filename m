Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510803;
	b=fjAGqSyswxPp5YFDCNKSkngPo4dCy5JrNPvhrVdyjMxKvrkJ6zY/V4dGixHxjLQa0g9b
	 lmMUmLrb4T4n4lljlSWfwTHnHLCCprhfAf/NfzI6pvaJ00yhoio7GdtudRc8c+n3nEoOL
	 Fyv7vA4FKi/sT6gE2RvaDa2auYIAjUCvoBkqCLlO+C17W/vySjynxmYw0j+RUA4NAqIFJ
	 sxpFHQ8hIA07yx+D/UADsV5phEnPfsK2TyZI9s63EZAS69dwYiY5WkHc78J+0BmdRU6nT
	 IXuTXeTUWm5mVVeLT/mEEz3DuAYj0sk6k75dlM+WLAE7uhzIgOHD+RmqDs056lirjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510803;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=VZF4IqmmK6FAJv1BRiDiuyHCtrl4NbaePNTJIf4ARjg=;
	b=ivYmELiXt9XQOEVvPEIm3n/39Hvj/5AW3VV5wbyea4l6MwoaujXENGGJtikUE0drhCbU
	 69KCUt5Atl4bilvBGoJxEFyx4IwUMH3qL1Ke7D8e0tkGksj9F3TfkvczicyDLRetQnM4a
	 c2ExIqX8ODjufjNF5jscV6bNzBdbj0dzhVy8+XEPGFjgZTiOGdukSLCCtrDmToHIx9ZDG
	 moWvKVjdfJSpsQ0lMCwXO30HqLFLOF8kQfVz2VGUIpgS5+9dU7pn3XiqdHoImzGQmTejn
	 xFpFxbYeEYLKP7pamRfCzOdmbGDf1wtnaq8EcdMworIFLpc90N4KIXYtC2/o3b0Iy9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jkdO+vaa;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CAE606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 02:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77CAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jkdO+vaa
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT2JZDB02912326, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798510775; bh=VZF4IqmmK6FAJv1BRiDiuyHCtrl4NbaePNTJIf4ARjg=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=jkdO+vaa3FMOExuUA1arP2T203bv+xaie7uTue2v//efWv3dL+tA92zmr2hDVT/Xe
	 ZOQ/mMLE3pJ24P7t6jT1ADK0EsVcqzi9IgClXA5/jl0CfbD/U5wu4HeDggN8gDSFT5
	 zonjVbUuOtbXwhadMvSJsnqxSw7hFdfowZpLmX3EX0c3a/CPZNouP++KvCbJKadWK1
	 N2GAGcKlfgfRJrrXO3JtILsLrSv+wsuL4tktE2Q56+Z7GCroRxMVxApyIQ6gbcSUwZ
	 L/zJQzvoRtZsMZOre6+spSNO0/NOqO6ccpHEdH6LC/7pbpLjrWy2MTweujNbUnvwj3
	 Ja9v+rth0Vr2g==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT2JZDB02912326
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 10:19:35 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:19:35 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:19:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 10:19:34 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH rtw-next v6 6/9] wifi: rtl8xxxu: log an invalid 8188e TX
 report item at debug level
Thread-Topic: [PATCH rtw-next v6 6/9] wifi: rtl8xxxu: log an invalid 8188e TX
 report item at debug level
Thread-Index: AQHdjJOijPPRWXBwQEikPOS3xvjt6LdzXNuw
Date: Tue, 29 Dec 2026 02:19:34 +0000
Message-ID: <6d774cb46fe845cead013b0d000b6c11@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-7-mehmet.fide@gmail.com>
In-Reply-To: <20261215125548.2635981-7-mehmet.fide@gmail.com>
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
> In AP mode mac id 0 is the broadcast and multicast mac id, and a TX
> report has no valid item for it whenever no such frame was sent in the
> report period. rtl8188e_handle_ra_tx_report2() then warns about it
> about once a second.
>=20
> An invalid item only means that the report does not update the rate.
> Log it with dev_dbg().
>=20
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>

