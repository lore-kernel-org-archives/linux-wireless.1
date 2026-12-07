Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796607914;
	b=pL2CJjRBBByXkW4YNKxSFOIJzkc7Hw8bYTyI3D7LIDmjvtlPPHy5TcM7a3s5A3yIDw6Y
	 XOClyy6NZSmc3lNiILtUJbPBh4EOhprJUDW6tO3nPr7MmI3PdUekavC4LhIJINdXvOqKP
	 /OV4SUFxy8pJzqV6NXhdPG2LnD0nBLfSMMNCtIMi2loTThDKt4INeUwpV48lgK0eXbmhd
	 0t0y7FKX7mBUdVKFpD5efEhMknnhqq2DgsUvLIWYpQH+dNf2N3rdPuws0M2BsGLIsBjgO
	 xrCjJ1sEo35GKBbdo3z6nbgE/MgXmZvDYFHpt3UbQhX2mD70vPoQYVFP/Yh5hgwtvzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=N14bdoDjTKb5lFwBqmwGluyYHjmR4bn4EWqe2CQEEj4=;
	b=lLtDWO4+nJKTLM8RFpB7hrFhPmSn7Vl2iSRfo3DfeEVFikGEX549zuLuPpnnwj7QNnw2
	 +iJqkaR/cbTzj2B7HFiAX1M5iAARcWRE+flTJ0P2ifQoEf3dgvZUX0HC70I/C/xD9Jd5m
	 cs/F+iapls2CRNQHRxlQA067H88KAgwjfz8Mwxiwo31K+IOAVmiuJgvJGALE+OgKsMoNZ
	 zg3Pc078FXpQXHJbHVNl4AkKy2SsWUUkFahSLEmqoRRjyt/5cjqA7IQZ151IA/MM7BaSr
	 ImL7SrmA9nA6Hsa1oDFL23cXTPJX5XAoicGlWB0A5uIYh3cdTKhtSfer6t2O2NqGceQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi3dOc4H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D73D606A324
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 01:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D73D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi3dOc4H
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b595601695so24633127b3.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 17:45:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796607913; cv=none;
        d=google.com; s=arc-20260327;
        b=BOBwoZEW7o4GpjGHPamXBeB0hImnwe73dcBDQSFoaaVmKEv72Zjec4NX21Cyi9h2uF
         cc20KQBxkGXxS1DLg5z+wwZNZZnwo7VDfdMHdkd9LrjGIOp+POqfc46n2JduqsrIZxbZ
         dgEqYc/5wwKVOmTmhEB13Ggp87y/5E0Gt9kBdkdN3j22BmDZEerufepDv4e2F282qUxN
         XAfL3tdkgbkq9QaxZl2PcCqxryJO7cPbukGdI1od5SU4Fczo5sP4pPDFqe1PWNvzv8Ty
         F8otViyQV2++5clRHtCegY5+66mPzX4NU7RJjTk+kwFkZIErQINkyQjxBvN78rSCyJyJ
         0pHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=N14bdoDjTKb5lFwBqmwGluyYHjmR4bn4EWqe2CQEEj4=;
        fh=pL+yr7wJ/gATKaedF/TuZ/TgUbC2gC0E1DIrknZuS8g=;
        b=h3ffmb0cUQUeiIj4XpONRt+Naqy4dCNW63CZZcJNWmravpYyZnVo/JgqgKtNZQcmjF
         rswZABl7v6C425uFYGd+DillxxC7Ku1ORLrHWvlhxUqwH1uMl2PnXM7wz8ByPoD/3i+r
         HW0GweLyqrMAn/HxTSxP7ASY9ywzTDwjA6FGwiz4kiw8Ya1kdvGa4Wol4bm8OWl/JvN6
         synsNsFdnp9DL2KrPjEXv1CDqzKOb0zvTkFWYwZPKsk57mtQCUxBapxWUJwWX0BXcFY9
         A+1YwoXaJCrMqS+NxruwHROEqHVyjB4kfRfk2xbLs3Ryz5zEVCz1TQu443eJrAzHnoUH
         Nupg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607913; x=1797212713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N14bdoDjTKb5lFwBqmwGluyYHjmR4bn4EWqe2CQEEj4=;
        b=hi3dOc4H1aMEZ0PmfRwvQV/e7P6HCEo5+hwg28/Az7AegUk9zkE5gUl4AkE+HILE+2
         RIM/hbHiqiJCSZV+AUfajSzQ/DNYwKUjYUZg1eZCuYGeFTsR3TacnDx5ndJmmzqFglFq
         ZgaQi1tODxhHDz498jye3LVyEYb+8GhqmoT73GtsMMry/fQfrapIB6ZiaJ9FP9vXoaEC
         E+qJEt3UkD02reMxla7Cq0KoVyddOk+iurtH45uGmr01GmJR7eDxWnpJ8mBRvVGstw/Q
         B+YBkolRBn56zb7pd1IdYCdAKZxtN468VhD9HgXQXl3+c+l5zpHjXuaWzAMnfBs0xHvN
         nO4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607913; x=1797212713;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N14bdoDjTKb5lFwBqmwGluyYHjmR4bn4EWqe2CQEEj4=;
        b=HSQxFMafpjKF22AUjzS8llVn7YRphSXEdhnsxwwU/ydKVlvA7bk5rkKv6IpMt2JsU2
         sfBXBStUs5oIb1+KbCj+r4d8SNSfDvKIeaEcMybMb89dnZwy1xucoBNUPPy1fiYZLMNE
         B/SvrLx/mpRoX3cxJVWg03c8K99f+0sIkgF+lLDgbyamos51EMMyr7EIkfLPKHzmyJa6
         PWZqZPqJpoKlqYAP9j8lPF6KdG/O8+mDouq6kUEVyzCY9+WjVi0P4Hy4Jw5s/yCjbEH3
         7KADi546o4GOZDIn/+bTOuSEjjHN6fhSoHf46HhEEOBaO1b0oswZvlBu2AevazmEQJra
         Rptw==
X-Gm-Message-State: AB4q+uGOgmZC14sMG2IfvfYvqOhNLoVw8cS6qGvDIPU9LKVtArB73vd3
	aBa+yhRBWwlCWVGtxZArPEivRpgxiUfdp7eA77jLEj/TbHLIPu7M/YGjCLYu+46n2RjH10EfUN4
	LCk650jV6i/7Txr4DZM0f6E3cVMOCz8o7rxxY
X-Gm-Gg: AZFdTZfIjUuvM50S4WqauwBsXjV1MNx2iPitPLPDZ+w2CRJWkYcebMCJmCJSLCEnGFw
	Aup1LvVQKRE0hpDDPMwyjSBx5UD1IhQqGC6d3FGg+02RtgNEbz9g66ZBce/EbHxShVY3c5PO0br
	NqynufS7qfmgtxqLIE4AP+CTJDSvcZWvnSpktpdJlx2W3fIJhGB5FylOTgdvRqdODpixtxS/dKY
	QBSIqrIPtxx+/oCjzh+89WNT8/dDobZLeO8lcmHZisCyzRWvXwmBIXJwUBpDrc7z/HDtZcf9wEs
	nEY1a6WETe3yYIa01iMmECIUnXlvR3M75Idj7hs8FMlhQ2y0kBkq/MvmQnd2f3uSXDpeRLE+Jpu
	IaxJWvRozZcdMsKiPhrwORz7LaRFn49n2j2oM7uVzsH/14MDfNEBRJJvb5INsZyaBbjs=
X-Received: by 2002:a05:690c:650a:b0:8b3:7621:f691 with SMTP id
 00721157ae682-8b660da96c1mr33653557b3.58.1796607912913; Sun, 06 Dec 2026
 17:45:12 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andrew Goessling <agoessling@gmail.com>
Date: Sun, 6 Dec 2026 17:45:01 -0800
X-Gm-Features: Aa3M54rPK_sT1x4RvoaBr8YNszm0-xWFrw4qn-4WghNx49MQ4GBussFrl70CiyM
Message-ID: <CAKVkqm58zpUWHNTKJ8KfbCeu1G89crC+k11k_Fk6Nf=3kGAg+w@mail.gmail.com>
Subject: Re: [BUG] mt7921e: MT7922 firmware hangs on S3 resume if the AP
 rekeyed the GTK during a WoWLAN suspend
To: linux-wireless@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org, yurii@kuvshynov.xyz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Following up on
https://lore.kernel.org/linux-wireless/FF47DB7A-4653-4ACA-8323-3C8B0043463F=
@kuvshynov.xyz/

I reproduced the post-resume key-install timeout with both the
February and December 2026 MT7922 firmware builds. The December result
is on Ubuntu 26.04, kernel 7.0.0-44-generic (Ubuntu-7.0.0-44.44),
MT7922 PCI 14c3:0616, ASIC revision 79220010, deep ACPI S3, with
magic-packet wake enabled. The AP is a Netgear Orbi RBE871. The
station resumed on its 5 GHz BSSID.

On the same boot the kernel identified the trial patch as
20261202143209a and WM firmware as 20261202143312 (linux-firmware
24ee4a7789793c2d3ff0ccd812d3e205ce11df6e). A two-minute S3 trial
succeeded with authenticated SSH. During a later 15 h 44 min S3
interval, other stations observed the same Orbi router rekey its 2.4
and 6 GHz BSSIDs. We do not have an AP event or a second station on
the exact 5 GHz BSSID at the moment of rotation.

The long trial produced this sequence on December 5, in PST (UTC=E2=88=9208=
:00).

12:53:09.299  PM: suspend exit
12:53:12.650  wlp89s0: associated
12:53:15.799  mt7921e: Message 00020003 (seq 1) timeout
12:53:15.802  wlp89s0: failed to set key (2, ff:ff:ff:ff:ff:ff) to
hardware (-110)
12:53:18.935  mt7921e: Message 00000010 (seq 2) timeout
12:53:25.016  mt7921e: Message 00020003 (seq 4) timeout
12:53:25.017  wlp89s0: failed to set key (5, ff:ff:ff:ff:ff:ff) to
hardware (-110)
12:53:50.103  mt7921e: chip reset failed

The host remained awake and lost network access. The driver
subsequently returned errors from mt7921_pci_suspend. A restart
recovered Wi-Fi and restored the packaged February firmware. The
transient December firmware override changed only the two Wi-Fi
images.

We later matched an earlier February-firmware failure to an
independent station's supplicant journal. The MT7922 was in S3 from
November 26 at 10:18:24 until November 29 at 15:26:27 PST. Another
station completed group-key exchanges on the same 5 GHz BSSID at
12:47:38 on November 26 and November 28. The MT7922 reassociated with
that BSSID on resume, then its first hardware key installation timed
out 6.55 seconds after resume. The preceding 11 h 27 min S3 on the
same boot and BSSID returned authenticated SSH successfully.

Across 14 retained S3 cycles that started with an associated station,
10 outside the expected rekey window returned authenticated SSH within
11 seconds of kernel resume. All four that crossed the expected window
logged a first hardware key-install timeout 6.51=E2=80=936.58 seconds after
resume. One of those four has the same-radio independent timestamps
above. We cannot tell whether the sleeping MT7922 answered those
exchanges. Subsequent healthy associations on the same setup selected
SAE and CCMP-128 with management-frame protection.

Is there a firmware build or host-driver change addressing this
sequence? For a paired successful/failing resume, which command
identifiers, response timings, ownership transitions or firmware
status values would best distinguish an unresponsive MCU from a lost
PCIe interrupt or reply? We can collect host-side metadata without
capturing wireless key material.

Andy
