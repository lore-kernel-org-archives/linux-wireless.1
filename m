Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798238604;
	b=zMVsC7LBDz1XUKeTqanvjdL467bd9pN8MIw9AGZgbf+D8KN3c+2w66NH7L1n7IaLETCh
	 mHmiR+SDTvNDZsoZaVmW4WjIYxKCb1psDwESJD+0Q32KEb5WYw6X9NZMpkcHV7/3dsdm0
	 6SecXzUxf4nZO6y+7B3DQAWafnuO4SO7BDdtgT10dR8mCIaILSD6EmlOxHO+PPCeW0ZI0
	 pPlZSkwvPNjtSBYodgxz3hrdRF2tljFXqwptFKrnw2cvyhWC/jGbaugP3C3i0CiZvMKEE
	 BthAVlKXwOASaZzk0+wObV78nT48G2c3qY+o7Fokm8s9l+e/IqJ1pLsVLM3QByRXahg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=+/DrOIYQpinXir7YPZ3Cd/il7Nn90nzvoRDdNFvObfw=;
	b=uUa9vvbAfPu68LFzNy/FcwfKz6m75tyPs4NT/Q6EvE/m9V8SYg9uDT2GNIJPVSJbnAC+
	 ZDoU4THIjmkHERBPkmaU72AA32aiQt2pS8XgFrtZicszwy0nE3Mf/qT+BlmRLAMRUo/0g
	 IpZTgh9Ab8pH0FUAzgSwkvehH5F4aHJjF2WkBvyA3nihqNLDI7fcyxN9+g+l8kAp8iq95
	 JKIQjbysupJbAQYQlg+F5JXgCmXtedtQFtesqWO1wlg9n31gVS9w1E8e5DobkatztVSrV
	 thny3mUhPj2t/GmbOGoah4ItWWR7sOKlPJJ6/UAvj6MOhq3PHYQI0UzfoqOVN1LEgpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAiBkn9v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF6F606A31F
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 22:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF6F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAiBkn9v
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3beff02dd07so25649401fa.3
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 14:43:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798238602; cv=none;
        d=google.com; s=arc-20260327;
        b=hvSQmiJ/A4WFI1MbPtU+O/gBHOdf0V7KP2c/rsV6VtywdlNn00a60Ltqf+mo1pGJh5
         fOOP+cl/+huoJ6f0YhzJ/SjSa3clmSwVue52UQETjvwRfEZoh10S/GEwK9efaw61Go6w
         sYdYk8wEa084j4tkQqrKAtU21UD+VUPktymGPkBCaJL31S1gbUt2/rUOhYtLr11HpP+s
         ahcnnsUCd8R/olROXMAwNUdU0ysDoEAnTSuc8YkGFjN29A8IN3nkFRrY5Si2awjyWmfy
         9VveYN1Y8aPNaO/nAu5nm9wkAMn4Z8+xotsOspkI1ktxVmFPt8DgCGNQ2/dF7XcsDog1
         lZ9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=+/DrOIYQpinXir7YPZ3Cd/il7Nn90nzvoRDdNFvObfw=;
        fh=g4qIvl6/31HtnerxyVK37f4FNVcorEF6JuBH5wiMpis=;
        b=BLeRidkbilPVGr934ON3cQH/TBRCOeWzkAsil8dn+CvSRhSU9WVY1EmYhl21DkVnO8
         cOAqzj7cb+uf7ImLRk7/fKAd+cjrJmBQMcVOdshrHIrAHH5GfWDCwT3PElII5ii2H7J0
         fbsOaGvZ6gCedwEnQNuuU+MVbGjdkCp8UDGxEd2ZMYD25h4gCTDjQBBztJ0Ka/BJ6ITc
         nx7AX1YmLK7es3PcpSrcDHYliGUtPqR1QdZqTI5k6TyI1T6rnbm4TyP5Rz0MyyHrthxv
         LEQG7lzcAi0YJ4frqWAbrlulpGB5O/0upV+eiml+Auyfmx/TDqj2a/NExAWgPviKjaBY
         rksQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238602; x=1798843402; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/DrOIYQpinXir7YPZ3Cd/il7Nn90nzvoRDdNFvObfw=;
        b=hAiBkn9vcFRTubJ/haQBWPWzaDwX7AE48ZtL2UyEJOD1z0u0yolBaTLr5DBZ2qkMAb
         cu65DWrQXT3eZ5cLqaX/2b2x5N2DmtTYQLKBMJYMwHTSy363ZnncqPoOrPnnU0pEG1c1
         jmHz7cbXxpSAsBrR1JyQH/zqvCvnDx9tZQld59b0YBfk6CuYPH8Sf6GOQ0RR8cPKAIsb
         7iWJo+kHAouZix1MkYh/+mOy2P9HxgQAsW2x1Vc8XsXHTDavsNk1iSklpN24wSkkWoe7
         w0D/QcnXYx3ZWFhxZ9olL3Q98wGKvmH52jvFtZJR9F1+Cfp0kY9k9aLP3Un/ylTSivgb
         hSxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238602; x=1798843402;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+/DrOIYQpinXir7YPZ3Cd/il7Nn90nzvoRDdNFvObfw=;
        b=2puggq5VaSCyBC5ivUu878lAZHkrxhloHu8DkAbAlnlP8rFJJh6qUGyVsYrJLHTqXa
         qsG/qVWE/U1NwRPAnmuKkS1gM7kwG34JeZ6FxriZS04GiiQQrcUhM36bpGlfKMB/khnT
         evzunnCYx1UTE7Ylt42qjeVMrwRwgMowXtMegM3ZxEiQJcNoNCv18Rk9tuzOAh2vtM1E
         okXYgyGPpf3TdkyufGmC79GG6Pg1VHUwXuvEC0EFWB5KtjBqFpK9BRi897aQBrMqzeDa
         P813FjdC/ZlraJl4ZKwU6fF4OGhG98JOf8bR82LUG78f0QCrr5oW4paEooiEkIXt9dlW
         76gA==
X-Gm-Message-State: AB4q+uGJDXAiAlofFNdbVgdP+conW48VU57CuQs46dieJ2HuRvk5hw+N
	fSIhqDrCeUWjO76lRlO9QFfPKJlDpcn2HjGIeDulPMTcPa2VweQYSLB8XY9EDYNf2ji57A3acHh
	e7V5krxSOT9rbzmp6q80SNO7liGAQCoJFzg==
X-Gm-Gg: AZFdTZeDYvs1WSQjoeSC7MsiROS2uFrxzRL6jLjdgMStKC9RH7xGOmbGZeuzZvPuj3y
	F85ecbMj1KRbvi5OUJmzybQ6e1uDUN2y3oF/KLocFWKfRR2TbMZCCazEuepJcKpWjDLRf5ZP0oj
	heJfx826w1DY4k2uysww3fmzzwK1OlA6ktyBmDXLdMdcSltA4vM/ePVRMiuRMFw13VVU8ff01JV
	5VkfsUfGGrNQImUZlHX83hFQUNIwrxUrSagwdRul0LiiWyY5cwCo4kLs2xPcLQXu8CkjJbxY3og
	TW0QZ7d6AnNFq/caYL4P/mFCPpaATkng2YXb5HAydt9IRZoR2mzYVUgC000gnwXYDcA9aO3Z0FS
	5Syi15kvYpB05Eb4lOkxXdtJ5Lbaf9Kw7Tll+8cGxbwIHHpOPBwABIPxMmg==
X-Received: by 2002:a05:6512:1109:b0:5c5:1c97:6502 with SMTP id
 2adb3069b0e04-5c5a3ae5926mr2987063e87.2.1798238602154; Fri, 25 Dec 2026
 14:43:22 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 25 Dec 2026 14:43:21 -0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Matt <4lannan@gmail.com>
Date: Fri, 25 Dec 2026 14:43:21 -0800
X-Gm-Features: Aa3M54onrSh3VOoBmUmzY7bLxDsiV5lcrrlaOh9bvAS4hdyN5PLBMlE3FMtVoFo
Message-ID: <CA+3dwq=qWQYcONsCD6NqQkuu6anNYU4r0FyZX0N5fLmjcO-iSg@mail.gmail.com>
Subject: [BUG] rtw89_8852bte (10ec:b520): all-ones SER reads followed by TXWD
 log flood
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke and linux-wireless,

My HP OmniDesk became unresponsive on December 25 while the Realtek
Wi-Fi driver flooded the kernel log. I=E2=80=99m reporting the observed
failure and would appreciate guidance on what to capture if it happens
again.

Hardware: HP OmniDesk Desktop M02-0xxx, board 8D32, BIOS F.12.
Adapter: RTL8852BE-VT [10ec:b520], HP subsystem [103c:88e9], PCI 0000:04:00=
.0.
Software: Zorin OS 18.2 (Ubuntu 24.04 base), Ubuntu HWE kernel
7.0.0-44-generic (7.0.0-44.44~24.04.1), in-tree rtw89_8852bte.
Firmware: rtw89/rtw8852bt_fw.bin, 0.29.122.0 (5659197d).

The first errors at 13:43:18 CST, with the hostname and repeated prefix omi=
tted:

    FW status =3D 0xffffffff
    FW BADADDR =3D 0xffffffff
    FW EPC/RA =3D 0xffffffff
    FW MISC =3D 0xffffffff
    R_AX_HALT_C2H =3D 0xffffffff
    R_AX_SER_DBG_INFO =3D 0xffffffff
    [ERR]fw PC =3D 0xffffffff
    SER catches error: 0xffffffff
    SER cannot recognize error: 0xffffffff
    No busy txwd pages available
    queue 0 txwd 15 is not idle

The TXWD warnings dominated /var/log/kern.log and /var/log/syslog,
which grew to roughly 244 GiB combined. The previous boot's journal
still shows the warnings at 15:42:40 CST, just before the 15:43
reboot. Existing atop samples attribute roughly 33 GiB of writes per
ten-minute interval to rsyslogd at the height of the flood.

The trigger before the first failed device reads is unknown. Older
logs show other SER errors (0x1000 and 0x4000 among them) on both
7.0.0-43 and 7.0.0-44. I have no known-good version or reliable
reproducer, and I have not tested 7.0.0-56 or a current mainline
build.

After the reboot I temporarily disabled PCIe L1 ASPM only on this
Wi-Fi link using its per-device sysfs control. NetworkManager's Wi-Fi
power saving was already disabled when checked. Gateway traffic and
LAN reachability worked before and after the L1 change, and the
warnings did not recur during the observed test window. A reboot had
already cleared the active fault, so the test has not established that
L1 caused it.

Is there a recommended firmware/kernel build or a focused diagnostic
to distinguish a PCIe link failure from a firmware fault here? A rate
limit for the repeated TXWD warning would also help contain the disk
impact if recovery fails.

Thanks,
Matt
