Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991260;
	b=Sjrwm2he89DspVi/E11AGVjmAUZs4KplZosLRcmyiNHoMeWKlnA8+RFjrm26E2ad+jgB
	 gF9jbMCDQbKPqRGKPkUhE4gcc9MKt1tCPCls5EqQzttwpSwHg10Ch1ttTd411aAFi5W3H
	 6nyxk8hAWm6ErH1GcB3Xi0ZGbDg7C+eZYOdK/5Hp7lOzEiRXtTEbIcIXyEcFURxP7yGaq
	 tehkNHwlwgVa23ltNcg6MnwqrT4f/sGBzaIUUqdcFpJBoQiJ2GLx+SvlVKlzeEkLX6Igt
	 BhafQCddbwbPJLGqzaMvyykMDWcEO9GCzBAqurpQ/3+5IJmHPCz338EYtYgGsu+YsBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=fD5caisIBOkJT35m9i1dXRD1ltB3smMGgGDQSIscmj0=;
	b=W8V4KBB9+e4+JqewPZ0U3JnQAkeWoGctJrcoijxJsxMI9rmf60bFjVXQCYapHO9HAl2I
	 AG0hOOEjlGFYOMBDIQUtKHSAv7bYGvoxo1LFNi4180CUEXKohL0DwTlp3dv9GOLFkDayn
	 /ph7Dw5vsZioAcZ9uxYIE0N+8nNgeGj4pBRlTSAuhbl+eugnZVoLEjqet6/s/6kdHpBXP
	 eU+2MRsh5Lp2ILE4y5pXxc8foT5DzVFNXs7aM1YZqDm0r+KBP1QOjZAt/oOuoqiBwjChS
	 40AbA4r0Nquqa4OZAt+yYKggjYxKCpTwopzJDrSsa3Kq0yxq0QCQ9j2hn5geuBZmVCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Go6hzEq1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E48B606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 22:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E48B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Go6hzEq1
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ccca948203aso6441336a12.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 14:27:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795991260; cv=none;
        d=google.com; s=arc-20260327;
        b=SrFOWMF8/CJCQ+9/+mtNz5G9yEZyl1I5mJEcOZOCN+1w4qKu8eQvfetDiNK2eptON+
         6psRozoRjAyfgLwLv5zt6bDd/XICOB1AYv1/qZN4s7Sf/rY0DXk+yBXQv9EPRUKouZJ6
         w9B5ycexIdQ2geZRmLXDbGGtsAZvXrj/Te7z7jWIYegD3f05Qd3sxfu0ngFvUx5U9v+t
         zLlu8biG34lrFLZVoWtmMG8tXyKXHZYLzq50dXyGkRaieJLAx1W9nZAQWVtl5auxlt6z
         04dnytXLhE4x0hY2aUrIAeLcnw23a7BGrCa4h+D8wUfmm41BKKhKLMukHU3Sq88rK+Ur
         dd8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=fD5caisIBOkJT35m9i1dXRD1ltB3smMGgGDQSIscmj0=;
        fh=0R2h+R9iSpVn/mu2fTDnlNGNpFILbhVNO2N9aT7OuqE=;
        b=VbHltZ55jSHxxaHqVN+CIYxHXfSOd68E8SQJ7UppCGpdsKkvITcX46Z3b8nPtMGFRa
         ACsirtBedOkYlWH4TZb83GBZ6rigyv+bFV7fyxHhICTwQc/arXWrKD2+bUiv+EaTg0fO
         UJPE35r+3aRI4Lc7gfV67RqiKqoS/ptaB8klwJ8RsiW4q4ipJSb0kFmTQwAAhjcP/B2K
         wwT9Ihmc6EiQPkPihOToGhFVh15/d1MdDizgCSTJnPof3RKKxdRf2wnR2Bw8d3x6Q1UP
         IZXPbhNkTwRyPQj+4mBmtDpE4jncmkfoi3Ral6vFTwqi1AZN3BIbnnOKInQcjDYob3Im
         m2TA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795991260; x=1796596060; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fD5caisIBOkJT35m9i1dXRD1ltB3smMGgGDQSIscmj0=;
        b=Go6hzEq19Mjnc+lMRarJcupaCn/OoLGZbmH7A8XUliLz3RsebFq/ei47dltKhRaQEV
         4OGz/zcDjcoh+geexHNoFsZ8az/rMFeSzzgp+4kMkD11bE0J7a9sYyVSUgNlWG+MLBn9
         LP9QA0QHW7/5U+koTJAi+fPagYYpTRCOV0KdSW/mZ/zSnUuE/NEBdIzeezGqATMJq8u8
         lwHGQy48KtVeKALW/nl5oDtbJqDY3jzTl1YvZEHOPp2Umr8seQSkseziWg3zcAdROsGX
         J13jiJDy5qGrFKl6Ibw46dpD38qKYoWsnLA8Ju5qEM0ry/jEk5seFtsGSDg5RWy6LPr2
         uLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991260; x=1796596060;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fD5caisIBOkJT35m9i1dXRD1ltB3smMGgGDQSIscmj0=;
        b=pPw4LreGiTMDJAsqYOaC2SOpJxWTCaUCJ1UCg1MsHp41HYorFcCxMm0LeljXanVvhK
         fWW72d+n2TVWX5CRmDpI9gpL7ySG6UL8yaHWKtGz0uGhnc67d9rBBKG6/jkcnkSJM0ue
         pKD6ZvYVcRJHixOfehbxER7ob+59GEPNLlvJ9u/ZFnJPeTHrA4w5W+nzWUFdrqxtsGhr
         p+1ZDjHtyYQTEk2cDUofKMLSRrelTBkVH50D4STf9RKpi9RLaPeg6p/0ONvny9IkutCf
         kUM8sl5nS63BLcwuBkpC6A265xSlsU2Eqi94K2+8r3vnM+b5yoOOuh5ru3yHAWcL0vBV
         bYww==
X-Gm-Message-State: APuU4Z+mZho8+bQwELeTg5SIv4Y2PZo6U6X2sJ3gaXMbCx6RNuLWtN+w
	9sA5QCrsm/7cFjga8mtu1tp29PMhn2e+X8/SnG/LfhvF6NlJ3Ww06jXuwunHK1bPMFmeW3e5bgC
	IWFz8QUSml6LN1Ppflbi9zEaqnJr7EFg=
X-Gm-Gg: AZFdTZcSr05WZUdhf/gJL4skVt4zlDD9HRaDT1SXwmkafqweRoWESMuhQ/iA4Mte/BS
	YORfpx5ZuTiDyWklxu2uB5EcNWfWop4/Ia5EeaZ0+uZBGS1IVdWQMUO9n91ZoDiNUc7+vfPhz9w
	16ujAacAxmA4foXqWxKhhv9VYYegRPtinAEppsjTsKp1nagnG/q2uc96uD0sByyUDzbhzbUg8Sj
	BDvexYEo3PjWzQdk9wrJ3SVRM4k3vDGdQ1wvjq/OL7CpGzt/EKPGt6c4yRu7lflA2Bep/3l4zaV
	5Q145CjVl1fcEyNWsiiYy9H/kvWOq7P+nTlH1zd7yNz8Yrkbfy7HfcjF/Y1ny7Yx+MJ/KAThiNM
	3dIx8YgKXsjddmwwbFFZJEjjaDDRKjFLRBVa0TTKt+CmodLG9R3ZYRrS7QCI=
X-Received: by 2002:a05:6a20:7345:b0:3fa:df2d:d3dd with SMTP id
 adf61e73a8af0-4014c757eedmr31821624637.20.1795991259529; Sun, 29 Nov 2026
 14:27:39 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Chris <hoopyfrood42@gmail.com>
Date: Sun, 29 Nov 2026 17:27:26 -0500
X-Gm-Features: Aa3M54oeuJPXB4v1Hr_tutvaXL-NwbQAZEUKOVv0vLgK00zg8NwHbit91kldEBQ
Message-ID: <CAHaeJsRN0D4DEjBxEW=6No6ncbMzp8OFa62T5dciSfA7t1PzCw@mail.gmail.com>
Subject: MT7925 (USB) in monitor mode: group frames delivered with their
 802.11 header replaced, no FCS error flagged
To: michael.shih@mediatek.com
Cc: linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Deren Wu <deren.wu@mediatek.com>, lucid_duck@justthetip.ca
Content-Type: text/plain; charset="UTF-8"

Subject: MT7925 (USB) in monitor mode: group frames delivered with
their 802.11 header replaced, no FCS error flagged

Hi Michael,

One more MT7925 observation, from receive this time. I use the chip
mainly as a passive monitor-mode scanner. Now and then it delivers a
run of frames whose first 24 bytes (the 802.11 MAC header) are wrong,
while the rest of each frame looks right and the FCS error bit is not set.
I caught one run and compared it byte for byte with the same AP's
whole frames.

Setup

- Netgear A9000: MT7925, USB 0846:9072, mt7925u. Firmware: WM build
  20260605184805, from linux-firmware 20260319.
- Kernel 7.0.0-43-generic (Ubuntu). The mt76 modules are built from
  that kernel's tree with our local patches: the survey busy-time
  change from the earlier thread, the survey channel fix, the UNI
  event TLV fix, and the EHT radiotap headroom check. The only one on
  the receive path is the headroom check, and it acts only on EHT
  frames. These were legacy frames. The same thing happened on an
  older build with the first version of the busy-time change.
- Monitor interface, flags "fcsfail control otherbss". Frames with the
  FCS error bit are delivered and flagged, and I drop those. Locked
  on channel 44 (5220 MHz).

What I see

A weak AP, received at -88 to -90 dBm, sends encrypted mDNS multicast
(FC 08 42, DA 01:00:5e:00:00:fb, CCMP key 1). It sends three frames
per cycle, of 220, 563 and 578 bytes. On 2026-11-16 I captured this.
Times are from the first frame; PN is the low two bytes of the CCMP
packet number.

Whole frames. In each, bytes 0-23 are FC 08 42, Duration 00 00,
DA 01:00:5e:00:00:fb, the AP's BSSID, the source address (SA1 to SA3
here) and the sequence control. Bytes 24-31 are the CCMP header, for
example f9 e7 00 60 03 00 00 00 for PN e7f9.

  0.000 ms, 220 bytes, SA1, seq ctl 50 cc, PN e7f9
  2.974 ms, 563 bytes, SA2, seq ctl 70 cc, PN e7fb
  4.079 ms, 220 bytes, SA1, seq ctl 80 cc, PN e7fc
  5.075 ms, 563 bytes, SA2, seq ctl 90 cc, PN e7fd
  5.822 ms, 578 bytes, SA3, seq ctl a0 cc, PN e7fe
  6.823 ms, 563 bytes, SA2, seq ctl b0 cc, PN e7ff
  8.573 ms, 563 bytes, SA2, seq ctl d0 cc, PN e801
  8.818 ms, 220 bytes, SA1, seq ctl f0 cc, PN e803 (FC 08 62)

Then, after 2.6 ms in which PN e804 to e807 never arrived, these 13,
in the order they were delivered. In each, bytes 24-31 are a correct
CCMP header, xx e8 00 60 03 00 00 00. Bytes 0-23 are copied exactly:

PN e808, 11.452 ms, 563 bytes:
  27 00 00 00 ea 04 80 04 7a 06 80 08 22 10 e5 14 77 06 80 00 00 00 00 c4
PN e809, 11.571 ms, 220 bytes:
  00 00 00 00 22 12 00 00 00 00 00 33 01 22 01 1a 02 00 01 a1 2a 00 00 48
PN e80a, 12.322 ms, 563 bytes:
  2a 00 00 00 e4 04 80 84 48 06 80 08 22 10 e5 d4 bf 06 80 00 00 00 00 c4
PN e80b, 13.075 ms, 578 bytes:
  00 00 00 00 22 12 00 00 00 00 00 4a 00 74 02 1a 00 00 01 c8 2a 00 00 28
PN e80c, 13.317 ms, 220 bytes:
  00 00 00 00 00 00 00 6b 22 12 00 00 00 00 00 b2 00 62 00 1a 00 00 01 96
PN e80d, 14.070 ms, 578 bytes:
  02 00 00 00 2a 00 00 68 eb 04 80 44 5b 06 80 08 22 10 e5 f4 a5 06 80 00
PN e80e, 14.318 ms, 220 bytes:
  0c 46 00 00 00 20 01 d0 22 00 00 48 6e 59 00 44 be 06 80 08 22 10 e5 14
PN e80f, 15.073 ms, 563 bytes:
  22 10 00 00 b5 06 80 00 00 00 00 84 84 06 80 26 00 00 00 60 05 96 22 88
PN e810, 15.821 ms, 578 bytes:
  82 88 00 00 2f 63 6c 6c 0f 32 42 de a0 01 1b 6d 06 dd 2d b9 9b f1 0c ed
PN e811, 16.068 ms, 220 bytes:
  00 00 00 00 00 00 00 1c 05 04 e5 84 72 06 80 84 72 06 80 88 ae 5d 00 00
PN e812, 16.823 ms, 563 bytes:
  51 98 00 00 74 55 8d 76 5c 4b e5 31 0e da 29 05 06 85 5f 23 9e 27 73 66
PN e813, 17.572 ms, 578 bytes:
  93 f9 00 00 09 b8 1a 98 45 9f 03 3f 7c 6b 61 bf 7d 1e 3b 4c 11 84 69 54
PN e802, 18.573 ms, 578 bytes:
  95 32 00 00 e2 37 ed 03 11 bc 7d 03 b1 2d 85 c4 b7 51 75 3b 13 94 d4 82

After that, other BSSs' beacons arrived whole.

What I can say from this:

- What follows the header is right as far as I can check. The CCMP
  headers carry the next PNs in sequence and the AP's key ID, and the
  lengths follow its 220/563/578 pattern. I can't decrypt the bodies
  to check them.
- The radiotap header looks like a normal frame's. It is 56 bytes,
  with the same present words as every good frame and Flags 0, and
  signal -88 to -90. It has a Rate field and no MCS/VHT/HE/EHT field.
- Bytes 2-3 (Duration) are 00 00 in all 13, as in the genuine frames.
  The other 22 bytes are not the frame's, apart from a byte here and
  there that matches by chance.
- Some of the replaced bytes look structured. They repeat words such
  as 06 80, 04 80, 08 22 10 e5 and 22 12 00 00. Others look like
  ciphertext.
- One frame was reordered. PN e802 was not delivered in order: it
  came last, about 10 ms late, and was replaced too.
- Nothing else was delivered while the run lasted.

A header damaged on the air should fail the FCS, so I think it is
lost after reception: in the chip, the firmware or the driver. I
haven't traced it in mt76. One guess is that the MPDU's header part
of the receive buffer was not written and still holds older contents.

How often

Almost always on channel 44, where this AP is. On 2026-11-14 I saw
27 such runs in about six hours. From 2026-11-16 16:40 to 11-17 01:12
I saw 83, often about a minute apart (17:00:43, 17:01:43, 17:04:43,
17:07:44, 17:08:44, ...). Each run makes up to a few dozen "devices"
out of the garbage addresses, which is how I noticed. Addresses from
the other runs are made of the same kind of bytes, including pieces
of the addresses in this AP's frames and of 01:00:5e:00:00:fb. I
drop nothing but FCS-flagged frames, so for now these go into my
device list.

Questions

1. Can the MT7925's receive path deliver an MPDU whose MAC header was
   not written, or was written from another buffer, while the RX
   descriptor, length and body are right? Is this known for
   group-addressed protected frames, or in monitor mode?
2. Do the replaced bytes above look like RX descriptor or RXV words,
   or another frame's contents? That might show where they come from.
3. Is there a bit in the RX descriptor that would mark such a frame,
   so the driver could drop it or flag it? For example, a
   header-translation status, or a field I could check against the
   header.

I'm happy to test firmware or driver changes. If it helps, I can add
a debug print of the RX descriptor for frames like these and send it.

Thanks,
Chris
