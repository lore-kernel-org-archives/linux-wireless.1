Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423599;
	b=bGYER0lvObK41W7k7IKN6wwQP0JDNpmp1CCW5VzsWtg32p/aCTu9t2tROF1erfxLP4Q7
	 WmtdBjXEzQk4ZLOzollidt6WNOe1bMwtcmFo/Com5vmLj+Qx1oVP9DrZFzuNWVRlgLE78
	 kMxOIBjNjIDNh9wiL406KewtoD6sCdBxgA8KEg4SAXd+6zoGXT1A0he6FKk90Qm+aCZQ/
	 LxyYD3mwUoRW29fCTa0yXS8h+0htrsiA3Y2IB3Ct86eQraAPzORWUGZLOGRqaW8Hm3dYC
	 giTeSfN5d9c5uDboETT50bRqEvGBwhxBHztwSg9441jZuFBn7mueiZr7+iuQgB4DCyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423599;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LI44hBOttg86/tZfHaYQ8qSFnM21RPjlgGa5N6LrCi4=;
	b=Ha2y2K1VB2pos6nLYxo7zSd5S+JKRNcoA3KmLt1IlywbUaXlNEhSJLhVZPx3917PDLOU
	 sZHHrSsIGxtAVAl1pIj9Zj7VorEZRPjRDi09EEv1p0F7+c/TD/WPaAgpvfU8BHvLQNjKH
	 UxTy6hhfvLfqeqcgdTx6M4fJqR//g4DuU7qAbgQ60AnEp349EDqZngrTHEJUx4HhYRUeF
	 owfoNmQd7Si8FCN3agQoYqhrenTCyaNe2Vkb3gOfMKF8CUIA3uSEd9XD7u5xrMSjx6vDc
	 LfowXv7AD7wJvxmefgTcMzw8mHfj1DGThJgTBohea6WpPMlRwOEOqA3iSYi2cHevIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=vRzPa9hq;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3EC606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=vRzPa9hq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=LI44hBOttg86/tZfHaYQ8qSFnM21RPjlgGa5N6LrCi4=;
	t=1797423598; x=1798633198; b=vRzPa9hqNtoefItbqT01b/Fy8Cl327ZrbATsqNqnTEzC1JO
	caaraIuqp2TYKhjSfu6VlDzrIPJeJekfwqwyyqdGCIBwWzmq47DCTf7cJ9wKhmcnoGP8sWNTUYYgy
	rODbERnxjEACiYza6mVD/rkS8jaJKEJ54O4aFmNsTYvJ7HiO//HKQ01D+0AVvIeahC6P6rbqnaftx
	w7Rqo/8/eqxPbnL7rtTuVZEh4twfEwRgzkmcM0YHaNm52S0sRG0lk6Z/aSPtkjXiyuhLKiOZOVIK0
	WTUvOi1ROQQ6QxH+qKt925QdpNSios7HqLS1JiuWLKsnRxyzD31NvOSmX6C36c7g==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnyy-00000002gob-23sf;
	Wed, 16 Dec 2026 13:19:46 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 25/30] net/fq_impl: allow pulling packets from the same flow
Date: Wed, 16 Dec 2026 13:13:47 +0100
Message-ID: <20261216131829.b7ccb36b5386.Iafc7454464393554fd1e4b79c2f45cd36cf43a5d@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216121828.123460-32-johannes@sipsolutions.net>
References: <20261216121828.123460-32-johannes@sipsolutions.net>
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

From: Johannes Berg <johannes.berg@intel.com>

If fq_tin_dequeue() returns a packet, also (optionally)
fill a flow pointer and add a function to pull another
packet from the same flow. This will be used for A-MSDU
aggregation in mac80211.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 include/net/fq_impl.h | 34 +++++++++++++++++++++++++++++++++-
 net/mac80211/tx.c     |  2 +-
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/include/net/fq_impl.h b/include/net/fq_impl.h
index 8aca881937da..eb8802dd2a26 100644
--- a/include/net/fq_impl.h
+++ b/include/net/fq_impl.h
@@ -87,9 +87,14 @@ static int fq_flow_drop(struct fq *fq, struct fq_flow *flow,
 	return packets;
 }
 
+/*
+ * Dequeue the next packet from the tin; if @flowp isn't %NULL
+ * set it to the flow for use with fq_flow_dequeue_next().
+ */
 static struct sk_buff *fq_tin_dequeue(struct fq *fq,
 				      struct fq_tin *tin,
-				      fq_tin_dequeue_t dequeue_func)
+				      fq_tin_dequeue_t dequeue_func,
+				      struct fq_flow **flowp)
 {
 	struct fq_flow *flow;
 	struct list_head *head;
@@ -131,6 +136,33 @@ static struct sk_buff *fq_tin_dequeue(struct fq *fq,
 	tin->tx_bytes += skb->len;
 	tin->tx_packets++;
 
+	if (flowp)
+		*flowp = flow;
+
+	return skb;
+}
+
+/*
+ * Dequeue another packet from the flow that fq_tin_dequeue() returned,
+ * e.g. to aggregate packets.
+ *
+ * Note: If the lock was released between calls, the caller must check
+ *	 that flow->tin is still the same tin.
+ */
+static struct sk_buff *fq_flow_dequeue_next(struct fq *fq,
+					    struct fq_flow *flow)
+{
+	struct fq_tin *tin = flow->tin;
+	struct sk_buff *skb;
+
+	skb = fq_flow_dequeue(fq, flow);
+	if (!skb)
+		return NULL;
+
+	flow->deficit -= skb->len;
+	tin->tx_bytes += skb->len;
+	tin->tx_packets++;
+
 	return skb;
 }
 
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 93747198a824..b175b73aa483 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4239,7 +4239,7 @@ static struct sk_buff *__ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 		if (unlikely(test_bit(IEEE80211_TXQ_STOP, &txqi->flags)))
 			goto out;
 
-		skb = fq_tin_dequeue(fq, tin, fq_tin_dequeue_func);
+		skb = fq_tin_dequeue(fq, tin, fq_tin_dequeue_func, NULL);
 	}
 
 	if (!skb)
-- 
2.56.1

