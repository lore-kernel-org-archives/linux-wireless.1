Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374440;
	b=JdSnptyAoc1UHruwgWo7bY07jzC4Cums7uRNZoB9o61/m61S9KMLOFs4VvvKTONcy/Ux
	 id0kTxKmAoDAvS1j/nuo3leYFDGaObkuUVSnK9JOkn0QjP/6qGeqTdrzi+fSAb8svtzYt
	 5AkWUTXF1gMGHF5vPlMntveBlsXivy/dRGqnEpRcrTBubAVUf+0darChV7UTMuvbivhoy
	 +68V2JAHH/BPgbnLdPQmIGdEtxU/CVu7nZKE8w0Km68bigOUK0TzQ8f7S4221uinLrf+r
	 QRgvFJ3QitH8hqwkt+4tjoYvDBmm4teN31I/iZqXuRfY38zxaZdnvFxz8BYALGzAn6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7HIAUcsedmKhBgOIA15hCTnPn0hnjABD5T9asTIJm4U=;
	b=vIJYwIKYpnT/85DGH1IjKYHLF47DVEuhQydwl55gtXwfmMRiCCSd5LMROUetbSesEe6w
	 0hulq1Nu2WTEHUVjuwBErJFRwYPMlQskaKuJOJj5IyHBnQ0V+LqOSEtP+J8DZwm+EPZHE
	 fc6OfSVGdqJHEiy0k8cjtH/EDCYIpeqP9WEexskYoy0HRuA5lsoeOCEpqVW0db85iW9Pi
	 +qo239xuOdX3+5VGCcZ5jQPiCvQoyWotGrM2vU1I9ORyRwabwl82+bGZMFaqsmAQVe0L8
	 J3mOOHx9PF0XBn/N6Dgs3DTHl8x2WyaVCynuptk6zc/SBEqw8VuOmftg8AWNhfUaIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frEtPjed;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDE0606A334
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDE0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frEtPjed
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so7572025e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374438; x=1797979238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7HIAUcsedmKhBgOIA15hCTnPn0hnjABD5T9asTIJm4U=;
        b=frEtPjed0q2xoXIrYhCLuoBK8OzBCyM6Dnbn/VPT43iXOu0PU5bydZa94500wXV6x0
         USTFmnPh5LreVRGkzg/wJ3lL38znqsNYU+6wGhjWVspKyebfABmZOi7NYIpn7jQvyugx
         suqadcfjnnbdXVV51dLoI/A1k9WHyOvBY2HxP2XcThiEnlAcD9IwqleHthR59FUjDhLn
         vKx00HIpgeNbJH27I95gPyk1CTOB346+0eHdrki1poij5QUQkB0jPk9Z1U+3wovGXrE7
         m/r1UFNEVb1PZfpFqD9WwQ1mH3jijEzOPze4J83N4hsKp1gZZNbeb0wQETWo9ej8p85D
         XgVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374438; x=1797979238;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7HIAUcsedmKhBgOIA15hCTnPn0hnjABD5T9asTIJm4U=;
        b=hn6f7b4SQeD9sVS3RGhrQ+6TLDeMeXtA5Mp53iMs3NAohuyAQWTulW3XoyqC4osPWz
         aaMFCLtlENqdRw5mbxHWEA89CtUh92djoTLt4kwI3Yd2Q8xmHEng+GiP1r0+MbrIFXgg
         APX5HHH/HD8dihFFGuI13Ggo69iFBjd2IU2aNfuu2mkqN3ZI085C8kjm3rQdzDc17xyF
         k0hVIb0uj8LBzc2rMw+ViEtpNNJyzYyWhMMMmvq1ttMpAj+LSMa+/T8tCXmjNV51livs
         2jbpEKmmNmC6LYDltmQmxDtXS4B5a2zqFaLd0HXFE5rNuVlULxwfqCGseqfDqC2+YfWS
         G8Cg==
X-Gm-Message-State: AB4q+uFqPJaNbGoeLTkgKCi0a/wuz2ATSDB2PvrCf4RRGl/kCsm49Rz9
	m+w25ibS+tRgGmbCuKg/LWJXlhQJF44dIG1EZm+UvVPf3DwL/EfBrerX
X-Gm-Gg: AZFdTZctJCVO2tYngk3MYcDTLR/eY3K9qi4hEqPBDejvNkMOH6TFRPIeHcIgtTKz/lQ
	zdZLhWlmjwyM1TulqPFSvWHuD0NZ5QyyZW7SItVhOKlmGdwq1OQDaQYV9GlVs5dsbnJMa3yHger
	hLMYpXKG6tiwkQESijJoyyz4AhvhOQB1vzP7yMPdqjt/jxj2Q/BNeMivjuWBBeBF///VTpjZGfZ
	hiIRQARbKcrefvhgVyIIMuKqUVOUs7E0gp+EbR6aLlTTlIrsvHVFJb3ICDR8Xf6usczcCaXJxri
	Uqmx//JXOnQbjtmISirV92ysUun3DRVS9DISSXEZ292unVh3QlQVqYAc9Gd6dXb59UWcoEfw1ux
	iRB0YiS99hAeSzbnARzZogHpk2NOZrz6W79DZlytyrYiuPKev0qNJBGmbOX0MR0uBPww+b4VC1J
	a5UJJ6V2dwao23imP5OT/pH7ZrFhkL0aRgBYpRCV5NsD6hfZkU7h9RzCtAlD61V6SkE3Z42rEv7
	mpmCHTTLZX/HG/w9jfsd2cadhoUeRyW4gl47dZt/T/RXAD2GidJUQLYEsASJD6Qfkmp2U76mkIp
	QQ4dzUHpf7RPKrXHmaPZ1mzelOx/+KrmwXybKBFH31qSx6enS9lDOzN6JAObGBfTFbHm1qMRxQ=
	=
X-Received: by 2002:a05:600c:4e8a:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bd92e49a1fmr13166715e9.31.1797374438335;
        Tue, 15 Dec 2026 14:40:38 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm273030695e9.4.2026.12.15.14.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 22/25] wifi: brcmax: add MAC control, beacons and keys
Date: Tue, 15 Dec 2026 23:40:34 +0100
Message-ID: <20261215224034.182571-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266751@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-23-wafgo01@gmail.com> <sashiko-outbox-266751@kernel.org>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed in v2:

- The beacon comes from ieee80211_beacon_get_template().
- MBSS: brcmax_bcn_stop() clears the SSID length and BCMC FID of its
  BSS, the first start clears all slots.
- brcmax_bcn_start(): a failed beacon write does not arm the TSF timers
  and does not set bcn_on, and if the MAC enable fails the BSS is
  stopped again.
- brcmax_set_key(): if the link update for a new pairwise key fails,
  the key table entry and the SKL slot are cleared again.
- After a MAC suspend timeout EN_MAC is set again, so the shadow
  matches and the next caller tries the suspend again.
- MCTL_TBTTHOLD around the TSF writes in brcmax_bcn_stop().
- (u32)attr << 16 in brcmax_amt_write().
- IOCTL is read back after the write in brcmax_cflags().

Not changed:

- 3 bit LE_KEY_STA: the vendor driver writes the same 3 bit field
  (((hw_idx - 4) << 13) & 0xe000). The full index is in SKL_HWIDX.
- DTIM work behind bx->lock: design point for later (own lock for the
  SHM access, or the BCMC FID write in the IRQ like the vendor driver).
- Plain read of bx->intmask: as in patch 19.

Wadim
