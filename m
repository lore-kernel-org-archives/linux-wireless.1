Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425576;
	b=o92sFOIdv5qwoFIpmMe6Mw3FED8cLlIbdxoKcbNHiBwuH8nBbCz1hc3hJLXWLLDw2com
	 SqmebvkS8yu69OaAfjegeuTL6T/Bsp/YUicG6kZxohdX5aT/Ghz+eKinZ+Fqif840JET9
	 4votTgi0LUu2ssffAPF9cc3zV2WO16UtHMtewlEG4ZeeOB5XAOUMAu9H4rVo4QxISJo/8
	 38iaFomHSconH/NtSVT3d6d5bSGjO3qGsEdo65QsRTURkVgtBJwhUx13aGYfzKV/lsyg1
	 RGtARK/E+PJNekDHMSgJiy4pE+n47xzt/+/8TkcdUcJr4ogFifOqEKFNwXf8yElBu1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425576;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8h7W3vBsE9MuZTAMRSThQbkCoCoWuMK/0nVwFpfDnsg=;
	b=fmu277jbrCTo62HRsE/nQ7P/MyL8J2/TP6gkPG+m28jDSuahqR3qpQEylpO0q/2wi+Ho
	 05f97q6KaN8Kj9X9Im/OuyMtzKf/0knexFQmcDdrE34cAw+Vw0vPZrFy9sx2mPgIfLf2U
	 heSdrxS4Y/xj5CLU47pwPyb8u0KzgEZMvE2lmAXd+Vfm3IJHOdcrVb2O2oYQc68ZEPcVP
	 DGnMD7FW1y3tZ9l1stJm+pSlQ9gryDsrAdA0ipqVvR1bWFPN3taSHg4gCxSRQn5n9aMnW
	 M+HBsQ7XTWmKPSD+hR1EKrmyv2zFPNXwRgT4xqgsA77dbWKqNbo3shHK6oyGnZ3zmrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=GUHvLZd2;
	arc=none smtp.remote-ip=91.218.175.181
Received: from out-181.mta0.migadu.com (out-181.mta0.migadu.com [91.218.175.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C90606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 02:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C90606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=GUHvLZd2
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8tU2UkykrDIzAsa2bjhd0qd7G+ryRgrsNJ+v5MlxcSA=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798425573; v=1; x=1799030373;
 b=GUHvLZd2f0L8Llg1cPzwJRUxsOXOzY2iZQqHyFMr1sE9G8BuISBs+W8NW/lpMicB6k0DGiah
 bdUDbwhWzssnDH1/geXCLC4Aa3ZFRdrR2sP0/p17IvCEJ9MnvYbXs8IEm6nwEhYVzfCSKEmYfQb
 HXrJjx5PhN2kz/YVL7MZB8yw6/FJgRfb5y4ezvHa95i97iygypsZU4ixu3UmuvpWQMvSO9QmERa
 WWLtI6oX8tGkhjAsvu+FQvIeZj9vaMsNcMwA8hQLKspKIbbHSJDPVgJqXINwO6ETJim1b8TfXlx
 l/F0wIEuNKxp47nJEj+1zylBqAVGbmieyMa5YDhcVzdDQ==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0f56a1bb7da4065a;
	Mon, 28 Dec 2026 02:39:33 +0000
X-Mizu-Trace-ID: 0f56a1bb7da4065a
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	Zhi-Jun You <hujy652@gmail.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH mt76 v2 0/2] wifi: mt76: mt7925: fix throughput with firmware 20261126
Date: Sun, 27 Dec 2026 19:39:21 -0700
Message-ID: <20261228023923.88006-1-lucid_duck@justthetip.ca>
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

MT7925 is slow with firmware 20261126, the one now in linux-firmware
[1]. It does block ack by itself and the driver doesn't know.

Patch 1 stops the driver doing the same job twice. Patch 2 puts
received frames back in order.

Download in Mbit/s:

                                 without          with
  Netgear A9000, USB 2, 5 GHz    156, 170         265, 266
  Netgear A9000, USB 3, 5 GHz    587, 603, 603    815, 825
  MT7925, PCIe, 5 GHz            360, 384, 407    723, 788, 798, 808
  MT7925, PCIe, 2.4 GHz          40, 91           300
  MT7925, PCIe, MLO 5 + 6 GHz    225, 575         970

Upload is still slow for the first few seconds after connecting.
Firmware 20260813 works as before.

Changes since v1 [2]:
- also check for it at start-up, as Zhi-Jun suggested. That gets rid
  of the one second stalls right after the first connection.
- rebased, numbers updated

[1] https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=15110556531baf9ce28f4f187a4d29d0c3dfa081
[2] https://lore.kernel.org/linux-wireless/20261204020518.10166-1-lucid_duck@justthetip.ca/

Devin Wittmayer (2):
  wifi: mt76: mt7925: let the firmware handle TX block ack
  wifi: mt76: mt7925: reorder RX frames for firmware block ack sessions

 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |  2 +
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  2 +
 .../net/wireless/mediatek/mt76/mt7925/mac.c   | 10 +-
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 98 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   | 26 +++++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |  2 +
 .../net/wireless/mediatek/mt76/mt7925/usb.c   |  2 +
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  4 +
 9 files changed, 143 insertions(+), 4 deletions(-)


base-commit: 238127baf88779c7d6c4656baca0882affd8276d
-- 
2.56.1

