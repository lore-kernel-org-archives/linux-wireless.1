Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955706;
	b=c5ZNSrXzsc+BJGw7WRyQlqyB9/bujuWKta7qEx0WSMT7fORxFufhMu1mjkTZeWhxFbrk
	 W8zsc4oe5bUW9ma5hZ+Ty/cxhj8tuRDx2QLawfDTxQ4q0Q30a34GyI81M0N8rQ4tCPdys
	 VZavzSXVSjGMeF+4/AGjHPn+ZkrCrR0MQ9Zo/mAG6L+LOsoykhn4Euu4oEJ9KNRV6Jphv
	 OHQxsst9ElscBwqNfGxYv1tokcC9CSWKPTuojjxMnRzEGEQDZ9hk9M3tKokNHhVrxmrYK
	 n85nHNlkS/XGiAu/jv/fFf51kQE8bEhOWUt9BSQ1smYZ7qeJTh0TXu8u69FOOhMgj6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qu0U7JqXxT4AwEN2mNQfxhK6WTZ5HsX2zL5ytSUSAqM=;
	b=ZWrVo94p0c6uA/L5a+nmTIBgf+3guW791tTAAU8AYVPi6y/hvwqT+tACW+ZSKuokhNNc
	 RoV/R0HNHtKY5gLnfIAp+bXkxyyda4z97bxtWb3DuX5DyhHAwKg0gomVswcbU2vUR+jeD
	 8Di3Q2PCTfyxmjruWdN10qBYo69JiCYEvr3+Fy+536XWkSOkDl1+xjAe6NiAleJbdnrp+
	 e409x1H13x+XTAZlZwKlUR7zKF4j9WM6JGlL3yzhKH7jpzCMA6yVy6Eh4xJJZBBhI/8qs
	 gPqfTMUCDdTxVi8mkNaVmzyFvB6kEbC5l33GK0E5JGTaK7sTA+0P232ub3L6BaYcrEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIMqePrB;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5893C606A688
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 16:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5893C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIMqePrB
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1021174a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 08:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955705; x=1798560505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qu0U7JqXxT4AwEN2mNQfxhK6WTZ5HsX2zL5ytSUSAqM=;
        b=rIMqePrB7skCBlLpVH34M+NQ5ZlaayTjVIAFjSK/JhQ9nT9chVpQ1ZQF7zuXHBSdjo
         garQRaA0wl2GyFhqSY2OgZn+EpjyNUHYUjRXiIzFxGh631/NRLpKwrS91J6VTNre0ab/
         eAbAJJ+s5PhRdNRvXna8SKoUGVdC1/gtL5voWglqCxEBcCmz39A/DP+XAB9gOOJuAM8O
         gfshk3n76D+B6Gk8FST9Fph6pU1dLqlqohh2+xsXnJGuySLO2rht7Vj6WwxgjSy+RrIN
         EPFavFZw38WTqAGm+Aigx47hvn2zMVwDvAJGxnh0eMjf0gZV0XfhS6qooxB/PPQR6BMh
         SYmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955705; x=1798560505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qu0U7JqXxT4AwEN2mNQfxhK6WTZ5HsX2zL5ytSUSAqM=;
        b=lHJ8t6Do9bL1vR6obP1qrpMJdSNUwSGbLndIDMcWFXKVdZr9wJeP/f0dOFgti0jfnH
         m1MlXXlnLMVX6bCorH2h5Pl2G9SeXbka6SmEgaDpJta8IGmK4ZAx6Hr2SEW3atDHAiLA
         US5CusZv2zKvikE9nXMUV9tkwV5puZ0cAa8Pdk5nnux1D5+IQhzo/nfgD9Sy+QIWRwJs
         xD++V3E3Qp+neh5e/gBYz1yBZC4Ak4YTsJ8xMqD1o/voDV6/wX+J8v16DYfiywjjnosK
         fhOIcZEZy2pcpygIiEANAzlf+939zSLcbwR3zhXb8FVzjGwAOpvmANIggsK2qvlD7dml
         7mFA==
X-Gm-Message-State: AB4q+uFhrbSBykViwRgBb7aezbpDsJoQzaw4OFFdfsVVqt1/eXqXU5rj
	ZMrmjRc1ZgNGWXsAIHWSWpD3WhuMaMZIhtb3As0NUZtE21g/AGfycamI6rvE605jPcw=
X-Gm-Gg: AZFdTZfOf9uCDNsBAm9QDus+ZZTIZhbIy2PscBg2egnNwivRsJafsfzUhuxPz3tRCMp
	WUX7I+uHy2GRa79Nt0m+GNqI7ABroKuzY2PIpxCadlIB93DXBwRauAgQMfgnRCn1s+7GR+AOuyH
	iIp3K09lF9mU2AaaAgBSbBNnrqVHjlWn4+rH3usFRcJ71g5sC639o5EerIKPvRWukRmiwuroMjO
	vodHxtvZRFlm0uEZVbJITNTzTwG66XdfjF0LefBc3A5gMNK+ZSMXa6vBYiuFFUgVQJfrkeesLE6
	bhO87zQYWxH4uOsuJ6u7nUD7jkwrOFyM/oONJumDWrqlUCdksyzyP4PPvpBQrcAH2Xcc9JC3moL
	LSvWSycwfkt5+cU+JKOvjfh7iXmHrtgrvZ7RvcCvC47u7oSl/rCvNze5Mj3229jdBW2NpqvFK/H
	0llXrZNE6FVy1AUabkw6jKAh4UXYTZZwQbKgI8Qd/fZtR/Vjg15wurlA3L9lsD5jqLaSx/Byb3v
	SpAQSWSMYsV3+PladgcNHaAMzRqVeDRGuqVGDhYud7wegyFUuzauoZKUosymWplDS+dwUW0fXEn
	OciwGFuItHaJjyC/s6mioOg1+pyR6wfito4iQ4cCsZp7UrqEpQNOMAkzzKqdBIfF42h42HBpu5B
	yKLfko+OxR3CJtSBPova1EA==
X-Received: by 2002:a05:6402:5007:b0:6c1:e2ba:70e0 with SMTP id 4fb4d7f45d1cf-6d2ffda176amr1485171a12.32.1797955704472;
        Tue, 22 Dec 2026 08:08:24 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:24 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 04/13] wifi: brcmfmac: pcie: set up the common rings of PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:07 +0100
Message-ID: <20261222160816.946121-5-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

The common data rings of PCIe-IPC firmware have compact work items of 8
bytes. The two control rings have the same messages as before. The firmware
wants to know the type of the items in addition to their size, and the id
of each ring.

The ring counts are in the same three fields as in versions 6 and 7, but
they mean all rings to the firmware, all rings from the firmware, and
flowrings, in this order.

The driver has accepted implicit DMA, with which the firmware takes the
ring indices from host memory. So fail if there is no memory for them,
instead of going back to indices in device memory.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/msgbuf.h      |  9 ++++
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 47 ++++++++++++++++++-
 2 files changed, 54 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
index a42edc9f3e96..48a67e62c1ab 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
@@ -23,6 +23,15 @@
 #define BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE		40
 #define BRCMF_H2D_TXFLOWRING_ITEMSIZE			48
 
+/* the data rings of PCIe-IPC firmware have compact work items */
+#define BRCMF_H2D_MSGRING_RXPOST_SUBMIT_ITEMSIZE_IPC	8
+#define BRCMF_D2H_MSGRING_TX_COMPLETE_ITEMSIZE_IPC	8
+#define BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE_IPC	8
+
+/* format of the work items in a ring of PCIe-IPC firmware */
+#define BRCMF_MSGRING_ITEMTYPE_LEGACY			0
+#define BRCMF_MSGRING_ITEMTYPE_CWI32			1
+
 #define BRCMF_MSGBUF_MAX_PKT_SIZE			2048
 
 struct msgbuf_buf_addr {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 26a2fea75229..adef74025f75 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -257,6 +257,8 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_RING_H2D_RING_MEM_OFFSET		4
 #define BRCMF_RING_H2D_RING_STATE_OFFSET	8
 
+#define BRCMF_RING_MEM_ID_OFFSET		0
+#define BRCMF_RING_MEM_ITEM_TYPE_OFFSET		3
 #define BRCMF_RING_MEM_BASE_ADDR_OFFSET		8
 #define BRCMF_RING_MAX_ITEM_OFFSET		4
 #define BRCMF_RING_LEN_ITEMS_OFFSET		6
@@ -454,6 +456,22 @@ static const u32 brcmf_ring_itemsize[BRCMF_NROF_COMMON_MSGRINGS] = {
 	BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE
 };
 
+static const u32 brcmf_ring_itemsize_ipc[BRCMF_NROF_COMMON_MSGRINGS] = {
+	BRCMF_H2D_MSGRING_CONTROL_SUBMIT_ITEMSIZE,
+	BRCMF_H2D_MSGRING_RXPOST_SUBMIT_ITEMSIZE_IPC,
+	BRCMF_D2H_MSGRING_CONTROL_COMPLETE_ITEMSIZE,
+	BRCMF_D2H_MSGRING_TX_COMPLETE_ITEMSIZE_IPC,
+	BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE_IPC
+};
+
+static const u8 brcmf_ring_itemtype_ipc[BRCMF_NROF_COMMON_MSGRINGS] = {
+	BRCMF_MSGRING_ITEMTYPE_LEGACY,
+	BRCMF_MSGRING_ITEMTYPE_CWI32,
+	BRCMF_MSGRING_ITEMTYPE_LEGACY,
+	BRCMF_MSGRING_ITEMTYPE_CWI32,
+	BRCMF_MSGRING_ITEMTYPE_CWI32
+};
+
 struct brcmf_pcie_reginfo {
 	u32 intmask;
 	u32 mailboxint;
@@ -563,6 +581,16 @@ brcmf_pcie_read_tcm8(struct brcmf_pciedev_info *devinfo, u32 mem_offset)
 }
 
 
+static void
+brcmf_pcie_write_tcm8(struct brcmf_pciedev_info *devinfo, u32 mem_offset,
+		      u8 value)
+{
+	void __iomem *address = devinfo->tcm + mem_offset;
+
+	iowrite8(value, address);
+}
+
+
 static u16
 brcmf_pcie_read_tcm16(struct brcmf_pciedev_info *devinfo, u32 mem_offset)
 {
@@ -1339,7 +1367,9 @@ brcmf_pcie_alloc_dma_and_ring(struct brcmf_pciedev_info *devinfo, u32 ring_id,
 	u32 addr;
 	const u32 *ring_itemsize_array;
 
-	if (devinfo->shared.version < BRCMF_PCIE_SHARED_VERSION_7)
+	if (devinfo->ipc)
+		ring_itemsize_array = brcmf_ring_itemsize_ipc;
+	else if (devinfo->shared.version < BRCMF_PCIE_SHARED_VERSION_7)
 		ring_itemsize_array = brcmf_ring_itemsize_pre_v7;
 	else
 		ring_itemsize_array = brcmf_ring_itemsize;
@@ -1355,6 +1385,13 @@ brcmf_pcie_alloc_dma_and_ring(struct brcmf_pciedev_info *devinfo, u32 ring_id,
 	brcmf_pcie_write_tcm16(devinfo, addr, brcmf_ring_max_item[ring_id]);
 	addr = tcm_ring_phys_addr + BRCMF_RING_LEN_ITEMS_OFFSET;
 	brcmf_pcie_write_tcm16(devinfo, addr, ring_itemsize_array[ring_id]);
+	if (devinfo->ipc) {
+		addr = tcm_ring_phys_addr + BRCMF_RING_MEM_ID_OFFSET;
+		brcmf_pcie_write_tcm16(devinfo, addr, ring_id);
+		addr = tcm_ring_phys_addr + BRCMF_RING_MEM_ITEM_TYPE_OFFSET;
+		brcmf_pcie_write_tcm8(devinfo, addr,
+				      brcmf_ring_itemtype_ipc[ring_id]);
+	}
 
 	ring = kzalloc_obj(*ring);
 	if (!ring) {
@@ -1437,7 +1474,11 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 
 	memcpy_fromio(&ringinfo, devinfo->tcm + devinfo->shared.ring_info_addr,
 		      sizeof(ringinfo));
-	if (devinfo->shared.version >= 6) {
+	if (devinfo->ipc) {
+		max_submissionrings = devinfo->shared.max_submissionrings;
+		max_flowrings = devinfo->shared.max_flowrings;
+		max_completionrings = devinfo->shared.max_completionrings;
+	} else if (devinfo->shared.version >= 6) {
 		max_submissionrings = le16_to_cpu(ringinfo.max_submissionrings);
 		max_flowrings = le16_to_cpu(ringinfo.max_flowrings);
 		max_completionrings = le16_to_cpu(ringinfo.max_completionrings);
@@ -1458,6 +1499,8 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 		devinfo->idxbuf = dma_alloc_coherent(&devinfo->pdev->dev, bufsz,
 						     &devinfo->idxbuf_dmahandle,
 						     GFP_KERNEL);
+		if (!devinfo->idxbuf && devinfo->ipc)
+			return -ENOMEM;
 		if (!devinfo->idxbuf)
 			devinfo->dma_idx_sz = 0;
 	}
-- 
2.56.1

