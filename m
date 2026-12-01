Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094379;
	b=IdYhcCHt28YQfV2OgaHS9zqkDTPQdql8vAhHpU3ZNqUDCF3Yec2XcU3qQ0T1XylrnVdJ
	 89F3r5LKY5b68om5nkBS1/r3xomOILEbfRKpW1juyYinkPHBxh1DCgtINc/4jRw59Vn3F
	 IT7QIt8RaPDy69cZF6Sq2eakCnvK1yjLQ3mW/44WlV1SzldJ8t0WaMwoeLUfjxEKmeKsO
	 Z1m/oTmlsVYEBGm9ZKk8i0/mb3gC1O6LxWMiiiZOrVLbs1SbrPCR/qjeGIDbrPdoN4w/l
	 6Gy3lM5SNHWETo+RdPZNmtNUSAW3EKjtM4cj6Ta9t1WmrMsBzfDPTb2wT9pSNT3VkvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094379;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=lKH1xHA7A9JtK14BSAEUm0MUlcuHfp92lbgZa8MuowM=;
	b=S1n/IJC43Zf4yW8qh25sc/nq4htpqAPlzMjxf8QWSB9vZgtOW/i3I4RH2iJSshZT2eYt
	 dUywbDzbYQ7U6B8WL1uNER6iIBxeN69ntZW3tnCCjAPJFIaf8lYhZa7nU7cyuIE31vXeb
	 FxDi5oXWC5tIJyZs2TarSt8sB3Ewfok3kk6uNbXY0mdZglZtCbK5nWW0WvX0z+eJadyiR
	 MTvyVOWmAEWdTvFUOiY+vjqIWLW71qNMqxlCqHUTubxaJhRwlyR7+d/l0dKyVtHYuBvln
	 kGHXJ7Vs/w8PP0rRYwdTdDkrwg4mnvlhZqNKp4aruqeO1Xu82pBDbJACxQxQgTp11UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=AQjr5np+;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0638A606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 03:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0638A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=AQjr5np+
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B135xYG23908276, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796094360; bh=lKH1xHA7A9JtK14BSAEUm0MUlcuHfp92lbgZa8MuowM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=AQjr5np+qglxL/9ONXot3vBycvMM6Dkn89axlLS2P7izeoebYlsVdDBTITd218zun
	 w4BMPoVa/S21wzsS2+pvHJcp0VFhet2VL/hV5wZpVH0nZ2xOnGvaMmGYs6efJJ1Hlv
	 DTIvGQKs7pV5cCXX2uYjbv3Xg/kR0wJdbLRXQ/yr7ieA42rz7SbF+0OKf61X/ewckc
	 yrJbMLp6vVonJb+WmTogMEOV49CC8EHPPGl4F3VA6ev4Kjq+gLADtlf7yLJIvXKmmo
	 /ddXFFHHquSJjndQrrLRqDsA8yEJ2NbP/ukSymCbG/H32EdJC5KCiR7A850MuRlHpM
	 LpL4eENAL90Yg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B135xYG23908276
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 11:06:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 11:05:59 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 11:05:59 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Lucas Zampieri <lcasmz54@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
CC: Devin Wittmayer <lucid_duck@justthetip.ca>,
	=?iso-8859-1?Q?N=EDcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Subject: RE: [PATCH rtw-next] wifi: rtw89: usb: shorten the RX aggregation
 hold on RTL8852CU over USB 3
Thread-Topic: [PATCH rtw-next] wifi: rtw89: usb: shorten the RX aggregation
 hold on RTL8852CU over USB 3
Thread-Index: AQHdgRdCJuPX+Z4P5kuwsN/2Muz+pbdHfyYA
Date: Tue, 1 Dec 2026 03:05:59 +0000
Message-ID: <01dad268cab041e9b741ff7fc7940816@realtek.com>
References: <20261130220752.596129-1-lcasmz54@gmail.com>
In-Reply-To: <20261130220752.596129-1-lcasmz54@gmail.com>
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

Lucas Zampieri <lcasmz54@gmail.com> wrote:
> The RTL8852CU holds received frames for up to a millisecond before
> handing them to the host. On USB 3 that adds up to a millisecond to
> every round trip. Commit 83de3a16c7b3 ("wifi: rtw89: usb: shorten the
> RX aggregation hold on RTL8922AU over USB 3") fixed the same value for
> the RTL8922AU and notes that it was carried over from the RTL8852CU.
>=20
> Shorten the hold on USB 3 only, as that commit does. USB 2 keeps the
> long hold.
>=20
> Tested with a Valve Steam Frame. Its wireless adapter (28de:2432,
> RTL8852CU) is on USB 3 as a client of the headset's access point,
> 6 GHz 160 MHz, power save off:
>=20
>                               before   after
>   round trip, median            3.65    2.60   ms

So the main goal is to minimize latency, right?

>   USB interrupts, UDP 200M      2070    4880   /s
>   irq+softirq, UDP 200M         15.0    15.9   % of one core
>=20
> The round trip is the median of 400 pings at 10 ms intervals, repeated
> with the module swapped between runs. TCP download throughput is
> unchanged within run-to-run noise, 1.1 to 1.4 Gbit/s with either
> value, and UDP download at 200 Mbit/s shows no added loss.
>=20
> Signed-off-by: Lucas Zampieri <lcasmz54@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>


