Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268704;
	b=o01iZ5OYa4gqd+S5q/g8tgvoWG33v/+W5Xqwxn0dlGIHnJ04CFU0vTGpdAzda5d/vn7J
	 hX6ofwCo60hQt/2QeuUHM0+OI5/N4oRMhMcnwgNVdgplSl7SW2+UMVVaOJlULyq37Hv7C
	 gVrJprH0xfNHi2wpZBKS7mFT8aTRgjF10TD7AwCiOvVdfnLAB/dws/M57RsfJfLEMSaZF
	 a1/9RicCOq85TxEFcqgrPIY8K+R8sgkKEeGu12gblabK5CTbbZeNWL/zqwzG7ZeMxJ+nd
	 tfGCf4WMceC0jKpy+wiNoErEZ553Ek1EjpqteHVVxP0z/ElGQVpn0s48ISWvREaBS2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oPSUd4luxXQc3k/JiJmaM3f1iNcLAjb4GXQeNZGKPuA=;
	b=j8rGjDIoo6ASzi97pu5dJjvESPas5HKav/3yN3h3/jPia9RdlcLz4SgKtj28FXTohQow
	 yiOv3K+nMAOaOvEjhw6R+qkO0kz692nSJRzwM++aAAUB+VyCiLRNIaKb4HrARdRjEkLlD
	 AVP/hy/Y0tgiHDxeqHciQe1EETzpHqU28GoW2RmcI669QKd15u6VVDZpCXPukPUCg7uX5
	 GgXQ7WlQo+M/Sjc7bf/XGYkHVoPNcM5zkcT/G/ZgL7oJSmPaSqT0T6MxzxtkVVBfXxL8s
	 NYMG1ARocP75yZPom0oLKsF+kdAS1h854AJ2dVzAVz58cgZUFjBbLbUM2grZ4l7NFlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utv4WrII;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF56C606A329
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF56C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utv4WrII
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f07a960666so31408645ad.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 09:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268703; x=1797873503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oPSUd4luxXQc3k/JiJmaM3f1iNcLAjb4GXQeNZGKPuA=;
        b=utv4WrIIj1xdt8Lk8MdV11ABrY9/BAvMmNPRle7H5uz/Pwxa7UwFIJorGfjQ62c4ze
         uRYqS2AQCFgR5KUjm7FJebfQvM4XjLsin/Cy0IDK/TTT0L3lac91D9cN9gESiasv67uo
         yP2xTDul/7FhCMCwyLKrJmgHYhgQC3sEmpT4B61/aRzVYeMFSBiECvI1GYbGrAqBk/kE
         Fj+ntJpc3KTvtebfWq5L0lAS3LgjncEAXAyQ26ehrXY4HD0d7GD2nuWKDtjfOhDyV3+i
         GQ7mwieRlaKLtS2BnfRM6csOBwf0SO0fEdlkf0duBEipRoSo4vXGxrRJAl5ZOrynAqd6
         C+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268703; x=1797873503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oPSUd4luxXQc3k/JiJmaM3f1iNcLAjb4GXQeNZGKPuA=;
        b=Uh7LnfKNAv5apNFQz4XOkfzbVpAg+FB0g2O6VkFJTY7YOQ9a/Og3LeC1D/F+BoVs5D
         tTrZXCrI744C0qFQKk9TgfYPxHshZc07A5U+/t2PsC6cbRhPQPyDOKtmctD22wiJqHJZ
         zyxsobaproa/5DipMdx3gzy2N+hQDA7roZ+oqXw8C/6QcVN9wRt0Zg8AVemFsdq4Yo82
         cbfpvNYwDrfNWs2bIuc4fz2ZUXt5ZfppY0UVLeKQMxgS08zBMqqFrCCaG9n0Pz+2qg08
         uZscHoPVZWCp4yjXdoqWjDSYz7UmB/A5Z8TaTz4+tLPiTy2Fci5GVabsATYY+0isGy8s
         CCLA==
X-Forwarded-Encrypted: i=1; AL+hErFyV1nW9Wpmw7l8yLgTDV1jJdpVIFHbBq1gHEQFFXWDfYSRrA4HZYZ33pYThkxGk6MsJGYC44bcculAuTVvJw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5/di0ENBw+y94bokd0OOLRFn3S7isAvdaqfrWuZ1zvWdaLvCo
	Kx34hNqY8OdE68qUUFhKz2KK7c4wm47U9g4uju6Op2ZbZAthWwVlBfz6
X-Gm-Gg: AZFdTZeATT2/hD+7jQJXPIlahOPwPMP/tnzY13+3ZQ0yLdsoCXzQXdWrj7w5oQpE6p7
	N/9DFKLFi7LsRmrsx9soxYTzD+lMOPKXesbU2iErQ2y1xRObtclMPkbBRmVQukHREuilCgLPrj1
	cwYqkbFrcSg6/6VO2zahJlJhInmj2Nlk9L1Ga8EI8GExPooNp4EkfVQfi+8qhjk2VwDYffNl/jx
	lU1l78iGIEf34ZpmlidpFf/gP+7hR9cj8KzlmwqrhBrCyd9lacDd3XpYLwamE7X/XUH2GlNORN/
	yf7hBX9LmRyfW7+rkY5cq9DsUAxqNsJ767ftS9cl9B72GqWvgWaXbOE+2tgYIIzQZo4X7LnzJTi
	1NrVBJGVsBW+ZWE2Efr7ydFMx0xqx4dBsLXBI/vhupRTlsE2pDgro6BJCnz69K9gIy6ELUE5f/7
	yLko8dn8KxDrueDtCXJw85RYXy5HhGLtQtg3eYYNZhUvR0DLSO+L4daz1y/cO060QN7ZI5uEULi
	IKceWNFXY8BMcXmz3CuUTuCSnIsPw7YVZV6AZ1lCFfp+PkVjOdEDI5m9ZGGlp3uFAAYJKJP55Eu
	pypKqUuudFvfnG4=
X-Received: by 2002:a17:902:c948:b0:2ed:1cf0:4cda with SMTP id d9443c01a7336-2f4a91f5c37mr60526685ad.8.1797268703118;
        Mon, 14 Dec 2026 09:18:23 -0800 (PST)
Received: from dell ([185.220.238.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b581bsm48836975ad.38.2026.12.14.09.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:22 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: wcn36xx: Clear DXE control block pointers on free
Date: Tue, 15 Dec 2026 01:18:18 +0800
Message-ID: <20261214171818.68072-1-0xbeac@gmail.com>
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

wcn36xx_dxe_free_ctl_block() frees every node along ch->head_blk_ctl
without clearing ch->head_blk_ctl or ch->tail_blk_ctl.

If wcn36xx_dxe_alloc_ctl_blks() fails after freeing a channel ring, or if
wcn36xx_start() fails after a previous wcn36xx_stop() freed the rings, a
subsequent wcn36xx_dxe_free_ctl_blks() call walks and frees the dangling
pointers:

  BUG: KASAN: slab-use-after-free in wcn36xx_dxe_free_ctl_blks
  Read of size 8
  Call Trace:
   wcn36xx_dxe_free_ctl_blks

Clear ch->head_blk_ctl and ch->tail_blk_ctl to NULL after freeing the
chain.

Fixes: 8e84c2582169 ("wcn36xx: mac80211 driver for Qualcomm WCN3660/WCN3680 hardware")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/net/wireless/ath/wcn36xx/dxe.o`
  (0 warnings). Reproduced the KASAN slab-use-after-free and double-free
  in QEMU/KASAN across two consecutive cleanup calls, and verified 10/10
  iterations pass cleanly with head_blk_ctl/tail_blk_ctl NULL after fix.
 drivers/net/wireless/ath/wcn36xx/dxe.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/ath/wcn36xx/dxe.c b/drivers/net/wireless/ath/wcn36xx/dxe.c
index 801f1218ef8..4899fb82195 100644
--- a/drivers/net/wireless/ath/wcn36xx/dxe.c
+++ b/drivers/net/wireless/ath/wcn36xx/dxe.c
@@ -64,6 +64,9 @@ static void wcn36xx_dxe_free_ctl_block(struct wcn36xx_dxe_ch *ch)
 		kfree(ctl);
 		ctl = next;
 	}
+
+	ch->head_blk_ctl = NULL;
+	ch->tail_blk_ctl = NULL;
 }
 
 static int wcn36xx_dxe_allocate_ctl_block(struct wcn36xx_dxe_ch *ch)
-- 
2.53.0

