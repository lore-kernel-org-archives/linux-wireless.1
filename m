Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798645086;
	b=i5X04tSivTmEIHS/K+2EvN8Aqemty6oV5iC6ec7GHoNY3yrlADVPPwSp9nov1AY+9dMF
	 Th93BFdY1N5b1KY7J9e8p3BPEHAW6x5f9Z8rjNSlB0Yy7wO7HWhUvK1Dj4HQppS6ODDQ3
	 R2IaM7F/K//l45dkox593wqekiMR1O7OQUxQvo042b/S8y4uR2bXouTIC8L0dd63rxprZ
	 evO6UVVaez1BGfW/YQX7OQBxg36xSYV43z7Jm8Xa7w78Wz06GDy1uD/ZnlbjnvR5zPwpU
	 9swIN+RepGERWlpPQYSEQi/Y3jk7mU6oy9dNw38fVMRzLLuu1uQprgFqoshIUZkIXaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645086;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ixdSxMlKWl2nk5yUJm2UD9e+jVW/OscUS643ZmJCHzM=;
	b=DOqlEiOr6jThZYQfzZqRS52d5AxSQxRoI59iwqUvLMPV3ryDubcptBj7eBMzcyF4TVLH
	 Rr7DGGEMHQPZd1A8DqUdEjLasHIfZ2fs8FL7DQeF4DRsiEU4UZSxJbDHUhQsLt08XRrXS
	 2JBj4pv1turKrsC+EYAk6lihzlrZ9hFj2wzwCzcCvoBG3a+GdLiIgD4X15G8iQwt9Gb9/
	 PpDIP/q9/Q4T/b/sV24jBOtoTf47APYOvbrXEB28qO2uWiyNOEYNfTgHrUAvx7isyiFw5
	 dNPf+i3pzYjBELXNsZYKvk5wuQsbb0y6/qHxc6UR3flbnL2PoyvqhyXYQuzGN/zcrTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EmBT/fIM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE7C606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 15:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmBT/fIM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798645085;
	b=oWJot1GFdPOHUwFaPrFtT+yhbplZtSXTntX4nguy6f4IkJ+1Aonl6kUHLWyOV7n2V21U
	 y8GDdNKMoAtMagNjFkI7yf0BWqNDAKKd2o2bqAO0CosJVdVOsf40XDau8D2QE0XwVjhcu
	 Ixb8SF/TbWq2gHSlLYwSlk9fF7TrBUZPqFanXISAV1Q6mokgmwlHXk1h7URWMBgIPj91s
	 EX7ULaT1EFSafUHcYNb0Xh77AhjMYMoU83+qprvKoWcMEnLL2RE4etsFDP8lbkMgWXusX
	 qoj7Oh++YCKJipus7y8xiB0JqtOxw45DK8GP9N5hjcfbXjulPESImNWd4mJjJv9GvHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798645085;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ixdSxMlKWl2nk5yUJm2UD9e+jVW/OscUS643ZmJCHzM=;
	b=LwEb8C2v3KXUSGMdxeOlkyaUDC/uiz/aEOQRXJkxQzJSFcrENU9YUcJvjCB159Sn100e
	 uLdFIV2H35qgddeCGKeQAb+NTyQyWAJs8g3NaDD+KUOYScfgFihCCnoTLCHrd+gnQvp8H
	 zWlLOZ0zn/iOxvIbYx75BKzB1XfWgY5yygr+SIu6I1L+x0S742KdAwoT/PGF2qmpkDy9q
	 FvpOc8hs1DRx+tan17Oz7WLNGhGc+ntc/UO9/BZSlNhO4MawH3pdlEn6j9cwbk3WA2b4S
	 yWQNdX9Jv/iwzUkYo31iHaI3qdJUlj+tOPqm+56MpYTn+ML8eT1/8KIZpxGqmZLPGlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 436C01F000DA;
	Wed, 30 Dec 2026 15:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645085;
	bh=ixdSxMlKWl2nk5yUJm2UD9e+jVW/OscUS643ZmJCHzM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EmBT/fIMfkhLY9Xq30ck9ReJTkecxDyPpr+1gxmH2yqmwqV3I5YQ6hQhEpfmCQJdb
	 Wa3RsI1koWlz0QY3Y4yG1KbjjbiUuGYSy27wCF/oD4EAmt+I9LNpREEMjvKKY4Z0PU
	 Bc8BeBiOn6mLSPl0cIbxN+OSjH28rrnnbLV654V/5H3h+VZjfWCet0O5bY3JpPjPTN
	 e/x4LOJLeRkVEm8j89nSqgtgw2xAHfgMm5XxcD+xyKA/MsXn/EThzz7z49ZIewG5Vu
	 EsXUrBGe0UYHXbzzWGCPptkcYoaMkT7Tz/2TYsxpY1DHwfay/6awVU6VeimKW7GmFE
	 B84MqaniNN6UQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C832858BB3;
	Wed, 30 Dec 2026 15:38:04 +0000 (UTC)
From: Sanju Sabu via B4 Relay <devnull+sanjusabu.proton.me@kernel.org>
Date: Wed, 30 Dec 2026 21:08:02 +0530
Subject: [PATCH rtw-next] wifi: rtlwifi: btcoex: fix unreachable
 a2dp_bit_pool check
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
Message-Id: <20261230-fix-btcoexist-conditions-v1-1-40d0bc1addc5@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CMAwEv1L5jKUmRaDyFcQhSV0whwTFLkSq+
 ndMOY52Z1YQqkwCl26FSm8WLtnAHTpIj5DvhDwZg+/9yfmhx5kbRk2FGotiKnliNUcwnqMPwQ/
 uOI5g+quSfff0Fap+MFNTuP0XWeKTkv7KsG1f97pftoYAAAA=
X-Change-ID: 20261230-fix-btcoexist-conditions-b7b2aa231499
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Sanju Sabu <sanjusabu@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798645083; l=2019;
 i=sanjusabu@proton.me; s=20261227; h=from:subject:message-id;
 bh=3bGtn6nyk3KM+GYwPNBD3q1SCFV6MFByz8sd8uqPsAA=;
 b=kp7JnlzKrUWw92vMtNCXyYR4ghnj2tfoQi7SatsOBdGtZvybViRqMBk0Ojr/6iSa4r8eQFmEs
 4/Lclim0kgXCtLeHijlje0SAtbyqxskxi6okswikXhXizRMRx8KqHuA
X-Developer-Key: i=sanjusabu@proton.me; a=ed25519;
 pk=lR2xornkxiR2/9RtB4kNKtBavW2pFguT+kNRkWjADec=
X-Endpoint-Received: by B4 Relay for sanjusabu@proton.me/20261227 with
 auth_id=2006
X-Original-From: Sanju Sabu <sanjusabu@proton.me>
Reply-To: sanjusabu@proton.me
Content-Transfer-Encoding: 7bit

From: Sanju Sabu <sanjusabu@proton.me>

In halbtc8723b1ant_ps_tdma(), a2dp_bit_pool >= 35 is tested before
>= 45, so the >= 45 branch can never be taken. Test the higher
threshold first, so that a bit pool of 45 or more sets
wifi_duration_adjust to -15 instead of -10.

Compile tested only.

Fixes: 0d4ae1422622 ("rtlwifi: btcoex: 23b 1ant: adjust wifi duration for bt a2dp")
Signed-off-by: Sanju Sabu <sanjusabu@proton.me>
---
 .../net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b1ant.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b1ant.c b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b1ant.c
index 379193b24..e012cf512 100644
--- a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b1ant.c
+++ b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b1ant.c
@@ -1056,10 +1056,10 @@ static void halbtc8723b1ant_ps_tdma(struct btc_coexist *btcoexist,
 	if (coex_sta->scan_ap_num <= 5) {
 		wifi_duration_adjust = 5;
 
-		if (coex_sta->a2dp_bit_pool >= 35)
-			wifi_duration_adjust = -10;
-		else if (coex_sta->a2dp_bit_pool >= 45)
+		if (coex_sta->a2dp_bit_pool >= 45)
 			wifi_duration_adjust = -15;
+		else if (coex_sta->a2dp_bit_pool >= 35)
+			wifi_duration_adjust = -10;
 	} else if (coex_sta->scan_ap_num >= 40) {
 		wifi_duration_adjust = -15;
 
@@ -1075,10 +1075,10 @@ static void halbtc8723b1ant_ps_tdma(struct btc_coexist *btcoexist,
 	} else {
 		wifi_duration_adjust = 0;
 
-		if (coex_sta->a2dp_bit_pool >= 35)
-			wifi_duration_adjust = -10;
-		else if (coex_sta->a2dp_bit_pool >= 45)
+		if (coex_sta->a2dp_bit_pool >= 45)
 			wifi_duration_adjust = -15;
+		else if (coex_sta->a2dp_bit_pool >= 35)
+			wifi_duration_adjust = -10;
 	}
 
 	if ((type == 1) || (type == 2) || (type == 9) || (type == 11) ||

---
base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
change-id: 20261230-fix-btcoexist-conditions-b7b2aa231499

Best regards,
--  
Sanju Sabu <sanjusabu@proton.me>


