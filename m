Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992215;
	b=H4QwG2DjBjrp5njYDWYsC53+f4SrqQnNODVz66rsgLG50ragQnv/tuSNmI1SI0xNYoOs
	 ZTs+q17RTwV8VvB1Rvv2TDSYIMJs6seinc/LLEu7Z1Be9W/eU4xknkrOwg10uu7hEIGDJ
	 HK6MrcVE/H82q8U1a1sxcy8j5YOJf/j+FHvVs5XnosXnzg800uHLD7+dEx+7dAVTr+eYw
	 GuNkkxH09GUswBrXq2+QD65lElIUVlL2eDRyvwg9NBA8e4NoQK+KVAVVHdNeA0/4pIO5R
	 nUJXlksvKVcNapEqNyN800bm+64lzdCnqfa2rmMh1qJKNeFHL8lHiMFQ0xYnwDn0Fwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=;
	b=UZdjE/hUmBDpCg2oO1QwebiZ0OKxxWRwfLE5g27esefMjOSenLLKMkbg8q+QufvGDjYj
	 l0IYQ6/F9JJ9wbLz59slBT8H2g8wSVdLbaSk4oZ3QglLmKcEPiQyvIzpDG2RteZUhp3zq
	 q3c+TA58QKBURFl5fuYw5EG+FOYNbVefdKbeZaPuF2b8Mhw+R3T8p/LP2h00RHMSZwkZJ
	 Zar4yJDUT3LnTjF1qBRvXCc0sG4RUaqoeBUTbHWUAbH6s5pJPCOJE8e1Ba9FkM0l/w4CW
	 ae/vDszW3T2Juymt1t0seBq1PXxxfCvlKgafbf9A4UTTbuLC1wtSY2hU0aFLH1ELhFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2nXvjB+;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A095606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 22:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A095606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2nXvjB+
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so95148025e9.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 14:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795992213; x=1796597013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=;
        b=Z2nXvjB++t2FLjtv64kc+i0XsS+9Y7oSV3azlOs37GErkD0725qO51WWHPgh0TfRHo
         xIQwJNQ5oifEYQdB9gyu9c9egEWas88F/N7FRM2k7ZVdqGkM3weNXzqLd3okEfxH+Rtn
         yeKTKnomFV/U9X7aHeO/MVyG3YvWdS4eK4UwsV8hYu0iu0o+jZBOVmYdLxYoGn+uzI5V
         2NFbyF5opUd3SWQni6PRwiN5amiTkjDn609JPI2yGLokmH2BEHmjArq6lrKIvlOj7RCv
         0UOdMzUqR4ZA5R7GuX+lG9gTm0uXpr1MeM/bmOJUk4bmAws0ayBqUGu0GZAo6aJCKHz2
         4k7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795992213; x=1796597013;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=;
        b=ft6EnWAA6N6p4AHZBixW2YWFq/2VzYo4twbzE/7jZDeovZcKJuGhBddP2lNiGekm/0
         whxHaz3iIMn/0fykGVayGNGgRS7+EHjJcb6bQVCSeH1lkH9Hv6FBMlf8vBDvZY5Xuszh
         CuKNblb0MkMtKHBmoWmB3rj5eYJEF7TRD4VAncUnoWfVoDzKhV/OcorMuA0JPYEgxqMf
         LT8L2bLAvrend9dyIUek8qlh2Grop7F8McslUMdQbViJmbFDsrIWyDH9w01MmA0nB9Nj
         ureWg4Zm0ICcDy7rsYCZ2MGY6AHP81V5R5ZAJAl+uNWW7gnGvE2u+fWR6emiAghgeyUy
         ZalQ==
X-Gm-Message-State: APuU4Z8zU7sYUn8h3dNdAaooMH/FjWgX0tIYVaH5fJWdIC/9JC4c7QQ0
	rMOD4y6ny7BZvLn2zyc5TVfSZ1WTCe9QFX2olOgQ2OcpPpni/P7N8AOq
X-Gm-Gg: AZFdTZeOdyvng/xrLXh7dQLEKMmOx0MoWJ+n8/01cl/3ATVN8RtyDUDi44ClZN4dlnd
	OG5XcMQ8pfl5WPGFUnsbtjLo79JcteuCi3VPKOOB8FMmMq7TkZzFNkmROS4OeYinRZUeVzRzJ9O
	Y+9xBK4ExCP0sXktbV5UQ7eMyQKnF2K8bp0EE389mIyKdJSBtedTyRPBU8flfzUubU2k6Q2SY7r
	Wlk/gWdcUZ3vOkKj6F416r84sD9kFj8JoJE0aYUkHLLItY33lDaIpPjirpDlCgLMedLWdQSjmGt
	uukwGJuRvm5GyaYTm/YIgOiewOP5P5Jc6mWzL+g3Wr7Q+gGelcDm7lNohAGREiRzigf2XR/SEfS
	ZkjC96lnWxohIRtivVoaHwrq01/M6tDEe1Ulj1hixqat27y7h+PPx319BwODiZkZRa3e34foPAX
	GkkaEx0wyo/OQuzpP5uoFCimfirm6F0HVyoI1eoSbeB3OoXtx2MbDPEkbTlmmRnTs4dUbOFT3Xd
	vEW05VZMskM5WUn75Hxxp/N4/vqfU7flMVyKxNJ4j0jgboGstHdmTF+waJhf330aYqF3W7kvdpu
	yFLzVvjxysJoPgh30qc0fKowncBm6y0u+JJtc3Etfg==
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id 5b1f17b1804b1-4bb888283d8mr626029785e9.17.1795992213400;
        Sun, 29 Nov 2026 14:43:33 -0800 (PST)
Received: from unicorn.lan.internal ([2a0d:3341:b894:4600:8861:5ef2:57ea:3308])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a12acsm904782745e9.8.2026.11.29.14.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:43:32 -0800 (PST)
From: Giuseppe Piscitelli <ooonea@gmail.com>
To: ath11k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
	jjohnson@kernel.org
Subject: [PATCH ath-next 1/2] wifi: ath11k: account TX before TCL publication
Date: Sun, 29 Nov 2026 23:43:26 +0100
Message-ID: <20261129224327.744212-1-ooonea@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The host makes the TCL descriptor visible when it publishes the ring
head. Completion processing can run before the subsequent pending
count increment. Increment the count before publishing the ring head
so a completion always has a pending frame to account for.

OpenAI Codex helped review the ordering and verify the AArch64 build.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Giuseppe Piscitelli <ooonea@gmail.com>
---

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -256,6 +256,7 @@
 	ath11k_hal_tx_cmd_desc_setup(ab, hal_tcl_desc +
 					 sizeof(struct hal_tlv_hdr), &ti);
 
+	atomic_inc(&ar->dp.num_tx_pending);
 	ath11k_hal_srng_access_end(ab, tcl_ring);
 
 	ath11k_dp_shadow_start_timer(ab, tcl_ring, &dp->tx_ring_timer[ti.ring_id]);
@@ -264,8 +265,6 @@
 
 	ath11k_dbg_dump(ab, ATH11K_DBG_DP_TX, NULL, "dp tx msdu: ",
 			skb->data, skb->len);
-
-	atomic_inc(&ar->dp.num_tx_pending);
 
 	return 0;
 
