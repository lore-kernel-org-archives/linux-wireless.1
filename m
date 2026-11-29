Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795947269;
	b=YBdE1AeuNlPrpAYJ9P82eJ+OJtiW02uJvyM0YbIw0HOcP4BSVEMIMGz59Kjp5qzG51Cm
	 D+MGgxMu6Lds/sK5meEbclA0ojmEZ5+zuEGrmE2Dx338zyokXVpGzTt0H70Xn7VPWTVog
	 DApDqed2M90Ci15QIztybTA88iYWv86RVtMvGuYVDxKpIuCapbvvQkFs6kvWQkT3nz8bG
	 60Qzhijn/p0yFkb0JHOXbtziGgsxTXTo8LWZ0Ata0+Fr+1ORMJCdb12xibf/kslYP5thu
	 lAs54ixpe+uice+ll66G/eRZFr+Kf+D5cagC4JzI7q/vRMTiv/cIFXjkiTHakFLwYCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=i8S3h2PR/gEfmYrPgwvW1TzjDSTpTKjM36T6WycymLs=;
	b=nQO8HnTvusDNBeqGLuMCABmJfxRphDePLogQp4Owr85mgPbzPVOdy11U3QfRhheC4TPj
	 dZUrov55c1lFbE5DNmX+Y8OvgcTN4/S27xcq9kNiVB8YqFuNUSrhxAq5GhqYr5Zj3Gnlk
	 A2qeVtXgcPyx/cR44k38L6bDn5xp1KIxpSo98BwzPjpnGDm8WmAVFakm8i+OPtPthnqbT
	 MUWItdGGFCrwLRwEEfOdGJnVbb+RVWpXb4omHEuh3rXKfEinE7caXgKz4g2Se2e7OjhUb
	 t4bbimA58mSCfCDwwTad7NlmaOSLV5D/QmoNgJM6TfObRQh3U6djzQnQuGaLND5mQOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/5bfuel";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFF7606A323
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 10:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFF7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/5bfuel
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db0791748so10649070d50.1
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 02:14:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795947268; cv=none;
        d=google.com; s=arc-20260327;
        b=GSCsCfTcR6LunPt5pWinzGmvalnjrYkA7R2YwBOy5Vd30+LlJf14yHv+k1GQoyNE0a
         7m5ZL+BavPFn+tizsWh6eVvAbnklA9SySZkAZU4x8KTwfNRCZEMi6YL8YN1qLN+zocFv
         pQzOEUPuB/6AStgi2oJBytYSWfvcjXTFOFvKv6Qdzq6kQREewWBZDSoonMVq2TjxyBVg
         9guWo5am8tf6V4mRIKruU+eeOBUvhJZ7tgwR1sk0DJOPWuvPK93QQOavZv73NyXebvSW
         Y0jc1o62BnVCSapfTJmsf/YNvo7mRUZhaJSdGtJZ3JJgJCe3Aawlp/cQH0nSLlvihXIP
         WJew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i8S3h2PR/gEfmYrPgwvW1TzjDSTpTKjM36T6WycymLs=;
        fh=AwcCQh3jQH8FvkwYU6qmmw3L+QsZ2i9/1DIjGGRydL4=;
        b=BP3wXpNTNRTeOm35BfUEiczkkTcZwj/F0B6PHZkIwsqoaryOoPOp0iNF4e2v7Ef6s+
         pZ0RCDF5J+jhE6r2ROTufYgUlPa3lXl5NjKmsfGtM03vZmXGAVP6rilGuB/eR5s+Tj94
         NNY0nF9fCbXfD8AMiSLPE47iLGBYMbe//tDMPOvZaRmKVvdaYLr9BSe4UP/dAtcVYYRT
         aD5IVwU9WgMiep3utuRNBeZMxNcPkpFU9tkccwR9gksM48ICI0bvilqYYVFXhPhC4o1K
         4TsJ4AmlluKN+7/tobBauyq9G0+7dDlwDcGue2oke7f8+2ihPhFBT8w7Ht7Kx/+QYDVD
         dpNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795947268; x=1796552068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i8S3h2PR/gEfmYrPgwvW1TzjDSTpTKjM36T6WycymLs=;
        b=k/5bfuel6ml5H2U3hEEoNQVTofrv/Y1FCSry1375euoPPWUHdAmZT7iJNinHn2dYfd
         9ZL+B/4QY0Upz5ikk4if4uSig2b0jYt7s4DZ9+bN5/QJ+UYn/mv8SUZjPh3b52rlsTpY
         k5T58UjQfs8kfb7t2ywgWOKGtw9bSk8HRS9giqdOeWLJO7KpaIkKhL1wq9aJx1ZmYp5x
         vKHdgUGPUo6w4WOXcruX3fvo3/h2D/c57UNeHiJB2MUMAjUHu4m23Q+tCnBthY/cXYkb
         flmK5IWJOhq/fCOmRju/RMdVKzx3KOTRL3XvGi1shPT0Wq8OOpt6kvWbs0JLnJde+546
         56rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795947268; x=1796552068;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8S3h2PR/gEfmYrPgwvW1TzjDSTpTKjM36T6WycymLs=;
        b=RFxRKTav/6VgD8f7jdoILGpdNSGwJU0684UGeyOcxBA8qvpsORHQ7I5c0ENt2EI781
         CyZCBHSf2EM5MYNX1jQQrJOMg11mLegpdDNVowG4Qz+TUCIuaN4J9vm3AQjuM6VGxa3v
         xwZQhJ7RVtRb607kfvbmlBj8YFtXUd3VkNBtBIOWNuebcuCegSM8gH9y27gsSABX+dGx
         XrXSH3FlcKgihWlylOoBzNZ+6NyNDFO50EGcAzQ8ZyP4HBWSumEZ9Rhfsi/LtO9FmBmq
         5qg3Jb1da8e87dWm2izn4kIizU6vshamycoFxW3uhYqW4rovxwtP6cxSGCy9Jana1sPM
         BG3Q==
X-Gm-Message-State: APuU4Z84+4pFU0jSHCVv4l5C5IzvdmQGuKKBc/o10n3vqvpCfXm3oXfo
	oWKAr9W/E/8cBuQgw59jemNu6tBXpBOU458OeND8w3cDW02LudFeHAcOOj/NDSHdEt4+h0lzUOU
	IuYo/+tcbNnhYGOaC2giWO5ytg/LXHiQ=
X-Gm-Gg: AZFdTZeDD3X7KYiQtIIgUa6GMLHbcHP/d2rQcNGaQSgL/I8ehnLbF+TLgssQSXaeFiy
	XYcg1Y2A1DaE/84PInx6IyoT7dhpL/bErByvQg+1VCAnHFVljPE1evgjMiyGfQexOkTGxPpqyG5
	uTcRYpaQqbm8ew4p4a1inF/nqmxI7CgRnFxKm1J6NNrGojoZ+y8ho+XvIqDiywB0SquE424Arz3
	XAdsufY/BuEs+xyFkTCBqmw0I/tDBXtIVEqA2yWq5gJJ/sdxyNCNV//XGUyAxT7Pi8JEqJGtKeU
	KuGHcgTRoYBC5at1QoHaiwpV3HdRXcsEOsGyD95Hk3fRIfz0bBzLoz1SAYHE0yOpdrfwzon4Qem
	9skpCDehX6iS11PHvAEF7VJouN/AudjU46LTUM+fZ
X-Received: by 2002:a05:690e:4845:b0:67c:65c:55d with SMTP id
 956f58d0204a3-67df42bce96mr7273416d50.11.1795947267747; Sun, 29 Nov 2026
 02:14:27 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALTviDkEWERPrtc51WFB1K3Sn7wLdt6YhB=_Ck4PwBPdLcojBQ@mail.gmail.com>
 <2c8319def838488cb8a3e4d5dc44f357@realtek.com> <7d68ebe2-d24e-4c07-9b49-7f76551a12bb@gmail.com>
 <CALTviDn=ypR2HCjVxu7U-5RDRU002YNxCbPqeH7a+5LTNxCNbg@mail.gmail.com>
 <36da0b32-9f97-4e82-a06e-53dcd42125dd@gmail.com> <CALTviDksF1-AoDXUDpyH0eQLbtrMBJ+DsnSuKGm=3W1E3q_O7w@mail.gmail.com>
 <8f5486b8-9bcd-4c6c-b0ab-500bb80ebf00@gmail.com> <3E4C2E08-4DB8-4017-954D-C2412CEB171A@linux.dev>
 <CALTviDnvzt5bCti+0x0bqNBfDwBKRRUog8QtrBgeS9DnnbDu5Q@mail.gmail.com> <E271B0DA-1A99-4BC0-A227-5BDE48C52356@linux.dev>
In-Reply-To: <E271B0DA-1A99-4BC0-A227-5BDE48C52356@linux.dev>
From: =?UTF-8?B?UGFibG8gTWFydMOtbmV6IFLDrW9z?= <pabloriosmartinez@gmail.com>
Date: Sun, 29 Nov 2026 11:14:17 +0100
X-Gm-Features: Aa3M54olJdAMB6IGNybV79uSsDIq3n_wQurEvjL0ZlxzaULp0Cz3bMMYTaUf1Qk
Message-ID: <CALTviD=k51ukkAcOMpFPvo=pM6J0BREa2EJpqVbunHQkAopR_w@mail.gmail.com>
Subject: Re: rtw88: RTL8822BE (10ec:b822) never authenticates on 5 GHz with a
 Huawei router; poor 2.4 GHz link; same hardware works fine on Windows
To: Luka Gejak <luka.gejak@linux.dev>
Cc: linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>, 
	Ping-Ke Shih <pkshih@realtek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luka, hi Ping-Ke, hi Bitterblue,

I did the test you asked for (Ubuntu 26.10 live, 7.3.0-9-generic;
this kernel loads firmware 30.20.0, H2C 14, while the Debian 6.12.107
kernel I used before loaded 27.2.0, H2C 13, so both firmware versions
fail the same way). Upstairs, same spot, router's 5 GHz primary channel
fixed to 36. Before each phase I checked the BSS with "iw scan dump"
(80 MHz: "secondary channel offset: above", "channel width: 1 (80 MHz)";
20 MHz: "no secondary", "channel width: 0"). I polled
phy_info every 50 ms while NetworkManager tried to connect
(nmcli connection up, 25 s timeout) and took the last polled state
before each first "send auth":

- Router at 80 MHz: 6 rounds, always "Current CH(fc) =3D 42, Current BW =3D
  2"; no authentication succeeded.
- Router at 20 MHz: 7 rounds, always "Current CH(fc) =3D 36, Current BW =3D
  0" (in two rounds the CH=3D36 line appears 1-5 ms after the first
  "send auth" because of the polling interval); no authentication
  succeeded. Same pattern as before: 3 "send auth" about 10 ms apart,
  then "authentication ... timed out" about 30 ms after the first one.
- Router back at 80 MHz: 4 rounds, CH=3D42 BW=3D2; no authentication.

So with the radio on CH=3D36 BW=3D0 the station-mode authentication still
fails; bandwidth does not seem to be the cause in station mode. The
injection result stays as reported (20 MHz ACKed, 40/80 MHz not ACKed),
but it does not explain the station-mode failure.

About your question on the injection ACK counts: they come from captured
frames, i.e. control ACK frames addressed to my MAC received by the
monitor interface; the copies of my own injected frames were counted
separately and not included.

On Nov 8, with a monitor interface running during station attempts
(router at 80 MHz then, radio probably on CH 42/80 MHz), the monitor saw
my authentication frames but no ACK and no response, and only about 1
beacon in 32 s. I do not consider it conclusive.

I also switched off ASPM L1 on the card's PCIe link at runtime
(writing 0 to link/l1_aspm; lspci shows "ASPM Disabled" afterwards; my
earlier disable_aspm=3DY test was not valid because lspci still showed L1
enabled). 3 connection attempts with the default and 3 with ASPM off:
no connection in any of them.

A correctable "PCIe Bus Error ... [ 7] BadDLLP" has been logged a few
times in different sessions (about five so far), both during failing
attempts and once next to the router between connections that worked,
so I do not think it is related.

Questions:
1) What differs in rtw88 between an injected management frame (which the
   AP ACKs at 20 MHz) and the authentication frame sent by the station
   interface on the same channel (TX report request, macid / rate
   adaptation info, BSSID or MAC registers set at authentication, etc.)?
2) I do not have a second adapter. Now that the radio sits on CH=3D36
   BW=3D0 during the attempts, I can run a monitor interface on the same
   card during the station attempts; it only sees the 30-60 ms the radio
   is on channel 36 per attempt, and it would show the echoed TX frames
   with their radiotap TX flags/rate. Would that be useful, or would you
   prefer a debug patch printing the TX descriptor and TX report status
   of the authentication frames?

Thanks,
Pablo

El mi=C3=A9, 25 nov 2026 a las 23:10, Luka Gejak (<luka.gejak@linux.dev>) e=
scribi=C3=B3:
>
> Hi Pablo,
>
> Thanks for running these tests. I have a few comments.
>
> On November 24, 2026 6:20:01 PM GMT+01:00, Pablo Mart=C3=ADnez R=C3=ADos
> <pabloriosmartinez@gmail.com> wrote:
>
> > patched modules, ES, twice: no connection
>
> With the same failure under 00 and with the patch under ES, I think we
> can set aside my ETSI threshold hypothesis. The edcca_enable switch puts
> the 8822B back in normal EDCCA mode, so it still has an energy threshold.
>
> [ ... ]
>
> > mac80211 configures the full 80 MHz
> > channel already for the authentication?
>
> Yes. mac80211 sets the channel from the BSS before sending auth. rtw88
> uses a legacy OFDM rate and sets DATA_BW to 20 MHz for the auth frame.
> It sets the primary 20 MHz position in REG_DATA_SC and leaves DATA_SC
> in the descriptor at zero. The old staging driver filled in that field
> too. The vendor driver for the same PCI chip leaves it at zero for
> ordinary management frames.
>
> Ping-Ke, do you know if the 8822BE takes the primary position from
> REG_DATA_SC when DATA_SC is zero for a legacy frame?
>
> [ ... ]
>
> > set to 20 MHz, logging the radio's bandwidth.
>
> I'd start with that. Could you keep primary channel 36, confirm CH=3D36
> and BW=3D0 during station auth, then switch the router back to 80 MHz and
> repeat from the same spot? The 10 ms retries fit the path where rtw88
> reports a TX failure and mac80211 retries without waiting for a reply.
>
> If you have a second adapter, a capture near the router at 20 MHz on
> channel 36 with control frames enabled would help. Can it see the auth
> request, the router's ACK and the auth response during a failed attempt?
> Also, were the injection ACK counts from captured frames or TX status?
>
> Best regards,
> Luka Gejak
