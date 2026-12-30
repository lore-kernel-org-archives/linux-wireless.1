Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619716;
	b=XQGEhG2Xgtv7c2yfAVIITL1FgZZIjOQubUCPimV+NfJkVwn3C2nkqIrD8kRZNaQ1lTVc
	 2jLONOJ9z7i444uSAoISFhJnrSjIuvjnnKoLw1Ar/hXwgOcM1SOSa67OxJQ8RzvFlncyx
	 iOyRARh8zLnpFUlo71+aKPgQLucJYg54cB2oRt13sbp1cZVBKZo2x1OCkElMkljMwz0CW
	 twOahK33hLS/d30iVuweDT1Se+kXtdz3KtwnTd50z8h8cFsmy1yqbAWP/u4MbXL3uxXxf
	 OucalWz59+cp7GfuUb/aGGF25NMddcL0lD9yYIJbeFahZAvxdIvYXjIa4nNp0S7iGOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619716;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=59MxCz1pJzPuDKMBw4udtUdt9Jz3ctwndFZ9KHtEIB4=;
	b=T3wJI9Ol9DFaiiD4umk9Plf3uIiEctQtTwKJvc/M+Lv+4Nhlv08YPuQ/hqlth8ZQOsNw
	 coIXlaYrHCpoMtaUaAJCm3zealM57Rfk4gkSOs6h5ospH0vQK168m11VtQkamjgN6LHN5
	 er2g341JCnOooeah9B55HNHnLsYEZRHU7oZdkuqJT+HsxYS49fZF43pPKrSUGHJn0ZoXz
	 Mb40Vyl9Fg1Vg6u5aPtUJCbjsHhwg3TlQH5C0jeTQ5mnKTxpoFGFP//HyGv/HLXmlQ3qk
	 IN2UCGRucLRREaa5BwX5ikhvo2Jf8fYXQmqbs0a0Mk8HVfMrFIfDOC4sTGQF9wAs1Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Anr1D3Uu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE648606A686
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 08:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Anr1D3Uu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798619716;
	b=o2qEJZBXQCE2RGTD5rBNh3oPfMAjPHrYfw01qORmj2CZCDRzVpkKMS/EUDCavbgEJEId
	 Xy9zKEywK4MRnW+M+zEWzmstFAlVtfuKmvVLt9OI8TQkZAe/XOOGOaEQF2b3kGtQr8mlQ
	 vBbwjJoJ3HUqKsvuoeiKRY0M1DG8qBsNOYHzSZMgBjK1NMXXsmLsqTb6W3RNKE/dWoGxe
	 r3aawtwzT7bn7p93Ev0nWvBHud0+Uj+9KGPwGe2pseZofLW88YBPEd3zqoqTakDEVPxmw
	 qL85bQAtMFEnCejzxKSSjOs4YpHmxGNshFL/xMr7f1sXy3sW9ozUMzyB+qlnAD2R5Lg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619716;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=59MxCz1pJzPuDKMBw4udtUdt9Jz3ctwndFZ9KHtEIB4=;
	b=JersUG7Wl6JydWJWo+45AvSyJnbk9Zjzq6SoIbGwJqXh80OZU9KRjtACl35slyKr8YOA
	 7ya4bqDzmU6RpEB3+wkp1ZbNDKC7yMz8LCcR52BE3bDn01p0uZgkPyy4ixkWQpEHvl68F
	 4Afc8TWVSIieSbQjRzti0nRNUJmMs1jwfs8TIoM4yIkONMxDJmnQf6lrrGWVSTh5nV4ze
	 kQX7Hqr1amdIfXfWSVu93nvfMbJaa/U8+ZnSj+h+y2VpezaptbwP4v4VD3r7ZkIuLQqjU
	 V+1vPZsmMbzGQh0ZDZIDCccl51cFDYrwhFd/8jR6K+cNH8Q4VxvwCsCvX/yko6uqR2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24B481F000DA;
	Wed, 30 Dec 2026 08:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619716;
	bh=59MxCz1pJzPuDKMBw4udtUdt9Jz3ctwndFZ9KHtEIB4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Anr1D3UuSQ7E3gxMUOzXUbmKc8qB5fhVoJKLR7jU5eljhwkTnstd0udV/bhHxq5s7
	 R2KJgIwbY4/UE5smxs6z4sN/+LYJ2Uc3x5bckyKejmaJdi3WPfMATCg0KWJF4SLNtb
	 Ks9NsGcdwpzca4ISg78riz6qTzBuF2mzolItHqeswr1mUkBEh/NQi2ezU+pcevRmFz
	 iAgmn7pYduhDSYdJGRlq5w9yuvuPK23cH9Y58Ghi29bbblszBVzVj5EakkI1EVsUBu
	 8Uicd4h8DnAEJ0bNfC8lfl0SUtNTQzDpLtgRRV8TggUwVdqIQMeOAqBdK1yX7p+cp4
	 lE/y0o/pIkgsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AAF4758A68;
	Wed, 30 Dec 2026 08:35:15 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 16:35:15 +0800
Subject: [PATCH iwlwifi-next 1/2] wifi: iwlwifi: fw: avoid u32 overflow in
 the RXF dump size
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
Message-Id: <20261230-iwlwifi-fw-dump-size-overflow-v1-1-d664d52b117e@gmail.com>
References: <20261230-iwlwifi-fw-dump-size-overflow-v1-0-d664d52b117e@gmail.com>
In-Reply-To: <20261230-iwlwifi-fw-dump-size-overflow-v1-0-d664d52b117e@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619714; l=1312;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=FTS8tsWvnxuVdk36/u+Rs3333q/qd+tBds7N/dWLVe0=;
 b=HODflLUw/2YRalg7Z3YVDvrPr82y4AwkTdSvrCQXNmaI8NBM8YCgRkXXc2BJ99ys8r3sis4n1
 tv+cXJ8ytq/COUp4DzLuqDRkPF+0nQMFEH7aObBu17V/hndbhAPUTRb
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

iwl_dump_ini_rxf_get_size() adds the firmware's RX FIFO size to the
region size in u32. A FIFO size close to 4 GiB wraps the sum. The dump
buffer is then too small, and iwl_dump_ini_rxf_iter() writes past its
end.

Check the sum with check_add_overflow() and skip the region on overflow,
as commit 56fe437aef2d ("wifi: iwlwifi: fw: fix integer overflow in INI
dump size calc") did for three other handlers.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/intel/iwlwifi/fw/dbg.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
index af27df41b66b..3f5143e5510d 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
@@ -1213,7 +1213,8 @@ static u32 iwl_dump_ini_rxf_get_size(struct iwl_fw_runtime *fwrt,
 		return size;
 
 	iwl_ini_get_rxf_data(fwrt, reg_data, &rx_data);
-	size += rx_data.size;
+	if (check_add_overflow(size, rx_data.size, &size))
+		return 0;
 
 	return size;
 }

-- 
2.34.1


