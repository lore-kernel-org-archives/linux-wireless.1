Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955705;
	b=qR9WfertMdAA28Fnc4b7w9QbCyPeudLephaQRJVcBP+LwEKM5vkvclxi/53iYWjDBtLI
	 HtbOoFb8aIbHnYbPdU9D27dweB3QdzDdw9aUBGt6wO+kqtowDXVYxRZWBwBzg98e91KAK
	 vGH6/gt5F+7iez9pShfIQC1oczBMOUI9hswf00QKv2v/V+YqfYgHUnbZrsLdt2+PJ7otC
	 zmcmZWSxDXxViOAl8puSfNXIMECw0hfiHfjWRQcM7UGvRmRUjDqFipXRYG0pzcMD34jh5
	 PHr/GGERWVRD8XXNi93r3llIuvS+3/I2TeXVJ7faG32v+g37vQpmVfBzXGwewHn68dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gGbko+x5VPhcdhQETrHO/Ni5t2YddDIICMQ0k0jD9Sk=;
	b=IHg0wt0Dpj50YRasUl8gWH1DTsEapQTMP9kSdgnnJ50huzVE9OY8X1I3j98R6PDjNP34
	 PAwzA6T+pwAnL+Omyu9/NL20NW2mY0jaMA8KWrtecxy43bLbEVFdBJurXWg2IjOTcNhu8
	 d60/XJTXTY8B+vDrtOTcopp5OL68V1S3h5KyiJyx7QRRI2VkZTrC5kRX3FmJ04WDS8Du7
	 +2084YGbdUmyXeyUi8QUirw2Hja/ervII9wkIRhUOg4wZ0otuC7dg+z95DzRGADAsdXIC
	 wtWdV7ztuAie1Ui1eeYK7Sa+H16EUBhy71X6GG8wUWrspnRqLqiOtO4nKt55lNZqVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/9VWjB1";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB769606A33A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 16:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB769606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/9VWjB1
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so1000996a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 08:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955703; x=1798560503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gGbko+x5VPhcdhQETrHO/Ni5t2YddDIICMQ0k0jD9Sk=;
        b=p/9VWjB1KnAB4M2FW2rbDiI4QfC5VKGzudJOYxL6Aw1PmITiH+Kq9o12XfueH1R1qM
         8P5JbzArpyzwdpkRnUSIYlxTB6/TVsMRT18ERUtUNxVbbbrhViQIyTVjwUlwiTJEnNEM
         lw0sPxmPH5pOvtNR4psIqT0Awo4pmDAYUFDlfPIEF++cDcu6ge6iU37t70GYryBduhn0
         RUqwC1raKbW/zv4QkS9qAZ2LWY8a4IpbqqgVaSCILTWJm3D/XxJsmvlV2IEvSZmYQss7
         4WJ8c2YgapegRiegLFNNS2RgvWUSaNaK9bQdhXVzASFFKqVX2TR3RvqJftgFNG6GRWop
         QKzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955703; x=1798560503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gGbko+x5VPhcdhQETrHO/Ni5t2YddDIICMQ0k0jD9Sk=;
        b=t2J2VpzGqIsIKU/F06NBRM/QqYMtfyqN4reqCZ1h4XO+fhDZ4HD+w5ssS4iU7UjHaV
         COCBEuTuO8GCivaxWx9FZkDLa3p6yXKbNNsXh+WUU2Qvlt4ZoJW98QU6YLeHNZAvrlE3
         ZHB/+kbt1NKWbG3TArFNH6OO3/heed1FlTgsWzjpL2FffrbtLpAlP7e6PS/1YaXNfpkF
         kJv3D/BREv4qU98//J60jTQfpZi6eDtnDgVFccR8uvsVBLuAYzrsIoJ45QTvWD/U4VGT
         y+pMMQ8iRabqVgNWyZyOOINZyP1m+9T7QgrxdQ3otjvarkRE/VVgVr+kROrrGbaTT35G
         iG+Q==
X-Gm-Message-State: AB4q+uE00KOCLf5kj1AMV9WgHD47P2PCllO6WPkdU7w6k8YvQ5wbSsyN
	+Gep42DPUXRuUQVu1hCEX4GkXenmaxYGuofBCSoI55EuX5lAIUEdz5xgr+YnQWe2u0I=
X-Gm-Gg: AZFdTZcTn2ffLDBI3lV2m0D9tr2Gg242o33Rfe+EqYMBBqEBpNye4biqMx7t4I7x7Q+
	Ve2bn7WNkUvnspV1OY7ZAU3dui0WrWqw9po+QoH/G8WAMoNUxP0rbPrzFSy2dgyO4AbM/cRlxgT
	YarcCr4kOmeNbGCCYf7T2mBpm9nbir7k7g8H76qjoJfeD/F5vbMYfceJq68qk+TI5LgvNi5oJee
	u2VKLNxap0aZfNh0WPlw1ynwO2Xk0XVt+kr5TMTNFbTWVbMUZCVQIl9YGsCs79uVyF44eYlU9vs
	/4bKbm+LyLux3sGyXuTYYsyozBsUy5fmbnn1M6ZIHebEpp3iFBu5NheZIZIGvYl3DSTMG4iSk+z
	El4voH9Dgl52Pb8GWKew5wBnf3xijS7+/0iYMXdm/PzFR4YWUiUq21a63AwuHM36vS3eVuufpol
	IfT3HNvqSk4cQgWzwa24BJa0XHS95WJIrP3FysBz4vLKpT0vbQqJPez1ftIql3IOR55jDvpZOrr
	3v56aOcQ5cFSPUzopwVXvLmNEpIViU9VUqynbRbCxl+YV30b0jXQPU3wC+gCU3KiZbLVpZhhYCt
	T8s0K/pacK1ItSCHAppiaNCPzITnDQxouCxsNl1jaPCdgqADcvy88Mc+Hh2jwenNdqYfmki2qbv
	fvJRpLHixN/dgTo1hlB/s2Q==
X-Received: by 2002:a05:6402:4512:b0:6c8:5196:27fa with SMTP id 4fb4d7f45d1cf-6d2ffabbd7dmr1671546a12.31.1797955702746;
        Tue, 22 Dec 2026 08:08:22 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:22 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 01/13] wifi: brcmfmac: msgbuf: forget the memory of a deleted flowring
Date: Tue, 22 Dec 2026 17:08:04 +0100
Message-ID: <20261222160816.946121-2-kudzo51@gmail.com>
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

The driver frees the memory of a flowring when it deletes the ring, but it
keeps the address. If the flowid is given to a new flowring and the driver
is detached before the worker has allocated memory for that one, the old
memory is freed a second time.

There is also a leak: when the firmware refuses to delete a flowring, the
driver drops the ring without freeing its memory.

Clear the address when the memory is freed, and only free it when the
firmware has confirmed the delete or the bus is down. Otherwise it may
still use the memory, so leave it to the next flowring with this flowid,
also when that one cannot be created, and free what is left when the
driver is detached.

Both were found by reading the code and have not been seen to happen.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Fixes: 3ba066109974 ("brcmfmac: Avoid usage of GFP_ATOMIC.")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      | 58 ++++++++++++++-----
 1 file changed, 42 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 79c1891db597..cc4268965e26 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -578,19 +578,38 @@ static void brcmf_msgbuf_flowring_next_gen(struct brcmf_msgbuf *msgbuf,
 }
 
 static void
-brcmf_msgbuf_remove_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
+brcmf_msgbuf_free_flowring_buf(struct brcmf_msgbuf *msgbuf, u16 flowid)
 {
+	struct brcmf_commonring *commonring = msgbuf->flowrings[flowid];
 	u32 dma_sz;
-	void *dma_buf;
 
+	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * BRCMF_H2D_TXFLOWRING_ITEMSIZE;
+	dma_free_coherent(msgbuf->drvr->bus_if->dev, dma_sz,
+			  commonring->buf_addr,
+			  msgbuf->flowring_dma_handle[flowid]);
+	commonring->buf_addr = NULL;
+}
+
+static void
+brcmf_msgbuf_remove_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
+{
 	brcmf_dbg(MSGBUF, "Removing flowring %d\n", flowid);
 	brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
 
-	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * BRCMF_H2D_TXFLOWRING_ITEMSIZE;
-	dma_buf = msgbuf->flowrings[flowid]->buf_addr;
-	dma_free_coherent(msgbuf->drvr->bus_if->dev, dma_sz, dma_buf,
-			  msgbuf->flowring_dma_handle[flowid]);
+	brcmf_msgbuf_free_flowring_buf(msgbuf, flowid);
+
+	brcmf_flowring_delete(msgbuf->flow, flowid);
+}
 
+/*
+ * Drop a flowring although the firmware has not confirmed that it is deleted.
+ * It may still use the memory, so leave that to the next flowring with this
+ * flowid.
+ */
+static void
+brcmf_msgbuf_drop_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
+{
+	brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
 	brcmf_flowring_delete(msgbuf->flow, flowid);
 }
 
@@ -644,6 +663,7 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	struct brcmf_commonring *commonring;
 	void *ret_ptr;
 	u32 flowid;
+	dma_addr_t *dma_handle;
 	void *dma_buf;
 	u32 dma_sz;
 	u64 address;
@@ -651,9 +671,12 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 
 	flowid = work->flowid;
 	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * BRCMF_H2D_TXFLOWRING_ITEMSIZE;
-	dma_buf = dma_alloc_coherent(msgbuf->drvr->bus_if->dev, dma_sz,
-				     &msgbuf->flowring_dma_handle[flowid],
-				     GFP_KERNEL);
+	dma_buf = msgbuf->flowrings[flowid]->buf_addr;
+	if (!dma_buf) {
+		dma_handle = &msgbuf->flowring_dma_handle[flowid];
+		dma_buf = dma_alloc_coherent(msgbuf->drvr->bus_if->dev, dma_sz,
+					     dma_handle, GFP_KERNEL);
+	}
 	if (!dma_buf) {
 		bphy_err(drvr, "dma_alloc_coherent failed\n");
 		brcmf_flowring_delete(msgbuf->flow, flowid);
@@ -671,7 +694,7 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	if (!ret_ptr) {
 		bphy_err(drvr, "Failed to reserve space in commonring\n");
 		brcmf_commonring_unlock(commonring);
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return BRCMF_FLOWRING_INVALID_ID;
 	}
 
@@ -697,7 +720,7 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	brcmf_commonring_unlock(commonring);
 	if (err) {
 		bphy_err(drvr, "Failed to write commonring\n");
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return BRCMF_FLOWRING_INVALID_ID;
 	}
 
@@ -1319,7 +1342,7 @@ brcmf_msgbuf_process_flow_ring_create_response(struct brcmf_msgbuf *msgbuf,
 
 	if (status) {
 		bphy_err(drvr, "Flowring creation failed, code %d\n", status);
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return;
 	}
 	brcmf_dbg(MSGBUF, "Flowring %d Create response status %d\n", flowid,
@@ -1351,8 +1374,7 @@ brcmf_msgbuf_process_flow_ring_delete_response(struct brcmf_msgbuf *msgbuf,
 
 	if (status) {
 		bphy_err(drvr, "Flowring deletion failed, code %d\n", status);
-		brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
-		brcmf_flowring_delete(msgbuf->flow, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return;
 	}
 	brcmf_dbg(MSGBUF, "Flowring %d Delete response status %d\n", flowid,
@@ -1528,7 +1550,7 @@ void brcmf_msgbuf_delete_flowring(struct brcmf_pub *drvr, u16 flowid)
 	if (!ret_ptr) {
 		bphy_err(drvr, "FW unaware, flowring will be removed !!\n");
 		brcmf_commonring_unlock(commonring);
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return;
 	}
 
@@ -1551,7 +1573,7 @@ void brcmf_msgbuf_delete_flowring(struct brcmf_pub *drvr, u16 flowid)
 	brcmf_commonring_unlock(commonring);
 	if (err) {
 		bphy_err(drvr, "Failed to submit RING_DELETE, flowring will be removed\n");
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 	}
 }
 
@@ -1782,6 +1804,7 @@ void brcmf_proto_msgbuf_detach(struct brcmf_pub *drvr)
 {
 	struct brcmf_msgbuf *msgbuf;
 	struct brcmf_msgbuf_work_item *work;
+	u32 i;
 
 	brcmf_dbg(TRACE, "Enter\n");
 	if (drvr->proto->pd) {
@@ -1800,6 +1823,9 @@ void brcmf_proto_msgbuf_detach(struct brcmf_pub *drvr)
 			destroy_workqueue(msgbuf->txflow_wq);
 
 		brcmf_flowring_detach(msgbuf->flow);
+		for (i = 0; i < msgbuf->max_flowrings; i++)
+			if (msgbuf->flowrings[i]->buf_addr)
+				brcmf_msgbuf_free_flowring_buf(msgbuf, i);
 		dma_free_coherent(drvr->bus_if->dev,
 				  BRCMF_TX_IOCTL_MAX_MSG_SIZE,
 				  msgbuf->ioctbuf, msgbuf->ioctbuf_handle);
-- 
2.56.1

