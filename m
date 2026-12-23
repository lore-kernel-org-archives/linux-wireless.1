Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046833;
	b=f3ypZ/ogZ6bgQ0/kF3i3TRzCB2nPtytfeKuhIS7hqSY62UUMaS34UKttuyM/GOYzl0wh
	 XUwtBtjTkznXhigJP7jspNYnoRUPKzycBxPJ3o8oPqDNN1mqBGkGDs4q1TIl0ZVRW/h18
	 DhAzFvERSuMBLFR9wO3waS7zaxSrEMl5mOG+wdoRBTNHHuguQESRsIK9nudK+B5Iit1vO
	 mzkAfVlE7UCr7ixtpY312LXCTzxOOQF1ulgL7uENBO1sVC7aQfUjLej0nRJ8ad1Bx5HJL
	 AP0GxUHdtPvtKKnZifWKye+G1T6dkbh0mGQhIvqXPBAsvg+jOymGUluwJy6rxor1Z/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=K6klSwTDyO9sDpV9jwFSwm/lGs1Z6UdWq6Nx0nmfYeI=;
	b=cvkDmFFPmQXUFR4EhFrmvuEkYPGIML5lqrjFR0blbNxndNS+mIlvz89Y7gDIWTN3JxEp
	 f2sZoHCEk1tjSWqAbe4xLYa+IDV7QIrhiTFDgo4HCrq3V6v/HhSYiMICq8Ln/TkaGrCdn
	 5Xtp0f8Wut/vvWRRHP5n0D4kdLRrzo58O2NdlyCZ0i8hWmIiJLx1BOyBeHwkeRGxWhff/
	 mJ8F1dt3HKO+e/llo/VQghEUttdIo7NKn9Cz/PJTIavlUf/yO/MefK9uqSv38J5esquEz
	 AhbfS1Br9LkzMJnAQ4ZJF+02ze4NN4YPpZGg7Sb6mqOL2PBhPyzgRKUpj4zECOWS0cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssCB+ZmJ;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55429606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 17:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55429606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssCB+ZmJ
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1010124b3a.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 09:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046833; x=1798651633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K6klSwTDyO9sDpV9jwFSwm/lGs1Z6UdWq6Nx0nmfYeI=;
        b=ssCB+ZmJYmb91OfCo7vrPFsO285T7AFM0Y8JDbCxsPAe5XZKVA3e9Iwy2AjCJtmpnU
         espYUdkdGNaW87zaMqXfur3SuWe5OyyIfr5HFwUUlIB9tPmBGkL5zXkHfdxv1A0T4E6J
         y75Ud/KGBaponwYS3VeS+ZcB5/44OM1MjHg+MFTwQoOs3kcpDH06fmFhiE9o/zT6lXIj
         k3XpDnuIHPZzTSuCl8pOag24yDBI/GHMRXdl/ya5c5sj6OADMw/FxxPGpIoOwL8QNSzc
         /A5e8mLztIez+Pvzyu8EF1tWhIFvbNWdYPUB+uAWRsDYsx2VgaE4QhU/hI9YeDxt0cGB
         f3Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046833; x=1798651633;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K6klSwTDyO9sDpV9jwFSwm/lGs1Z6UdWq6Nx0nmfYeI=;
        b=kEQSvgdX6/m5qb0/ZkCA//q38OcNgQKVOFT6KTJ9upUHti1LjPSY8EK3qFp3dqAg4g
         gT1RHhH1oAy18k+xRKGM2eW2jGuDntL0jTIYspi3k3P/JYTumg491DS5EK1siKOh90+v
         35O7Hw0SByEyKy/h9Ept9cOHTORbwwF5M8aLronmeyfNDUD55uhg2FjDIEQuiVpTDiP8
         iIZYvDakXdtyVIB7xHTRCrqUeZwg6DwtZ3184q/T58qCQuymDHvO8v3UlsTr/5K4noYb
         qS85ejrtA+nCgal/Y5kPUUDikSu7afC4OgW1tQ+gzRVgackZEcEx0AyULL3tessFbv5H
         zYqQ==
X-Gm-Message-State: AB4q+uFrP5NEAMARsnsxNv8G7Y/Hcx88uM2r4iEoNzXy2ZqAuKiIRljO
	iNExVOCPn/BlSi+zD4Ux4SXWLICudXxDG9TVZLC5IBMllhtpUkCb0mxE
X-Gm-Gg: AZFdTZdo/2rmpQN/cOmpPTUv0Wag8R5HU2D3QCwqJ3ThuXi5dKige95TBSGKhInE5pP
	hijvsagZrCeK3WlQ+PcPaU6zuAoDan7kK09gCA4VaGWFOrkH/roBAF7kKNJIcyBwV2kA8GvFr95
	6jK8AwxlSUTtSEu5grnTKd3XnLFCv1xZROIRY+LGHprM7JWvIojlFpTR8HuxpZTpzybILNbc0Dn
	2WtoPUEWZseBE1eZvVOuw2mlpe5As9cfptz9X8zqHJAvghXHlKWsyrvkKgHoRNxDTIvHzaI9142
	1QdJ62lVcrTNcASpgFafrNn2joX2/dcCyiBI+afyO9bueGEoeZB07gN+4jPOUpqeamnvs49ChWI
	KPGidqLD9RSYBUBRTzhqT36S+RRyrW6b3XZEyvmzOm8t18Jt4h/T6wHrwtV3ToqQf48y8u7IH9r
	y5wCxO30oN8k3IC9IxOa6u0rBGlbCPt+ckVTD0cxWUkxdO0nhpERBLrq8gRT7ZWM6TxHhNTPH5G
	qO6xz/qrImXzzdLn4QzVLm+veB7B3AeTYynXtLBe49GOduqyUnku00uG/iecsrAI4rvt842uh0b
	pilumMbtpzEO/LNl44mqIT7hJO+RBPH6xRqGmYJfgu77N+7UPezZc+gfiUHRW46kGc6ZRMmSRM5
	dYXVhKAJfj48dWbfhLAP0PRhNvSuHgtC+OFewsS5YqqvCBCbHZQ==
X-Received: by 2002:a17:90b:5590:b0:3bb:7b71:4f9 with SMTP id 98e67ed59e1d1-3bbbaeb5c2fmr5954148a91.2.1798046832187;
        Wed, 23 Dec 2026 09:27:12 -0800 (PST)
Received: from CHARIZARD.lan ([152.59.81.180])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm18067818a91.14.2026.12.23.09.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:27:11 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: [PATCH] wifi: ath11k: scale DP rings on low-memory systems
Date: Wed, 23 Dec 2026 17:24:53 +0000
Message-ID: <20261223172453.1577-1-sahilbakshi2001@gmail.com>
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

ath11k sizes its datapath rings for >= 1 GB platforms: three 32768-entry
TX completion rings (both DMA rings and kmalloc-backed tx_status
arrays), a 4096-entry RXDMA refill ring, a 1024-entry monitor status
ring, and four 2048-entry REO destination rings per chip. On 512 MB
devices, these enterprise-sized rings and their backed RX skb pools
consume ~27-31 MB of RAM per dual-radio system.

Select a datapath ring profile in ath11k_dp_alloc() from totalram_pages():
- > 512 MiB: keep the default ring sizes unchanged.
- <= 512 MiB: shrink tx_comp_ring_size (32768 -> 8192), reo_dst_ring_size
  (2048 -> 1024), rxdma_buf_ring_size (4096 -> 2048), and
  rxdma_mon_status_ring_size (1024 -> 256).

Gating on totalram_pages() avoids coupling to downstream DT properties
and leaves high-RAM systems unaffected even on targets whose fw_mem_mode
defaults to 1 or 2 (such as QCN9074).

Signed-off-by: Sahil Bakshi <sahilbakshi2001@gmail.com>
---
Tested on OpenWrt (backports-7.2, Linux 6.18.67) on a 512 MiB dual-radio
JioRouter AX6000 JIDU6411 (IPQ9574 AHB 2.4 GHz WLAN.HK.2.9.0.1-01890 +
QCN9074 hw1.0 PCIe 5 GHz fw 0x290b8862, FW memory mode 2):
- MemAvailable: 198,492 kB -> 225,588 kB (+27,096 kB)
- MemFree: 201,900 kB -> 229,004 kB (+27,104 kB)
- Order-10 free: 45 -> 52 (+7)
- Sustained 30s iperf3 over 5 GHz 160 MHz: 1,892 Mbits/sec TCP UL (0
  retransmits), 1,604 Mbits/sec TCP DL (6 retransmits), 1,901 Mbits/sec
  UDP UL (0.082 ms jitter), 1,109 Mbits/sec UDP DL (0.025 ms jitter,
  0.0081% loss); 0 RXDMA overflows, 0 HAL REO errors, 0 TCL ring full
  failures in soc_dp_stats, and clean dmesg.
 drivers/net/wireless/ath/ath11k/dp.c    | 33 ++++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/dp.h    | 16 ++++++++++--
 drivers/net/wireless/ath/ath11k/dp_rx.c |  6 ++---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 12 ++++-----
 4 files changed, 53 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index be65d73b9..60e38e4a4 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -5,6 +5,8 @@
  */
 
 #include <linux/export.h>
+#include <linux/mm.h>
+#include <linux/sizes.h>
 #include "core.h"
 #include "dp_tx.h"
 #include "hal_tx.h"
@@ -13,6 +15,28 @@
 #include "dp_rx.h"
 #include "peer.h"
 
+static const struct ath11k_dp_profile ath11k_dp_profile_default = {
+	.tx_comp_ring_size = DP_TX_COMP_RING_SIZE,
+	.reo_dst_ring_size = DP_REO_DST_RING_SIZE,
+	.rxdma_buf_ring_size = DP_RXDMA_BUF_RING_SIZE,
+	.rxdma_mon_status_ring_size = DP_RXDMA_MON_STATUS_RING_SIZE,
+};
+
+static const struct ath11k_dp_profile ath11k_dp_profile_low_mem = {
+	.tx_comp_ring_size = DP_TX_COMP_RING_SIZE_LOW_MEM,
+	.reo_dst_ring_size = DP_REO_DST_RING_SIZE_LOW_MEM,
+	.rxdma_buf_ring_size = DP_RXDMA_BUF_RING_SIZE_LOW_MEM,
+	.rxdma_mon_status_ring_size = DP_RXDMA_MON_STATUS_RING_SIZE_LOW_MEM,
+};
+
+static const struct ath11k_dp_profile *ath11k_dp_get_profile(void)
+{
+	if (totalram_pages() <= (SZ_512M >> PAGE_SHIFT))
+		return &ath11k_dp_profile_low_mem;
+
+	return &ath11k_dp_profile_default;
+}
+
 static void ath11k_dp_htt_htc_tx_complete(struct ath11k_base *ab,
 					  struct sk_buff *skb)
 {
@@ -414,7 +438,7 @@ static int ath11k_dp_srng_common_setup(struct ath11k_base *ab)
 
 		ret = ath11k_dp_srng_setup(ab, &dp->tx_ring[i].tcl_comp_ring,
 					   HAL_WBM2SW_RELEASE, wbm_num, 0,
-					   DP_TX_COMP_RING_SIZE);
+					   dp->profile->tx_comp_ring_size);
 		if (ret) {
 			ath11k_warn(ab, "failed to set up tcl_comp ring (%d) :%d\n",
 				    i, ret);
@@ -1057,6 +1081,9 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
 	int i;
 
 	dp->ab = ab;
+	dp->profile = ath11k_dp_get_profile();
+	BUILD_BUG_ON(!is_power_of_2(DP_TX_COMP_RING_SIZE));
+	BUILD_BUG_ON(!is_power_of_2(DP_TX_COMP_RING_SIZE_LOW_MEM));
 
 	INIT_LIST_HEAD(&dp->reo_cmd_list);
 	INIT_LIST_HEAD(&dp->reo_cmd_cache_flush_list);
@@ -1084,7 +1111,7 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
 	if (ret)
 		goto fail_link_desc_cleanup;
 
-	size = sizeof(struct hal_wbm_release_ring) * DP_TX_COMP_RING_SIZE;
+	size = sizeof(struct hal_wbm_release_ring) * dp->profile->tx_comp_ring_size;
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		idr_init(&dp->tx_ring[i].txbuf_idr);
@@ -1092,7 +1119,7 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
 		dp->tx_ring[i].tcl_data_ring_id = i;
 
 		dp->tx_ring[i].tx_status_head = 0;
-		dp->tx_ring[i].tx_status_tail = DP_TX_COMP_RING_SIZE - 1;
+		dp->tx_ring[i].tx_status_tail = dp->profile->tx_comp_ring_size - 1;
 		dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
 		if (!dp->tx_ring[i].tx_status) {
 			ret = -ENOMEM;
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f..e5131a84a 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -78,7 +78,8 @@ struct dp_rxdma_ring {
 	int bufs_max;
 };
 
-#define ATH11K_TX_COMPL_NEXT(x)	(((x) + 1) % DP_TX_COMP_RING_SIZE)
+#define ATH11K_TX_COMPL_NEXT(ab, x)	\
+	(((x) + 1) & ((ab)->dp.profile->tx_comp_ring_size - 1))
 
 struct dp_tx_ring {
 	u8 tcl_data_ring_id;
@@ -206,20 +207,23 @@ struct ath11k_pdev_dp {
 #define DP_TCL_DATA_RING_SIZE		512
 #define DP_TCL_DATA_RING_SIZE_WCN6750	2048
 #define DP_TX_COMP_RING_SIZE		32768
-#define DP_TX_IDR_SIZE			DP_TX_COMP_RING_SIZE
+#define DP_TX_COMP_RING_SIZE_LOW_MEM	8192
 #define DP_TCL_CMD_RING_SIZE		32
 #define DP_TCL_STATUS_RING_SIZE		32
 #define DP_REO_DST_RING_MAX		4
 #define DP_REO_DST_RING_SIZE		2048
+#define DP_REO_DST_RING_SIZE_LOW_MEM	1024
 #define DP_REO_REINJECT_RING_SIZE	32
 #define DP_RX_RELEASE_RING_SIZE		1024
 #define DP_REO_EXCEPTION_RING_SIZE	128
 #define DP_REO_CMD_RING_SIZE		256
 #define DP_REO_STATUS_RING_SIZE		2048
 #define DP_RXDMA_BUF_RING_SIZE		4096
+#define DP_RXDMA_BUF_RING_SIZE_LOW_MEM	2048
 #define DP_RXDMA_REFILL_RING_SIZE	2048
 #define DP_RXDMA_ERR_DST_RING_SIZE	1024
 #define DP_RXDMA_MON_STATUS_RING_SIZE	1024
+#define DP_RXDMA_MON_STATUS_RING_SIZE_LOW_MEM 256
 #define DP_RXDMA_MONITOR_BUF_RING_SIZE	4096
 #define DP_RXDMA_MONITOR_DST_RING_SIZE	2048
 #define DP_RXDMA_MONITOR_DESC_RING_SIZE	4096
@@ -254,8 +258,16 @@ struct ath11k_hp_update_timer {
 	struct ath11k_base *ab;
 };
 
+struct ath11k_dp_profile {
+	u32 tx_comp_ring_size;
+	u32 reo_dst_ring_size;
+	u32 rxdma_buf_ring_size;
+	u32 rxdma_mon_status_ring_size;
+};
+
 struct ath11k_dp {
 	struct ath11k_base *ab;
+	const struct ath11k_dp_profile *profile;
 	enum ath11k_htc_ep_id eid;
 	struct completion htt_tgt_version_received;
 	u8 htt_tgt_ver_major;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b34..6166923ce 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -552,7 +552,7 @@ int ath11k_dp_pdev_reo_setup(struct ath11k_base *ab)
 	for (i = 0; i < DP_REO_DST_RING_MAX; i++) {
 		ret = ath11k_dp_srng_setup(ab, &dp->reo_dst_ring[i],
 					   HAL_REO_DST, i, 0,
-					   DP_REO_DST_RING_SIZE);
+					   dp->profile->reo_dst_ring_size);
 		if (ret) {
 			ath11k_warn(ab, "failed to setup reo_dst_ring\n");
 			goto err_reo_cleanup;
@@ -578,7 +578,7 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 	ret = ath11k_dp_srng_setup(ar->ab,
 				   &dp->rx_refill_buf_ring.refill_buf_ring,
 				   HAL_RXDMA_BUF, 0,
-				   dp->mac_id, DP_RXDMA_BUF_RING_SIZE);
+				   dp->mac_id, ab->dp.profile->rxdma_buf_ring_size);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to setup rx_refill_buf_ring\n");
 		return ret;
@@ -613,7 +613,7 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 		ret = ath11k_dp_srng_setup(ar->ab,
 					   srng,
 					   HAL_RXDMA_MONITOR_STATUS, 0, dp->mac_id + i,
-					   DP_RXDMA_MON_STATUS_RING_SIZE);
+					   ab->dp.profile->rxdma_mon_status_ring_size);
 		if (ret) {
 			ath11k_warn(ar->ab,
 				    "failed to setup rx_mon_status_refill_ring %d\n", i);
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92..e8dc8f6b9 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -122,7 +122,7 @@ tcl_ring_sel:
 
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
-			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
+			dp->profile->tx_comp_ring_size - 1, GFP_ATOMIC);
 	spin_unlock_bh(&tx_ring->tx_idr_lock);
 
 	if (unlikely(ret < 0)) {
@@ -701,17 +701,17 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 	ath11k_hal_srng_access_begin(ab, status_ring);
 
-	while ((ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_head) !=
+	while ((ATH11K_TX_COMPL_NEXT(ab, tx_ring->tx_status_head) !=
 		tx_ring->tx_status_tail) &&
 	       (desc = ath11k_hal_srng_dst_get_next_entry(ab, status_ring))) {
 		memcpy(&tx_ring->tx_status[tx_ring->tx_status_head],
 		       desc, sizeof(struct hal_wbm_release_ring));
 		tx_ring->tx_status_head =
-			ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_head);
+			ATH11K_TX_COMPL_NEXT(ab, tx_ring->tx_status_head);
 	}
 
 	if (unlikely((ath11k_hal_srng_dst_peek(ab, status_ring) != NULL) &&
-		     (ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_head) ==
+		     (ATH11K_TX_COMPL_NEXT(ab, tx_ring->tx_status_head) ==
 		      tx_ring->tx_status_tail))) {
 		/* TODO: Process pending tx_status messages when kfifo_is_full() */
 		ath11k_warn(ab, "Unable to process some of the tx_status ring desc because status_fifo is full\n");
@@ -721,12 +721,12 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 	spin_unlock_bh(&status_ring->lock);
 
-	while (ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail) != tx_ring->tx_status_head) {
+	while (ATH11K_TX_COMPL_NEXT(ab, tx_ring->tx_status_tail) != tx_ring->tx_status_head) {
 		struct hal_wbm_release_ring *tx_status;
 		u32 desc_id;
 
 		tx_ring->tx_status_tail =
-			ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail);
+			ATH11K_TX_COMPL_NEXT(ab, tx_ring->tx_status_tail);
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath11k_dp_tx_status_parse(ab, tx_status, &ts);
 
-- 
2.53.0

