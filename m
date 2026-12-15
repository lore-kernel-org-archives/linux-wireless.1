Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345859;
	b=Fe7fFwZNWX4ViqYtmmWOLR53d1KeTyf7U+UhEG0DpHYhtsdOfKiGf2JBdvdXSRO0ZHWz
	 3bfOkgv2qwM4lD6WSntR1rb6JEngsLOlA0yPYfX+UiPwDr/nFyG0DSIOp829J8Ac/1o2E
	 lQfmX0MINsUU9NJNJC3c7H4GO1w7BKQuXT48ntCwgC5Eo7Ta3N2Ueam/2LO9eZkN0mP4z
	 0jDuTVRi9b25tU0jjBXeE4yXyT1FHNGmYEJYCoCXOV88qc/MyApjHwh6pA1SHU60qH/Eg
	 Er2RPDEySz6v483tfFsJo+cg554efAD2isWYHsOHQkC32eatj1sg+JSKwFrGI190lNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PizJcYltJKCtxUYrn8oifBiGCcFQeqqdDwmUclQ7OFM=;
	b=wTXBBDJ89YAAzBgfcFtn9eWzI3/gX/bmJwh5DSFq9g1zb+yS2FjtH+AXitHcEvhwB8dg
	 U2cxtPqHUdfIi+wsgzIwDXwr8mbnufj5d79+ui1TAuQA5sz5c+jeoHy5UjubffLehE/hO
	 zsx6YHL4rb84fySNl0UJYBpCezCVoM8dmzHn5/ieoV5SUP/zvTMSfMrspolwyOChul0Rw
	 4Es3CmUYXhuCOpLLcQ5rWZpi3QErlRTHQt3oP1kkkFtZHmIPTodCyzDAq4pDAZNNGDWBe
	 745w60bbuVQYy07aiNzkymuaLE/U6LVzFt1N7eBks7X2R4S7vwKE8TamoLGTNgjl3XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PzVVTEjh;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A10E606A327
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A10E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PzVVTEjh
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1264474a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797345857; x=1797950657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PizJcYltJKCtxUYrn8oifBiGCcFQeqqdDwmUclQ7OFM=;
        b=PzVVTEjhOn3xuEWUsd7VqY0m1VoXeQrnqtG13LKWEurB2bq48ycNpDfPSbBXV3frPS
         9bJ98jqlL4TUnaX0fpt61G4W5NiJnMtn53fcggS+Ad8FENh/5nhzm/WPgoHuXMQuBkjB
         PHAUzq6NvsxkMtYN3NS0iWeZfkkbJCRDOb9rn6NKogWJz3F8WuITuNh+GTk/UgkQtQ4K
         +tKgEERdX+XJaag/cOoZ9eqd0kXSf6OQD3xPBk8hyHSLK0OCrxAlPuE7oKsfNhHCwn5P
         RTrtayeZrIsRknD6oRzoq2FPpodirJRtA0BpGaJwFjLn2S2pBLKDrPNsdEAm2lvPKdr/
         GeQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345857; x=1797950657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PizJcYltJKCtxUYrn8oifBiGCcFQeqqdDwmUclQ7OFM=;
        b=yaf+TqIdqtZiXouWeUKjwXzqxk//leG0uB1AhGfFyfFPmrEWLfqkQNIpx+wZ2gVdeL
         GA2NHAyE1b7aoPFmuA6mUKUPGIyjWfeIYWTKptju9blxrpNmWkphBbHcUPzKGrk/JGxi
         oAxsh+RVGjQRc9+wieltPsi9f+psGSUPJYWTWvffN2kRZimVb2tFUOjuAc3eeXvyZxsm
         LW9bQRrFp4EzV5SYJIWifpucjEsyBY8rFgxMFkqnNpX+s3KubYF7OXkdtPrKtSeFiEBe
         eHmiCUmw1C/U5AuIyOZYU2rvIg0a7K7ueXMlNuWY7nOaNNGQYL+2BljolGjlM8Te5ROV
         lBWg==
X-Gm-Message-State: AB4q+uHraG6IqNcSLMNO11eCsUDYJYFY6OBz9Hdw/sxBIW1woRw5uZSf
	9HPUAaxyJvqFNQGKd5CZIMOLEByIvi+naHyTpH5G1kyYBl2iGA0kJT8nCB3Z7ACK
X-Gm-Gg: AZFdTZeqoDRv1cmrxkjgzEF7PD2x2TEmkqEUFiaa/rMPeX8r47O8gkG7sBAbNPIUvto
	LPGELlH5gvB/pXhLfa1QrEUpXR8KK3Rmqe+5VHKowNrKdGb/P7wqjoWlEhoEm4BrUrAX/mLdKZS
	Wwwub60LWgIbMWsgNq878cVDaoohe/DPi1MyvF3DbX9EksOey19guRyqfCSMsye6Wm20CBse7Lp
	flJM8sXiCpGTCEW87k2K09dQ7YTbkerttTJfR2cUBuRqQ2R+65Js46vSwnJqpSv90giWL3vhN/6
	jMBWfAosEPeHMllKMzC2lRMeOu6+kAAISt9jx91/Bn1Tpg3COzdmWaMvtzNtkAoFLRFlKLhKwY/
	Okn/FGLQnZFEWcA8ZUbMqqZV+CQh5MFNZAsIdGRj8pAYSDvmrGByfHttQCAuQ1TxJF1ftlvEbBa
	FXY9Zw477+b7CC7x/iKj2B4bf3bGIXkreBr+IcmqKPIlxr67JZ6QXAnMAezPl5KL76YqGB58G6J
	i68KYDZ4RP8dk6ZUWCiteTiZRk7y1iQS69Q+1eHpJylpn9SHyYTgS7bsD4hVgiluqhy+Hn2LN4m
	W40zgYFVr3uLCFyEPL4zBhS04welhCXh9vre+qofPEx9x4yRsHPlzYApdtLx7yuSgIV52tO4WJp
	3
X-Received: by 2002:a05:6402:d09:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6c7c6793187mr1993008a12.10.1797345856570;
        Tue, 15 Dec 2026 06:44:16 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm782772a12.28.2026.12.15.06.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:44:16 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 1/2] wifi: brcmfmac: let only one caller delete a flowring
Date: Tue, 15 Dec 2026 15:44:11 +0100
Message-ID: <20261215144412.31778-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215144412.31778-1-kudzo51@gmail.com>
References: <20261215144412.31778-1-kudzo51@gmail.com>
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

brcmf_flowring_delete_peer() and brcmf_flowring_configure_addr_mode()
check that a ring is open, and brcmf_msgbuf_delete_flowring() then
marks it RING_CLOSING and submits a delete for it. The first runs from
the firmware event worker, which does not hold the wiphy lock, and the
second from cfg80211 operations, so the two can run at the same time.
Both can find the ring open before either marks it, and both submit a
delete. If both deletes complete successfully,
brcmf_msgbuf_remove_flowring() runs twice for the flowid: it frees the
DMA buffer of the ring again or, if the flowid has gone to a new ring
in between, frees the buffer of that ring and deletes it; if the second
fails, brcmf_flowring_delete() still takes away the ring that has the
flowid by then. The callers also read hash[] and rings[] while a delete
response, handled in the IRQ thread, can free the ring they look at.

Add a lock for hash[] and rings[]. A ring is added and taken away under
it, and the callers that delete rings find an open ring and claim it
under it in one step, with a new flag. Only the caller that claims a
ring submits its delete, and the ring stays valid until then: a delete
response, or brcmf_msgbuf_delete_flowring() when it cannot submit the
delete, frees a ring only after it was claimed, and a creation that
fails or is refused frees a ring that was never open.
brcmf_flowring_detach() still deletes every ring at teardown without a
claim; the bus is down by then, so it submits no delete, and the event
worker and the interfaces that use flowrings are gone. A ring is still
marked RING_CLOSING only in brcmf_msgbuf_delete_flowring(), under the
lock of the commonring, which txflow holds while it reads the status
and posts from the ring.

Other readers of rings[], the TX path and txflow among them, still go
without the lock; this patch is only about deleting rings.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/flowring.c    | 75 +++++++++++++++----
 .../broadcom/brcm80211/brcmfmac/flowring.h    |  5 ++
 2 files changed, 64 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index 35cbcea0abc9..f03d0c68d67e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -100,8 +100,8 @@ u32 brcmf_flowring_lookup(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 }
 
 
-u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
-			  u8 prio, u8 ifidx)
+static u32 __brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
+				   u8 prio, u8 ifidx)
 {
 	struct brcmf_flowring_ring *ring;
 	struct brcmf_flowring_hash *hash;
@@ -165,6 +165,21 @@ u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 }
 
 
+u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
+			  u8 prio, u8 ifidx)
+{
+	unsigned long flags;
+	u32 flowid;
+
+	/* the new ring goes into hash[] and rings[] as a whole */
+	spin_lock_irqsave(&flow->table_lock, flags);
+	flowid = __brcmf_flowring_create(flow, da, prio, ifidx);
+	spin_unlock_irqrestore(&flow->table_lock, flags);
+
+	return flowid;
+}
+
+
 u8 brcmf_flowring_tid(struct brcmf_flowring *flow, u16 flowid)
 {
 	struct brcmf_flowring_ring *ring;
@@ -229,13 +244,17 @@ void brcmf_flowring_delete(struct brcmf_flowring *flow, u16 flowid)
 	struct brcmf_bus *bus_if = dev_get_drvdata(flow->dev);
 	struct brcmf_flowring_ring *ring;
 	struct brcmf_if *ifp;
+	unsigned long flags;
 	u16 hash_idx;
 	u8 ifidx;
 	struct sk_buff *skb;
 
+	spin_lock_irqsave(&flow->table_lock, flags);
 	ring = flow->rings[flowid];
-	if (!ring)
+	if (!ring) {
+		spin_unlock_irqrestore(&flow->table_lock, flags);
 		return;
+	}
 
 	ifidx = brcmf_flowring_ifidx_get(flow, flowid);
 	ifp = brcmf_get_ifp(bus_if->drvr, ifidx);
@@ -245,6 +264,7 @@ void brcmf_flowring_delete(struct brcmf_flowring *flow, u16 flowid)
 	flow->hash[hash_idx].ifidx = BRCMF_FLOWRING_INVALID_IFIDX;
 	eth_zero_addr(flow->hash[hash_idx].mac);
 	flow->rings[flowid] = NULL;
+	spin_unlock_irqrestore(&flow->table_lock, flags);
 
 	skb = skb_dequeue(&ring->skblist);
 	while (skb) {
@@ -365,6 +385,7 @@ struct brcmf_flowring *brcmf_flowring_attach(struct device *dev, u16 nrofrings)
 		flow->nrofrings = nrofrings;
 		flow->dev = dev;
 		spin_lock_init(&flow->block_lock);
+		spin_lock_init(&flow->table_lock);
 		for (i = 0; i < ARRAY_SIZE(flow->addr_mode); i++)
 			flow->addr_mode[i] = ADDR_INDIRECT;
 		for (i = 0; i < ARRAY_SIZE(flow->hash); i++)
@@ -398,6 +419,36 @@ void brcmf_flowring_detach(struct brcmf_flowring *flow)
 }
 
 
+/* If hash entry i is an open ring of ifidx, and of peer unless that is NULL,
+ * that no caller deletes yet, claim it and return true with its flowid. This
+ * is done under table_lock, so only one caller claims a ring and goes on to
+ * delete it, and the ring is not freed while it is looked at. Its status is
+ * left to brcmf_msgbuf_delete_flowring(), which changes it under the lock of
+ * the commonring that txflow holds.
+ */
+static bool brcmf_flowring_claim_entry(struct brcmf_flowring *flow, u32 i,
+				       int ifidx, const u8 *peer, u16 *flowid)
+{
+	struct brcmf_flowring_ring *ring;
+	unsigned long flags;
+	bool claimed = false;
+
+	spin_lock_irqsave(&flow->table_lock, flags);
+	if (flow->hash[i].ifidx == ifidx &&
+	    (!peer || memcmp(flow->hash[i].mac, peer, ETH_ALEN) == 0)) {
+		*flowid = flow->hash[i].flowid;
+		ring = flow->rings[*flowid];
+		if (ring->status == RING_OPEN && !ring->deleting) {
+			ring->deleting = true;
+			claimed = true;
+		}
+	}
+	spin_unlock_irqrestore(&flow->table_lock, flags);
+
+	return claimed;
+}
+
+
 void brcmf_flowring_configure_addr_mode(struct brcmf_flowring *flow, int ifidx,
 					enum proto_addr_mode addr_mode)
 {
@@ -408,12 +459,9 @@ void brcmf_flowring_configure_addr_mode(struct brcmf_flowring *flow, int ifidx,
 
 	if (flow->addr_mode[ifidx] != addr_mode) {
 		for (i = 0; i < ARRAY_SIZE(flow->hash); i++) {
-			if (flow->hash[i].ifidx == ifidx) {
-				flowid = flow->hash[i].flowid;
-				if (flow->rings[flowid]->status != RING_OPEN)
-					continue;
+			if (brcmf_flowring_claim_entry(flow, i, ifidx, NULL,
+						       &flowid))
 				brcmf_msgbuf_delete_flowring(drvr, flowid);
-			}
 		}
 		flow->addr_mode[ifidx] = addr_mode;
 	}
@@ -425,7 +473,6 @@ void brcmf_flowring_delete_peer(struct brcmf_flowring *flow, int ifidx,
 {
 	struct brcmf_bus *bus_if = dev_get_drvdata(flow->dev);
 	struct brcmf_pub *drvr = bus_if->drvr;
-	struct brcmf_flowring_hash *hash;
 	struct brcmf_flowring_tdls_entry *prev;
 	struct brcmf_flowring_tdls_entry *search;
 	u32 i;
@@ -445,14 +492,10 @@ void brcmf_flowring_delete_peer(struct brcmf_flowring *flow, int ifidx,
 		search = search->next;
 	}
 
-	hash = flow->hash;
 	for (i = 0; i < BRCMF_FLOWRING_HASHSIZE; i++) {
-		if ((sta || (memcmp(hash[i].mac, peer, ETH_ALEN) == 0)) &&
-		    (hash[i].ifidx == ifidx)) {
-			flowid = flow->hash[i].flowid;
-			if (flow->rings[flowid]->status == RING_OPEN)
-				brcmf_msgbuf_delete_flowring(drvr, flowid);
-		}
+		if (brcmf_flowring_claim_entry(flow, i, ifidx,
+					       sta ? NULL : peer, &flowid))
+			brcmf_msgbuf_delete_flowring(drvr, flowid);
 	}
 
 	if (search) {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
index f3d511f9a3c9..b6ee5899d43e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
@@ -26,6 +26,7 @@ enum ring_status {
 struct brcmf_flowring_ring {
 	u16 hash_id;
 	bool blocked;
+	bool deleting;	/* claimed for deletion, under table_lock */
 	enum ring_status status;
 	struct sk_buff_head skblist;
 };
@@ -39,6 +40,10 @@ struct brcmf_flowring {
 	struct device *dev;
 	struct brcmf_flowring_hash hash[BRCMF_FLOWRING_HASHSIZE];
 	spinlock_t block_lock;
+	/* held to add a ring to hash[] and rings[] or to take it away, and to
+	 * claim a ring to delete
+	 */
+	spinlock_t table_lock;
 	enum proto_addr_mode addr_mode[BRCMF_MAX_IFS];
 	u16 nrofrings;
 	bool tdls_active;
-- 
2.56.1

