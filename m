Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798378358;
	b=FRWTuSLHkZc/IMnbJPhX3WMYdukG1YFQdSM9fk+VE1z2hEU490Rw7v+oeC2hrXZsW8Vm
	 AyYMJKO0KLWNwI2Qpnay0xAqPK0FRivbRS/nEEx3vDnRu07QfWdSVzF7fFjFOWiMrbw5o
	 wuGrlktrwmcVGzGOqCoDjHnDGHWYPcLwlLuDRL4GYhliiuG/ZlCNEMMm+DSzDKeLMsiS7
	 JKUQf/MJb7ji4HooJ47Tqij9iFFs8zWLu7I1PjVtEZEytSKHJLm4pooagtIegb+dIeXCj
	 KzE3chafhtGolSPctEce/8KfIfxva7AI1c0oE0+CU9X9a9gXFDHwOu+/SGnlYl3aatA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KNC1Pp9Gn7n8diH2EPWG7Aui5ObCKQPn6OZtWJ1CpEI=;
	b=jc+KZ/j3EUAknRr/3r9FYw5BH4KS6jkwsNb/5dRpfLozBgfeOrone+PSuiOFrnnW5whR
	 kFLORXO73rRUe5CIpoS0jpE+itvVfPUG7Bf7uSesVJRAr2C0WHhfbmOFhiUId/BqYGdwv
	 7Gh9F8KsbdtcA+GpIrF4zs7MxQGypO529e6sD1VyhWLp3voBvnJ1zAU8SCTK0y/MQJz4v
	 NJI3p04ZtwrvQlFPl0pGMnM99yppt25CupFAlBpdyKpAxRrpzUKYKsVtrila7WCEW6ZKz
	 ngKtDBI+F5RrLBRjT+Ybvvu2tY70uNZdO70R08uLkVLopTAjw453IgnSmVrc3QyeEeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpa05oNw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60174606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 13:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60174606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpa05oNw
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92683777baeso1938096d6.2
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 05:32:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798378357; cv=none;
        d=google.com; s=arc-20260327;
        b=i1MnHqczYmld49MNH1m5VxGEbZ/Sm2gPJLecuoRP95vvtSmczl+73AGwnwlLoaZxZ/
         PlObGO7S2YPCujcMWILCGfHyq8E7cM6hjpyxV/NAYQ5b/fibkbG0uC3/gWeUR94EdhqI
         OIo/zX8gqEg9dOozG67CpL55m1uoNhMpoxh4M5wXyypO+dTIEIWcAvWqbyGtt3C5CP+B
         qmu4bTjPataEdtqbx66Cz8g/d06sn+uLTvt9+JD5pXRHgbKEr4WkB9er9BNCZlqJJ1d/
         wS7ha82sx53L/OhltJkqLF8buun9vDs6twvUfdN6hcslq/cFbyj4KESgDsOaWmQ3r+WE
         DDiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=KNC1Pp9Gn7n8diH2EPWG7Aui5ObCKQPn6OZtWJ1CpEI=;
        fh=PWMRKBDCcbAxDzBVoCiZJgCdwyYZxum/k3sprMngNFs=;
        b=UxL7wejT7MJZe2MRrmrjlQGykOFMWM0IPLHDr5pdvLYUpvrbn2YzonPIoniPwCcrWL
         bPh6ueNeMqqmRn9j/qqonhQV+T2byxu/lwHJMze5/ZCdQvnMNPYgrSUfq1WjnE18wQUr
         IdDD+0H89K7JBHrVmqmbmsJDHANztql27cMbOI9dOREb8233E+BiF1mTY44HNDdsWxYO
         Wo351iY4T7istrJS6sEhwbP+rWxB8sY19ogbghX/f0EhaJb7q/70v//PVHDwLGXBvQUR
         QXWQf4wh8JZHMt3e6/JMtbU9nCrdmKX5wG9tva7UQgGrt2HG3lulPy/RsyrdtlgCg2m7
         JOhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798378357; x=1798983157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KNC1Pp9Gn7n8diH2EPWG7Aui5ObCKQPn6OZtWJ1CpEI=;
        b=rpa05oNw2xHaMGx1dWStk1QZhEhtrh0fe+VC1O0kH/ZuS3CvPFGWZt5VF0eL2PTm8K
         8OQdU0zPsJYY8QSIaW9llTOFVzgmy+sAnEbaawi4f9uP/ITPLriqre/VPE82uBviYXuA
         Orvb9A8k2uglf1Mo8IYngRaB7n6ruhHP3KH8kyxFaAF+7HVamc+TRZCMTVHpsuEHSdFb
         sbYFTpXr0wV/PaJhMNbLAvocAcwjbSUm7MNj9uGYIYLseYi+VCVKsVap7bxrhttGtDNs
         tXMpaU9GvwJz/+bwYsummaUAqqrV19EeacNwaPRwwpr7XvbluAyN/4JFW40GJf4xUkE5
         n9Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798378357; x=1798983157;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNC1Pp9Gn7n8diH2EPWG7Aui5ObCKQPn6OZtWJ1CpEI=;
        b=WZ1U/5WuNwybv9uHAYPDoSiA7pSkhNcp55y6c0dyDWPsf6b/srn/SYyfqmu4ppJKBq
         ph93KP4DdUVD5bpmCm7PvYTgekKtysVerZ90z4RyHywqp86cMSq7t1ZnziPtLuWkUdUq
         77XC2LO+FYNMcU/vpAj0dbyoFb4sJJQAxldzhvfw7UANFlRYTGzl5as/ErAZL3mdEjH7
         vN/EEKdRZo3JrlzAOP05hhVQrtu1Gmjm9VaSMZ4RcOgfgTBGdnT3aTbUn5ye0+O18tvj
         bkC7bNPu66SJ9dkYtETobZ8zeMkS4b4Nc8vL+CNcjQGwh1O6FwfDIyRCY7anJNgael+o
         V5Vw==
X-Forwarded-Encrypted: i=1; AL+hErHguDVCQrHMA759wyeb7QdL55wgoKFIenozsvgfGuGIR1WlDnAicCqrMaGj4fzEzXNywkDi7ANfMmUWg3y19A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxmE78P4v86CG8t+fnMNtDnObZ5U/4b4AGVC0YBkMl51z5YDz1
	n3Ti6vP6xf7g/ehzBDO+c/YzHBrDRmeyUehjHwDThwOCx5DYVk23QREHEORBeWRydgrySKiKViy
	TPAUFxw+wJMaxTGsvDXJF+NL2/oyYtGI=
X-Gm-Gg: AZFdTZd5iN3Evol++xeq0+Qw2+zAZDn+h5ZmMNWHLqpztWoq3USRv2wj06wDJz8G5m4
	3DBNI63wLgu/RpEmenWawkkT63NwX0IDwTHbai76w7YyRwI8TnOATJMtvOBL5aV1UYrqy9iYgNC
	6R17xSb2tXqLNvhNJdyXG+cl499GPKl8qFyjPAOhx2VoJ4edpsgxGhFx1pZreUFy6m1b8cd8hdl
	PEtB9gX9fUXCdPlID2bM3ojmIFFV9ST5uWSHrotBhrckAcfuXp+/FDgliIqkR9IEyO29lKcYzTC
	USmCddN2CRhKBFuQMm8sPVRF8CWdJIqAaxCR6i10/yAJsUm+mE3edpt3cAl/jx25SdwaYfAbYmu
	CvaVZvckmvTdQG7EvXBiM1rF+Wwiu3riqecxgZdSOJwgbQ7Kfh1RoBY7ixA==
X-Received: by 2002:a05:6214:3d9f:b0:924:5242:2b58 with SMTP id
 6a1803df08f44-9249fd4f1e2mr307793776d6.58.1798378357013; Sun, 27 Dec 2026
 05:32:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 27 Dec 2026 08:32:36 -0500
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAAsBusPes+No-xcjXW-7N+zQkhrLJc5AUHtix6ya7Rp=i9eaVQ@mail.gmail.com>
References: <CALmxZEMKtR-A467EU2dzYODt7hkij4Sd2t0Z8En=LsJZFsoedQ@mail.gmail.com>
 <dd1a9dde-7af9-43db-ba1d-c87a981a2fb9@oss.qualcomm.com> <CAAsBusPes+No-xcjXW-7N+zQkhrLJc5AUHtix6ya7Rp=i9eaVQ@mail.gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Budzynowski?= <lbudzynowski@gmail.com>
Date: Sun, 27 Dec 2026 08:32:36 -0500
X-Gm-Features: Aa3M54qlPPH0zouCmJRFaeQXrGwD1utLxOtYAEszboKNyT2v4vE_NsLoOgVdoCw
Message-ID: <CALmxZEMRLXMzpUgAYJXvCwCVUiLnkQTfQZtCSYuKk8nWDjQqug@mail.gmail.com>
Subject: Re: ath10k: QCA6174 hw3.2 DMAR write fault on RX of 802.11k Beacon
 Request (fw WLAN.RM.4.4.1-00309)
To: herrwaldo@gmail.com
Cc: kang.yang@oss.qualcomm.com, ath10k@lists.infradead.org, 
	linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tom,

Thank you for the detailed follow-up and for revisiting the original
RX diagnosis.

Your TX completion traces are particularly helpful: the firmware
rewriting the CCMP packet number explains the small changes we
observed in our bounce-page experiments. The independent reproduction
on your Intel IOMMU system, together with Kang's AMD-Vi results,
strengthens the case for the DMA_BIDIRECTIONAL fix.

The post-restart PN reset is also a useful finding. It provides
concrete evidence in support of hw_restart_disconnect, while the
firmware crashes remain a separate issue.

We look forward to seeing Kang's patch on the list and the results of
your hardware validation.

Best regards,
=C5=81ukasz Budzynowski & Athena (AI-assisted research)

On Sun, 27 Dec 2026 14:23:43 +0100, Tom Janssens <herrwaldo@gmail.com> wrot=
e:
> Hi Kang, =C5=81ukasz, all,
>
> Thanks for the replies. Your mails and Linus' hw_restart_disconnect
> patch got me testing this again. Short version:
>
>  1. My first mail was wrong: the fault is not on RX of the Beacon
>     Request. It is Kang's TX case.
>  2. The fault is not harmless. The firmware writes its own PN into
>     protected management frames built by the host. The IOMMU blocks
>     that write, the frame goes out with mac80211's (much lower) PN,
>     and the AP drops it as a replay. Kang's DMA_BIDIRECTIONAL change
>     should fix both.
>  3. After a firmware restart, the firmware numbers protected
>     management frames from PN 1 again, so the AP drops them all until
>     a reconnect. That supports the disconnect approach.
>  4. The firmware crashes themselves are a separate problem.
>
> Setup: Dell XPS 13 9380, Killer 1435 =3D QCA6174 hw3.2 (168c:003e,
> subsystem 1a56:143a, soldered), Ubuntu 26.04, kernel 7.0.0-48-generic,
> IOMMU on (Intel VT-d, DMA-FQ), firmware WLAN.RM.4.4.1-00309. AP:
> OpenWrt 25.12 (mt76, hostapd 2025.08), PMF (sae-mixed), and the DAWN
> steering daemon, which makes hostapd send 802.11k Beacon Requests.
>
>
> 1) Correction to my first mail
>
> In September each Beacon Request (every 20 s) seemed to cause a
> fault. On the current kernel that pattern is gone. The requests
> arrive and decrypt fine, but DAWN asks for a 0 TU measurement, which
> wpa_supplicant silently ignores ("Beacon request: Duration is 0"), so
> the laptop sends nothing back, and there is no fault. The old logs
> are gone, so I can't recheck September.
>
>
> 2) The fault: host-built protected frames lose their PN
>
> Two ways to trigger it, both seen in ath10k traces:
>
>  - A protected Deauthentication on reconnect (FC c0 40, 42 bytes):
>    the DMAR fault follows 1.6 ms later.
>  - With DAWN in table mode, wpa_supplicant answers every Beacon
>    Request with a Radio Measurement Report, and every report TX gives
>    one fault:
>
>      DMAR: [DMA Write NO_PASID] Request device [02:00.0] fault addr
>      0xfed0b000 [fault reason 0x05] PTE Write access is not set
>
>    That is 60 faults/hour, steady. None of these reports reached
>    hostapd (1278 requests, 0 reports in ~20 hours).
>
> To see what the firmware writes, I mapped protected management TX
> frames DMA_BIDIRECTIONAL (test patch, same direction as Kang's fix)
> and compared each frame with a copy after TX completion. The firmware
> replaces the PN in the CCMP header with its own counter; nothing else
> changes:
>
>      len 419: PN 1 -> 968
>      len 421: PN 2 -> 1045
>      len 419: PN 3 -> 2240
>      len 42 (deauth): PN 36 -> 43889
>
> With that mapping there were no faults, and the AP accepted every
> report. On the stock DMA_TO_DEVICE mapping the write is blocked, the
> frame keeps mac80211's PN, and the AP drops it as a replay. Starting
> mac80211's PN at 2^40 (another test patch) also got the reports
> through.
>
> So with the IOMMU on, host-built protected management frames from
> this card are lost: shown for the reports; SA Query and BSS
> Transition responses take the same path (not tested). This matches
> the 1-3 changed bytes in =C5=81ukasz's bounce-page logs.
>
> Kang, I'll test your patch when it's posted and send a Tested-by.
>
>
> 3) After a firmware restart
>
> After each restart the link stays up but upload drops to ~20 Mbit/s,
> and EF-marked traffic (sometimes AF21 too) is lost, until the next
> reconnect. On a fresh connection EF works fine, so this is part of
> the post-restart state.
>
> With the test patch I can see why a reconnect is needed: after a
> restart the firmware numbers protected management frames from PN 1
> again, even when the driver reinstalls the key with a higher key_tsc.
> DELBAs I sent from the driver right after recovery went out with PN
> 1..8 and were dropped by the AP as replays. So cleaning up from the
> driver can't work; a disconnect is needed, which is what
> hw_restart_disconnect does.
>
>
> 4) The firmware crashes (separate problem)
>
> About 5 restarts a day ("firmware crashed!" or "wmi command 90113
> timeout, restarting hardware"). What I know so far:
>
>  - Not the DMAR fault: only 21 of 283 crashes came within 2 s of one.
>  - Not the firmware version: 00157 (what Ubuntu 22.04 shipped) gave
>    the same rate over 35 hours (5.4/day vs ~5.2/day on 00309).
>  - They happen when the link is quiet: 70 of 71 restarts in a week
>    followed 10 minutes with under 20 MB of traffic. Power save and
>    ASPM L1.1/L1.2 are on; I'll test with each off.
>  - Traces of three restarts: the chip stops all output at once (WMI
>    events, RX, TX completions), with no WMI command or management
>    frame from the host in the 3 s before. The 90113 timeout is just
>    NetworkManager's stats poll (every 6 s) noticing the hang.
>  - The rate jumped on 2026-11-12, the first day on kernel 7.0.0-43
>    (crashes per boot: -34..-42 0-8, -43 16-26, -48 0-25), but the
>    AP's DAWN package was updated the same night, so I can't pin it
>    on the kernel yet.
>
> I have traces, kernel/AP/wpa_supplicant logs and the test patches for
> all of this, and can share them (anonymised) if useful.
>
> Regards,
> Tom
>
> On Mon, Dec 21, 2026 at 12:45=E2=80=AFPM Kang Yang <kang.yang@oss.qualcom=
m.com> wrote:
> >
> >
> >
> > On 12/20/2026 11:09 PM, =C5=81ukasz Budzynowski wrote:
> > > Thank you for documenting this issue.
> > >
> > > We investigated similar Intel IOMMU DMA write faults affecting the
> > > QCA6174 hw3.2 on Ubuntu 26.10, kernel 7.3.0-15 (firmware
> > > WLAN.RM.4.4.1-00309-).
> > >
> > > Our experiments identified a correlation between these faults and
> > > protected outgoing HTT management frame transmission. We developed an
> > > experimental workaround using isolated, bidirectionally mapped DMA
> > > buffers.
> > >
> > > Repeated reconnection tests and subsequent operation (over three hour=
s
> > > of current-boot filtered logs on the same laptop) showed no matching
> > > DMAR faults, while WPA3, PMF and IOMMU protection remained enabled.
> > > One peer-stats timeout was recorded at startup.
> > >
> > > We have published the patch, diagnostic experiments, reproducible
> > > build instructions, performance measurements and rollback procedures:
> > > https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/tree/999e9d083=
819976c85dde390cfae199e08db1a88
> > >
> > > Detailed evidence:
> > > https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/blob/999e9d083=
819976c85dde390cfae199e08db1a88/evidence/followup-review.md
> > >
> > > Independent CI confirmed successful compilation and on-disk rollback
> > > in a container, not hardware. This is a local experimental workaround=
,
> > > not a proposed production fix. We have not established that the
> > > trigger or underlying cause is identical to either earlier report, no=
r
> > > that DMA quiescence is guaranteed during reset failure.
> > >
> > > This follow-up relates to both reports:
> > > - James Prestwood, "DMA write/fault when 802.11w is enabled" (23 May
> > > 2025): https://www.mail-archive.com/ath10k@lists.infradead.org/msg170=
88.html
> > > - Tom Janssens, "ath10k: QCA6174 hw3.2 DMAR write fault on RX of
> > > 802.11k Beacon Request (fw WLAN.RM.4.4.1-00309)" (22 September 2026):
> > > https://lore-kernel.gnuweeb.org/linux-wireless/CAAsBusP02gPx6=3Di6rYq=
Gr71xkUuCzpkG9ujE=3DDfuG2Y9qmPfXQ@mail.gmail.com/
> > >
> > > Further hardware validation and maintainer feedback would be greatly
> > > appreciated.
> > >
> >
> >
> > Hi =C5=81ukasz,
> >
> > Thanks for the reproduction and evidence =E2=80=94 useful independent c=
orroboration.
> >
> > I'm sending a fix to the ath10k list with a different approach: map the
> > skb DMA_BIDIRECTIONAL in the PMF-protected mgmt TX paths, instead of a
> > bounce page. It fixes the IOMMU permission directly, covers all three T=
X
> > paths, and has no per-frame alloc/memcpy. Verified on QCA6174 hw3.2 +
> > AMD-Vi: 5/5 faults without the fix, 0/5 with it.
> >
> > Janssens' RX Beacon Request case isn't covered =E2=80=94 RX is already
> > FROM_DEVICE (writable), likely a different root cause(Don't have the
> > log, just a simple analysis).
> >
> >
> > > Best regards,
> > > =C5=81ukasz Budzynowski & Athena (AI-assisted research)
> >
