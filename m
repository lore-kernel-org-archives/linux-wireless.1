Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486406;
	b=a0VFHyD1QNvJ4+JD5M2JhP84FCvV0jsAia3PfoEzICQeKKV5nkNmsUDvnXoy7M/GpbJk
	 rVrc0tecH1vax78Gl9fGiE6UinVDWRmlQUb/jGNW5nKd5ajvSFbvQhFXSmFo8uU4EmUVT
	 yrueJPvQqJYqEMGilADnU4UK7qBPoeaDIzjZzZeDk+uu8SmmGOU9NJBUz6eM+uFcEDi1D
	 t391WunVHQGsVokSwtHaEFtJUxgvSuss6hWIg1d86pbmTnS6P3n42uiNjHI30pZELxIRV
	 fvxjdAAFO1zS6odJa1aYNraTHEwGo2cxBdYuntZm1dJtQaIcaQQEYXMJZUnBffiTwBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486406;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=Al5zTNVrprH14LpRbD2TbghC6yUQTCrXrZvJXBMXsW0=;
	b=HTUHNZaVp+74nAWUNlfCBFCOzLWY16ZQr0oK1lI9bq2K53eoC5KetML6Qr13no6M5w8e
	 qpC31FtqwaeK4HQaMqe244rn7rRfPt+vMYjkJVEh3ZFkcICGIo28QukU9rDHcF5fJz+ft
	 kutFUe47PNgsKJrAUri4qNXkgTymGkeS87yyJvrFBdqAlmwPXLheRGd0PgCEe0Lvy8AJo
	 ppW3Qg76hGIJLaR0hX0uE1Afzg34kUmCH8Sq7eHgMYNVaNAp2U6fgzp2uSQlMjeP7glD2
	 yg3F6WtdSXAG27+3cQPYEdUlTmKYOkSTPGEvpwfArZltiJ1lz64kHo3eWzqDjsz7CYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pkORHmyE;
	arc=none smtp.remote-ip=91.218.175.190
Received: from mta0.migadu.com (out-190.mta0.migadu.com [91.218.175.190])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D12606A322
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 16:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D12606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pkORHmyE
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Al5zTNVrprH14LpRbD2TbghC6yUQTCrXrZvJXBMXsW0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796486403; v=1; x=1797091203;
 b=pkORHmyEosucOVIdeAhzka+x4yDSqQVV8xX9AkWNpsYunK8lAKOux8jihFeXbWTURHTFQ03r
 EbwCQEzGZa7HqdYowk/EVmYGtLDAHaiBpbceGqyRNmynxn8bLK4NFp94254koeZaV7E0WzQari8
 Iz+yD3GbOWGt20ayH6qj8uq0=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c8f6e9237e7bc203;
	Sat, 05 Dec 2026 16:00:03 +0000
X-Mizu-Trace-ID: c8f6e9237e7bc203
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 16:00:03 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <8b0512c4f73fa452ff2fb53c77e424c33fb7ed03@linux.dev>
TLS-Required: No
Subject: Re: [PATCH rtw-next] wifi: rtw88: Iterate stas non-atomically in
 rtw_wow_fw_media_status()
To: "Bitterblue Smith" <rtl8821cerfe2@gmail.com>,
 linux-wireless@vger.kernel.org
Cc: "Ping-Ke Shih" <pkshih@realtek.com>
In-Reply-To: <7c0b56be-d941-4fc8-b1c5-999d0c254d6e@gmail.com>
References: <7c0b56be-d941-4fc8-b1c5-999d0c254d6e@gmail.com>

December 4, 2026 at 11:03 PM, "Bitterblue Smith" <rtl8821cerfe2@gmail.com=
> wrote:
>=20
>=20rtw_wow_fw_media_status() calls ieee80211_iterate_stations_atomic() w=
ith
> an iterator which accesses hardware registers. This doesn't work
> ("Voluntary context switch within RCU read-side critical section!") for
> USB and SDIO because register accesses can sleep.
>=20
>=20Use the non-atomic rtw_iterate_stas() wrapper instead. It needs
> rtwdev->mutex to be held, which rtw_ops_suspend() and rtw_ops_resume()
> both do.
>=20
>=20It must have been forgotten from 78d5bf925f30 ("wifi: rtw88: iterate
> over vif/sta list non-atomically") because no one tested Wowlan with
> USB devices.
>=20
>=20Fixes: 78d5bf925f30 ("wifi: rtw88: iterate over vif/sta list non-atom=
ically")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
> ---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
