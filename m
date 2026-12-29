Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554972;
	b=OT7OBBF5qOrBvwAWRvqUZdjF5/Mo4uXzFqwMPiTb4fphlSwkGCtPrdygV6FP1kt3/r8H
	 c5VFGl4ji2+JygW3Zoyq8UkUFKVLTSC37tv1Emo1fnmnNexMzhlO3U48kyUsFGnpynj7h
	 01JAYuwmmxlvW4cKjDGGPFTjw/0tx/+0RRnNAFBaQNEwXxeUqu+vyGvVA7Fivi4YN9Mfv
	 0++IBf1aC/MBfrKDFs4wzWHyF7QBd4aYxiHOCLVwIWf+ST1joOdu6wys81+R/P79XvjkI
	 AN8c7sbhMXB1Euj9Hadh3+i4HHer4jvoCUWWDoouTLh1goMjlah7W6gME5kNozbOC8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JQJkjKivA1PugenK7EzC26yVy399w3vwvl2+bBHPBbY=;
	b=dEEXgTWUv7j6hpEvnpMeBGHmpToUtcvqC+Hxw70ns2ztpYMZfeL6JF7k9YKIC1KRy9X/
	 eUo1bX7L7zpCIW/7/3/+9MTKct3t6MMiTlfV4aHcu9jJuR7Wm7TwSWqer1/svUAag8QBa
	 JuKjMy2OnSSxz1bTJeRoC7mOonGZWVM5HLn5gKPxkDVefuvVwMiRvGI7eg999wC6Z9Doq
	 gHR3ZFFAC2k2uaAWE633QSpsJ/VCthHUqAiy9zZ8TwAAImDuc3vy2cUMILvWFiB+gsYLm
	 uId/m05nuhCQGV5JZjXtv+23oKCuYrSedO+qSrkQxJDUIvrHS12zu9orn69fvbPourQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl+OHJ4o;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EE5606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 14:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5EE5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl+OHJ4o
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so44614265e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 06:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554970; x=1799159770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JQJkjKivA1PugenK7EzC26yVy399w3vwvl2+bBHPBbY=;
        b=vl+OHJ4oLWRNFYoo935HW4LO2YHcci+6tdj2MnyZYIcADVgun6tnGekeC4RzrBEgEq
         ZqOq1uf5AfGpCBW16EOFWWdeU6ErFAw8+X84Hg/PmjxXK+WzNflyJdfWD9oWygIPahRs
         PeSo4OyUWg9LCWOnvaB7MuBF9ZT4mLgJi+xpJYGW7MVHnVCHvn26+r8PDD6Nk9ZFmuRE
         nhATAZHTZuJY5sXffS0w1rTN7HGdLHCP/8rE92WB2f/1WDHlXeC3sPZ5Zuo2wmd8F5M6
         lpBRVazarHbea2PQWPL5AL1uwD4Eia2ZQyZrgCvZEbNEH0263saqE0PD1PsFd1UM1Dk1
         DZTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554970; x=1799159770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JQJkjKivA1PugenK7EzC26yVy399w3vwvl2+bBHPBbY=;
        b=iNxr5oKwoO3uMmoR5ZUslPdkX4GqqrSyju3yvrtViRe0HYAMDitSkV72XgUBS0jpCG
         jy/1z6z0m1Xt6k1+yAS9SmOiQrTbx9Argo9j9zR6scgQ5uvBB7Vp3M6y0mqANDrX5pEM
         S28TrbCE8uEsjVeMMq4wabsbGIclaxQ/2Bn0Uc2Qvb5rGKsIR9eSyT0QX9EySuwHbuJb
         yTC4e3ASy6b9OhnVXh4bOp4l8oESzfErM1Y83oDLvkaowR8Bo72KsxdiO4mzTEbenJC2
         WEtAbcrOwzlTJLYiBV/fPK7VC2xnavOJ8kUo0SOgtv2uMBwxskGM4QGQmV9kPx61v2zc
         V8Wg==
X-Gm-Message-State: AB4q+uFBdS6jHfREJjqQ10SYimjcVFiNmDYH0snoUJ6c01cMnQiuOZhQ
	dKgIHbqFVGTxLwrOTRfbL00/Q2pIHDRcZFZmdJBr1r0WY5ps42QvY3w2
X-Gm-Gg: AZFdTZen5Q9VEdwvVSYQOR6txjijshiE8Fht8dbyitvYjhu2FC65/f7Esxybv6AnRDr
	5MCDoRn8srIjZZaLrgjv9oNuZPsy4OHCdPAsyVVXKTblkYGUdos4ZZYIXulkRkFzU9voOFNFGTH
	ils8HFXKrvP297XcNnXoLOngKpF1HT2OY2NxCL5e8q2J/hR5RLL33gEKg7QpVzsqz8rEl3k7cv2
	ci2ZJV22KllclKsHJhUehZjyFlea7BcuDEZeainQyG5n2QYujBrP9fpUYFfW/69alH7bOGdlRi0
	sXKSYfwWnWeWIgbG41/zjv+orEVktwcgJsjjPm3S7nHOOgJC9E/jENj0RskAcgWFZpXyk8hqysp
	RghwWcHpAX7vX3bX01vRhqJV0wq+RTOZIGstQA+O8NkvpIaNU/5yXbt3qYg8lRqZtyW73BLDRif
	R22fO3KdgEJIV0FlEzEiDjmZFCy/mMPGDqKWT6qhuzq4epy+i6W4tnZn91Bt305+WMn5qY/Mxgn
	//XwCTvIeddWqRPn7FSL8dJlSY5JNor12uT8ojecjWUZxvIKySNFOEIiNHeiUIAk23EkMAQnwM+
	9FykADiDmsZ/fc5EBQOW40Jo5OMA6gkfRRQeg/Mvh4TKLBeOsrZ9QMievdIHtOBKwv4GNeZJPGc
	=
X-Received: by 2002:a05:600c:4ecd:b0:4bd:c862:b807 with SMTP id 5b1f17b1804b1-4bdcf8ba12emr344234605e9.8.1798554970178;
        Tue, 29 Dec 2026 06:36:10 -0800 (PST)
Received: from malek-lenovo.lan ([2001:861:8c82:e400:1fda:3a8f:1f8b:614])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm69513228f8f.56.2026.12.29.06.36.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:36:09 -0800 (PST)
From: Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	abdelmalek.amirhassen@gmail.com
Subject: [PATCH rtw-next] wifi: rtw88: 8822ce: disable PCIe completion timeout
Date: Tue, 29 Dec 2026 15:36:06 +0100
Message-ID: <20261229143606.30022-1-abdelmalek.amirhassen@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On a Lenovo V15 G4 IRU (Intel i5-13420H) the RX DMA engine of RTL8822CE
gets stuck within seconds once the platform enters its deepest idle state.
REG_RXPKT_NUM (0x284) stays at 0x00080000 (RXDMA_REQ set, RXDMA_IDLE
clear), the RX ring index stops, and no beacons or C2H reports arrive
anymore until the interface is restarted.

The device logs a Completion Timeout in its AER Uncorrectable Error Status
register when this happens. Disabling the completion timeout avoids both
the error and the stuck RX DMA, without restricting idle states.

Commit 9ebacb1e7e75 ("rtw88: pci: 8821c: Disable 21ce completion timeout")
fixed the same symptom for RTL8821CE. Do the same for RTL8822CE.

Tested on 7.0 with the screen locked and off. Without the change, RX got
stuck within 6 seconds in 12 of 12 rounds. With the completion timeout
disabled, 5 of 5 one minute rounds were fine, 2 of them with this change
and 3 with the same bit set from user space.

The debugging, this patch and its description were done with substantial
help from an AI assistant (Claude Opus 5.6 in Claude Code). All tests were
run on the laptop mentioned above.

Signed-off-by: Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/pci.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index 6e715f67c..5d1b7470d 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1526,8 +1526,9 @@ static void rtw_pci_phy_cfg(struct rtw_dev *rtwdev)
 
 	rtw_pci_link_cfg(rtwdev);
 
-	/* Disable 8821ce completion timeout by default */
-	if (chip->id == RTW_CHIP_TYPE_8821C) {
+	/* Disable 8821ce/8822ce completion timeout by default */
+	if (chip->id == RTW_CHIP_TYPE_8821C ||
+	    chip->id == RTW_CHIP_TYPE_8822C) {
 		ret = pcie_capability_set_word(pdev, PCI_EXP_DEVCTL2,
 					       PCI_EXP_DEVCTL2_COMP_TMOUT_DIS);
 		if (ret)
-- 
2.53.0

