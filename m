Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349942;
	b=NGSEmghH1UH1l2ylv/hxy7rXEORgfzr4XGaXlOgkkM49FRs+78WZOMiUPdUpgk7PoMAd
	 kHE3iw6+7+f2nc7NBE2KbumQ8cgGwRoc2P+h/xotqwmV65hpP51elVEC1ulY+ls9kmyie
	 n6koFC4e8p6FO6+41tpfplQihU2DIl+1hqKdafwizQIB8aCP8dHom1rSczhxulKBN26EL
	 sFtt/LOg75nWwal6Zk5OachhLFRh4l4nuWzwn2ejkJPNlZM12yZsX5TWZq9Gm5UHdOyJG
	 3IPi+H4MPvmH3swZ3JfRKm+TMdjnuvyMUDuH8ZvdzylxF8ZyBpsiwYgrqltGUnO6p8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349942;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gkZwuCpYW+PKMYh06so2wTN16p/7x5nruDaB9wjIzcc=;
	b=XDo+okg2N6DCk2vUk+BKVoCQFPkiDHHQdYne4tHRcujXp/sGSQEK2flfFNAcDRu+D7M7
	 mIotVHznLON083RkDs6Kqlrfsb9Jl00NRhaT0arlvVSGyyvqapMrZkCssPwRkZME93cO9
	 gbTooqmOpPtckpxnTPeEMIBYMXW0HtMjD9m32UWZA073TVa/+wZVavLLIM3B4SDfsKU5O
	 9i/02OI4XfRCb4qBJLq2Jt6kej3n+yVHWS4FokGq3UifCa5bv0x/3rR2CpnA9PP4wxAK4
	 07KqgqSAofSJy7XihOA0i4Y3KhqSzdUSf/EuYfgqQRF/T3Y99puc9BuuIr9ZiFjU8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=iFZZ3+eI;
	arc=none smtp.remote-ip=95.215.58.45
Received: from mta1.migadu.com (out-45.mta1.migadu.com [95.215.58.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D89606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 02:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68D89606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=iFZZ3+eI
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KlMbsEvqbbJRXypJVvA6gJVcgeqWEAy7elOMDgf3tWc=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796349939; v=1; x=1796954739;
 b=iFZZ3+eIB1vq9hZ0j/1n0mOMGryXiaNxs/bQppZDhcwr0EupzW6iPhi+q0PMH65weuwrhaTD
 9mvGoYPjkVd0JUxfJJDAgPwAG4DE3lGnycLgbKjLKZuDZol3EqbKbjoD75aw6irTuaMGbYghggk
 s1YF7jqjEz9UXJ+m31Jf2m8xuwUx3a5XBubbUCrmm76Uvn/mCFdAUhyBYEomlDX2HZ69dyA+dm6
 RfnEwnnx6rVyg5gqxF568ZKHk1jGWq+JwcV9GSGROPrA8wpG+PU5PA/aRXXY+RcgwPrGh13scih
 ZjjeuhyZ6x8q0WGjeVpze/2WJ2vHpqUP2xaSzHwYanXMQ==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3938d0ba9836718d;
	Fri, 04 Dec 2026 02:05:30 +0000
X-Mizu-Trace-ID: 3938d0ba9836718d
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH wireless 0/2] wifi: mt76: mt7925: fix throughput with firmware 20261126
Date: Thu,  3 Dec 2026 19:05:16 -0700
Message-ID: <20261204020518.10166-1-lucid_duck@justthetip.ca>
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

MT7925 firmware 20261126, now in linux-firmware [1], handles block
ack sessions itself and reports them with a new event the driver
ignores. Throughput dips every 15 seconds, and download drops.

Patch 1 stops the driver starting block ack sessions of its own.
Patch 2 sets up receive reordering from the new event. Firmware
20260813 and 20261016 never send it, so nothing changes for them.

Netgear A9000, USB 2, 5 GHz download in Mbit/s:

                      20261016    20261126
  without patches       268         150
  with patches          274       266, 271

USB 3, PCIe, 2.4 GHz, 6 GHz and AP mode show the dips too, and the
patches remove them. With the patches, upload is slow for the first
few seconds after connecting.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=15110556531baf9ce28f4f187a4d29d0c3dfa081

Devin Wittmayer (2):
  wifi: mt76: mt7925: let the firmware handle TX block ack
  wifi: mt76: mt7925: reorder RX frames for firmware block ack sessions

 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |  1 +
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  2 +
 .../net/wireless/mediatek/mt76/mt7925/mac.c   | 10 +-
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 94 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   | 26 +++++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |  2 +
 .../net/wireless/mediatek/mt76/mt7925/usb.c   |  5 +-
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  4 +
 9 files changed, 140 insertions(+), 5 deletions(-)


base-commit: e9870f87c430214438866c8266e143c940c6a15e
-- 
2.56.1

