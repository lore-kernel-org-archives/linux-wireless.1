Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911174;
	b=ruRA9HcrTmIsSCnMzQQ9QHFoBpNcSDW0LiYqVQOL8YVUcxYFh5miyWEtSpG5qPVtrWzt
	 XHvZEsr4THiGxjx2mJ2L+R3g95H69ipCKQQdRlivPfxpb06p111W7ZkeK/iEHT39b4J3L
	 X+aW2/uZsHRFJlyexivYNjtOESzsBGjw475Qw3C/tV401g+fUoXEgBoPLdiGIDuLH+PiM
	 F/9tGgmCAtUyvTjU6xRioUNDv1BgQ2kydvMNSY880CIXbVXNlTHknTauwPq0QaubWfZzK
	 NSYsKHZXcZdHH+VLBMA9+ni3z3fo6iaIKc6ErcoTYyNwDh61HOrgWTBn/7uOu65YCaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fwxpqqrmxXJbSQVE9sCzlUiL3m/qOOfOwtPMph1pbiY=;
	b=JB8TrgxXAwGW2sS04XAFZSyl149RHtvKL39iZEh83tliAPN/Jm68cS3O+6Ba2cpkzjGp
	 0gHBFSFRNvT+J5E6R8adbkEC2OSomOiCoIpcTyrj855LPu5YCDmCwzcwJ2nPGbcr9g5PX
	 xamcS/0e4OvAeifmix6uvb1WBQ2WoX8r3/qLU/qEOm0F0YgwiaszWCeIfNZSm8mvvFXgj
	 2dSSBaTxr80fGS6S32JopjUB9YoXOtZP2Oocs3BJLYKM3FmDoR+prFj28U6jcNI76Btcu
	 OcTIXop3ZK5TavS3I/bRRmJZ3p/s5yjsdBC9U/rlSKLXr88lXsb22ynollhD7FBNOlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMD4xyjy;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037DE606A683
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 17:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 037DE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMD4xyjy
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso6080003f8f.3
        for <linux-wireless@vger.kernel.org>; Sat, 02 Jan 2027 09:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798911172; x=1799515972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwxpqqrmxXJbSQVE9sCzlUiL3m/qOOfOwtPMph1pbiY=;
        b=dMD4xyjy+/3FM5AUkgCNmhnVj1NFPZHmk39u7oHNBW+m/S2kXF1qilpnZqLq0EViBw
         A+PVcGFNRDDuKFEGTLTS9DSxuR9FfWgzoW+aI5WjnASjhz3xiW0Qinpd8UhlE6NQlqcs
         xGFxb5PBve0/a0Vbpch0+WNgmdWskFVTGg0Dr364ut2J8iStbQnU1xutkFSFw0+Pu/uw
         FcBigDMwLO+4xmRM2+iwGQ8hB9rSjDkzNAIurXpxByKeSo1HEanr5GPSEvTZdZQZac6Q
         duxjrejC7JLPhTjOfjaNnnnlomxDAVffoH9d5wp9JWI6B7BGLJByMeR0qBfYKwNEh+tq
         NcOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798911172; x=1799515972;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fwxpqqrmxXJbSQVE9sCzlUiL3m/qOOfOwtPMph1pbiY=;
        b=PPnSvrE5FQiLyUECo4BRJ6xJfsrkwR3o9MwxMVDOMHGg3M556aTVBSYiPaBbeEzL76
         WDiTl4AT8+KFBCig0om2QNZhlkYdMmeS8nxRr30w0Kql1rAb8UWl9yCG0ASDjkVrW9fF
         ntPUKavPFRjVj1lzwhWaXW9kOauUKLAl2FlhoXmNuwRoUnffW+RYY01dmtaArsble/4U
         ZiZctSoLs6WDKUjBCuFLURfXGp+3r3xJfLZGjJlK/W+3XQJFZ24XeMXrpSBsREtLZDy2
         4b/iGoIJ81txlw9fd2HQmD11uZ+w3id0l0E0o+srJcx3spETaXocPhv7zDQ9hmN4n/Vs
         oQug==
X-Forwarded-Encrypted: i=1; AL+hErGgixuSZlygraugpVbA+0UqQyhsh8hazqVLPJ5pdeQ3YDhYFIpnW8hIU7nNF5/LLezD5QTvJyyZZcCNhDLRnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGiJ1idJI3Jyrk6OlMCBe883jcaHjqhdIh7o9Xeaoq3cdmGgj9G
	0NPA7xS7r1W4M8BMO4JGpdO1l7U+xCPALeyV0AnqEP4i65LjvJp7qC/q
X-Gm-Gg: AZFdTZcDt5ANGfNSS8S3Ar3vhcAmltPcJH7DWbuCBiHQE2yUBuv3ODbUwkYQvjSAJlc
	rrPulNxprIbNv1Fvo+GCj3reYkXCjzonMIJ0g0/SHwOQA8GroLpkCGWE3hgClpWvbUbiGGBiOE2
	utafaHyPX91zgWVtuUuc2POBEXh1rKZy3thJViYT02O5VMrMGEId3mu4C6xxLXlsIFZ642fNkcd
	pcBlC0ErSPj7OAcSNf5eB3+a3tpB9dOPqOGa68sSEeS2BTZ+R1keriLyNdTDDa7U/27KLUe1cOd
	TyO5CEFf94lRKyRqxcr4POFlZYOAvBDS8QRCbBOK5ciTpqWBMY4XJNIb6xuwGbv90dIvDUyxMlZ
	LadD5p2i9Bi3+5BRYMm0Os0vQ2xGZEH/shD2fCrkNiCOwdmUA6sFm+OaOQIzR755mYehfwHDU4b
	LPh79kyq5pUSsYoNlP5pV0QdDhRrmtNVYn00FyMUbtNE+WTgTofV/+1y84HruUlaqqBoYvhzLtC
	u1YaY2zb4TdpmeGCGXx7rdVjlIw1einYO0z0iL6IGiYe7iq4zq9CfgLJKDqRPOEWbf715bO6rxF
	UFgRzeISpziohvf/cNGK9dztZtxG4T+ayrhG3PRkYrsr1rvZdYaXy/OVMHYOdePqxlgOA7fBe2B
	yZ4KOxK42A+E3MGHAGm31G+MUVUGQRBQuGowQcNup94z6u2aLcq61rjuven6kNloyHM/GI20XI0
	Fs+S2kadLY2QeUUIircNf8vSnJZK7PaydM+UM8MVTF/0kzJ+U=
X-Received: by 2002:a5d:59c1:0:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4effbcc9eb6mr52766365f8f.36.1798911172281;
        Sat, 02 Jan 2027 09:32:52 -0800 (PST)
Received: from localhost.localdomain (89-92-160-192.hfc.dyn.abo.bbox.fr. [89.92.160.192])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm78760222f8f.54.2027.01.02.09.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 09:32:51 -0800 (PST)
From: =?UTF-8?q?C=C3=A9dric=20Nisio?= <cedric.nis@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	cedric.nis@gmail.com
Subject: [PATCH mt76] wifi: mt76: mt792x: flush the interrupt ack before the RX poll
Date: Sat,  2 Jan 2027 18:32:33 +0100
Message-ID: <20270102173234.767-1-cedric.nis@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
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

On MT7902 the last packets of a burst are often delivered only when the
next packet arrives, for example 9 ms late with a burst every 11 ms.

The IRQ tasklet acks HOST_INT_STA with a posted write. If it takes effect
late, it also clears the bit of a packet that arrived after the last look
at the RX ring. Read the register back so the ack is done before the ring
is polled. The read usually takes 2 to 5 us.

Tested on 7.3.6 by sending bursts of 80 packets to an MT7902. Without
this change, the last packets came late in 39 of 1631 bursts. With it, in
none of 1584. The late ack is inferred from these tests.

Found, written and tested with an AI assistant (Claude Opus 5.6).

Fixes: 5c14a5f944b9 ("mt76: mt7921: introduce mt7921e support")
Signed-off-by: Cédric Nisio <cedric.nis@gmail.com>
---

More about the tests, for the review:

- Setup: MT7902 (14c3:7902, mt7921e), 6 GHz, 80 MHz. Bursts of 80 UDP
  packets every 11 ms. The readback was switched on and off in turns of
  2 s by a test module that replaces the tasklet, on a CachyOS 7.3.6
  kernel.
- Throughput is the same: UDP 514 Mbit/s with and without, TCP 473
  without and 478 with.
- Cost at about 80 Mbit/s: the read runs about 3800 times per second,
  which is about 0.9 % of one core. The poll starts 3 to 7 us later on
  average. Power use was not measured.
- This exact tree was only built (x86_64, gcc, W=1), not run.
- Other chips that share this tasklet (MT7921, MT7922, MT7925, MT7927),
  driver unload and suspend/resume were not tested.

I did not see the late ack on the bus. Can someone at MediaTek confirm
that a late write to HOST_INT_STA can clear a newer RX bit?

An alternative is to look at the next RX descriptor after each poll and
poll again if a packet is there. It left no late burst either (0 of 881)
and needs no extra read, but it is about 7 lines and covers only the RX
data ring. I can send that instead if you prefer it.

The same change is proposed to CachyOS:
https://github.com/CachyOS/linux/pull/32

 drivers/net/wireless/mediatek/mt76/mt792x_dma.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_dma.c b/drivers/net/wireless/mediatek/mt76/mt792x_dma.c
index ab9091e..fc03766 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_dma.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_dma.c
@@ -39,6 +39,8 @@ void mt792x_irq_tasklet(unsigned long data)
 	intr = mt76_rr(dev, MT_WFDMA0_HOST_INT_STA);
 	intr &= dev->mt76.mmio.irqmask;
 	mt76_wr(dev, MT_WFDMA0_HOST_INT_STA, intr);
+	/* flush the write */
+	mt76_rr(dev, MT_WFDMA0_HOST_INT_STA);
 
 	trace_dev_irq(&dev->mt76, intr, dev->mt76.mmio.irqmask);
 

base-commit: 238127baf88779c7d6c4656baca0882affd8276d
-- 
2.45.2.windows.1

