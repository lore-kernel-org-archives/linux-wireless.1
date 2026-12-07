Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.117.60.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605542;
	b=n4IpuTnvRf5a7sNTlG0K3dnPU2V0Wa2pl9LCOcb34sZT9JL/309kB1QD61h00C/hj2Ng
	 EK9s2VzUqQBXG+cnLQnofx3ki4ayJeQMoj+r0V6fdgM+7ehCjxTV2FoYZQ0sPAoY6AMm4
	 PaupdppsE9wMrR2uCsZxIZyIyG9ab16fQzk2fakjSqbygNGw1TNZDFq2NG6574dHL+0kl
	 kjvZLM0+JFJuk64Tp5nKObsLqJTFIONlO+ifKQGhCuiBo+FRno/TU12kUIK0rK4ZWjFZC
	 xzyHm0wwQsdsC0BULQ/iD06WTt12EEcPJy16ov9R9ix32JIP8nl4LfKdbFocVGiYEAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605542;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Date:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=TjO6ssmVfvFBP2bcrH7w+ElESelhoMzsq49YyJnQujQ=;
	b=FTZ4lEBouKlHIEH50Qw3IQcAElj2OxHUI/44pB53tCNaOLDCaNjYdMHfUNOqw2D8hT0j
	 OJTCEOVUPTjx1qjZLJlTDa6I+zqMYqdMRV/vCpVSpg7C+CW0zXhlGYhCm4QyuiO7lzrHj
	 m73xpPAgyU3e6BfggOv4Fpv/vD6gAcWJPmmpuDhhG8mXUMfcr7FGS/EJIZEPpGtLla+Ri
	 Mmj0A02E99OH+i/e7rRHNK7hvsx0KReHy1VbXXlLaqvgdPm+EJ8LgNJenYfsKUrWIIkkR
	 NnLsYlwPtVejkeyDoc1AwaxMw47CmH5mk+tipUIs69vpXCLQGYCEXHRWFsWW9liow0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=speedmail.ch;
	spf=pass smtp.mailfrom=speedmail.ch;
	dkim=pass header.d=speedmail.ch header.i=@speedmail.ch header.a=rsa-sha256 header.s=dkim header.b="t/jQZpIX";
	arc=none smtp.remote-ip=89.117.60.245
Received: from mail.speedmail.ch (mail.speedmail.ch [89.117.60.245])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88198606A31F
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 01:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88198606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=speedmail.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=speedmail.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=speedmail.ch header.i=@speedmail.ch header.a=rsa-sha256 header.s=dkim header.b=t/jQZpIX
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 42C19403BA;
	Mon, 07 Dec 2026 02:05:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=speedmail.ch;
	s=dkim; t=1796605533; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding; bh=TjO6ssmVfvFBP2bcrH7w+ElESelhoMzsq49YyJnQujQ=;
	b=t/jQZpIXPqXShDLikZaD1UmAUCb4y7MOqvjR6PtsbPZSM2Qp1RcYjQWcnEb1apht2RpvBD
	k7MmQudDIyDhf8OXPN9ABSsSI0XKQjJmdbTbtd9nnWF7XemtbBdmpGycXksOBouRBCLt/j
	3XrM7ekKV4IJlPYa8Ka6JjWG03MoDr2SmCEHF1JqpMhx/ExCcPiIpWaQYHCrPyHuTt6C1A
	QF7I4I6KGwqoNdWtkCvH8xwukps3NaSP2Fz92DmmRzDgrw11zlBlg3hgvCc74ZrB73wNrC
	D6w6PdHuaffGJhoh1Tsv1c+m4bQFnhU2FadUAl26wJnOGDw4kLMnRnBXoZcNbQ==
Message-ID: <92291c266ad4cba3a597cdad798912754597c268.camel@speedmail.ch>
Subject: [BUG] b43: N-PHY on 5 GHz keeps the 20 us slot time from the
 initvals
From: Patrick Kormann <pkormann@speedmail.ch>
To: linux-wireless@vger.kernel.org, b43-dev@lists.infradead.org
Date: Mon, 07 Dec 2026 02:05:42 +0100
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3


Hello,

I think b43 has a slot time bug on N-PHY cards on 5 GHz. I found it
while
fixing the same bug in the FreeBSD bwn driver, which shares b43's
design.
I have not tested it on Linux, so please treat it as a pointer, not as
a
verified Linux bug.

b43_set_slot_time() in drivers/net/wireless/broadcom/b43/main.c returns
early on 5 GHz:

    if (b43_current_band(dev->wl) =3D=3D NL80211_BAND_5GHZ)
            return;
    b43_write16(dev, B43_MMIO_IFSSLOT, 510 + slot_time);

For N-PHY, b43 loads the same initvals for both bands (n0bsinitvals16).
On a BCM43224 (N-PHY rev 6, radio 2056, core rev 23, firmware 666.2),
those initvals leave the IFS slot register (0x684) at 0x212, i.e.
510 + 20 us: the long 2.4 GHz slot. Nothing else in b43 writes it, so
on
5 GHz the card would back off with 20 us slots instead of 9 us.

brcmsmac (brcms_b_update_slot_timing()) programs the register on both
bands.

In FreeBSD's bwn, setting 510 + 9 on 5 GHz (and shm 0x0010 =3D 9) roughly
doubled TCP throughput in both directions on a busy 5 GHz channel
(about 5 -> 10 Mbit/s with everything else unchanged).

The FreeBSD fix, for reference:
https://github.com/sirdir1972/freebsd-bwn-bcm43224-11n-fixes

Possible fix for b43 (untested on Linux): for 5 GHz, write 510 + 9
instead of returning, for example:

    if (b43_current_band(dev->wl) =3D=3D NL80211_BAND_5GHZ)
            slot_time =3D 9;
    b43_write16(dev, B43_MMIO_IFSSLOT, 510 + slot_time);

I can test a patch on FreeBSD hardware only, but I'm happy to answer
questions. The analysis was done with the help of an AI coding
assistant;
the register values above were measured on the real card.

Regards,
Patrick
