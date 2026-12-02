Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228724;
	b=GNBZA/FLefzdccl+L0fZU8u/bW8FfDijdgjgAkq38kIShXwYhUaM9565Ka3pBuZmzjcr
	 PCHzHoMrHxBIc47pyopVTDgx5NuUl0JEEG/54IPpxuPAodaXawzSNucxzi/ZN12FbV+15
	 KoEcyv/JEU2vNMv4CcWkHZ7JshaTs5YqafyvwNNp2nzwGSbceuWp79RfQhCmDIF1t0dn6
	 xPaxmFYSMNdT9WToK/yns667Vf2vzZpscV5Dq9+RJMWK8aABfrMMK/18Xx3O3G5jBOKMV
	 pUjLP7PFjuLhsYDfWIV5DjhqMGapy+3ELVX9rVMsFMo5lVULuLAbi00zeWW26+N8Chg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228724;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=GPPUscPEVLJ9rqz+d7pseKUuUbhG6FOIbGKI1tXGMxE=;
	b=YmvJcu2DpmP0pwtncgGunPvFLJwBMfwKl52N0c9M1jLTHEUDFiKPXT/4QedDQvvCiqRS
	 otj9uNaGr35PX+4t7QbBlb6HShyhTYSjhYhwpK/wEjSVpcACLbvjq1NAHik4oHviMFCVs
	 0PO2zi7/lqPmdh9PDEzZZho4lRm93YuXkHCNMGH2cMvGVIg3IYlMyyeN8qP+nOAJnSj55
	 RAGmohVvt4zFEMLKH4HHjSuj9kqP4f0/bb8fIXQAZbTBTFrSfsxfpgDaZszgJltAk6zcV
	 shVIvfl0pK5aIXwceFssx2kv3Rf/luWUwzP8wWdkYraORnnkIz4Ia2iQE0wDiw+2fLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=lzaQeRx1;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F44C606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 16:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F44C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=lzaQeRx1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796228721; x=1796487921;
	bh=GPPUscPEVLJ9rqz+d7pseKUuUbhG6FOIbGKI1tXGMxE=;
	h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=lzaQeRx109WO/f9GF+/1bbVxgWpc6qcW0Dj8dUXtcJcdNPKzz4lEA1tL8tFo0EMKg
	 CAcNjzShMsd3Kdnct7QTzsAHddbdsSU9X2lIuWREQnJteMQczF+wN0dIjofYxngO+0
	 DHW3d/cZZttXu9XK28+7tBWaWIiVs4gZHEhe20weltiMxWQv/m4pZXj2p86DhoQYue
	 CuaHGzx6C0dZblBIzYHNKpeElR4K4ZDAmu7Adi+HGLDRY5F+/wnR/jCwkIlLoLE0XI
	 f+oPQkbuoFR7OlG7K+BVZBzAQerYFGKRToEtImJ6EoFYNY2fvbzcHor/ct79eJm/fn
	 qwgF6hPMYQlzQ==
Date: Wed, 02 Dec 2026 16:25:15 +0000
To: Ping-Ke Shih <pkshih@realtek.com>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
From: Janderland <janderland@proton.me>
Subject: RE: wifi: rtw89: 8852ce: firmware crash with v0.27.138.1
Message-ID: <2NeTtcKoYK45As_5gVsM-kjMEB61v6ouqKhK88UNs1YHvOwTPhkR6wTt10z85S_0gO-0FJvrbhG_qS0uAztISXuK-sKthDcp4uMkUtSK180=@proton.me>
In-Reply-To: <cdea0ca0e1f3435fae220b1a624adb98@realtek.com>
References: <aMbkCjwx2a_a2S2WTeeGSBqtBdcoMBQllfpHQHMj8uNfjhmnLdZWoK8cNQqvMtoOLaUmMfpfa7-kRZmlX7-oE1gF93yUNDgs6-QKPE2AVqM=@proton.me> <57e439acf2f242658a24218ce0749b43@realtek.com> <LyrbBZqkYfWGFDl_ol5tLYLkRN3fAWFG_J-PNVlpUd5ZQme_MsgZrK6lmauqYnlcrCSm86mnA5FuWXY5bsEFzp6GNcMXj00CDDmd6R8ONak=@proton.me> <cdea0ca0e1f3435fae220b1a624adb98@realtek.com>
Feedback-ID: 103273240:user:proton
X-Pm-Message-ID: f42c35bf8bccccfab4864f23d2fec2ec3ae7c572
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

Hi,

Update on the test firmware (md5sum 5438c1e3225effb71f6648ea91454635), kern=
el 7.3.6-arch1-2, with your debug patch applied:

Day 1: ~3 hours, no crash
Day 2: ~5.5 hours, no crash
No "SER catches error" or "Hardware restart" messages in the kernel log.

Workload: Bluetooth headset, music streaming, WireGuard, suspend to RAM, su=
stained transfers.

[bolorino:~]=E2=94=944 $ journalctl -k -b | grep -iE 'rtw89.*(loaded firmwa=
re|firmware version)'
dic 02 11:43:15 trantor kernel: rtw89_8852ce 0000:08:00.0: loaded firmware =
rtw89/rtw8852c_fw-2.bin
dic 02 11:43:15 trantor kernel: rtw89_8852ce 0000:08:00.0: Firmware version=
 0.27.138.1 (3e6fe838), cmd version 0, type 1
dic 02 11:43:15 trantor kernel: rtw89_8852ce 0000:08:00.0: Firmware version=
 0.27.138.1 (3e6fe838), cmd version 0, type 3
[bolorino:~]=E2=94=944 $ modinfo -n rtw89_core
/lib/modules/7.3.6-arch1-2/updates/rtw89/rtw89_core.ko
[bolorino:~]=E2=94=944 $ md5sum /usr/lib/firmware/updates/rtw89/rtw8852c_fw=
-2.bin
5438c1e3225effb71f6648ea91454635  /usr/lib/firmware/updates/rtw89/rtw8852c_=
fw-2.bin

I can keep testing, try a different firmware build if useful or provide any=
 other information that may be necessary.

Thanks,
Jose

El martes, 1 de diciembre de 2026 a las 08:45, Ping-Ke Shih <pkshih@realtek=
.com> escribi=C3=B3:

> Janderland <janderland@proton.me> wrote:
> > Hi,
> > I applied your patch and reproduced the crash. Registers 0x518-0x534:
> >
> > 0x518 =3D 0x78656f43
> > 0x51c =3D 0x6e6f4d5f
> > 0x520 =3D 0x6d69745f
> > 0x524 =3D 0x00007265
> > 0x528-0x534 =3D 0x00000000
> >
> > Read as little-endian ASCII, this is "Coex_Mon_timer".
> >
> > FW EPC/RA (0x20148bb2) and fw PC (0x20150b6a) match my original report.
> >
> > Kernel: 7.3.6-arch1-1
> > Firmware version: 0.27.138.1
> > Full kernel logs (MAC addresses and hostname redacted):
> > Bluetooth enabled: https://gist.github.com/bolorino/4c0b58368a34ae5d0f3=
9e347c80366c4
> > Bluetooth blocked: https://gist.github.com/bolorino/b813f6b090a15e1fc70=
f02e9c38cf668
> >
>=20
> Please use attached firmware to see if it can help.
>=20
> Since the firmware version is the same as before, please use md5sum to co=
nfirm:
>=20
> 5438c1e3225effb71f6648ea91454635  /lib/firmware/rtw89/rtw8852c_fw-2.bin
>=20
> Ping-Ke
>=20
>=20
> 
