Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953441;
	b=crz0n0/5NsksHzVIXpq0tIONEqulSnkzOBqhi7qjHYrcK0NBC3zlbvXvV0GezACmW35B
	 nzxaF/fxJB+rOXZLFdwHal1UFuDDU1ja1MsK95eA6W4QDDO7r6Gs06D5S/S99Ywah4WQB
	 e2k8fArT6/8qkKoBK1jbnR+a9Z7Lk8ErilR2UqjpI9Y+ilVevydvFL4D0auAhQow4c+wP
	 RSkExuZZgmf1b8NTo7/MEEvTcOl9xBQPtEDXzVcXHS72cgnUTcOleor0S9ylGfzbCjEDp
	 xBD9QdEBLiRVP1pStds+5oyuaRAzYmjC7AJbXJSuOh+xhDPJgnd+9driVqTiXHzzQ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ZK8xY19C6dIFo50voEJ+Q7EYCSDlOer1x3fYYLwBHI=;
	b=pzDAS4N2I1W9R7WnMoUl8iH/G6P3BaFFlWDpEAmwWGUxCTumshrekZlF4Soib8W8iEj7
	 ChNzvUkwHlNtGsBJIxpfPGs40sk6fMXei72hzgYmalQJ7mKFXiHbMdACGCtCHhJ6Yt27J
	 Eo36Xd+qRYIGEXYyGapQKrAncMnMUQAXm8MXXdkHoeg8N1Xz5v+gCjHF4FaA6Ip3nE62R
	 zj/HQHFthvBmI3mQH5KiqfpP+xbx9DpVGQ0qP00pwUko7/mTkhSwojS532h406C1zrFiS
	 TPYuRNmladbY1nherkEGHKTTIxHfoM7z2daSFZd2dknWVLZXycmvVivbrWbvehAPubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=remarkable.no;
	spf=pass smtp.mailfrom=remarkable.no;
	dkim=pass header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b=mqxQ3Vvf;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E13606A334
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 15:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E13606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=remarkable.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=remarkable.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b=mqxQ3Vvf
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598e30a5a8so140936166b.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 07:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=remarkable.no; s=google; t=1797953439; x=1798558239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ZK8xY19C6dIFo50voEJ+Q7EYCSDlOer1x3fYYLwBHI=;
        b=mqxQ3VvfLXJLLEmHX0Oem0tLQSeSb95rxjP7FpON3UMTXYkuChd31quBvnSFuo2j48
         2IBo7pZbvlCdApaZKIOxgWfaKH9V+8ICLQTFvEBlxOgHdy/Ih2rtqwjJa7/xj5Z8UoW7
         TWbrVHK1tm3BqzAmibvmtCZG88U/Lst10YRkvMK2NflEzhzdlIdvZWqHSKf2gloVtd8S
         u9POi7k5dkQtnRLxP8MvAzlstpuVpShdTJIh84/HHSYuF4Vf81gR8SgSunZAXHwd3N9W
         bpCYbi8G6SkZxg9J3sXhwhz9tMlxmmQg2r0MH5UI95G/Gia9zhMoWIFDd4v8V4ur7bym
         UgCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953439; x=1798558239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZK8xY19C6dIFo50voEJ+Q7EYCSDlOer1x3fYYLwBHI=;
        b=aix2duq8NW+b/A+zBD6NTfkdtvGP643wyPAK0UZITpRSB6tfpih0hWkcThRnPywWC6
         okwC9eqZSUJwv8LJn9i+zPFMMe9Tsi9zvn3BgpfIIerVCS7NgohO2uLVEEUXjmngm/Mp
         nVy5jFmpB+C248YC9nfJ3ul/qEagmZuJcIh4KQ4Ct8NP6G+44OseCE6VOYQHwvLkz7Nv
         Q1tb52ErtmrjZFMmDWy4Tli4CeEVo3azGtWtbKyr2ZTTjgjjZPokjjEItODPkKlK85Zr
         976nnQcoBzDrMwCo8djD0XuAK6Yt61Nfyzg0eAOPDJg6GZ24GnV0IJQBwZr+0OHKBiO8
         SA+A==
X-Forwarded-Encrypted: i=1; AL+hErGr/pdys5u/iaatce8wE8YULi8gIpxN1i12KjqittKrFivKD4JzHyeyIwwPnyGRdBfvKJrEs+SJvyg5/hmHig==@vger.kernel.org
X-Gm-Message-State: AB4q+uFSLcVOnMMFKj+778JRrCpt6SfatULqtnNyCpTdLAUDJRJQrq6H
	fsD+0gzGgnAmGIEjbMDLVHu0QgPbRL7qWPhK7pHHWC3PQcRcFbrgwq5Rg425CPTm3Hi7K75G3kD
	63iwNbaM=
X-Gm-Gg: AZFdTZd0GiANSrHuz/m4zKw5wO3m6M7xNH0Od9jiBdn8fuBjzUtnpJY7i5zAKKfKG+e
	jxSQ6s12nqHx+zXYr58VDKeGt9h4OwwqT+UZEOPHdaWtOQxmsLlVoP+1md+WCH3n8YVdzNs1XQs
	8xb2UWJGyagpFX2DtqRR9oOYRLedkQAv/MHYKShhBqdp20RSf4+ji6UA1GXSV7LcDbL5Mq312j4
	XKT+tVXOMUALyqyMFgBq9CfZPNakQBDABhm0B+8W27CdSj2TjDGsrgbKEbOBcUti6REJZc1oUDT
	zWAiwUWgf81vKc+4XWEik8uw/LH7MVsvJ9m6OUYwoXnVQnuMKFuVscSVniSfeS6FTYN/OLLtFhB
	KTO2gCfgOz352BRWDIyo1Laq+PEhzXnaPQuF6hFVnD/lUeX5u88qOPuxku2sicwrZQj9Rg75JOm
	1rnTkpukR3k9Y1IIB0NaNCimuELLlIvxIxNpE42Qls3wc1xYSyusZ2bCDG98m6pjx/EbPyK4160
	rTFLxjWCsSFQd7+AwmrsHoPNKPIRveDn5UfbuFsuTmxw7X2BW6VfasqLxpOGxvZ/GKqjy3XwBNq
	SHzoFLBxxstzyYc953d3iQLs5/LY9GNJIreWxQYCxIt4kq/z7mptPPSuNttEz58qnwAWS/dCMD4
	YCyMSGOyPFbMUnUKmTBsyvod4rJVMkq8xQu20FDXeeKqOaA==
X-Received: by 2002:a17:907:d9f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c59ea82ef8dmr154261766b.42.1797953439142;
        Tue, 22 Dec 2026 07:30:39 -0800 (PST)
Received: from viktor-ThinkPad-P1-Gen-6.home ([2a01:799:c11:700:ee79:c6ce:2a18:60f2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6386e5sm256143966b.66.2026.12.22.07.30.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:30:38 -0800 (PST)
From: Viktor Korsnes <viktor.korsnes@remarkable.no>
To: Jeff Chen <jeff.chen_1@nxp.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org,
	Viktor Korsnes <viktor.korsnes@remarkable.no>
Subject: [PATCH wireless] wifi: nxpwifi: reset SDIO multi-port state on device reinit
Date: Tue, 22 Dec 2026 16:30:21 +0100
Message-ID: <20261222153021.290374-1-viktor.korsnes@remarkable.no>
X-Mailer: git-send-email 2.55.0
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

card->curr_rd_port, the multi-port read/write bitmaps, and the MPA
TX/RX aggregation buffers are only initialized in nxpwifi_init_sdio()
at probe time.

When the adapter is reinitialized via nxpwifi_reinit_sw() (such as
after an SDIO card reset in nxpwifi_sdio_card_reset_work()), the
firmware restarts SDIO transfers from start_rd_port (0), while
card->curr_rd_port retains its pre-reset port index. When curr_rd_port
is non-zero, nxpwifi_get_rd_port() fails to match bit 0 in mp_rd_bitmap
and returns -EINVAL, permanently wedging SDIO RX. Any in-progress MPA
TX/RX buffer state also remains stale across the reset.

Factor out nxpwifi_sdio_init_mp_state(), and call it from both
nxpwifi_init_sdio() and nxpwifi_sdio_up_dev().

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Signed-off-by: Viktor Korsnes <viktor.korsnes@remarkable.no>
---
 drivers/net/wireless/nxp/nxpwifi/sdio.c | 31 ++++++++++++++-----------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/sdio.c b/drivers/net/wireless/nxp/nxpwifi/sdio.c
index bdc8834fe428..230b9744c004 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sdio.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sdio.c
@@ -1695,6 +1695,20 @@ static int nxpwifi_register_dev(struct nxpwifi_adapter *adapter)
 	return 0;
 }
 
+static void nxpwifi_sdio_init_mp_state(struct sdio_mmc_card *card)
+{
+	const struct nxpwifi_sdio_card_reg *reg = card->reg;
+
+	card->mp_rd_bitmap = 0;
+	card->mp_wr_bitmap = 0;
+	card->curr_rd_port = reg->start_rd_port;
+	card->curr_wr_port = reg->start_wr_port;
+	card->mp_data_port_mask = reg->data_port_mask;
+
+	MP_TX_AGGR_BUF_RESET(card);
+	MP_RX_AGGR_BUF_RESET(card);
+}
+
 static int nxpwifi_init_sdio(struct nxpwifi_adapter *adapter)
 {
 	struct sdio_mmc_card *card = adapter->card;
@@ -1716,24 +1730,11 @@ static int nxpwifi_init_sdio(struct nxpwifi_adapter *adapter)
 		return -EIO;
 
 	/* Initialize SDIO variables in card */
-	card->mp_rd_bitmap = 0;
-	card->mp_wr_bitmap = 0;
-	card->curr_rd_port = reg->start_rd_port;
-	card->curr_wr_port = reg->start_wr_port;
-
-	card->mp_data_port_mask = reg->data_port_mask;
-
-	card->mpa_tx.buf_len = 0;
-	card->mpa_tx.pkt_cnt = 0;
-	card->mpa_tx.start_port = 0;
+	nxpwifi_sdio_init_mp_state(card);
 
 	card->mpa_tx.enabled = 1;
 	card->mpa_tx.pkt_aggr_limit = card->mp_agg_pkt_limit;
 
-	card->mpa_rx.buf_len = 0;
-	card->mpa_rx.pkt_cnt = 0;
-	card->mpa_rx.start_port = 0;
-
 	card->mpa_rx.enabled = 1;
 	card->mpa_rx.pkt_aggr_limit = card->mp_agg_pkt_limit;
 
@@ -2302,6 +2303,8 @@ static void nxpwifi_sdio_up_dev(struct nxpwifi_adapter *adapter)
 	 */
 	nxpwifi_read_reg(adapter, card->reg->host_int_status_reg, &sdio_ireg);
 
+	nxpwifi_sdio_init_mp_state(card);
+
 	if (nxpwifi_init_sdio_ioport(adapter))
 		nxpwifi_dbg(adapter, ERROR, "error enabling SDIO port\n");
 }
-- 
2.55.0

