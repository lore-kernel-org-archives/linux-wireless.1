Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798620236;
	b=jlu0HJylzrTmQvn+4EuTjAiQYYNT9z5k/YTZ09xA3wIbGS68lSoKjksTxU5m09UJzawY
	 uS6+YwWvQTdxqZ0aTgYiOdj//gqaurBaw5pL1A22SRuH+Nc6aWnCDfqi/zjPwZUaEg5Fo
	 9kK8GNlDPXIDVjZwbHJ3qXvue57TH8N5A/FbAXo6gKOLWdS9Bv2+se5rExdBTWa+hdk3p
	 FoxQQnrLBQNz0+lQxbYdEMYTSNcgbYKh7abDPM/jHpkiFIx5YXgR8KgW3dy3dyAvhhW2f
	 4vMI8pYIYgN16M0zz2i2UbCjlpvkdMiXGOqhNMIvtgfUZhOIKJD3vcPFDXU9XIzhwfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620236;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RZT2O/f9ecbzy5mVt/6CLNUpU+6ZrktCxnusG9z4cdA=;
	b=GSfLIh+5QCMF7Ii+w1BQ+CW3Nky74ZjKnqJre3FEktjHxTvJPyFYu6Mz2AzUQYbLegCJ
	 xTRBbPIw0+v7X6wDOeuyHL4aA/70Hv3KUnZ9NKeItXyM3eqTF6y2PPppR9X8OZufTJcZ3
	 wLhuikM66E37Ffia0PkhQzVbhXx+g7SkSaRge1/KlkUjSduTOnM3MAgXvevS6ObD0q+S7
	 FgqrHIEnIA+IWHMDsWXFn2C09WEhyTwBW7aYQ5NxMinvDBx7/5TyUqbZKnzLJhaJlXbM/
	 7ib8OvCsw388Q7AWEZ5htnxhcubR6wRzWVVn9zan9OYXU4/wjmJTIv6IWHgIeYV/OTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9HcdfHJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E26606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 08:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9HcdfHJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798620236;
	b=2y0TDV6iG1i/fQV8oySvkNUETRXAbxzvHwcbf4KV6QS1KoE2DYqEGujfoN0PsaUgGUfo
	 BqV2qupGNtUwMOBZmDXuQA4FaWQzVdPq/xwHqZa7WAYX8nMXl7bBFFfYqjvLfjGd/5Uf3
	 5CHVBswNtXThaCiWTIbYEFTnsahmVcIwZ5YNKuh/huTqHE8V0jKilJacq6E3J5KIZQwTJ
	 2DMPGYtJWxnUlQCHlQxONQwqe75c3s966jzCBGCBL5p7cKa5cHmxGK/VUAlKT3ur2jo47
	 9kz2sfq1hWiLmm67o9RF4ugVr1Y56zgoOk3PTUDM/dAjX8ED3t4JVo4zBRXDdWG1rHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798620236;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RZT2O/f9ecbzy5mVt/6CLNUpU+6ZrktCxnusG9z4cdA=;
	b=vzLTyG4TuDgWPX21TrdTGphH38OdYLyq1VDnbjsXRERNSFb5Sfocm2pEi2PmshAbuBBJ
	 J3VAX3SSdug2czRmgT8SqYbRt2y1xdQL1BSmEDezS0y65dhawNnhPS/gJUq5xEpSn1jrW
	 CLFemmQhiZ9H/p4Zq7IDcN3807V42Cg/VHUUHwdVJc0guPlNll9BohdEOQ/x+zEArD5mG
	 Vsw6FmPL2klHBhgh5v6Vathp36xGyMR7inoctQTMklT2cnJWXbq0MtWVUVHuk11CCH7fW
	 klr1QQTpwnNwvDXd4r1zO9VyzNnIQOuUfrqGDXePYkuJsfpvz/cmbWrIAtpZA98vIZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B9AC21F000D9;
	Wed, 30 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620236;
	bh=RZT2O/f9ecbzy5mVt/6CLNUpU+6ZrktCxnusG9z4cdA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=L9HcdfHJPTYgTTEM2naCGkStUeojkPJVe7CugbBim6uzQ0KpumcDswNY1GVZh0Qzw
	 fpKk9HefnnoeFCzRPPf+zeg2Oi5BbKzF7T4ax8uPVPA465KjyUunv77tdYqB64ATjk
	 nDHG03qhTbEjDBC4xvNWyxJHOk/Hn/KQKUzr/z/7tFaeVdQ3PDPQsb9oli/CsPiO1x
	 eWtUr9TCCGR0QwuPqHoQycN9fPa/tFZxCxTwSQzmMOkNOkic+LTnB+vYfiK8cNk2K3
	 Gw3yK7KVgyZX4E+mbFJ3dDBO4EIrDpe6Z0E4qWiNuPk9fWzxwfL5eK13bk3b/RsXPi
	 cIFxXJjITRjVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1990758A54;
	Wed, 30 Dec 2026 08:43:55 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 15:43:55 +0700
Subject: [PATCH ath-current] wifi: ath12k: Add P2P NoA attribute to probe
 responses, not data frames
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
Message-Id: <20261230-kbug-l1972-v1-1-61d9dc39210f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAErENGsC/yWMQQqDMBAAvyJ77oJJsUG/UnpY46rbllg2SSmIf
 2/U4zDMrBBZhSN01QrKX4myhALmUoGfKUyMMhQGW9ubsdcaX32e8G1aZ3FoPDVMxK1zUIKP8ii
 /Y3YHSjP6rMohweOUMfdP9mnfwbb9AQ6Ejb57AAAA
X-Change-ID: 20261230-kbug-l1972-d5ca5eaae977
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Kang Yang <quic_kangyang@quicinc.com>, Kalle Valo <kvalo@kernel.org>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620234; l=2862;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=gxknxtCbgP234DCNIEpA7Z65KuBJSUtM23KtHtnabXg=;
 b=HLVHMghuakdKNNg0I2gMfkI+a0Pj5CIVCLgmt9zR6GKuoZ3GZjHAFUWFc2hOvoHdWtntJa+KV
 ZtN4cQsLfqfBCsoBKWPypnCSbibOJEe0XrWQaIjFZsUH0oEA/CIx5cL
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

ath12k_wifi7_mac_op_tx() returns after queueing a management frame, so
the probe responses of a P2P GO never get the NoA attribute. With an
active NoA schedule, the attribute is instead appended to Ethernet
frames whose destination address starts with 0x50-0x53, as is_prb_rsp is
read from the MAC address.

Add the attribute in the management branch, before the frame is queued.

Found by a static analysis tool.

Fixes: 9411eecb60cb ("wifi: ath12k: implement handling of P2P NoA event")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Tested in QEMU with simulated firmware, not ath12k hardware or firmware.
Please confirm firmware does not already add NoA to probe responses from
the host. As before, noa_data is not cleared on a GO restart on the same
interface, so without a new NoA event they could carry the old schedule.

This patch was drafted with AI assistance (Claude, claude-opus-5-6).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/wireless/ath/ath12k/wifi7/hw.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/wireless/ath/ath12k/wifi7/hw.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index b1c17cc197df..00eac70454ea 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -986,7 +986,6 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 	 * set this in the common mac op tx function.
 	 */
 	skb_cb->ar = ar;
-	is_prb_rsp = ieee80211_is_probe_resp(hdr->frame_control);
 
 	if (info_flags & IEEE80211_TX_CTL_HW_80211_ENCAP) {
 		eth = (struct ethhdr *)skb->data;
@@ -997,6 +996,12 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 		if (sta && sta->mlo)
 			skb_cb->flags |= ATH12K_SKB_MLO_STA;
 
+		is_prb_rsp = ieee80211_is_probe_resp(hdr->frame_control);
+
+		/* This is case only for P2P_GO */
+		if (vif->type == NL80211_IFTYPE_AP && vif->p2p)
+			ath12k_mac_add_p2p_noa_ie(ar, vif, skb, is_prb_rsp);
+
 		ret = ath12k_mac_mgmt_tx(ar, skb, is_prb_rsp);
 		if (ret) {
 			ath12k_warn(ar->ab, "failed to queue management frame %d\n",
@@ -1015,10 +1020,6 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 			arsta = rcu_dereference(ahsta->link[link_id]);
 	}
 
-	/* This is case only for P2P_GO */
-	if (vif->type == NL80211_IFTYPE_AP && vif->p2p)
-		ath12k_mac_add_p2p_noa_ie(ar, vif, skb, is_prb_rsp);
-
 	dp_pdev = ath12k_dp_to_pdev_dp(ar->ab->dp, ar->pdev_idx);
 	if (!dp_pdev) {
 		ieee80211_free_txskb(hw, skb);

---
base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
change-id: 20261230-kbug-l1972-d5ca5eaae977

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


