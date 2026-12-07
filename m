Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628485;
	b=tXjlpZmQimznJI0VcT9m+Sx+TbAzsjrkgIrtlDeDHylDnD/AFy9L6Sz/MG4Z29QWHA8B
	 Xq6/OMc+WffTm8EENNQCcnOYc0cymvC4M0XJAxszr6SAO1LBm6NkiDwMj0QBBQPyGKaOH
	 YaQ7EK2BPFjXUd+xuhrSUtM+HT7tdAtzDq42jn3C6P9Nq7f8/4lR1TQ/YzZJ5Js4pZXhl
	 cHBBupJ8MQ0AlvyY9SxQCfgtCgzGwtjVpFWPta44dtumQXwnqJFht4pwqckF9bPJFgOny
	 DW4mjs5/klsi9GpwFoBW0keYQwv4gvHdYm3+dY2QJLof1Am3uLaQBrJHtEQoyIVI5FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l2MxiZ7J7sAA9fLOrz0qi1p27FTjJTz+zcuVzujoePo=;
	b=LpP8fSBAE4XzzshEEw+hWxc5U2reVhPZPPp1AZWKfvrQPcXPZhs4ee2gzX3cy1cN7fI9
	 aV+yJQUnPKenL3Bzwhy6gsI6M1iTpB+aDDUhhIJXY3uYSwvSsVfsHDPa0VSRqwQNnyvTD
	 c3OIlnn0Zbe0AriFC1xklAGmo7FJf2eRBXXt+taJJPTbBFTV2J60Q3hmGibtfiM8lU7tZ
	 8fE7qAcs2H6xkStD0EmaJKbQAPQsasFBUUP4Mzx0C+FwLyjHr5QU8hNRHsWyY+n2ujalZ
	 xF4FAgXKvJuTf/UrVaHatZyqcwK2iQbJTKlMisbKWzmIgODFKnILrrEaxooOuMWixug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=P7bjQytN;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622EB606A699
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 07:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622EB606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=P7bjQytN
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c516a192844so399473066b.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 23:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628484; x=1797233284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2MxiZ7J7sAA9fLOrz0qi1p27FTjJTz+zcuVzujoePo=;
        b=P7bjQytNzssLOb5sBpeUpMhkoWJdN2Rmghji+hYTB8R18/z9lomG+d7FJYYIPTWfE4
         b/YyG/yt5S7CmBFlju+V4fqfVUqQZDWDXu7oOmoNv3TG7YtI2NjN1Gohw0bv6EjmyMXx
         K8Bkcl8XDYWNwaEnzz7NX9/JM2hDMhY0zxRdyqZ1fUOzE3vMzRdZfjxk3hpcfa43ktY0
         SipAu1vSRJs0ADsLTA8oga2bge310wZjj4UTivLmm0xzunQdXYXHz5ksZCI8G5iagBmW
         7pJfc3dvkbyRY4XsnDYuwBm1XPCH7hr3+nGkAuWdU/cPy2r5VrmG3JSP2aRhWmxoAWWS
         eFXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628484; x=1797233284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2MxiZ7J7sAA9fLOrz0qi1p27FTjJTz+zcuVzujoePo=;
        b=Ev++5E/PXFxVKyMaGpvA6P1sG5bdk/2GQHkLTG/pbLisL9qiLi5QfGPqu1rNdOOtXF
         qHqHEy6sSl3XeEUlwCjm+T26tZgp9hv8kGURqk0Gfa1VG7g8PkdDFERRu/3mv3uYwsoU
         djbyd3+XHH8Q6LuYyjHa/amIxv+L+VvtqnyKZMPdQjLw57l808HBGfhT/vBC8fAmVKEv
         ReSD1B4WDWHra5+N/+HIpHpID9253PBg79Kq0fkXoRysPUSXk5fp18dbEjrAqcKy8gwP
         HacbV/0r/tbCHpw9VmkQJE1O5T5pFslaq61fp5EmAALctuwRQK0tNgu1gpitYglMT5ed
         lSkw==
X-Forwarded-Encrypted: i=1; AL+hErE+WOy8J9u/VDS1dI7dMzJf8EbqeZyaihPBTz83nXibg56hhMft1HWnm3V9a50LiGsTh6TsEKo8aQ7dnyJkpg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9AeQ24uPpWJp1kzkmVOUuuCOHQOepQ6Mt1wlDMRACZQFmL+nQT
	cyJ4syUijYr1eFGsTGKcet0PWK5NSEPbzU3phBoxFkAuDC3DOj4OMFhSBC4uElkaIA==
X-Gm-Gg: AZFdTZf3J0YzYttuG8/SXp4AcRlkA61AyoAaxDbnZVWaELhRvhRPfDBkwqvjgn+/f0b
	oRKSusbJouTvDpK1h78Q2meX6hcT1Jo2B4Igyj1W2PKODitQ2bhdDcZFPKEYv7Tu7X7mVEax5E8
	tIjlivk1PWX85ldxACcHxSG5S3MFnSc4Si4GOAfu0rwdnaB/Gq1WfBUCAIpJH63UJM05r6sGZPZ
	K4e4pEl8v43G+dHirT9IVJh586kpCUmIKbp58Qw/TU3WMZpPNwc6H5yBQMb8FPwOFe9kuFP4gDU
	qXexeC0reh4irnrWSayAlVFW+WlsA56UpIErqMvtrmttbl0LSRR8r043GMa4tfSeaoYThU7K+Qv
	xyvbD2szU3ZplsUlyV9sMCIDpGdMM25Ixh6igaM75rIEg2BcwiL7CLuoq6OnJYwplN8Nqipnj4t
	4hlH5vEZlbpGP/iU7cqpyOGaQVauzh7ZImPoSD8760sG7X7Ls7NNEo2CpMixaDtpJt146HB5ZbE
	bw2cpIgYb7mjdWb1KB3sC/txcGFnNJKs4n1ROk6QgsKClexihyru0NjIK5rOuwD/MyRPQCiSSC7
	mTFmb0NFGb+KBWOfogNZyV2QKtlAixISKseEz2JSB1xpBlMzpf33CnIjlxMHcLYah/TXehXGLGY
	t2sL4O7TTTnjtpANuYZi1nzuXF7Rf3L9i7RZQ8aqHbf/mse8zzlY/ef7rSwRpeD0RIHmH/yYx/s
	NXzdHUM6eKMrXI+n4tJf/oKbuztSpWJtkWIL28ddDm7O2RmKXJeOfbTQahS5CHyYulr+/TzyJ9G
	7pl7ciLNzap+4Ddf3lp7f23Jbgm1nxQuWQnDRFmVYDgFw7osVFox9bymehPzPrAdYr9T5LmeHIn
	NFU0/yUhUVztShTWu/GWp5asfhSlqBcWBOeN/jjILV8=
X-Received: by 2002:a17:907:7ba2:b0:c55:4ffb:cd97 with SMTP id a640c23a62f3a-c554ffbd2bdmr166515666b.20.1796628483884;
        Sun, 06 Dec 2026 23:28:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 06/10] wifi: ath11k: prefetch the buffers of the REO entries ahead of their reap
Date: Mon,  7 Dec 2026 08:27:47 +0100
Message-ID: <20261207072751.1536114-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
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

The REO reap loads, for each frame, the buffer table entry its cookie
names, then the sk_buff the entry holds, and after the reap the
processing of the frame loads the descriptor TLVs and headers the device
wrote. Each is a cache miss, taken one after the other: the table entry
and the sk_buff were written when the buffer was posted and are cold when
the frame comes back, and the frame's lines were just invalidated. In a
profile of bridged uplink at 900 Mbit/s (IPQ8074, one run) the
instruction after the table load in ath11k_dp_process_rx() takes 0.72 %
of all samples, the ones after the first sk_buff loads in
ath11k_dp_rx_unmap_buf() 2.26 %, after the attention load in
ath11k_dp_rx_h_attn_mpdu_err() 1.10 %, after the source address load in
ath11k_dp_rx_h_mpdu() 1.01 % and after the load of the data pointer in
ath11k_dp_rx_process_msdu() 1.05 %.

On a cached REO ring the entries ahead and their cookies are already in
the cache, so start these loads early: as each entry is reaped, prefetch
the table entry of the one after the next and the four lines of the next
one's sk_buff, whose table entry the entry before prefetched; once a
frame is handed to the CPU, prefetch the first three lines of its
descriptor and the first two lines of the frame behind it.
ath11k_hal_srng_dst_peek_ahead() returns an entry below the head pointer
read last. The table is read for an address only, without its lock: a
buffer the table no longer holds costs a prefetch to nothing. Rings in
coherent memory, where each entry read is a read from uncached memory,
are left as they are.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased, no change.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 93 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/hal.c   | 27 +++++++
 drivers/net/wireless/ath/ath11k/hal.h   |  1 +
 3 files changed, 121 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c15f1580bd8ea..06d6bfe15f784 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -3000,6 +3000,92 @@ static void ath11k_dp_rx_process_received_packets(struct ath11k_base *ab,
 	}
 }
 
+/*
+ * The refill buffer table entry a REO entry names, or NULL for a cookie that
+ * names none.
+ */
+static struct sk_buff **
+ath11k_dp_rx_reo_buf_slot(struct ath11k_base *ab,
+			  const struct hal_reo_dest_ring *desc)
+{
+	u32 cookie = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
+			       desc->buf_addr_info.info1);
+	u32 buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID, cookie);
+	u32 mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID, cookie);
+	struct dp_rxdma_ring *rx_ring;
+	struct ath11k *ar;
+
+	if (!buf_id || mac_id >= ab->num_radios)
+		return NULL;
+
+	ar = ab->pdevs[mac_id].ar;
+	if (!ar)
+		return NULL;
+
+	rx_ring = &ar->dp.rx_refill_buf_ring;
+	if (buf_id >= rx_ring->num_ids)
+		return NULL;
+
+	return &rx_ring->bufs[buf_id];
+}
+
+/*
+ * Starts the loads of the reap of the next REO entries, which are cold by
+ * the time the frames come back: the buffer table entry of the entry after
+ * the next one, and the sk_buff of the next one, whose table entry the reap
+ * before prefetched. Only an address is read from the table, without its
+ * lock: a buffer it no longer holds costs a prefetch to nothing.
+ */
+static void ath11k_dp_rx_reo_prefetch(struct ath11k_base *ab,
+				      struct hal_srng *srng)
+{
+	struct sk_buff **slot;
+	struct sk_buff *skb;
+	void *desc;
+
+	desc = ath11k_hal_srng_dst_peek_ahead(srng, 1);
+	if (desc) {
+		slot = ath11k_dp_rx_reo_buf_slot(ab, desc);
+		if (slot)
+			prefetch(slot);
+	}
+
+	desc = ath11k_hal_srng_dst_peek_ahead(srng, 0);
+	if (!desc)
+		return;
+
+	slot = ath11k_dp_rx_reo_buf_slot(ab, desc);
+	if (!slot)
+		return;
+
+	skb = READ_ONCE(*slot);
+	if (skb) {
+		prefetchw(skb);
+		prefetchw((u8 *)skb + L1_CACHE_BYTES);
+		prefetchw((u8 *)skb + 2 * L1_CACHE_BYTES);
+		prefetchw((u8 *)skb + 3 * L1_CACHE_BYTES);
+	}
+}
+
+/*
+ * Starts the loads of the descriptor TLVs and the headers of a frame the
+ * device has handed back, which its processing reads once the reap is done:
+ * the first three lines of the descriptor, where its end, attention and start
+ * TLVs begin, and the first two lines past it. A line past what the device
+ * wrote is not read.
+ */
+static void ath11k_dp_rx_prefetch_frame(struct ath11k_base *ab,
+					struct sk_buff *msdu)
+{
+	u8 *data = msdu->data, *hdr = data + ab->hw_params.hal_desc_sz;
+
+	prefetch(data);
+	prefetch(data + L1_CACHE_BYTES);
+	prefetch(data + 2 * L1_CACHE_BYTES);
+	prefetch(hdr);
+	prefetch(hdr + L1_CACHE_BYTES);
+}
+
 int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 			 struct napi_struct *napi, int budget)
 {
@@ -3017,12 +3103,14 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 	struct hal_reo_dest_ring *desc;
 	enum hal_reo_dest_ring_push_reason push_reason;
 	u32 cookie;
+	bool cached;
 	int i;
 
 	for (i = 0; i < MAX_RADIOS; i++)
 		__skb_queue_head_init(&msdu_list[i]);
 
 	srng = &ab->hal.srng_list[dp->reo_dst_ring[ring_id].ring_id];
+	cached = srng->flags & HAL_SRNG_FLAGS_CACHED;
 
 	spin_lock_bh(&srng->lock);
 
@@ -3032,6 +3120,9 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 	while (likely(desc =
 	      (struct hal_reo_dest_ring *)ath11k_hal_srng_dst_get_next_entry(ab,
 									     srng))) {
+		if (cached)
+			ath11k_dp_rx_reo_prefetch(ab, srng);
+
 		cookie = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				   desc->buf_addr_info.info1);
 		buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID,
@@ -3063,6 +3154,8 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
 		ath11k_dp_rx_unmap_buf(ab, msdu);
+		if (cached)
+			ath11k_dp_rx_prefetch_frame(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 
diff --git a/drivers/net/wireless/ath/ath11k/hal.c b/drivers/net/wireless/ath/ath11k/hal.c
index e5c35647a1367..fffecc077eacc 100644
--- a/drivers/net/wireless/ath/ath11k/hal.c
+++ b/drivers/net/wireless/ath/ath11k/hal.c
@@ -627,6 +627,33 @@ u32 *ath11k_hal_srng_dst_peek(struct ath11k_base *ab, struct hal_srng *srng)
 	return NULL;
 }
 
+/**
+ * ath11k_hal_srng_dst_peek_ahead() - an entry of a destination ring past the next
+ * @srng: the ring, whose lock the caller holds
+ * @n: how many entries past the one ath11k_hal_srng_dst_get_next_entry()
+ *	returns next
+ *
+ * Return: the entry, or NULL when the head pointer read last does not
+ * reach it.
+ */
+u32 *ath11k_hal_srng_dst_peek_ahead(struct hal_srng *srng, u32 n)
+{
+	u32 tp = srng->u.dst_ring.tp, hp = srng->u.dst_ring.cached_hp;
+	u32 avail, off = n * srng->entry_size;
+
+	lockdep_assert_held(&srng->lock);
+
+	avail = hp >= tp ? hp - tp : srng->ring_size - tp + hp;
+	if (off >= avail)
+		return NULL;
+
+	tp += off;
+	if (tp >= srng->ring_size)
+		tp -= srng->ring_size;
+
+	return srng->ring_base_vaddr + tp;
+}
+
 /*
  * Hands the CPU the entries of a cached destination ring from word @from up
  * to word @to, which the head pointer the caller just read shows the device
diff --git a/drivers/net/wireless/ath/ath11k/hal.h b/drivers/net/wireless/ath/ath11k/hal.h
index 82603a389bb92..45ac2391abd8a 100644
--- a/drivers/net/wireless/ath/ath11k/hal.h
+++ b/drivers/net/wireless/ath/ath11k/hal.h
@@ -944,6 +944,7 @@ void ath11k_hal_srng_get_params(struct ath11k_base *ab, struct hal_srng *srng,
 u32 *ath11k_hal_srng_dst_get_next_entry(struct ath11k_base *ab,
 					struct hal_srng *srng);
 u32 *ath11k_hal_srng_dst_peek(struct ath11k_base *ab, struct hal_srng *srng);
+u32 *ath11k_hal_srng_dst_peek_ahead(struct hal_srng *srng, u32 n);
 int ath11k_hal_srng_dst_num_free(struct ath11k_base *ab, struct hal_srng *srng,
 				 bool sync_hw_ptr);
 u32 *ath11k_hal_srng_src_peek(struct ath11k_base *ab, struct hal_srng *srng);
-- 
2.53.0

