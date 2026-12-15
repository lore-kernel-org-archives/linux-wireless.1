Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368874;
	b=5ROS1y+UzQh6RVuqvcEPAVdW7qpHHrBZ5lT8on+vk5NyEParBYXs+mv1T+ls8eghXBtM
	 T0Ljs/XO95qT51SKZgI7oNZJqf8AyAl4OSGKaJVvtCnOxE+Hkg4/IjGc7qiwV/JyWK12j
	 4sYNdMJLUzeKsIDnasA87n31iXtCxXdCbf+YtGnRLIj9RPlpOZmprDPPYlB3FOfxRDWJE
	 nJC8RKyhnkUnrZrDnkhFGYt/REZmdsg1ZMknEGutX6/RUEUjgzXMsqPztcqluEN23UVKT
	 bEqaTy9OOBXjOrDDtnIfYxiiXSE0Q9YvaUiBHxwzVvsCtq30jPMb25DbMKXBLhgIR8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dEryUQL/cYQQHilyrgO53MdTw5gFdPrlxb6WYr49DB0=;
	b=n6ytsf3sP6JWA8yTqYaXifTWkbiUKqvozCcvcaIG0F97HBtVNMKjpFKrZfbaRS3tUS6Y
	 D5EV5+kVo3Fr1RrI2DQZvUlLYz/RmAhwDwNDQCA1fK4rCHlEAuA94UoV4Fegmj51lA26q
	 wsEaGDoIg5n5QoJI9SBBmMM7u+JUf8TjHUjTD4kSV9v0AZKGPRPTA4COA6L+0cJZHuVzL
	 WmuuUZQ3YEA6Za0oxBjs1V6vxkqEu3p4yM1+JSgNqBxIj8uES/R1Y1RCuYcBauEODQDqK
	 PYLFHM+xR1tI/bT5JswC3bVMHz0aM3JE/F2jhSuaFmTKOzAZOv6bzookxtsTX154BoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHrLss+2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48281606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48281606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHrLss+2
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4af81963f35so728828b6e.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:07:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797368873; cv=none;
        d=google.com; s=arc-20260327;
        b=qrq1naq74O8yTbjpSsmWoqSC62Uympawvx92MQe7CWW/3la6lYakSpuZJyLnj1YMI1
         KoeTmZDMeT9dgxjVdjRmwLCkGg6A/gqB9B7qA1WeqUbT5hsSSKs8lPo3CH2fDbft6JsR
         zjVJzV9mLTAzMnet0JEsaAor2u1+0qW+Y9qBuc1izlhnN2FLxjQbrzojA/vxrz/9Y2c5
         4J9sR3dOdjC2TGnl6+zGPKnVT7vF0tyzdNUjgq37AriRcF/T87oqUmDsGtQKvvh7cjvT
         D0x2Pcplj0azuaZRqadefZjOSdb7nxAvQk8GWAgYxdgxIt6uLP8u4cKMYppczI5d4xAl
         PZFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dEryUQL/cYQQHilyrgO53MdTw5gFdPrlxb6WYr49DB0=;
        fh=RdHhCxnfUlaKsfXN4MRyB5ycrceuk+P7I1Hpn08DBFE=;
        b=k/H5C4OgmGAfKJ8ff8MAa7f+wFl9Pi6p8E1geZU0zXzngNNj2qQXnsHmfGWzinWpe1
         FeXvNSKC+lbefIQCgvaYeCljALH0pzd1VLYADi0FMFA0FIdJbnNfGb7YzBtsA0VWsAzZ
         wXUG67VHkfuu3NQiu0pMDQe25upl9BJ78nlbk7RNf9X+Bfzb4coTfizXZt+gWLWdmDP6
         ilk6tZmMSQ6QafW/cbr9aXLlhxth926Ue6L2rhqM9YfG5a/XCLh1+rjw5YszqhZN52kx
         r4aFMR6a+D352OMiA4jznI/1lEA2Pxi/UHS3Cee+W7mi2yKGJVM7aOH3mt1iXigyYUdi
         MQbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368873; x=1797973673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dEryUQL/cYQQHilyrgO53MdTw5gFdPrlxb6WYr49DB0=;
        b=nHrLss+2Mc/numsNPMNeYCMconkkFrzj7Fl68oz9u1toLQH4Q0aWchcaRNqtQIpnrl
         k4H79Ry3qgdI4vCLC2MVGkK+q1VK8Rcr3AI/ZUfyc7Nzk7KJ+Zs9xyVb93S7CDHVRHFo
         aNKea8apA+SaxTnSyY0J//IKSfztD4iTJmResJ2gmnMrtr/dTpba5WGEjGiFm2sP+2Ky
         2B5eDACHWYYqtmSsTTfNsgKjNchFAOvOJgxmNrWvWHbZ6TZTlCrNCptSLwPHMllg2ddo
         TzOTjlJ5zR6TjEtfSyEVKHZqekDyYfYJbVcROdjn8xNUPNhjvUjrWpsGCY8f8dw/p9dX
         8UQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368873; x=1797973673;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEryUQL/cYQQHilyrgO53MdTw5gFdPrlxb6WYr49DB0=;
        b=CO+/BKODxx2Rk55t38BoScD/x4hPZdr/tlsvXIv+aLao5Bj5GRtddI/EAtV/TEN4oE
         uLTDZ4GBqn5DrBAROWjjOR37wtezpu0bqE8qxDM8QH7xeioEAR9iO7UHIsl4pf0yaNL2
         slzwXk7PCs/YbPl8do3tJ+UfVChGWwIuwDQUZAzKMWToZamvGPJFDhcQ7nwyBF/q15DN
         /IbtkPiIa1NXGsD5WCf33hz+hzJ4fLmrW2Pl6oUfG27K1TGUHew3Dah6aTkKfdP7X+ft
         l6xQ7IlhN3t+BzaR/2BcUtu4vxT5EKqohg3rjQG1j2uGgjvYk43YDKHmwStvU11Du64l
         lCiA==
X-Forwarded-Encrypted: i=1; AL+hErFOc4h0UbFL+cREglnHtnuOYI35HrehAE1y9udxU6QgkdMNXT6+A/epgYe+l0uoZ/Z5NyHOypNJ+E1Hnz/AhQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGp9v7JeL0cm/UYvwa1818OQ1aKbzyiMl+TFrsknztYcbSt67TZ
	uVz5i0QJOApoElAa7kuXsE00ux8Js5CNYZjQm4zXR6T4BczzB+dWxWwOwBRo8roOLutZWG8KN8j
	R48k63PIbMsvOWM6elCPTqA5GcAu2KwQ=
X-Gm-Gg: AZFdTZcTxMvSyqoXNi6dn2rlVBAcUbNUifStnLTO/J2sUjQJqpj+ApqcSEBk0lmFNmy
	2SYPpTEs5L2XiJnLWE6dha4z6ecKt6To1vYk6pVjh/p4rmDFsQ9v3P2MypK9yjR9bv0q+togxSd
	0t9mRV60w+74CRRP9wdJY/s/Bbsf9siqdDrEEdjIS2E1E+ogSt6EKS4ESodEb4iqNQkAtx+v/46
	X77WfB8dfrUMRKm3lOPub0jHXtMNDXX+eeatxPlGZAcbap9y88B0y5Ztvr25LA8fyT/zrsl1y+G
	q445qWbDyZ3hodLHnHfmJ8gHcvu59tFSEBnShhPjJ6oA8r5+/A88TfJD4J8FpwijiN6zkxH62Fo
	qzCrPY8OWDtRTgPdQ0FYfzAWvepI3akOYF7iPXqpr/A0YsUXLL5R50mq7anRmF0/jOYrYIFf2VV
	qZTap1mt0Ul5LnEY6bnpyXajaEs+44JadBeulkKOo=
X-Received: by 2002:a05:6808:6781:b0:4f5:e12:b47c with SMTP id
 5614622812f47-581f1f42d5emr1024940b6e.48.1797368873246; Tue, 15 Dec 2026
 13:07:53 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD_8ym9gtjYJPPBRtm=birBj3CWipgY=k5=YwSqEMfaETkibYA@mail.gmail.com>
 <CA+bbHrV63Kk_67NsJK3JHte_6-k83wyBayu2c02dJ7kZZsvn8Q@mail.gmail.com>
 <CAD_8ym-wHH9nbkoRkGXJzc2i9=Vvp1Cy+kh+tYHG4gjwwUwk3g@mail.gmail.com> <20261209181516.18605-1-lucid_duck@justthetip.ca>
In-Reply-To: <20261209181516.18605-1-lucid_duck@justthetip.ca>
From: =?UTF-8?B?w5NzY2FyIEFsZm9uc28gRMOtYXo=?= <oscar.alfonso.diaz@gmail.com>
Date: Tue, 15 Dec 2026 22:07:41 +0100
X-Gm-Features: Aa3M54qEmFXejDEfko3t2CFZnnyo3JWG9mFx1oNc9F7vz2rdo6MEZOu-VMysZ7o
Message-ID: <CA+bbHrWBrG0_8=piP4By=BR5_U+awxqokTVrHDGb=AayQYqRiQ@mail.gmail.com>
Subject: Re: [PATCH v4] wifi: mac80211: fix monitor mode frame capture for
 real chanctx drivers
To: Devin Wittmayer <lucid_duck@justthetip.ca>
Cc: synicalkid@gmail.com, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Johannes Berg <johannes@sipsolutions.net>, 
	linux-wireless@vger.kernel.org, fjhhz1997@gmail.com, 
	brite.airgeddon@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Devin,

Thanks a lot for looking into this.

I'm not sure whether your request was specifically addressed to Glitch
or to both of us. However, since my original reproduction involves an
AP VIF rather than a managed VIF, I think it would also be worth
verifying whether these patches address my specific scenario.

Best regards,
--
=C3=93scar

OpenPGP Key: DA9C60E9 ||
https://pgp.mit.edu/pks/lookup?op=3Dget&search=3D0x79B17260DA9C60E9
4F74 B302 354D 817D DE38 0A43 79B1 7260 DA9C 60E9
--

El mi=C3=A9, 9 dic 2026 a las 19:15, Devin Wittmayer
(<lucid_duck@justthetip.ca>) escribi=C3=B3:
>
> On Fri, 4 Dec 2026 11:34:28 -0600, synicalkid@gmail.com wrote:
> > - Deauth injected from the shared-chanctx monitor VIF, targeted at the
> > managed VIF's own MAC: sendp() reports success, no error, 10/10 "sent"
> > -- but the witness radio caught 0/10, and the managed VIF never
> > dropped its association. Silent failure, not a visible one.
>
> This reproduces here on an AWUS036AXML with Felix's mt76 tree on
> 7.4-rc2. Either of two series I have with Felix fixes it on its own.
>
> Ten deauths at the station's own address, sent from a monitor on the
> same radio. First transmissions heard out of 10, lowest to highest
> across four witness radios:
>
>                           stock    [1]    [2]   [1]+[2]
>   5 GHz, USB 3.0            0       10     10     10
>   5 GHz, USB 2.0            0       10     10     10
>   2.4 GHz, USB 3.0        9-10       -      -    8-10
>   5 GHz broadcast probe   9-10      10     10     10
>
> Each one that went out was sent 15 times, since nothing acks a frame
> addressed to the station itself.
>
> Could you try either series on your setup? Thanks for testing this so
> carefully.
>
> [1] https://lore.kernel.org/linux-wireless/20261128194156.112602-1-lucid_=
duck@justthetip.ca/
>     (on top of Aaron's v2, in the same thread)
> [2] https://lore.kernel.org/linux-wireless/20261123152154.99634-1-lucid_d=
uck@justthetip.ca/
>
> Devin
