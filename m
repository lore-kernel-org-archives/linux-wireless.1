Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994856;
	b=5arZJOPCykrDCgP/xTQ4i7yVSipRWsmfv+tbodOdecAepPLbT/evDroAzF4ZyhnK1pYC
	 0JZdjcqsK4rH3zrzOsYUP5cEKNOahiycTs9h2L/u76MWsA2i8HKcoC9B8AHy2MoQqY0c7
	 jRB+x8S1x1GhlKjIcTq7e9QXeJ+HmmOxjh0Nccgn4ZNlcawg9e02JYqXyI/bDQji74ty4
	 PuX0VkCrB3qWaB38MdMu3xkCp441v4QJbOrRAmEtmMO1zKrhBf5OiHEODrsbiZP5PHgtO
	 KsDjg39kjxC9Wm88Sb2ZyEnza0NxMY2k5CPEeKFTGabmccSVQ0db6/dLEofGI8gcOBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=;
	b=AY/YgEoxqXddqrDWs5jJF5bBMEsysQAH2iWdF5BfhnEIpNPqtdBLuPVs4deHxJGT96gx
	 CDGag/ZMtJOBX/ZtYwk5g4s2TF5twmv5qNSnpvjKjkumCOEGC5B8LezAhVQSGFvBuJhYn
	 muPiXoZOS/MpwbjdTcgemqoX4FAyzXQem2EUhun1McRj8A7DQD0K/IsN31gI1o0iHm6mc
	 xvVXLlAE9Sw9oaqYW2K5tF4Xg7MniHZx7QoIuljBY/0Nu3e2C94NlO8ec/uqWFckKZpmG
	 H5OFAgpMutfE4FHYfnfLX6dOhj4ScEIyAWBy0oJnlr4P3+8aFR+gSMgEb4BbpkcSpVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="G6jfmY/h";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA670606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA670606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G6jfmY/h
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c59f95a796eso77395366b.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994854; x=1798599654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=;
        b=G6jfmY/h+96j19Nv1Z5HBT6WUo0H689lAQeAs1hd71jsoOrdywiEpw8+zpwUgZlCev
         0uecnu1ZaQLLlu0GmybNy1VjzaC0P1H6+Avm+5gQyg/M96B+5recieKtpdZFLjeJzyYi
         yooG01NQplthuBIELNUS/J3XDvLbWi9EYcX8Vxlv6pmfW6DTk2GQQ6w6TJjbz7PfldrE
         i857UYnnayWU0Gk+pvTuGdRhYUM9J7ARp94rMEeq2tKPOOJsWTt6WDXu/l4cs9bQOFYL
         fqSVpBtM+Lo/NqxYMRYHHLMVijz0Vb4WEORWNpLFdtWV9WK0L3dvPs4A5p44saqgFdd3
         R2lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994854; x=1798599654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=;
        b=ZM7gntgYv/jFI5b7zBOmtbEa97LXijOCgvzA8AuSNSscN4ceCb5IBjVJ3kou/rAfEp
         5g8/q0j27Dy/qG/EVkTJ49eaOa6G80q/bLNMwHL5xJqF4sKDblxVXP79pQVIhmGu53H+
         cn9l/yMktLhqWyVZv4tBVFWmrj16dhTkPddpnxe9/vpF+lVqBJIrGf0nxdO9+Y0HQVoV
         Y2w6BssJXnkFalAPw8ktMKDf9bAQ4cyOxZFSi4fjn6lqbm6LH73AcwYSFb4noauJwAOc
         pv1Mm4Nt54uF9C2+UrmxxV5iZdmllJzdgvssKlpzZymfyXWxm+n/na8Ccxd+o5HIc1wg
         RQ3g==
X-Gm-Message-State: AB4q+uEk/UC0ToxPO9iKnpgoQcDA/tNOONcIsSA89+143AB2lHRuI+DN
	8mMYb6ca3yErrtYAKiY1omuORhKuXgPoTfKHSU23IwuRbVK9hIbgjF1rmYdzHlQak43dqaiX6JX
	x50x9lFnN
X-Gm-Gg: AZFdTZeackunxTSotiPfRjqb0xYs7AFDMi25MQYh1G0c1thMEqtiIAayzpKlb9wKBvK
	6eJ7P3B9oAaoxoXDf4SnKMm22AQVQWt9awgWcQdbNKdvhbzOEKX0o1eheFSX0SjCqKtRGDYNZzH
	uraoNiRfKlJHmRIMs5jEUUN9c0ArVden05TbSrZeLn9v0CdmuL6XoTauPtSDz4IboUooeXSpP8c
	3mMmTk2Un+UPcs0y9kudDgs3QqTMVA1w4DauKsScvnBhMCEXN93JshX8Fl3IdqDBEFgFH4iWnkQ
	YYMJ9Sj4GXbVJ3CWvaldIMo/79qxTl7ZheTDpExiPI9CeQZDUcXCAhrOnZqOStqRjnGA8bUqQrN
	gZqeRYtQymb7RA2WVOeZ/DLoY0nSeDQokBFMtNsXMH1WdzzkXS7ZOGyik7YYhv9XT1qNKiKLRt5
	P3UjSY87tW/QsfQk4TLz4TlXnNjUbjxl4TkKimEKY9utSxnii1PDPO4Zu3MkyGYtOx+jT5z3Iee
	Hc732omhaRQ2u+7yKkbr2VGX0n1h3truy1IRnjWlcH6TR2wOVSXdoDmeBN25I+jRepI8WZnxml/
	Uf3s+f4yMj+Gy/6dvYcsHr5AuibrP3yThwBTGa32DeZe/fD83tagFGH1zDD9hG3y00vLe3/KNbK
	bdW/iX3LZhAvecCR1gd6t8vbDwd4Zdx6p34QplAadtIE98QNUtI230SXGB1vIbFzjHAot2JGPDr
	iBg8RNROMgGQZVfCBDuJxdKplP8/ZjRD7cR4m7JkAFSKorO/0/Er4khdNwc96Eo6fLsbVPuBwz6
	pZxeKbOdF/dm/mOnV5ju5qj7unjeIjhuD+yQPxafO8yiALQFqFqIgmtWXI0PGWQK9s2XxBupKkv
	aPPd+DxjDSZaTHDfRHWxKUgBux4X8DHCrQ==
X-Received: by 2002:a17:907:1ca4:b0:c54:9fc0:dfc9 with SMTP id a640c23a62f3a-c59ea80262fmr298826066b.13.1797994853683;
        Tue, 22 Dec 2026 19:00:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 00/15] wifi: ath11k, ath12k: RX fixes
Date: Wed, 23 Dec 2026 04:00:34 +0100
Message-ID: <cover.1797994596.git.julius@bairaktaris.de>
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

RX fixes for ath11k and ath12k. I found them in a code review with an LLM
(Claude).

1/15 and 2/15: the drivers took a frame with a wrong checksum as good when
the hardware does not look at that checksum. An IPQ8074 access point
answered 50 of 50 ICMP echo requests and 50 of 50 fragmented UDP datagrams
with a wrong checksum, and none with 1/15.

3/15: with frame_mode=2 a station can send under any source address. An
ath10k station in 4-address mode sent 200 broadcasts with a forged
source, and all 200 reached the bridge of the IPQ8074 access point. With
3/15, 0 of 32 did.

4/15 to 6/15: flags of one MSDU stayed set for the next one of the same
reap.

7/15 to 9/15: RX buffers and link descriptors leaked. 8/15 and 9/15 need
a fragment behind an entry with an error, or one that is received during
a CAC.

10/15 to 15/15: missing checks of what the descriptors say (10/15, 11/15,
13/15, 15/15), a wrong DMA direction, and a debug message that reads a
freed peer. I know of no firmware that delivers the descriptors the four
checks are for.

I tested 3/15 and 8/15 to 10/15 with KUnit tests around the driver's own
dp_rx.c, in QEMU with KASAN and lockdep. The cases for these bugs fail on
v4 and pass on v5.

I used Claude (Anthropic) to help write these patches.

Changes in v5:
- 3/15: v4 also dropped the 4-address frames from which hostapd learns
  that a station wants WDS, and such a station could stay without its
  interface. They go to mac80211 now.
- 3/15: compare the address after base_lock is dropped, and access
  use_4addr_set with READ_ONCE() and WRITE_ONCE() (Sashiko).
- 8/15, 9/15: new. 10/15 returns the link descriptor too (Sashiko).
- 13/15: corrected the message, 14/15: corrected the Fixes tag (Sashiko).
- v4 14/14 (monitor reap timer) is gone, Gaole Zhang has posted a fix:
  https://lore.kernel.org/r/20261216093803.696747-1-gaole.zhang@oss.qualcomm.com
- Shorter commit messages, rebased.
- v4: https://lore.kernel.org/r/20261206164412.2654357-1-julius@bairaktaris.de
- v2: https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de
- v1: https://lore.kernel.org/r/20261122210525.2076058-1-julius@bairaktaris.de

Julius Bairaktaris (15):
  wifi: ath11k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath12k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath11k: drop decapped frames with a source other than the
    station
  wifi: ath11k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
  wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
  wifi: ath11k: decide for each REO exception entry whether it is
    dropped
  wifi: ath11k: return the link descriptor of a dropped RX fragment
  wifi: ath11k: check the pdev id of an RX buffer cookie
  wifi: ath11k: free the rest of an MSDU whose length ends early
  wifi: ath11k: fix the DMA direction of a reinjected RX buffer
  wifi: ath11k: check the RX error codes before counting them
  wifi: ath11k: copy the peer address for the RX debug message
  wifi: ath11k: drop a raw MPDU that comes in several MSDUs

 drivers/net/wireless/ath/ath11k/core.h        |   2 +
 drivers/net/wireless/ath/ath11k/dp_rx.c       | 367 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/dp_tx.c       |   2 +-
 drivers/net/wireless/ath/ath11k/hal_rx.c      |   3 +-
 drivers/net/wireless/ath/ath11k/hw.c          |  22 ++
 drivers/net/wireless/ath/ath11k/hw.h          |   1 +
 drivers/net/wireless/ath/ath11k/mac.c         |   2 +-
 drivers/net/wireless/ath/ath12k/hal.h         |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  10 +-
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  11 +
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  12 +
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  12 +
 12 files changed, 333 insertions(+), 112 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

