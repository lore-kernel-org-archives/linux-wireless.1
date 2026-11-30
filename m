Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035071;
	b=nr6gOOo6GWEwuKxqpHZqlDzfS2aI2iI3+hGYZPdsN8Fj1BpkpYY0QLZOHGakfXLt9hln
	 CSB7R8y62A2B3IVsKuwZk4w7mfqIR3arMdQQcpLXnewqYfh550VnKRkbngDwqKkpYMZAS
	 bOCBTiFQCGP6sGMCtiGysRtaYYSRvI7Myln0tc5FifkMKgJV4UhoMWmO9YgoUWmx3Vyt6
	 c4euZPrRSfP7+z/k83ltpZ9Ie5VPcKbp4lOtaPVX0Q1Kd9bvgDONqTAq2XOY/GqOLZIdx
	 uyYkhSLbvtGeN6m5okU6H/a5dfblF8wQC4MHdTG45PYUgRkA0oGSja5StPo7idZ8ytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N4vlZsXojWOt3f7yVvYwm/MdV6T8/VuwySW2pkqMon8=;
	b=zLTkgnBAbP4MPz/6emOAxtYgBgIjxM4hZkvCBE/X8nEqR7aaL1ESHRvbrbsv8Nerngzm
	 IWyT3P41ZPeGhIxV2wz8sv2QgwDtV0MU2Z8IzqudZ75EHPMZLBdv9UOFY4SGqpQKxEUbh
	 k5Ly1nomEG3XdaE+nWkJCetWsTn3zSdgWppYE/0dBXtDkzKCC2KFYh7qRdoE8v1MrOfTm
	 SA5lF+8ZqVUpzWW8yIU8r7v2H6J8BkgBx2DtQNG2jh/BWRLyHdeI+fJpd+3Hi3M96PC5E
	 hcYhbN4i+/W9W332Oc59RFTRI3XX/2wd+MDovi5iwofuBzi2awIER9f+4/CYQmL2hew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8xwH8MD;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6577B606A320
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 10:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6577B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8xwH8MD
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4aa5833c263so9980896f8f.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 02:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035070; x=1796639870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4vlZsXojWOt3f7yVvYwm/MdV6T8/VuwySW2pkqMon8=;
        b=d8xwH8MDUj7IKeZbrNAErLU0Gk+kTGLaAkEjyXzfph2G8aW16Zh2Z3u7kQCyJH4z7O
         XO5WmwABnCDjQ3DHYTpulCUicLNToV6AjM7U4SH409aUv36eCniv/xIILrpxDNrxQQuV
         wr2z4aVT/gwl/w9JL1ItTjIGmDWbFhVJ9edmt2O1egUHdnbZmWKzNYx4VgV359c6uCwZ
         yHiRYnhqInUsfn9eTQMblo22FXls+DCa1my2+XTLmx7PC+VDqtc0VWhETetKTWyRWqww
         MZOIbo08XuXhY1QSEM1Kc4A5S5L9ZQnDZ3WIAAtfuZyfb7gRgzxpnmBb7gPhywVO2mpb
         8ylQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035070; x=1796639870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N4vlZsXojWOt3f7yVvYwm/MdV6T8/VuwySW2pkqMon8=;
        b=pU4jyhrRTrI1RQ+zHKcaT34Nw+PYSwgmviTbpceh7T3MMokEHHSmYZztVePxHRmK7o
         ANeZPo499JK1JoO7nWLDCJIbI9Rf1kqSRA3u1oPmfOwYJcwcGtOfJsEVi11wRtay9Hay
         pXG3MBa4tuS6kUAphIFXxR0n5VRBNx3DM7MY7HK+pbj87LAn32JyI9aWmmBI2Ol+R8RL
         FF2K3HLCb+CUzUyfFTKIqOonQlpeAy7WRHAiihDh43YRUgIGpKvIlSZLvmgrPqAI3azW
         BY6I6x1ahFz3TK+bOiSKrOkqF1+47kb9dHT7sacQ4PL+iYVMTEq4rJXzWOBeJLcB5UKa
         KgOA==
X-Gm-Message-State: APuU4Z9FrFIUkihrdmlblsU4DHC3PZ5aoZIcjKgMTiFS+pH58xcYUB+r
	hoQ5iHjEsy/tSk6rnTHnbrKq6UUajf/fL38GY7/dMlD2eFYTgfipTkGJ
X-Gm-Gg: AZFdTZcTcc13kAsGBE86err6EwzBjIubTvnpSNhZUXChwDZfumpFsrnr7N7tVL/wsa7
	KH11rctpFn3hcQNZkKQjqTRBhdWdhBdxxZ6fUH8Ty1cnv/A2X5DcJuzd197UREibKjZPa9KHuj8
	9fWXdsu2uGF1TokFQYsUWetj9R3fcFhA/m0zj8V6KDN98ZhHtr2gHwjdN1Vc28VRiSzP57lQ7/J
	OYnRvpdMt/sy4DVC/qhLaROU8nA2+FAty31Ttqbr4i9JvCPKaLmwCZHEkT/r4qZOmv/wrFP0AXN
	RLlMr81lH45NGdhGWKc/8O2es/kJv0fmp1UlPHc3rDwD9bLshYXDex1C8A9McQZ1xLkizNYxHJf
	Stv8UErR9rksqmnu9eCtF0UxJaZTagOMTkBbh6HbAGI9iXNAa5jxLplaTCfl8rzHrlerT9WpUg6
	jffNAB75WdJw2gYvku79jvAzjk7TcCYmipHQSjvRIsS7RHIMkrKSJSCR6YSvXG6iBmdRGZPKLlz
	h0q0OxRmGuJenKdK5Gt5iyW8gR34sEJ/+cGyCY+HXwOcOh3gk1V+4221mo3gG+alqwxqQ2xWgp9
	0oE6AVJU4EWkSsfb/8PGNPuULE0cZ1QrtXnLpC0E
X-Received: by 2002:adf:e00a:0:20b0:490:1881:80ec with SMTP id ffacd0b85a97d-4abb3a4d2camr47091769f8f.36.1796035069783;
        Mon, 30 Nov 2026 02:37:49 -0800 (PST)
Received: from unicorn.lan.internal ([2a0d:3341:b894:4600:53ea:58ac:7887:ba47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm60966840f8f.47.2026.11.30.02.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:49 -0800 (PST)
From: Giuseppe Piscitelli <ooonea@gmail.com>
To: ath11k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
	jjohnson@kernel.org,
	kvalo@kernel.org
Subject: [RESEND PATCH ath-next 2/2] wifi: ath11k: dump TX data before DMA mapping
Date: Mon, 30 Nov 2026 11:37:46 +0100
Message-ID: <20261130103746.1072617-2-ooonea@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129224327.744212-2-ooonea@gmail.com>
References: <20261129224327.744212-1-ooonea@gmail.com> <20261129224327.744212-2-ooonea@gmail.com>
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

The device can complete the descriptor once the ring head is
published. Completion can release the skb before the late debug dump
reads skb->data and skb->len. Dump the frame before mapping it for DMA,
while the host still owns the buffer.

OpenAI Codex helped trace skb ownership and verify the AArch64 build.

Fixes: aa2092a9bab3 ("ath11k: add raw mode and software crypto support")
Signed-off-by: Giuseppe Piscitelli <ooonea@gmail.com>
---

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -209,6 +209,9 @@
 		goto fail_remove_idr;
 	}
 
+	ath11k_dbg_dump(ab, ATH11K_DBG_DP_TX, NULL, "dp tx msdu: ",
+			skb->data, skb->len);
+
 	ti.paddr = dma_map_single(ab->dev, skb->data, skb->len, DMA_TO_DEVICE);
 	if (unlikely(dma_mapping_error(ab->dev, ti.paddr))) {
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
@@ -262,9 +265,6 @@
 	ath11k_dp_shadow_start_timer(ab, tcl_ring, &dp->tx_ring_timer[ti.ring_id]);
 
 	spin_unlock_bh(&tcl_ring->lock);
-
-	ath11k_dbg_dump(ab, ATH11K_DBG_DP_TX, NULL, "dp tx msdu: ",
-			skb->data, skb->len);
 
 	return 0;
