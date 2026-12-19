Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685066;
	b=H0NtQzK28r41AsBuwVJQVMjAcAtri8Bo5Xz1ACwhSWQN5v2oHiTeY6FqxBVjaCHTIuuA
	 psoCqi5EZ5+pdjZp8b6CnlVuHJaklUzciYtwAH3VoA9zj+a360qy15bSuRuyT5IgCmpj2
	 vax6p1vPwLWfnZ9CEfd33BTgjHGJr8WDGUk7aPRW+NAsEwCb6SkRK0Kh6orPURpcWb1lZ
	 NJCL/RCpS1fbc2Q+6UJbkulH8QuzYgSNjvxnL2UW43mEaSN2z+R/htZAarSM3XF0AJepb
	 +9LL8VcRVe9f/KfDHcQOgacsB0xUFE6dgnKOVx05k2i6SQKXFelordZziFFswu4s/eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685066;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=VMg8u37uNLhErhwNk12ns3JFcdZEQJ7uH7/XllhkcWY=;
	b=dTmsCj6QnQStTxFT58BGzYnDyvMXsoyXTnfWKhj8yE4+tZjpT1wq5Ul/iWdvgE+sKEmL
	 PP0AAaXLbFJvjsQ6y02y7fmtouodLdkN6q6KCHyeX6ZE5daKzNVRm2OvE4Jp3STeMCxUk
	 dgd0HxY30MUDBhH5JQUPwSQDRQ96Iu8SRqFxaNKYl6mbBQzbDyOUELx0zVawgWxRoz43n
	 kAtww+iK7esR9dxTmwvx1afL6RcmQIgCMpovuthMydOr23bjThKqMKlWLKoiElFi/aY3F
	 yc7L0hk+d4XG/QSWh7P5YTb1umZfNtP6n+RQmGifgB9b48VZlxF2xrbbNoYYvwCS0Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=ffLD7L7s;
	arc=none smtp.remote-ip=79.135.106.120
Received: from mail-106120.protonmail.ch (mail-106120.protonmail.ch [79.135.106.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7834606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 12:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7834606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=ffLD7L7s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797685063; x=1797944263;
	bh=VMg8u37uNLhErhwNk12ns3JFcdZEQJ7uH7/XllhkcWY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ffLD7L7sn+w18FQAYg7UrOW4gsSKOzvo1aLj6Nks62ZSCb0Q9J3Gp1VCOec9iqV+X
	 Ce8jADsUmNHNUaBuoKSYcuEV8VkCoFbWgzcCHvcLzfiS3C6YgzhKNgH5j6i5dv9IFe
	 vcN6w+ozWxnNwuaCi80iv4LvefHwPUEk54EdK9Rj5TWeNCIJaEMihNmZPOLvhO4DXI
	 rmK0k8HP3Xw6jrn4ubkWORyc2Y4vRVfkMuJljtb6B0IISxfkNCtoWqX42azFVFEDxR
	 +Obw9QSkO+KONrime8TpU1xnX+InnJDN5R0jISK+TrGZ0nbH2QaRvhE0nm/U7pMV+A
	 qW2jg7fA4CoIQ==
Date: Sat, 19 Dec 2026 12:57:36 +0000
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
From: =?utf-8?Q?Fran=C3=A7ois_Bouchet?= <fbouchet@pm.me>
Cc: "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: Re: ath12k: WCN785x stalls ("time out while waiting for fw stats done") after AP channel switch, blocking rtnl_lock users
Message-ID: <QYRvTW8nZHT9Mh1irW34oy8WITARE1Noo6UxkdheV4j5rkkpaKlM7-sNZv-GcJvkQVMPfC3cIqAC6RiyeBg8CbcqfH5hb4GlriztbZCVx6U=@pm.me>
In-Reply-To: <f4391d71-5b06-46cd-9312-3d475d8134ea@oss.qualcomm.com>
References: <YaMqv8hcdyG7wvXzU0PvKiXimfTGLYy62IQGU9pCD7uQsFpYjTa7IB7IlpCKdxIHQRxxW3rZJxLrqLebsvGElVbjxdolQzxeO4YBq0vBbD4=@pm.me> <f4391d71-5b06-46cd-9312-3d475d8134ea@oss.qualcomm.com>
Feedback-ID: 68165238:user:proton
X-Pm-Message-ID: bfc0d1059bb41de54ed7952590e81624a3cf582e
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Thanks. Filed as bug 222450; testing the suggested patch on 7.0.0-44, waiti=
ng for a natural DFS channel switch to confirm



On Monday, December 14th, 2026 at 07:16, Baochen Qiang <baochen.qiang@oss.q=
ualcomm.com> wrote:

>=20
>=20
> On 12/12/2026 1:52 AM, Fran=C3=A7ois Bouchet wrote:
> > Hi,
> >
> > I'd like to report a reproducible stall with ath12k, triggered when the=
 AP performs a channel switch (CSA). It reproduces with current firmware fr=
om linux-firmware.git.
> >
> > Setup:
> > - Card: Qualcomm WCN785x Wi-Fi 7 320MHz 2x2 [FastConnect 7800] [17cb:11=
07] (rev 01)
> >   chip_id 0x2 chip_family 0x4 board_id 0xff soc_id 0x40170200
> > - Kernel: 7.0.0-44-generic (Ubuntu / Linux Mint distribution kernel)
> > - Firmware: first seen with WLAN.HMT.1.0.c5-00481 (2023-12-06, Ubuntu l=
inux-firmware 20240318); still reproduces with WLAN.HMT.1.1.c7-00108 (fw_ve=
rsion 0x1103006c, 2026-03-06) from linux-firmware.git
> > - AP: Freebox Ultra (Wi-Fi 7), two 5 GHz radios at 160 MHz with DFS ena=
bled (36-64 and 100-128 blocks), MLO disabled
> >
> > What happens:
> > Whenever the AP moves the client to 5660 MHz / 40 MHz (channel 132, pre=
sumably after a radar detection), from either 5 GHz radio, the driver start=
s logging "time out while waiting for fw stats done" every 3 seconds and ne=
ver recovers. NetworkManager ends up in D state and the desktop shell block=
s in rtnl_lock, so the whole GUI becomes nearly unusable. Disconnecting and=
 reconnecting does not help; only reloading ath12k_wifi7 restores normal op=
eration.
> >
> > Four occurrences, each with the first timeout 4-5 s after the CSA:
> >
> > Old firmware (WLAN.HMT.1.0.c5-00481), AP on 5320 MHz / 160 MHz:
> >   Nov 15 17:45:54 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SW=
ITCH freq=3D5660 ht_enabled=3D1 ch_offset=3D1 ch_width=3D40 MHz cf1=3D5670 =
cf2=3D0
> >   Nov 15 17:45:58 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while=
 waiting for fw stats done
> >   Dec 10 23:06:52 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SW=
ITCH freq=3D5660 (same parameters)
> >   Dec 10 23:06:57 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while=
 waiting for fw stats done
> >   Dec 11 11:30:17 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SW=
ITCH freq=3D5660 (same parameters)
> >   Dec 11 11:30:22 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while=
 waiting for fw stats done
> can you please try
>=20
> https://lore.kernel.org/all/20261020213505.31624-1-birk.skyum@pm.me/
> 
