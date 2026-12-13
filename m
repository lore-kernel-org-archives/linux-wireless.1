Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171210;
	b=x8cGB1C+uUrpkcsj7UeCKgs3wVbv5Fl/hYps4gc5rjkLf5DXJtxWeInCMWkBp9jHFOOl
	 ZCcysvhRyjLOdYg9EOE+PPl/ni2vfvp2RWtJbw35wOkCpONUB89k/TgGzvTZzk/NYCFYO
	 HIA6tRRMmWyeOfzRnRjwrEGLS7Yl/W+fNf/0Dba5p6mx5K2NGV4Y5MCohOe9ChUv9XjQ0
	 LBKvR+C2FowJzVE7jKfFS36hWlw/KTsLplKpUmUHJ9zK0wXsPuk5U+iDIjDg90cV4OxHG
	 PU9f7wUdp8VC7ep86iHdR6QsrHgO1EvoDD3dW5UEb8diTk6wX4P4RO09iVDu+JmwHCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KYWOu1CvqS+cRO03TkJuBYF5W+B4nsadYlC4JPFpZV4=;
	b=31QF8XN2hRi5QLJvKuBVcMwjAMzHSItlStdRsxZjbkHBRHAgjaBkCUZh4EEPY0JH2wKZ
	 7s/mgU7QDy1Clq2eqbBOg1zoIHB8kv7lxG3iHfMSy8tx9sDSeBV34SF4FE9M6zAt5zWLy
	 VjyByOvW0M2WCtd9YDrg7P5m2R7mftiXahZVFp0LUAFZdDZp/Iu7KjfP4JI8tmxjDvA3/
	 PVfgdp6X0HXHS6S2aeEpbeP9o4mlTcgH6ng1mF637SqNzTpN8yBGGn6boLNPM3qWqwfeu
	 +YgOikK9c3EcQJDYgyYtfUGtFlr3lxEd69Rfx4Fyb5orYyPdkaXK4NoI/FFgeGpPDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bIhc7RzO;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD48606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 14:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bIhc7RzO
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2112663c88.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 06:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171209; x=1797776009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KYWOu1CvqS+cRO03TkJuBYF5W+B4nsadYlC4JPFpZV4=;
        b=bIhc7RzOcl2NDprI9wtV0Ko1D/oOzugPBsDIp8WUgwzN81pnxy4Pvmjl7vvQDnBZdt
         nHDZhTzTxfILDHJkoSiM3InwW+0aZAAIbj58zp/4KWJcSYSB8rEV1vxDqdFU4fbW2JeG
         n0ktMyM8tVDOnBuNc/rFcNumqio5LN3FI+fXB12JzBG2Vuarsbf3WPgYSoiibz3ImdTr
         iV1VCQ1AIQtJmiRNwD4+oESDt18RCgRP9x9nK0iylwM8X5nGytKwp16+FGe1MV+goyGJ
         cOZQF/5/7e6WH7/Y9OZlUWPS9kKmHW1/zaMmuRxIbjsxuI273XXGJMImei0W1cP9nPC6
         wmUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171209; x=1797776009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYWOu1CvqS+cRO03TkJuBYF5W+B4nsadYlC4JPFpZV4=;
        b=n3HiRgQyHfexItOIPfS8v7+Y7EsCqGWDPei9xaWGThuZE5y/IvNEZh2/H5XJbqrymS
         o/m46XbMmbXIzTc0NLxh8ZmuC31fDKLpA/H/MkIm3NptYi/QRZwywpVQLk4IJNcn0Hbx
         mpDbCX9GbNGK7TLVN3cyUc0t83YL+LHSFK6LOU6ElB6W/2dHU2/b5vQMk6IiBAwFkNjM
         mf2RCzfDEzaA0nUL4E3u5u56imRT11p0NnQfSVfeozy6HAgmeSxu3uWEqZgsrtBKr9fH
         0BPdbfuOuShrkKVECiB9KHeotxVWQZXllB7giCjwQxctrbRYXF6W0hS+DKgsZ43C+Gm7
         ejVA==
X-Gm-Message-State: AB4q+uF9rfqIExDDQqGCHNVJa1G9A+RhzrU58DDNqeckq0zgsR1DQf7e
	CyfDi0MHuVGAxv3QtGUKqePkUsM5QseHbg1KYcXlw3JTqqrM17vjVHci
X-Gm-Gg: AZFdTZc6hOgnzai1R9MURKiOq8nFp1cHthL3HDXWjE66HYx6AP53u/7PhlG/ZAnQxNq
	8wLlA6u/A4eP8uUe4Ekk0kY8djvV+ozN596t+LJCewYuZLHkesbM/3/kMEj/tCrHhKINGY/kVSp
	jBeXfCdrCDGTHJPvff7xP7c8TgdTskOBdNBd9dcpj6Ke4BfypFVEZqQJoI1h+6VbArDGrQ6/294
	16fgwzWR3boFSYugtSu2NXey4wFKI39TC3/XHNRUPseV3bDrSXkpvFrpyApTgz8MZyKjQ5DjWiA
	C68Cpg17aUqEckVvi/0YRrdodhOUL8aTv0sYJhnZyhZM44WPwONDn7qSjsLo7XHKsN4xkbP1UOR
	WmMGWddErWm5e56fu30mY0vTHCVGMFO/IY1u4JmMtNluDTEqn6wifI/WS8dskd2TmXth8yEsvdF
	yOp75MYFUfV/5joM1gFCgyUHKHYupIa5J4JkIt1/W5vBE0X3P9zhLy8qf+SmfbDFU+avulctjmP
	vFZuuf5k8FnT3gm4CYnu38C+ungy6qgFqR8eP7Le3t07y7ITzOeCldE7VDzSr/3y8moIr6PBMuH
	NhTEjUxwJB/kwEOhlSoDELc3uaAX9JAAK0Z3Rogn32luoFT2PgFGqW2umSgpYmi43/IjIRdacRy
	/T/CZzz3pKO+pJ/MEzEuQa31f8rE=
X-Received: by 2002:a05:7300:7496:b0:389:a992:beeb with SMTP id 5a478bee46e88-389fc948884mr4710290eec.14.1797171208666;
        Sun, 13 Dec 2026 06:13:28 -0800 (PST)
Received: from CHARIZARD.lan ([152.59.79.53])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm20395146eec.3.2026.12.13.06.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:13:28 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: [PATCH] wifi: ath11k: allocate RXDMA monitor buffers lazily
Date: Sun, 13 Dec 2026 14:11:36 +0000
Message-ID: <20261213141136.5316-1-sahilbakshi2001@gmail.com>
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

When rxdma1_enable is set, ath11k_dp_rxdma_pdev_buf_setup() eagerly
populates rxdma_mon_buf_ring with DP_RXDMA_MONITOR_BUF_RING_SIZE (4096)
RX skbs at pdev initialization, pinning host memory even when no monitor
interface is active.

Defer populating rxdma_mon_buf_ring until monitor mode is started via
ath11k_dp_tx_htt_monitor_mode_ring_config(), before enabling full monitor
mode or configuring the HTT monitor RX filter. If the ring already holds
buffers (e.g. monitor stop followed by restart) or monitor mode was
already active during setup, reuse the existing buffers. Once populated,
buffers remain in the ring until pdev teardown in
ath11k_dp_rx_pdev_free() so stopping monitor mode does not race with
NAPI/DMA or desynchronize the LMAC SRNG pointers.

Signed-off-by: Sahil Bakshi <sahilbakshi2001@gmail.com>
---
Tested on OpenWrt (backports-7.2, Linux 6.18.67) on a 512 MiB dual-radio
JioRouter AX6000 JIDU6411 (IPQ9574 AHB 2.4 GHz WLAN.HK.2.9.0.1-01890 +
QCN9074 hw1.0 PCIe 5 GHz fw 0x290b8862, FW memory mode 2):
- Saves ~36.8 MB idle MemAvailable (161,696 kB -> 198,492 kB) when no
  monitor interface is active.
- Verified monitor start -> stop -> restart capture cycles on both
  radios (including QCN9074 full_monitor_mode) with 0 RXDMA overflows in
  soc_dp_stats and clean dmesg.
 drivers/net/wireless/ath/ath11k/dp_rx.c | 31 ++++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/dp_rx.h |  1 +
 drivers/net/wireless/ath/ath11k/dp_tx.c |  7 ++++++
 3 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b34..3dc2d9a70 100644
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
@@ -501,7 +529,8 @@ static int ath11k_dp_rxdma_pdev_buf_setup(struct ath11k *ar)
 
 	ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_BUF);
 
-	if (ar->ab->hw_params.rxdma1_enable) {
+	if (ar->ab->hw_params.rxdma1_enable &&
+	    test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags)) {
 		rx_ring = &dp->rxdma_mon_buf_ring;
 		ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_MONITOR_BUF);
 	}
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

