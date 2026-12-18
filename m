Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606388;
	b=aaHwCCdufSI4P8O31okJbx9j7tEfGD9bimQigT8RQSecYwviuXtLhiqB/LDt49EXXBhx
	 w/g2gTIMFhNijsaCaXy+wZ79o92pw9mz1Knn1iXWAFP8DWJgNKkZu8/+fGZtKK6ufpt8t
	 t1uJ/ZHcmRVlQCtDCBOHJFKBmti0QtVoNKfCu3l9XfIHT+kVXjXj6OtItt01epX2KDqbP
	 FoS2EiuEHp4DDeJkBSS/YuEf7oApAh7RP/WA8FYO5zu5kFwFI+hhC7A+7gfCc+hpQV48W
	 KN3LVS10hICqs8K3yV6s8kGYOCL4R7tkdrL1q7RqMqZy4jqyrBwLIAS7PeWDXbVaxaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606388;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RuXlmMLhg2d/wzdmoKA8UJdiq/z+3I8iw/7CPmc5IAA=;
	b=omMBdsyDOVz2ilkkT9mKk9lYfmkQd9tWXdgyPMQQ2TwInk6S+W/nbqaf0kqrLoj7ucPD
	 GXQyHl0nnp1+qbg383Bpur5fkBxVrVrDJkdwcbIfxJ9fRwxF9cRqf4/3oEhXakOR1cW0+
	 9fyT601x8cxeIdYZ1EJh8U875aENvhRBCjvtpU5a6fAMVM8FJUDODP1qCXj/jVQ1JbGqS
	 /tYGAhSvUUeobJtYfzFYRRF3ioedgAoRBD78GJr5jm3t2QKHTof7+CxPpafRjhfHN3Oj3
	 DzG5A/ztPnOlilkRRj2GBdgWW4mV5ylTNEpj3nheDhxFu4zUYOQWmPnwoEulmELZcKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4keffVf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1E7606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 15:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4keffVf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797606387;
	b=I7dmm2EPBAPyw9bUU+Ba/BTSX73Zfo6wZFhjn/GcLG8LG04pc18Yp2x5gon/pp6FP8NO
	 CbajLIV9X2aWg5cKfe01bVREVgeXeCO5wnm9xavJiLIyWfrs4xPgoPDSrXsZ7Zx1Hi6jv
	 oxF7ty9PubtXOVmhb5gbX10zQXXQp8M2vPbco6lD/pDHe5wWA/v2yhjvrP2y6lWivLsHO
	 6gov2Ojtpt/Vd16d/H7U+CpzrG+/7kr3aSVOsj2so341+GdLsjahCTARX36ryaJ3UiiFI
	 gYg+6JXSZvJZyL2xM4ylwk0SgeBL/Rgnm674iF1fszD5VcNBz18ffeDSzU9DIat42ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797606387;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RuXlmMLhg2d/wzdmoKA8UJdiq/z+3I8iw/7CPmc5IAA=;
	b=irMyogV93XgXOcnoyHtLo2Z0jhAxU2K/Z94t1GdEPsjf6ckUxMRcK4WrgcPAkEcGjgFV
	 elkyd4xA8teQ4nJNPnnZ6gMpH9hBzg1G0LG7Sq8Rfs7EIMmnQXrQb8MpC7MP4iWgnxhsC
	 cPWIfvWgdFbZmtWgMeOTAi/EtmllmGNliAJXcL+PIXoDlaYbCAhZo5Eo3h7LbF/BeSm9x
	 c2wZZqRzm2yAx00/E48JKEJMiZelNuKe38aR34Py3h0hW4kncQcVFgGr8RDbbb/FuvUsp
	 z2s3DiPvH5HW9RcpPMG8WKQWff9iN35hUj68uWFcd5qKJiJFNDcCaPjvW4QFUbwMfnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47FA21F000DB;
	Fri, 18 Dec 2026 15:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606387;
	bh=RuXlmMLhg2d/wzdmoKA8UJdiq/z+3I8iw/7CPmc5IAA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Q4keffVfUTZ7ODF5uTiIy4WIwbBzWj4STiNX7UKaN8vSB73sf7aimssRHYCc3YnQg
	 z24N58mUWe+DC1KDFDenLFtuWWHY7FYM3BTbhI6RsRni4mZKm9VEt6u98rVHkW5ZiV
	 CRZIHqHTozz9VKIO9Cybp/1vYQ5P9P8x8BrSyYWRCn7uGThC9l8MiZ7LjDKq1aZniM
	 tZBuJqTBYnuJea6UxJ96ISIZXLAG7ljUVMl6j3vTas0eXxS6LDUyMyAgUy9VRBvaG8
	 Ytv56qDtEG6kQryOlpeen1iKRim2Xi1BnYckQ+CWRygktgik877Vp4cZgc++mcmqzr
	 QOF+HyWcSSesw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CC8E255373;
	Fri, 18 Dec 2026 15:06:26 +0000 (UTC)
From: Seimon Williams via B4 Relay <devnull+seimon.mobot.uk.com@kernel.org>
Date: Fri, 18 Dec 2026 15:06:11 +0000
Subject: [PATCH rtw-next] wifi: rtw88: splice C2H events queue to local to
 prevent racing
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
Message-Id: <20261218-rtw88-c2h-race-v1-1-ca2ee9adf1f5@mobot.uk.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMQQ6CQAxFr0K6tgltgjPhKsYF1CJlMZrOqCSEu
 zPq8uX/9zbI6qYZ+mYD17dle6QKdGpA5iHdFe1WGbjlMzFF9PKJEYVn9EEUu4klKBGHEKBKT9f
 J1l/wAvWLSdcC1/+SX+OiUr492PcDWf9WW3wAAAA=
X-Change-ID: 20261218-rtw88-c2h-race-5f2c7e112777
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Seimon Williams <seimon@mobot.uk.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606386; l=2077;
 i=seimon@mobot.uk.com; s=20261218; h=from:subject:message-id;
 bh=luVm7fWHLHWG0Mnac+aZ9SsTZYAP2pQd0aP1aD/wO84=;
 b=M536KPQ2Tc25pnc6HHphJWkeHau0V1D+I/3PwhyZwQdl/Wu3eO/6nXVReETnBnVN+K/9GkK59
 6jGqXJjvNn6AXFtn6f4zKan2tRl4fk07pagY5Vb4jrfF//PTVMoC2R9
X-Developer-Key: i=seimon@mobot.uk.com; a=ed25519;
 pk=IToQh8Aq3VJCKbzOiY4ERcEtId6blK4lT6WUuGP2Uz0=
X-Endpoint-Received: by B4 Relay for seimon@mobot.uk.com/20261218 with
 auth_id=1926
X-Original-From: Seimon Williams <seimon@mobot.uk.com>
Reply-To: seimon@mobot.uk.com
Content-Transfer-Encoding: 7bit

From: Seimon Williams <seimon@mobot.uk.com>

The RX path queues C2H events with skb_queue_tail() and schedules
c2h_work, which walks the queue with skb_queue_walk_safe() without
holding its lock. The walk can then race with a later enqueue on another
CPU. On arm64 the walker can see the new skb linked in before that skb's
next pointer is written, take NULL as the next entry and dereference it:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  Workqueue: phy0 rtw_c2h_work
  pc : rtw_c2h_work+0x58/0x78
  Call trace:
   rtw_c2h_work+0x58/0x78
   process_one_work+0x170/0x3fc
   worker_thread+0x320/0x438
   kthread+0x110/0x114
   ret_from_fork+0x10/0x20

Splice the queue to a local list under its lock, then walk that, as
commit b47d748110fd ("wifi: rtw89: splice C2H events queue to local to
prevent racing") does for rtw89.

Signed-off-by: Seimon Williams <seimon@mobot.uk.com>
---
 drivers/net/wireless/realtek/rtw88/main.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e..f7bda14b7 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -316,9 +316,16 @@ static void rtw_c2h_work(struct work_struct *work)
 {
 	struct rtw_dev *rtwdev = container_of(work, struct rtw_dev, c2h_work);
 	struct sk_buff *skb, *tmp;
+	struct sk_buff_head c2hq;
+	unsigned long flags;
 
-	skb_queue_walk_safe(&rtwdev->c2h_queue, skb, tmp) {
-		skb_unlink(skb, &rtwdev->c2h_queue);
+	__skb_queue_head_init(&c2hq);
+
+	spin_lock_irqsave(&rtwdev->c2h_queue.lock, flags);
+	skb_queue_splice_init(&rtwdev->c2h_queue, &c2hq);
+	spin_unlock_irqrestore(&rtwdev->c2h_queue.lock, flags);
+
+	skb_queue_walk_safe(&c2hq, skb, tmp) {
 		rtw_fw_c2h_cmd_handle(rtwdev, skb);
 		dev_kfree_skb_any(skb);
 	}

---
base-commit: efc24ec80017ce5a8566aedcf2bb67d2b5d8c4ea
change-id: 20261218-rtw88-c2h-race-5f2c7e112777

Best regards,
--  
Seimon Williams <seimon@mobot.uk.com>


