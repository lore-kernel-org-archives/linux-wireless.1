Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635527;
	b=L9VvoivHGQJHmr7GdbXp6F7T5xN2s+SMI0OmeEsAuu5W/vpj2q594ehwtqhCCpGidmbU
	 0Gp4bFNFCMYYDG8vf+RTnrMgJHcDnvGcUXrGcVQCFo+iGMr/axWlqIaE/VzydMKFh1WbX
	 +b0kMnQLMZilOAr7i8fcd+IN7g3p43ozvOk40/akbriVeVyPPrHoYITKj+wgAigcs63jh
	 tQCtWwOetoPPoCP5tlSuvaFWnkj+CSrC7eM+O2oDCbAR7MrP59EHusHPKHHHNWyx0NLFd
	 lurNNBJ52gRJH/zmTkXXG7jjhWWmJJbM23SvVok7itHoItIneNuTQj+rikhoPzsgzQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bVfVMEaqJTiK9mZfi7NSFE8hRyq8nGX8qlF58NM+dvE=;
	b=qRj4oWSCS1VMj4vtJvEkYF6/l2DquPadZKnGomjG0/YruqFWUeXc/2nyekXqhhsnf8Tf
	 N5N0UoqbaeBBuI6ibSoYATOdEmfTV+rO1wMGBQT7F6KTGDwxB9yu0gUkebo4qLN0nY2dq
	 TGvK2LxUPRxSg37lRjVPfbWy7zKZukGCWt5jLLdFMqa9ixg1Gu2SMhYqY+Fqss69WFhyd
	 wTsUXjPBlDjlg44Tbz6R9+2z728k6cyzb1gbRpkfoC8HuCrtAHwFkysttMZim1Xunw4j/
	 ksqMA+RFoIBn7Mc4lTM18SZ5WwFIneB5OTHehRKiGbocwtvrgOwGGZCrbiptzFnXbRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nls41eKK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E355B606A33B
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 09:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nls41eKK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635526;
	b=zlHl+4H8xTNmZoIxVsUQM+K31JqrClIlbjne5qmDoCwIq0RIBxVs84Y8mclnvb8rYRVx
	 dOJrYQlALJHVPXxfyry7+WXtvhZ3iTkdI1X/5tKo4B69CALsLyMZxcapQwE0CdSLAdtze
	 GZKPkl7BdUJ/EmzuYbMliS1SB4rxeaD0bkFjg9OfAA0PdWAVv3ReggznuqkvHWAQtFQ3z
	 pWuddytPQbu9rmPHzD02AoR+HJAQzqsLTCM73RTUSbaYZ9o/vyCMWfpoq6A9n4gbrY935
	 Z0sVj3lO0P0JoJrAE54bCUxkO4NFVwigV9DbAZVutqcRiETB8JYTQ2PKkiqdIeLiTyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635526;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bVfVMEaqJTiK9mZfi7NSFE8hRyq8nGX8qlF58NM+dvE=;
	b=gic38IWxegVFXuZuRI+7XzsvXi3Yu57qc1bz5Nfv4utrFzR8Hfc2QIv90aIQnTRNGMF+
	 pVNS8faNti0QQwJ5hf5meM99ITTCkOJwzdhlDMA/r8WTTu7ccTbCgHwuLSRQB8Gi3z+fN
	 0LmHTNUae7wk1TgQABvh526+QdiDGTToHZi7Tm1uekOENm2dvfPnNio+XJ/T+fw0m9YKi
	 nE0Co6Ixc92WhNSZocrhqcGsqqi4JL14226fzZurfD42SBl/UT1XTPhL4TP29FCSulVTR
	 gO0b0+YpF+ujqrwTkc36pgeSwBRvy4hmlmvf68YRv/lJ3TBRVPHo+ntd91ENZcCjTxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2BD3C1F00A17;
	Mon,  7 Dec 2026 09:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635526;
	bh=bVfVMEaqJTiK9mZfi7NSFE8hRyq8nGX8qlF58NM+dvE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nls41eKK6DDSZayf3d+4dxhOJoDVdy4pMbgqKi+oXfMKcapDJsQ9SYrwYGN0epWKP
	 2bLVUIWuoNrm1leMZgUaxfaBlPIjdRrprF6p7aZFdPZac1KrA9q2l36RGXS7gHvGOB
	 ODypxdhjjzOejURvUamzwhQSdapCf+V8k7fMTukQSBw8pjWwCyJqO8qGKG9bwlxQ0b
	 ikI9KmXzZDYuNSNeHBmDvGfMXQL6xcpjf/XFBV3ATq1OfCtPExHZ+rrqdEZyfIHtQV
	 zWkgGqBRdtlxL5+2X8k1OeIQBo66+Zr+foTmaPM/4rVoDBUaDDzhMQd7SBpWZsepZg
	 WxewYD2SuWVOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB6C450C00;
	Mon,  7 Dec 2026 09:25:25 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 17:25:26 +0800
Subject: [PATCH wireless 2/4] wifi: nxpwifi: handle command responses
 shorter than the fixed part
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
Message-Id: <20261207-nxpwifi-fw-lengths-v1-2-9204d8bafbe5@gmail.com>
References: <20261207-nxpwifi-fw-lengths-v1-0-9204d8bafbe5@gmail.com>
In-Reply-To: <20261207-nxpwifi-fw-lengths-v1-0-9204d8bafbe5@gmail.com>
To: Jeff Chen <jeff.chen_1@nxp.com>
Cc: linux-wireless@vger.kernel.org, 
 Francesco Dolcini <francesco@dolcini.it>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635524; l=3098;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=ShjiDCmjcHcilXYjvp0RPygMxLzQDkWyuuBx/C6wYgg=;
 b=rRODMaAwrdvV5Kht3z3uW/kFfCBZJw5Fjeg3HR1kJM5dULtE22YCFYyZHBNtKxFv0PRtWuJJy
 rkxOUU4/GEbAzuEKtHTzd3dys09tBVNFdyNGUHJZgi/yeNSJMFgD4Lk
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

nxpwifi_ret_802_11_scan_ext(), nxpwifi_ret_sta_tx_rate_cfg() and
nxpwifi_ret_sta_chan_region_cfg() subtract the fixed part from
resp->size in a u16. A shorter response wraps the TLV budget to about
64 KB. The walk then reads past a command buffer of at most 4 KB. The
size check in nxpwifi_process_cmdresp() does not catch this.

Reject such a response in the rate and region handlers, as
nxpwifi_ret_11ax_cfg() does. In the scan handler, skip the walk so the
scan still completes.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/nxp/nxpwifi/scan.c    | 7 +++++--
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c | 6 ++++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/scan.c b/drivers/net/wireless/nxp/nxpwifi/scan.c
index 877cb0c64beb..d68fe4c5a32f 100644
--- a/drivers/net/wireless/nxp/nxpwifi/scan.c
+++ b/drivers/net/wireless/nxp/nxpwifi/scan.c
@@ -2376,7 +2376,7 @@ int nxpwifi_ret_802_11_scan_ext(struct nxpwifi_private *priv,
 	struct host_cmd_ds_802_11_scan_ext *ext_scan_resp;
 	struct nxpwifi_ie_types_header *tlv;
 	struct nxpwifi_ietypes_chanstats *tlv_stat;
-	u16 buf_left, type, len;
+	u16 resp_size, buf_left, type, len;
 
 	struct host_cmd_ds_command *cmd_ptr;
 	struct cmd_ctrl_node *cmd_node;
@@ -2387,7 +2387,10 @@ int nxpwifi_ret_802_11_scan_ext(struct nxpwifi_private *priv,
 	ext_scan_resp = &resp->params.ext_scan;
 
 	tlv = (void *)ext_scan_resp->tlv_buffer;
-	buf_left = le16_to_cpu(resp->size) - (sizeof(*ext_scan_resp) + S_DS_GEN);
+	resp_size = le16_to_cpu(resp->size);
+	buf_left = 0;
+	if (resp_size > sizeof(*ext_scan_resp) + S_DS_GEN)
+		buf_left = resp_size - (sizeof(*ext_scan_resp) + S_DS_GEN);
 
 	while (buf_left >= sizeof(struct nxpwifi_ie_types_header)) {
 		type = le16_to_cpu(tlv->type);
diff --git a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
index 09f9e3b2570d..051f7c599892 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
@@ -2019,6 +2019,9 @@ nxpwifi_ret_sta_tx_rate_cfg(struct nxpwifi_private *priv,
 	u16 tlv, tlv_buf_len, tlv_buf_left;
 	u8 *tlv_buf;
 
+	if (le16_to_cpu(resp->size) < S_DS_GEN + sizeof(*rate_cfg))
+		return -EINVAL;
+
 	tlv_buf = ((u8 *)rate_cfg) + sizeof(struct host_cmd_ds_tx_rate_cfg);
 	tlv_buf_left = le16_to_cpu(resp->size) - S_DS_GEN - sizeof(*rate_cfg);
 
@@ -2928,6 +2931,9 @@ nxpwifi_ret_sta_chan_region_cfg(struct nxpwifi_private *priv,
 	if (action != HOST_ACT_GEN_GET)
 		return 0;
 
+	if (le16_to_cpu(resp->size) < S_DS_GEN + sizeof(*reg))
+		return -EINVAL;
+
 	tlv_buf = (u8 *)reg + sizeof(*reg);
 	tlv_buf_left = le16_to_cpu(resp->size) - S_DS_GEN - sizeof(*reg);
 

-- 
2.34.1


