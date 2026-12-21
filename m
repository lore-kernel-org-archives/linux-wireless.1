Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839993;
	b=JuPZMRpYfTTe7sSY2MDJ8uzO2e6KdT8rbh1GAT0rUIbKQyMUBqu9Y38HYYEEJtL1Jots
	 JHBmQqLmM0oHzpbYe3Fx0cY3kWm4Kb9NbofnuhSftQf+icTL3290msfsS67gMu83qQIWl
	 cl8dHTjagxBYETngkJaypqM6ULEOysOIIWLCNWLONRl6nVnp+sFRLGICA85w6gGf9lUDA
	 tBBByUkWG45A3ArmtVNBIc2cqsau/ZZByWLWKTRW0FxmlgzusPDCteBi0jfwSkqRypfWF
	 JMjarSXXwmYYyrQolfYK99Edsd+7pqFdPOfOukxftQsoRz30dp45ylwm/g8o9e79O5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
	b=fv+05SYlXq9Je+b6W2p0gwrWacbfZfWQ0XWlDvtL6Pw1ZoCBfL1StsX1AGfAEtQxQgbA
	 o/RnCG7U4LsMREqm1qP8ZHMD7GwZFl4NlWZXz57Qleiaut8ehSt61EUNLLcfUvuILiGSm
	 DNNDSjv99dRqrmwQqNqVu3H17SOQl2ly1NejDH+y986PQPQ//9HJYx38jJKBMGiGbgx0P
	 jlwPyaj5GakNKMCBqOpYr3vBNUvweha8CXwd3k+m7l3mG47Rt9E/OV92/PG2QUULCdqiy
	 ZWXm1LaojgstGCvZ/ehcXEIKGUn+MBk8WsyztlO2hKlrvk72srOtp+J1+LmOnRjQ96w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myDeE7fs;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34209606A335
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 07:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34209606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myDeE7fs
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1483503f8f.2
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 23:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839990; x=1798444790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
        b=myDeE7fszgcyaDFD0T7KavZ662n0Ury8ELNczXeJy9/BGsEk6R5gvWVUEfE6NtUltH
         8iML94mWeIZe6KRxEbWEFcBfxfU7EMDcAtRET7Yn+wMq+xarthMcbA7VK/8xd+uscbwq
         2mQYYvTy5uHGGl44HDBY8nS9KxahRAu/px5hmhgkoG849tKbXttHMg94bxxE7h5nnXzs
         Vz9G7in03HS/f2kp40Ru0vDsd/CE4WHCDlKZ4A+0YxNnU61bm1yY0NFOAv6Yek/KdTy9
         tBzSy15HbM9pZp6EsrBH0SFrXYav7wUZjSrCusNsUrf8IO2BU45KoGAe95S17gl3wBLl
         Wr4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839990; x=1798444790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
        b=a2niXvyKFlDItSEalULMFDOLGlVC6lE4X4w8O13BTnqSj7E+TSuFWXuX2ftac+YLs2
         v/p0HkV1jgQVPvgOxOuzEwBClI/E/o5QNTR5KQ0kL1murYLIL2+L0j2wuzt7iCWJ3xHe
         uKWPRky9/AtnZNQL2RVxHvT0mqR9b6tEi5BrG+rzdFqcqdiRTcpvJc9mEsNpjcEHZ/An
         JQP8C+oUkhohOvSUaNEJwf8vbbLdfkmNxr5Fb/ki+AcOyVtC7kwgoDR3Nu5WgNlDT3ky
         QOT0wOzoS63Kwa+PwVb8fn5mtcxeMOjvF+ioOPsdMWSfNN3vcsuRj3GhHdqIOSVIAS2+
         Jb3w==
X-Forwarded-Encrypted: i=1; AL+hErG9C6xeeNPWyTKU2Eyy6FO0HxUeCj2BnejQvwHu9/PPXP31iJhg8VfYMmNdYeIv/+T97ex2JRDgB+hjt/DjaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHK4tedlicJP2yG7jJyzWAW222pJlrC2u5BSHE/Ae7G2aAtU7gY
	/Pe//jP82XlkTUjW1FUKaBg2h/Rz086rmr/daqEamY6PqRypGtDePAdt
X-Gm-Gg: AZFdTZd5CLd1dSsbqjnE09GMHh+oLkDz23Sy+F6y/FKbmAlTY5K8YXTL3TGFj8R1eV3
	Pd2FV6Mos/mJZ/OLWWB5yVMWVTgccS2vMh2F7Yzt4JqFoSa0NuGhk4O6ZOU2ll0eediawJUl1dR
	MwGeEGJacNBo6rkGig88pjxVYYUbLujBJzwQrucdQBuLli+UPe9oxQpU3pGlKH5B6pB2JxsI3kF
	wSVuZWJgvzFYVqM1V5sl9jxG3ijxWdcyoxCQtYZq37l27A/wS9VZfW6g1QudsHPDUyhFpqGLdZl
	ejeX14mV4C/vtpXmDaqvuKKLU/HfwoBcMeD/SR/duBZ4+eJcFV2SBLA9p52oMR890IctNgBJioH
	bTyMH9mJNKCOFkz4jR4bAWcS4npjA/94wCLeUQUNXxz4VZuXDtfT4lumdXPwbtWG60gE9/hbFJO
	OTHyoHmERnJkxP5JAORn4sob46ERtSTzp1QUT3z/rXRpOfc1mxu3JVGPAco1+/LDVeS4xKFY1M4
	AYBrLzajnPjO9jL2E9o2ayYL2n25pA1NN2yz0ZzNS9z0pHNKAxiqAW8EGT22zJORmgii6MsaGET
	JBz3nLO/bA99U6EEWWEBfTyqYPFPedYkHkrRVBNNT+g=
X-Received: by 2002:a05:600c:1993:b0:4bd:bb06:c60b with SMTP id 5b1f17b1804b1-4bdbb06cademr53986105e9.8.1797839990269;
        Sun, 20 Dec 2026 23:59:50 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc30a8da2sm60935725e9.0.2026.12.20.23.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:59:49 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 2/5] wifi: brcmfmac: pcie: skip the host ready doorbell at init on the BCM4364
Date: Mon, 21 Dec 2026 08:59:00 +0100
Message-ID: <20261221075900.222907-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128191906.37151-1-dev@deq.rocks>
References: <20261128191906.37151-1-dev@deq.rocks>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andre, Arend,

I can reproduce the FW HALT on my MacBookPro16,1 (BCM4364 B3, firmware
9.30.514.0.32.5.94 FWID 01-68d7ff80), although it doesn't happen on every
load.

I think there's a race between the two doorbells at init. With v3 minus
2/5 I got 6 halts in 9 loads. Moving the host ready doorbell (DB1) before
the first buffer posts (DB0) got me through 12 loads without a single
halt, without any chip-specific checks.

Here are the numbers. This is brcm80211 from wireless-next 18d0bedbb5f0
built out of tree for 7.3.6, testing module load only.

                                                     loads  FW HALT
  base, no series (DB1 in brcmf_pcie_preinit())        3       2
  v3 without 2/5 (same DB1)                            9       6
  v3 as posted (no DB1 at init on the BCM4364)         3       0
  DB1 moved before brcmf_attach(), no chip check      12       0
  no DB1 at init when HOSTRDY is negotiated            1       0

When it fails I get this on the firmware console:

  TRAP 4(29fee8): pc 16e2b8, lr 16e2a5, sp 29ff40, cpsr 60000193, spsr 60000033
  dfsr 80d, dfar 0

D2H_MB_DATA is 0x10000009. I also measured the time between the first
DB0 and DB1 on the host side (56-188 us), but couldn't see any difference
between successful and failed loads.

I had a look at the RAM portion of the firmware image (base 0x160000).
The first doorbell of either kind does the host init (0x167b80), reading
the common rings and host_cap from the shared area.

The interesting bit is that the wlan thread processes a snapshot of the
interrupt status and checks DB1 before DB0. So if both bits are set by
the time it gets around to handling them, DB1 does the host init and DB0
is handled normally.

If the firmware has already processed DB0 by then, DB1 is taken as an
actual host ready. With inband DW negotiated the DB1 handler (0x167f0c)
tail-calls the deep sleep state machine in ROM (0x192a4) with the same
event as DW deassert. That is where the halt comes from: the trap is the
halt routine (0x16e298, a deliberate store to 0), and the return address
on the trap stack is 0x192e9, inside that ROM routine. What I can't see
without the ROM is which check fails there. Without inband DW the handler
checks the in-D3 flag instead.

In brcmfmac we ring DB0 from brcmf_proto_msgbuf_attach() when posting
buffers, so by the time we ring DB1 in brcmf_pcie_preinit() we've
already rung DB0.

bcmdhd does it the other way around. It rings DB1 in dhd_prot_init()
right after setting up the common rings, before posting any buffers.
The macOS driver doesn't seem to ring DB1 at init at all, only when
coming out of D3 after D0_INFORM, going by the HOSTRDY shared flag
alone.

I tried doing what bcmdhd does. This is the fourth row above, on top
of v3 without 2/5:

--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -1888,7 +1888,6 @@ static int brcmf_pcie_preinit(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	brcmf_pcie_intr_enable(buspub->devinfo);
-	brcmf_pcie_hostready(buspub->devinfo);
 
 	return 0;
 }
@@ -2844,6 +2843,13 @@ static void brcmf_pcie_setup(struct device *dev, int ret,
 			goto fail;
 	}
 
+	/*
+	 * Ring host ready before msgbuf attach posts any buffers.
+	 * Some firmware can halt if it has already processed the
+	 * first H2D doorbell 0 by the time it sees host ready.
+	 */
+	brcmf_pcie_hostready(devinfo);
+
 	/* hook the commonrings in the bus structure. */
 	for (i = 0; i < BRCMF_NROF_COMMON_MSGRINGS; i++)
 		bus->msgbuf->commonrings[i] =

One thing to note is that interrupts are still enabled in preinit,
so we're now ringing DB1 with interrupts disabled.

I also tried one S3 suspend/resume cycle with this change. The dongle
lost its firmware, brcmfmac reloaded it and reassociated in 4 s. That
reload is included in the 12 above. I haven't tried S3 with the other
variants.

I only have the BCM4364 B3 here, so I don't know whether the BCM4355
hits the same race or why the BCM4377 seems to be fine with the late
DB1.

Andre, could you give this a try on the BCM4377 and BCM4355?

Arend, would you be OK with moving the host ready doorbell here instead
of adding a chip check?

Thanks,
Ignacio
