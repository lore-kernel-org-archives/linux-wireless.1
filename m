Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798647034;
	b=4p/5vTlJpr8+1c7RHvfdHQOXND2dqDM7IGLoBLg+5Fd9zLYzyIet9VMo09rhjpH0T5PY
	 StPJd2kuLTHU/gSzVqRwvJhrf/Qg5oK+/KX/zrT8Wyp5g+jX61OcaYRv45PR1RuaCZfnU
	 SFpKm5o6GpIQUFGYQoo2QaoTfKodtMC+jdD2/Oapb8x61qNT+jLrcf9HegU5Xt/pCwUtc
	 whL+8FF6mKAdy07nhNbFNbmh+QBbdQILvnWSDDB6qzjs/B8vY3+CauG/eHqalhCFV/9xJ
	 NENNCWX/YYj4Xjr7/6eAyplHpr43zHgHIUJjgu56qxZyPx9BDcdhGL87+WCS3t5qi9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647034;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jcrWZVsiT6Mzoteve6xeBwV4WRAa7ZQiZkRPI1WpjiE=;
	b=3ioZymbyWEpwXvZd0SMwYxqghrU7OWY4TZQinS5mUWKfUAZ11XLTA4YiWdKVruQPcxp3
	 vJDcq3UPBmwze8RSFohIJXlq4tuu89daJUp/QnLituBLVwg/bbcnnG7073TnDLpUoyPga
	 dv3iBT0sBdTFAM3xETaXsGlVucvoxILxwPXK7C4E/v4qbDnPhOG2crnq1LHV1NMwScXm0
	 p5dSanrKoSevJI/5lIqWsbPMyHiUWg0DwPej/P3cb8XgQYyJLb7kmAYfWsC7be8sASXwJ
	 QqhpfA6Ya8u+juLMFlMTWompAebAVXs75A7g33VLFCfgtlo83oGetCOhkedF9HsmazA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXja5Kli;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD953606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 16:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXja5Kli
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798647034;
	b=ESyaFPAi8HtWC7GKYmaDu8BHLfPGa+AdP9ocMnXOfF8m+ThZwlaPqoSwXxEty5Wo7OiQ
	 lZdgG5ZMuXxNfFBlp80iDx33SEvCqGpFa3SyAkByUhnpfmVtEiPK90mVNDjTlGj+V43wb
	 lvCyf12EwlQ3OM/EpI3Nu2/uGXey6jkm3ABLwDWYozEOACfhECTHUWJwBerW1gk5Uo+Gs
	 VF+Uc7yWslqk5UtsR72fH4zZNKc6C85kJmO0Hv+tURG5mCu9/raV+ctc9ivF0Wt4AKeOx
	 criKUbYBA0ALHj6nT5eVEkzioPx6agSUDtEdp3DnNR1sCdA9g0V8HlCMHcMTeZLzTtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798647034;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jcrWZVsiT6Mzoteve6xeBwV4WRAa7ZQiZkRPI1WpjiE=;
	b=FR2MYuDeCo7X+MmGsoCCDpULxoScVumAdQb5LeaSEujXqhmFlWZjeOVDs91023+WLPcm
	 W9GVyDftdzePao3si4TfC361BA/uLEJ6/GkKO3v+qm35XN5eN6CYXq4WrWBE4Fk+saBdh
	 Ry+e08semwDI+Poij7Nu4XDrof/VfaXc8W/BBFWaSZsciymZbQfZ8+cR+mvkrrkF15ebA
	 VFO26ONKfaeuAAdn6AquyHdYnFstL/hMqI9JE3UIAETGf2p44TpsPLaTFJEycLvX2E7WU
	 xg53IKWWj0RqO3+8ISl+jUbxjp1A8STzK5aWdTBle7jdreLXcBLU8Gcazfs2Sqx9Dmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F0DC41F000D9;
	Wed, 30 Dec 2026 16:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647034;
	bh=jcrWZVsiT6Mzoteve6xeBwV4WRAa7ZQiZkRPI1WpjiE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SXja5Kli0tlPWH82S4GQ1Cs8f0U5BBeNXlSirdAZylZer9zWjJGvbPKMmjAAXTtGe
	 OXUF19p1sifdWpUdhfq35O6pUJcvotWJX9JkO9KeRyHxCFAnRxuEinbJGqgqmH6eIa
	 77K0gR/nSglxBBxiU8BMDg94VmU4TQHLJaoE8QfZJb/w+o6bA2tRBKOBazCt9vQzCC
	 Vt9BmExTM8rjU5XmNAwJCtAYi3uzazpthaOmmYAQzeoMpREmbBYQJXmgYoer0XnmFa
	 zn+A0Dr5kDWkjA6SaUWldijrRDuDeQK9XnLjITm+KkHOik/FehYRh6LaFnXQ+R/JTE
	 O04dt+oytUJbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7DEC758BBF;
	Wed, 30 Dec 2026 16:10:33 +0000 (UTC)
From: Sanju Sabu via B4 Relay <devnull+sanjusabu.proton.me@kernel.org>
Date: Wed, 30 Dec 2026 21:40:31 +0530
Subject: [PATCH rtw-next] wifi: rtlwifi: btcoex: merge identical coex table
 cases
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
Message-Id: <20261230-fix-coex-table-cases-v1-1-26005fe8e2c5@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBBFf6XM2oE2Plr8Felimlx1RFLJRA2U/
 rtRl4d7z1nIkBRGx2ahhJeazrFCt2nIXyVewBoqk2vdoXPbls9a2M8onGW6g70YjId+6IOXvds
 Foao+Eurvlz1Rym+OKJnG/2LP6Qafv1Va1w8gs6m9ggAAAA==
X-Change-ID: 20261230-fix-coex-table-cases-8787dca524da
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Sanju Sabu <sanjusabu@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798647032; l=1698;
 i=sanjusabu@proton.me; s=20261227; h=from:subject:message-id;
 bh=gaW1vImGvfheul5ZrPpyz5yoV2Wh70BL8BZsljhdZ9Q=;
 b=NaW2WSlX22LivGByyghfKu39IN1tRtmXLPusZIdzf1EwyFods4NH94gAWRcpsGDW/BpAbfJJb
 xCoFQLarnMkAvGRvAqDHAql7S8+p+dykd2EqSwafZADqmfkfDgCqu0q
X-Developer-Key: i=sanjusabu@proton.me; a=ed25519;
 pk=lR2xornkxiR2/9RtB4kNKtBavW2pFguT+kNRkWjADec=
X-Endpoint-Received: by B4 Relay for sanjusabu@proton.me/20261227 with
 auth_id=2006
X-Original-From: Sanju Sabu <sanjusabu@proton.me>
Reply-To: sanjusabu@proton.me
Content-Transfer-Encoding: 7bit

From: Sanju Sabu <sanjusabu@proton.me>

In btc8723b2ant_coex_table_with_type(), cases 7 to 12 use the
same coex table values. Let them share one body.

No functional change intended. Compile tested only.

Signed-off-by: Sanju Sabu <sanjusabu@proton.me>
---
 .../wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c  | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c
index dac0568f6..ab385a109 100644
--- a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c
+++ b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c
@@ -942,25 +942,10 @@ static void btc8723b2ant_coex_table_with_type(struct btc_coexist *btcoexist,
 					0x5a5a5a5a, 0xffffff, 0x3);
 		break;
 	case 7:
-		btc8723b2ant_coex_table(btcoexist, force_exec, 0x55dd55dd,
-					0x5ada5ada, 0xffffff, 0x3);
-		break;
 	case 8:
-		btc8723b2ant_coex_table(btcoexist, force_exec, 0x55dd55dd,
-					0x5ada5ada, 0xffffff, 0x3);
-		break;
 	case 9:
-		btc8723b2ant_coex_table(btcoexist, force_exec, 0x55dd55dd,
-					0x5ada5ada, 0xffffff, 0x3);
-		break;
 	case 10:
-		btc8723b2ant_coex_table(btcoexist, force_exec, 0x55dd55dd,
-					0x5ada5ada, 0xffffff, 0x3);
-		break;
 	case 11:
-		btc8723b2ant_coex_table(btcoexist, force_exec, 0x55dd55dd,
-					0x5ada5ada, 0xffffff, 0x3);
-		break;
 	case 12:
 		btc8723b2ant_coex_table(btcoexist, force_exec, 0x55dd55dd,
 					0x5ada5ada, 0xffffff, 0x3);

---
base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
change-id: 20261230-fix-coex-table-cases-8787dca524da

Best regards,
--  
Sanju Sabu <sanjusabu@proton.me>


