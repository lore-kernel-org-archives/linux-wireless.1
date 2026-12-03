Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328870;
	b=bnNxloQRj4EZxAftn7SB9/8sC3RXAh3oHMKstuqaq7r22ksFsjLeaPq665demuAFQQqz
	 1t5pQnY3+VuyTP9uPSaWqf+ZfCv0GaOvMjAqk21yvRwISDT1MRvd6LOMY5oPrLsAej5VO
	 2iLAngSM5fcjvrMzEA2CFNJn1CZTHig9rZfAmp6TBNEePi1DxJQ7y+bSMtVFQEoUb7wDt
	 4y7AvGskdS+p+Gw9fbkNSttNxqUNGxQJ5/cJ8HhZC67BHnWkSe7a7hjVgUt2qsrX5YooL
	 mp6LLfVMJ4or0TmIpy7iHeOSqaAjDSEofEWBPb52b1GiYo1Uw0PKDUiueGahxIaSYdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328870;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=gs+p6telhdF0gjF0BqgKtqIpwKV/vp4Mm0mlx+lmxQU=;
	b=I+6D6cTqm0OK/I3vWkalO7ynb8SIhoQu/SWRilNAE9ask15lK2u00tAbm5z32gxMNBbc
	 1mhRuvpE5IzCYebI+wrxweh5W2LOT8jzCTrwZ07sNit/aC/4n/Iu2JHm1gm7eROderxrL
	 H+0RTdgK6hJO8CBJhDM00NjFAfvughtVMCL3J8JzJshMYGftMZ5tez24GQsxY+zg6qvkD
	 61P/YDIvsU618V5ar9k/MfLFZvrNVbwkIHAc+5ry89PTd6BfzGCfrf2SDPv2aE3S1rJ9x
	 xPjZxrABxh8H6EtshDfDt4/c3B1BBVKTTcNCRv/HusYdvCdTDKYVFH0WU0/dCl/EaaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=EjxzADxv;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E861C606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E861C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=EjxzADxv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796328868;
	bh=xD0GSjbjfGTT4UM/LJ6QkrBhoGlX4SiED4Krw9N21yE=;
	h=From:Subject:Date:To:Cc:From;
	b=EjxzADxvYh5rT2UayyOh0JLyhQkVdj6uTaWyfLHCbMEmRkGkAL1mbrCOnxRLVvF74
	 vsRi8VqLgFNcxKEflH65JYwTlwzfacDKWt3I22rR7BUMPchYFFqsTuVlbOGo39RZdJ
	 w3ft1bJdrShE+yaJrHpyzYXtYW89dq2R6QnPRLziDT5hc1qobD/BHClPJpqA6WjmQ0
	 a2QaJDNYyhtMjqhBlramyLhf7NT5+NR5qGa13/a66Scaypk+eoeynMC+3XiMKLXAgT
	 jgwZI5ZN797sgh1XQI8bwllUJhSruqii+zIpoTZAbVyzTsvrBGQ4ZAUJY+PnZdqwNd
	 ce0TqnyVOZrIQ==
Received: from [192.168.50.159] (unknown [100.64.1.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbeckett)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E15D517E054F;
	Thu, 03 Dec 2026 21:14:27 +0100 (CET)
From: Bob Beckett <bob.beckett@collabora.com>
Subject: [PATCH rtw-next 0/3] wifi: rtw88: keep bogus CCMP PNs from
 stalling the connection
Date: Thu, 03 Dec 2026 20:14:07 +0000
Message-Id: <20261203-bob-rtw-next-pn-guard-v1-0-49f5fb2b7473@collabora.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2MQQrCMBBFr1Jm7WCbYhZeRVzMJNN2UNIyiVoov
 btR0OXjv/82yGIqGc7NBiZPzTqnCt2hgTBRGgU1VgbXOt+5tkeeGa28MMlacEk4PsginrinwBL
 F+wHqdzEZdP12L/DT4VoXpizIRilMn64J3Yvcjn9n399nr+zplAAAAA==
X-Change-ID: 20261203-bob-rtw-next-pn-guard-5b3acbede66f
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>, Po-Hao Huang <phhuang@realtek.com>, 
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, matthew.leach@collabora.com, 
 kernel@collabora.com, linux-wireless@vger.kernel.org, 
 Bob Beckett <bob.beckett@collabora.com>
X-Mailer: b4 0.14.3

Steam Deck LCD units (RTL8822CE) on some 5 GHz APs lose connectivity
during large downloads. The device occasionally hands up a frame as
hardware-decrypted whose CCMP header carries a bogus PN; mac80211 adopts
it as the replay counter and drops every genuine frame after it as a
replay until the next rekey.

This series keeps such frames away from the replay check. Patch 1 is
Luka's check [1] that only trusts a claimed decryption for frames that
passed the CRC and ICV checks and have a well-formed CCMP header. Patch 2
drops hardware-decrypted frames whose PN jumps implausibly far beyond the
transmitter's sequence, which catches the remaining case: a well-formed
header with garbage in the upper PN octets. Patch 3 adds an opt-in
sw_crypto module parameter for users who would rather have mac80211
verify every MIC than rely on the device's verdict.

Tested on a Steam Deck LCD at VHT80 2SS: frames corrupted like those seen
in the field no longer stall the link, and throughput is unaffected.

See also the original report and RFC discussion [2].

[1] https://lore.kernel.org/r/20261017083313.56113-1-luka.gejak@linux.dev
[2] https://lore.kernel.org/linux-wireless/20261016191100.1781056-1-bob.beckett@collabora.com/

---
Luka Gejak (1):
      wifi: rtw88: do not trust a claimed decryption

Robert Beckett (2):
      wifi: rtw88: drop hardware-decrypted frames with an implausible CCMP PN
      wifi: rtw88: add a module parameter to leave crypto to mac80211

 drivers/net/wireless/realtek/rtw88/mac80211.c |   7 ++
 drivers/net/wireless/realtek/rtw88/main.c     |   5 +
 drivers/net/wireless/realtek/rtw88/main.h     |  31 ++++++
 drivers/net/wireless/realtek/rtw88/pci.c      |   2 +-
 drivers/net/wireless/realtek/rtw88/rx.c       | 153 +++++++++++++++++++++++++-
 drivers/net/wireless/realtek/rtw88/rx.h       |   4 +
 drivers/net/wireless/realtek/rtw88/sdio.c     |   5 +
 drivers/net/wireless/realtek/rtw88/usb.c      |   3 +
 8 files changed, 207 insertions(+), 3 deletions(-)
---
base-commit: f496c65cc2870f2342ff37736dd31d0748588c72
change-id: 20261203-bob-rtw-next-pn-guard-5b3acbede66f

Best regards,
-- 
Robert Beckett <bob.beckett@collabora.com>

