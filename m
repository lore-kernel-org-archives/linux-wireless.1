Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796511556;
	b=E2eEq3STNsRdoDntNlSJ+FYn5kteM8T18HNXKgJC2xQaHHB9cI5Z7vxUN8uWfCKKK71s
	 zFkgLjJr6zN3x4qWhojabFqHAKCCMNL2sEQtgAPUI2xlnc0CGC+l5RQjkOP9YnBYkpUpC
	 llu9mj4QFuDfkmZ0FAqoSncf3tyE4kb1GmQsqxAziwvXVO+eu6Ft2d2Dr4YoxCjsVsSUH
	 v+27RAUPw8jxpW2B1kCHlp6yd9vk8jhbjYrJAptwt8eqfeRhU0wrCy93NNXxVKG3BSnI3
	 xuAy1FVV2vmbY5xa7aqNql0oc72SJWn4Qy6mUna6S36xSHtXR735VDzjuXznxVu6bUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=am6UuNpa1Sj8/GCUhViH7lL9qeLWnuf2SoQWg/47mNA=;
	b=FYOZuc1grEvX8cZUhVkiv+HkCkDvvA3DfoimAJLN0BqQnr7e+EZAwJltWgcKAd8UbZwd
	 u/tFKiKV4HVFPrd37c6fMAXDnUJCnUGQ2qr2u2g6tzWaJwNseBpRL5Blmj66C4Bcb+88M
	 M61i2SNG/D+qbAVeb+f/EDKpJKoLeRKX0rRhzCykFDo0qVWqz6LyIPosm/MIoaEYT/Vf1
	 9cXe9sVzRuJceh2PWHnC0yBna6+AqzdKeNUDCRW21nLlLQMzERcCAfed1s3lZaQU5NeMc
	 vLQQio559KWXnQsm6TJJept2g9FuuehtP47JPAp65ww982hCvrWZlo/h9YBMI1iXqNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZ9Pz01T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CCE606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 22:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CCE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZ9Pz01T
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d86f5328so14796877b3.0
        for <linux-wireless@vger.kernel.org>; Sat, 05 Dec 2026 14:59:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796511555; cv=none;
        d=google.com; s=arc-20260327;
        b=PjJzpoZGQ1n/kw4YX3Fj9KG9HGwdWdZVgOZ9Xm6OoPR8ixVtgrrW0+b6BPTFxUMIK0
         sl35y2lhsk0E+c0theCzoIo3rFSeuMLAstK+Hho0s0CSsQpzXzCbVS4OmeXbZcwsSSoh
         xrbo0V9dBhNFmZAl8dRBN+jyqfbs0zizwdTr+bwiRmvKehu8v76mBHT3a2B2ntEzr7kD
         l6br9zuy8/diUZ27qg5KgTsh0prqbtx5MHNzrXEo9xDCpBiw90/V4fJDquvhEl+UgZYl
         lMws2Xq3mr5x5m3HXc5wXaG01GYCjjsN3ry2NA2nowUCA7I81TN3857g+CcYP/UeAKdt
         KjzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=am6UuNpa1Sj8/GCUhViH7lL9qeLWnuf2SoQWg/47mNA=;
        fh=AwcCQh3jQH8FvkwYU6qmmw3L+QsZ2i9/1DIjGGRydL4=;
        b=mKJ95ZLE6PpBOok3+o3ce7ZX+BxtN/oV6HDwIO1d/KwLh41RqCtbUsrVMYhtn71EHj
         O6qTOqP9iSDEqEDY5oEKLXh5pqPaWeGHBb/TXBdh9aBcUrlW8Tr72jezOkaChLhagVT2
         sF9hTxbwE5tg792Zun+UapwimaWc72qX5pseQe+fMzZHAY6HvmFkq2WzkgD4ouuUhpWH
         cr0PaaV7ZoUZHWs/eNSdPrXlCS7DwwZ/wj+gmU6YMvJlfF1dv4qEMxmrVsc5EQZXzYJu
         S1XowCrzamI69pSKsMoaPF43G+rOjx+i5kzTvqlA1S9oIM4PFqKtSr5NfoTzD2I80siR
         S1PQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796511555; x=1797116355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=am6UuNpa1Sj8/GCUhViH7lL9qeLWnuf2SoQWg/47mNA=;
        b=eZ9Pz01TEAHUa92ED8eWxOVB3xkOf8/eXvrennU6igcYuN1LnTM/M2wpyQNmBBXbo8
         8hz4S6K4AR/oUokzHP3nA7XlO3sHYDAxoVPfyx3JcBKL541/voVvoYDvXzLUuEKi42sv
         VDhhaQpVj+LQOrbYqp8ycstUuUQILCK1rQxWsNzarpGwj0YsFAXwp24/nupC8kBunysS
         ftzWqMvaa5zejqT5uqRpsSwHWEwuYc63t+YP74VNBAPHFyLDI17XrNAVxabvQvRTW6fV
         3BOHPT+viozlJTmrXde+ktCFFdS/L24+QTyiNXfrTtuPObBntfJklDy9xXPvZBW56HCc
         dDKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511555; x=1797116355;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=am6UuNpa1Sj8/GCUhViH7lL9qeLWnuf2SoQWg/47mNA=;
        b=Wjb3z2eLifDJ/og/dF1aq+zfd1Vb/MPcX57IvWBScaP/+AnGSIslVMQ8ZWDUQPjUhx
         wqzLe69J9WSY135mGkt6K6MJtsUktgToSbu6kbs7KuhbiHAn9WK4nXfETBD4YpvPA+4R
         3iw41iwesEcMRTjsWUaLR68m+dyS0BAmCcvID60kNApYlGujtymWNO7+xN+uA64NPvhl
         6Xxrf5pMjXV+v7J0rAfXVm/VWboM8wtR1G0XIEQ9dJWoy6Ws1iI0fIV+v0UqMjrNdXRo
         na3QEg2OjicGKD9C3l92tppHN9G1HAYMMYwTSyaxS6fKPhFK/5n5V2EOiycM2JwpmdMO
         ogkg==
X-Gm-Message-State: AB4q+uGSjqlDrizF8YZDXCrg4ZM4ZVmqaVmJ+Te3EcdpDctYYs+Yxg7n
	B5fY9SuDO7TlK0kAsk4qKcA7ariUdBoJjZZwBhkP9IKx0YD7fpnHdsc7HKOcTl5mAwiQJRzbUPd
	QVrTt857+8stdS/eakA2wCrRcXnia1nc=
X-Gm-Gg: AZFdTZfd8aPPxondU6KPLG4x2zZbdA01awIoW24U7fNTiG8/3l2WmIzkLZVh0rBbXxY
	Cpk4t6TPCtOowoc2tDCgRQD1PEQR4XfUadscc9TlKSrxTD6eNAeOIxZ2YVFZHgd7GYcI0cPa0FX
	iDjcZQJOy2MzGUMC3Kf9LfhtW2jybOzt+0Hf0KEoj0+IfyE6EGMdnMb7YvXz6Vac3OkmLrVLZfC
	MaPSCRqOPRpsaDspIrI8USMC85xonMHPe2YsZrqD4a3uyhExvX/UScmwTTG5pQN435GR9dwqhjT
	zd3Eg2gM0ul0i+PRG2V6PgmkP6zoI/s6nkby2Kpv+uLHUWArH12GKLlImsY0ugMh4teSBGRlHg9
	ayZ2DcgP7PTPDgebLrHLqXVmiE0qtpfj4TLAS1TM=
X-Received: by 2002:a05:690c:9a8f:b0:8b4:fd7b:be17 with SMTP id
 00721157ae682-8b660d5135fmr31434277b3.27.1796511555059; Sat, 05 Dec 2026
 14:59:15 -0800 (PST)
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
 <CALTviDnvzt5bCti+0x0bqNBfDwBKRRUog8QtrBgeS9DnnbDu5Q@mail.gmail.com>
 <E271B0DA-1A99-4BC0-A227-5BDE48C52356@linux.dev> <CALTviD=k51ukkAcOMpFPvo=pM6J0BREa2EJpqVbunHQkAopR_w@mail.gmail.com>
 <79770308-4769-474A-91D9-018540547533@linux.dev>
In-Reply-To: <79770308-4769-474A-91D9-018540547533@linux.dev>
From: =?UTF-8?B?UGFibG8gTWFydMOtbmV6IFLDrW9z?= <pabloriosmartinez@gmail.com>
Date: Sat, 5 Dec 2026 23:59:06 +0100
X-Gm-Features: Aa3M54rfOc2hYZXTWxSNvRa4BhOBozTQ4myWfysP4vu9JP6PAU786RieBIrK5yI
Message-ID: <CALTviDnyjs+tN8gDRizjDoDdEsQzEBYAEWFO4TVEihGuHSigUQ@mail.gmail.com>
Subject: Re: rtw88: RTL8822BE (10ec:b822) never authenticates on 5 GHz with a
 Huawei router; poor 2.4 GHz link; same hardware works fine on Windows
To: Luka Gejak <luka.gejak@linux.dev>
Cc: linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>, 
	Ping-Ke Shih <pkshih@realtek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luka, hi Ping-Ke, hi Bitterblue,

Your diff fixes the 5 GHz authentication step from the spot where it
always failed, and the resulting link is usable there. Details below,
plus some throughput numbers and a separate observation on 2.4 GHz.

Setup: Debian 13 live USB, stock 6.12.107 rtw88 sources plus your diff
(applied with a script instead of patch(1), same effect; I added a
pr_info() in each branch because the Debian config has no RTW88_DEBUG),
Secure Boot off, upstairs, same spot as always. Modules were swapped
with rmmod/insmod (modprobe for the stock ones);
/sys/module/rtw88_core/taint is empty for the stock modules and "OE" for
my build. Each attempt was "nmcli connection up" with a 25 s timeout.

1) Authentication (the A/B/C test you asked for)
Router at 20 MHz, primary channel 36 fixed ("iw scan dump": "no
secondary", "channel width: 0"):
- A) stock, 3 attempts: no connection (12, 6 and 6 "send auth" lines, 0
  "authenticated")
- B) patched, 3 attempts: connected every time (2 "send auth" and 1
  "authenticated" each)
- C) stock again, 3 attempts: no connection (12, 6, 6)
Router at its normal 80 MHz (primary 36):
- A) stock, 2 attempts: no connection
- B) patched, 3 attempts: connected every time (same 2 + 1 pattern)
- C) stock again, 2 attempts: no connection
The router's lowest basic rate is 6 Mbit/s ("Supported rates: 6.0* 9.0
12.0* 18.0 24.0* 36.0 48.0 54.0"), so I did not run
force_lowest_basic_rate. On 5 GHz dmesg only had "prepare_tx -> 5G
path" lines.

2) Is the 5 GHz link usable? (3-minute run, evening, patched modules,
router at its normal settings, upstairs)
- Connected on the first attempt. Signal -75 to -83 dBm. "iw station
  dump" every 10 s: tx 58-117 Mbit/s and rx 20-175 Mbit/s (all values
  look like 1 spatial stream; "VHT-NSS 1" at connection), tx failed 0,
  beacon loss 0. No rtw88 warnings (no lps, no BadDLLP, no deauth)
  during the 3 minutes.
- Ping to the router, 900 packets every 0.2 s, running while I also
  ran downloads and uploads (so it mixes idle and loaded): 899 received,
  median 2.6 ms, p95 136 ms, p99 410 ms, max 692 ms.
- curl: download 38-85 Mbit/s (12.7 MB Debian mirror file; 4
  parallel: 44 Mbit/s), upload about 31 Mbit/s (25 MB POST). The
  Cloudflare download URL returned HTTP 403, which explains the empty
  download I mentioned before.
- Browser speed test (Google), same spot:
    Linux 5 GHz:   down 23.5 / 50.1 / 57.4, up 19.5 / 24 / 32.1 Mbit/s,
                   latency 13 / 12 / 11 ms
    Windows 5 GHz: down 86.4 / 84.6 / 71.8, up 17.8 / 17.9 / 17.9
                   Mbit/s, latency 13 ms x3
So with the diff the 5 GHz link is usable, with download lower and more
variable than Windows in these few samples and upload similar or higher.
I do not know whether that comes from the negotiated rates (Windows
reports 260-292 Mbit/s there) or from something else.

3) 2.4 GHz (separate; your diff does not touch that branch: dmesg had
"prepare_tx -> 2G path, band_type=3D1" lines). Same run, connected on the
first attempt, signal -66 to -81 dBm:
- the tx bitrate stayed at 6.5 Mbit/s (MCS 0) in all 18 samples over 3
  minutes, while rx varied between 6.5 and 65 Mbit/s; tx failed 0 -> 2
- curl download 3.0-5.3 Mbit/s, upload 0.4 Mbit/s
- ping under load: 896 of 900 received, median 619 ms, p95 6.4 s, p99
  7.0 s, max 7.3 s
- browser test: Linux down 5.1 / 6.3, up 0.2 / 0.3 Mbit/s; Windows,
  same spot: down 15.8 / 21.3 / 21.6, up 5.4 / 5.8 / 6.2 Mbit/s
So 2.4 GHz is still very slow, and the tx rate looks stuck at the lowest
rate. With the stock modules I saw the same tx 6.5 Mbit/s pattern on Nov
1. I do not know if it is related; is rate adaptation known to stay at
MCS 0 here, or could the 2.4 GHz coex path with the shared antenna limit
TX?

Caveats: 3-minute tests, one evening, live USB, out-of-tree build.

If you send the patch properly, I am happy to test the final version.
Thanks a lot for finding this,
Pablo

El mar, 1 dic 2026 a las 7:29, Luka Gejak (<luka.gejak@linux.dev>) escribi=
=C3=B3:
>
> Hi Pablo,
>
> Thanks for checking both widths. Two comments below.
>
> On November 29, 2026 11:14:17 AM GMT+01:00, Pablo Mart=C3=ADnez R=C3=ADos
> <pabloriosmartinez@gmail.com> wrote:
>
> > So with the radio on CH=3D36 BW=3D0 the station-mode authentication sti=
ll
> > fails;
>
> That takes the wide channel setup out of the station test. Both paths
> use the same PCI management queue and request a firmware TX report.
> The station uses its interface MACID, usually zero with just one
> interface. The monitor on its own uses zero. The station's MAC address
> is programmed at interface setup and the AP BSSID before auth. The
> driver sets up rate adaptation for the AP at association.
>
> There can still be a rate difference. The station uses the lowest
> basic rate from the BSS and the monitor on its own uses 6 Mbps. Could
> you check the rates marked with a star in iw scan dump? If the lowest
> basic rate is above 6 Mbps, try writing 1 to rtw88/force_lowest_basic_rat=
e
> in debugfs and repeat the upstairs test at 20 MHz. That forces 6 Mbps
> for auth. Please restore the previous value afterwards.
>
> [ ... ]
>
> > a debug patch printing the TX descriptor and TX report status
>
> I found something specific to try. Just before sending auth, the
> station calls rtw_ops_mgd_prepare_tx(). That selects the 2.4 GHz
> coexistence path even on channel 36. On your RFE type the 5 GHz path
> uses different antenna switch settings and gives WiFi a fixed grant.
> Writing 0 to coex_enable skips that notification. The write itself
> leaves the antenna switch and grants as they were.
>
> If the rate check does not explain it, could you try the attached diff
> with coex enabled and the router still at 20 MHz? A few attempts from
> the same spot with the original build, with the diff, and then with
> the original again would show if auth follows that change. With
> debug_mask including 0x40 you should see the connect notification
> change from "2G start" to "5G start".
>
> The same card capture could still help if it shows an incoming ACK or
> auth response. The outgoing copy comes from TX status, and rtw88 does
> not fill in the actual TX rate there. I'd start with the test above.
>
> Best regards,
> Luka Gejak
