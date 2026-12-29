Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798570712;
	b=qn+pqQXwpPbN5spMMPhOQ0cdOKEzgl5RrMUIot4UCtYIRParo5b/p8khi4GC4jFFhPph
	 KOXX2N/LkrtrmkFa1bbzTeGZUFXffr0kdtKWXbkU7KtVTsaji44j3T+HQmcDuCnFP4cIn
	 oXbqYsPk0YDXRnLpw+3sjef9gnpF3lXidSkoU2vYmXUvIIfkh3bW5JqT3U5NRiSHDKD8U
	 7y+ap4/UY3szIef5XpY6dCQJydpcWsl6m3sFsL5RqpmZU8T9G4IziR9QhHbJ/88CvGPOx
	 0Ad/vQ36AtZuBQZZr2uGB9qg29Sua1OogRBPZWGvNFTp0cPcZIaoarq90ZX/cr2malA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570712;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b5tznfc/0aNBoEDOBeA+STTSOnhbMAk6clq6YjzbENk=;
	b=eeseomkYzQ/76Jj9UgdQKE5X5CSD+5L7uQ04LiKnaJw8P87gMFNf5ctLD8irm+tC2hih
	 /asInt3f94MgB5UHhZzcklX3/6el6mGNzjaYbSKNEyne0PBDFvoMdEtEDodQKS23Byhzl
	 T9Z/YAmu10PWSgxtdEbev7UbUBOYMcU5ylVB8lOhJ/k8U0EqPDIbWHCoBhg718qmr1xdw
	 6Le+XgnOdjCjg0ndgZK7r5IabA0Lyxn4EZw3xaK+68PgOK/k86aiP3tE0NQZB1cFI7t0V
	 zIvoDrfH/T+ze+ZEy8vq57tjVNUzjzS3nmXZDPrlOzLlj6oLafDvw4O71ocvU464hwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPD6TzBN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C6B606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 18:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPD6TzBN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798570712;
	b=Khp9+wFEiRA0VbitdRt27RB5YgbxhABoav0tG0yg47UcSxb+xYTJ6bQ7Gov8HDPuHLPE
	 9H1KPQY09vu5fPk5JbTbcmtN/XbNHrkvesu4eAAa+bpwAeb/xa8LsV4QXo3CS3A3xMJ8j
	 lkUnGHu+of644fkc26rczZXb9ecsZab7xSzXNVLpQpfeDXaQ3wR9gnLWSmGS5P0drn/RB
	 iqeUBljXTjX18t7K6/S7uWemv02/nijStwFOvrhMY7qYCZ8eP1XI6+Z03IWPuF07fqDAr
	 FBZl97A+2DiGx8VOKbuJcR9JHUTbJGVngJmY90niSRY8bUFuFNScuAbfK7vwD+iu6mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798570712;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b5tznfc/0aNBoEDOBeA+STTSOnhbMAk6clq6YjzbENk=;
	b=PDNmSdyh4vroJkoHz8z1EbZxNp0vG8+Y3681qWoMSKxtF2ztnkTarKMimnLoBLcp8tjH
	 aFvgKCuyC0pbr6FMxWO8EtyHdQ+Rwamac/Wu/5g8T9a8X11cfnNH8MDJCqZ8nysIOKDJb
	 BAdd2xP6zOALJ/82IrQXwjhU37EH7NfvHkfQZb+ECk0XAq/W1EUaw5SM0GAOe54T9iF5m
	 1livpTr5jgGAOzdLypuwNKJJ+5pUsIRiLSXdcw2vlJ2epwnMyEGf+QxbHGa+bqchHtBcD
	 OcbuHzEOqsmBwGhb6Ot2Kwx1O7KrccmQE/cfpLSzr0cg3f6XkHBvorsSSdyfTQp/FEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E55701F000DA;
	Tue, 29 Dec 2026 18:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570712;
	bh=b5tznfc/0aNBoEDOBeA+STTSOnhbMAk6clq6YjzbENk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nPD6TzBNCaeb7Nb60HYahRVI/mOX9//yJ+O69dx/M05RbKDPdlsghvysAesSlp/93
	 slat3jOI8R9BHc7cfBYqkwJRNpFhI0blrjk3Ruvgmm1L7x4F/YcETTauje7nss2w4P
	 BLFeFfyG1+KlbRrfbDgRlg+2yq7Ihppsbi8Axy0goYgQtIaS3XTdX/AqwL1EfjWkyL
	 WT31H0IUYjuExzXdWj9Ds/KJXm2+Kpl9ZOaNfia/rcLwZKsw3vtMfjShVw/54mSEfq
	 F03vkP7m6+O/pmq+7DMBXNObmKUFWGzNuNUGP2732SMec1ajRXf09KKBdS8mxRJDM4
	 doYsgYFSucbyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7332E58863;
	Tue, 29 Dec 2026 18:58:31 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 29 Dec 2026 12:58:32 -0600
Subject: [PATCH ath-current] wifi: ath10k: free pkt_addr when idr_alloc()
 fails in mgmt tx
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
Message-Id: <20261229-kbug-l3403-v1-1-2260fdd2b61c@illinois.edu>
X-B4-Tracking: v=1; b=H4sIANcCNGsC/yWM0Q6CMAwAf4X02SajCEF/xfhQZoGqmabbjAnh3
 53weLncLRDFVCKcqwVMPhr1FQrUhwr8zGES1FthIEddTdTjY8gTPpuja/DkPLckTGPHUIK3yaj
 fbXYBTjP6bCYhwXWXMQ938em/g3X9AenS6vx7AAAA
X-Change-ID: 20261228-kbug-l3403-90ca52ea2f6a
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798570711; l=1474;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=liKoiU2s6XF/Hk/UhI9G2VvdGN4Ku7fLbGrmoh2d9rQ=;
 b=haxq6X79V6jz3EE3dWX+sR4ZHUXlgWtx7FENV6V8oXOwyWqT8t1o6XFHGXG1GLqv7nWszUvTy
 HCMF+YuqQbDDXmC9by1JQISS5jiDCxxger/Ru9+tUVC4YLCkBw3cRgX
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

If idr_alloc() fails in ath10k_wmi_mgmt_tx_alloc_msdu_id(), the error
is returned but pkt_addr is neither stored nor freed, so it is leaked.
Free it on that path.

Found by a static analysis tool.

Fixes: dc405152bb64 ("ath10k: handle mgmt tx completion event")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/wireless/ath/ath10k/wmi-tlv.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/wireless/ath/ath10k/wmi-tlv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/wmi-tlv.c b/drivers/net/wireless/ath/ath10k/wmi-tlv.c
index 01f2d1fa9d7d..72703ae4a574 100644
--- a/drivers/net/wireless/ath/ath10k/wmi-tlv.c
+++ b/drivers/net/wireless/ath/ath10k/wmi-tlv.c
@@ -3078,6 +3078,8 @@ ath10k_wmi_mgmt_tx_alloc_msdu_id(struct ath10k *ar, struct sk_buff *skb,
 	ret = idr_alloc(&wmi->mgmt_pending_tx, pkt_addr, 0,
 			wmi->mgmt_max_num_pending_tx, GFP_ATOMIC);
 	spin_unlock_bh(&ar->data_lock);
+	if (ret < 0)
+		kfree(pkt_addr);
 
 	ath10k_dbg(ar, ATH10K_DBG_WMI, "wmi mgmt tx alloc msdu_id ret %d\n", ret);
 	return ret;

---
base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
change-id: 20261228-kbug-l3403-90ca52ea2f6a

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


