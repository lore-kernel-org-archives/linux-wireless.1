Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797825679;
	b=WsdGljDV94Y990G9nBfgKimphvC20b0WqjOJNgSGEjQXqpPTGagz5IydcqC06NOHrKJQ
	 GvAVPy0ypGP1ke027BQ+CRey7XaVXHNb+rqSKtPJ+Cud90i/b0RZdtSAcIJ09nkiRb2n7
	 /DVnLppjcpmUs22RDFE2z+syUcMUA+B5bqJt1iBKt6HyNvOZ5z6EfY8XpkJD8z/PyulQ8
	 3HCrxwliE1vN/fH55tnnSvRRrYoRWPQytWG8h13Y43hDSAPgrEMjPPqr4FghDw+cEisr1
	 PZXzyAF09PPyrmJtQI9/tFlT4EF3/tLKCIaDJOJFolw6lfy+cfoO/ALQ1lpuo2C8o7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
	b=1Bn49c/xi/AOoeVXTGLbEqXzG/zFHZNPznvDQ+wdpXowkEVX6u/a+EFTwQrWHY/PpeYO
	 K38QhBXDjSH6njdDBncSld7YCSQ80Z3strc4SeUxojtJ82JyhD9XNKxt7xSkz9yec/cCv
	 DsBBlphbdOjyhl5zhz85DOioMIxptgoYzAKUBLjRZ2mHeRo2T4x4YzoCTZQ2CdsCqbh5Y
	 TGuKUIgAYXARn1tkVaehOBnRPq4czjqlwVCCHYCBpZScBw9y11ThYs9KClzo+sIDFKfV/
	 cLKZ5DmLREzqOv/VLQUOXwUhWP/UR0qzFSfpASnJUcvR4VIjl213xIs2jdK8NeO7M+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2YeqcjD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188EF606A333
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 04:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 188EF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2YeqcjD
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ace304021eso39664501fa.2
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 20:01:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825677; cv=none;
        d=google.com; s=arc-20260327;
        b=DXLhI9aTGVZSFqLCxIPZkZCi3kxcbkhJKA4sjqe5kHewUJtmqOpi90DdznF/F1xOzW
         jgsSWYGZZ6q1XTgMTLoxRNku0/6S9+dNv4dkR1dhbhjZJJoEfuyt3JsOfmVF5ljue2+a
         wDTCF3BjdijFNym9MGfE4Ilu7nUzt0+N6Kma2RYaOvdBPoJ3BNYqs2I/ZQ5hieSig8vo
         UTwZfgpNhGs0XcDOdl7Sv51o0qesX8+NlfXknZ5mZS/vcPBPpxjjTmhv7YJQnArm4fPn
         Jnb+UuSQN8eiXssocZ/J2qoC71rA7K8o26Zieyv2PLW9bS5VtPXcna0jO8qqH5HKCFsn
         jLYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
        fh=PtIBQY5BtRfeGywlk0sNDIbDx9eCoIR6bb5SNXUV01c=;
        b=SK3rzcirrtM6Byz+Yjbydel0oGCA9TGv8aaiAo2uBe0A7iCq+PIYWmi9/6g2rN4Iwc
         7A1qLNGP75ktWWVLdep1W8Fi26N+3bZ0Fo3XEZGh7PF1BoiVuWL0lFg44Pj1HBkBDmKV
         USAOrNpqOeG4XZvSwjuBAHSG2ndTdm6G763LIiJznKAT4H2+Lod8sHh+Wjl/PhWVNx/+
         oP1MWB1pmnAGTVv0zAcDckKV6T2hjJI4lIEpr2IbAy2oVFGAkBG3AKNyMnoKQYP0Pg+h
         R/0QRNdZDmLaJicmBTx8f3tUjFX3hNPII10dL5OPMtFzqSWw4JMDkd6GlXXnNhkLjK5r
         TWww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797825677; x=1798430477; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
        b=E2YeqcjD4b++gxC3wrhXJTKVynwGaZd7HXEHCN5J0zF+HT/rR3y/oM1W5DeyVwc/qL
         YRi17WJc2Dw1MgCjSbuDrmwvmsj/JohkLHVMuAPEjhhpR2wSTkC2CumJMu8Z31BIgbTg
         B9AFB+rBg6Cvwi2LQzX6CyoBwf1HziK3PZHt7ZLIKe6yWSjmYMR86b1jOq/5qOXrSiad
         QZ4HpMI2Oo6XEzm3TbKeqUeTXySgmrwliQbSrh/kk2BjwGE1iiRu6svtP7pWZi2ZgFzr
         3eVBlfxNkpWNgsBrQCsV4lfC9bLNRxrlhtSxrErUy7EgRZ4FiEJ86WRRhGQZZTTnfsVP
         y3yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825677; x=1798430477;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
        b=Sxv4gZLre6SqgdEAdU5sVPv9h8NeM7DpU3mxltKngfdxS6OvAOMR5bmbrtBcciUrlx
         5WDKQex8jy82b6Hvp/vpJeAqwKWOLiwoVgPqmjVWrFyjcgA5Wm7YmDJj7oq67HPfUWd1
         4qc/484f3CphG/fc8LI6cvvfmcpR09gyn8keiwwTXyVc06HOMDFc/iRlB8WqfABOdrz/
         N3o4h6QXlWYvocez+2RW1GdBorDDumddZEBB05weTHfgP5H7qLUu6LyNwZIAKjVXlajn
         PUQXJ1qGf/+aL+X1wXfuNFKLJklWar9pGpREFsIe33q1xh3FyS4Gxbot1a0HiF7meC3p
         mQ6g==
X-Forwarded-Encrypted: i=1; AL+hErF8wsMXJ+edgnjt6GJenj1n/D2LyCuS6N0s8ps0lOtV9W0+in0DVman+ftyBvv7NBSvM0MmhmccIXUcLnZ6jQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWCB0aFQNxfcKVCUDRUkEN5ymoVWSorxWKSmb/ARNaDBUXm+qj
	J+ZTn25cXiOwfno6kEiySrY5KOg/oxT2oKZZMeDHLNfP0NrZFx6y9V2PMHNDz4zytk+PWVHTNFq
	hZ+8v7Sx5U4o/d3H1Md9dLLuGP3nGqv4=
X-Gm-Gg: AZFdTZeb5doUa2gMKnMHYuSrT7tHlhpPqI0VshVfaReUDjr37CHcvOUm9ExB9i6iiGh
	XgCFGxwz5fJXtSQ2u+WIKWNwA05zt7JP9jntaAjg5g7piThjK20+hycxDttF8nxeOfXHCf7qNIl
	1A2YC9RleHGHHccIN9IbMy1g/eUhr2jdnLIJqxf//n/JeUdbzT4GdAvVkIDPLyQ5LzdhPW5bykp
	To6HbIU/Xpk8f+dHmRjL8+6lSCuNmMxzz5ap9Qq3YgHpAxUydgiZ65Xve3v6N9n4k0a6eZGsdIB
	F4mBqXTkGzRcEcU3dL2ELu9pPHZeaZT1sNYTAPcOt5yezQ4uPDolN1AcfzQc6236qTPKB3wd/AZ
	cnmdhgxOGqvUe+TE5tJsNLeahnqwGF8dd8mr6UxRk7qLY9QmWZl1JPGorRg==
X-Received: by 2002:a2e:a5c2:0:b0:3b0:4264:9886 with SMTP id
 38308e7fff4ca-3be7271520emr11264061fa.6.1797825676923; Sun, 20 Dec 2026
 20:01:16 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208125930.2171-1-yogeshgaur.83@gmail.com> <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
Date: Mon, 21 Dec 2026 09:31:04 +0530
X-Gm-Features: Aa3M54ovji9xLDbHdIthMIR-KNLTGvEXP9ucgOOMlav9UhlFb5zH3D__4eO7vXo
Message-ID: <CAG6enPzWO06vZBPaExG+Vtuu=--+QHFZ8huBYu-2-E-oGyyR+Q@mail.gmail.com>
Subject: Re: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in wlc_phy_compute_dB()
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org, 
	brcm80211@lists.linux.dev, linux-kernel@vger.kernel.org, 
	brcm80211-dev-list.pdl@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Arend,

On Sat, Dec 19, 2026 at 1:20=E2=80=AFAM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Tue, 08 Dec 2026 18:29:30 +0530, Yogesh Gaur wrote:
> > Decrement msb first and read the second bit only when there is one. The
> > dB result is unchanged.
> >
> > Fixes: 5b435de0d786 ("net: wireless: add brcm80211 drivers")
> > Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175538
> > Assisted-by: LLM
> > Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>
> > ---
> >  .../net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c    | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
>
> The code change is correct. The Assisted-by tag is no longer part of the
> kernel submission process. It would still be appreciated if you identify =
the
> tool, briefly describe how it was used, and state how the fix was tested =
in a
> reply or cover letter; this does not need to be part of the commit messag=
e.
>
> This long-standing issue should target wireless-next rather than wireless=
.
>
> Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>
>

Thanks for the review and the Ack.

Tool: Claude Code (Opus 5.5 model). Tools used to analyze the UBSAN
report from the launchpad bug, locate the negative shift in
wlc_phy_compute_dB() and draft the fix and changelog. I reviewed the
change and the dB computation manually.

Testing: Build-tested only (W=3D1, no new warnings). Didn't have
brcmsmac board, so no runtime-tested. The change only reorders the msb
decrement and guards the second-bit read, thus the result is unchanged
except for the masb =3D=3D 1 case that triggered UBSAN.

Johannes, could you please take this via wireless-next. Thanks.

Regards
Yogesh Gaur

> Regards,
> Arend
