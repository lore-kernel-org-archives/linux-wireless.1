Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628489;
	b=5hH/I34NgMzXGkd6KPvb/NrHq68DxMXfIqEB4nIwDAFeKeQzjzQXOjVmCB+MDQIGXLB6
	 dRU0W+fxnmy3pa8quRmjw+x+gbjdIFiu2X8OVKiOcVw92RlzAw8bKEuHv2AG3cCY/ucH7
	 GgQUu6z1FDVZ71snG139Q5Qq+2axzdzGPxMS+lG5JEICxas/QlXcIGz4HMMY/YtJPZqUI
	 S7NOcLoolPsA34yNeiAewQQUlENW89/UaZHJkNCQOY46BL0bWTWMYixDwj+k7JIUz/ZpJ
	 XKj2I567k9Ry+06Zwg1hEjhdMYRi9FH72VfErBzRQK3jxOHOgO0a1y/X+LpJKeDLpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q7TBf0pnNBYTIsE1CQ6Xzeg+pKKtEl3QJyscbKpSBd0=;
	b=kmUaCwvjKgzCGonH+p22fzKJ/guxx6J5m3wjZlW7km0Pxi8CZxP1Dv70lq6cYFf2sso/
	 uIs3vgOq1yKxU22jFi5ZDUN/oCnvcI+JiXfu1Dr6zERoc/zeMb+qdz3VOZU14/ZfkISEa
	 BVvt9JV/CCH2TEIzc8lDbXePB/4UTq6ybUAopGs1qhyZt7NvSNbDnG+2ZpG2uf9GZR/dT
	 1IxctTfAq1Q5ePYLO+Gh9VANEfMtfqS1L8nl7proIiohS3hVmngcE37pwTONILgM+cIdV
	 6k0wnz4wjj8kdTvdwll/IjvgXppm/wK3F8LkjeEvfl3RhPwHLmINCoHNmTFxAv3n14A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gYDq9nwT;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C5C606A698
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 07:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C5C606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gYDq9nwT
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d28f75d62so452580466b.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 23:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628488; x=1797233288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7TBf0pnNBYTIsE1CQ6Xzeg+pKKtEl3QJyscbKpSBd0=;
        b=gYDq9nwTCzd+diX06V0/7Tpa9pUJztBUhjrDBMz4Tj+XCWRgI0lWKp7ukcD2KlyMM5
         zwFAyHlIuRYeGq65cOrjB6x2xLhS18F/Sq/AcvrlC5xocllPWA5qpyQS6KJRwjQ4aGUN
         G+dlz/r0F2ZbG/8yjat22uiEnROlWgFYgtF7dInlhqGOQW1DJsMC/B3us6A4N7+CUnnJ
         bNh2FvwLDzzUfLoo8nky17udU8gPc8MgPIt4RKKjwmFLUmHr1xk4341uu/94HaqG3e7z
         U6j7peuFwzmkYxZp+PtEO0zemZaIImErsA24TBTlj1xcIUskICbln5CqTjhy1i88TkQJ
         LBxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628488; x=1797233288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q7TBf0pnNBYTIsE1CQ6Xzeg+pKKtEl3QJyscbKpSBd0=;
        b=xW26A8V4a+0CIrjOqL2g851FnMsxlq2ALWu8QQ4IiOXumt/nRoNxm5zAUMR67EOSwG
         FV4jNVJeB3CbS5aZclyhdDrlgji1AQbT3KB8OOEa485iidrNS9hllY4GeiG7Ipz90WHA
         P3mh4E2REIe6pYq/mFwrXPLs6UzUW0SeuOKxmB9o9AjggDIiasFIKfzrUQgoW/UbyFVn
         9VNAvXlakoikXAhU3NRfe7xAM0Zrtoo3ODlhJkabkBpHEHgav712VyG5gvhrdg5QllJf
         b/JCbymAprazHmN3mSWgnNldKyXc88rNTbokZzpWhno4MzINhGNUQwRKnKKoyCAsplsN
         gHIw==
X-Forwarded-Encrypted: i=1; AL+hErHtV/s/8xxfW4dmoF3ZFfsMru4ZnBxncS2dPx+kHK4HuwpVkehF0r4K+tng9QHGqzLpq0jAo1yP4u74lxaZoQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+mj4DGl9uMr6GitBf6GJSEwCXGAvYeOB561YWftD9CAYOahU9a
	vK/fvtDyJ5nJsvDmifwlgKMMY6FvQyzx67eJM2vtYWihwX7N5v/79CHbaXZveAaEMA==
X-Gm-Gg: AZFdTZfPJHQ8eRlktTwcT+rDcPNSLjO+aCoL6N1EsC+TxnrBTFRvSqNC7PopNW6tIhc
	MFA7dFQWwpBW8Z7wJIvBmVj1DIGMryF+cZgsMmxE1ILMX2wsC9evMXfsqBGSPnoOUkIWKv2Aqmp
	HqBfosTPo1t9GackhzA8d9SrSKpUwIeilo7PUS/zRtq3aB7bkscV+XrOmZhG7MQ57at5KEHDa7U
	sj384xRX97UBF/lVSfoRuYKwmv0YA05i7y00z3qpizggDeu4H/6d2S3N8AP0T5cwPUnMot4rFuF
	dGzOwVCfCsvCjqF+mge5GkRrtFVzavbkRjG1joPHYemgFq0O53h3+ncexNs10EwGv5VmLGZRfHa
	mwDrnvZc9VLMr8UXujB7/yTCYq1ex5r1joEWSTilMN2urEMlHaZW6Jp3DDFoquQpYSXDxU4t6Mc
	w7hy+OSnrMHaLEg032T0xwmjoTIid4UeIzRmzflkNUp04PxCrHvl0KAS9vZ/w90uoAg92GiDvoQ
	VJ4OwHlj72nQCD/tyDBC/iDXrmiCdEgagOf210k+vKyfFscYEIK6KsdoA9C1v66dpNC0As1vCw1
	v2uEHNf5fcNkogQN6282pZboJm29qs3Ozjym3HF0WveFZ+/j9Xtnroulazop+BgW+edOWE7HGRw
	Rc3gfCkOV9gp/dyE22Kj7rYXq3tb3meXX2VLUQAlE95n9fHOAo/4YW1wtk9olPjIEzNlb2nQZNH
	BzdUQaEEVgp8pd61IWKbGVfq3LDABV7q3/Rrcqbydrfqhh+i0spXSfX6ZFxRlPnhm+a9EG7fP9P
	yzM5d5kXaN8CgMb1gGFBVb/VgDp3WV1uupEvmwfPiaXGAi1mlK04kPOWt6EYuFbOiOnOJ4MUN1w
	yohbqylp/fp5idHn+wj3z/taNjbp4ClCqD2SXlqNdwM=
X-Received: by 2002:a17:907:d649:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c5561d30517mr90602566b.30.1796628487876;
        Sun, 06 Dec 2026 23:28:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:07 -0800 (PST)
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
Subject: [PATCH ath-next v2 08/10] wifi: ath11k: take the refill buffer lock without a second BH disable
Date: Mon,  7 Dec 2026 08:27:49 +0100
Message-ID: <20261207072751.1536114-9-julius@bairaktaris.de>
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

The REO reap and the refill take the buffer table lock of the refill
ring once per frame with spin_lock_bh(), inside their hold of the ring
lock, which they take with spin_lock_bh() and which keeps bottom halves
off for the whole loop. Each unlock then goes through
__local_bh_enable_ip() for nothing: in a profile of bridged uplink at
900 Mbit/s (IPQ8074, one run) the instruction after that call in
ath11k_dp_rxbufs_replenish() takes 0.43 % of all samples and the one in
ath11k_dp_process_rx() 0.13 %, and __local_bh_enable_ip() itself 1.23 %
from all its callers.

Take the table lock with spin_lock() in these two loops and in the
refill's error path, which all run under the ring lock. The other holders
of the table lock still disable bottom halves themselves, and none takes
it from hard interrupt context.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index f112a6613081c..cc34161007e46 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -500,9 +500,10 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 				goto fail_free_skb;
 		}
 
-		spin_lock_bh(&rx_ring->bufs_lock);
+		/* bottom halves are off with the ring lock */
+		spin_lock(&rx_ring->bufs_lock);
 		buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skb);
-		spin_unlock_bh(&rx_ring->bufs_lock);
+		spin_unlock(&rx_ring->bufs_lock);
 		if (buf_id <= 0)
 			goto fail_dma_unmap;
 
@@ -527,9 +528,9 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 
 fail_idr_remove:
-	spin_lock_bh(&rx_ring->bufs_lock);
+	spin_lock(&rx_ring->bufs_lock);
 	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
-	spin_unlock_bh(&rx_ring->bufs_lock);
+	spin_unlock(&rx_ring->bufs_lock);
 fail_dma_unmap:
 	if (!rx_ring->page_pool)
 		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
@@ -3160,17 +3161,18 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
-		spin_lock_bh(&rx_ring->bufs_lock);
+		/* bottom halves are off with the ring lock */
+		spin_lock(&rx_ring->bufs_lock);
 		msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 		if (unlikely(!msdu)) {
 			ath11k_warn(ab, "frame rx with invalid buf_id %d\n",
 				    buf_id);
-			spin_unlock_bh(&rx_ring->bufs_lock);
+			spin_unlock(&rx_ring->bufs_lock);
 			continue;
 		}
 
 		ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
-		spin_unlock_bh(&rx_ring->bufs_lock);
+		spin_unlock(&rx_ring->bufs_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
 		ath11k_dp_rx_unmap_buf(ab, msdu);
-- 
2.53.0

