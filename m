Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798362877;
	b=q6xZxjchl+Zn9DbCZnzFDfPlDQR0pfUlWjJZhHrVYe5QrVy2Pd/yG8Vd0vtzOmz9WQTB
	 AZrsJ1xIvMyJ0TUv3man9Mqn0mw+m4Tgl4s5YgVnTsdwL52ToIxUJQM/3CFwpDE6PK9o/
	 u0ivYVZ4CCYy1uM+waG3zreHyJeg7CoNzAzgbnxe7yxUowb7k/KUmiyS523NY8YKu+i5u
	 XZz9aWDtVvOc6IARqTos1CDMkhcgxLeAA2f0aNOJ7w0X1M+t+SH4Zd27WwwZhc31fTMxy
	 /deEo0paUkhICFwcTnE4An/JqaFNMROudueOOdqPs4w26QcOXzOLWvlmemzyz5Seu0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798362877;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eZuiBMnyIJDTKHKzJOxPcZolVR/mdipdo0iuSzcpybk=;
	b=2MMLOrHrBqVKoaaNbTEu4g5xCV35wzrvVgHhqMPforpEJTqh8xsgtsL8vSapYj/00P5C
	 voAPKOKBzhmECnAjhB3aVxG63cex87yDZJundv2VyGWafSBl1x9yU9UStKt+wgPzJYLmw
	 QJTaV4oiNZvjXW87Jl7GbojjcxsHJEcflmorRnPYFlB1G6QVd++qeabdos6KH1pcsewfk
	 7F8OWd+Y7l+RGV3NDyBY7fkGhwY2NUn11YkFroeXu9waXmn9V/htkdoashLrBtS3UTLsK
	 Zv0OWMgkSvW3RFYNldlNaRZmTc3qucljxlnyYltDA/7ACjvz3y2GKW3sT5c/z9ZqyAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CytgZMD5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9C4606A323
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 09:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CytgZMD5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798362877;
	b=U1DGS58wsaoXzxKK38HacOZ2/Xb0yo8tbWCqOir4uJZd6UCoNcLA5VMkJjJ9wjftjyq9
	 S+YLf+qofjyOPdDhgy5z7a4T1JgmEHbp+GSNqNjMC9FflUIyTQ4w7/kjWjrLc5/MnbRJV
	 5CndNu6amjANEb6Ib8peomzUPWDcJdPq1GSdjI9lU51RVYGByWO3J9EJBjZQ4ZaU4+zPY
	 BD5oeaYOhxzg7T7MsfplwqUMtRBaKgDU/GQyi4xgNyYQXPq5Z2LQ27Rc0ZHnGOIPmcIGr
	 qoMChq65J0mo88tqNkg/Vnf10Zbr/BDJo1t8lIQ3tTwvwm3KzZl7HdJsNyiTOPXXU1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798362877;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eZuiBMnyIJDTKHKzJOxPcZolVR/mdipdo0iuSzcpybk=;
	b=bCkH0hz7/G3X040dB48EcDoBpQLzovqWgDfnHlLXKuY0Cq9pvMPzoQ6WAUuf2T38G0Wz
	 fs7VDyT68vYT8uQM7sbpqbYaV1zgoH+V3/aMQKWyqe6dkB1pfPuauMmMyYRHLscM2pRTQ
	 bEHgPM0rvE5zUNH4w0xoPfVQaTDMY1CDfZ22lt//jGwMduY4xfdZMf46hWTZjXFqrDXaH
	 LH8CkLt6W2KqhTcYN7TuLhBD4+9e0724NHqC2mOn1WTSbmSc2bgUka33KP7qj74vIXBUH
	 PhasfHUBpsIkv8WzTDxDGQoA4jOLuRjhOgym08L7xhIHkcHHNplRTqeY+YL6+lwyXdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 54B791F000DC;
	Sun, 27 Dec 2026 09:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798362877;
	bh=eZuiBMnyIJDTKHKzJOxPcZolVR/mdipdo0iuSzcpybk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CytgZMD5L+G8nNO5Hz6aUl0tpxYPwYi0GsEsuOOG93GOgV40Zw32Jj5o76vnxutlu
	 5zue/0dCUlZkSOmrSIy7tKFaMZF8+pojFhrBgK609nxir9eDSGRRdXs9vY9isOh3zl
	 WVdpqxL1MS0uF5QrgzL3FkbgTuCNTDIUPd1ebcsAgtobwyC2vlIcJnf4EAtr8r5U3K
	 R0OxFMaDy4Kt5ogBajAbLy+2vJqSt76TadAvdkpLqTi5OJ5viBvR2LWAziV3zw4lDN
	 SS/KtwsuQEYKnUTuW07NZxcPkYfqhVfFcb0q6q5kCxiGfWP/67ZqLEY13nMpopZsH/
	 53osO+sMcnt7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D60DC5801E;
	Sun, 27 Dec 2026 09:14:35 +0000 (UTC)
From: Sanju Sabu via B4 Relay <devnull+sanjusabu.proton.me@kernel.org>
Date: Sun, 27 Dec 2026 14:41:18 +0530
Subject: [PATCH 2/2] wifi: rtlwifi: btcoex: merge identical cur_ps_tdma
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
Message-Id: <20261227-rtlwifi-cleanup-2-v1-2-29a4763e4ecd@proton.me>
References: <20261227-rtlwifi-cleanup-2-v1-0-29a4763e4ecd@proton.me>
In-Reply-To: <20261227-rtlwifi-cleanup-2-v1-0-29a4763e4ecd@proton.me>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Sanju Sabu <sanjusabu@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798362874; l=1540;
 i=sanjusabu@proton.me; s=20261227; h=from:subject:message-id;
 bh=J1HR7cSZy1+7GuIqqe7WUwkWmpI53v1UtCVxeIcbC14=;
 b=3hGUZ0LkLETl2YnL1yeEs66LkO9HVOoXxW7eBheIZtzFDM3cZSXdMy16vMw2TWqDGnfqgZgLF
 oPIkX/ps4ThADO3yoqDl9nEfZabPbFQPVzjA3YaRfaxTy0zFrB41pkx
X-Developer-Key: i=sanjusabu@proton.me; a=ed25519;
 pk=lR2xornkxiR2/9RtB4kNKtBavW2pFguT+kNRkWjADec=
X-Endpoint-Received: by B4 Relay for sanjusabu@proton.me/20261227 with
 auth_id=2006
X-Original-From: Sanju Sabu <sanjusabu@proton.me>
Reply-To: sanjusabu@proton.me
Content-Transfer-Encoding: 7bit

From: Sanju Sabu <sanjusabu@proton.me>

In btc8821a2ant_tdma_duration_adjust(), the branches for
cur_ps_tdma values 12, 11 and 10 have identical bodies.
Combine them into a single condition.

No functional change intended. Not tested on hardware.

Signed-off-by: Sanju Sabu <sanjusabu@proton.me>
---
 .../wireless/realtek/rtlwifi/btcoexist/halbtc8821a2ant.c | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8821a2ant.c b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8821a2ant.c
index e9045551e..5e3d866d2 100644
--- a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8821a2ant.c
+++ b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8821a2ant.c
@@ -2541,19 +2541,9 @@ static void btc8821a2ant_tdma_duration_adjust(struct btc_coexist *btcoexist,
 							true, 3);
 						coex_dm->ps_tdma_du_adj_type =
 							3;
-					} else if (coex_dm->cur_ps_tdma == 12) {
-						btc8821a2ant_ps_tdma(
-							btcoexist, NORMAL_EXEC,
-							true, 11);
-						coex_dm->ps_tdma_du_adj_type =
-							11;
-					} else if (coex_dm->cur_ps_tdma == 11) {
-						btc8821a2ant_ps_tdma(
-							btcoexist, NORMAL_EXEC,
-							true, 11);
-						coex_dm->ps_tdma_du_adj_type =
-							11;
-					} else if (coex_dm->cur_ps_tdma == 10) {
+					} else if (coex_dm->cur_ps_tdma == 12 ||
+						   coex_dm->cur_ps_tdma == 11 ||
+						   coex_dm->cur_ps_tdma == 10) {
 						btc8821a2ant_ps_tdma(
 							btcoexist, NORMAL_EXEC,
 							true, 11);

-- 
2.98.0


