Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912253;
	b=FLZygorsYr4RxjNrA/NDrW53PA1u9zTfzwO1M966G1xhMAGMDBC5Q5SbstCo6O0OPXtY
	 I1t1Of+GOpLnJ+1E04ik0SFnUdeOuK6g3J0U1ggBjTUXWcWckidmei/wVyVmlKX09zfHR
	 FVzJ+spgueHd3Icjj0B08P36yGbZCXVr28wbnxwVZLXlyWH3ExSjLnVp+Cnu+gQMvlh/O
	 IShO8EcVjQ92Vmib3S+TyIUF1uvfDntFqFnsbz8DgUGJEm/Do3qLleGjmmw0v9d4FgrTy
	 1OtyYOlNJN7ai1V871TY0Ci0sANkIs+3Uh2nWwfF+gW2esVINttMV7z603+NYmuZTEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C/wLb1vx+EuYJBLYTvZGevE21Id0qZI6aBsl1mGGb5k=;
	b=UEsuhY0HXgSg7P+sJ+kUxia8HtoATPAfBHE3wUUxyKMlKiy/yYOzurLQ40QZUeCC1X/o
	 rHvu42JgMWkb/S78pVj3G4vNrEub2o0oEERTh6KyXUR3AbEeIjUNDQZxcWbenL7xk0pSJ
	 NaAo/w43HMdSl6wS5s3ULlD/CblAevg8w4CPfwpIVLs0fSMYPvxecCJCuMsOFoH70J4tk
	 dvm0tm0/UYm07zD2fitg5iPlrXlTRjXobHS7GccFflEYLP4A+BVkYEN4ChIIJDej04uAJ
	 uSicOfRDwtQe+mASntcSRsLGvk5rWHIm+9Ujeo1dte9/K/4XALDSgeSvOJwbyU1zDrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eH1V2m6c;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB35606A32A
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 00:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB35606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eH1V2m6c
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so11338606a12.0
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 16:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912252; x=1796517052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/wLb1vx+EuYJBLYTvZGevE21Id0qZI6aBsl1mGGb5k=;
        b=eH1V2m6cbzJABNccfXvDBmA+JSFmbz+AXT2nyMsXFAxXR5qb/6oZa3/d3zeYc/7NJn
         0o7gxlIHk4a/XYOU8ByFf5iNqD9h6zOvw1hn5qd3t024Ez6vHin2diDcDDcOYpA2sLj4
         FW5J/YF6LVzh1flQuLFD8cyCCiZ3ZzOTn3YmbCGJBk/5pdr8nWwdT1rjNyjK1lesuzLh
         xodi4IvUIsTD5dlP+QSEzkmrTfo3PcVGlsLiR4puw18o9AoreMdmLxijjFc2l5y5Bhru
         extqFW231UBIt8snbXQl4m3oWmQDdfI6Zu0lZay7l6JohedqEPX4leCjpZHP9qbxpUJR
         iCxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912252; x=1796517052;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/wLb1vx+EuYJBLYTvZGevE21Id0qZI6aBsl1mGGb5k=;
        b=LoCXedDOisozJuWqG37eAgRwoAkFgWA2qdXPl08v0cLpFHYh+GhFv7YtWbx6h/medh
         UkZScxNuZ4GmSkrx/48TIHqSvuzhSnzAtMsYLYWBU1T3seLSV9A5gxzGJBR3cmyg32AR
         pF010gM002RVOHF8+Pn7XF+VSlNr2QK72OTBWbls4v7XONGoUximBmuIc4wWRhSyVz1Q
         nOXLZboM9jQkPTn07KpPEHHfPsuyujvhIR4WxaQ+QrtM+PHhGXlPUcHrZRRQbI3PySU8
         In/JWTUY/kHhWTMQTiVMPOjcflLnGwYAZS8PZlAo+lz14qzsEa15xHaXhnjet4JV+Re5
         gR9A==
X-Gm-Message-State: APuU4Z8heXFhaZeH66XVybIpFf6/M8GZ4JlU/EcU2wHyGWlBwuskdeo2
	EgwquMSU2nwyCDK2cSUulOOx7rWWbfxc9jdcDGPrkXQXrZL3EWads7WsUwHLQZvHuw==
X-Gm-Gg: AZFdTZcgARSadMre6hExvX439eylpIyha5LpHudK0VZ73ol7IjDhhz/rRU6gqIeZbOA
	RTgnU3Kk/Y9/saM7eTKrwezRL0uvR0TG1k+mQ24C5K4s06lYdam3K5MLQZn/IFOMr/COBZ8myKN
	lLOUItcOLMBBxenOzMJT7qJ2gIZrMkXUTFJxuSYYDLCyTWYDQkzRfQHIr/RuUxw/m1Ij8QNEnqm
	vYy1IW4+Xqb3X/szFhXeTqkAHRVHxaEfXPZ+s44EBx3hCFf7ayrRZ6FxzPSXTXPPJzs8jg5XrtH
	d7sIC7/1P1eGdpReO/lA6qtOOnB3nZb+7k6bp8dlaqGbgLht5L4aGfLZ25Bi15EgRNHPwYsJKI/
	TSNoxVJPp6LOiXO6LFA0VcsHp8NzSJtbtgzG5Vf2D3Xn6nOFXYEpOtCQyRE3xv7j896jyH81VIs
	ZadQcRGC5+G1FtI1k3RTgbQ7B6IfAxjQFfDvqD1OM6JG80jlCfcv4fO4S8B9gif31V/C9X5NFMP
	kTlGGauZOtrsFqq7/w9a5T2byz28KKH1jOcu3uboqCNGSHltPgLGhSdysZ31ez9yBbXta0Kra0H
	8+qRj5+puLT7RtrCv80fIhgKNqJXMqZlKN+lyHqLne5v5sdv/5yhAohNoYU5Jhr6jhCP+9lhM10
	MK7T3E9OmUN/RO+YySeFmmUGvN4tioswR9gyE9xlx/LDoT+DPSZ93xUmUKAuq3dQPfCYYTkRrkc
	KhsLi9GZCUEX/r4sKgcTnZhgEN3/eB9bs9jy5ayysxnEU+64K6Ae8oufmHdwjkbuo+sC7wC//RQ
	UccvFaw81WxOCjaRuxxw6Mb71Jgbvf9A8rvJSKYd7iNr1uOR0Bh5gvzUyMxmAjuWTAQZXTYtzkq
	aDLwPp8DDi27
X-Received: by 2002:aa7:c513:0:b0:6b7:f00e:5e56 with SMTP id 4fb4d7f45d1cf-6ba37c788f3mr15878175a12.1.1795912251536;
        Sat, 28 Nov 2026 16:30:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:50 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 9/9] wifi: ath11k: count the segments of a TX batch without an atomic
Date: Sun, 29 Nov 2026 01:30:35 +0100
Message-ID: <20261129003035.214349-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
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

A batch the TCL segments from extension descriptors holds one reference of
its skb per segment, taken with refcount_add() when it is sent, and each
segment's completion drops one with skb_unref() in
ath11k_dp_tx_buf_put_id(). That is an atomic on the skb's reference count
line, which nothing else of the completion reads: in a profile of routed
downlink at 900 Mbit/s (IPQ8074, one run) the instruction after it takes
0.44 % of all samples.

Count the outstanding segments in the frame's control block instead, whose
line the completion of the segment reads anyway. The send sets the count
before the first descriptor is on the ring, with the frame held only by
the driver (its reference count is 1 there), and every release of an id of
the batch decrements it: the completion handler and the firmware release
paths under the id lock, and the teardown, which runs alone. The send's
failure path gives its ids back before any count exists, as it gave them
back before any reference was taken. The release that takes the count to
zero returns the frame, as skb_unref() did for the last reference, so the
frames of a batch complete and are freed in the same order as before.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/core.h  |  5 +++++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 17 +++++++++++------
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index cd59f79f698d5..20fec1cff4436 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -130,6 +130,11 @@ struct ath11k_skb_cb {
 	 */
 	u8 tso_try;
 	u8 tso_bad;
+	/*
+	 * Of a batch whose segments are counted here instead of in the skb's
+	 * reference count: the segments whose completion is still to come
+	 */
+	u8 tso_left;
 } __packed;
 
 struct ath11k_skb_rxcb {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 614ca9389299e..4fe01d1e6227b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -245,7 +245,7 @@ struct sk_buff *ath11k_dp_tx_buf_put_id(struct ath11k_base *ab,
 		ath11k_dp_tx_tso_unmap(ab->dev, map);
 		tx_ring->ext_free[tx_ring->ext_num_free++] = id;
 
-		if (!skb_unref(skb)) {
+		if (--ATH11K_SKB_CB(skb)->tso_left) {
 			*more = true;
 			return NULL;
 		}
@@ -701,9 +701,9 @@ static void ath11k_dp_tx_ext_unpad(struct sk_buff *skb, unsigned int len,
  * its segments, and the payload in the fragments. A TCP batch has one
  * descriptor for each of its segments, which also gives the segment's IP
  * length, IP ID, TCP sequence number and flags for the TCL to write into the
- * headers; every segment holds a reference on the batch, and the completion
- * of the last one reports the batch to mac80211. A frame with fragments has
- * one descriptor, and is a batch of one segment.
+ * headers; every segment holds a share of the batch's segment count, and the
+ * completion of the last one reports the batch to mac80211. A frame with
+ * fragments has one descriptor, and is a batch of one segment.
  *
  * Returns -EAGAIN, with the frame untouched, for one the TCL cannot take
  * whole. The ids, extension descriptors and ring entries of all segments are
@@ -892,7 +892,12 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 	skb_cb->ar = ar;
 	skb_cb->tso_try = 0;
 	skb_cb->tso_bad = 0;
-	refcount_add(n - 1, &skb->users);
+	/*
+	 * Each segment's completion gives back one share of the frame,
+	 * counted in the control block under the id lock every release of an
+	 * id holds.
+	 */
+	skb_cb->tso_left = n;
 
 	ti.encap_type = HAL_TCL_ENCAP_TYPE_ETHERNET;
 	ti.meta_data_flags = arvif->tcl_metadata;
@@ -961,7 +966,7 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 		ath11k_dp_tx_ext_unpad(skb, hdr_len, pad);
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	for (j = n; j--;) {
-		/* no reference was taken yet: release the id only */
+		/* no segment was counted yet: release the id only */
 		tx_ring->bufs[ids[j]] = NULL;
 		tx_ring->ext_free[tx_ring->ext_num_free++] = ids[j];
 	}
-- 
2.53.0

