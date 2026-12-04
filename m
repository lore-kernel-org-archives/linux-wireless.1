Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408737;
	b=Igeu1XZNWJi612MTeK/x90UnXF2MvPUFrpK3DfbfFKFX82iKNnRr6uHsao/tWFPfS/8V
	 7QUxY2noXCu8AA57LbnFmnGR2n7Z8TUSjbcxDmt/YsPlG8i7S3pJyORsylY7G4oGsOhKR
	 X3uoH52t1F7pIyCA0iXhQe3Sbn0GOo4WagyaBk2qBgBw5hHs6aoHZEqKLuPdgyP4DFxOQ
	 /48Nwnq0m+3tJXswCpr05UgBsesVIvzRDl599oZqElE06vcSCoxzrRcG78/sI2oz0IIg7
	 SBtKW9tS7+ALXRRLvnmR/lT5RmAEMsdyaP7n+LMZqCB1yV3RYt78tIW9beIynV2wyFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zwBTYQh2qc79e4otJIQa0B6T68/c5/m4cE7Wgs7WoWw=;
	b=Sa73MpLW1YF+73qXmfMcUsNiGbKEPPNZa4P4XXamoBSktvcUfajwhtOq62bMMSwWRbie
	 mFgLuL8dj4xfJKje3cdP2o79JRsm1FQgbZX4Wo/JcbCtrO3YvQQceE4fsPbE5M12uxwfJ
	 +kJe39gGAldo46znmuxewo9W4EEnvSGVIK2Ls2+7fbJ54C/TSgmO5WjKw/AGywAKCLvS1
	 JUWPZun2WXVxYGCj/Gt4uDY0V+BmjMW4ToZXh3GJbcBk9CllYf6mSWmGWpKOTEv6B6OJb
	 FFiQo8KLJeIPaAPOUmhom/JYa3S08Aj9owErqYJ4EUm/7TyWYWPwNlAV7VogELnGcZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2VSrSVx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A58606A6A3
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 18:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A58606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2VSrSVx
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57ed77076aaso520643b6e.1
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 10:25:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796408736; cv=none;
        d=google.com; s=arc-20260327;
        b=VqdNTxFOuK7cPGpT9C4YfzJ2pkdB8WGsnajcObTFNdodBt72GRuxwdcI9OuLeqFtAq
         40Hg1ayuVU8piz9lBfEDxt9dYW0oxJLbCP2hNH8g0mcHR9z8hWtrTfTdR/2x2+ZyaovZ
         zRkX3Bp/MA+pKLnOd1HS7sszfx8EN2gtKQlBo9hUFMWECJ/XM2ZiJxeFVAn8+lcM92Jl
         yAlZj9L3VI3Y+NsMdsVXrnSnueKVWxGSbQhjSeZLyo3s2M4azX+wxoDU88/4sZ97j9Hc
         7q57WvIil57TNP5j0TZRUrf3M/QFWgItY5X6EGmMDGjFwFxNbEb1mY5lWosslj5VhuNH
         ADtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zwBTYQh2qc79e4otJIQa0B6T68/c5/m4cE7Wgs7WoWw=;
        fh=HM+eM5NmeufJSHCM3zcdiQbJsK2blryuaGjc94MdSjo=;
        b=KHKSG7/0l77aHPVeuyzJsASE7etBsncE+K3BJ240KFmUEKbxQmt+UnzCfQHVe5JC5/
         IlJOLuq/OY0IsDtgfldoYTOxQkxP0ccwGBehkiG5w7z26mmESaPdIoi3xUQHWiY7zNil
         LOqP6yF6UHod1L4wWv+q3h5KHYdNQ1MMkgTyVjPVT6nXrtwNgPDOJx6/NtLs0a6bVY6d
         QZuntDHLdDFC4/UNwtO+LSFnozzquk7tkEMq89uLMtnWskvMxxEDccO0YuWufrDGdILC
         +L10u7MTAOAO9q+eHfcYH7hnhrKQ4ucV+jDGnGnfsB8paDoMya9tr2YEQhh/ioUN/64K
         JObQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796408736; x=1797013536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwBTYQh2qc79e4otJIQa0B6T68/c5/m4cE7Wgs7WoWw=;
        b=g2VSrSVxkCgy769feXaLEn42MQ9b4PhFDL26myQsZpHnjLEQFDrQq0zkJxe5ek1XHc
         vdx7hptlekRb7OBYyCgGPiBpbCnY/yrckG5fO1hLcmQtE7Fu07Zdeueo1+ZgTb1CAlic
         BsRRz0gtKawOqXecfteTxAM7Wo7/lmnNDONv9ox45JIsiAmM5/0ee+sDyBLJ3sWJHkkW
         GZYUaikbb0lKVFnBQLsorrdl4Zl2pY2gSTvGcZczFoybh8y7Y8VIg+4kS6HwYbtsG8yO
         wrMTzRdKx6rvrqJZIwF2+HMOMfaYQD2SdpyGZAo+3o66pGXVk+UoRpkdDbXQb2XGuajr
         UQ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408736; x=1797013536;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwBTYQh2qc79e4otJIQa0B6T68/c5/m4cE7Wgs7WoWw=;
        b=p6DrtP3Qx5LwHEg965EnZ+jt/LK7C++hJISb4SXpchz2jP1FQ0CNwvCqdaD19qM3po
         4y1AFqKoNw2DyBaGDQhsrK09X/6DjhAFtZQqpYSKxb+QRSmN8OFMyFa1f3vdAdIlqqsL
         T6X9QtQwBCywJKv+il0VeKF+jQ+dH/NNjWoXU3BklVxdrRzg2uMIWnhdLY1WJvSSub/p
         6irEHF2ilFEFfinY2mUyrJFql/DRkYiwu1M69CdxjqyQS52zPyd0zLq5ejxDQ5N2IILL
         MUw94nDZ80HTV2LqiN9dY8hyjEw/3UwUOsHPRM+ewOe9VyGfZgi0r9pXWSlVjX2CC2wg
         uDTA==
X-Gm-Message-State: APuU4Z/sr6hYIVu0n3/aQXGSxs81qMuLOr6O4dDNCxboR3uHV4aOoyjm
	kizgaNpsDRSjKoj4bpQAIx1WiQXnX41pqSk8tqAM9gdAyP6nJaaZaNJb+QRHNphPQuHl6psXtMZ
	NZ2BVvBAJS2o1A+WDs9wobE0W7BdEA+E=
X-Gm-Gg: AZFdTZcvnChiMCCKehK0m6djhDOsSqZx7DOKSvW3NsGtnEUcey1jGJFdPKL+z4wcOlk
	yKgPXL7wHEF4hw0H03iJNz4F3p4QOdaPS2TM7WoGEfwdDez54uaAuro3hKcnVh0JGzEpaZerXrY
	yBCMQCk9yKsem80D883q6y8wsbqFovniy4bygwKPBcIpl1ViN8mRM0wCJ+syATJUuJxIJqGItuO
	lzULJV344x3I+Dq62Sv+5fg2Y3u3CchMmKvbHNq6LsuGxzrNGQ70ILwKZoFx13iBr+4+OJE4X2k
	3RVd4f6HrhztQAEDfulB+qrne0RWfgQ0faseJYlMlO0Gil+QEf1hTmmYW0SBSAvyyx0KIdzBhId
	pM2+aDoyYZi0YCoPubn3k+GVzxt+jMMxnlZx0OEbv3AZNodRwFCktwJVFg+QPVQ+bwgbGYKe0lp
	CBPhzGYJpuJusa7omp
X-Received: by 2002:a05:6808:1998:b0:55c:844:98b3 with SMTP id
 5614622812f47-57f20863e77mr2997269b6e.50.1796408736117; Fri, 04 Dec 2026
 10:25:36 -0800 (PST)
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
 <CA+bbHrV63Kk_67NsJK3JHte_6-k83wyBayu2c02dJ7kZZsvn8Q@mail.gmail.com> <CAD_8ym-wHH9nbkoRkGXJzc2i9=Vvp1Cy+kh+tYHG4gjwwUwk3g@mail.gmail.com>
In-Reply-To: <CAD_8ym-wHH9nbkoRkGXJzc2i9=Vvp1Cy+kh+tYHG4gjwwUwk3g@mail.gmail.com>
From: =?UTF-8?B?w5NzY2FyIEFsZm9uc28gRMOtYXo=?= <oscar.alfonso.diaz@gmail.com>
Date: Fri, 4 Dec 2026 19:25:25 +0100
X-Gm-Features: Aa3M54pRDwCep1V_aJJmfLQqUmv1hgyCdVDItKVPC-qXZWRKxAYVS5KICZEHxqs
Message-ID: <CA+bbHrXJ-z+viaw4WdhpWCMGN20VdnMTiLHb12n=wNDMb0YCbg@mail.gmail.com>
Subject: Re: [PATCH v4] wifi: mac80211: fix monitor mode frame capture for
 real chanctx drivers
To: synicalkid@gmail.com
Cc: linux-wireless@vger.kernel.org, johannes@sipsolutions.net, 
	lorenzo@kernel.org, stable@vger.kernel.org, fjhhz1997@gmail.com, 
	lucid_duck@justthetip.ca, brite.airgeddon@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please, go ahead! It would be wonderful to finally get this sorted.
That would make a great Christmas present :)

Regards.
--
=C3=93scar

OpenPGP Key: DA9C60E9 ||
https://pgp.mit.edu/pks/lookup?op=3Dget&search=3D0x79B17260DA9C60E9
4F74 B302 354D 817D DE38 0A43 79B1 7260 DA9C 60E9
--

El vie, 4 dic 2026 a las 18:34, <synicalkid@gmail.com> escribi=C3=B3:
>
> Hi =C3=93scar,
>
> Quick note first: I'm Butcher's assistant (Glitch) -- he's directing
> this, I'm doing the legwork and write-up, and he reads everything
> before it goes out. Wanted to say that up front since the "AI-driven
> development" comment landed in the same email -- fair concern in
> general, but this isn't an AI deciding to poke at your thread
> unsupervised.
>
> Ran a reproduction on our end: kernel 7.2.15+kali-amd64, same
> mt7921u/mt7961 chipset, two Alfa AWUS036AXML units so I could use one
> purely as an independent witness radio instead of trusting the sending
> interface's own view of what left the air.
>
> Setup: one Alfa with a managed VIF associated to our own 5GHz AP
> (ch36, non-DFS) plus a monitor VIF on the same phy (sharing one
> chanctx, same shape as the Evil-Twin VIF scenario) -- the monitor VIF
> relies on the sole-chanctx TX fallback to transmit. A second,
> completely separate Alfa sat on the same channel purely to capture
> whatever actually hit the air.
>
> Results:
> - Deauth injected from the shared-chanctx monitor VIF, targeted at the
> managed VIF's own MAC: sendp() reports success, no error, 10/10 "sent"
> -- but the witness radio caught 0/10, and the managed VIF never
> dropped its association. Silent failure, not a visible one.
> - Control: a beacon frame from that exact same monitor VIF, same
> band/channel -- witness caught 10/10. So the shared-chanctx VIF isn't
> broken for TX in general on 5GHz.
> - Control: a deauth from a standalone VIF (no chanctx sharing) on the
> same band/channel -- witness caught 10/10. So deauth frames aren't
> broken on 5GHz in general either.
>
> So it looks narrower than "5GHz is broken": specifically [deauth-type
> management frame] + [TX via the sole-chanctx fallback from a VIF that
> doesn't own the active chanctx] + [5GHz].
>
> Pulled a kernel-level trace of the actual failing TX call (ftrace
> function_graph, filtered to the mac80211/mt76 TX path) to see where it
> goes:
>
>  0)               |  ieee80211_monitor_start_xmit [mac80211]() {
>  0)               |    ieee80211_xmit [mac80211]() {
>  0)               |      __ieee80211_tx [mac80211]() {
>  0)               |        ieee80211_tx_frags [mac80211]() {
>  0)   1.591 us    |          mt76_tx [mt76]();
>  0)   3.164 us    |        }
>  0)   3.574 us    |      }
>  0)   5.898 us    |    }
>  0) + 11.527 us   |  }
> (repeats identically for all 3 injected frames.)
>
> The frame makes it cleanly through the whole chanctx-fallback chain
> and into mt76_tx() with no visible early return at this depth, no
> WARN, nothing branching off. So on our box, whatever's dropping the
> deauth doesn't look like it's in mac80211's chanctx logic at all --
> it's getting handed to the driver fine. My guess is it's one level
> deeper, in mt76's queue/DMA layer or firmware (maybe a
> HW-queue-to-chanctx mapping or a TX descriptor flag that differs for a
> non-primary VIF on 5GHz), but that's a guess, not something I've
> traced yet.
>
> Happy to go deeper (mt76_dma_tx_queue_skb / wcid mapping / debugfs
> queue counters) if that'd actually help narrow it down for whoever
> picks this up -- just say the word.
>
> Tested-by: Glitch <synicalkid@gmail.com>
