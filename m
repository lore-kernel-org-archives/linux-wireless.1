Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967235;
	b=VV4o08ADfLjedA0elyGMNbRiF92rMABxAb7oSmDC/nW5X0gguVWkdEPAOlfziufoqjJx
	 +4moJUsTmauDdewfTrXuSQpRs4fLLfy3LkiuZaqHMn18cvFQJwgIGCBPmlUus4/Gw1LzQ
	 JiGT0bU6JpcXz/D4cyuqIBhNi76FRg+vHXELYJ49jlqwSmx3jnP2MjbHUNtyqst8Hbsc/
	 wMXFNLOlelW+EO82AkshiRsIOcoURG2/HI1m0q2IwGsuxa6bloqB4MXE+vrfP3NWivksd
	 LX19+pbtNv2mT7Z4sc3gg88EE/eFNd8ZFKpupq82iXHBtYFszhMDow9CBmjgpZ2JkJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fo9FtqqzAb2Q/QTBEWSm5l4q7q4sw+cKtu4EHx17WXM=;
	b=nFefV7MyKg+jKw1Tpa3PasMI+TbBlQid05KAaZRzt+QXXPZXv9612M30DqKIYl3WEmHN
	 Zx5wJ6t4Dm/C5ub2THhheOXSLcfo4MysaVSf67WNIrAx4Q6VR23nLeeRMRVp39gH5BpnT
	 WSESVYEDzH4ZbU6iq66hS4Zu00k6VpCtQYYz3O0az0A73YGd7Qr9t+NvNk+jC2ARTq+VQ
	 O3LIbpA3vMX8gD4zbChfvC1zLsJqpykS8K4E4EJLESTr7XNk9F+o5lx/x5yRySQpIJ0yR
	 dV2UsTXFTwHq9XM1fHsvxPsTG0pogu4KdVbNbKtSP9nRogPqhgqw3g/mw96tBurONcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6iHRiNg;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C9B606A335
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 15:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C9B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6iHRiNg
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso68280895e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 07:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795967234; x=1796572034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fo9FtqqzAb2Q/QTBEWSm5l4q7q4sw+cKtu4EHx17WXM=;
        b=q6iHRiNgCcPb/PQU6Q4gkHb5bIegOvmITTmGPslAuTWFJDXBBaTUEq87kIGjKJd8PP
         zRgeG/rII83fkoVTieXB35B/qlizbBb7diD9iH9jigLhz6aG5hU27lN9aO7no9j4Fiku
         xfAifxMnkOtIQIOKE/sNvVgDjRsCc397a6hdROWHIF6r75aLsJfJDZrxCBMEOjVicfiv
         CHihO4dDy+h+Zfwt4MnnjdpgARPlOivLKcD5uMq5dTW9bSmKZ8tEQ1EtueYUupYewSmz
         fI5bColFLgzmBLdmrSkRiOSzS36QztTiLQipPwwEB+dRQ8i1RV1IRlcmF0d2b3u7WMj6
         qqaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967234; x=1796572034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fo9FtqqzAb2Q/QTBEWSm5l4q7q4sw+cKtu4EHx17WXM=;
        b=PiBxqQ4WoNSiPWsya8qpj1H8TEFXTzjv6ocCowsMd4FQCPa8eCiyKfCvTrRLs8XGK7
         k2Q8TNS/vke5jx16OTvG9+BonkU5eARIzBFOqoTqmASxLV9sT6byS/jbgRKGIKn/XC7E
         k1RPzP2Lb9QshXZhy4MaX6UxSF6UMDVBY3OOEaili895I418uxN1kfc8y61E3SQrA5mD
         ShXiRqkJmmw6HOPi3u/87CEnu/k7ImNjPnYGudwEeEJiHQ+Z33xozBEkyJIR+jnTv2zT
         pj0XF9TxxPbF/UfXHTPsN9WXq5pBXhChmOIFEl1+AyM1wwx2giZuZhjI13rn45bhMEvS
         PY6w==
X-Gm-Message-State: APuU4Z9v9R8Q/TVd7tnO6p2glvaxrbckT4Cl+0NxSSclrAhrpduLRtxd
	JjcuvRYz+D47mO8ad7eHKaUywg8RlJg8ChvOXxhdhe779M61Ah+VcyIq
X-Gm-Gg: AZFdTZdEKaqffkp5Mn1e5NdgBrypHIzLisEuvw1sczAnEBqKxNyrwT0bMpIOBBGoWbI
	DwBj/aQFLMIjD+NtNGub1/SPV4MPd7UNkxh2x7dTG3o1Acb0zY0s+wNLOAsgA6nBG5rlU9B3XOT
	pZzVIcUWjo47mHUyietDvAc7vv0b86d+sowJR9sCH+pjp4AIUZfWDmuKfr6qq9wgO+uOazDR/MU
	r/nWTf4S7cvMA0Ww5gIvpPPYTEc2D5a8Zr6eMHTC9AUh2JOF9tJlb8LGHMqKf8JIZOTcMlzJHXe
	Y81/y/kF07R7udC5/mZXS1Jd/HXAJ6Nps7aOHEYMcdLUNx9iB9u/fArujNqqMs0dH4HrbctCYpF
	Z4nC2uauDXf5fMUHl5CGrPuV1EBUJYj24EBoBnQQEdM5sv9KUGooI6u5aDEgnq0DgJMIyny6pqR
	r9+GChEdQm+VaCQwtq0InKdsc2EBZL/pAPoQeHJLLTv96cfL7Hk52Ko5R7rdRUAxmPvnSqevuhh
	cXZr98lqCdGVfw5ki/Ulwfj902+cDdTqKFhWXkIK1fvAUDddrluQpNi/jQp0JLhkY0vfHNdKRL1
	ojQ4VHnCk/I20ebJeowa7t8npHwm/foruPE2Y5wQBHh9z+SVGWIC97T7XlOzRXxLYLyzWe0tggH
	qn/nmNZraaNovkzbRQ24bI929EMzwcEhZ5p644oes1RWAlVDWJzvwsSfuL3NnlX7KiIfv1qOAi8
	wY4cubMwT7M425K/9glGXD6RT+RW1mfupv62JbsVFLYkrWuP21/GbI
X-Received: by 2002:a05:600c:34d3:b0:4bb:c483:ecb2 with SMTP id 5b1f17b1804b1-4bbc483ee3emr16247335e9.2.1795967233690;
        Sun, 29 Nov 2026 07:47:13 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1161558905e9.0.2026.11.29.07.47.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:47:13 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ath-next 2/3] wifi: ath6kl: use kvfree() for firmware
Date: Sun, 29 Nov 2026 16:47:09 +0100
Message-ID: <20261129154710.86640-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129154710.86640-1-pepe.schlehofer@gmail.com>
References: <20261129154710.86640-1-pepe.schlehofer@gmail.com>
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

ar->fw is allocated with vmalloc() for API 2 and later firmware, but
with kmemdup() for API 1 firmware and for testmode firmware. vfree()
only handles the former, so unloading the driver in the kmemdup() case
warns "Trying to vfree() nonexistent vm area" and leaks the buffer.
Use kvfree() to handle both.

Observed when unloading an AR6006 hw1.1 with fw.ram.bin. With this
patch the warning is gone (tested on a big-endian QCA9563 with
backports 6.18.55).

Fixes: 8437754c8335 ("ath6kl: Use vmalloc instead of kmalloc for fw")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/ath/ath6kl/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath6kl/core.c b/drivers/net/wireless/ath/ath6kl/core.c
index 648110cd3..1ed773eca 100644
--- a/drivers/net/wireless/ath/ath6kl/core.c
+++ b/drivers/net/wireless/ath/ath6kl/core.c
@@ -348,7 +348,7 @@ void ath6kl_core_cleanup(struct ath6kl *ar)
 
 	kfree(ar->fw_board);
 	kfree(ar->fw_otp);
-	vfree(ar->fw);
+	kvfree(ar->fw);
 	kfree(ar->fw_patch);
 	kfree(ar->fw_testscript);
 
-- 
2.54.0 (Apple Git-157)

