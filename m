Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951112;
	b=b9KuYhfegCvM9bGRehilB9nKUYH6XAFS/qVsfw/nWbAmDt4iPZcfSkFR2RD96ES3nWP9
	 YOgwlTunsUKn+pSNhWaorNsKYsyRvpaKnIeDzrsbi4ZyyIA9u1J1fcTBYO1FYjju1u9RS
	 t+riuPDjArXEvWQcRs9DMl2JhfxXcz6pDVhmwA+ZGWkh410GmYD4m/qnloX/ibmZRYc44
	 abkJ0XYlqi7RjGys7G6mFTEJjzWMSkPXax/fJmpOYR5fhDWBLdpEhO8zx4MNIKHPNennR
	 GwPg33WkQZcvKtMkHeQ8N6H6vvyt7edWyLlVh4O8DNLTxE3UwCKCt/jutXDB8f/HNyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xUzfDz5LAw8Q2fta8H2NStNgp6LDWQ5tIQhEBiHqQDo=;
	b=s6hvhuEM946D5UUwSNLKP/7+64WkIIfQtkF0DIHlisLKy8kHTEJnLHQg4VUiSaxjJ9b0
	 eIlzrsy/gUvtziUE2cw4Vx4H4QIPSjnazS6XbuZih86eKcvgnmWNhLfs3Pn/ESRqauJcq
	 RMOZYEOOfMrX8Pww4SFGGatrtqIRTKS6XqfnWBCwCEWoHafiDzWViJnb30P1uqLyjC850
	 giSMMMcPVo3LhMBbEqpvE1RXAhhL/EhUFyCnYrGVWgT8jejwlm4KRQEHInm33H9S9JQRl
	 o1WVW6X3mtLDPnOEZmqd2jAiwFxKH2eUDdPs0p2azWfEhOflbTSUsKAT/0X1Vo1lb3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQ5nxcXs;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B018606A32F
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B018606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQ5nxcXs
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso32780a12.3
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951111; x=1797555911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xUzfDz5LAw8Q2fta8H2NStNgp6LDWQ5tIQhEBiHqQDo=;
        b=SQ5nxcXsyFLxbciMNtH1+vf3IgBjbq4UuCTaA0tlIge3Lit/7tgQo/W57MvjqN91aI
         ivw4E34Swz3ffp2El5fo+SWlL/0DIaJKoHhcgLZ9ysJfMONPIlWJFiHXZ5JkJRNBED5Y
         Iumhyzn8Hwn5yL4KLwIfyk25QtViBYFLEHu8MJROuKIEp5AiUoEbP7+ownC+QR3vkVPq
         pDK/XeQfE+JLRJYwUWCi8kx44HlYhu9VCLDbZKRCRK5JeShPGk2lRKuajw734Lhmsw9l
         suV10hbJR4nyY21/jUv7nGH/h8XpRnu3Y2GZwMTggBNz2Mff8Fd0oNmqqPODisjoLHB2
         rduA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951111; x=1797555911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xUzfDz5LAw8Q2fta8H2NStNgp6LDWQ5tIQhEBiHqQDo=;
        b=Ofhv1qquf8LY4gwmqerXNxT5H+ljSXnagTzOXj8nwjhik8UR+wrApL4c2W7PBn8Eud
         dQZodNOgOhjUOPocE2Z4BEToG72PVhF3FSTck0jme3hkLP32PM0yXdQz//XCk3HpIa2H
         d1qkPh9QUZdSsipj8WGkSf+V0KcPKXgGaLlLYazVGhM7sIk9u2iXK6rG18wW4NgGeKZn
         5URQ8Xg+McHWLKVQsRGWxv3o28T9CO3nQ8pekcjxJYTvhJdJN0RqyVmxyLrWf8N3NSPT
         a8Mm9KhvryKvs8PLXyK/IQMepeT4Y1uwsmk4J6E/s+CWmkQJYvhAo4nIAV8fdqY4n++r
         Q+rA==
X-Forwarded-Encrypted: i=1; AL+hErG4hRSWXyz10Zycki8+NLBcuHxGLoppe5wFdM9HF9H9t/tF9xAj+YkS7wemi7ZgzFsBOvJvyOWR4d/8osiGkQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+T//yYe2ftoFj6Bq4TaK8uq+Uk/vEHicIiyqQI+GvqfBtmsnJ+
	dqXK8gRzUL0FmYd93CO+h7ryKnOL+pJk6xgehGbsVlYjTBEFo8DMK+9s
X-Gm-Gg: AZFdTZcXSA9Vk95d1SkLZVDTyBDHiDphXlY4aMJBKuUE0x/czK0Xxy7mruxv6KeWfBt
	ORw5aqTqq7FgyM/U5ZDu9fbIMzzQnESB7mra7PC8Ht/baG/PNagN8xy2tjfLyp0ZYnGEtjWjbAq
	3kAyZKEkI+pMDWow4Z1iom+CODLjRGoCC3MezSQDGBzOvyyT2C9r9pc/0GJBmo7Q7mDBiR3Cc3J
	GmRFM1djCjLxNbLS23mPq7F6mbzOwrkN89apafvrigDbb+BIl/k3Ej+cw2mRedRUCKa7e2nW2pC
	cr/BJ3x0hNP6ok7IFcZsXBbJqvzFoYgldhJ9BY4OZN5Fap0Jf1SUwkOmmTVWEI4uDOK6x7xW/Cu
	UiHXFIcnitJw2lC4kejfypthRd0bHUtZeLZlpIBSMNVBZoSo2WK1oSJ6WrW5DLfK6J0W8j4agmI
	Gs5a8wvXg2F/HLAVduIMpIEaF9+LRfWc3mysJQMrDfb7lldl0f1wwZAT+OSgJF9I7NbETC5Zckx
	9YNHaDx6uxOq4eV2MiifY1DvaoM+NfpWTMsUfFdSjVWuV9l8ApjpiGtpHDe5SmAN0UB4NJ9Ya1a
	FGT77+aMcn2MteGpiJ60ka7chGN3mTpNhaNN44X8FvNqbzRHnP9dGyAYQssA+hMPg0DsnuGLRGB
	ekylNMzyFLahKUL6nfxfdNfosi6DkwaiggrEEZjtYyhrAj79ymTfL3H4zLJvhby+lEJjNpBLA4d
	K7Eo01NlE624SmhGcSHL3zpy5Fck+JeAKeqEneWQ==
X-Received: by 2002:a05:6a20:7348:b0:41d:6ec4:cfdd with SMTP id adf61e73a8af0-41f2ec85839mr907492637.7.1796951111139;
        Thu, 10 Dec 2026 17:05:11 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:10 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v2 0/8] wifi: mt76: mt76x02 fixes
Date: Thu, 10 Dec 2026 17:04:57 -0800
Message-ID: <20261211010505.625785-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Fixes for mt76x02 (mostly the MT7612U), plus one for the mt76 core tx
scheduling, for mt76-fixes. They are independent of each other. The
series is based on mt76-fixes: patch 3 and the A-MSDU fix already in
mt76-fixes touch the same part of mt76x2/usb.c.

1-2: bad-FCS frames no longer go through the station's block ack
     reordering, and TKIP MIC failures are reported, with a station's
     stale hardware group keys cleared so that they can't cause false
     MIC failures.
3:   reset an MT76x2U/MT76x0U whose control requests time out, instead
     of hanging the wiphy.
4-6: off-channel scans no longer stall TX for seconds: skipped txqs
     stay scheduled, mac_stop no longer waits on TX pages, and the
     calibration work leaves the scan channel alone.
7:   a failed resume no longer leaves freed USB queues behind (oops).
8:   the MT7632U ROM patch semaphore is released on every exit, so warm
     reboots no longer break the probe.

Each patch says how it was tested. 3 was tested with an injected
timeout and 7 with an injected init failure, 8 is build-tested only,
and the mt76x0u and PCIe parts are untested.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described in it.

v1: https://lore.kernel.org/linux-wireless/20261210001619.110708-1-rosenp@gmail.com/

Changes in v2, mostly from the review of v1:
- Dropped "wifi: mt76: mt76x02: don't send rate probes ahead of the
  queued frames". Air captures showed that on the EDCA queue, most rate
  probes still go out inside the A-MPDU before them, at its rate, even
  with a block ack window of 0, and clearing their A-MPDU flag instead
  breaks up aggregation. It needs a different approach and will be
  sent separately.
- 1/8: also clear status->wcid for bad-FCS frames: on PCIe, skb->cb
  still holds the DMA descriptor info there. Fixes: tag corrected.
- 2/8: no longer clear hardware keys when a key falls back to software
  crypto, which could send queued frames unencrypted and could clear
  the group key of an AP interface sharing the WCID. Instead, clear a
  station interface's shared key slot when its group key is removed:
  a station never transmits with it. Fixes: tag corrected.
- 3/8: also switch the register accesses to ones that read 0 and write
  nothing once the bus is hung, like mt792x, so the tx status worker
  can't spin on a FIFO that reads as ~0; set the timeout handler under
  usb_ctrl_mtx.
- 4/8: return the skipped txqs once the scheduling round is over, so
  that one put back at the head of the airtime schedule can't end the
  round before the txqs of other radios.
- 6/8: don't queue the calibration work again while scanning, so the
  run queued at scan completion isn't delayed. Fixes: tag corrected.
- 7/8: set needs_binding instead of queuing a USB reset from the
  resume callback, which could deadlock against the resume of the
  wiphy device. Fixes: tags corrected; subject changed from "reset the
  device when resume fails".

Rosen Penev (8):
  wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
  wifi: mt76: mt76x02: report TKIP MIC failures
  wifi: mt76: mt76x02u: stop USB register access after bus hang
  wifi: mt76: keep skipped txqs scheduled while off-channel
  wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in
    mac_stop
  wifi: mt76: mt76x2u: don't calibrate the channel being scanned
  wifi: mt76: mt76x2u, mt76x0u: rebind the driver when resume fails
  wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit

 drivers/net/wireless/mediatek/mt76/mt76.h     |  1 +
 .../net/wireless/mediatek/mt76/mt76x0/usb.c   | 14 ++-
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 27 +++++-
 .../net/wireless/mediatek/mt76/mt76x02_usb.h  |  1 +
 .../wireless/mediatek/mt76/mt76x02_usb_core.c | 86 +++++++++++++++++++
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  5 ++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 10 +++
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   | 14 ++-
 .../wireless/mediatek/mt76/mt76x2/usb_mac.c   | 10 ++-
 .../wireless/mediatek/mt76/mt76x2/usb_mcu.c   |  8 +-
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c   |  8 ++
 drivers/net/wireless/mediatek/mt76/tx.c       | 33 +++++--
 12 files changed, 196 insertions(+), 21 deletions(-)


base-commit: 7ec7ce74c41551aa39e0c1d6a69c4a2c66377c32
-- 
2.56.1

