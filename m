Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955709;
	b=subEYZtiY5wXX+ihHc9vEsbmM5litdISPP25SdfxgUqu0t+emr9D9Nyuo/neim+vb+Rk
	 RKCRcMIAQhGwP+VdUMtgLCc1kJGNh0oX66Eii/RD0lGm/yPzomQv6mO2XtYAxUa180mMP
	 AW59mbhjVQ7obRhiyssa8hkoaEWXcphdW6tN4qmX/EFmhXI5BE4RU1qlUgVe56e87HJ8B
	 YgSRv7EAeUCVgOqF2Zkau5NvbGYzbmMQQEEBUKAtT64u/iy63NwuTrPPnpaCka6dR4QTz
	 o4tnVeq7j2l8usTKiE0ObjlKScky7AVHfCOYuNh4bZS60LHxtNuDz90XJq6fm3nCQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6VSFId3TJg0HfsSvrECqMOosPAMmWMM29v+A5OXKFwk=;
	b=iHiheNtzrEA+SIJPe1CenAA9RHBJI4VswA5GgwNyFmePIui/oDAgPXIzxrShP47n7o6E
	 j/m1wuC0fwJCXx61H4EnzLFFgLjwP3xSwzzrqmMjbAOF7yToCv+WR+puPwOILcyPZKHEF
	 lTIRTYNS+JM5NDUtDxnzXKdXjVJvINmZ3ScY9rvi1KqwkipC9Ou56zEbEeXRgfMp3LYja
	 ejL+DH5eRLpBRATAio5FeCKKAa8ssDzZ1W0NRZ16EA8VjwpRfulwE/ZXQV4JDps/CdKHl
	 NPVWAlqGvVZpqZj87meU8KiHSqkbOELnQiDsz8fSR1a/boqNdwcPv1lNG8zV+un6pPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2elJqyZ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D862160A2612
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 16:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D862160A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2elJqyZ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566cf8359cso162045566b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 08:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955706; x=1798560506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VSFId3TJg0HfsSvrECqMOosPAMmWMM29v+A5OXKFwk=;
        b=P2elJqyZkqFstgJM8KXcKtgkRhsZOMMOgtlYyKJTXgGqDqjRgDgCRuGLeskV6z775a
         JAPk6l6PU8uGgei8L2pFa2Gz93u5cD4sjXRiYtwVUXW/XJoMp9kwHBqWCB0cFNu2x2a0
         QaEgHLu64iihnP794F8pT5ZusN52SFtS0e0Es+fs/tUCgJcDbYU4En0iULEUfJH3+xNB
         1eyPcKRiNVXshVTrOqnTNzgFGM/a8EZUye8pOioYDsCV9RLLCVpz0ShSO++pfnh4e/Tz
         rdDjozGhi600Zxl7/OwC/G1B2+rTfil/9Iyh1eGxoZYVYBUaPHcfH+KkCZEtzmVxKt8Z
         rRhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955706; x=1798560506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VSFId3TJg0HfsSvrECqMOosPAMmWMM29v+A5OXKFwk=;
        b=gOBam3iYrs5tlkxkYFvVRBd5LMJonzfenYbKs9czonWf2z7NnilWZsXp2oBrlPGu+r
         eaGfhmsQrgwY0PBxNbkvUouKxa+/S4yS/4/51d3+N5edE0Rvzmgn0SGFS07kRpIRcQDL
         mfSjYsuPPdUGBMaP5VN45SAI4kHkD2kSp+ZDg5+llBgvkG/v5NHJe4L8EhYzBKwYOGoH
         tAIWj1qSxOwpYGqX29NuhHcbZSlPPHA0fynPFlppr80IymHFqpxLZSv+WvFsemQuPTXX
         QzlKTtu/Dbe/icZDYf8sBynVHDskqYbylFiElHgnUCIZ4qVzRdCLscN6ra3jueWdghsy
         g/LA==
X-Gm-Message-State: AB4q+uHgpzbxpKWAkNCEv3Bhg86lDdaX5HfeOCuqYKVox4kA3vd1UXwf
	NcSkKrsv/V7ovZTYCsegw5XWJ3AbAQg3sSz8QJVnrTCnjH0XDhcyzoKrq6M2kN1/qZw=
X-Gm-Gg: AZFdTZeme8ONahHlWoqZA4xvtR//1U5NiYLfij6H4edSJ7dbXUMrwxQvrT56V+PDOQI
	vCUCGGAjlchfO23laieCzwX/IWAwtoGvyqRFMJUFf1jQ8Z6je2/xQmh0nHcDMaXtwyJ/b3Y444Z
	2zIpmM/Y/GK/4mEJSX6mkCgPYLTgNS8VtaHI5FvAcIW+sATevY+W+YIq+qCqjkRmz5qyKSZCDP+
	WUFnsgjNU2f16hF33r+/FL1RPYpjByFwckx/2NbAr7cTRZ9/G+pYCLy6faX0Anc+zm/sUj5s8qh
	tX6GhNOVR0ijn+8tQl/zUEwAiOUoJSd3elw1VFUNyrnpambwi79ejYAjRGMHrd8WGWOhGDt1eYL
	UWbd07oGUgp+DNTnd9jUXg3dtXqwZrsuZuGDlNwcqwnKAj7Nj7S/We1+CQTdcUXADnO9NTt5HWx
	PG/MA1kW5WYCafdm/sXx/LXMHU4vkVgFkuqHF76dgN0aAgAT1R/dB2m848UNp/JJGDpUXimDC9S
	Swz8dlrMJUcYqOYNSK5oOqBEiQiu2Jyk4VIRi39cr8l768TQKqlz3aHgygqkocae///ZVRaXVi2
	c7FNxN8y9aItd4qfF5HRnYxXj8ZuOugWEHy06r9V/aQS5gL6bXpCPJGwwbWIs6QgNiAD9ggScrg
	SqA==
X-Received: by 2002:a17:907:1611:b0:c52:bdbc:5860 with SMTP id a640c23a62f3a-c59ea7c03ecmr181857966b.12.1797955706105;
        Tue, 22 Dec 2026 08:08:26 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:25 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 06/13] wifi: brcmfmac: pcie: ring the doorbells of PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:09 +0100
Message-ID: <20261222160816.946121-7-kudzo51@gmail.com>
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

PCIe-IPC firmware answers the host ready doorbell by enabling the implicit
DMA engine of the PCIe core. After that it expects other doorbells:

- For most rings the indices stay in host memory, but the doorbell has to
  tell which group of them the engine has to fetch.

- The write index of the RxPost ring and the read indices of the Tx and Rx
  completion rings do not go to host memory. They are part of the doorbell,
  which hands them to the hardware accelerator of the rings (HWA).

Wait for the firmware to enable the engine, and then ring the doorbells for
everything posted so far. The answer took 35 us here, and Broadcom's driver
waits for 5 ms at most.

The ids of the flowrings start at 2, so they overlap with the ids of the
common rings, and they do not fit in 8 bits. Give the flowrings their own
callbacks, and make the id larger.

The doorbell values are described in dhd_pcie.h of Broadcom's DHD driver
(ISC license).

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 192 ++++++++++++++++--
 .../broadcom/brcm80211/brcmfmac/pcie_ipc.h    |  23 +++
 2 files changed, 201 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 751dfff12064..07e788f14e3d 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -10,6 +10,8 @@
 #include <linux/vmalloc.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
+#include <linux/iopoll.h>
+#include <linux/bitfield.h>
 #include <linux/bcma/bcma.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
@@ -143,6 +145,7 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 
 #define BRCMF_PCIE_REG_LINK_STATUS_CTRL		0xBC
 
+#define BRCMF_PCIE_PCIE2REG_CONTROL		0x00
 #define BRCMF_PCIE_PCIE2REG_INTMASK		0x24
 #define BRCMF_PCIE_PCIE2REG_MAILBOXINT		0x48
 #define BRCMF_PCIE_PCIE2REG_MAILBOXMASK		0x4C
@@ -150,6 +153,8 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_PCIE_PCIE2REG_CONFIGDATA		0x124
 #define BRCMF_PCIE_PCIE2REG_H2D_MAILBOX_0	0x140
 #define BRCMF_PCIE_PCIE2REG_H2D_MAILBOX_1	0x144
+#define BRCMF_PCIE_PCIE2REG_H2D_CH2_MAILBOX_0	0x160
+#define BRCMF_PCIE_PCIE2REG_H2D_CH2_MAILBOX_1	0x164
 
 #define BRCMF_PCIE_64_PCIE2REG_INTMASK		0xC14
 #define BRCMF_PCIE_64_PCIE2REG_MAILBOXINT	0xC30
@@ -157,6 +162,8 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_PCIE_64_PCIE2REG_H2D_MAILBOX_0	0xA20
 #define BRCMF_PCIE_64_PCIE2REG_H2D_MAILBOX_1	0xA24
 
+#define BRCMF_PCIE2_CONTROL_IDMA_MODE_EN	0x800000
+
 #define BRCMF_PCIE2_INTA			0x01
 #define BRCMF_PCIE2_INTB			0x02
 
@@ -287,6 +294,7 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_H2D_HOST_D0_INFORM		0x00000010
 
 #define BRCMF_PCIE_MBDATA_TIMEOUT		msecs_to_jiffies(2000)
+#define BRCMF_PCIE_IPC_START_TIMEOUT_US		100000
 
 #define BRCMF_PCIE_CFGREG_STATUS_CMD		0x4
 #define BRCMF_PCIE_CFGREG_PM_CSR		0x4C
@@ -380,6 +388,7 @@ struct brcmf_pciedev_info {
 	bool have_msi;
 	bool wowl_enabled;
 	bool ipc;
+	bool ipc_ready;
 	u8 dma_idx_sz;
 	void *idxbuf;
 	u32 idxbuf_sz;
@@ -406,7 +415,7 @@ struct brcmf_pcie_ringbuf {
 	u32 w_idx_addr;
 	u32 r_idx_addr;
 	struct brcmf_pciedev_info *devinfo;
-	u8 id;
+	u16 id;
 };
 
 /**
@@ -1306,6 +1315,119 @@ static int brcmf_pcie_ring_mb_ring_bell(void *ctx)
 }
 
 
+/*
+ * PCIe-IPC firmware gets the write index of the RxPost ring and the read
+ * indices of the Tx and Rx completion rings with the doorbell. The indices of
+ * the other rings are in host memory, and the doorbell tells which group of
+ * them to fetch.
+ */
+static void brcmf_pcie_ipc_idma_bell(struct brcmf_pciedev_info *devinfo,
+				     u32 group)
+{
+	brcmf_pcie_write_pcie32(devinfo, BRCMF_PCIE_PCIE2REG_H2D_CH2_MAILBOX_0,
+				FIELD_PREP(BRCMF_PCIE_IPC_DB_TYPE,
+					   BRCMF_PCIE_IPC_DB_TYPE_IDMA) |
+				FIELD_PREP(BRCMF_PCIE_IPC_DB_GROUP, group));
+}
+
+static void brcmf_pcie_ipc_hwa_bell(struct brcmf_pciedev_info *devinfo,
+				    u32 type, u32 num, u16 index)
+{
+	brcmf_pcie_write_pcie32(devinfo, BRCMF_PCIE_PCIE2REG_H2D_CH2_MAILBOX_1,
+				FIELD_PREP(BRCMF_PCIE_IPC_DB_TYPE, type) |
+				FIELD_PREP(BRCMF_PCIE_IPC_DB_INDEX_NUM, num) |
+				FIELD_PREP(BRCMF_PCIE_IPC_DB_INDEX_VAL, index));
+}
+
+/* For the common rings. The ids of flowrings start at 2, in the same range. */
+static int brcmf_pcie_ipc_ring_bell(void *ctx)
+{
+	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
+	struct brcmf_pciedev_info *devinfo = ring->devinfo;
+
+	if (devinfo->state != BRCMFMAC_PCIE_STATE_UP)
+		return -EIO;
+
+	/* brcmf_pcie_ipc_start() rings for what was posted until then */
+	if (!READ_ONCE(devinfo->ipc_ready))
+		return 0;
+
+	if (ring->id == BRCMF_H2D_MSGRING_RXPOST_SUBMIT)
+		brcmf_pcie_ipc_hwa_bell(devinfo,
+					BRCMF_PCIE_IPC_DB_TYPE_HWA_RXPOST, 0,
+					ring->commonring.w_ptr);
+	else
+		brcmf_pcie_ipc_idma_bell(devinfo,
+					 BRCMF_PCIE_IPC_IDMA_GROUP_H2D);
+
+	return 0;
+}
+
+static int brcmf_pcie_ipc_flowring_bell(void *ctx)
+{
+	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
+	struct brcmf_pciedev_info *devinfo = ring->devinfo;
+	u32 group;
+	u32 idx;
+
+	if (devinfo->state != BRCMFMAC_PCIE_STATE_UP)
+		return -EIO;
+
+	idx = ring->id - BRCMF_H2D_MSGRING_FLOWRING_IDSTART +
+	      BRCMF_NROF_H2D_COMMON_MSGRINGS;
+	group = BRCMF_PCIE_IPC_IDMA_GROUP_H2D +
+		idx / BRCMF_PCIE_IPC_IDMA_GROUP_SIZE;
+	brcmf_pcie_ipc_idma_bell(devinfo,
+				 min(group, BRCMF_PCIE_IPC_IDMA_GROUP_MAX));
+
+	return 0;
+}
+
+static int brcmf_pcie_ipc_write_rptr(void *ctx)
+{
+	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
+	struct brcmf_pciedev_info *devinfo = ring->devinfo;
+	u32 num = ring->id - BRCMF_D2H_MSGRING_TX_COMPLETE;
+	u16 r_ptr = ring->commonring.r_ptr;
+
+	if (devinfo->state != BRCMFMAC_PCIE_STATE_UP)
+		return -EIO;
+
+	switch (ring->id) {
+	case BRCMF_D2H_MSGRING_TX_COMPLETE:
+		brcmf_pcie_ipc_hwa_bell(devinfo,
+					BRCMF_PCIE_IPC_DB_TYPE_HWA_TXCPL, num,
+					r_ptr);
+		break;
+	case BRCMF_D2H_MSGRING_RX_COMPLETE:
+		brcmf_pcie_ipc_hwa_bell(devinfo,
+					BRCMF_PCIE_IPC_DB_TYPE_HWA_RXCPL, num,
+					r_ptr);
+		break;
+	case BRCMF_D2H_MSGRING_CONTROL_COMPLETE:
+		devinfo->write_ptr(devinfo, ring->r_idx_addr, r_ptr);
+		brcmf_pcie_ipc_idma_bell(devinfo,
+					 BRCMF_PCIE_IPC_IDMA_GROUP_D2H);
+		break;
+	default:
+		devinfo->write_ptr(devinfo, ring->r_idx_addr, r_ptr);
+		break;
+	}
+	return 0;
+}
+
+static int brcmf_pcie_ipc_write_wptr(void *ctx)
+{
+	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
+
+	/* goes with the doorbell */
+	if (ring->id == BRCMF_H2D_MSGRING_RXPOST_SUBMIT)
+		return 0;
+
+	return brcmf_pcie_ring_mb_write_wptr(ctx);
+}
+
+
 static int brcmf_pcie_ring_mb_update_rptr(void *ctx)
 {
 	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
@@ -1342,6 +1464,30 @@ static int brcmf_pcie_ring_mb_update_wptr(void *ctx)
 }
 
 
+static void brcmf_pcie_ring_register_cb(struct brcmf_pcie_ringbuf *ring,
+					bool flowring)
+{
+	int (*ring_bell)(void *ctx) = brcmf_pcie_ring_mb_ring_bell;
+	int (*write_rptr)(void *ctx) = brcmf_pcie_ring_mb_write_rptr;
+	int (*write_wptr)(void *ctx) = brcmf_pcie_ring_mb_write_wptr;
+
+	if (ring->devinfo->ipc) {
+		if (flowring) {
+			ring_bell = brcmf_pcie_ipc_flowring_bell;
+		} else {
+			ring_bell = brcmf_pcie_ipc_ring_bell;
+			write_rptr = brcmf_pcie_ipc_write_rptr;
+			write_wptr = brcmf_pcie_ipc_write_wptr;
+		}
+	}
+
+	brcmf_commonring_register_cb(&ring->commonring, ring_bell,
+				     brcmf_pcie_ring_mb_update_rptr,
+				     brcmf_pcie_ring_mb_update_wptr,
+				     write_rptr, write_wptr, ring);
+}
+
+
 static void *
 brcmf_pcie_init_dmabuffer_for_device(struct brcmf_pciedev_info *devinfo,
 				     u32 size, u32 tcm_dma_phys_addr,
@@ -1411,12 +1557,7 @@ brcmf_pcie_alloc_dma_and_ring(struct brcmf_pciedev_info *devinfo, u32 ring_id,
 				ring_itemsize_array[ring_id], dma_buf);
 	ring->dma_handle = dma_handle;
 	ring->devinfo = devinfo;
-	brcmf_commonring_register_cb(&ring->commonring,
-				     brcmf_pcie_ring_mb_ring_bell,
-				     brcmf_pcie_ring_mb_update_rptr,
-				     brcmf_pcie_ring_mb_update_wptr,
-				     brcmf_pcie_ring_mb_write_rptr,
-				     brcmf_pcie_ring_mb_write_wptr, ring);
+	brcmf_pcie_ring_register_cb(ring, false);
 
 	return (ring);
 }
@@ -1609,13 +1750,7 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 		ring = &rings[i];
 		ring->devinfo = devinfo;
 		ring->id = i + BRCMF_H2D_MSGRING_FLOWRING_IDSTART;
-		brcmf_commonring_register_cb(&ring->commonring,
-					     brcmf_pcie_ring_mb_ring_bell,
-					     brcmf_pcie_ring_mb_update_rptr,
-					     brcmf_pcie_ring_mb_update_wptr,
-					     brcmf_pcie_ring_mb_write_rptr,
-					     brcmf_pcie_ring_mb_write_wptr,
-					     ring);
+		brcmf_pcie_ring_register_cb(ring, true);
 		ring->w_idx_addr = h2d_w_idx_ptr;
 		ring->r_idx_addr = h2d_r_idx_ptr;
 		h2d_w_idx_ptr += idx_offset;
@@ -1843,6 +1978,31 @@ static void brcmf_pcie_down(struct device *dev)
 		pci_clear_master(devinfo->pdev);
 }
 
+static int brcmf_pcie_ipc_start(struct brcmf_pciedev_info *devinfo)
+{
+	struct brcmf_bus *bus = dev_get_drvdata(&devinfo->pdev->dev);
+	u32 val;
+	int err;
+	int i;
+
+	/* the answer of the firmware to the host ready doorbell */
+	err = read_poll_timeout(brcmf_pcie_read_pcie32, val,
+				val & BRCMF_PCIE2_CONTROL_IDMA_MODE_EN,
+				1000, BRCMF_PCIE_IPC_START_TIMEOUT_US, false,
+				devinfo, BRCMF_PCIE_PCIE2REG_CONTROL);
+	if (err) {
+		brcmf_err(bus, "firmware did not enable the implicit DMA (0x%x)\n",
+			  val);
+		return err;
+	}
+
+	WRITE_ONCE(devinfo->ipc_ready, true);
+	for (i = 0; i < BRCMF_NROF_H2D_COMMON_MSGRINGS; i++)
+		brcmf_pcie_ipc_ring_bell(devinfo->shared.commonrings[i]);
+
+	return 0;
+}
+
 static int brcmf_pcie_preinit(struct device *dev)
 {
 	struct brcmf_bus *bus_if = dev_get_drvdata(dev);
@@ -1853,6 +2013,9 @@ static int brcmf_pcie_preinit(struct device *dev)
 	brcmf_pcie_intr_enable(buspub->devinfo);
 	brcmf_pcie_hostready(buspub->devinfo);
 
+	if (buspub->devinfo->ipc)
+		return brcmf_pcie_ipc_start(buspub->devinfo);
+
 	return 0;
 }
 
@@ -2114,6 +2277,7 @@ brcmf_pcie_init_share_ram_info(struct brcmf_pciedev_info *devinfo,
 	brcmf_dbg(PCIE, "PCIe protocol version %d\n", shared->version);
 
 	devinfo->ipc = false;
+	devinfo->ipc_ready = false;
 	if (shared->version & BRCMF_PCIE_IPC_REV_BCA)
 		return brcmf_pcie_ipc_init(devinfo, sharedram_addr);
 
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
index ec4e98a7f5df..4a5226070be5 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
@@ -161,4 +161,27 @@ struct brcmf_pcie_ipc_hme {
 	struct brcmf_pcie_ipc_hme_user user[];
 };
 
+/*
+ * Doorbells of DMA channel 2. Mailbox 0 makes the implicit DMA engine fetch a
+ * group of ring indices from host memory, mailbox 1 passes an index to the
+ * hardware accelerator (HWA), which serves the receive and completion rings.
+ */
+#define BRCMF_PCIE_IPC_DB_GROUP			GENMASK(3, 0)
+#define BRCMF_PCIE_IPC_DB_TYPE			GENMASK(7, 4)
+#define BRCMF_PCIE_IPC_DB_TYPE_IDMA		1
+#define BRCMF_PCIE_IPC_DB_TYPE_HWA_RXPOST	5
+#define BRCMF_PCIE_IPC_DB_TYPE_HWA_TXCPL	6
+#define BRCMF_PCIE_IPC_DB_TYPE_HWA_RXCPL	7
+#define BRCMF_PCIE_IPC_DB_INDEX_NUM		GENMASK(15, 8)
+#define BRCMF_PCIE_IPC_DB_INDEX_VAL		GENMASK(31, 16)
+
+/*
+ * Group 0 has the read indices of the D2H rings, the others the write indices
+ * of the H2D rings: 32 in each of them, and all that are left in the last one.
+ */
+#define BRCMF_PCIE_IPC_IDMA_GROUP_D2H		0
+#define BRCMF_PCIE_IPC_IDMA_GROUP_H2D		1
+#define BRCMF_PCIE_IPC_IDMA_GROUP_MAX		15
+#define BRCMF_PCIE_IPC_IDMA_GROUP_SIZE		32
+
 #endif /* BRCMFMAC_PCIE_IPC_H */
-- 
2.56.1

