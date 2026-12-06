Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796546089;
	b=fvC1YD6UdUaI7rS3CsaQEGupU7GgX7nUYzNDiGlnXh+5LsgUbuG3Cf5vukK5GtREc7Cl
	 O/NZGCdhr/Mw9fLQOvTaXKrcZnARJeC4ySwCBctaODsL1BzNM5uTLxBEhcHao1yHMDQMn
	 M09vq6GuAPsWLu3E5W2Pxy8vMKqm0AH5TxL6kmB4XLVPsKFCkBUaU6TvEFJYsripIVCI4
	 c1C4JoFnVX+4flDTWLxk7wtTC5w8akFJOyz77hN2nZoMayygxHTjccRhtbf2sP+M0XGB7
	 LqRRHBIJ+KRDe7VR/5oXFh4GO+tfG0l6z4JXkFgmawVpPLnVS1NmjfauhwkvnCGv0zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y5f8iZFZLefiVSwxcRaJUygVKPFXUBjF6kcuNIzAJXQ=;
	b=c7dI5c1iwFK4anmmtnb6EmBQkvfi+bnWIEFQ+2ReBwvfcj30FMb2AuNsSuzgz3OqapJ7
	 h1mPfqLpk3a5yPV7oPBheLWv7v8gZ6qMt2iuSe6durY0fi6iAFFbPGxcJMP9qP0IUe35k
	 T7/UUmWtMFWgvxyC7AXfTr0a43BGOjx5+oifsIhwdM0aF+Fbe6x/sSAXd7rJhwpHAiiOh
	 ntRM+YgHxO/GrqUI2YdBi9D7MZAklkaLzz0eUNVeP0HnBd8ScFPmrk30buCNQRTk0wkG8
	 XlGwFSRFksJDjODrYt6fKpA/Y7kME4qK5sq47g+hpLUBzxWMJXJS3wflGNVF8IlIonQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmCAVr2d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4CB606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 08:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C4CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmCAVr2d
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-451a49abd8aso2343628fac.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 00:34:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796546088; cv=none;
        d=google.com; s=arc-20260327;
        b=IXVuVPCjlSF0E5KpoPrtxNqKQYenXo+4tWMy0e8qQ7FE4Rjcp6/g2BXbYBaJFCQJH1
         xUECPh8i6ziBFO068FDV7jqFSclZ6kgZFvP3YrrnRL/B4RAFs3+PkagIOT5xRYibU3/H
         0iAYvvHNgqOWWXqgYxkSBzaSieNlkMOhvr7X55clRQ4jQdgADuKKMf2531hq65wNspVT
         km0A772YlCCFZPudA9CbZ8LNmSwOsPORhmn5tXwWhDVGnAso60A3W20Y4HxFATXCFmsV
         vzTg53zqAJbCCI6qGgcfxnooDQpqofZF3kNQBEmQ94+0O6GyEHnT8e3YBHoHEOo00rmk
         oUbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y5f8iZFZLefiVSwxcRaJUygVKPFXUBjF6kcuNIzAJXQ=;
        fh=cUdtK+ygbummesfImhw1CVywf82QnUo1txlQEtJi794=;
        b=Qcrtw3WlFmkcKHyPHSkGVakCeQVlCIvKMKenqRi65+oVwYcQR/fCaAOobz32Zy1De8
         MMb5Et4pHeFQnY8hM3KgHUZVZNsY1zO5B3GU4rzs/ZCTMRuu7th4a62nnYEMJZlhupG9
         F/VJX/iGUY2uKg2q1d4Z10LDdIiaBl8peuzUfVkaNkYVmUgR/nkvyNAshKZ2EtPUQePx
         XcCTDMISJSSNkiVze+Gvo2NTZCtHxOh7Yk63fDteMqEdHQJuwVXSfd8KO+/iKiCwqhMG
         4ZbFPz7wdrvf5IyzxZsqAZKkRGZ814eKj5JoDIl/BejWgabMk7HIF8TmveVLVZX9Tws/
         VJxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796546088; x=1797150888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y5f8iZFZLefiVSwxcRaJUygVKPFXUBjF6kcuNIzAJXQ=;
        b=cmCAVr2d8uc75nF7PbfOk+SYuXPU+He5gcHpOYpu2JmKYROPkisODbPzoFdsPOiVYC
         o7MBedSY6TrhNp9kP5ZuPj0L+Wp7HCnpnOvTbRtyDO1cVaCAc0B3hpB6Dx8YqJcUU51l
         tdNNcIlrAFsm12R6mWDenva0guYMiSnGtMn07DUt/67VA0DjhvHGojzQ2u2mvDWihKQZ
         x5m3q34p+E5iVOIE61WaMHfxH8Wr09gsO1kahBdcdHat9vMR91HlkUKUgki3dPO+t6Rl
         rzM3s1RftrSziNWgeK/98bwJ3fnDPv58FW32Uxm3+RozZJISCIEYw1r7idJE6fj/SdTD
         s35g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546088; x=1797150888;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5f8iZFZLefiVSwxcRaJUygVKPFXUBjF6kcuNIzAJXQ=;
        b=Y9QVYnPzXwi71n9XcYyHFGL1TmeltC/XeVLzshSBJP1DUiOXXMgy+6tZwO9x196Ulb
         WmaCVbm8GKT5wmK8vRxiIVqebC7U89q4tiIRYMNMSLWwSuTovBk0jw5SiJ7C6EQRGzyg
         2ctzfKU6gmrthtcBLEsH3a8wdyBKVKQDcLe+RM2+Z3Va4DaFJ9sRRy7st5SaxkvZE6rV
         H/EhF5A0n+eNGhO1yfyEuZ+DH02FStG7QgtIhMVD90a6xyxLFeOif83R11Ckv3NrKiuR
         X9LVr2mKqc3mk9I9CbeoiGrpiGNizsRVuAE2JvahIKYkNX75GboIYgbAfT7zGiXGCpvl
         OFjw==
X-Forwarded-Encrypted: i=1; AL+hErELpYrrp2ewKzK6VWTL8+Soe77J1gaxyGzySTQmUevtwg2rCCsg5CdXxeCxmYlL/rGsoSWTsJgkx6DAr7To1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTiqXSV97oYywdh9ZouE3bOjpJNvu03nBKlRy9vwpUp52SBc5a
	avAAPqnTHC2PkiJAwEnN9Ti9CGs468xXiMJSESYKKGypRU5sF48WZnMKAAEoVw4b6jCjB34UpJc
	c3GpkRLAYcLHIiDrgGuQKZQNrue+1bKM=
X-Gm-Gg: AZFdTZc84kycnrgIglzSlSsDDpNj365htFN9PO1I5OfwFB+8CM6q6OXrRRskbQX6BMO
	glpw2VoBMX+f7CdsHCRWPJjqvc15/3h82l9eh3iuyvVt7maJ3kB64GQgr2DdfLOuRdgSew+QRjk
	EtGfyZX9UMRo5tfgSFmRt8FJNvuYr7UqyvgcUw0KWsTrQBCAuNbzvn9rAeWZMyT1biHhvXAuKIE
	/5wEagkL4g5OC/zJv64NjTff97E3ZWzvSwj0FHlh6kI7HyiDt3o6Jlg3+sB7zTPtMFS7Fo3Pioe
	ZxGrMDbwBpqJhdiR9ZTepCioB2JDGdXVTOzCLLcRhCYWHkmWfMhZSgTLLROchvxxS8oG6iwXDJE
	1dgfnqzjvaT3y6Oxq3reOJA+8kbJC6izo0hj2pXZMFdC/ltt9iZFn61lxzw==
X-Received: by 2002:a05:6871:3321:b0:494:a340:b2b5 with SMTP id
 586e51a60fabf-4e3d5e2beb5mr5707058fac.15.1796546088236; Sun, 06 Dec 2026
 00:34:48 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204020518.10166-1-lucid_duck@justthetip.ca>
 <20261204020518.10166-2-lucid_duck@justthetip.ca> <179639218196.50044.14470548991559937611.b4-review@b4>
 <20261204235906.40978-1-lucid_duck@justthetip.ca>
In-Reply-To: <20261204235906.40978-1-lucid_duck@justthetip.ca>
From: Zhi-Jun You <hujy652@gmail.com>
Date: Sun, 6 Dec 2026 16:34:38 +0800
X-Gm-Features: Aa3M54r84uwtJg_rhGemk-fqlDwZ4KcRX7PQi2SBZgjTUcoY4QWo0_lGj4dheL4
Message-ID: <CAHGaMk_Nb5-Yti0vXAHf9q-hVFWiOWfv=KMKg7pd1aT7z1Vp9A@mail.gmail.com>
Subject: Re: [PATCH wireless 1/2] wifi: mt76: mt7925: let the firmware handle
 TX block ack
To: Devin Wittmayer <lucid_duck@justthetip.ca>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Deren Wu <deren.wu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, JB Tsai <jb.tsai@mediatek.com>, 
	linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 7:59=E2=80=AFAM Devin Wittmayer <lucid_duck@justthet=
ip.ca> wrote:
>
> On Fri, 04 Dec 2026 21:49:41 +0800, Zhi-Jun You wrote:
> >> +    MCU_UNI_EVENT_BA_OFFLOAD =3D 0x2c,
> >
> > How did you figure this out?
>
> MediaTek's vendor driver defines it and its three reports:
>
> https://github.com/MotorolaMobilityLLC/vendor-mediatek-kernel_modules-con=
nectivity-wlan-core-gen4-mt79xx/blob/7f93dfc5b08f/include/nic_uni_cmd_event=
.h#L2194

I see. Thanks for sharing.

>
> Tracing then showed 20261126 sending it, and 20260813 and 20261016
> never.
>
> >> +            dev->fw_ba_offload =3D true;
> >
> > Doesn't look right to set this with every event.
> > Wouldn't this always be true with latest fw? Maybe set this somewhere
> > during init?
>
> With 20261126 it is, and the flag is never cleared, so setting it
> again changes nothing. I keyed it on the event because that is the
> firmware saying it runs block ack, with no version check.
>
> For init there is one candidate. On a Netgear A9000 the capability

Which one are you referring to?
mt792x_get_offload_capability or mt7925_mcu_get_nic_capability?

> reply differs in one byte between 20260813 and 20261126, the first of
> tag 0x48:
>
>         20260605   0
>         20260813   0
>         20261016   0
>         20261126   1
>
> Two loads of each gave the same reply. I can't find tag 0x48 named

That would be preferred if there is such tag.

Best to ask MediaTek people about it.

Zhi-Jun

> anywhere. If you or Felix prefer it at init, v2 can read the tag there
> and keep the event as a fallback.
>
> Devin
