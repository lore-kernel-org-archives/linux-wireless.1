Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797311420;
	b=xiVQwvfU4gI7eZxPmhnBphmV8lbNARCagYL6PL7LAHI+SLQcx1RbcBSizIiVeC+SV5M+
	 VvmIwAZu6OPzFSdWAMG50AJqxD+wMeMVs0cFUZSHNPilQ5l5ue/QmQD6har7SjhNPrNs2
	 AqIFd/MT51GYOdno8pg8dpWCGJoGrQhoLJ2jBM+XuhY3ozO0p+UaUnmy4nWcS6UBvgDy7
	 uUPaTXdm/t95S84jx0XcAthRlMIJTEJRlSFg5EPRwD3ZT6TTD8GxC61nihvMXU3QtfL44
	 g/Nd6DnRtxYs9ndEZl8lmfkoRod/ucWdvHByWrnvML5IOgqCw90BCugm38RfTPI51pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311420;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yiQ6tH/p+kt2tZY+4iJaJNyPtXyFDJJfLUbhALTPCv4=;
	b=LJqABHj4vUajepBGFlwqX5sdgtMYLUCI+hcaCPVMMYZgWF1S8dL1fNH64GgS6yyk0A5S
	 1/SrQGIFKj65bEOrDjxydimCok6hQWhuLEW7kgl0Kz439MYUwJfUjgM3O5lcwQmQr/VFw
	 aySRAQ3OdSm5KrfTIcfbDxxz9wlTuLx+CYZF3eaVjmHZfLRsr1pNQSeKcc1dqXXc8wF4j
	 oFYWsszqxAaNYPL83CvRAgNE4C3dayc6L/kMUJF7fBzi/tzGgk/SIcG0KHoXGDSlvrerU
	 9qXoZL/lvnBKYvo8l7uS7oI2nbWj2dOLhmFVeHU3HqBmwPaL/g06cxP6crY1W2J3ptw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D51KDQIJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA92606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D51KDQIJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797311420;
	b=3ZGNN/7GNTChDAZ51HlN46Kr9SyURnCPe7EgcTkolEMWQseVLbNWXqdMCahVWLNSAmsR
	 Zu5IVb8sZP3jqNSYW0n7T76VmmUBOCKEIz8PHHEev5DSDwCl/ga/jV870Ungnb5jDzZTN
	 uwp6azlZajM4FGPfuJ1bcFL8T65y1tE7vycXQbpeaTObkJ7ryMJ1kLjl/ppi0BRdAZHDz
	 URigt6G71zMrZiMU9urg/VW6dD14ysWZ1ZvLnE5EKe040YMPGY6zy2X8k4mWR8t6cX+JU
	 z8TQKyC0WdxQvsGqTCLWGbnFBaJ9Bnx2lAIRHWQzcL/yDk6ti8UdtgEpZ/WxVMmyYjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797311420;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yiQ6tH/p+kt2tZY+4iJaJNyPtXyFDJJfLUbhALTPCv4=;
	b=BrAqUrSMrUKfglGTvlU+RjeXRb7itkI0RSwtNQE+1kz2WkZZKXqESbK7AnNQj9h41+3g
	 Ry8f+CEOQYqNPbUl8snFdAkBEtou13Mmu5lltkSIIdLPLgPDUl3raDnohB2faJVf107dd
	 B5rAFcnLDKPnPzh5ynC/XcgnLHRfEntlf0hLU9cSPmuLD6LPX2F3ayrSXEcqbdidiP9HP
	 MCN1BIv0gDbefwVqaibhc32Ebn1ZEAKxTAqeurGCBtud1YRzShCICe6yydnzH//i6CLl5
	 L9WaxyYmYFPXcwFLexjBPPrnUL+JAnNOlaxHIWpqefQVtZyi0JmvN9tGJdoQ/QUmWSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 432811F01564;
	Tue, 15 Dec 2026 05:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311420;
	bh=yiQ6tH/p+kt2tZY+4iJaJNyPtXyFDJJfLUbhALTPCv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D51KDQIJrefjnwA7eCvBS7v1GG+PLwt97NWvIOUASFcSGlpx28d166rUWMHpEpIGc
	 MeS1xIzpE/VFNZtsuGoZoMS3EclJb9romBbBVwLMV7+ekAop/ejzbM4jk4c3SXNc6P
	 Fdo4YZVPOqISeHBJ2r4noK6xyuG7KQi2aBxbziweQ6KMaS8VSmayZJ7IO6Rf28d5oh
	 yZrHzcQZ0Ws/I9VNhqU98T84ubLMczmcHp4wsGrqxzROacqeoy7JhNcu6jzmJvMcOC
	 bKoUfYoFl6EzeMVS8iQ0Hlx7qF/ZluyXOOg4Xs06DfQrKKnXvQM6Wy76sWrTgNgUop
	 xvdld18oF4hHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C934E53F9C;
	Tue, 15 Dec 2026 05:10:19 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 13:10:18 +0800
Subject: [PATCH mt76 2/2] wifi: mt76: mt7921: validate scan done event
 length
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-mt7921-event-len-v1-2-6e0a5dcb5277@gmail.com>
References: <20261215-mt7921-event-len-v1-0-6e0a5dcb5277@gmail.com>
In-Reply-To: <20261215-mt7921-event-len-v1-0-6e0a5dcb5277@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797311417; l=1609;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=ENROcFFZthcqbFYfV2vXfdYG63SIky1l5ZOFjNTdTIk=;
 b=uajxkPdNPPKVE/bYHjCPRiHmzIu3loKbpXWvC4r+vZQOgt0whUf+8Wau9/OSoG2O0QKSAdWQO
 5gXIifSIrzXD7CNiEyDpOuPtuIiDyvN/jAIZYevUpZbH7EEHdan7Pi2
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

mt7921_scan_work() passes event->alpha2 of a scan done event to
mt7921_regd_change() without checking the event length. The driver then
reads the country code past the end of a truncated event. Two leftover
letters there can switch the regulatory domain.

Skip the country code of an event that is too short to hold it, as
mt7925_scan_work() does.

Noticed during an LLM-assisted review. Reproduced in a userspace
harness under AddressSanitizer. Not tested on hardware.

Fixes: ae05055d30f6 ("wifi: mt76: mt7921: add auto regdomain switch support")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/mediatek/mt76/mt7921/main.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
index 4fabbf89d084..87ec657f0916 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
@@ -1048,9 +1048,10 @@ void mt7921_scan_work(struct work_struct *work)
 		} else if (rxd->eid == MCU_EVENT_SCAN_DONE) {
 			struct mt76_connac_hw_scan_done *event = NULL;
 
-			skb_pull(skb, sizeof(*rxd));
-			event = (struct mt76_connac_hw_scan_done *)skb->data;
-			mt7921_regd_change(phy, event->alpha2);
+			event = skb_pull(skb, sizeof(*rxd));
+			if (event &&
+			    skb->len >= offsetofend(typeof(*event), alpha2))
+				mt7921_regd_change(phy, event->alpha2);
 		}
 
 		if (test_and_clear_bit(MT76_HW_SCANNING,

-- 
2.34.1


