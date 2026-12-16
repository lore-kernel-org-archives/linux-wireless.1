Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797428681;
	b=tO438wkxa7bUxxi1dGtAvPJZe+CGfiDiDu4SXs+A9MMoFuGIRAIFT13uQEJbUd4oOEGL
	 fZcuByWS/AixZSI6zKqq1l9TuLmixwO+kZ4YosVMhJFohvqs4EO49TihE1EGmqHzzenKV
	 SzNwFlSMW/Ih1F+rmuQaChS2CG9C18CXGpWhGL11syj2yjJnSCRm8XyHNlrorM2vEqu2X
	 CTFMx1DVMCLwWQB8DfR0s2WpP5F3x5L408EVLkwqz1nx586H6+/mRN6DCOKohCuLsV1Hc
	 21S73bdbG8iSPV6pfTsoewCJi/N27Fn3QSJ/ysZZv5lwaLOPXXceW+0efwFy+yZo6zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428681;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TOp53DQJKhHT/7toavbTnL1XZwlNQ4fj5n1MaTyOmu8=;
	b=tH3dU4f0UQO2GPUqOiAA+h7CXIc+QrLotYNSIu+tXLjDvYQayuY17iR3ovsZhJB4HuLD
	 CFE1265D5Z2p41g+w0gq3jJRYdVRDPmAAMBXBLbyupqa8Y3HeQUl7etSW74yydYIdAYmS
	 2miRGzpJT0qx9IGRqpZZr8HZiwLCrTdGlLnlwOuwsePmq27+qH7HS73CEDNh5A3GZuyqz
	 W3InR2tbqzZWJ3MX6ncUx7y3ipZ67hl2HFk1UXJRvEaisfsk3ZFrz3B/eGdMvbx6z5YrV
	 ueIE3BDQ3w/CllLMy8TNew6VzBxOVM3FZj7wikNyEJxoNLUAlvufe/RCLQHT1efZ1og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUAFSApu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB87F606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 13:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUAFSApu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797428681;
	b=Q4J0qFn5gEo4XcckT6RQQvtQgqsHisAdLjlYE+QgxN9HUp8pZs2SjtPxL3bYkMYrsTrJ
	 NoxBR6N+YfwFt+Hdf6cTMAhAAFVa8GHhgnrP+eZAmJrPJ3NBFbnDf9LaqrOVPceQdPk46
	 Z0DuAIlojTuzBNS9WiGeZWumzSuf2Ga6/EHcd3jREjmCb4p2+HBIOLA7xtTTkgSnOcS2U
	 C3hbeCivhTDadzuvC5CcQOlI0XS+eU9ZYmaW9EDV1i+XI4Ga920F6aIl6Q/2QRWbtapNK
	 A8lG6HEOuoUSjBh5z8R9dJnEUAQLfBnsGOKnJnK3gpFR5d2ccPqY9LM/XEKNb4Sxo3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797428681;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TOp53DQJKhHT/7toavbTnL1XZwlNQ4fj5n1MaTyOmu8=;
	b=VwzlxnijZcqbHojUNqvVlpyGJ3q+UiczhDFf20gziojBk3dz4eYKV/0u47THOLV0p0jd
	 H2e2Zm1PWWf5RdruOvZJC+Q0OofpQVcu5dB54RKeDSeAX5Z99bQyynKISrQYVLXjdO0Dl
	 cAPYoqtIhbkvn5dqhqprZlugPtneMf1Z/AsQ0SMZf0T/U+27eGCCfrsYgIiBL2au6KGt7
	 KrAq3/JVp4mDf4YHB4P85eZfzP8REqaywoeUTFeMbgrQQWHu0wSJQEihfw0fvyQtz5r75
	 XC1k2mFyiE0rzfODUkFnYS1T8nIy2P9N3TG2UXtYSX1tyfpBKcLI4gjiZn+q57cRpZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD8C81F01568;
	Wed, 16 Dec 2026 13:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428681;
	bh=TOp53DQJKhHT/7toavbTnL1XZwlNQ4fj5n1MaTyOmu8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HUAFSApu51pMu5zqCiWJ3sAt0M/Vbggyp1FTrKtmF8nKLSuywUM6jnD9LNfnhqjPc
	 n/G41g0f0PxbolGyqV2nXrXlbT1pAI6KO+QFYTEvmm0inVeT06iUcCy4mfBSDbUhB/
	 kfR3lLVGN+e1xAbTqchDg2FXtNXoywtw00nmJYhy9pFNW8eP0099IN4mMg7dWGTOl7
	 z0Thqgj39XXnSANghibNbeN2bdBlDCx5S3wibgSlLkmBDbHfgZj72BQJNW0ko/mDWf
	 eDKBk5Ff6LcmeA9v+EUqfFyfLQHWPPgmiOuMLOWUa4JWmSbdDD+QEt4BXmQnGSnEno
	 7E72SuBOLxmxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2069454536;
	Wed, 16 Dec 2026 13:44:40 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 13:44:38 +0000
Subject: [PATCH] wifi: rtw88: listen to every beacon in LPS without
 firmware beacon filter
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
Message-Id: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMWVImsC/yXMTQqEMAxA4atI1gZs/EHmKoOLWuMYkSqNMwri3
 a3O8lu8d4ByEFZ4JQcE/onK7CNMmoAbrP8wShcNlFFlyFQY1q2ucVoUW7Zu9orWUEEl52VvHcR
 uCdzL/jzfzd/6bUd26z2C87wAUqrMf3UAAAA=
X-Change-ID: 20261216-rtw88-lps-beacons-a12425e35fac
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Mayank Raut <msingh2127@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797428679; l=2522;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=H7UOJNCQ51zF7h0NhaEbKjQXOXGTioR39NsGxRWLhrU=;
 b=eNWd1mRS9j6mWJYhJMef3ua+Dcz2s9/r7BLU7iPYv/uFtGiMPJ3muxIXleGOVFn45bUsdvwv0
 6hF/BAHgKxvAUMfAnXrBSxHBcsUWHTrIg6hUGZ3OTbZZayF9nOgnRpb
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

rtw88 enters LPS with rlbm 1, so the firmware wakes up for the DTIM beacons
only. When the firmware has the beacon filter (FW_FEATURE_BCN_FILTER) it
watches the connection itself and mac80211 is told so with
IEEE80211_VIF_BEACON_FILTER. Without it, mac80211 monitors the connection
with the received beacons and declares beacon loss after 7 missing beacon
intervals. With a DTIM period of 2 or more too few beacons get through,
mac80211 keeps probing the AP and sometimes gives up and disconnects
(reason 3, locally generated).

RTL8822ES with a firmware without the beacon filter, AP with beacon
interval 100 TU and DTIM period 2, idle with power save on:

                          rlbm 1        rlbm 0
  beacons in 30 s         166 of 293    178 of 293
  beacon loss in 30 s     9             0
  disconnects in 20 min   19            0

Use rlbm 0 (listen to every beacon, still sleeping in between) when the
firmware has no beacon filter. Chips with the beacon filter keep rlbm 1.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
The measurements are from an RTL8822ES (support for it is not upstream
yet). Of the firmware in linux-firmware only the RTL8822C one has the
beacon filter, so this changes RTL8822B, RTL8821C, RTL8814A and the
8051-based chips; the RTL8822C keeps rlbm 1.

Developed with the help of an AI coding assistant (Claude); I reviewed
the change and tested it on a Jio JMSC200A (Amlogic S905X4) with the
RTL8822ES.
---
 drivers/net/wireless/realtek/rtw88/ps.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/ps.c b/drivers/net/wireless/realtek/rtw88/ps.c
index 908d2ea35726..fe2b6cc9b8ff 100644
--- a/drivers/net/wireless/realtek/rtw88/ps.c
+++ b/drivers/net/wireless/realtek/rtw88/ps.c
@@ -241,7 +241,11 @@ static void rtw_enter_lps_core(struct rtw_dev *rtwdev)
 
 	conf->state = RTW_RF_OFF;
 	conf->awake_interval = 1;
-	conf->rlbm = 1;
+	/* Without the beacon filter of the firmware mac80211 monitors the
+	 * connection with the received beacons. Listen to every beacon then:
+	 * waking up only for DTIM beacons lets too few of them through.
+	 */
+	conf->rlbm = rtw_fw_feature_check(&rtwdev->fw, FW_FEATURE_BCN_FILTER) ? 1 : 0;
 	conf->smart_ps = 2;
 
 	rtw_coex_lps_notify(rtwdev, COEX_LPS_ENABLE);

---
base-commit: 6c17058df51333bde765894cdb421862187d8c9d
change-id: 20261216-rtw88-lps-beacons-a12425e35fac

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


