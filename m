Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687748;
	b=YvlO4X+T/ciylYGZG2Y6G6/G86kmAaKpbtVITXpoq49s/UR7SFEjFaQhmU5zSsP2XNxj
	 tbJatNW+wf2fLl0O2ZYts6Cn+ksS3gjSdXmlHJ+g4WOrGKo4UWwXstAfE12C/iLR4NJVT
	 lFIOq01LxewWdiyLNp/9qwPeHm8ySQgxkJBLrH4l2DQAXTyMvHErN1oh08enBLYmDJHDe
	 7BQG0KIpisQhhYglNM1AUWX5968zyaEBrUhYKI3d0XtmgSGyzFNDpBQItvzu5F6cSBtOu
	 9Mi3KaIHwty2LQC4atHwu6kFGbjOOns3VHF3ChgAoGfhLwz17B+PL9S5IzKnI/Ow89A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:To:Cc:Reply-To:Message-ID;
	bh=8iGyzAdUXUh6nj6al2jbDx0LU9a0BLXHMjD+bRA1E4g=;
	b=qXyun2qcl4O1FIaVGekxIjsnO3s78YxGeSrHdxg8JsRD6wWpz8hqfOWb6t1QwNeIWmCy
	 e8lhs0psq3D0ga2j+BDJX4M0ViupisWFkwFPzEYnEScIjORHI1hlPNu8FLslsveUL+FNJ
	 iKSorszs4draOklSVjoCH4E0m0gzgz8pHw4IMTMLtLaK2zhEQD0kglPYteNjDiYT7BbZO
	 dHI7+81e+BHwpyLMzt4PtWORBtH8OYZttEAsLbZxrxvVk4z7SCVgEhDOctqy5YFkJ8Wms
	 2NY6rCtlZiq50mzDTzN47/4MQx1Tn0eOV05GWLV0hxrcgsDYrdtbJy6urjTat+onZWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=konph4Nv;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F87C606A338
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 13:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F87C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=konph4Nv
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b53479b094so101434a91.0
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 05:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687747; x=1798292547; darn=vger.kernel.org;
        h=message-id:reply-to:cc:to:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iGyzAdUXUh6nj6al2jbDx0LU9a0BLXHMjD+bRA1E4g=;
        b=konph4Nv0Eoye8rdXy1YvGJyft1ZThMKLl11rHfgcGucuS2n/+h4V01CbexDzTMhdF
         kNNNPTQZ+rSs2bLvBD+nfoUarFG4O10gEBeIKV/GOobNuncDHHjubdP6cFmLfKrIBqM+
         CHhsc4aLFkeHPRmh5xHx1Q0ARYAmVNx/QaYeJl4iQWrBy/l/PQYIteYTnbbDfpeOxV/9
         EhZ4TA0xnXBPCvSml5EfAkFhv6zU7VqcP78s2qb5Kyf98GJt/KHOvds1++B1lhYZy9YG
         No3qOqCoH3tFZH6kv3DiLaGmQGGkSw8L3elwoQyO4Bh3teeQMw9TSbDmuVNO1oqJKTki
         grQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687747; x=1798292547;
        h=message-id:reply-to:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8iGyzAdUXUh6nj6al2jbDx0LU9a0BLXHMjD+bRA1E4g=;
        b=l2uZKyYY6DmD9V8mIi0Grc7fXJDECUAIDLP+U5coJC3zSTOWw5NhyinIY+0kQMFxJd
         L8yifGWmUOsDXkviX3oAM8mqswoQTbPYp07HAKJLOvJ+3/zH1Zwg8uS7IDJ02BVFlLPM
         tbhxCior9F55JuSME7etUGm9RXRSnAVb58KC85o0WA9yrLNGlOjHyE/OVGvwCLxwxAd2
         DD0YC81tkpAbDk457b92Ih0y6ZtIuqAZPx/0IiXLQcSGCBdhZU4SqBsktMlQozBR01Op
         TBxnYUhnUmqO4ATYCJvtp41b6UqWJfC4fNEvnS7CXOCoBMYmP6UUB/uaPIMA4+/jK85k
         ewgQ==
X-Forwarded-Encrypted: i=1; AL+hErECjyKawbcITZxmvegORgtjwHUGolWogozRZyF3HcdY1Dwg2fxAJM9tBWiH2mUr98aosYMtAyp5ndZwJr+eGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEI2TAiuebKRNJnnzrx9nc702KtLilwatov83Pmw+QZv3/8LD1
	4866KYTXfp3O9F+2fejeA1NUSJ3U3QLEmGHe/Bu27Rp05UqF3SWSe6lAZoaTJDq9DXAoPg==
X-Gm-Gg: AZFdTZdp2t533fBfVSqHaoG2gGBGNlvHEw5/KoLB+4pfAWYgjNg7QWG3H1Ucse85z4F
	wW1Yj5jKKerC5N0as0827Kw0lAYhB9vUQHMwGXZ49BsRATsm3gfU5ycn4dhGVH3xpqVLCVDfM2n
	fLfkPg+LTao4+Us2fzZf52MloBsRX4rxofOZe8XVrInhnj0GflInLpaROBGykY5l5hMcFWXutwK
	mn7afDDaq3ATtt7oqacNtr0qC6jmN5IFiT4R2QXZIvVXYv9Y6T9d3Gl8btgCIC0bDqkBuO0k/QI
	G1k/DYDCEo5/A+NZyoeevYHvH+KZBkWbPVBKNDMfqUPIF8jenIF/MY4Ud5iJHc0enuNqjhnoF49
	9FowF2rzp0bD3wXNgXq8rxk6VwCigIg+kqepuvpUYpVPl2C8kV28zLSRGUcv5RTQLlL6HOcxjTn
	AXxeKEHOhfTFk/u2MptXWmR2VAgBv1dBHmTbG9QSf9b1s9BxYHwuD/3o5Dc4944KqsTB4kCYN7s
	FMtS8CMQw2EjvANHeXGEAfk56J3Myj1LLGMXDK1z0r06TsJ8m8RmiRFdl/MrTGs+o8zRDlNQC7I
	CSyLvM3JtLwhrd6kh7uppIYTsOXoWiBK
X-Received: by 2002:a17:90b:56c3:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3b9b4057f30mr1005704a91.19.1797687746746;
        Sat, 19 Dec 2026 05:42:26 -0800 (PST)
Received: from [10.31.1.2] ([2408:824e:4509:a8f0::34e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afba3asm4135326a91.6.2026.12.19.05.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:42:26 -0800 (PST)
From: Alex Ray <rayalexs@gmail.com>
Date: Sat, 19 Dec 2026 21:39:28 +0800
Subject: [PATCH] wifi: ath12k: dp: allocate the tx_status ring shadow with
 kvzalloc
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org
Reply-To: Alex Ray <knightac@live.com>
Message-ID: <d85fce45-5d62-412b-b924-3c34e6e6df6e@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list

ath12k_dp_setup() allocates one tx_status shadow array per TX ring
with kmalloc(). On WCN7850 the request is about 1 MB, i.e. an order-8
contiguous allocation. After a suspend/resume cycle under memory
fragmentation the allocation fails with -ENOMEM, DP init aborts and
the radio never comes back:

  ath12k_pci 0000:03:00.0: failed to init DP: -12

The array is plain CPU-side storage with no DMA mapping, so allocate
it with kvzalloc() and free it with kvfree(), letting the allocation
fall back to vmalloc when memory is fragmented.

Tested on WCN7850 (Lenovo TB710FU, SM8650): five suspend/resume
cycles with about 3 GB of user memory in use, no more DP init
failures.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ray <rayalexs@gmail.com>
---

Note: this patch was developed with the assistance of an AI coding
agent (root-cause analysis and patch preparation) under my direction.
I reviewed the code, cross-built it and verified the fix on my own
Lenovo TB710FU (SM8650) hardware as described above.
 drivers/net/wireless/ath/ath12k/dp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index 83f9edfab..523e45cfd 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -1138,7 +1138,7 @@ static void ath12k_dp_cleanup(struct ath12k_base *ab)
 	ath12k_dp_rx_reo_cmd_list_cleanup(ab);
 
 	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-		kfree(dp->tx_ring[i].tx_status);
+		kvfree(dp->tx_ring[i].tx_status);
 		dp->tx_ring[i].tx_status = NULL;
 	}
 
@@ -1561,7 +1561,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 		dp->tx_ring[i].tx_status_head = 0;
 		dp->tx_ring[i].tx_status_tail =
 			ath12k_dp_tx_comp_ring_size(dp_params) - 1;
-		dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
+		dp->tx_ring[i].tx_status = kvzalloc(size, GFP_KERNEL);  /* TB710FU: order-8 ENOMEM on resume reinit */
 		if (!dp->tx_ring[i].tx_status) {
 			ret = -ENOMEM;
 			/* FIXME: The allocated tx status is not freed
-- 
2.56.1

