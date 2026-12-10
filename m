Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919267;
	b=nCQF8cDCTTMQ4vojttysL9cudwJCHCr6uLQwLWZnCR6KcnYv9Q1ESUol158l2iwb7Q7a
	 QV57ptO2uNX+5OAAyTa5DjibjnSrhFh/pNff6w0bk1yuEykp7AVNDLD24+UExkES/A+K/
	 BtSeS4U7zfr8nUIWfAVy1xkdMntYB5FEOWMMuaWO7Ln3rRTNPqKPlj12Mdv+sjlqlN2tf
	 ow6IfTNDn80pBiQmuc/e3GeoJeGXIUjpRoDiELCh1UNQqgI1oygrJ5EPaiobatv+ynGgV
	 OKJGx3vXcxaumlvRSBHWSUi4o+yHRufWl0vceC4Bs31nIqJYTGXbNe+JEv46qYKGs1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919267;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=tAJvN6OR+MYTAriVh8kwnpi0Ej1mUzTv2YDs673NuNk=;
	b=agCdqKBrw7G111GTvK11bAyA364WafCeX55mHWBCPlhdRhczJsL26jANCtf7WVX6Kb5t
	 pc6FyFt8ZVB0bDL0FxAQ0urHj/s2sjIr9RNh+3eHK53wIVaa+GTbc89zi9umVKGN892Mk
	 edoUCzCTSwlNy4b0iBF2CBbvy9RFP5W9KJ0FMIlfaD1UA7k8qSF+rLxGn2Wi4gar4gsgz
	 G61EjUuEWsA9wmgqJ7CwGaAk1j7he41PEmfDDqsf4s91r7d7H/my9Qt2Unb2wQFTB4x8j
	 Ql0vve1CB/TmvwLtQKm67wxxRDXsmaIm72ZxLX3eAVPynZe7ZYWtPhruFH2lMLHmkoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vt0CWbaF;
	arc=none smtp.remote-ip=95.215.58.105
Received: from mta1.migadu.com (out-105.mta1.migadu.com [95.215.58.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401AD606A33F
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401AD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vt0CWbaF
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0Ihvdz6Tw98OYzj5hY+1nDNBiOippiR/j9r+YntgX7U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796919264; v=1; x=1797524064;
 b=vt0CWbaFQMMyfHyX8gOJio3usL6E0nevu2Z8tpAE9VP4eumEJNbo5V1+so8M0QYBSHCO+qGI
 swk8yQDu1Ak5NKF5j9hpjM0Y4YVVM2SNfH6o64i6akE9VRVTDEW7ITzyZYok/36OCE8sS05TQDG
 Hx+cQADnDfjGDlNw2ATvrHgo=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e74eb5cb6ea8513c;
	Thu, 10 Dec 2026 16:14:24 +0000
X-Mizu-Trace-ID: e74eb5cb6ea8513c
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
Date: Thu, 10 Dec 2026 16:14:23 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <1a17d2b95c258a5af7f7decb5fe5cf53315f1304@linux.dev>
TLS-Required: No
Subject: Re: [PATCH rtw-next 4/5] wifi: rtw88: 8821a: Add Wowlan stub and
 related settings
To: "Bitterblue Smith" <rtl8821cerfe2@gmail.com>
Cc: linux-wireless@vger.kernel.org, "Ping-Ke Shih" <pkshih@realtek.com>
In-Reply-To: <fba1bd0c-d7d7-44ea-9450-e3c5bb8798a9@gmail.com>
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
 <2c61839c-daf3-4108-91fc-9517ca737f8d@gmail.com>
 <179691743228.1004843.17404209534576369047@linux.dev>
 <fba1bd0c-d7d7-44ea-9450-e3c5bb8798a9@gmail.com>

December 10, 2026 at 4:59 PM, "Bitterblue Smith" <rtl8821cerfe2@gmail.com=
> wrote:
>=20
>=20On 10/12/2026 17:43, Luka Gejak wrote:
>=20
>=20>=20
>=20> Hi Bitterblue,
> >=20=20
>=20>  Thanks for adding this. One comment below.
> >=20=20
>=20>  On December 7, 2026 11:11:52 PM GMT+02:00, Bitterblue Smith
> >  <rtl8821cerfe2@gmail.com> wrote:
> >=20=20
>=20>  [ ... ]
> >=20=20
>=20>=20
>=20> >=20
>=20> > diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821a.c b/driv=
ers/net/wireless/realtek/rtw88/rtw8821a.c
> > >  index 33500bc7ed5f..a5720e83fa8c 100644
> > >  --- a/drivers/net/wireless/realtek/rtw88/rtw8821a.c
> > >  +++ b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
> > >=20
>=20>=20=20
>=20>  [ ... ]
> >=20=20
>=20>=20
>=20> >=20
>=20> > + .wow_fw_name =3D "rtw88/rtw8821a_wow_fw.bin",
> > >=20
>=20>=20=20
>=20>  As far as I can see, rtw_core_init() requests this firmware on USB=
 too,
> >  and rtw88xxa_power_on() fails if it is missing even when the normal
> >  firmware is there. That affects RTL8821AU and RTL8811AU even with Wo=
WLAN
> >  disabled. Patch 5 adds the same dependency for RTL8812AU.
> >=20=20
>=20>  Could the firmware be optional for normal WiFi startup, with WoWLA=
N
> >  advertised only on buses that support it and when the image is prese=
nt?
> >=20
>=20I don't mind if you make that happen. :)
>=20

Sure,=20I will send a patch once this series goes in.=20

Best=20regards,
Luka Gejak
