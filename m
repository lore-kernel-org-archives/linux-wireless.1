Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167418;
	b=CCQQ7E8zz3H1EIFZzDmgkd78kfQDGt4NxdAqGJjf7OecD1uSbF8I/sGm9nK6SoYsrS27
	 3gw4XYT5trRCBnqcN34QenTX8HUnMIf0kp4LVw9jUsSrShlvj5eIqsIhTsQlkDBtbchO2
	 +RpNgMm9oC4E4PzL/YhvBaxipW1QE+mRmTbpod2tiXVSBLHUNUJAtgWils7v/AOMLRCNj
	 DxXj9Gv3foxbVoxvc+MVcAfjHr5QCXxi0ZIKq8CTvIRwOqRgd/CfAGrv2qBnCLEI+BeWy
	 +R4YRIYPVQkHVEzDYEWBJGK8unpXx3si+2/K1W0Ls7vrkBt3Zhawdf4Rf1YMA0zeKkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P6HG5PWTuGnqq85QJ59Q8ujclXLmLl1UOwg9vZLe7nU=;
	b=Ta3+jLQhBnWqSNiyJK+jlT04lBt5BjgZWNG4u7YmiDrC0vnjTSPW890kKJVAP4FQHxki
	 WLWCpEV3sKrVZYArrd5qj9+snioBRFa2bYTE+JmZKL4EDArePQJdhBBy+MXbYS/2Eqog5
	 6mL1Xe0RFB9M9EhlfH4YgOisG53E+t/pNyIEZpnwarDYk9HSb8T7XHuxdHvC99Ha0suCN
	 SAssBq7SJJIDZ0qxgGnEUxJ9sJkgc3UNEkb9TIjZMQmuP4FaJ+4YFqBa+sIsd9tDVn1gC
	 JRCYLH5jLEa0JTUHuyVNXrqbjRao8puNnchCry1BHzKP6XUi/ALeBWyL00poHZALLpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jTywc+R;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EC5606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 02:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0EC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jTywc+R
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso5882016eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167417; x=1798772217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P6HG5PWTuGnqq85QJ59Q8ujclXLmLl1UOwg9vZLe7nU=;
        b=0jTywc+RqrcienkxE0ZJVIR63LHQmkYKFsf6OjK8Y03Eof5fB8OKus6r5H8rZiR/6E
         dBiE6ihoX7LohAbLphTAKG4J54CRjVvsWSeMW0B+p+R7PK9UK4zyPdfiNq7BICsmEz1f
         IdmSIk5eDQ9CrqtNfKfFpbrB7/plbzEBNg2Pjn1DDZ00f6XRYd6Zz47mPBDsDAmxI/kh
         /43e5GfccGRJs30dykI9NJivlLLcnYvncJjlOGhJxIqCIIthGvDrHAuxOJx04p+kqSfy
         DyJ5wbpFTVGrblsxXWzeunA41GC9HMmCeLhT+K5fLjrRVMvG45gQPYoRKTSQINbVUxZB
         7MQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167417; x=1798772217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6HG5PWTuGnqq85QJ59Q8ujclXLmLl1UOwg9vZLe7nU=;
        b=tNEGvwz6+wg3DDYVPSQUcXaHxAoGdi4X9SYVidaGM5T/OjTyGgcvqWunVqT8iypb98
         7cpphtjfWjzVYzuak7KpdL+UJ+Ep2KDJPYUXL9j3TZ2QiIgyMSt2sdGb/BBUSxnSqJWk
         A/yWAfbPWB12r6mWcoECN4hK8FgVtUOewQ5ooF1i6uFVNlGYctpnXCriLpaoVFJcSQqU
         VHOGpJwjCdRcvEQYWnYxDVdNMNgKKcBWWlIIrY3UwnHOSbOnNw3gEKG9WLoJr2ulBWXb
         8VUt4BqWIUAq1DAXrimDzg8SmvEgACvFcliS9lRdUnAFtxv9KWlL9luS7dq2d/Ywh8ih
         hCEw==
X-Forwarded-Encrypted: i=1; AL+hErEQXIkjLDvwY1JhLcbfL6XvNTyzT+JvVuixRuPZOrVmjtX/PpsD16QHqd4wICHqzlkn6Lpy6Vwuy9QMbWtFSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8socSd+ovZQm1ztNlbss6tUFbVtVAS95uIyFLO3cHSaPuJJSi
	+TJDdTZzJ+B1dR6F4gWHVQdB9EkK0/nt3o8PUFTc0p1utvxFvymmp2lH2B7F5g==
X-Gm-Gg: AZFdTZfg6BgYRCydOWSL6gSu6a3wGZSh07MOo4PkiHAnyXZGA1sE3FEK7NgXvs+L3pq
	ep5m0jncRcosJtAchz2uVlbuNogLyWr/xBCqz5Q6mhaEJrLNGa2VzyrYtDjwUjJ9BTq8J37bYFv
	9ooHs7A14mViZ8wk/1rFRcY6aZyLBaaA6UjyG6VMK9anieFe1vpZqOosiegWXaRfKSG0o8+wcgw
	141ZDqHigZw62prE95XhiFBgZ/nebKJihFslfDuYITbmjkKMXJuDBqH0xYi/bQe+xuKT3PXjqVt
	c3EGZfmZrw2QBSsLMbXq++Nm3KcfNoM82bS9LtmCTZfOq18RuWiWh8V/xZavWTGYwvtwlBevJ4L
	5/LLZ0haq6uprwc7I9HCO985KUvxDhFg7rTdj8tELO6M9COJ+zv0ZRzn6zhJ3wBsLMQWpzx6y/+
	EnqVhBMygzVnrUwA+rHoFX2+3J5RHDmZOoNuyvJJz254K7EW1pl8mVeqmG+sF942upODUTf0oUv
	8qvJW4YswU+Dk0xYo/EaFCIWNB1WB6Ax/5xPLDzbZWA/6IP74pIgc9sweEZEWAC4yRAY6Cx+2mj
	R5DxRqZyPwc4+pPivTBRzy2kpRdLAExE4ersw9k9m8PBJtxCW/h3vt0=
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr15440157eec.20.1798167416778;
        Thu, 24 Dec 2026 18:56:56 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm9838338eec.7.2026.12.24.18.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:56:56 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH mt76] wifi: mt76: npu: validate RX fragment lengths and charge drops
Date: Thu, 24 Dec 2026 18:56:45 -0800
Message-ID: <20261225025645.102649-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

NPU_RX_DMA_DESC_CUR_LEN_MASK is 14 bits wide (up to 16383 bytes), which
exceeds SKB_WITH_OVERHEAD(q->buf_size) (the DMA length posted into
e->dma_len[0] by mt76_npu_fill_rx_queue()). Because
mt76_npu_rx_process_entry() passes len directly to __skb_put() and
skb_add_rx_frag() without validation, a zero-length or oversized
descriptor can corrupt skb_shared_info or attach out-of-bounds page
fragments. In addition, the existing nr_frags >= ARRAY_SIZE(shinfo->frags)
branch neither recycles e->buf nor discards the partial skb.

Validate each fragment length against [1, SKB_WITH_OVERHEAD(q->buf_size)]
and route both invalid lengths and nr_frags overflow through the same
whole-packet discard path: free any partial q->rx_head, recycle every
remaining descriptor of that multi-descriptor packet (including across
NAPI polls, encoded by q->pending && !q->rx_head and cleared
unconditionally in mt76_npu_queue_cleanup()), and return -EINVAL (leaving
mt76_npu_fill_rx_queue() in mt76_npu_rx_poll() to replenish descriptors
and advance dma_idx).

In mt76_npu_rx_poll(), charge completed -EINVAL drops against the NAPI
budget and continue polling so completed packets behind a dropped frame
are not left waiting for another interrupt.

Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/npu.c | 34 ++++++++++++++++++++----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wireless/mediatek/mt76/npu.c
index 65b1575..903a566 100644
--- a/drivers/net/wireless/mediatek/mt76/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/npu.c
@@ -67,8 +67,8 @@ void mt76_npu_queue_cleanup(struct mt76_dev *dev, struct mt76_queue *q)
 	if (q->rx_head) {
 		dev_kfree_skb(q->rx_head);
 		q->rx_head = NULL;
-		q->pending = 0;
 	}
+	q->pending = 0;
 	spin_unlock_bh(&q->lock);
 }
 
@@ -78,13 +78,16 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 	enum mt76_rxq_id qid = napi - dev->napi;
 	struct mt76_queue *q = &dev->q_rx[qid];
 	struct airoha_npu_rx_dma_desc *desc = (void *)q->desc;
+	int max_len = SKB_WITH_OVERHEAD(q->buf_size);
 	int nframes, ret = 0;
 	struct sk_buff *skb;
 	u32 info = 0;
+	bool drop;
 
 	spin_lock_bh(&q->lock);
 
 	nframes = q->pending;
+	drop = nframes && !q->rx_head;
 	do {
 		struct mt76_queue_entry *e = &q->entry[q->tail];
 		u32 ctrl = READ_ONCE(desc[q->tail].ctrl);
@@ -104,7 +107,7 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 
 		dma_rmb();
 		len = FIELD_GET(NPU_RX_DMA_DESC_CUR_LEN_MASK, ctrl);
-		info = desc[q->tail].info;
+		info = READ_ONCE(desc[q->tail].info);
 		if (nframes == q->pending && !nframes) {
 			nframes = FIELD_GET(NPU_RX_DMA_PKT_COUNT_MASK, info);
 			nframes = max_t(int, nframes, 1);
@@ -114,7 +117,17 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 					e->dma_len[0],
 					page_pool_get_dma_dir(q->page_pool));
 
-		if (!q->rx_head) {
+		if (drop || !len || len > max_len) {
+			if (!drop) {
+				dev_warn_ratelimited(dev->dev,
+						     "invalid NPU RX fragment length %d (max %d)\n",
+						     len, max_len);
+				dev_kfree_skb(q->rx_head);
+				q->rx_head = NULL;
+				drop = true;
+			}
+			mt76_put_page_pool_buf(e->buf, false);
+		} else if (!q->rx_head) {
 			q->rx_head = napi_build_skb(e->buf, q->buf_size);
 			if (!q->rx_head) {
 				ret = -ENOMEM;
@@ -129,10 +142,16 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 			struct page *page = virt_to_head_page(e->buf);
 			int nr_frags = shinfo->nr_frags;
 
-			if (nr_frags < ARRAY_SIZE(shinfo->frags))
+			if (nr_frags < ARRAY_SIZE(shinfo->frags)) {
 				skb_add_rx_frag(q->rx_head, nr_frags, page,
 						e->buf - page_address(page),
 						len, q->buf_size);
+			} else {
+				dev_kfree_skb(q->rx_head);
+				q->rx_head = NULL;
+				drop = true;
+				mt76_put_page_pool_buf(e->buf, false);
+			}
 		}
 
 		q->tail = (q->tail + 1) % q->ndesc;
@@ -145,6 +164,9 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 
 	spin_unlock_bh(&q->lock);
 
+	if (drop)
+		return -EINVAL;
+
 	dev->drv->rx_skb(dev, qid, skb, &info);
 	mt76_rx_poll_complete(dev, qid, napi);
 
@@ -200,7 +222,9 @@ static int mt76_npu_rx_poll(struct napi_struct *napi, int budget)
 		goto out;
 
 	while (done < budget) {
-		if (mt76_npu_rx_process_entry(napi))
+		int err = mt76_npu_rx_process_entry(napi);
+
+		if (err && err != -EINVAL)
 			break;
 		done++;
 	}
-- 
2.43.0

