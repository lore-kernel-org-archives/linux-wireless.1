Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460156;
	b=dvzubEk1cCWMiOMJGTwlEcLOmJnhseC3rEzFPKYHmcnhhETHVfvYqe+CXJ95mpG+gAvc
	 MjoJavFX2vxkeAiNIPtz7SHiy5G/5No29zV3GcuuC/vDe6kAcyPtGSIuEAWK7tzEPlAY6
	 89IZ1d1FOeVcBOfEsMpVA1Vddu2NphYNhnbAC52qHEH4U41RlfKrlZpWgqj0p116fhb9U
	 HywlHBIAthVCAhpgGRqGKkmqNl12pJZgtmlf4yte5zHjvrnW/4EzwsDyvrApc1QKnvsIn
	 6/eH3VAVeGYGzeo/VP2Rh6INSFZ0y23fbxSzRHXZsJaqEKOdxW//wZtn1A7vgBPQYaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460156;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=AKZhx05i/RlqYcBU7yuwpJ4t/aS3kx/gnHo3JADz9A0=;
	b=wtQXNwrmYutex+I8ZfBYF6ExOz/OynzE6dZZSrYbwA/xwvSg1TPy4ioQNKBKXmMhCOQW
	 CkTPzP7aaBHfGHno7mRKxx61UatHgHjIs4d/80OpNGSpycKPs4hJ7CiYt5qNcndI0mNo0
	 3cvDaJ741ivkmN8B8CSvQpztOTauCIgI/g2UXkskVpEvII/MrT2upe83JUe23zMdMQzQe
	 pR6ndcwJXYTpkZhJ3X1I5rfGylwv5DOHJ6eomHiA5g4/CFDLhMjDwrICIHFtg6MFM4iJu
	 ev6zxPOIyDEYfqT7nodaW/Q5p70+gdxPOVQEcIPl1RO/X7lhMiK7nUQyF066jFKbg4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DssfRPD5;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432E1606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 12:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DssfRPD5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798460153; x=1798719353;
	bh=AKZhx05i/RlqYcBU7yuwpJ4t/aS3kx/gnHo3JADz9A0=;
	h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=DssfRPD5DbYiXhQ/UYTZ0Dash4aCE2U1XTfhp9AAtZ4L9QPjx1M5gYi14+9lmuYbB
	 5yGzjAOG4lBKoa2KdCYSOtEfjUlSqbDYWTDiSWiLHud7zjueMZtgMzomKwxkkJlOI/
	 idHoago96y3OVB1+QLx+l6su6Jy0EALpk6rOucYNmxJSshkLhxPO8e1fH4CSyuDqOs
	 I8bhipMnnpNAs6jyiyFeUXlbrk3cCqvnln4fejBCBnVq80RjT4zBpFvcZMFe5QYzl5
	 uRSeg7CBTcOHgBPmezwoD7fd+DPcCN6kYdnJOjUXYNajWAl/8deIvhiJnlZByt9mxa
	 ajOTeZBQI+coA==
Date: Mon, 28 Dec 2026 12:15:48 +0000
To: linux-wireless@vger.kernel.org
From: Robin Cohen-Selmon <robin.cohenselmon@protonmail.com>
Subject: [PATCH v2 0/1] wifi: brcmfmac: reset dongle on repeated dcmd timeouts
Message-ID: <20261228121552.796-1-robin.cohenselmon@protonmail.com>
In-Reply-To: <20261225181825.86423-1-robin.cohenselmon@protonmail.com>
References: <20261225181825.86423-1-robin.cohenselmon@protonmail.com>
Feedback-ID: 36477489:user:proton
X-Pm-Message-ID: d099ab5500ab60e211ccb89da9480f6224b67cfb
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

this is v2 of the dcmd timeout recovery patch:
https://lore.kernel.org/linux-wireless/20261225181825.86423-1-robin.cohense=
lmon@protonmail.com/

Changes since v1:
- The escalation path has now been exercised on real hardware (log in
  the commit message); v1 stated it "still needs to be exercised".
  To be precise about scope: the test forces dcmd timeouts via a
  test-only module parameter, so it exercises the driver-side
  escalation and recovery path end-to-end, but it is not a
  reproduction of a real firmware hang, which remains untested.
- Rebased onto current mainline. The v1 context came from a Raspberry
  Pi kernel tree and no longer applied: mainline has since dropped the
  "debug.h"/"fwil.h" includes and the ULP_HUDI_PROC_DONE_TIME define
  from sdio.c. Only context lines and line numbers changed; the added
  lines are byte-identical to v1.
- checkpatch.pl from current mainline: 0 errors, 0 warnings.

Test base, described as far as it can be established:
- Raspberry Pi 5, CYW43455/BCM4345/6 on SDIO, firmware 7.45.265
  (Aug 29 2023), kernel 6.18.65+rpt-rpi-2712 (Debian 1:6.18.65-1+rpt1,
  2026-11-27), hostapd v2.10.
- The driver was built out-of-tree on the Pi from Raspberry Pi kernel
  sources matching that release. The exact upstream commit of that
  snapshot is unknown (the tree has no .git); its sdio.c is
  byte-identical to the current raspberrypi/linux rpi-6.18.y branch,
  and the regions touched by this patch are identical in current
  mainline.
- After a bus reset the AP configuration is dropped and hostapd must
  be restarted manually. This patch does not change that.

Thanks,
Robin

--=20
2.56.1.windows.2

