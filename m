Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060059;
	b=XjRbyT0hfMSblug4NTrgSzoGlfXQ2N2MOZYP+6cjlcSlzLDX0VAz8hFiIEuFbYUR9jp6
	 tucAEQuSJ2c8nol+0WpMmLD1G/QDlbpByQSZ6nSxuIvYld2jWwVC5ca/HxajP2gVqqCKq
	 C9YvSW+j93rjHYDJMwwBzgoa3A9g4lgjGZLbX2LlMxRqY/PpTlTo571NDZweSGAkvaLzS
	 8j90QaeUmFdCtkq70ugT0CgGR2iN7Xd+5ZfVVRTzlrBUYXARtjgldOjxrx1yIOFoLAmuP
	 fGpC9U6SfkwzQ/wYdoL5etOOUWXRYD6520xQM3CHg64O5AY3Miy8Mv5WD/NhihIfeyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Al0EjfZl3MHf59c8huSkGPBcdnyYiW0dTNMChSymcLk=;
	b=P1NUh1tn+9RY3zA/FuB3BERCiZ0G6raAf/EA+Z5w/hBbNjD5n8SSmBo283tQDtMyVJxY
	 LL91/+JNVjKDPcbpsLfE7WPvZMkMnDtiHyJC5LGD13v7Sf6GBwN453xwDx29IBW+0Pfsi
	 aZL80UZIsZapqG3Zou5+/JVJgnS7H0ZmZ1bi3OXklmIGxYt6+e/3TORUDULop8YlGipMy
	 2m4XDZKI5lM9wtlgDZCxzrZxquJRLbS8SPO2HEsmYdetzfjt2wDkLp8OTL8FOUNzZsbBs
	 AXgrkHYpAxYHrNv/6487HS+ml2sjUiZsVWOaXRPbj029uJxZSw3BLl0N724lS3jtIbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPDBJgs9;
	arc=none smtp.remote-ip=209.85.210.66
Received: from mail-ot1-f66.google.com (mail-ot1-f66.google.com [209.85.210.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03ED606A325
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 17:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03ED606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPDBJgs9
Received: by mail-ot1-f66.google.com with SMTP id 46e09a7af769-86156cf8a7eso8306029a34.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060058; x=1796664858; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Al0EjfZl3MHf59c8huSkGPBcdnyYiW0dTNMChSymcLk=;
        b=vPDBJgs9xQmSgxqBvwzz6TnJwX46/n105lLSMAgzRDGgEhJtZdUk7IVC2KEMqK4dF0
         AvrRxcAsSWUMgNm4akRGBqcvM4ckaSHjDny7SD+bpmdFiOXBRktiuSRbu9bczBbrT0LY
         Yt1o+qXXK2Fy4qADemX+Wr9XJfBNTR/JS0MOtxEf9dL5AXuOfjiwWSnx556X9AB2m3jX
         zpd62JOyekLJ7fYwpVQY2JMvZFzuvMKXONAoey7wpNJyqoLLkUKWw3Al4j9kXhzocOmy
         auxnz/0Zv63tOLr4ap2EvcHoVJYP2xQnaxJXfLhCtuaWGvRmFYBEfJOaX1jZTfi6rdBR
         yHCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060058; x=1796664858;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Al0EjfZl3MHf59c8huSkGPBcdnyYiW0dTNMChSymcLk=;
        b=AOiQrOz6bvAJXwW7xCiG8HI3ocP+Ayufa+YYjXOP+7rxPJ1qqHTjJqJxka278NY+SW
         OykiYBjGdueyUVCm8eYx578/TZ0fDFVtOeD7cdx61ZUYYagPaumu5oJOIXhn6oEMIpyG
         1AWd+aYbBjSu79Y7W/liJaDQcnfpn7/JZSqr5gnH/9RWNpF+r/EZL8JohxlsmOh7lSPu
         GxrytRmpenIrcRq0WXFSmAajEcV0WU60cUS61KbtXjRJoD5oJj0Zv20rqK2PJM5quUuk
         +Wyk5OKrvHykE0Zdc9f1IVV1JPRVoLHurrHg8owt57Qd8J/AiYB/qH+8jk9C+LYmLkoJ
         Ct8A==
X-Gm-Message-State: APuU4Z8mZA2JL8AJgwQaqqzOyuPGtmCpiRDCJoMaAzsIj3p73Ep2as0V
	FUnmImXhtF6ytj4VqST81Bjgnu1wiPdip1Ao0LhwQ/xP2aA5iLt2DWpr
X-Gm-Gg: AZFdTZdif+InxlFLfNl67p40BM3WDSVA0xORbZOc9RHDvlTUn2jaG8kersgpuH0SugG
	ddDzAA1Q0gALzSXyvbTyKZxNEQAauTGnEhtpRwkCfEtoyuL65w8dQ7xIm5y7eE7oE6u6OOHNIZK
	IR3sbAJkmhgBBHSUJoCgkv/WqhTI3lpa/F9Gz9mp0akZ79kQzPAaHiXps1mFvc6o3gK4r1VJXfs
	f8/nY7zSCsPyNN1p0RqWe8sloSAt45bb6s+4P3iwlNZUKMXCUgaNmGBU46ZjpI5lRXGSNXKowFa
	pYdbXO9MJlWVRvIWrih+kAi30CZ2zVC6SscN+Zb4Fk3D7N8HuifMUEeEgTxWCyrl2a7qZ51B9v+
	OZX/+dfVB7QwP9KOhz+h4N8ODMPCmuSifhD/cd/UVIRWda3Z4+Z5+oRwuNaZimJj5HkULCKbxlA
	uGJvlsNdyW/u9KChDZlJznDwroXFB/aEse7gXDYUeqLx7dVI3NRgrSFaVxkJSrUbSnLnySRQ+uk
	Tbdpx74s492nr/eVHByUAhiTtRrWxz1pA04o+WTDn/SdECWuXTDbuLWJXuWmdvZFg13U1L8dWQx
	/LKx54rvKqzsvp9Yt1Rlxk26BCQgnJ7AxcTjwPRXL2gaFvO5W/MBQq8ThUc/2zqta19+KCocy2d
	9jVZ/YR32MP/nvuuv7Us=
X-Received: by 2002:a05:6820:7083:10b0:71b:7a73:de5d with SMTP id 006d021491bc7-71b7a73e5d1mr8953048eaf.17.1796060057886;
        Mon, 30 Nov 2026 09:34:17 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:17 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH 0/4] wifi: mt76: mt7663s: less work on an idle link
Date: Mon, 30 Nov 2026 11:34:12 -0600
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBtoO1DsVcSPzmQa0FYSlYF49
 8HeBd4NxipskNwNypeY1ALJhcbBtOQyMwpBchB9bEMIHepbT0ZbeKVa8NztUM6blBm3o2vRSCo
 KrYwT++ipp1efMzQOduWPfP/VMD7PD4ocXDh6AAAA
X-Change-ID: 20261117-rbrue-sheldon-upstreaming-mt76-sdio-idle-ce020d9d39aa
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=3185;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=w6npckWZH/Sbhi9xll6eK9zEiyPAbiuyDPuj1udbaaI=;
 b=87MZKPmR+WL8aqB+oXPIJiCcbvz9O3lOq8yEWRE4Ctki9JUQ8hDmpqY71ZXa9H5t/nd+93vF/
 jRQUOADCf27AntA3VXJzY8tEvCjVrUWSS07QsvHloy6cauiAkQAldHR
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

On an MT7663 SDIO module (mt7663s, an Amazon Fire TV Stick 3rd gen,
MT8695) associated to a 2.4 GHz access point and otherwise idle, the
SDIO host took about 6200 interrupts a second, and the CPU frequency
changed about 90 times a second as the FIFO txrx worker kept waking.
I found two causes, patches 2 and 3:

2. The other-BSS beacon drop that mt7615_mac_set_beacon_filter() turns
   on at association is undone by the next configure_filter call, so
   every beacon on the channel reached mac80211 (about 300 a second
   here). With the bit kept, it is now set only while associated and
   cleared while mac80211 asks for other BSSs' frames (monitor). This
   one affects the PCIe parts as well.
3. The SDIO status worker was woken on every queue pass, with or
   without completed entries. mt7921s shares this code; I could only
   test it on mt7663s.

With both, the interrupt rate falls to about 3600 a second (and the
status worker's wakeups from about 1100 to 200); association, ping and
a 40 MB download behave as before.

Patch 1 comes first because patch 2 makes the beacon drop stick: the
count of AP/mesh/IBSS interfaces that should turn it off has stayed 0
since 2021, so without patch 1 an AP brought up on the same phy would
keep dropping other BSSs' beacons. Tested with a NetworkManager hotspot:
MT_WF_RFCR bit 11 clear with the AP up, set again after reassociating as
a station, and debugfs refuses runtime PM while the AP is up. I could
not check the AP's beaconing from here (no 2.4 GHz receiver at hand,
and the world regulatory domain doesn't allow a 5 GHz AP).

Patch 4 came up while trying runtime PM: switching it off through
debugfs left mac_work stopped. A related question, without a patch:
with runtime PM on, mt76_connac_power_save_sched() cancels the pending
mac_work on every activity while the chip is awake, and on this idle
link mac_work then never ran (0 times in 20 s), so the survey, MIB
counters, SCS and the tx status timeout stop. Is that intended, or
should mac_work be cancelled only when the chip goes to sleep? mt7921
and mt7925 have the same pattern as patch 4 in their pm_set debugfs
handlers; I have no hardware to test them on, so I didn't edit them.

These patches were written with the help of an LLM.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Ryan Brue (4):
      wifi: mt76: mt7615: count beaconing interfaces again
      wifi: mt76: mt7615: keep the other-BSS beacon drop in rxfilter
      wifi: mt76: sdio: wake the status worker only for completed entries
      wifi: mt76: mt7615: restart mac_work when runtime PM is disabled

 .../net/wireless/mediatek/mt76/mt7615/debugfs.c    |  7 +++++
 drivers/net/wireless/mediatek/mt76/mt7615/mac.c    | 32 +++++++++-------------
 drivers/net/wireless/mediatek/mt76/mt7615/main.c   | 28 ++++++++++++++++++-
 drivers/net/wireless/mediatek/mt76/sdio_txrx.c     | 14 ++++++----
 4 files changed, 56 insertions(+), 25 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261117-rbrue-sheldon-upstreaming-mt76-sdio-idle-ce020d9d39aa

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

