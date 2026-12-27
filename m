Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798362877;
	b=y+Rxr22pG2Qqc8Uv1Ge0XbThyGJhyk26Q8STK0J3LZFFJkE/YsJ7KbgHJXTfKKLpYUdY
	 I+G5Dko0Clq9T41CIFpt+RIN3MWgMgnGC6AtkId51GZunrPY57Uh5H7ZcU73qd9X/I6qk
	 SKr2NyPOpcpFYDdW0wgVufEX4bbwKMtHzVJWnucQJwUha6MaOIQb9NAmrHYFmmK2b5qx+
	 v+3GboSri7+74gkX8E7Pq9NI+VRgPuJghLnIZtp66L6T6n2C62puPnnyBtxjOqj2HRtcG
	 00zKJo4HiRXcICQY8y95MUNnUORC4MNCeRg6Q39wGWnECZw+GDuC3espKzgbCyOI7lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798362877;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=va2z7UDFu2EZJw6EcXgj0S3Kl9KWx9kv4FkUd5sRqmY=;
	b=tFxQt8xOZ9eALYuNMFEaWpMh41lIniXHssx7vgVgVXARRelMGT2NPOEll7FxM0tzP5Y4
	 4cwhBD3nEs13w6SRTWsm1ywwNkfQpNFcfvxuz8rZHn1uxqXdBOIXeKJAitO9K/XfIHh2g
	 d5Jgvd+EynoZ/qFFt7yzKVlvT2IpitN5UZ6e9j1hTSPZNMAVbXPy9rxxFfnRD2s5Gwamj
	 w32AT5quC7xSeJEP1HUBxhCKIxbnITu/wT4fYsxfjUjrkI1zNikDiEI9e3VjhZM9oajYc
	 6318PCUvkE54ariHUzJTwj4AKpAjlfzUaCDvjwt+0AxgqTtv7bj2i+/4JsIxjBuJbcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqsQx5gY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B7D606A320
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 09:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqsQx5gY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798362876;
	b=yt/1K2t2oFixqg9CFlalzHfM6ZXN/xw6IRH1t+oWNKWpZKt05oNDP/MW+8s/5r9G18bu
	 RjRpN6LbLhdclBr/BsiBq5kKBehC0ZV5daLsirf/oEsfuSVt8crUrv2dszbqucLbtsHrm
	 yAsn9byYwkPCKYgmE6m9pRuRkH++1ptPs8oK4DyZAD7h+atiIuaOH9tqNe7Rtp88V7m9r
	 xdpat13T+lBpu0jxjlxR1Wa7zxQWChqa26FrdN64XcAotDenb9BOKuXMSsXZmua2Y8l7a
	 Dz8+1P9zjKk4uxpNXZTqbEnqqAeazDLl/72zVq7ANgOUTdhh67B3x3ZwSMBcULRDJCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798362876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=va2z7UDFu2EZJw6EcXgj0S3Kl9KWx9kv4FkUd5sRqmY=;
	b=tA8HDSdSz5It/8DVtBTADhiVVF0rXVRBptVBJfpUFK7zduj0Zwj4ZIcGZBePj112Tdnk
	 bYIX66kxcK5AnI0Y7IJzigGrhDaXDcVBCxrtYfU6eVvLF3xoENFVaJpLvca6VtvQ7NBMh
	 nwrjLyPib2l12viNGWuJWWfSwslA+QhB2wPWcP/E5rBFgubK4q1xr+kZ4+Bx2b3dRDDVH
	 I/q0hIX5ETGaIonom/G81n9h7ACQAWzQfWOBnnB73w2C9sIPTisbukzbI+2f2NXaqiDnP
	 goziUM/6Mh86r/DgriKC/clkNBoUtVA6L5zjYkJwc1TKjRXJ38ckrfOmZCQ/E+KmDKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 145941F000DB;
	Sun, 27 Dec 2026 09:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798362876;
	bh=va2z7UDFu2EZJw6EcXgj0S3Kl9KWx9kv4FkUd5sRqmY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UqsQx5gY4P5IV0Hi+ElywZDKaqv9qtt+9WYBuJ/saiyQQcMJ/R6xFdrKIe7abjruc
	 DjEeOWmk7Fwh4OyXNw9+xdXHnmUXBDErge2AfjxvpA7hY01Jdnf5YsWeaTyRUOLGls
	 bjakbNb0bWXXEkfz30us8eYAA3G3ZPlHbWhE5Z6BA/Fp9PV76qG5Ube6KAq6v9ZmQz
	 H2ppigjEmM5+/N4a82jn19YSdNKEdLzhGRlF53jheUN549vzkztF8BH0Y7qJcmCDXW
	 vfhWj4c60ttbHRFTdP1tyUAv6oKQPPSr3WtMJD026N/ymXT3XKMxI9JCZmnzt0kGnP
	 Jz9a9k41CeRog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 960F558011;
	Sun, 27 Dec 2026 09:14:35 +0000 (UTC)
From: Sanju Sabu via B4 Relay <devnull+sanjusabu.proton.me@kernel.org>
Date: Sun, 27 Dec 2026 14:41:17 +0530
Subject: [PATCH 1/2] wifi: rtlwifi: btcoex: remove redundant max_interval
 branches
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
Message-Id: <20261227-rtlwifi-cleanup-2-v1-1-29a4763e4ecd@proton.me>
References: <20261227-rtlwifi-cleanup-2-v1-0-29a4763e4ecd@proton.me>
In-Reply-To: <20261227-rtlwifi-cleanup-2-v1-0-29a4763e4ecd@proton.me>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Sanju Sabu <sanjusabu@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798362874; l=2451;
 i=sanjusabu@proton.me; s=20261227; h=from:subject:message-id;
 bh=t7zwPlOoZpZme/2ewCNs9Ziqnj9S2UULbaH/zX/2nkg=;
 b=fFK+cDLiQhrRV6JffkSOTA4PV8EceVHHdgXeW0korf1uaq9Ibfa76xJPrDtTKE2PYGqpH7eaj
 qhrT1px2RTKDo+Z5ecMVQYkR0VxKUE1+zX4z451WfGJnoyA4r1C8meP
X-Developer-Key: i=sanjusabu@proton.me; a=ed25519;
 pk=lR2xornkxiR2/9RtB4kNKtBavW2pFguT+kNRkWjADec=
X-Endpoint-Received: by B4 Relay for sanjusabu@proton.me/20261227 with
 auth_id=2006
X-Original-From: Sanju Sabu <sanjusabu@proton.me>
Reply-To: sanjusabu@proton.me
Content-Transfer-Encoding: 7bit

From: Sanju Sabu <sanjusabu@proton.me>

The max_interval == 3 branches in
btc8723b2ant_tdma_duration_adjust() are redundant.
Remove them.

No functional change intended. Not tested on hardware.

Signed-off-by: Sanju Sabu <sanjusabu@proton.me>
---
 .../realtek/rtlwifi/btcoexist/halbtc8723b2ant.c      | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c
index dac0568f6..44b58e0fc 100644
--- a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c
+++ b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c
@@ -1805,11 +1805,6 @@ static void btc8723b2ant_tdma_duration_adjust(struct btc_coexist *btcoexist,
 							     NORMAL_EXEC,
 							     true, 14);
 					coex_dm->ps_tdma_du_adj_type = 14;
-				} else if (max_interval == 3) {
-					btc8723b2ant_ps_tdma(btcoexist,
-							     NORMAL_EXEC,
-							     true, 15);
-					coex_dm->ps_tdma_du_adj_type = 15;
 				} else {
 					btc8723b2ant_ps_tdma(btcoexist,
 							     NORMAL_EXEC,
@@ -1827,11 +1822,6 @@ static void btc8723b2ant_tdma_duration_adjust(struct btc_coexist *btcoexist,
 							     NORMAL_EXEC,
 							     true, 10);
 					coex_dm->ps_tdma_du_adj_type = 10;
-				} else if (max_interval == 3) {
-					btc8723b2ant_ps_tdma(btcoexist,
-							     NORMAL_EXEC,
-						     true, 11);
-					coex_dm->ps_tdma_du_adj_type = 11;
 				} else {
 					btc8723b2ant_ps_tdma(btcoexist,
 							     NORMAL_EXEC,
@@ -1851,11 +1841,6 @@ static void btc8723b2ant_tdma_duration_adjust(struct btc_coexist *btcoexist,
 							     NORMAL_EXEC,
 							     true, 6);
 					coex_dm->ps_tdma_du_adj_type = 6;
-				} else if (max_interval == 3) {
-					btc8723b2ant_ps_tdma(btcoexist,
-							     NORMAL_EXEC,
-							     true, 7);
-					coex_dm->ps_tdma_du_adj_type = 7;
 				} else {
 					btc8723b2ant_ps_tdma(btcoexist,
 							     NORMAL_EXEC,
@@ -1873,11 +1858,6 @@ static void btc8723b2ant_tdma_duration_adjust(struct btc_coexist *btcoexist,
 							     NORMAL_EXEC,
 							     true, 2);
 					coex_dm->ps_tdma_du_adj_type = 2;
-				} else if (max_interval == 3) {
-					btc8723b2ant_ps_tdma(btcoexist,
-							     NORMAL_EXEC,
-							     true, 3);
-					coex_dm->ps_tdma_du_adj_type = 3;
 				} else {
 					btc8723b2ant_ps_tdma(btcoexist,
 							     NORMAL_EXEC,

-- 
2.98.0


