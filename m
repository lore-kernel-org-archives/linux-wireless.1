Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955709;
	b=pPJWvTpvbMvx04VoPvWJIrOcovx+WYd/ubtnKY5KST/tCo881fc5LJB/qs4hWDnP+GPa
	 y5NEhynRILUbP+BOngUKanoPFm+Q212ZSrcs8PNpo/ax7Fo3Ncf2VwpzOaB5Kq4URz6pF
	 19EzPFT+ffUrPbwao+K5t1BeKCvW1lOL2xxldgNoi+hlC3tmLyuwXSQqB2ZoeaUN7YiAR
	 kqjsU3w3WC+1BaPO8/lsL+JeC646VwMC92pGvX+7AYXhH8W4SSy5YPFvzUEstBe3tOGoB
	 Zj8eeLGWkmvMSKtNY/KO/w+SAxifMTGv4PIyVJmrkqlkJxvMr4tGrri2kGUaCu0a0sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JCRFWRDUM0b9eu1muLz5b5WvmOFTaATVxh4ovW7pV6s=;
	b=f2Isvoa4yNcdKXoVxjn3M3sOysbS0/2R7SRFYfqwtlfJnTqULfaPSFe3AefkvX7JvuOV
	 ThmjHQcsLZwGkDkd/a2SblVwBG8hmi8DYELEOK1CqkhlLVUUWnhTWDJl/ZvjvRCB5Jr2B
	 nrzWoWzwA4l1eTMgniUS5hNTd3sZQF07095d1vqAi/fumdewFlTbSkIxhE4HDa3JSq5Yu
	 Rmuo9hA3xtI8DR/BBihBPpm2gDaumTvBL6N+sVnMzUE+HaD3RIF/WKUOQCVLZd0MLSeXj
	 QvjbEIuluFqV5oOYST6ztkTa/KUcSjhxmwzNMB/ysIklGTfd8B1X2YX3vh0LC9djyBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhYaZmUy;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FAE60A262C
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 16:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22FAE60A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhYaZmUy
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso1204339a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 08:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955708; x=1798560508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCRFWRDUM0b9eu1muLz5b5WvmOFTaATVxh4ovW7pV6s=;
        b=hhYaZmUySwgkDaVcaOpPyf/wF+RG71t7WeUj+JKTvyV1VRcq3rksFoqFjUKsBRmIay
         8+2d3dVnB7P9IjB/cJmhQj81DCCaNyIw9ZeyCDOeGdWdHbQFkVO8GldxJcybthEQJsVl
         d1xFd5d0C8GSXx2GbFnoojsWLq+v4scKzaNTyPK0U/w5bSoK065QgTZ8SkrkJQ2ufvWv
         CpvY6dU8npCY25u/lRMAtK3tLp/NA3GGew6XnJ+kSVXRKFU47abwg85uL5KOJgUMhnfh
         smUDcb23V1jJLG9pN5Lx4yDWhr3+gU7a2p9EizkX2sxapeONYDi1sfUJ0Mj13OtExf38
         /4Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955708; x=1798560508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JCRFWRDUM0b9eu1muLz5b5WvmOFTaATVxh4ovW7pV6s=;
        b=GaNP3k5d41vSuP8lwk2hQQXSpeDS+j+64umdTW17x2W1neYqVnTLgrWzxFlD5uZ2b6
         5EOJBu4ljfT2VVMmWc9COfC+QXUfCL1JBqXnTjUWIq/5sU8+RCGnuXATg4qwglqc8kqp
         egtikmZv9eWpIvvnQcpxqdiG2o5Yt8ciVOpJYEpVZc3AnZB5jFLnMD6RFieMivO9UAmP
         aahuxcqFj/GkQTk+25QadgOqii3n2F3kYL7qoKiSM7F+SJ3J62RdZtkRYz/9rEzOtaHq
         62vyg4kVpkLwMz//BKsqLNcJU4eQWiTcuQqJOALeezBQlRIQQu6T9OZ7ZcghdppTWxLr
         n21Q==
X-Gm-Message-State: AB4q+uGlBRragkBOch8t4h1dOqUIDEGSM8yPEGe14omKJRE57rWKYGpB
	VgGIsRNMYH1miZHzds/oHXmzuYOA+DVNFaxN0gyZoh3a4KB0G3j2TzNgltBw3WKxbss=
X-Gm-Gg: AZFdTZcT1uwsTjXBHf4AR82/08+K2LfE4ZogH8RipQ+znMzI2dvWEMi2pYO6QESSJ8W
	TAjyc9TEIZW7p3HcMA0um8GSXN1V++rajAkQP95wdZ8/Mo8QsR16tjZ+5jVvKw/gtbBV4Cbj++X
	gcqI/rK+M5gwmOmVcleWgDmO/hMfdbBlMk+i2dcf//4DleAbLhtSIgYbsNSULh2iy1qXDerADjy
	sAvF8AzoyCwm1fQ4l2vMOUzoDdzGPEaO4XE0eWtsyd9riX4/6Da0+mGggRik2o4gMaVVZAnQMTr
	fbMhd0a0e/ljwKmPlLQMgtHaECVW1Dqv1ENhvXBkXrejS5l3NqHaCsI0g4JbV3/6Y/5T5SVSn39
	KjYrA1pBXm3lppexvXEwCmWpifnkXOo/UZlcP/xgag11xTA6uflnocjj4odb/ZyfMkm1DunZGkY
	9TCt3XWrKT/KgmdzpD0hPcz1XoClWx6mFhQh0rrsQgBaI2Oah9s7Ko4kswCeHAA4N/QW/87XWsV
	e0xgmRpLnkcBkh7tccJVrCKcreS9+nRRTYYmb6H4H4cheKVDw52eo7GZ/AI+gdGyEu9XwsE5mWM
	jmeb1FHpHr2U351c9hDu1YtAUNInUb1w8QoSaHFneaD5gUd4rnyAYPV8j5D4A/mcXVgb2IFNNkP
	g
X-Received: by 2002:a05:6402:4506:b0:6ba:37ab:bbea with SMTP id 4fb4d7f45d1cf-6d300085004mr1498950a12.18.1797955707539;
        Tue, 22 Dec 2026 08:08:27 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:27 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 08/13] wifi: brcmfmac: msgbuf: build the LLC/SNAP header for PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:11 +0100
Message-ID: <20261222160816.946121-9-kudzo51@gmail.com>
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

PCIe-IPC firmware takes the addresses of a frame from the work item, but it
leaves the LLC/SNAP header of the frame body to the host. It reads the
header from the 8 bytes in front of the payload. When it aggregates frames
into an A-MSDU, it takes the complete subframe header from there, which has
the addresses and the length as well.

Without this, frames go out with whatever is in front of the payload, and
stations cannot connect.

Insert the header before a frame is mapped for DMA. Remove it again when
the frame is put back into its queue or has been sent, because
brcmf_txfinalize() looks at the type of the frame. The core already takes
care that there is enough headroom, it only has to know the size.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      | 62 +++++++++++++++++--
 1 file changed, 57 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 50b7285819d2..9cb8a8b71879 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -11,6 +11,7 @@
 #include <linux/types.h>
 #include <linux/netdevice.h>
 #include <linux/etherdevice.h>
+#include <net/cfg80211.h>
 
 #include <brcmu_utils.h>
 #include <brcmu_wifi.h>
@@ -74,6 +75,9 @@
 
 #define BRCMF_MAX_TXSTATUS_WAIT_RETRIES		10
 
+/* LLC/SNAP header of a frame body: rfc1042_header and the type */
+#define BRCMF_MSGBUF_SNAP_HLEN			8
+
 struct msgbuf_common_hdr {
 	u8				msgtype;
 	u8				ifidx;
@@ -849,19 +853,54 @@ static void brcmf_msgbuf_fill_tx_post(struct msgbuf_tx_msghdr *tx_msghdr,
 	tx_msghdr->metadata_buf_addr.low_addr = 0;
 }
 
+/*
+ * PCIe-IPC firmware does not build the start of the frame body, it takes it
+ * from host memory, right in front of the payload. It expects the header of an
+ * A-MSDU subframe there: the addresses, the length and the LLC/SNAP header. The
+ * core has made room for it, see brcmf_proto_msgbuf_attach(). Frames with a
+ * length instead of a type get a SNAP header as well, as in Broadcom's driver.
+ */
+static void brcmf_msgbuf_push_snap(struct sk_buff *skb)
+{
+	struct ethhdr *eh = (struct ethhdr *)skb->data;
+	const u8 *snap = rfc1042_header;
+
+	if (eh->h_proto == htons(ETH_P_AARP) || eh->h_proto == htons(ETH_P_IPX))
+		snap = bridge_tunnel_header;
+
+	/* the type stays where it is, that is behind the SNAP header */
+	eh = skb_push(skb, BRCMF_MSGBUF_SNAP_HLEN);
+	memmove(eh, skb->data + BRCMF_MSGBUF_SNAP_HLEN, 2 * ETH_ALEN);
+	eh->h_proto = htons(skb->len - ETH_HLEN);
+	memcpy(eh + 1, snap, sizeof(rfc1042_header));
+}
+
+static void brcmf_msgbuf_pull_snap(struct sk_buff *skb)
+{
+	memmove(skb->data + BRCMF_MSGBUF_SNAP_HLEN, skb->data, 2 * ETH_ALEN);
+	skb_pull(skb, BRCMF_MSGBUF_SNAP_HLEN);
+}
+
 static void brcmf_msgbuf_fill_tx_cwi(struct msgbuf_cwi_tx_post *cwi,
 				     struct sk_buff *skb, u8 ifidx, u32 pktid,
 				     dma_addr_t physaddr)
 {
+	u32 hlen = ETH_HLEN + BRCMF_MSGBUF_SNAP_HLEN;
+
 	cwi->pktid = cpu_to_le32(pktid + 1);
 	cwi->ifidx_prio = (ifidx & MSGBUF_CWI_IFIDX_MASK) |
 			  (skb->priority & 0x07) << MSGBUF_CWI_PRIO_SHIFT;
 	cwi->flags = BRCMF_MSGBUF_PKT_FLAGS_FRAME_802_3 <<
 		     MSGBUF_CWI_TX_FLAGS_SHIFT;
-	cwi->data_len = cpu_to_le16(skb->len - ETH_HLEN);
-	cwi->data_buf_addr.low_addr = cpu_to_le32(lower_32_bits(physaddr));
-	cwi->data_buf_addr.high_addr = cpu_to_le32(upper_32_bits(physaddr));
-	memcpy(cwi->txhdr, skb->data, ETH_HLEN);
+	cwi->data_len = cpu_to_le16(skb->len - hlen);
+	cwi->data_buf_addr.low_addr = cpu_to_le32(lower_32_bits(physaddr +
+								hlen));
+	cwi->data_buf_addr.high_addr = cpu_to_le32(upper_32_bits(physaddr +
+								 hlen));
+	/* the frame has the type behind the SNAP header */
+	memcpy(cwi->txhdr, skb->data, 2 * ETH_ALEN);
+	memcpy(cwi->txhdr + 2 * ETH_ALEN, skb->data + hlen - sizeof(__be16),
+	       sizeof(__be16));
 	cwi->rsvd0 = 0;
 }
 
@@ -893,9 +932,14 @@ static void brcmf_msgbuf_txflow(struct brcmf_msgbuf *msgbuf, u16 flowid)
 			break;
 		}
 		skb_orphan(skb);
+		if (msgbuf->ipc)
+			brcmf_msgbuf_push_snap(skb);
 		if (brcmf_msgbuf_alloc_pktid(msgbuf->drvr->bus_if->dev,
-					     msgbuf->tx_pktids, skb, ETH_HLEN,
+					     msgbuf->tx_pktids, skb,
+					     msgbuf->ipc ? 0 : ETH_HLEN,
 					     &physaddr, &pktid)) {
+			if (msgbuf->ipc)
+				brcmf_msgbuf_pull_snap(skb);
 			brcmf_flowring_reinsert(flow, flowid, skb);
 			bphy_err(drvr, "No PKTID available !!\n");
 			break;
@@ -906,6 +950,8 @@ static void brcmf_msgbuf_txflow(struct brcmf_msgbuf *msgbuf, u16 flowid)
 		if (!ret_ptr) {
 			brcmf_msgbuf_get_pktid(msgbuf->drvr->bus_if->dev,
 					       msgbuf->tx_pktids, pktid);
+			if (msgbuf->ipc)
+				brcmf_msgbuf_pull_snap(skb);
 			brcmf_flowring_reinsert(flow, flowid, skb);
 			break;
 		}
@@ -1065,6 +1111,9 @@ brcmf_msgbuf_process_txstatus(struct brcmf_msgbuf *msgbuf, void *buf)
 	if (!skb)
 		return;
 
+	if (msgbuf->ipc)
+		brcmf_msgbuf_pull_snap(skb);
+
 	if (!brcmf_msgbuf_get_flowid(msgbuf, flow_ring_id, &flowid)) {
 		brcmf_txfinalize(brcmf_get_ifp(msgbuf->drvr, ifidx), skb,
 				 false);
@@ -1818,6 +1867,9 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 
 	msgbuf->drvr = drvr;
 	msgbuf->ipc = if_msgbuf->ipc;
+	/* room for brcmf_msgbuf_push_snap() */
+	if (msgbuf->ipc)
+		drvr->hdrlen += BRCMF_MSGBUF_SNAP_HLEN;
 	msgbuf->ioctbuf = dma_alloc_coherent(drvr->bus_if->dev,
 					     BRCMF_TX_IOCTL_MAX_MSG_SIZE,
 					     &msgbuf->ioctbuf_handle,
-- 
2.56.1

