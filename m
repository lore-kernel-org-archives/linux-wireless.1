Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976321;
	b=ismgJLf9vq+Ue9lTzfMffkDQrT/hJwrdBtmDF0ICBfYdwKGhSTn3AiKPLK7nad1spS2f
	 Euqtj5uhXVvwszwJ5vvN7JxWq9/55bX4+ZPcKP9iKxGHBlVwJ1zoT/25QXmm8r2LTDkN3
	 354Ia2UCjtxu+eNx3IJItIPhjh27/o5CP+SZzDsJNVUlXp+2CZ1wcsx+flABX4D0t2x+j
	 k+j/fm4FWVvOIi+ZDwndfv2+ZjZKfTPo44aE71wQ42ZjB1RqlGW+NhRbu5h85VkysefHN
	 i1Wkj2vYfTYwrJKO3lZjB+xnjx2XqyoNZwjglAF/hiKiv0Tc/Yeem4AxbqGOz9c8mQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KllvYQhdpEtF1T7bZHbTYUUuk+DCow0Xa6pPe54FLC4=;
	b=kC3fbBAzPPxEnYGAwoUbCCS4TtjsV6TXMZWssvpbu+s+iSGFU2GU7jJ2jKXzkWHdrlZX
	 InHWFus0HN3+1aGEELeeFN8zz0AgfcpOGKwAr/nt3KNlXoZp1Zde6Ku5bntr9Hue4lBGQ
	 /KFGGfYwKNkwlzzOEFAL+qWmCSW6RkGa8EMvwL+RWWEML3+b9qsu9vFe3FyZb0Yzdg9il
	 TcwS/QkXB8kEVe39OjT2IPs9kYa+DuMt2prjBkuQUGHWojv/8NXfs1A5qNmqR+n3V47Ao
	 XMq7qxIxqr4BZK8g0CyM4ONbrny/1vBdshHLSOSszeqa6CuR9YbVw1Pg6xERm/qbvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AL9C7RRl;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39546606A33A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39546606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AL9C7RRl
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-7324cbf4783so821307eaf.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976320; x=1798581120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KllvYQhdpEtF1T7bZHbTYUUuk+DCow0Xa6pPe54FLC4=;
        b=AL9C7RRlIzaHpiQG3L7K4Aj8eFbfo6HMNotX0FEgNsN7EQJ1z2vMM2hCyjSa+Ttu2T
         TzP3H2IIfUdBfoSIRfeLinH/ptnkwwgbuXNw+SdKjfWlGjYk3fJY6Rlv4Ez7gZ4cJnvE
         TdP+TnczA4Qt81HgkvafwtGD/uzrXr+pqP4k45ZILCxpAkKcY6K4eUI552fOhurjpcPY
         p9ovexAn/RH4VIVrHAGiBKNF1CtIjP3T1NMFOnolku27B8rDk75m7n9l8PgCTeuSYh1D
         iFYOcFdWsJcPLLhmszcKTG4mphaKZA76IR9IHXmwYrbxnznmqfYhW8BxIUgyWZJGvvq1
         CeKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976320; x=1798581120;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KllvYQhdpEtF1T7bZHbTYUUuk+DCow0Xa6pPe54FLC4=;
        b=tUOZLHVmKcI/2c3c7/aXh194RcS4lp0Zc4T+q7RStZ00dZ+9kwteROumLC/IhoXsHb
         /LEom8Gj+ojecmiqdozzzX5ITZI85fYU5LxggZiTyqTVwyooQL1/B5B9AylcBmIf87kl
         jSqb23xM3apbxOWTM9tPhRPHPkmvuR5//Rz+VVTr7NxV2f/6eH7/62E56AFJcc6wJmXm
         5J/nKbX2+beg2z/JaM1/l0Cfj2IMYTgO1N54tBXeDl7PyWPqa5c5FTnXIy80I/GXnAZO
         MlFHQu51Yyb3gua9n2wnoqDTI0mxXbOlqa7FaFwUuE0cOSITTdTvBOJ+XHrIrL3LQ3g/
         AtyA==
X-Gm-Message-State: AB4q+uHX+rLim4ChUbecbFf7c/vBoFmTvINd3RlKJPGiawWSNqJb6gdE
	VsNN8lu2zjpYbm4k5ta9dtqr+qd4dcGg25bASd1WG84EzlSJVUT9YAIs
X-Gm-Gg: AZFdTZcANNPcxLaZbEUeNTdL0FmPKhrOniO2zngXWxbJ5ZCIOUfeVU8E3AWSgJuOlNE
	UxVU5czcX6IWWE0bb7XIWgV3lqdBUfTp0U8JeJ1p3iXNROfl06biZ8b+zHd9nYdJ53CfWik7EYQ
	O/NWyfVa4dCXTwtCPShBObqm2T7W8sF4xtdCENoVYD/fPLwXZhWzPZjJ8lxsmNLYcfJEj4Yct3+
	99uD7Wg0QLZ8ZevM220JVOqDjyl5E6My/uKZonYibwDWZ4lOJxipMs9Nh7TC++AhkqLK1Wrzd3v
	2xKWPlLitcsgGlWfWWarHJSy0eGSsTqnIvOymhjIZZkA4Wr3zpsZJ6v8c5MdzlXpWqhtypf0U3x
	NuAdYDsQviGi/W3Z/Q2VtrrxgH010t40E6h/O7gPsvYJva9yj8dnSFZCHIQ2KRkHzYf8+8uyqTE
	keE3JOkNWx9SrT7jjRRmrwRFxok4fNir4/bOa7EH/+E8HlrMYdSjxy1/1dCpMH1/hlBaRkf68L9
	c24nt0DRu6vAjOkPRWEEHmgmw442w9vZMvKWRmKmgkmoi7YKksZRi44u5Db7RRczVZDXt01OcW9
	CmgOcAXJYYjfnew42RADs27Ua0+xnGCs3uR6w63PI3TPqKwmcbaU17BfbyzdICr4UJP+TdBo0HK
	r0YGcD3tWsN+Yu1bnMqUZNFCw2RHH+b1CzpSvjK0=
X-Received: by 2002:a05:6820:1786:b0:71a:ce08:baeb with SMTP id 006d021491bc7-73ac61acc6fmr2499413eaf.49.1797976320149;
        Tue, 22 Dec 2026 13:52:00 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512097ae65asm10638914fac.6.2026.12.22.13.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:51:59 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ben Greear <greearb@candelatech.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Luca Coelho <luciano.coelho@intel.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: iwlwifi: pcie: unmap TX buffer on bounce workaround errors
Date: Tue, 22 Dec 2026 21:51:56 +0000
Message-ID: <20261222215156.2691527-1-bailuyao1997@gmail.com>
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

When a TX buffer crosses or ends at a 4 GB boundary,
iwl_txq_gen2_set_tb_with_wa() copies it into a workaround page and, if
the caller asked for the TB to be unmapped later, maps that page with
dma_map_single(). The caller's own mapping of the buffer (oldphys) is
not added to the TFD, so the callers' error paths, which only unmap the
TBs already in the TFD, never release it; this function has to.

Two error paths in the workaround do not:

- If mapping the workaround page fails, the function returns -ENOMEM
  directly and skips the unmap label.

- If iwl_txq_gen2_set_tb() fails after the copy, oldphys is overwritten
  with the new mapping and meta is cleared, so the unmap label unmaps
  only the new mapping.

In both cases the caller's mapping is leaked when unmap is true.

Jump to the unmap label on a mapping failure. On a set_tb failure,
unmap the new mapping directly and leave oldphys and meta alone, so the
unmap label releases the original mapping as it does on success.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with an emulated IOMMU and a test module that sends
frames through iwl_trans_tx() with the frame data mapped so that it ends
at the 4 GB boundary, once with more fragments than the TFD can hold and
once with the mapping of the copy made to fail. Without this patch
DMA-API debugging shows the original mapping still present after the
frame is freed in both cases. With it the mapping is gone.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: c4a786b32621 ("iwlwifi: pcie: work around DMA hardware bug")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

In the test the page allocated for the workaround copy stays allocated
and mapped after either failure, with and without this patch. This
looks like a separate leak on the same paths (the error path of
iwl_txq_gen2_build_tx() does not call iwl_pcie_free_tso_pages() as the
A-MSDU path does). It is not changed here.

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c b/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
index b235a4539d7c..fdd440c3321f 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
@@ -118,8 +118,10 @@ static int iwl_txq_gen2_set_tb_with_wa(struct iwl_trans *trans,
 	if (unmap) {
 		phys = dma_map_single(trans->dev, page_address(page), len,
 				      DMA_TO_DEVICE);
-		if (unlikely(dma_mapping_error(trans->dev, phys)))
-			return -ENOMEM;
+		if (unlikely(dma_mapping_error(trans->dev, phys))) {
+			ret = -ENOMEM;
+			goto unmap;
+		}
 	} else {
 		phys = iwl_pcie_get_tso_page_phys(page_address(page));
 		dma_sync_single_for_device(trans->dev, phys, len,
@@ -128,9 +130,9 @@ static int iwl_txq_gen2_set_tb_with_wa(struct iwl_trans *trans,
 
 	ret = iwl_txq_gen2_set_tb(trans, tfd, phys, len);
 	if (ret < 0) {
-		/* unmap the new allocation as single */
-		oldphys = phys;
-		meta = NULL;
+		/* unmap the new allocation, the original one is unmapped below */
+		if (unmap)
+			dma_unmap_single(trans->dev, phys, len, DMA_TO_DEVICE);
 		goto unmap;
 	}
 

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

