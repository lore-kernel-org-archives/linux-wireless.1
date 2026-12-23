Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056817;
	b=h7TofOTcsheMS2lDF6x5b4vce57tICL//ZfK1Uca5lIN80FEGbwx7UuOpd4GlEUZOGsJ
	 TEYXNJkd0+ApjsdDRLhwXSMs6AqkdF+mA9sM3MKrNarrfWcRYyZ/qmp/7liSk5ADDk5iV
	 R1Ih9HeAR5bKxAPvlKnPq86/qhI9ytFufPHSRahI4rTLYbic6dCO1/jgZNquC4jYUGz2F
	 17cI0RYnSJRU6VJ4IT56Z6xdVW554+fg441rBcfWTWGQUpDUOscJAS5GjDtxl5a33h2N0
	 T55vydfUTWr5ZIXW819v0CVAgSH5KQZ0WZcZmOh7AdEaPURGlNTNSemPf/IDHXDFnRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MZYBnPmdNQYJQe0A4lPiHcKyBhvOlbtYmNKSMyF7ozc=;
	b=SL4B1QCE4k9QGAN1g0t75nSAVw80EG4qg193UO5vlUmVf1jNqdatPJAMvoLu9ilXGnSt
	 azlz1Aywdi2oCreLUiG6E/3KbxYed/RDSXDCMfRs/ZMuFtreXnVvPwS2kWgtfQLQiuhje
	 0KH+IZWyN6xRjB8CSQLs7jinyh8sDi/2jS5daH8lZp74T4FOvAQS8Kr/QTpZoJrjBCM5/
	 ZowjZqmCYlSeT989j/aYiBDeSnflUOhdg1zVDt8wsjCXJQ1DJYcYioOKjvgiYVB/eYzZ5
	 vGR6qNNoK2ee5JrJ39xbwFh1d0BxamrF22gsOBJp2dM2Y6WKGtmKD8grfenCdwyNeCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diWomHGP;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC19606A333
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 20:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC19606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diWomHGP
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so16306355e9.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056815; x=1798661615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MZYBnPmdNQYJQe0A4lPiHcKyBhvOlbtYmNKSMyF7ozc=;
        b=diWomHGP4LTqyRr3xO5kqKg3PBcE2u0TrLvOJffnWhEi0jd0miSWpd6NexZWro+kMH
         c2JlEb5UldK9Oe2NEf0w4DGZIZhXc4zBqteNkC73HK++0tFDoG4pg9lshKxCH6grGZHf
         TdAIBDLFNxC7a50baBYEf+PEumaeqmnD2STUoXRhlnSLtCZdc0x2iP28qCjCzBu+NB0H
         I8sKUju3moglB38YpAoOkUxjvPyZV7sVWlQphtxa0RWXGTxxmMjtFp67ZE5QJX0Ydw2W
         ecAktjmtU4/NPLotUewevVyRqO8v4HrztMZzlE/79RGUMSTys85quOMOWnC55f2KrjR3
         Oz5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056815; x=1798661615;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MZYBnPmdNQYJQe0A4lPiHcKyBhvOlbtYmNKSMyF7ozc=;
        b=J01ryM1Kdf2kipi5cL87DwO0GJvWIo+X+ieqTMuhBcJvQY0IQCsz6726+GyFTtBp4v
         KpmtbIajowHBde5X78F6dhnTlrUKLaDPozFuxA2tPey++5S2RYMTVgHyaJKXX30IpzhG
         AxmyT6mT4E0/kwj0MuOKroTsUFhY7gJ1pPHDaUO47Y5NmleOLzx3nWUzfQcPRsImlmZp
         8visTtDOs5tSvkClQXwiqHrE9KTcAHhEn/wa5y0GP0UlPDbhwKFeMv0TOZ6GqLUFnOrl
         mrIn4bJJQN10IAxReSumnSXpFCjCLXjfubi4X2IgHJo462dgI+4+jFmLChXsdxTA3b6c
         Ej9A==
X-Gm-Message-State: AB4q+uH89LP3T20H2F6zIbsGCKumqxqFFlMhpB5hXRJCSnQgu01eEKQ6
	SpkVnPPSrD+ohBSDMGCKnHpmfWYybLyfMeq3fMv8poGEtwmJ+wEwdRfM1TlO
X-Gm-Gg: AZFdTZe5sGG9nJGcSUP7v8KAKlXCp5kQqLYwpWqZs2t4rb1f2F3Jp/8YAFNDcERRE5h
	c6jtZBE2n95P+aCW41XodV57xOJn7d7FMPPdEFHa6ZuAkG2Zi9UmRcNg3Mlms594FVtSdwtNJkS
	JlVTK+MZKzgaG9hPghK+wlIeU78h5lffRWKGEyWQ9K37zE6gvR+QoZ4yzrCfAHN9Ub5f8lFQCOe
	EV1gtR+13dUxNg69hfb1MgHDvdyJ0xyP2UXzQUnaCJj2+v83UuXX703cYDqq2kxYLNaO6MrMvJU
	SqdUyA3vrx9Wz90loXaU01ju0gwSPbc4uc6l3b4CLO18vUiB7LeM79g8Av7GC5d+RdIUbC+Y6mp
	PejOnjzLz1oN8LOPUGwlrV/U03RO6AnZ1cZkIXganX1nvEu0X2xNTkCwVzgPwS8Z9il2wWxU1uO
	OnVzdsg/4taBTBDRQ7zvdM+yY7rVdLbpgPFMUrVxiN606StqxMnPxAZBZu+mu6RjHNzCLP24SLz
	3CYubYsAPbyyQz37hNe6wKKrUo1mlACEuOskhdN04ZrjgetXHQdf+PsBLJ7mgA+2VpMedfybY7H
	r+t5jnwW77Wo0BbvCkKotMXl3iPm0KofXjgNTywsB77Sn0doNw==
X-Received: by 2002:a05:600c:e554:b0:4bd:c1eb:19a1 with SMTP id 5b1f17b1804b1-4bdcf8cd934mr96274935e9.22.1798056814859;
        Wed, 23 Dec 2026 12:13:34 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm228805915e9.1.2026.12.23.12.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:13:34 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: linux-wireless@vger.kernel.org
Cc: Christian Lamparter <chunkeey@googlemail.com>,
	Stanislaw Gruszka <stf_xl@wp.pl>,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH wireless 0/3] wifi: fix slab OOB reads in beacon IE parsing
Date: Wed, 23 Dec 2026 20:13:22 +0000
Message-ID: <20261223201325.3890273-1-tristan@talencesecurity.com>
X-Mailer: git-send-email 2.47.3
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

Three wireless drivers (carl9170, p54, rt2x00) share the same bug pattern
in their find_ie() helpers: the loop condition "while (pos < end)" allows
entering the loop body with only a single byte remaining, but the body
reads pos[1] (IE length) unconditionally.  This overreads one byte past
the end of the slab allocation when a malformed or truncated beacon frame
arrives with an odd trailing byte.

Fix all three by tightening the loop condition to require at least two
bytes before accessing the IE header fields.

Tristan Madani (3):
  carl9170: fix slab out-of-bounds read in carl9170_find_ie()
  p54: fix slab out-of-bounds read in p54_find_ie()
  rt2x00: fix slab out-of-bounds read in rt2x00lib_find_ie()

 drivers/net/wireless/ath/carl9170/rx.c             | 2 +-
 drivers/net/wireless/intersil/p54/main.c           | 2 +-
 drivers/net/wireless/ralink/rt2x00/rt2x00dev.c     | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

-- 
2.39.5
