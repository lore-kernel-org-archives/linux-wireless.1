Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230664;
	b=AB5qfdpXNLZqVoe63vqGPLGXIG15eWzhBb7gKAGJDgTDdxWNOM8gEHnLHuLInRwAW3K/
	 iblP7RxyEND6Mg/OfKH2cGNAtx0a6rLb+l91YxNyKCe6KcqkTfAXphuNS89M1xxmT4WA7
	 1ag+HxMjJ9YmIsTvBtLLa5z8aPDj95Ib2SsjzdySHivr1B8/K4cRU7NLlNKBHC/4u/GG2
	 T+0QwDMfKjYAWETMN+13lCfHhQIZcuyd91KNwAUfX/1UvnREohn3/xp0sTLZfIlB0iQ4r
	 uulj+jAj6bCVrxkWSHVf7wF4QDIMbmu6Vyzr0nwJDCPHfRX4RGZG4pu8WCt1tU77Vew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230664;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GM5PAG+PM8pcXLm+Q8mAB1ieTbk4T1y78L2IRM9IjNU=;
	b=q0gqlfLtbTkMh8g8Mzn1a07+GpzuD5OMRB2DKhgpw1noOmFJSS6XSPLvoP81Luj9eav6
	 f0JQoS2fduasWFWKszu1dFVcQIASbZrr3jsfiLO60UEnYiQcmEV7hMEcXsk4A7ciVISeB
	 OtkdjTL+v6agLlrTrt9wfNJydZ03birF3Akqm7px7CKzd1DaG9u2e9ty3cQLEPaP+5Di0
	 00/LOcsJgb7ZgwgX8ndkDA00UADCIyNEVEknPjLnMPIKvAXUi8/utW84p6JgCzr0wS7Oc
	 LjsQB8uwqc3VPFcfYoYe5U0iVprI+Q6EUZ54LQeDMBBgqQQR7oqUYRhyCCXkq3Maz8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5MONIdq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E284606A684
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5MONIdq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230664;
	b=rpcR3eEVFb8/nz5COXyRD5dO1X/XX5pield4Mxd/5bQtsRSTmkt10anRKNobdGiEhkrT
	 y1+qsYKABoQjL5gXZJofye8v/a3MV9o2ElgvJWwYNEeKalyV31upFEIbJXxvcPa5v26gW
	 eUnlS/koC8nt3seHCJ+ogaXyaE3lBzFK5jB5irqY9JeFOHXAUHfIo361LGkWKXfn0wCJU
	 ++ZKOWCKNqpHNq/9mFLROpZhFd9wMSHJie9njM5nc9T0+2St3ySWu5whJpfGvGjFq5E58
	 3cyZFjwwp/T5oc7nUV7u2ME+EntTt9WtCKSbWSVLwFOAFCGsad/sTtnW3BT4EOsOdIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230664;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GM5PAG+PM8pcXLm+Q8mAB1ieTbk4T1y78L2IRM9IjNU=;
	b=lYSQUcmyrkiGHNraPVpB6HWjZTu4oy95MWECFCOZRNuOvTAc4n8UqcNn0PlW8wyZjsFX
	 EpxRtbqIPeVcNygbWnXIpt1EDfuP/Wvt638ivVGAv7wUCieuKxC9X+M+/MUZF4NKqppwu
	 sFDgBZ489Gso8peXBPp96aUoXtUcSpgsGVvagrO9GECFHyCCFh3YuUj0wvz1ygLRfQK9/
	 6ZBf+yRxBgaJjuFqS5haoRCUmTLMZjXKIUCQmFw+CYmND61Y7a15FC7OdZvFf7vsm4H7P
	 wTsB8isFxH6cK312+KCH5C5+FtEl8dBw8J3wN6lF2CMby0vMPHan5i2BVQUcsq8Qbsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4D5F1F01566;
	Mon, 14 Dec 2026 06:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230664;
	bh=GM5PAG+PM8pcXLm+Q8mAB1ieTbk4T1y78L2IRM9IjNU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z5MONIdqCRiPaN8NE99KA5CcIcABng7WaXa4oYWLMeBYp6xUL1eOgk0x7l3znzSxv
	 /QVJv8aAMOn8iALDHO9gWnHO/rIWPwjmBe9noVO0ZsmIVtehgf2l9nDverW0ovm7hg
	 5NBn2Tw0QvNhdcJ1WSlBuioDUvmwsGDUN9Un+9+bBC2U1CDSl2CEPWV/fecO4HbTpS
	 E0uEffz1vlLYKNBG4rLSKesMYHZfdvLLfXFNY1QvDyD8CJx1LRWEfI4BU0Zwj3vGC4
	 //Ak5Z780MFiPbkVqqcI2aBojnQmVuRyQMsGbX9l6Yk8kwondPWg42+oVZVVj8rh63
	 sF/zEtlmQiwWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B45B53A14;
	Mon, 14 Dec 2026 06:44:23 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:25 +0800
Subject: [PATCH iwlwifi-next 4/4] wifi: iwlwifi: dvm: validate REPLY_TX
 response length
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
Message-Id: <20261214-iwlwifi-dvm-fw-checks-v1-4-b84e12bb9750@gmail.com>
References: <20261214-iwlwifi-dvm-fw-checks-v1-0-b84e12bb9750@gmail.com>
In-Reply-To: <20261214-iwlwifi-dvm-fw-checks-v1-0-b84e12bb9750@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230661; l=2107;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=+49vqG4vcREVdjO3/3Gdk7io4d1546ZcJvtqdFNX03A=;
 b=A0LnhfEgi9xm/m9l0L5YgilXr+g6lx/3gTFdhR9p5X1q2Pii9RvCDbtbfqdQvUxfa8w18vYbs
 1qOX8cRt99oCOD+IngKS+EuH4b3vZ8xNqHxDq0onVaXKHomfAWv98Ox
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

iwlagn_rx_reply_tx() reads frame_count status entries and the SSN word
after them. A short response with a large frame_count makes it read
about 1 KB past the response, which can be past the end of the receive
buffer.

Add the length check that iwl_mvm_rx_tx_cmd() has.

Found with a CodeQL-based static analysis tool.
Reproduced in a userspace harness under AddressSanitizer. Not tested
on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/intel/iwlwifi/dvm/tx.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/tx.c b/drivers/net/wireless/intel/iwlwifi/dvm/tx.c
index 177783cdc7e1..9894a1e84e97 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/tx.c
@@ -1116,9 +1116,10 @@ void iwlagn_rx_reply_tx(struct iwl_priv *priv, struct iwl_rx_cmd_buffer *rxb)
 	int txq_id = SEQ_TO_QUEUE(sequence);
 	int cmd_index __maybe_unused = SEQ_TO_INDEX(sequence);
 	struct iwlagn_tx_resp *tx_resp = (void *)pkt->data;
+	u32 len = iwl_rx_packet_payload_len(pkt);
 	struct ieee80211_hdr *hdr;
-	u32 status = le16_to_cpu(tx_resp->status.status);
-	u16 ssn = iwlagn_get_scd_ssn(tx_resp);
+	u32 status;
+	u16 ssn;
 	int tid;
 	int sta_id;
 	int freed;
@@ -1128,6 +1129,17 @@ void iwlagn_rx_reply_tx(struct iwl_priv *priv, struct iwl_rx_cmd_buffer *rxb)
 	struct iwl_rxon_context *ctx;
 	bool is_agg = (txq_id >= IWLAGN_FIRST_AMPDU_QUEUE);
 
+	/* the SCD SSN word follows the frame_count status entries */
+	if (len < sizeof(*tx_resp) ||
+	    len < offsetof(struct iwlagn_tx_resp, status) +
+		  (tx_resp->frame_count + 1) * sizeof(__le32)) {
+		IWL_ERR(priv, "Invalid REPLY_TX size %u\n", len);
+		return;
+	}
+
+	status = le16_to_cpu(tx_resp->status.status);
+	ssn = iwlagn_get_scd_ssn(tx_resp);
+
 	tid = (tx_resp->ra_tid & IWLAGN_TX_RES_TID_MSK) >>
 		IWLAGN_TX_RES_TID_POS;
 	sta_id = (tx_resp->ra_tid & IWLAGN_TX_RES_RA_MSK) >>

-- 
2.34.1


