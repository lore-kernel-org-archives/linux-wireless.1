Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797542988;
	b=VL6ql7FNWbLokzvAbBk8zAiyLW/VctUZjvD/3oNLs2Uj6Yk2i1QpnVcXLlet85OFT+io
	 JjpW83qXq4Qt4nPcEosDBPWv17QxyALQsZ/sE2hWSsPmQvJPfWGKli5/oKCUw5KCUYQEB
	 Z8Eix+JivXjTUGV7pPFb875XDecMcy+N3kDOXCfVqciBOSjXf9O09gd2/gTTSoTsuBunS
	 Cu2BrjvTjREl45LtrMgk+LSJdO4qOJLt8yvjNgcfGcDA9CtKdH92NcPnZ1rIbZMrjfubj
	 MqMIwCPZKRLwDXduaWSady1c/iDT4/auAgzPFp+O+31nYdq00JwSneuAWBlpYWCKlPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542988;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qnOpwTYe1GFYnlYFFSPIldY+GCQpVwB16Xwb+04fXk4=;
	b=vqnmTTgUFyjeC5gJceVMTWTV/P6CHSj9FXs5gkD0F+AozHBNxYwsX6UkGnePTIxztYPF
	 rbnFGtJiQIolQDWZKJjEF11iUdMg3rXTU9QIy9BxPk6gJW5MM2CID7MbvgP1R60920tq3
	 aTiROpkTgy9/0X3HtRoyp1TX/mODv4JpHeOMnxw6wj4rHMMRVds/ccR8P9Uu/dzTVaNex
	 IH65TAFSSwsAa3Jfh4hcF4PrlhDLTxC1C8vheGSJtrv6fnDcaVMVA7ije3Ho/LRx4vkxY
	 hVOGFFxsaKf2r+4M3E7PvjYO5axUd9tF7Nw7XDN+JXntEwpOPGnfuwjT1+zLDxnuBhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Af9YDoOI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB501606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 21:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Af9YDoOI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797542987;
	b=mel8wYDDejwqQPXrJJQjJCf6KH7+PS0Ped9d0/lbKLpQR8VwnXJRbOzd6eVI+emZUzJV
	 RA52m0jMtvxsHGKdsC3qWwA/K8nwDGG4sk74rGk+XTTLspWdjxIV8ZFNRWH/mUYY7hwon
	 LW9SJdO4cLgjCa+ieGSA6UmsRHmVXsgpz3R+ZTmR20vZHx4Fj2KG8eOZ+xCFwJKMyWIJj
	 22VnfM5UfMfHCR5TeGJPA2hxiViTt4rylDO3eFXyWg6lTadYebW7rslt6ZD7s69njfDOM
	 CcdXSElqRDOAbaQO0Pqf8Q7o5LsSkE4TqHwPhaEiLOeGOmpZ+GmwB93kM8GrFoU8TwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542987;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qnOpwTYe1GFYnlYFFSPIldY+GCQpVwB16Xwb+04fXk4=;
	b=jleUT2YSVbdDuXk2cE2VPMI8C9XiAA5wBp1BEJlEJ+AVh9857SW2sAWZSIeE7W8wXmz8
	 PbhriHVZC+51ro0tT/PFZdujVP58IJBcuz7rB/5eu/UPR2z1KhlFu9DE+jguew3Xyl+0U
	 dIDRAObCvYfEXaJch852KWYJUwj2tCv0zE6TLhkcb9iOe4lccX4Q/HQJps6kXpgj5A1Xi
	 u749lXKPV0lKhrvjtW+0K7q7/zLrllMygqtqIk3pSqNUV9EnprUDX87pP/hotOEwq7g83
	 P7rOWgkQrEVXY02hWt/hOv63h9qkXc5RGLBZO4Wn2TJQfeIeQ/IeFwS8ybA9Opfeb2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 213F71F000DB;
	Thu, 17 Dec 2026 21:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542987;
	bh=qnOpwTYe1GFYnlYFFSPIldY+GCQpVwB16Xwb+04fXk4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Af9YDoOIZJJzXYaUTwQhmN2HCbXOP1mWM2FhLg6iWbeBRWWRe4C5w8B+gx0JwdNIW
	 7tXx3Yc/hwbZfKWFo0BZCnzo3CnuvCM07oqx0lLlcPvRZDp/b6kgXTM4P9+O9yG8IS
	 mwoYBTaLWzYiZA4El/QOY/Kagr1hV9GVrLnNF4D+/KSNBy6iBIvxCIBACjESBEZohF
	 Yvi4R42dh1SG1NQRrF1xM4Qdx32ve995NMfqtgudv3pflvFB7ixjuZ5qPvLvpHPuK9
	 EAFoH4QBGP5vn6NJOkTL9gca6cF8O9Hrd0LL8vs7qxhzJ1xy9X6F5NbP2wiIz05bJE
	 fRwxEo/TqOpbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A61464128B;
	Thu, 17 Dec 2026 21:29:46 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Thu, 17 Dec 2026 15:29:47 -0600
Subject: [PATCH wireless] wifi: rt2x00usb: Do not free the skb when TX
 padding fails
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
Message-Id: <20261217-kbug-l2884-v1-1-b5cfd44e850d@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAEpUJGsC/yWMQQ6CMBQFr0Le2iZtNVC9imEB9RW/EjT9oiaEu
 1t1OZnMLFBmoeJQLch8isptKuA2FeK5mwYaORWGt7523jXm2s+DGX0IO1OnfbJNFxi3FiW4ZyZ
 5/2ZHvCRzpCrav9G5vzA+vi+s6wclwHXneAAAAA==
X-Change-ID: 20261217-kbug-l2884-6f9f07a8ec30
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-wireless@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797542986; l=2019;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=eqTDh9AG0CG3gMoFNJvAwvNd9vi6YN+5OaFte4LusZs=;
 b=x9iaeQKktzneKCeCEKDo5uSqp2Qs9Vu/BHTDgWhIR8nepmu7YShiEozcXua55z7dmkhOEpUvI
 cUaIB0X2LzdBW3/cKdMcnP94q8SQEwM0vBlNa+XsMG9qMpjkbc739l0
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

rt2x00usb_kick_tx_entry() pads the skb with skb_padto(), which frees
the skb when the allocation fails. The entry is then completed with
ENTRY_DATA_IO_FAILED while entry->skb still points to it, so the TX
done worker uses and frees the skb a second time.

Pad with __skb_pad() without freeing on error, so the TX done path
remains the only place that frees the skb.

Found by a static analysis tool.

Fixes: d823a50e55fa ("rt2x00usb: Zero USB padding before sending URB")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/wireless/ralink/rt2x00/rt2x00usb.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/wireless/ralink/rt2x00/rt2x00usb.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c b/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
index c9fbc3710fd8..3e8c6867c34f 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
@@ -312,7 +312,13 @@ static bool rt2x00usb_kick_tx_entry(struct queue_entry *entry, void *data)
 	 */
 	length = rt2x00dev->ops->lib->get_tx_data_len(entry);
 
-	status = skb_padto(entry->skb, length);
+	/*
+	 * Do not let the padding free the skb on failure, the TX done
+	 * path still uses and frees entry->skb.
+	 */
+	status = 0;
+	if (entry->skb->len < length)
+		status = __skb_pad(entry->skb, length - entry->skb->len, false);
 	if (unlikely(status)) {
 		/* TODO: report something more appropriate than IO_FAILED. */
 		rt2x00_warn(rt2x00dev, "TX SKB padding error, out of memory\n");

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261217-kbug-l2884-6f9f07a8ec30

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


