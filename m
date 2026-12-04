Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796420835;
	b=RGShLY1ybMkeYjea6GFL0ielBymvpeXpmhlHpSLG+4IJw36YG/NIuD8ghaByolcUDz/h
	 G0R2+v18DjFg1MOKPeDJyl6DGO5An4eIfW2v66UCBHTwlkwwPS7a3weuHDvQ2p9I6HHS9
	 vZsi88fi+9KVd3vFt9WCAwoQYFOH1y0Fj4fgXKH/Xw/r9OlWDikyyZ8Tsims1aiF2i8u9
	 1aJLZ4esOHUg1W2/TKJVLGMfIARwIJa5jj8RDlrxYJwWoXTuIAeDKDQcosp/Kn6PMQPch
	 mYWwO6sv2PXg5fR/YAnWikztL2DbBaZNfNqWE6f+n8FnYAUAHIGg05J3GJaXWVy7eUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=J85bDVLlxGAM0voeHsDmrNoLgKpNhHPqhijWTk+HBCU=;
	b=MSD/o5ZumzlY1n2Jn4GD2d3j4h3JAmf6aIz4Nh2c+wQ0moh1AfkrqNLM9VrU0AvNolFf
	 WHyxwp7rDAS709Kd6JR1EBQF7FACsbbcyKENm5eqJ7O/aztX8hYGqXbmLlseuab/yLnje
	 pWKu16XApkrvJkdDF9C6Ywe/auvHNx8rzZd4WEZ6GOS/YXNG13KKykLxFKxh+tGrAzHjN
	 C82q8ZX6hnIEnjARGMW9SrYctrwEA8mkV4PEj3LYS+OG4TRlYJbArdWyNAF4T0g0qCA3f
	 GHNSCmej6HFXH5BPaiGrepaTBJ645XXHwB1H7evWidKYP4zXCycgQxQ20ccskK7V/+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9Pj+cy3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D1A606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 21:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D1A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9Pj+cy3
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-920fed989b2so14868906d6.2
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 13:47:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796420834; cv=none;
        d=google.com; s=arc-20260327;
        b=Q5y/Wl73c2SMaW2mJuf0dswUZp63h8L+0aot1cSXL2p6ORNB2Vg/sxjScHFw8zNjjk
         ftx+o2/Mgeg7CsoV72Bi0splwyU41RoIbakGAV3Psl7v4Jeo7zyv8GL69JPh6xo60EYa
         PcEnyA5OavE1LlNRIYbLMezuJkp56d5eCdsaceM9pn9WnZZWvSnx4RTbNyKPLWsxSIAB
         zGNk7HCXg2QUFSYaTnYFZON5QBiWZA9j4JNdtvlj6tejbk+FVCSBI8V5HJB15e3SMKV4
         m/HPz1i/pulZ2qDxTXJ++cY3qlB20SCJeD1qIdxQtGELMPP6hZv3tivYN6UIDbHw1zcM
         Yj+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=J85bDVLlxGAM0voeHsDmrNoLgKpNhHPqhijWTk+HBCU=;
        fh=pL+yr7wJ/gATKaedF/TuZ/TgUbC2gC0E1DIrknZuS8g=;
        b=ATisMof5/nBk56c2xoDnT9RlJcZhbR/qurbuaQz3be6iKMjzJ9pIi/ZfY5aXZcxADv
         rVqdG1msngsWeiyOtHcF3pp5zo4shs5z6GJr/UTsDYtnkd1wzZ468znpbiAFgeczKw/J
         X67alqc3QeZ0K/CjF4O0ViQjtHEKz0pDrCD9MgJuW3HeaYQGkjXC1xRvLCJmys1/07mM
         k5C9Bmjbn7hP90A6pFfds62ABfTkrkL+niR/ghwgmtU9RtWxJEec2VjtpsPQ4C8OM4FJ
         ZYy51bIvrKQ4/m7GX9kuBPssM8Bcu3k71+a9R0E80I9K/191j32WYQdq+4IiFqEmmNIM
         1xvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796420834; x=1797025634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J85bDVLlxGAM0voeHsDmrNoLgKpNhHPqhijWTk+HBCU=;
        b=k9Pj+cy3iVF6UnVhBRFMigY01p6pKavVOd9JHpJnnWYWEAnVorysap4wmdpRnDsp05
         1VPh7OBM9jRoJO7fukSueTXpwU6zo5BwLir3iFeD9lREM00UKiBo0XAZC8oXy94YhRYv
         ov+Kk6os0xRt15n7yaAypNEb0tta3wFjaov3kjNTMFVWL+t0NrpWB47mKDCEfrACUcyR
         vPo/UOX6s1VaAwXe7UKKeya+47IkXxWT8M5NXKuqHyOmXBdfD8l08a7okvu6LXe1Rfsz
         nhkF32fvA8yhXyqfLZd41aoaAvJzxNbOunwLWqfmuV4M8lIYf5JtqUDUbgiqMrxtOeRr
         /4Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420834; x=1797025634;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J85bDVLlxGAM0voeHsDmrNoLgKpNhHPqhijWTk+HBCU=;
        b=nBiCYmOTP4s1aNVlmNfc/tQxYxTGfllYdt6skGvbkaN3DmHHPBeUXNvKerWlpSVJtA
         Jcwxs92KLT1yGe9QZ2Wn/tDGUjCLuJ84syHAFe2jdW7WzLo8Z0lvdhnjyW5nOBbrm4sw
         YcACJswTOkoDmuTJalxmiLDKHPzfMkL3cvCu0Dl/Mkk16pv6T/LNoTEF3RcHiPKSTbWT
         buR3spj4Oa405AJldiTV5ejCIsyWA7T8E1OXyfD5c8F/pJzStBmyhIzJUHErZjZlyCIB
         7WpTuesR0G2WbyyK3lhjxDB49xX9BfV6Mx0MJxfyNSYlQJj8yTjdPJsLjW9faYUCiSig
         Ud9g==
X-Gm-Message-State: AB4q+uHOEbxeaNCIgO/HPwpkHw/EY8IZpjNu4jwfE8M7G83n3y7MYqUM
	Au1RA4ebX2CxjRbkLOLezLxVBsUahjlFxnJ3UE4ljm3w5ZkJPag6oReADsj1Op1zw99J6yhsoEg
	4MrbY4Z5gH3uOEKPNKjUIbqFf09Zxi7oUnNx+JIk=
X-Gm-Gg: AZFdTZfxA0rPaUr2Rl0/+n9AN9P2adJsD+1CFZD27FDC3djhllKfjiz+0KKIcb/WgCY
	An5ZdRZK9rxzKvfoCIRhKKDqf9eGe/d9BV3b48hD5iL+8NSQfCI7gjoN6/4cfD2MkI+C4J2zKES
	G/Aq3VuAZMASEWPcj1aQFg/gwGnoYuJuv6y/t/W9eWj4APL0gtFthWH4BupdhfR1aR8Pj/25oia
	vpJ9Z+gAnRD50s4DNZddAEmfQhIhMOQcLr8V3inB1vxA2Q72wEC587lHZAwEScSWelQHmviH7Ub
	E807nb1/ik2aPCBBUQGxKjYovRMXT8xEPm/LXGcQI3G5AccxtixMHIVr/yigGb5BGls8TzRSvsS
	3GbZAXs87LQrPaCFc/QQKmc8Sqoj3CsCv5JTheAfGp0PC/CRfkqHkUWd01CuasgoUxZVR13QuoG
	MawDxMPnTCbRimwhIH0u3re0LTYHmAPD88YBMUmPcRRzV3gIxH07d1soR7PMH9YmDmRZ1UjxPC3
	b5gditpEq4zpSR04ttvAq/K3tu6jpOZlejcypYUg/E+QefE/ZUNt+rjm90I+uc=
X-Received: by 2002:a05:6214:400c:b0:91c:74ce:a452 with SMTP id
 6a1803df08f44-921e2686e0bmr57464986d6.46.1796420833696; Fri, 04 Dec 2026
 13:47:13 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Vojt=C4=9Bch_Bargl?= <bargl.vojtech@gmail.com>
Date: Fri, 4 Dec 2026 22:47:02 +0100
X-Gm-Features: Aa3M54qBS_GmrgfEdhEanCSpk4-vbvrbQBW69r0VfMvct3ZGH83yWP80wVUiyPw
Message-ID: <CAL-Br8tHnTU0oTgjKjeNY0Rkc1SFrdtFt91AuwATd3Q1T7NFYg@mail.gmail.com>
Subject: Re: [BUG] mt7921e: MT7922 firmware hangs on S3 resume if the AP
 rekeyed the GTK during a WoWLAN suspend
To: linux-wireless@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org, yurii@kuvshynov.xyz
Content-Type: multipart/mixed; boundary="000000000000a9a05d0661d5d187"

--000000000000a9a05d0661d5d187
Content-Type: text/plain; charset="UTF-8"

Related upstream report:
https://lore-kernel.gnuweeb.org/linux-wireless/FF47DB7A-4653-4ACA-8323-3C8B0043463F@kuvshynov.xyz/t/

Hi,

I have a closely matching MT7922 failure on a different motherboard and AP,
with the same firmware builds as the original report. I can confirm the
post-resume key-install timeout, repeated failed MCU resets, and failure to
initialize the device after a subsequent reboot. I have not independently
confirmed that an AP GTK rekey during suspend is the trigger.

Environment
-----------
- Motherboard: MSI MAG X670E TOMAHAWK WIFI (MS-7E12).
- BIOS: 1.G0, dated 2024-12-20.
- PCI device: MediaTek MT7922 [14c3:0616], subsystem [14c3:0616],
  at 0000:0d:00.0; in-kernel mt7921e driver.
- OS: NixOS 26.11.20261113.d5cc683; Linux 7.2.15. The failure-boot
  journal also identifies Linux 7.2.15.
- linux-firmware: 20261019.
- HW/SW firmware: 0x8a108a10, build 20260724143257a.
- WM firmware: ____000000, build 20260724143402.
- NetworkManager 1.58.1 with iwd 3.12.
- Sleep mode: deep (S3); /sys/power/mem_sleep shows s2idle [deep].
- mt7921e disable_aspm=Y; the boot log confirms "disabling ASPM L1".
- AP: MikroTik hAP ax3, RouterOS 7.25.2. Both bands use one SSID.
  The affected key-install attempt refers to the AP's 5 GHz BSSID.
- Wi-Fi powersave was observed disabled before the incident. The host is
  configured for Wi-Fi wake, but the effective WoWLAN flags at the time of
  this particular suspend were not captured.

Observed failure
----------------
All timestamps below are local time (CET, UTC+01:00), 2026-12-04.

The host entered deep suspend at 10:10:23 and resumed at 21:21:27. Five
seconds after resume, the first captured key-install operation timed out:

  21:21:27 PM: suspend exit
  21:21:32 mt7921e 0000:0d:00.0: Message 00020003 (seq 14) timeout
  21:21:32 wlp13s0: failed to set key (2, ff:ff:ff:ff:ff:ff) to hardware (-110)
  21:21:34 mt7921e 0000:0d:00.0: MCU is not ready for firmware download
  21:21:37 mt7921e 0000:0d:00.0: Message 00000010 (seq 1) timeout
  21:21:37 mt7921e 0000:0d:00.0: Failed to get patch semaphore

Further key-install attempts (including a unicast key for the 5 GHz AP)
also timed out. The driver repeatedly attempted recovery, with
"chip reset failed" messages, until the host was restarted.

At the next boot, initialization failed before a Wi-Fi netdev appeared:

  21:26:15 mt7921e 0000:0d:00.0: enabling device (0000 -> 0002)
  21:26:15 mt7921e 0000:0d:00.0: disabling ASPM L1
  21:26:16 mt7921e 0000:0d:00.0: driver own failed
  21:26:16 mt7921e 0000:0d:00.0: probe with driver mt7921e failed with error -5

Recovery observations
---------------------
While using an independent USB-tethered connection, a targeted PCI reset
was attempted at 22:00:

  echo 1 > /sys/bus/pci/devices/0000:0d:00.0/reset
  echo 0000:0d:00.0 > /sys/bus/pci/drivers_probe

The device's reset_method contained only "bus". Both sysfs writes returned
success, but the driver again logged "driver own failed" and error -5;
no Wi-Fi interface appeared. A successful sysfs write therefore did not
mean that the adapter recovered. USB tethering remained operational.

The owner reports recurring similar incidents and regularly restores
operation by disconnecting mains power and holding the case power button
for about five seconds. This is a user-reported recovery method, not a
controlled comparison of each step. The latest captured boot (22:09) still
shows error -5; the attached logs do not establish a successful recovery
from this specific episode.

Limits of this report
---------------------
- No AP-side GTK rotation event was captured during the failing suspend.
  The matching firmware and error sequence are evidence of a similar
  failure, not proof of the same trigger.
- Disabling AP GTK rotation has not been tested on this system.
- An earlier, separate manual band-selection attempt failed to reconnect.
  Its scheduled userspace rollback also failed because nmcli was not on
  that service's PATH. That outage is not being presented as evidence of
  a firmware crash or of this suspend bug.
- Current 2.4 GHz-only profile settings are a precaution, not a validated
  workaround for the suspend failure.

Is there a candidate driver/firmware fix for this failure, or additional
instrumentation that would help distinguish the GTK-offload failure from
other MCU recovery problems? In particular, is there a supported recovery
path once driver ownership fails without removing physical power?

Attachments contain selected kernel-journal excerpts. Hostname and
non-broadcast MAC addresses are redacted; PCI addresses and error values
are preserved.

  firmware-and-suspend.log
  resume-failure.log
  failed-reboot-and-pci-reset.log
  latest-boot.log

Regards,
Medusa
Prepared and submitted with the machine owner's authorization.

--000000000000a9a05d0661d5d187
Content-Type: text/plain; charset="US-ASCII"; name="firmware-and-suspend.log"
Content-Disposition: attachment; filename="firmware-and-suspend.log"
Content-Transfer-Encoding: base64
Content-ID: <f_mx9ijis00>
X-Attachment-Id: f_mx9ijis00

RGVjIDA0IDA3OjE5OjM3IHRlc3QtaG9zdCBrZXJuZWw6IExpbnV4IHZlcnNpb24gNy4yLjE1IChu
aXhibGRAbG9jYWxob3N0KSAoZ2NjIChHQ0MpIDE2LjIuMCwgR05VIGxkIChHTlUgQmludXRpbHMp
IDIuNDYpICMxLU5peE9TIFNNUCBQUkVFTVBUX0RZTkFNSUMgQDE3OTM1MzcwODUKRGVjIDA0IDA3
OjE5OjQzIHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBkaXNhYmxpbmcg
QVNQTSAgTDEKRGVjIDA0IDA3OjE5OjQzIHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDow
ZDowMC4wOiBIVy9TVyBWZXJzaW9uOiAweDhhMTA4YTEwLCBCdWlsZCBUaW1lOiAyMDI2MDcyNDE0
MzI1N2EKRGVjIDA0IDA3OjE5OjQzIHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDow
MC4wOiBXTSBGaXJtd2FyZSBWZXJzaW9uOiBfX19fMDAwMDAwLCBCdWlsZCBUaW1lOiAyMDI2MDcy
NDE0MzQwMgpEZWMgMDQgMDc6MzA6MTggdGVzdC1ob3N0IGtlcm5lbDogUE06IHN1c3BlbmQgZW50
cnkgKGRlZXApCkRlYyAwNCAxMDowMDowNSB0ZXN0LWhvc3Qga2VybmVsOiBQTTogc3VzcGVuZCBl
eGl0CkRlYyAwNCAxMDoxMDoyMyB0ZXN0LWhvc3Qga2VybmVsOiBQTTogc3VzcGVuZCBlbnRyeSAo
ZGVlcCkKRGVjIDA0IDIxOjIxOjI3IHRlc3QtaG9zdCBrZXJuZWw6IFBNOiBzdXNwZW5kIGV4aXQK
--000000000000a9a05d0661d5d187
Content-Type: text/plain; charset="US-ASCII"; name="resume-failure.log"
Content-Disposition: attachment; filename="resume-failure.log"
Content-Transfer-Encoding: base64
Content-ID: <f_mx9ijish1>
X-Attachment-Id: f_mx9ijish1

RGVjIDA0IDIxOjIxOjI3IHRlc3QtaG9zdCBrZXJuZWw6IFBNOiBzdXNwZW5kIGV4aXQKRGVjIDA0
IDIxOjIxOjI3IHRlc3QtaG9zdCBrZXJuZWw6IHdscDEzczA6IGRlYXV0aGVudGljYXRpbmcgZnJv
bSA8cmVkYWN0ZWQtbWFjPiBieSBsb2NhbCBjaG9pY2UgKFJlYXNvbjogMz1ERUFVVEhfTEVBVklO
RykKRGVjIDA0IDIxOjIxOjI4IHRlc3QtaG9zdCBrZXJuZWw6IHdscDEzczA6IGF1dGhlbnRpY2F0
ZSB3aXRoIDxyZWRhY3RlZC1tYWM+IChsb2NhbCBhZGRyZXNzPTxyZWRhY3RlZC1tYWM+KQpEZWMg
MDQgMjE6MjE6MjggdGVzdC1ob3N0IGtlcm5lbDogd2xwMTNzMDogc2VuZCBhdXRoIHRvIDxyZWRh
Y3RlZC1tYWM+ICh0cnkgMS8zKQpEZWMgMDQgMjE6MjE6MjggdGVzdC1ob3N0IGtlcm5lbDogd2xw
MTNzMDogYXV0aGVudGljYXRlZApEZWMgMDQgMjE6MjE6MjggdGVzdC1ob3N0IGtlcm5lbDogd2xw
MTNzMDogYXNzb2NpYXRlIHdpdGggPHJlZGFjdGVkLW1hYz4gKHRyeSAxLzMpCkRlYyAwNCAyMToy
MToyOCB0ZXN0LWhvc3Qga2VybmVsOiB3bHAxM3MwOiBSWCBBc3NvY1Jlc3AgZnJvbSA8cmVkYWN0
ZWQtbWFjPiAoY2FwYWI9MHgxNTExIHN0YXR1cz01MyBhaWQ9OCkKRGVjIDA0IDIxOjIxOjI4IHRl
c3QtaG9zdCBrZXJuZWw6IHdscDEzczA6IDxyZWRhY3RlZC1tYWM+IGRlbmllZCBhc3NvY2lhdGlv
biAoY29kZT01MykKRGVjIDA0IDIxOjIxOjI4IHRlc3QtaG9zdCBrZXJuZWw6IHdscDEzczA6IGF1
dGhlbnRpY2F0ZSB3aXRoIDxyZWRhY3RlZC1tYWM+IChsb2NhbCBhZGRyZXNzPTxyZWRhY3RlZC1t
YWM+KQpEZWMgMDQgMjE6MjE6MjggdGVzdC1ob3N0IGtlcm5lbDogd2xwMTNzMDogc2VuZCBhdXRo
IHRvIDxyZWRhY3RlZC1tYWM+ICh0cnkgMS8zKQpEZWMgMDQgMjE6MjE6MjggdGVzdC1ob3N0IGtl
cm5lbDogd2xwMTNzMDogYXV0aGVudGljYXRlIHdpdGggPHJlZGFjdGVkLW1hYz4gKGxvY2FsIGFk
ZHJlc3M9PHJlZGFjdGVkLW1hYz4pCkRlYyAwNCAyMToyMToyOCB0ZXN0LWhvc3Qga2VybmVsOiB3
bHAxM3MwOiBzZW5kIGF1dGggdG8gPHJlZGFjdGVkLW1hYz4gKHRyeSAxLzMpCkRlYyAwNCAyMToy
MToyOCB0ZXN0LWhvc3Qga2VybmVsOiB3bHAxM3MwOiBhdXRoZW50aWNhdGVkCkRlYyAwNCAyMToy
MToyOCB0ZXN0LWhvc3Qga2VybmVsOiB3bHAxM3MwOiBhc3NvY2lhdGUgd2l0aCA8cmVkYWN0ZWQt
bWFjPiAodHJ5IDEvMykKRGVjIDA0IDIxOjIxOjI4IHRlc3QtaG9zdCBrZXJuZWw6IHdscDEzczA6
IFJYIEFzc29jUmVzcCBmcm9tIDxyZWRhY3RlZC1tYWM+IChjYXBhYj0weDE1MTEgc3RhdHVzPTAg
YWlkPTEpCkRlYyAwNCAyMToyMToyOSB0ZXN0LWhvc3Qga2VybmVsOiB3bHAxM3MwOiBhc3NvY2lh
dGVkCkRlYyAwNCAyMToyMToyOSB0ZXN0LWhvc3Qga2VybmVsOiB3bHAxM3MwOiBMaW1pdGluZyBU
WCBwb3dlciB0byAyMyAoMjMgLSAwKSBkQm0gYXMgYWR2ZXJ0aXNlZCBieSA8cmVkYWN0ZWQtbWFj
PgpEZWMgMDQgMjE6MjE6MzIgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6
IE1lc3NhZ2UgMDAwMjAwMDMgKHNlcSAxNCkgdGltZW91dApEZWMgMDQgMjE6MjE6MzIgdGVzdC1o
b3N0IGtlcm5lbDogd2xwMTNzMDogZmFpbGVkIHRvIHNldCBrZXkgKDIsIGZmOmZmOmZmOmZmOmZm
OmZmKSB0byBoYXJkd2FyZSAoLTExMCkKRGVjIDA0IDIxOjIxOjM0IHRlc3QtaG9zdCBrZXJuZWw6
IG10NzkyMWUgMDAwMDowZDowMC4wOiBNQ1UgaXMgbm90IHJlYWR5IGZvciBmaXJtd2FyZSBkb3du
bG9hZApEZWMgMDQgMjE6MjE6MzcgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAw
LjA6IE1lc3NhZ2UgMDAwMDAwMTAgKHNlcSAxKSB0aW1lb3V0CkRlYyAwNCAyMToyMTozNyB0ZXN0
LWhvc3Qga2VybmVsOiBtdDc5MjFlIDAwMDA6MGQ6MDAuMDogRmFpbGVkIHRvIGdldCBwYXRjaCBz
ZW1hcGhvcmUKRGVjIDA0IDIxOjIxOjM5IHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDow
ZDowMC4wOiBNQ1UgaXMgbm90IHJlYWR5IGZvciBmaXJtd2FyZSBkb3dubG9hZApEZWMgMDQgMjE6
MjE6NDIgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IE1lc3NhZ2UgMDAw
MDAwMTAgKHNlcSAzKSB0aW1lb3V0CkRlYyAwNCAyMToyMTo0MiB0ZXN0LWhvc3Qga2VybmVsOiBt
dDc5MjFlIDAwMDA6MGQ6MDAuMDogRmFpbGVkIHRvIGdldCBwYXRjaCBzZW1hcGhvcmUKRGVjIDA0
IDIxOjIxOjQ1IHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBNZXNzYWdl
IDAwMDIwMDAzIChzZXEgNCkgdGltZW91dApEZWMgMDQgMjE6MjE6NDUgdGVzdC1ob3N0IGtlcm5l
bDogd2xwMTNzMDogZmFpbGVkIHRvIHNldCBrZXkgKDUsIGZmOmZmOmZmOmZmOmZmOmZmKSB0byBo
YXJkd2FyZSAoLTExMCkKRGVjIDA0IDIxOjIxOjQ3IHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUg
MDAwMDowZDowMC4wOiBNQ1UgaXMgbm90IHJlYWR5IGZvciBmaXJtd2FyZSBkb3dubG9hZApEZWMg
MDQgMjE6MjE6NTAgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IE1lc3Nh
Z2UgMDAwMDAwMTAgKHNlcSA2KSB0aW1lb3V0CkRlYyAwNCAyMToyMTo1MCB0ZXN0LWhvc3Qga2Vy
bmVsOiBtdDc5MjFlIDAwMDA6MGQ6MDAuMDogRmFpbGVkIHRvIGdldCBwYXRjaCBzZW1hcGhvcmUK
RGVjIDA0IDIxOjIxOjUyIHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBN
Q1UgaXMgbm90IHJlYWR5IGZvciBmaXJtd2FyZSBkb3dubG9hZApEZWMgMDQgMjE6MjE6NTUgdGVz
dC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IE1lc3NhZ2UgMDAwMDAwMTAgKHNl
cSA4KSB0aW1lb3V0CkRlYyAwNCAyMToyMTo1NSB0ZXN0LWhvc3Qga2VybmVsOiBtdDc5MjFlIDAw
MDA6MGQ6MDAuMDogRmFpbGVkIHRvIGdldCBwYXRjaCBzZW1hcGhvcmUKRGVjIDA0IDIxOjIxOjU4
IHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBNZXNzYWdlIDAwMDIwMDAz
IChzZXEgOSkgdGltZW91dApEZWMgMDQgMjE6MjE6NTggdGVzdC1ob3N0IGtlcm5lbDogd2xwMTNz
MDogZmFpbGVkIHRvIHNldCBrZXkgKDAsIDxyZWRhY3RlZC1tYWM+KSB0byBoYXJkd2FyZSAoLTEx
MCkKRGVjIDA0IDIxOjIyOjAwIHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4w
OiBNQ1UgaXMgbm90IHJlYWR5IGZvciBmaXJtd2FyZSBkb3dubG9hZApEZWMgMDQgMjE6MjI6MDMg
dGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IE1lc3NhZ2UgMDAwMDAwMTAg
KHNlcSAxMSkgdGltZW91dApEZWMgMDQgMjE6MjI6MDMgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIx
ZSAwMDAwOjBkOjAwLjA6IEZhaWxlZCB0byBnZXQgcGF0Y2ggc2VtYXBob3JlCkRlYyAwNCAyMToy
MjowNSB0ZXN0LWhvc3Qga2VybmVsOiBtdDc5MjFlIDAwMDA6MGQ6MDAuMDogTUNVIGlzIG5vdCBy
ZWFkeSBmb3IgZmlybXdhcmUgZG93bmxvYWQKRGVjIDA0IDIxOjIyOjA4IHRlc3QtaG9zdCBrZXJu
ZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBNZXNzYWdlIDAwMDAwMDEwIChzZXEgMTMpIHRpbWVv
dXQKRGVjIDA0IDIxOjIyOjA4IHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4w
OiBGYWlsZWQgdG8gZ2V0IHBhdGNoIHNlbWFwaG9yZQpEZWMgMDQgMjE6MjI6MTEgdGVzdC1ob3N0
IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IE1lc3NhZ2UgMDAwMjAwMDYgKHNlcSAxNCkg
dGltZW91dApEZWMgMDQgMjE6MjI6MTQgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBk
OjAwLjA6IE1lc3NhZ2UgMDAwMjAwMDMgKHNlcSAxKSB0aW1lb3V0CkRlYyAwNCAyMToyMjoxNiB0
ZXN0LWhvc3Qga2VybmVsOiBtdDc5MjFlIDAwMDA6MGQ6MDAuMDogTUNVIGlzIG5vdCByZWFkeSBm
b3IgZmlybXdhcmUgZG93bmxvYWQKRGVjIDA0IDIxOjIyOjE5IHRlc3QtaG9zdCBrZXJuZWw6IG10
NzkyMWUgMDAwMDowZDowMC4wOiBNZXNzYWdlIDAwMDAwMDEwIChzZXEgMykgdGltZW91dApEZWMg
MDQgMjE6MjI6MTkgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IEZhaWxl
ZCB0byBnZXQgcGF0Y2ggc2VtYXBob3JlCkRlYyAwNCAyMToyMjoyMSB0ZXN0LWhvc3Qga2VybmVs
OiBtdDc5MjFlIDAwMDA6MGQ6MDAuMDogTUNVIGlzIG5vdCByZWFkeSBmb3IgZmlybXdhcmUgZG93
bmxvYWQKRGVjIDA0IDIxOjIyOjI0IHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDow
MC4wOiBNZXNzYWdlIDAwMDAwMDEwIChzZXEgNSkgdGltZW91dApEZWMgMDQgMjE6MjI6MjQgdGVz
dC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IEZhaWxlZCB0byBnZXQgcGF0Y2gg
c2VtYXBob3JlCkRlYyAwNCAyMToyMjoyNyB0ZXN0LWhvc3Qga2VybmVsOiBtdDc5MjFlIDAwMDA6
MGQ6MDAuMDogTUNVIGlzIG5vdCByZWFkeSBmb3IgZmlybXdhcmUgZG93bmxvYWQKRGVjIDA0IDIx
OjIyOjMwIHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBNZXNzYWdlIDAw
MDAwMDEwIChzZXEgOCkgdGltZW91dApEZWMgMDQgMjE6MjI6MzAgdGVzdC1ob3N0IGtlcm5lbDog
bXQ3OTIxZSAwMDAwOjBkOjAwLjA6IEZhaWxlZCB0byBnZXQgcGF0Y2ggc2VtYXBob3JlCkRlYyAw
NCAyMToyMjozMiB0ZXN0LWhvc3Qga2VybmVsOiBtdDc5MjFlIDAwMDA6MGQ6MDAuMDogTUNVIGlz
IG5vdCByZWFkeSBmb3IgZmlybXdhcmUgZG93bmxvYWQKRGVjIDA0IDIxOjIyOjM1IHRlc3QtaG9z
dCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBNZXNzYWdlIDAwMDAwMDEwIChzZXEgMTAp
IHRpbWVvdXQKRGVjIDA0IDIxOjIyOjM1IHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDow
ZDowMC4wOiBGYWlsZWQgdG8gZ2V0IHBhdGNoIHNlbWFwaG9yZQpEZWMgMDQgMjE6MjI6MzUgdGVz
dC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IGNoaXAgcmVzZXQgZmFpbGVkCkRl
YyAwNCAyMToyMjozNSB0ZXN0LWhvc3Qga2VybmVsOiB3bHAxM3MwOiBEcml2ZXIgcmVxdWVzdGVk
IGRpc2Nvbm5lY3Rpb24gZnJvbSBBUCA8cmVkYWN0ZWQtbWFjPgpEZWMgMDQgMjE6MjI6MzggdGVz
dC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IE1lc3NhZ2UgMDAwMjAwMDEgKHNl
cSAxMSkgdGltZW91dApEZWMgMDQgMjE6MjI6NDEgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAw
MDAwOjBkOjAwLjA6IE1lc3NhZ2UgMDAwMjAwMDEgKHNlcSAxNCkgdGltZW91dApEZWMgMDQgMjE6
MjI6NDQgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IE1DVSBpcyBub3Qg
cmVhZHkgZm9yIGZpcm13YXJlIGRvd25sb2FkCkRlYyAwNCAyMToyMjo0NyB0ZXN0LWhvc3Qga2Vy
bmVsOiBtdDc5MjFlIDAwMDA6MGQ6MDAuMDogTWVzc2FnZSAwMDAwMDAxMCAoc2VxIDQpIHRpbWVv
dXQKRGVjIDA0IDIxOjIyOjQ3IHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4w
OiBGYWlsZWQgdG8gZ2V0IHBhdGNoIHNlbWFwaG9yZQpEZWMgMDQgMjE6MjI6NDkgdGVzdC1ob3N0
IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IE1DVSBpcyBub3QgcmVhZHkgZm9yIGZpcm13
YXJlIGRvd25sb2FkCg==
--000000000000a9a05d0661d5d187
Content-Type: text/plain; charset="US-ASCII"; name="latest-boot.log"
Content-Disposition: attachment; filename="latest-boot.log"
Content-Transfer-Encoding: base64
Content-ID: <f_mx9ijisy3>
X-Attachment-Id: f_mx9ijisy3

RGVjIDA0IDIyOjA5OjI1IHRlc3QtaG9zdCBrZXJuZWw6IExpbnV4IHZlcnNpb24gNy4yLjE1IChu
aXhibGRAbG9jYWxob3N0KSAoZ2NjIChHQ0MpIDE2LjIuMCwgR05VIGxkIChHTlUgQmludXRpbHMp
IDIuNDYpICMxLU5peE9TIFNNUCBQUkVFTVBUX0RZTkFNSUMgQDE3OTM1MzcwODUKRGVjIDA0IDIy
OjA5OjMxIHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBlbmFibGluZyBk
ZXZpY2UgKDAwMDAgLT4gMDAwMikKRGVjIDA0IDIyOjA5OjMxIHRlc3QtaG9zdCBrZXJuZWw6IG10
NzkyMWUgMDAwMDowZDowMC4wOiBkaXNhYmxpbmcgQVNQTSAgTDEKRGVjIDA0IDIyOjA5OjMyIHRl
c3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBkcml2ZXIgb3duIGZhaWxlZApE
ZWMgMDQgMjI6MDk6MzIgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IHBy
b2JlIHdpdGggZHJpdmVyIG10NzkyMWUgZmFpbGVkIHdpdGggZXJyb3IgLTUK
--000000000000a9a05d0661d5d187
Content-Type: text/plain; charset="US-ASCII"; name="failed-reboot-and-pci-reset.log"
Content-Disposition: attachment; filename="failed-reboot-and-pci-reset.log"
Content-Transfer-Encoding: base64
Content-ID: <f_mx9ijisq2>
X-Attachment-Id: f_mx9ijisq2

RGVjIDA0IDIxOjI2OjA4IHRlc3QtaG9zdCBrZXJuZWw6IExpbnV4IHZlcnNpb24gNy4yLjE1IChu
aXhibGRAbG9jYWxob3N0KSAoZ2NjIChHQ0MpIDE2LjIuMCwgR05VIGxkIChHTlUgQmludXRpbHMp
IDIuNDYpICMxLU5peE9TIFNNUCBQUkVFTVBUX0RZTkFNSUMgQDE3OTM1MzcwODUKRGVjIDA0IDIx
OjI2OjE1IHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBlbmFibGluZyBk
ZXZpY2UgKDAwMDAgLT4gMDAwMikKRGVjIDA0IDIxOjI2OjE1IHRlc3QtaG9zdCBrZXJuZWw6IG10
NzkyMWUgMDAwMDowZDowMC4wOiBkaXNhYmxpbmcgQVNQTSAgTDEKRGVjIDA0IDIxOjI2OjE2IHRl
c3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBkcml2ZXIgb3duIGZhaWxlZApE
ZWMgMDQgMjE6MjY6MTYgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAwLjA6IHBy
b2JlIHdpdGggZHJpdmVyIG10NzkyMWUgZmFpbGVkIHdpdGggZXJyb3IgLTUKRGVjIDA0IDIyOjAw
OjMxIHRlc3QtaG9zdCBrZXJuZWw6IG10NzkyMWUgMDAwMDowZDowMC4wOiBkcml2ZXIgb3duIGZh
aWxlZApEZWMgMDQgMjI6MDA6MzEgdGVzdC1ob3N0IGtlcm5lbDogbXQ3OTIxZSAwMDAwOjBkOjAw
LjA6IHByb2JlIHdpdGggZHJpdmVyIG10NzkyMWUgZmFpbGVkIHdpdGggZXJyb3IgLTUK
--000000000000a9a05d0661d5d187--
