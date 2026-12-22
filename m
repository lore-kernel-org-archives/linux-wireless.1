Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965386;
	b=3MNx+wsBr93DwA4Y+D2pBoLscegHn/R9slHxj1QiVoBo9mZl/UoIGGNS0etdVskoMNIs
	 cvRwWHwSofKMsBkxTaMjUe7u33anhyKERrIpppxqg9O2rYw/rYpzFzaeo3I0ZXIXdFEX1
	 e+WFYhgt98zlHP3mqTD1/5iOM6I9OQGuYCZKSOJBft70zP8dzVEY2sHJVwpQyolSVVJdd
	 DiiEYaqXYPFXE0KmDVQVYQ7xuLx6T0gcApyd1ZOroklfavJbnVR0WXV0BwI70qTkxOwl9
	 BKhZKFJJm+GmBZZhWvtM0IPXglxtSwuRrIIUVPKPAcSz1hotCaIRx/VSSmZMKRRbtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2IeeJcgDaFG4LSKLPDD5wfwPUnIXWILraS48oe/zvqc=;
	b=Wzx0JAJQ+utt5biI+QrKbRNaDCh/crqhLSlGK2+U3eHRHIoGqD4yPPBlDhyEgGPuwegn
	 7DRWEhvDVhX8wIVCq4i0KOaHTqJFYD9by7y/fGn7rMLdOvkPZyafMb6SZVGyrbbblqaG4
	 u7FouGYR0Gpperxk4qKL72d+q094v8p0ob6LCkohjug782zDJZOVjtqpvTvcSeDA+rU/R
	 rIw+7jKdyvxCGT10F+oTSe1MDvk+Ajqh36UetXlBM11dGwD0NGv/oQpTZHT8IkzM7tt0I
	 TuwBM7RYEXQuH6GYoXZglwARaqhhxFc1PAkc40/NMq+kHg502UyJmSGocFdCOwq5yrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDXakDWk;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FB9606A334
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 18:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FB9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDXakDWk
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so10810905e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 10:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965384; x=1798570184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IeeJcgDaFG4LSKLPDD5wfwPUnIXWILraS48oe/zvqc=;
        b=fDXakDWkgaxZZUkgT03CmK9z9wZJ2kbAujMbmko/Dd2rNCKpWbCUpN77DF0dbgBzms
         F123xO/PS8oRH4pX+he7y+uQ8a98ZKvnd7mqjc9RuKkBFyf/57YpeM+nhJCCSDSTA0mn
         4dNgvn+snCbSzIs4tFKAGjYu5ZS/jk164nzFlDTB6PDipR/Xd5X7lLQl4Q+ZJK7iPXKK
         rJmcuO6Sg40uOG/Za1O18lpws5Vlm0PoT8iJpRK4w4BOh3SlFCVjjNif/PFnxWLbkZP3
         wG7a2P8vcEKkPcIzhEMQ32ij2VAXCZngdyZsGTo0r4i6Kb0E57qDru3IZX68CjKKZM6F
         6jqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965384; x=1798570184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2IeeJcgDaFG4LSKLPDD5wfwPUnIXWILraS48oe/zvqc=;
        b=DZgaZd3/MkQFxhsIHeoszAl7stkkIz3f2uOHvvWV+aRcm5bBD7aOslDKFVgEqgA2dS
         OOcpXxfKUHtp7koLiWHzNKS+L1IK7HYTXY0kBZU3Hxlw0ND9a9N+WktMNUVcq+UcaSgo
         Pk6p+wF57kGL4ARGWQPFWH1aFDfJBnUVArkGx8PxTPrixr3/0dBvLD+I74MVMsJZuak0
         5YbQECJBJm6tR0h5ZEtZHGxPxwbhRNvQNEj2772avvSp5dAF8FdKOoCGIlUVQMZy6XIf
         Ic1Noku/812aHgS7W+Wf3M4D1RGne2YZ1rW22PxesVxuNqr3l4y/YiLGLxmiQUqjl4zK
         hZBw==
X-Gm-Message-State: AB4q+uE5AmIxqtxLek3QIlAFeJnwqNlzMW7HYiUgtVtz9+mgTaZLUTu8
	KRkNRcOPfIFAZk/gf6D2+zTHBbLfS1tMOZXgFQZSbr8Ftlw7Hw2GG5Hd
X-Gm-Gg: AZFdTZchJi/Fhm87kz/UnS7/fZXVvinhHeLtZHeQW0xZ7Tn/FcTFC53V3Q91PDh5Pl1
	jwwiLWrnbckaurE2i5gL2qE50RKoAhv49/Y1vzwnc1nOc6fQXi/BzSAmR+pw0yVtvcye1IFQSVu
	PcioRXKO4EVnjQgf73rwGXhdZJN0+x85gXeGBFHEic5/MCzP060hn28r6ucCihrkoRwr3kPTmwg
	syzHGUFx9dVWnHD7T0u3wiFkCE7StsjmRnzP48Ow0/LRSfeQzLRxI5PimsYZfqTJwacut/wENIJ
	ip9LZ/v8CbTfPel/0BD2SWEhNA2T+MjBmUXLGT+MJ+ULsZywTesNE8Um16OeVn4wwcGWxQsX/6M
	kQHbQ2KSVxTOQ21OPUw5fk7r5nME4ukU9Y3uyVkBVlqJG4kma1PY+kbBtUgqWDs+J2ilGZqEz2o
	a6ixHBI+j7enmpLWqhZMjVQt/g9GJlIjX8pTpK9u2VtsvGwvJgMHZbhV4iwqtS6ZDKOY0DEPimT
	7XCs9A7j+QynhLYFSOS1TyB05vSSD+lJRls4x4ArHZNIQhjrUUgsItakqEHlMzB2ay0AAkYMrTf
	ns3H8BOeEnrCY4fiJSHhbVf98X7ggSju0Sat7u2MhKKZOAqPTJlsF6V4Rki3Fcmk/3anMpDRvsL
	m0MlHNT6s69hL+khEmyVBW+8krEeuFfUZcn08smxRg8hJE8gHBwjPRwGk6cxBAw62lMAdSBxExN
	Gm1/TBwhZHEfNrt/qI9BORbEbTjM47YjuYRdQpyWPnGirbQMZu7r+voq9ZgeI1nARexhowdPu4w
	9k=
X-Received: by 2002:a05:600c:a46:b0:4bd:d23e:5ada with SMTP id 5b1f17b1804b1-4bdd2aab0c8mr50512925e9.22.1797965384109;
        Tue, 22 Dec 2026 10:49:44 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm4686155f8f.4.2026.12.22.10.49.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 10:49:43 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable+noautosel@kernel.org
Subject: [PATCH ath-next 4/7] wifi: ath6kl: keep list_lock while a transmit path uses an interface
Date: Tue, 22 Dec 2026 19:49:38 +0100
Message-ID: <20261222184941.63865-5-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
References: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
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

ath6kl_tx_queue_full() and ath6kl_tx_complete() drop list_lock before they
stop or wake the queue of an interface that they found in vif_list. The
interface can be removed and freed in between, and ath6kl_tx_complete()
then also walks on from a removed entry.

Keep the lock until the interface is not used any more. Stopping and
waking a queue does not sleep. Found by reading the code.

Fixes: 990bd9151927 ("ath6kl: Maintain virtual interface in a list")
Cc: <stable+noautosel@kernel.org> # part of a series, not tested alone
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/ath/ath6kl/txrx.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/txrx.c b/drivers/net/wireless/ath/ath6kl/txrx.c
index 609d458ca..82248f9ea 100644
--- a/drivers/net/wireless/ath/ath6kl/txrx.c
+++ b/drivers/net/wireless/ath/ath6kl/txrx.c
@@ -621,17 +621,13 @@ enum htc_send_full_action ath6kl_tx_queue_full(struct htc_target *target,
 		 */
 		action = HTC_SEND_FULL_DROP;
 
-	/* FIXME: Locking */
 	spin_lock_bh(&ar->list_lock);
 	list_for_each_entry(vif, &ar->vif_list, list) {
 		if (vif->nw_type == ADHOC_NETWORK ||
 		    action != HTC_SEND_FULL_DROP) {
-			spin_unlock_bh(&ar->list_lock);
-
 			set_bit(NETQ_STOPPED, &vif->flags);
 			netif_stop_queue(vif->ndev);
-
-			return action;
+			break;
 		}
 	}
 	spin_unlock_bh(&ar->list_lock);
@@ -794,15 +790,11 @@ void ath6kl_tx_complete(struct htc_target *target,
 
 	__skb_queue_purge(&skb_queue);
 
-	/* FIXME: Locking */
 	spin_lock_bh(&ar->list_lock);
 	list_for_each_entry(vif, &ar->vif_list, list) {
 		if (test_bit(CONNECTED, &vif->flags) &&
-		    !flushing[vif->fw_vif_idx]) {
-			spin_unlock_bh(&ar->list_lock);
+		    !flushing[vif->fw_vif_idx])
 			netif_wake_queue(vif->ndev);
-			spin_lock_bh(&ar->list_lock);
-		}
 	}
 	spin_unlock_bh(&ar->list_lock);
 
-- 
2.54.0 (Apple Git-157)

