Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619718;
	b=Qg6F4wMfyGyBy5GWMQJp8KjOE8MugDNStyckEXnJjhsyAv/ptYjYbXIVpLA9ZGmndoSw
	 lF8jhz9C/1dWz9nHMTGSpaOVWw5hRukpxAUgseAbmqzj5PUWt5Bgjln/my1mWAFASJY2R
	 TNZaeApujexZ1Z0CWow26jOVhAlr98mx8728oSR8/Q8JEd+1sxp2jUKgcc/bOHUatjSKB
	 iXLx7W3VT0DBYr8xGib5s4bPbiA6DK3FRDLDT4WnSeiRFfRNKlyynofudmZP/k04dp0VW
	 9l2SKJZ3XoBpy/xEZfoTJdqvJgEA62Bgv/MsIsJGQbAT6i22ZcsvcZRLJ5ZFF2LGxng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619718;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BAFDNuxdRfdTpBJV7haOQi9+4mPJ5Sg2tOecp6zJDH8=;
	b=X8GIYxc4r9HscY1OMlx8bkApwk+lYCVDJWpIMldfOMDQgq+30UN385gu8VXuxWd+XrUo
	 xgaaiqheqhbr/xxKMCgrox0xwhI6weCzV597bMALA+f6JBYSu5cTNh60ULhiPReSx9hel
	 BNaeV3f19nEDw+YksuN0rqbENYeX5mFrKXMbnoO8xo5zsLZKXQNFDthPfuWSNIyYnomrQ
	 vkutlRkpzaTqYCfkzztZ1FIauhqyroFeRONqr/LrAEZ/sbijaiKoxq2io4w2WSsEA+5LW
	 +LX0REc/p2RYGUJSKJbz4TK9YNDEZRqvmSIRB0seSb5jJunlRAG3Bx6rFYAQVIO9QTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZvQUV0p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484AD606A686
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 08:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZvQUV0p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798619717;
	b=ZUOZYsoOYpCY4m+Nti7dI9VEuECrMkNN7+Vqirw8+uu7lC3nN6ee5rRXmZ2b5l1NgaPL
	 mGwxvNfKIKouu0jhf1V31GqEcMDhvEvznhonJO77ZYHQ7SKcpPH2J1jEpX/oIJzusvzmL
	 l9DuMAW+tY5EyEAgkrNbE9S1L8Tm84Gq3EwQtb/EnbGmheBkxHb+lWZ+MKleZ4b//unUV
	 2h0LIoBCbgTcbFYR7vqpCQFnUTqAMXSESgDwiHHbt24wPAr+ybnXCMiJSahAZHLPt/hn9
	 hbl9XunFP6a65/IvU5VaJcYKX1RyMMNfU3LQwV+eX2oaZDWgWMZUXKY0FB7R/0O4vGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619717;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BAFDNuxdRfdTpBJV7haOQi9+4mPJ5Sg2tOecp6zJDH8=;
	b=y7NanMn48NZFnFMmc1mFrpyP1TgXsN//AUc1ZyWt5dFPb5gjXvoyo74aC8eN60Ges1XW
	 VY0WcBSNk/F5OR639J2fGpFmp988LRuMy6X8GhCw8BZFfT4svoxzLRaum/PqIUDrTxdjA
	 9U24Wo9erlkK6onzXnnlQAnfBSOvZ4rs+AzfyoHRLVSOKyCSR2pol3Pk7i+XfJ4DAuqMl
	 2oQT471C9pQBEh0H9W07DYi8Z0A10XJNo3f+uxXVSQcm0GNbgF6NoR03vLPqZm2APmo+D
	 Ui2LF+o4VVSMg5ecS9bECg+BGKOnXre9haYyIgHi2a4Feutt6RI9eSg+8GHc3kfOMCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F9891F000E4;
	Wed, 30 Dec 2026 08:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619717;
	bh=BAFDNuxdRfdTpBJV7haOQi9+4mPJ5Sg2tOecp6zJDH8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JZvQUV0p/nkjgfEKP05yZ/INmkIiQEltS0IrSNqz8+041r7vRstVvPrllqhreLGqI
	 xMt27rNhwHH5EcZwK/VFTVdTiOHJtVrwQZe2wKvpXgv0CFuoPsYK7bF1sKBvX2p2HF
	 rJHLzjOYjxaJbZzRIeRduodV0YJ4wwRwaK3GkE8fSWJCTUBM22GJbvwtrLxvPLjrtd
	 pdEvSsn1Z0mQuwrUFRHBDgczhwnlPtNqKqYGAgaKvvCcOntiaTgw5kiyqO/bDelrHK
	 ljWP4nqZhdMLlUtOBRy927q0Xng/wjirxmi40he6DaEK9EYXPIijMF6oGWvyIWS2ox
	 f8mfG+cy1jb2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E586158A69;
	Wed, 30 Dec 2026 08:35:15 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 16:35:16 +0800
Subject: [PATCH iwlwifi-next 2/2] wifi: iwlwifi: fw: avoid u32 overflow in
 the TXF dump size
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
Message-Id: <20261230-iwlwifi-fw-dump-size-overflow-v1-2-d664d52b117e@gmail.com>
References: <20261230-iwlwifi-fw-dump-size-overflow-v1-0-d664d52b117e@gmail.com>
In-Reply-To: <20261230-iwlwifi-fw-dump-size-overflow-v1-0-d664d52b117e@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619714; l=1808;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=8iwaN9F9C2n3covEuHHSJ6ZFQPen0lJS7Ukdqtz+IRU=;
 b=jWSFKI5ZY4vp4lVypHrbSEWZtmfBehAkah+bO/KC7/Mto9etR9pPsHD2HLkuM1jrBvXdDj85E
 kDrWmS8CKZ4DzLuGYY+PDIAG89N/vWNKARtuAAlBFUVTEb18xJ1jTKm
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

iwl_dump_ini_txf_get_size() adds the TX FIFO sizes from the firmware
to the region size in u32. Sizes that add up to 4 GiB or more wrap the
sum. The dump buffer is then too small, and iwl_dump_ini_txf_iter()
writes past its end. A sum that wraps to exactly 0 also restarts the
FIFO iteration, so the loop never ends.

Check each addition with check_add_overflow() and skip the region on
overflow, as for the RXF region.

Noticed during an LLM-assisted review. Reproduced in a userspace
harness under AddressSanitizer. Not tested on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/intel/iwlwifi/fw/dbg.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
index 3f5143e5510d..1b6e63bce548 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
@@ -1188,15 +1188,21 @@ static u32 iwl_dump_ini_txf_get_size(struct iwl_fw_runtime *fwrt,
 		       sizeof(struct iwl_fw_ini_error_dump_register);
 
 	while (iwl_ini_txf_iter(fwrt, reg_data, size)) {
-		size += fifo_hdr;
-		if (!reg->fifos.hdr_only)
-			size += iter->fifo_size;
+		if (check_add_overflow(size, fifo_hdr, &size))
+			return 0;
+		if (!reg->fifos.hdr_only &&
+		    check_add_overflow(size, iter->fifo_size, &size))
+			return 0;
 	}
 
 	if (!size)
 		return 0;
 
-	return size + sizeof(struct iwl_fw_ini_error_dump);
+	if (check_add_overflow(size, (u32)sizeof(struct iwl_fw_ini_error_dump),
+			       &size))
+		return 0;
+
+	return size;
 }
 
 static u32 iwl_dump_ini_rxf_get_size(struct iwl_fw_runtime *fwrt,

-- 
2.34.1


