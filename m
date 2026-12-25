Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221223;
	b=LVrwuxTAtATKzLnLPcIObVeI5vrsSQmTdQDDK9CdOUcaZXRPQ3StSEVvMDPiNiVNJUpv
	 oeulBqHhI2NutLb2Uo2cJhNulILs8XF3B9yY1ss7Y2CMwkbbUr18rSNabEacpZKfO6VN6
	 fw1RZXcMt51zMfD54LrZ5hY0o4HeSJDwkRDZNuieGS99itLkTM7TKZ0tkYs2zox7gA+O3
	 k2JpppeMVX89dHy2NIQ8Sa16ZcQcx0osMG+a0Rb/tR6TbQdBTSatODyeYm5aT8aZ1RKY8
	 Ur/tcoo2vYxIOYf+XLDQXWG4BzbFsf1bG6Odq6cQJ5omcNRM0eLuDOzytcTmeAy/NMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+yeWqmh6t10waNFN11EKxgsn248oNR7761RCGQtw+AI=;
	b=DpVnGN4c8Hs0/hbHDB1OqdBX3OIh5qTykeHBpZSEThbhD1n+5nXYWwxJUSnFe56MehxF
	 f8mhYYNJPoYslfVwLJmCqHKHonA3nKu2rXx5wqkJzOORrwmfuzpicMBeNQnqt9Ijqp5kW
	 q05Kcv6DNLUCugGj1bWSH1w+qnKtyWKZmypP/TjjjQP/9oq9QfeZ3KOZ1Gg1ubkM06/u5
	 gweG25qaItAY8TdV2SlZUfDeO/WsEclVbaMNchU9iobQ4OFWFTGwrB35PooUWFH2ExsIQ
	 nVQiPdYFq3bhHCCH/F8qQouIcoqHvyNWHynsGJFeUwj2Sz2ioZK0JZzz5U5BRc7Jo8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPp3s0QY;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5645606A329
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 17:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5645606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPp3s0QY
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9243e459b1aso51007616d6.1
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 09:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221222; x=1798826022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+yeWqmh6t10waNFN11EKxgsn248oNR7761RCGQtw+AI=;
        b=DPp3s0QYvD1geNxUkCj/mi85qCtgTmUDmYbVmLSEN5ivE98D05K0DEMLM1Valw8EGY
         wwGjadTsvIXx/Xejr04BPZ/KU/x+9iBkPoDQ67FNCPc1m9QcJ1j66E/pSjDMi/qxDDyR
         Dj6OfK1uf+2zSsU7mMogO7kLfGOK9ZhZRbQl4EVSiXOPs6BRUpySnbMT9e20tkBlXfjv
         UDri6+q1c2W1zgU/BkkMAGSy9E8lyVpLZcBKcHaL39ElsChQZHXkSjjPnFJr9Hpwc+YD
         FRfOjdIMf6UeueEib4ezjRODqL4afcEByN+sVQpBN6q5aFmVZWD+/WmJKF/O0nX0P8K/
         l90w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221222; x=1798826022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+yeWqmh6t10waNFN11EKxgsn248oNR7761RCGQtw+AI=;
        b=i0xOuyeRBEwQzBEIpbxkckeusQ2nmvksgAxE83ikqyzKxe3JJB+58yir3x6Oz3hwHf
         DhUoS7YH/IgROFLAbiU6opp5llR5p98L7ydwzGdJS3YRIaO8P4gg1LYiPXJne4fAnaaN
         N61dsD8PWY+Pq6NTIKW9fKt9CqIMULefRQ0hyMHJ9O5x2kANT27DEHCXCZ2XtE4gT7uA
         zEf+rwhaJ98ey9o812WtWyqWETABE5MQ/ib+CM0ZXXY6HBkm8d5s8hnkHm+EHO6NE5xb
         LdKw4hxkOTTLW0OTe8Y2RYZbYmIOCe4QfSWFYK9P9PTe1dSt9EKcC1NLpNPCjQN0xaTA
         wuGw==
X-Gm-Message-State: AB4q+uHZRmGGv+3eJs971YGTzcXoES729QouXZ0CubyGUH11QSYVtQxA
	VvFEj9E+3TR14CmrTVzcPNHSei6B9LdVVd43rfjEIP9fK9U3uZ8lEM84
X-Gm-Gg: AZFdTZdx88ulHh6zkecNuWpkdstvxqdYZtlZOGiJt6fPTcE4GKvdTZxFlFKWAtScuzl
	kwa1wPu86hSvGAKUnv9UP0Syh6lztbn3I9xNeablkcA9WVUfp9sgoAEEZgcqWD2OTTbecwSF2pv
	4RzWIXPMKF9m7t1vtqY0uxT5jDk4i5bTFN4up+JRCDq1wfuYmabGhi1u8njugs+OGJ7ZS0ETSm0
	3U1ittAfYji1PmaSfmVJbAijPKsz/QHx/rKJhLW0GQOSmdHC9LAptMfmc7Nlkvv9kH43O7NsnaE
	ZWPIIgw79ATa6BEtd8UvRCOsNYM9hmW0RwnPr3WLmExOjkg743wnRvYZ8TMzdiy2gUEFYHVM4qc
	pBm7YDGlWDA3KTi+CkjS5XnHv6fMRlbtdRIBdozJeEvPRzuA58moBCxDooUvRbsFjJofJSYh0l6
	qWG0lYRfbwts8cp4733fX+0aeNbhIshiHFnyvCTnw01MGSEVMMfOeqqO8UmyDbVEhL3ACH6VdDl
	91ZtAA01OL08j/YFDiawQsPveIygLaJdstaO94njpKto+wLPWoxDH3E/AIX9MfOVUoUy2ZI/5zx
	1HdaVPHGriR34Ebjb7mklCiCVs+UjApz74tzBLzC3vhYMNQCEOGvL5ky4bFbIROM/X8z6YJbBDk
	paJcHn+/FTID1qLxFnrkZpNAGcysXJcExX2AI2Z9/8zhV4uo3jq3AwjC7u1B7siLc5GrfxsS1YQ
	ZtkeS8bQNt/HiAObtZXhhIPMV0
X-Received: by 2002:a05:6214:e8b:b0:926:4a0a:95fc with SMTP id 6a1803df08f44-9264a0a996emr201390196d6.19.1798221221795;
        Fri, 25 Dec 2026 09:53:41 -0800 (PST)
Received: from localhost.localdomain ([172.58.126.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm104564436d6.1.2026.12.25.09.53.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:53:41 -0800 (PST)
From: Dongwon Shin <dongwon.shin@gmail.com>
X-Google-Original-From: Dongwon Shin <Dongwon.Shin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Dongwon Shin <Dongwon.Shin@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next 3/3] wifi: rtlwifi: rtl8192ee: do not leave the last received frame in the ring
Date: Fri, 25 Dec 2026 12:53:33 -0500
Message-ID: <20261225175333.40665-4-Dongwon.Shin@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
References: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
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

rtl92ee_rx_desc_buff_remained_cnt() returns the number of received frames
that wait in the RX ring. It uses calc_fifo_space(), which returns the
number of free slots of a ring and therefore one less. So the newest frame
stays in the ring until another one arrives.

With little traffic this delays every frame. On an RTL8192ER access point
the driver index in register 0x3b4 was never level with the device index
in 77000 samples, and frames waited for up to 43 ms.

Use the difference of the two indexes, as the driver did before the commit
below. The newest frame is now read right after the device has moved its
index, so this depends on the previous two patches, which make sure that
the descriptor is complete by then.

The problem was found and the patch was written with an AI assistant
(Claude Opus 5.6).

Fixes: 6d4beca37752 ("rtlwifi: rtl8192ee: Fix problems with calculating free space in FIFO")
Cc: stable@vger.kernel.org
Signed-off-by: Dongwon Shin <Dongwon.Shin@gmail.com>
---
 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
index 8b92c8284..47d9ba49f 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
@@ -474,8 +474,9 @@ u16 rtl92ee_rx_desc_buff_remained_cnt(struct ieee80211_hw *hw, u8 queue_index)
 	if (!start_rx)
 		return 0;
 
-	remind_cnt = calc_fifo_space(read_point, write_point,
-				     RTL_PCI_MAX_RX_COUNT);
+	/* Number of received frames, not of free slots */
+	remind_cnt = (read_point + RTL_PCI_MAX_RX_COUNT - write_point) %
+		     RTL_PCI_MAX_RX_COUNT;
 
 	if (remind_cnt == 0)
 		return 0;
-- 
2.53.0

