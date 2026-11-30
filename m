Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031947;
	b=GpcQzq4RpQqasU1SK495DG7TtWnaidylnfte6kN7pNC0husnPszlzZp6upetr3T+M/cO
	 bl4Awgaqy+jenHYXUZhRhD4O4ScTqZtAzjUrm9yRyEOANWUX3mWk1Zt45Yv6KdK4UmxFD
	 yG83qpMIa6dGGqKnUevlqjxCjX2ynh5xn69F/lzwVGYYG3aaNZ0W3N9FYkkrnQjIVpLMb
	 iYiD8VqS/sfbSvPJKb6FHQDPyy3Cdc0tNzFPSCYT28xVgR+DQEkL0Fs+la82jLQn2dJqE
	 d1B8uk0AMwee6Uk8UqY5S19MnV+FNJcT1HnjK6o4RoC5U7mmzZ+WAmabBzQrHB6v0XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
	b=WRj3ggXAeInPeFMhg2nugWD8QN1TP+mUCqxJ9klf/fzu5lPv6qpc0HeL2x/j4cKYdcx3
	 jjVtfjI2M1fOmQHsvrp5N5uAcZg7JrZ7w/IHel2S1alIU7n7kzt9OmUAbFdWuVKy+stsd
	 XMG7xvg8AlpludzQZHA1ezXCJCUSJPSEjeesIo38aEF4ukrR0pJmj6N302xkqFdSkcSQA
	 fggviS395Fgw4Vw7LcUtlO2CV1N46peR/jddxnHKghyOp43+EPCmJDrRiI0JW1R2G0pL5
	 ZJvWVnTlka9RW5b3p8y6qWPwTLYtt6OEspKIIheiOJSJfhvUEYT9SqbxatXtAxy2FjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzN6xiGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A774606A325
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A774606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzN6xiGM
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso7021522e87.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:45:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796031945; cv=none;
        d=google.com; s=arc-20260327;
        b=q8plUcfws5QaErquMR4NvQIVv62mJsD8UvIZ41PKMC5PNRppC9PiwjUGtvzEN8pfN3
         L9hXlQMPGIa/1b9CR9XtARKzIgdxrYeSkVZKYsE0bhlzGR8lvkmpRrJvoQliwhSy0LiK
         wewMMImE5yM2G0KAPjz6fXsMA3p70sbLQE1GNxJLL1gInKDwoh6tTdLZmbfibxZsD/rx
         ySd3AaNnrFmj+XFbrnZuWnBJHfDdZ6g+NtNAqwGJIvc7tbe5vzjXQCf0Ab3zDn1MBry2
         NiyNvj20wwwlrnkmdEzd+dHBBRSvFYHxcgy+zzswIOoXwPyt6ZNdEWLKOvxg4tJ1VOIV
         nxDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        fh=+tivLVsM5agISKceYYcP6WzeMXvp1RhMg3qaAQRepkk=;
        b=PEuG8iIKcObgZJrH4eQTjmw8s4uBQ8HuMro+P5Da8LB4PmQMH8LjJ12Nn8fG41QkRx
         XXwTXduMS4TSgnxMHf72pFFflrZ4G/DkFeqI59t1mIzBa1ykd16weNW0IdLt5Pi27WaP
         fziw5SP1hOexiyO0YgvamiErIpVXmf1bS270pIPisSJ49peahjO4uJYh2eMu7w5aVk19
         QmARcJYSbPaU8QiNrzb/ZB9j+AEI62m+SWg8/cEoAAdDDB4l+mbN69fkb6242j6DPRVd
         gUaetR445xN/fWpkvTOz4kHmPRClw1jJWxQKDLs1TuGSP7sIzfF4CN1ZUbouSStdwSMy
         pr7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031945; x=1796636745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        b=zzN6xiGMfvpqxP97rbV3z+uaOV44LG8FHRTpai4mjSeuw8kdl7YBRmmU4o1bdbR6Zq
         z6KHyokvDxLYnbauUbPaXJELY6CnzbszVNRWA2BCPrVVJX/ZrVe+l/Rso3Z1wyO8+8CF
         QsXcqJpvVRuSB/QRI0ZlPLfNGFzHTpUE/fxiTmpFG5+3pnrp/ObgzsNDKng7+UzReuky
         5mj4ZOKkWbKS10lPj7mMwgmhOqiuIbJik8Lh8w2Y0bCZLt6lJCL7VlTDXy9styb+Y20j
         FZT68+LdZzuefAXW7Qg197jVedukv94ffdVvh3scS9JSD121Qq4Jw/nakPKw8Im//Mr5
         kJ3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031945; x=1796636745;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        b=R58Etdmfxm2gjzhe3Nkw7xVZM5DxDJLfobKP7wksp7ZsITIeAVmsXi0QVd1FCgNzfC
         pUE+fCcu5kJOgEdfPuaFGZDq/nXV8/gLIBKDNbU+3iaVfbSJKN7lPNSKfhxEJ2GWAG78
         HcNLld8d+REl5N3mPmHsgOb1g9oLhOm5kTMgqWDDeDW+TMHNwFRkilyi+ABhNjLOWsAx
         A+KVODgcJRpVCAsOapGQ7zKrwiJjJplHO3WfZjMSKOsS5bFCWx8i6XF8I8qCVMvzEApw
         aYwWjiA38IM9k90lV7XgHNhFExrOB8BWxqr1jENgd9xx2zfU/ZxWUFnrHGomBR2fluCx
         BE7w==
X-Forwarded-Encrypted: i=1; AL+hErGwiVnjt6yAdPljjlWYG+Eta+wS42OMgXwkjgfq4Z4m7sL1j9GtdnTNqlRzKJ3DxjhHR8edosXSXGbL/TwQwg==@vger.kernel.org
X-Gm-Message-State: APuU4Z93oClLmBJ0L1keeYt5c2Rjuem2cza16+YT65czbBJ4648I+JTH
	VEMJTJKRXKNzEVEDgyRB8QY3oOdH5LcKnk7xI4aWyd/FuK6HKE3W7uNV+xP+FYm+f9cw5BVCiBt
	3k71RbiangfYB2O1ohqvjDlT6h4tD1UJ8D0DRAFjMEA==
X-Gm-Gg: AZFdTZcvd+ptAzrGvWia8d1LqE/UDRDOlmpqwsMtBFtTxVdP/gZ8Rli+0B6AFxwhIYz
	/JijgnrWQjGlAJXV4jFOb9ym2Sdl/MTB59hc7Y+LaC9M8Zbo/+kVBAdmGoYoqAum/vY4gGOaZJ+
	xjlRP61YZzTow3DwEO8Mcz4PRfTSA4yhV+kQ8CTY1uHWzIo9piSr2U1rDC1aXB7wfFGQ0uatNGV
	oL1G4cMv/C+nRzqSOg6yQvNz8/DV3r1q7+2EHpXmdGvDPiEF6p3gtqRhZq7pk9vdMhjBicXjJyW
	UTKa8LganRaLjTux5FI5AJKVkN2S8cPn8YSVbTgYjzgKeDCxIEhIoczNIe/HFKW+UFH85QFcJS8
	ai6bfteODrXC2bKNLzz1CzHwj61UhdhisM/1CpaT/40zjQc/QLoVKuIcCE57yp6V/PB9d9HCeno
	of04yGemCZAB3SeeFPFxavd/xAG/iZgBzPqw==
X-Received: by 2002:a05:6512:b9a:b0:5c3:3776:a345 with SMTP id
 2adb3069b0e04-5c33776a3efmr3376696e87.61.1796031945199; Mon, 30 Nov 2026
 01:45:45 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260827175850.89395-1-gvalkov@gmail.com> <20260827175850.89395-3-gvalkov@gmail.com>
 <87jyly1esi.fsf@BLaptop.bootlin.com>
In-Reply-To: <87jyly1esi.fsf@BLaptop.bootlin.com>
From: George Valkov <gvalkov@gmail.com>
Date: Mon, 30 Nov 2026 11:45:33 +0200
X-Gm-Features: Aa3M54oBedt9oFFS-05juKMo4B0-2-F5WYQJFHUVnPAP9rGEPU9WVQCdfUfVR78
Message-ID: <CADOrJmYw8J7kH+wAhK6P8_J432R2Usn0Tv+Xc73pwFOaXM=_xA@mail.gmail.com>
Subject: Re: [PATCH v9 3/3] ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom
To: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: briannorris@chromium.org, johannes@sipsolutions.net, andrew@lunn.ch, 
	krzk+dt@kernel.org, francesco@dolcini.it, johannes.berg@intel.com, 
	kees@kernel.org, miriam.rachel.korenblit@intel.com, rongqianfeng@vivo.com, 
	wenst@chromium.org, rafael.beims@toradex.com, avraham.stern@intel.com, 
	error27@gmail.com, s.kerkmann@pengutronix.de, sebastian.hesselbarth@gmail.com, 
	robh@kernel.org, conor+dt@kernel.org, Frank.Li@nxp.com, 
	chunfan.chen@gmail.com, arend.vanspriel@broadcom.com, 
	peddolla.reddy@oss.qualcomm.com, linux-arm-kernel@lists.infradead.org, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Gregory, and thank you for the update!
Is there anything else which I need to do or just wait
for the last patch to get accepted and backport to OpenWrt?

Georgi

On Fri, 27 Nov 2026 at 17:21, Gregory CLEMENT
<gregory.clement@bootlin.com> wrote:
>
> Hello Georgi,
>
> > WRT3200ACM and WRT32x routers always report a fixed US regulatory domai=
n
> > from the mwifiex ROM, which conflicts with the platform regulatory
> > configuration on units sold outside the US market. For example:
> > - phy0 mwlwifi 5 GHz, hard-coded region 98 EU mapped to FR
> > - phy1 mwlwifi 2.4 GHz, hard-coded region 98 EU mapped to FR
> > - phy2 mwifiex 2.4 and 5 GHz, hard-coded region US
> >
> > When the system boots, it detects a conflict between the user selected
> > region and the radios, e.g. BG FR US, and applies extreme restrictions,
> > preventing phy0 from starting on any DFS channel. phy2 works.
> >
> > Add node wifi@1 with a flag marvell,invalid-reg-hint-in-rom to the
> > WRT3200ACM device-tree, which signals mwifiex that its regulatory
> > hint from ROM conflicts with the platform and should be ignored, so the
> > platform regulatory domain can be used. This does not allow the user to
> > change the regulatory config of any radio. It only allows phy0 to start
> > and operate according to its certified configuration. All radios in
> > WRT3200ACM/WRT32x are locked to the hard-coded configuration for which
> > they are certified.
> >
> > On WRT3200ACM, the platform configuration is stored on the devinfo mtd3
> > partition, which is read-only: cert_region=3DEU modelNumber=3DWRT3200AC=
M-EU
> >
> > The Linux kernel sources do not have support for WRT32x. An equivalent
> > patch for these routers has to be sent to OpenWrt.
> >
> > [1] https://github.com/kaloz/mwlwifi/issues/173#issuecomment-307879699
> > [2] https://github.com/openwrt/openwrt/issues/9956
>
> the binding and the driver was merged, let's apply the dt now
>
> Applied on mvebu/dt
>
> Thanks,
>
> Gregory
>
> >
> > Signed-off-by: Georgi Valkov <gvalkov@gmail.com>
> > ---
> >  arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >
> > diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts b/a=
rch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > index 4ab45f294de2..2bf29981a031 100644
> > --- a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > +++ b/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > @@ -165,6 +165,15 @@ &sdhci {
> >       wp-inverted;
> >       bus-width =3D <8>;
> >       status =3D "okay";
> > +
> > +     #address-cells =3D <1>;
> > +     #size-cells =3D <0>;
> > +
> > +     wifi@1 {
> > +             compatible =3D "marvell,sd8897";
> > +             reg =3D <1>;
> > +             marvell,invalid-reg-hint-in-rom;
> > +     };
> >  };
> >
> >  &usb3_1_vbus {
> > --
> > 2.55.0
> >
>
> --
> Gr=C3=A9gory CLEMENT, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
