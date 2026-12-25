Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182015;
	b=3rvW1X9WgkH0lez/5Tf60lsjFscws5p3HCL4s4PBIPIvW3HPJoFlTYqAOLF3yIS6Ox04
	 qwp4bU+a9+k/Qqq8sfjQmJy6yrN2Jtk4cz3ofcaLl5VJaXvUwvhcMZUyFHwYZZdG53YFk
	 mhcM43ebeUpmWpZkYpJ9rhchd55FOWxAWuwWleK9pI/G1znJlZMDro+MqHmrX7IWWqerq
	 b1WyiyLBLZjUgLG0mLZT/iyf254jUGUSgNtHZXuOMJBy8arm3lCD6mYhU55neQqIOOZ8X
	 A97elDCm4y4EUtHKEtsNaRKZ4AeKhSj7+P78joR4H+JcqzSqGIg/wQUU7EKcQDIuCMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182015;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=aQD1ZalYWwOVyJzEgxjxEOavlV2oFpjLBBbpL9Hjcis=;
	b=BBdckB64EYmV+uvEtAOlL62GobYBT8cb3k6zB/ZzPi73Vf8ZGj6sPbZ7tt5tmBxLrbvK
	 rAD2DRWi6y8yvHu/LPruwjMtpwnsKRxHq800h4KolfzDzDPmUCh3L/1GxX1ezMzjCnkJE
	 Vf1awDiXgIeJGIuSKfW0oN/X3AEMhY456tG57qulwl9Nw1upcQWss0HBu/Dtvnfc3snpN
	 FPXy0PVDnbVnR+ntQ1z40D9O4R1oRKZR1W8cTe2axeKc0+mJfeuR1w45DTtOnmw5OhV4T
	 IBtxIq0/igzbNl5lfZMyb2VMdzxyrhAxGSUfhvs3cxSgobCJ1B/4NeFekuLZ9xyOvLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gMHnnZnG;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F3F606A320
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 07:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F3F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gMHnnZnG
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BP709Pd84029187, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798182009; bh=aQD1ZalYWwOVyJzEgxjxEOavlV2oFpjLBBbpL9Hjcis=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=gMHnnZnGHmJwsWPo2b+/o5wTbuTK2h+a8lkQPO2xjNHzcMy+qAhUIisF+rOaWPhVg
	 LbogEkXFFxbvmYVau1ItD1K3o2p7iCtZYn3Cm+25N/V7qlx1B0I0dzs1dBwRiifzYi
	 AxKYRc/KWQTH/h+/zsemPDOQwVp6Zl1t8IqsmaSR4ce7vU8LoBesOcfaG/3xk6K0P1
	 f+E4SHP7GdbKeZ/paTvrGUjTLV2Yo2/VEwAxEZlnMi81ckBISgRvTraf2v0XcpeCwY
	 8njhzAyMAO8MpokGSKn3bp5D7xoQmUSHZtn19ySD0vIl0mp3HeeATZ1PLEj42WWp4H
	 LnjKTcRJXzcKg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BP709Pd84029187
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 25 Dec 2026 15:00:09 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 25 Dec 2026 15:00:09 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 25 Dec 2026 15:00:09 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Fri, 25 Dec 2026 15:00:09 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?iso-8859-1?Q?Josu=E9_Rivas?= <rivasjosue3242@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: Re: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops
 sharply
Thread-Topic: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops
 sharply
Thread-Index: AQHdlDwvEYGIWFnWyUqF8j2ltU59KbdtUQ7x
Date: Fri, 25 Dec 2026 07:00:09 +0000
Message-ID: <ef15a00f38ef4e51bc742faaaa8ffe8f@realtek.com>
References: <CACzZ0QFPsm1Zh3jHBo8Fmt0XzH0c4zc4iuabRx91-1oYneyONQ@mail.gmail.com>
In-Reply-To: <CACzZ0QFPsm1Zh3jHBo8Fmt0XzH0c4zc4iuabRx91-1oYneyONQ@mail.gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: en-US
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

Josu=E9 Rivas <rivasjosue3242@gmail.com> wrote:
> Hello,
>=20
> On an HP Laptop 15-fc0xxx with a Realtek RTL8852BE-VS, download speed
> on 5 GHz reaches 170-190 Mbps and then drops sharply, sometimes below
> 50 Mbps. On the same laptop Windows 11 gets 200 Mbps, and a phone on
> the same network gets 180 Mbps.
>=20
> Hardware: RTL8852BE-VS [10ec:b85b], subsystem [103c:88e6], RFE 41
> Kernel: 7.3.10-300.fc45.x86_64 (7.2.11-300.fc45 is also affected)
> Firmware: 0.29.29.19

Please update the firmware from linux-firmware repository.=20

I sent another 0.29.29.19 with rollback parameters including radio A from
0x44 back to 0x32 (check the version by kernel log).

Ping-Ke
