Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798377836;
	b=mSF1LYfgD4NAkakPKgh7comtb9eZhJ8uervrioFCxCgbZxswtzSuyhCLlzGsD6HB6mm6
	 eNg+IVhMCtahIMM5vAX7mfmd4EifV+ewL8wE84YDgJxipo7XA1l01VsrJcn+pkIJmYgJ5
	 V7X2KvSUif1CN6zlCtXa/M2VUMqgIlsPJf0aDnOg5GOJTCRSBOp3moMoXf41uH8gtu+db
	 8REM5aWE1Nb86/o+7EyZI4U4risGCZDUVtvYiS+P5IktWlG+PfmeVmuXAwkvap328fEL6
	 GjYXB/00yt9zVOGVPT9iI7p9zAjsZG8crTx77ziGNkdvmJRu5FqhvV8GWEf4l8jUhYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IwyiFv01rfQBII2IqdE001voDTPjJniMDqIyIx2Tx+c=;
	b=r6wFyK3U4DHkrrIkplHRN8hoVeBT2j4103Yo8g/f69mPpd5GIfz2c1kNPRqeXzP3KhO/
	 iOF1HhwdI6reAIoW6IcMZt9OIocLVMIMWMHnqaqLzjSYMhD3+uJrps5ZrkcEIK/wCPEFe
	 /nyu4u/LRkZ7lE4W6e9pPtidhBFni4aweiHOSjIa9VHXrTYn5tcaAWencSSv/n7qGBwWn
	 P1+QimyfGMrzQL59Eaa2NtE/AUON+lNk+gdi6lA0cbh+ul1Hd6f//7Abggm5w7JlBDkLF
	 yweY3r8D5LlxFE8wS8QOBHLDqNZEiUlihW5eXael6Yh5D3F3p4OoNiuOg49KEjVANHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGZK0q3E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D102606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 13:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D102606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGZK0q3E
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so5934416a12.0
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 05:23:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798377835; cv=none;
        d=google.com; s=arc-20260327;
        b=Xc7KvT186jy2XNXPS2iEk5R+sxvb9P2DMYqAbC4NEqeoF1aEMPmkhx4h/oCTiNfBkx
         QcWCJGgvA6rqhN7po3c8C3MoZXRyyZln1V3I+Z1JuIX6Nydt8jEJ8WatszMPFtRHfd0a
         ebpkVFKrOrswJUH90GOqd0enx/LndQn/H7dgumM2NqUJkrXSpHij9EYy5LspLeC5hgCV
         BAAvvrqbZMqrUabcuG84wZtEBbwErrbcED+m9b+NTFZRUObspgHtNZN2kmFr+XUGqxMK
         ltMl2Ko+GVFVlnvLictjDs+VsQJDUm1vXoRLThuqaA3oF14Qaov5DATzmV89A6uIsc+B
         dXfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IwyiFv01rfQBII2IqdE001voDTPjJniMDqIyIx2Tx+c=;
        fh=cSLEQ5T2ArsvaC3GmvSf51ywOubpzoHwiS+0MFFq7DQ=;
        b=IzODumUKy85JxckFlZkzIOha4bwmmUjKZU+E/sudkbuMjfnWEDBStfdU36zt89tDqu
         08QT1ba10Emwx6lw6uNkWCPScK9hUO0dJqA0gEBFWHX30SbRyCLmfPlZpKJAA3fvE4xy
         Uj163UPkgviw5TVojDUiG1mbEp+8MuAxnPuClSPrBHt57322uNz4isgQzFt0rUrLdmoV
         mr3FXK5lj6ZO/UGZ03xicEeDE8o0HdmcNPYbHkbd5FrsmHI8VvTYXkdlkWe/2ElBqymz
         xV2jDGKzmD+pqrvm86bNGs0vq9mA3BvR5mcraNcS+6xWHhMWzzoDrXsxyCJEMOQA+Ni7
         vUEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377835; x=1798982635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwyiFv01rfQBII2IqdE001voDTPjJniMDqIyIx2Tx+c=;
        b=YGZK0q3E0mF+47l1U/E1uC7lUUR1/K8HKUP6LP8IaICpEaDnwARr9t6+0xdb+ZAqj7
         RqplwmSgMWGlpwUJP6Psd442Snx/cziYcDegIcWnK8y0kwwtFKSWTfaviSMO0SEytJ/q
         DYm55zEOvkrNQFxdwZV9qJYO5KroWuK/CyZNJ2z7tYihheuft+qay1YQm3yX3Qq4+wTN
         4yvAJ0MdNVKK7NX20zGZ35SBAvpPLM0sGVHxVaDe4g3/IQW382kDmKiIoGb0rnhpqbut
         kQf8AD6cZDe42xRVseHZvQU2uViVgLcXLAqKb3TbNg1mHJcfF8qg5V6x3dNFWlFWlN+v
         Pspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377835; x=1798982635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwyiFv01rfQBII2IqdE001voDTPjJniMDqIyIx2Tx+c=;
        b=Gwf0pUrLTs679uTZIBoKHq4NgZxagHlk+gBMLTtXndOEFxy0HJ+MjXhRPVk5zGxKnJ
         tW/jc4diUDMBZJPUbqk3AHf7wKnjlu1XT5G3EWz4iooqMylJkSyPPHiJsnniUkml2kFg
         zs/SOW6G7XCXht6/MadCaOLSHyh9p/rdpHIhY+swXY4mFnZL5s5x5SfuoLlYrhTimfXs
         Gkf+CckCTiEaI2UFhAx2/yLVkMncF4qY9aXchHv9gh0dKVxlADr4wKVM4Q2aCzvF7Ps+
         3Pk7ueBOJ3v5cZGvC4WVUkeJu/fbIDF0PrgjIWJyWV06HEmJ8pFx6yIIIyVm87uXa+Po
         O8hg==
X-Forwarded-Encrypted: i=1; AL+hErEkAWadhe20DHSDLiQMLAly/cU6CFU4qKqAIu0lV8/ZyUGIbtMD3qSnxmaxxcV0+BRF2pNFhVWE88xpDMTiaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwIb/V+KnD4FCtdOv+eECm0fzm8rUYuVMQ++1H0S/tYc5JNpny
	DdwGpz7yBFozS7DT4h/UTId8Eu1wj3A8DB3DuD863WgwpYokAE7KgHe31VgY00xzeT44puUNTQd
	1EQTa/kQ3FJOJhAaQx3d6oSPjotieUFWYpVIo
X-Gm-Gg: AZFdTZfPYoeM6AIUsEHM7jv7+36HyN1g9Pawe4ZRzmryXMWvuX6N87WOKyn//U6NyIa
	MWfaUWkpba1X0jiGgKiUDznOV+Dy0PlxZaeEOqRdpkMqSw+YIUq7ccKHaFN0wtIjQSbntGHiCEe
	HcVB+3sKgp3e4xmExJYsEIn/2w9ns/yrAIYubp4LpkvigmR2SNkJBLD7tXQBy+WBhvVPOreFa/K
	AlZTh4S6zLrz/GqCJa4wJDKByEENJQC8He22gOA9auT99JSe0TobcwP/xuc3HsfD4eOZSIRDMbO
	cM1feTLlJKLElux4h9Iy7fdVndXQ1w/JTbeX+MJr6FCIKrqz0/LdZfOgOUYCklWTzc+O9LL5Ln+
	Wlk3Mh+zkwrvhDeDdpAUIM+gVXGi+er0STMWZSQ0x+Z/QhvAiq2wIJ59yjd8+QRftNECg7+Rv0o
	aKO7pc6y3L6NJqeFyCpVaGU539ggK9RJZkCq16ng==
X-Received: by 2002:a05:6402:5d1:b0:6c8:6d97:e61a with SMTP id
 4fb4d7f45d1cf-6d2ff5e55ebmr8346197a12.8.1798377834393; Sun, 27 Dec 2026
 05:23:54 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALmxZEMKtR-A467EU2dzYODt7hkij4Sd2t0Z8En=LsJZFsoedQ@mail.gmail.com>
 <dd1a9dde-7af9-43db-ba1d-c87a981a2fb9@oss.qualcomm.com>
In-Reply-To: <dd1a9dde-7af9-43db-ba1d-c87a981a2fb9@oss.qualcomm.com>
From: Tom Janssens <herrwaldo@gmail.com>
Date: Sun, 27 Dec 2026 14:23:43 +0100
X-Gm-Features: Aa3M54rgX5WnDT-UssrDskuOxS2QnSv_L42fplm4c_taDob7JFZFhPC_mVPt3aY
Message-ID: <CAAsBusPes+No-xcjXW-7N+zQkhrLJc5AUHtix6ya7Rp=i9eaVQ@mail.gmail.com>
Subject: Re: ath10k: QCA6174 hw3.2 DMAR write fault on RX of 802.11k Beacon
 Request (fw WLAN.RM.4.4.1-00309)
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: =?UTF-8?Q?=C5=81ukasz_Budzynowski?= <lbudzynowski@gmail.com>, 
	ath10k@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kang, =C5=81ukasz, all,

Thanks for the replies. Your mails and Linus' hw_restart_disconnect
patch got me testing this again. Short version:

 1. My first mail was wrong: the fault is not on RX of the Beacon
    Request. It is Kang's TX case.
 2. The fault is not harmless. The firmware writes its own PN into
    protected management frames built by the host. The IOMMU blocks
    that write, the frame goes out with mac80211's (much lower) PN,
    and the AP drops it as a replay. Kang's DMA_BIDIRECTIONAL change
    should fix both.
 3. After a firmware restart, the firmware numbers protected
    management frames from PN 1 again, so the AP drops them all until
    a reconnect. That supports the disconnect approach.
 4. The firmware crashes themselves are a separate problem.

Setup: Dell XPS 13 9380, Killer 1435 =3D QCA6174 hw3.2 (168c:003e,
subsystem 1a56:143a, soldered), Ubuntu 26.04, kernel 7.0.0-48-generic,
IOMMU on (Intel VT-d, DMA-FQ), firmware WLAN.RM.4.4.1-00309. AP:
OpenWrt 25.12 (mt76, hostapd 2025.08), PMF (sae-mixed), and the DAWN
steering daemon, which makes hostapd send 802.11k Beacon Requests.


1) Correction to my first mail

In September each Beacon Request (every 20 s) seemed to cause a
fault. On the current kernel that pattern is gone. The requests
arrive and decrypt fine, but DAWN asks for a 0 TU measurement, which
wpa_supplicant silently ignores ("Beacon request: Duration is 0"), so
the laptop sends nothing back, and there is no fault. The old logs
are gone, so I can't recheck September.


2) The fault: host-built protected frames lose their PN

Two ways to trigger it, both seen in ath10k traces:

 - A protected Deauthentication on reconnect (FC c0 40, 42 bytes):
   the DMAR fault follows 1.6 ms later.
 - With DAWN in table mode, wpa_supplicant answers every Beacon
   Request with a Radio Measurement Report, and every report TX gives
   one fault:

     DMAR: [DMA Write NO_PASID] Request device [02:00.0] fault addr
     0xfed0b000 [fault reason 0x05] PTE Write access is not set

   That is 60 faults/hour, steady. None of these reports reached
   hostapd (1278 requests, 0 reports in ~20 hours).

To see what the firmware writes, I mapped protected management TX
frames DMA_BIDIRECTIONAL (test patch, same direction as Kang's fix)
and compared each frame with a copy after TX completion. The firmware
replaces the PN in the CCMP header with its own counter; nothing else
changes:

     len 419: PN 1 -> 968
     len 421: PN 2 -> 1045
     len 419: PN 3 -> 2240
     len 42 (deauth): PN 36 -> 43889

With that mapping there were no faults, and the AP accepted every
report. On the stock DMA_TO_DEVICE mapping the write is blocked, the
frame keeps mac80211's PN, and the AP drops it as a replay. Starting
mac80211's PN at 2^40 (another test patch) also got the reports
through.

So with the IOMMU on, host-built protected management frames from
this card are lost: shown for the reports; SA Query and BSS
Transition responses take the same path (not tested). This matches
the 1-3 changed bytes in =C5=81ukasz's bounce-page logs.

Kang, I'll test your patch when it's posted and send a Tested-by.


3) After a firmware restart

After each restart the link stays up but upload drops to ~20 Mbit/s,
and EF-marked traffic (sometimes AF21 too) is lost, until the next
reconnect. On a fresh connection EF works fine, so this is part of
the post-restart state.

With the test patch I can see why a reconnect is needed: after a
restart the firmware numbers protected management frames from PN 1
again, even when the driver reinstalls the key with a higher key_tsc.
DELBAs I sent from the driver right after recovery went out with PN
1..8 and were dropped by the AP as replays. So cleaning up from the
driver can't work; a disconnect is needed, which is what
hw_restart_disconnect does.


4) The firmware crashes (separate problem)

About 5 restarts a day ("firmware crashed!" or "wmi command 90113
timeout, restarting hardware"). What I know so far:

 - Not the DMAR fault: only 21 of 283 crashes came within 2 s of one.
 - Not the firmware version: 00157 (what Ubuntu 22.04 shipped) gave
   the same rate over 35 hours (5.4/day vs ~5.2/day on 00309).
 - They happen when the link is quiet: 70 of 71 restarts in a week
   followed 10 minutes with under 20 MB of traffic. Power save and
   ASPM L1.1/L1.2 are on; I'll test with each off.
 - Traces of three restarts: the chip stops all output at once (WMI
   events, RX, TX completions), with no WMI command or management
   frame from the host in the 3 s before. The 90113 timeout is just
   NetworkManager's stats poll (every 6 s) noticing the hang.
 - The rate jumped on 2026-11-12, the first day on kernel 7.0.0-43
   (crashes per boot: -34..-42 0-8, -43 16-26, -48 0-25), but the
   AP's DAWN package was updated the same night, so I can't pin it
   on the kernel yet.

I have traces, kernel/AP/wpa_supplicant logs and the test patches for
all of this, and can share them (anonymised) if useful.

Regards,
Tom

On Mon, Dec 21, 2026 at 12:45=E2=80=AFPM Kang Yang <kang.yang@oss.qualcomm.=
com> wrote:
>
>
>
> On 12/20/2026 11:09 PM, =C5=81ukasz Budzynowski wrote:
> > Thank you for documenting this issue.
> >
> > We investigated similar Intel IOMMU DMA write faults affecting the
> > QCA6174 hw3.2 on Ubuntu 26.10, kernel 7.3.0-15 (firmware
> > WLAN.RM.4.4.1-00309-).
> >
> > Our experiments identified a correlation between these faults and
> > protected outgoing HTT management frame transmission. We developed an
> > experimental workaround using isolated, bidirectionally mapped DMA
> > buffers.
> >
> > Repeated reconnection tests and subsequent operation (over three hours
> > of current-boot filtered logs on the same laptop) showed no matching
> > DMAR faults, while WPA3, PMF and IOMMU protection remained enabled.
> > One peer-stats timeout was recorded at startup.
> >
> > We have published the patch, diagnostic experiments, reproducible
> > build instructions, performance measurements and rollback procedures:
> > https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/tree/999e9d08381=
9976c85dde390cfae199e08db1a88
> >
> > Detailed evidence:
> > https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/blob/999e9d08381=
9976c85dde390cfae199e08db1a88/evidence/followup-review.md
> >
> > Independent CI confirmed successful compilation and on-disk rollback
> > in a container, not hardware. This is a local experimental workaround,
> > not a proposed production fix. We have not established that the
> > trigger or underlying cause is identical to either earlier report, nor
> > that DMA quiescence is guaranteed during reset failure.
> >
> > This follow-up relates to both reports:
> > - James Prestwood, "DMA write/fault when 802.11w is enabled" (23 May
> > 2025): https://www.mail-archive.com/ath10k@lists.infradead.org/msg17088=
.html
> > - Tom Janssens, "ath10k: QCA6174 hw3.2 DMAR write fault on RX of
> > 802.11k Beacon Request (fw WLAN.RM.4.4.1-00309)" (22 September 2026):
> > https://lore-kernel.gnuweeb.org/linux-wireless/CAAsBusP02gPx6=3Di6rYqGr=
71xkUuCzpkG9ujE=3DDfuG2Y9qmPfXQ@mail.gmail.com/
> >
> > Further hardware validation and maintainer feedback would be greatly
> > appreciated.
> >
>
>
> Hi =C5=81ukasz,
>
> Thanks for the reproduction and evidence =E2=80=94 useful independent cor=
roboration.
>
> I'm sending a fix to the ath10k list with a different approach: map the
> skb DMA_BIDIRECTIONAL in the PMF-protected mgmt TX paths, instead of a
> bounce page. It fixes the IOMMU permission directly, covers all three TX
> paths, and has no per-frame alloc/memcpy. Verified on QCA6174 hw3.2 +
> AMD-Vi: 5/5 faults without the fix, 0/5 with it.
>
> Janssens' RX Beacon Request case isn't covered =E2=80=94 RX is already
> FROM_DEVICE (writable), likely a different root cause(Don't have the
> log, just a simple analysis).
>
>
> > Best regards,
> > =C5=81ukasz Budzynowski & Athena (AI-assisted research)
>
