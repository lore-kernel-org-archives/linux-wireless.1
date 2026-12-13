Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178330;
	b=e5qAo0ltlcHUTu96JxBMG6wsHGEewxYz38j3YhO/aBs+zAXGo7E3vR79+o053tW3x4Lq
	 2k9M2ekq1AkRYCtPUpyJP4Hogic9l4xnTVRgnpEGn62BSpKjPeBXQMCZsMBFR3KL5BErQ
	 IEyyD0HkQiVYcZq01tuxZMa7y7CrTlu9bwzFeOqhWZ/7joC+h9+RzrmRi6g6huwR8py8z
	 H1tb2hci7mKR0Rjb8sD/swab8z4sEbMxZhGZQGULGweqgPselnSqyvjsDme5fGSRw/4op
	 SGI4eH4q+OaB4CxVOG3AwW6mwVQkaF83XVBdvfPMx79DK708XWRxPtcVOjxAeVPx7jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kxUppdsRdtO8PAeNK+O0+2lS9MeKqTQCKcJUL+LAsxQ=;
	b=4KazIzt77VXdkx8Druo9AGHZcKEcPo6n+srYcEH36afbeQH+5ASLpQLoVE0hhIPVu3yQ
	 2Y25jcWm8ZL6woergSRKpcMBRz7Nl3bD5ocp/61ejpQd1VtGs2dYrVqimzXWQIZLgaN8m
	 9uOYkoSO1m5+SigLOJCAwg8UbHy7PfH8RquezzBhCPYPpTnjONYFY458d3wYswsNqe3Ca
	 CKYS1sJ6RSoq00H/a0LuYBTj+JYDF6oc2LTRr8xjDX4LNo27g472OrrUYhjDb1soD+8PN
	 o9Pj2XldUEqvK+cqBr+ZXA8ogcyokhLaqNzFlQXWGy2nqSP/48pW7W6CkJQ8uK3W2Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+JB8NfD;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D19606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 16:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9D19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+JB8NfD
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1c01e6581so171587a12.2
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 08:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797178329; x=1797783129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxUppdsRdtO8PAeNK+O0+2lS9MeKqTQCKcJUL+LAsxQ=;
        b=B+JB8NfDFebXj580EmZANetyKjCC8onGfatrXNM23TPOo0hoFKhQlnz5egfv08p6iM
         LdrH65EafIlZHpY/bci9xqVEn5liMZQfgzv3b6HCJQH/YEj0eoEk29jOsG+KJUOoFfCh
         /gxs88WX4PRVsSNl77jezRm750xBp355K8+WD72ozVYVhUNzIXW1/fV7yUubyb7afd/7
         gBxyYZC0pMbtSp3G6dFGg/G6Qv6CZtAzcwGzKOzcZr0He2kQiqTmSbvgJizt5vNrXgWp
         YLBI0+4IVJBhc1RifUUgZtmrc1a6p5K0jL/wlua26OWai+7V5DWiLmuh6dd3jr15FSm3
         qz8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797178329; x=1797783129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kxUppdsRdtO8PAeNK+O0+2lS9MeKqTQCKcJUL+LAsxQ=;
        b=jiA5WoLJfS5ifKH+8MOGG6JqTINzZsFEvfnxwR5Y1ycQGcEHtWnloBZ95wvqEgaDQx
         kIUf2G0tOPmWH4WK3tw7ckibltowHdBZq+tCgiRqGyhDOMzDYEqLyF2YoFsgq8MQEMJM
         CkK8wVFuEoRSsnG+dAmMBrdh0m/Qc31QsZY5q9DbrLwA0crmmbi+CLndetbN73fqmNSr
         yLw8fauCqOpUbheztHekEOeSksqBDMxH0edwTYn4d4z4/JLntuc6yp7b7O0TPT/2bTnA
         RQx2VTPOtQdhUC1SrWlsRcBdE+2bzZMI056BJXRsvja4ISzV1TlO4TEyoP2+7nDnxTJc
         qCJw==
X-Gm-Message-State: AB4q+uHhNCoffdbAHMHMktAAzqRQFolmVrhqforG90zOhc0K1fc5iHme
	5QDjv7+ZFQvPzSPncl/OxPO7qVmx7Lxy13NyeRp4wio7E9C1WXkFWVmtDon6xvYo
X-Gm-Gg: AZFdTZcUqgRBe2C+gYTnwpTjM0sNH/WLCIOLlyYzZRZBRAauIwrUmySf+S522/0Gc1R
	Bg5fJgCpoBVcGkZ6HAXC6xwQKbgaS9TNlO9UCL6o1zlbuM3zutAUIEKxWAvQGq+6/yswjhhtVW/
	xTCu4Q10khlZYIVOdSNpg1XKadRubUB/RRIr4fQH6GqK6ndKi+/1zO/BkJrDT5MW7cop4KFJG45
	YyF3mNadVM/cgHPHzyi2wsLsYpu2WyOcd99jzl6pNp3Q587FxriCuOodHU/xA5zd19bXGXGFThD
	KPfrJs2Z2md5ipQKTAt3vVKgp2ZGY/JDH15CngTFT4vVoIHAK0MpqiIpnizGC6eCZXEspL6Xzms
	PM5g6cHhxH/l82rcJwIHkzyyvhjxZxPpIYVjQ72LRW4wbkQ9PQ54EWeI1v2E85nwaoCGi+J55j5
	IIIVVPXOzvqWJA9x8hI18duS2OS7ywwCnb3d+rJeGy8RHIympKONZe9Ds99VbcgizjKpaGdyHzr
	yAIPokLVVEiziil930FdeOGkpAhAqwUeigMo7Q48/3iY20i3QlSdaDn7GWcKIj6MRZhQNzPP1Fh
	v/xCHwzxIgMrTl3V/liNtfiO6tEfEwTSVQDhxdt6VM4M5PG72EL1y520kbciuHkxwBSSe8s6A3E
	8udTleDEFHcMN9YtPHzSB3uyDNiE=
X-Received: by 2002:a17:90b:390b:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b8e06288femr3217286a91.25.1797178328915;
        Sun, 13 Dec 2026 08:12:08 -0800 (PST)
Received: from CHARIZARD.lan ([152.59.79.53])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm12774808a91.11.2026.12.13.08.12.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:12:08 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: [PATCH v2] wifi: ath11k: allocate RXDMA monitor buffers lazily
Date: Sun, 13 Dec 2026 16:10:45 +0000
Message-ID: <20261213161045.5595-1-sahilbakshi2001@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213141136.5316-1-sahilbakshi2001@gmail.com>
References: <20261213141136.5316-1-sahilbakshi2001@gmail.com>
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

When rxdma1_enable is set, ath11k_dp_rxdma_pdev_buf_setup() eagerly
populates rxdma_mon_buf_ring with DP_RXDMA_MONITOR_BUF_RING_SIZE (4096)
RX skbs at pdev initialization, pinning host memory even when no monitor
interface is active.

Defer populating rxdma_mon_buf_ring until monitor mode is started via
ath11k_dp_tx_htt_monitor_mode_ring_config(), before enabling full monitor
mode or configuring the HTT monitor RX filter. If the ring already holds
buffers (e.g. monitor stop followed by restart), reuse the existing
buffers. Once populated, buffers remain in the ring until pdev teardown
in ath11k_dp_rx_pdev_free() so stopping monitor mode does not race with
NAPI/DMA or desynchronize the LMAC SRNG pointers.

Signed-off-by: Sahil Bakshi <sahilbakshi2001@gmail.com>
---
Changes in v2:
- Drop the unreachable ATH11K_FLAG_MONITOR_STARTED check and
  rxdma_mon_buf_ring setup block in ath11k_dp_rxdma_pdev_buf_setup(), as
  ATH11K_FLAG_MONITOR_STARTED starts cleared and is explicitly cleared by
  ath11k_core_pre_reconfigure_recovery() before pdev reallocation.

Tested on OpenWrt (backports-7.2, Linux 6.18.67) on a 512 MiB dual-radio
JioRouter AX6000 JIDU6411 (IPQ9574 AHB 2.4 GHz WLAN.HK.2.9.0.1-01890 +
QCN9074 hw1.0 PCIe 5 GHz fw 0x290b8862, FW memory mode 2):
- Saves ~36.8 MB idle MemAvailable (161,696 kB -> 198,492 kB) when no
  monitor interface is active.
- Verified monitor start -> stop -> restart capture cycles on both
  radios (including QCN9074 full_monitor_mode) with 0 RXDMA overflows in
  soc_dp_stats and clean dmesg.
 drivers/net/wireless/ath/ath11k/dp_rx.c | 33 +++++++++++++++++++++----
 drivers/net/wireless/ath/ath11k/dp_rx.h |  1 +
 drivers/net/wireless/ath/ath11k/dp_tx.c |  7 ++++++
 3 files changed, 36 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b34..de81455a5 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -492,6 +492,34 @@ static int ath11k_dp_rxdma_ring_buf_setup(struct ath11k *ar,
 	return 0;
 }
 
+int ath11k_dp_rxdma_mon_buf_ring_setup(struct ath11k *ar)
+{
+	struct dp_rxdma_ring *rx_ring = &ar->dp.rxdma_mon_buf_ring;
+	bool empty;
+	int ret;
+
+	if (!ar->ab->hw_params.rxdma1_enable)
+		return 0;
+
+	spin_lock_bh(&rx_ring->idr_lock);
+	empty = idr_is_empty(&rx_ring->bufs_idr);
+	spin_unlock_bh(&rx_ring->idr_lock);
+
+	if (!empty)
+		return 0;
+
+	ret = ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring,
+					     HAL_RXDMA_MONITOR_BUF);
+	if (ret)
+		return ret;
+
+	spin_lock_bh(&rx_ring->idr_lock);
+	empty = idr_is_empty(&rx_ring->bufs_idr);
+	spin_unlock_bh(&rx_ring->idr_lock);
+
+	return empty ? -ENOMEM : 0;
+}
+
 static int ath11k_dp_rxdma_pdev_buf_setup(struct ath11k *ar)
 {
 	struct ath11k_pdev_dp *dp = &ar->dp;
@@ -501,11 +529,6 @@ static int ath11k_dp_rxdma_pdev_buf_setup(struct ath11k *ar)
 
 	ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_BUF);
 
-	if (ar->ab->hw_params.rxdma1_enable) {
-		rx_ring = &dp->rxdma_mon_buf_ring;
-		ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_MONITOR_BUF);
-	}
-
 	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
 		rx_ring = &dp->rx_mon_status_refill_ring[i];
 		ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_MONITOR_STATUS);
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.h b/drivers/net/wireless/ath/ath11k/dp_rx.h
index f69d9301e..1f84e40ef 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.h
@@ -91,6 +91,7 @@ int ath11k_dp_rx_mon_status_bufs_replenish(struct ath11k_base *ab, int mac_id,
 					   enum hal_rx_buf_return_buf_manager mgr);
 int ath11k_dp_rx_pdev_mon_detach(struct ath11k *ar);
 int ath11k_dp_rx_pdev_mon_attach(struct ath11k *ar);
+int ath11k_dp_rxdma_mon_buf_ring_setup(struct ath11k *ar);
 int ath11k_peer_rx_frag_setup(struct ath11k *ar, const u8 *peer_mac, int vdev_id);
 
 int ath11k_dp_rx_pktlog_start(struct ath11k_base *ab);
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92..757916159 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -6,6 +6,7 @@
 
 #include "core.h"
 #include "dp_tx.h"
+#include "dp_rx.h"
 #include "debug.h"
 #include "debugfs_sta.h"
 #include "hw.h"
@@ -1191,6 +1192,12 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 	struct htt_rx_ring_tlv_filter tlv_filter = {};
 	int ret = 0, ring_id = 0, i;
 
+	if (!reset && ab->hw_params.rxdma1_enable) {
+		ret = ath11k_dp_rxdma_mon_buf_ring_setup(ar);
+		if (ret)
+			return ret;
+	}
+
 	if (ab->hw_params.full_monitor_mode) {
 		ret = ath11k_dp_tx_htt_rx_full_mon_setup(ab,
 							 dp->mac_id, !reset);

base-commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
-- 
2.53.0

