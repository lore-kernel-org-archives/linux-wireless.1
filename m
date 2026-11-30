Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035071;
	b=2wMDj4mJyFmNKk0AcFeOnG+AoNfEw7yZO9PaTGwXtt4AHO4UzZmxNI+M5FlHVk4NWLRg
	 QeEdMgt0SfT+m8tFujzM7/Yqm6Rth0w1Yl8+nhCqK9zTIEELUurZ3aGuMkpgXNnI4Qm2V
	 dv7mKy+zWmJ7BvEeJyS2vN19riNJczwN6xW2kfUdO945se6e+XdZo16d8DnpYjIrQlGtP
	 7fOeKq+EwqTRQHJjDsgE1ip/OgdVaTVY63+k3cVR70mPWA4DULuh1f6zsne9dPU1eFGRk
	 uf2JVh5DEO4vuF26s4o7SeIwIcnKVA02F9mKi1pnQuP9l4nd4Fy7dDwWe0lgI6TVfdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=;
	b=XIPcxe6276zTgUr26Xkg62tsNbnSX9vK45KG+XHKPV1O5aI43Etvu5i7R0TT171OpFX4
	 lQ2JeQ3xL9aZVyE6DV9YNdrnT2zM8EMyh62TuB4TudjxK/LnkPIhYKCQV2jSJVeg0wxwZ
	 klNAmwDTcD3qFKj9ksxi9P6RbFtQFjPnuAk0bAZXJuwN1HL1AKROsP1BCI/hGeKjXweWN
	 PZTbnFOuolUmypykDCwR33x9LSiLJ6po6m5DcwGbs0OOkWzZV6HwocpaY+YMS/IEsq+5W
	 XG3lxmcZEi2FNXxjJFbHg/GQBzVbA7s5coC4jYQCtAcxWAKpIoJC8UPordbwlwN4hBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyyFxt8T;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF10606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 10:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF10606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyyFxt8T
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so70909125e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 02:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035069; x=1796639869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=;
        b=HyyFxt8TegtiX97vkybNDMNp4SZ/86HUQYIV0akp4hS+GabbkznlCnkx2Nzek+z1Xh
         dnKNfTkUOAJeI5HZmIEbTUTS9IriRhFKWyTrK9WLJ2ZYPySYsLuDloMTUC1UcgaG6Ppd
         0vOre4ju5+iMtnKG2uTpFr+STN6KK4O4jNvmxvmzfu2ngu+1ILODYh/t/9IOrFUGLQCl
         qGffmU6iQMCUUAac8cVPDNciZycODdAKFgz/e+FAcdbC9++St2kc0PVxTQm2f3dM0luK
         1AY/bphhYj1Btmka9vsNS3OM0UYnUdYAc41LOVn3oo2uVC2d9mmhC0xdLFL5cCY0+q/u
         DV2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035069; x=1796639869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=;
        b=o6fLqEUOZ8mJDnw+P8/sdZtDTobcBGiI3/sUl+B0tbXXI2e7D3EN1nF2GfuI5OJlC9
         lEZpT4LtiaMr10Z8QtKs+EG4GgJyNLgIFuCcgPZJyZwmLmXJBWGN/A+KJhxvwW3k4qED
         HEuDJsq4Q6fcpu4BRCRzEEUehzj2Bbp7nsT7O9gR2ynXO8fZXA5iw5qde9V2NbIf76lQ
         C35y+9TofKIVgFcusEe/A0sUzc5OwT17H8rMEMA3ZJ/BEdc8fqcOGEleYF8kixdyR3ms
         +L7VCTto8rM7pHT3vOS81heZ+2kya3y+U8vyTZehwzWpvp5GnOFlrj8HCtefUIqas8Tp
         f5Rw==
X-Gm-Message-State: APuU4Z9rEQ291DtN899a11ffmDR0fpj8byQTqb7eidLEmxhRaK7gu3Dr
	zB4wV5SKQ00aGFOW0RL0U0+uibYUtxRnT3enuoghbxSqdkb49AFt+UOHZ44HqtQXKgk=
X-Gm-Gg: AZFdTZcu0Rth/xmOHnfnARsn2Gt030AxSGb35LkPR5E30MnPmmqWAQyJKZU3AJo53VK
	yB0mqEQne9h6XcmnI9Wx6x30Fpaho+h8uPtKgMvuLMasMmqrffAcHePpyCq7ESpSuLIXgjNj58n
	Ia481ZUztQZKWc1K3SfwZt57SV5U0IFhchhwaykKL4Bwgci3ezEmrVV/Ng8USKVHCg5D1VInsl5
	SrQijzayqAXFG71dlQtze8cKyBTTa/XR7JZpuSAweGUDVod2Lt7hu0lrqV9mdK4jNa/YztAqA0X
	E9ylVyebbf6G/BpnM4TxjJv86QXs+FZWPsRqxh/sR9qQOm7ZtPQ0YTI8dgl/Cc67NXfCqo4KUqv
	GDWfGqw8piCklAHSGnR/ggd7IJS1grf2UVygAFx1IQaGxr/Lc6WksVGrb1ym1+0LmHbXyrqQKKd
	bsLIgtdJTiANvMpAy8DHTYbExhtS6+qcAXAv+YmaVpmPoRYitvdF3J8KAw9x3FXRFCAZEftt+/j
	X1thWlEyBVJd5S3sRSNW9cJ5K2ahpZdDnkcWBnF+inOXeCtx8uZ7UF0NfIyAz6L9HieXN1S1BtA
	sL4sBwjoiqiHkE8TZBrLCRsbhmHTRvtsqzFLu1TI
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bb88938a62mr669376405e9.28.1796035068825;
        Mon, 30 Nov 2026 02:37:48 -0800 (PST)
Received: from unicorn.lan.internal ([2a0d:3341:b894:4600:53ea:58ac:7887:ba47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm60966840f8f.47.2026.11.30.02.37.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:48 -0800 (PST)
From: Giuseppe Piscitelli <ooonea@gmail.com>
To: ath11k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
	jjohnson@kernel.org,
	kvalo@kernel.org,
	lkp@intel.com
Subject: [RESEND PATCH ath-next 1/2] wifi: ath11k: account TX before TCL publication
Date: Mon, 30 Nov 2026 11:37:45 +0100
Message-ID: <20261130103746.1072617-1-ooonea@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129224327.744212-1-ooonea@gmail.com>
References: <20261129224327.744212-1-ooonea@gmail.com>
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
