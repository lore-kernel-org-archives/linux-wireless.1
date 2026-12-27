Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798360549;
	b=QNT9GAQ0cECPLYwcoM2ykrxBinfa5rjtjqhXXXBUbtq0xTIphCrgZXw4+khj8KpHvG/7
	 mOzx0vShikOSg08EDKzgxLH0JxWdvCL4CEj5Zte2g0qSgNAcwkBvB+5EQNMQcbH3JjYN7
	 GsULdQodlPuWzJJulFvzB58OdApt2RJN4FqIC7ebZZEWDPlwppr13dNn4sNK2JlCarIzV
	 K6ltEJlowPXXJ6ir5M2WaYemZ5YN866xVPupVEapPH6I8KWlQGq8LjjOTFivhbZS++sAl
	 fbu3DgPAXQ47KlVrQrL9dmUqRLrnfzC/WvjhRNNoOXSBqaC+phXDPkXPgCeepswBM1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360549;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VR/5WMjb52GxYNZ8R4wgRlDrRjUW4SOLPAlWldwLkyM=;
	b=P0pf2hyGnTVzrW1EL1jGa5WMh4uJE68PNtsQAYmY2I912Ogl8xPECTwaLzH1CaZJD0V9
	 xv6vBqp+S2nPCA7dmEWQNyHpQL6vue0maxT1tsgloFJE3R1AyrrLAS3W6O6s8/8iQyVhX
	 zqGdctJbwiGXzzKcBWHKdsa+JXAgP9jPDj9gqswH4QpuLoHnQvMq7yqbHL0hkUXH72ER4
	 ggG7aKvaQvEBCkVWA0keBRaty92G5N4in0Tt4F9nP1QP8FPVDG9NsvSM5JkXUYRhe0OJf
	 U1oirzYqfSZAAJslroj+yfpnXXy1dGEZABmRsP7Hf3DsJO+92Aw0oa+Rh03qXcIDX6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbNVmoCF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2266C606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 08:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbNVmoCF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798360548;
	b=hd4IQQv6+r1hvXeTYlPI31s5cQR3whg8Qzm7RFpnq+yXGE4p6MQzvNw03VolcQqA39U2
	 tiU15gvCbmbN/1rpY1uw3MfHQUKPdMOK2/2Om4KbOG8f0AmKTKE5JjUD2QFiFvbpYEQfG
	 BbA35GCeyD2YeT+ae6kWDsKLY0xxxBNs9FQSyQCWoBDDqszUaZ61SU0rVHQC1JtuRYqWa
	 eI9BtpRAuWJSmtsItXADSPHgEqno35Eu/MkBKDwPvBhWJ2IhDPseITCkG4zKfi80/Gi5h
	 4LzvkcFOz+jc9VeHZsIdx5/YsqGor9ffLHQ7GbKfgnnbquTUT1sCEzXIWp0Fv5IfB5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798360548;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VR/5WMjb52GxYNZ8R4wgRlDrRjUW4SOLPAlWldwLkyM=;
	b=ol7u6RAAH6Kqb+gZB5MHI96dMrhdNYeZJSK8rPH+X+3d/ABvuvLr7N10vaPzh/R1NI5T
	 uXz3poR4Lf4LRCbi6Wz61AvARAKj92kVkA/gboRqcX+kNTIcp+6ip4MbkePxdTTylGHFn
	 m7B7MsCXlCj9sq19vrpK6fyPV+V5t9GmksrZFUShMTanjgJqLiF9SwHrn4c+64jAY+/P8
	 xH/7du1kpUMVF0X/YC12pcknNkqCzjN5RfWe1IuLODWcsg8ye72OhLp6i3X2p7mfIwK44
	 Qb+8HrIPwfyvQw1Zk/b76RnEN1AQIP7wIRlMuBdD4ahg02ZDy3WvdkzemqcSR75VmZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6862F1F000D9;
	Sun, 27 Dec 2026 08:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798360548;
	bh=VR/5WMjb52GxYNZ8R4wgRlDrRjUW4SOLPAlWldwLkyM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EbNVmoCFFj895MGcQGDCHi8+LofqllmYmEA1zPLrARzUwCP1MiLPiRfs1ftzTezTF
	 E1zn5gvAGLYZCZBIKvemdncLI6g7GrGeCUuCEdmTTo0kJflpNka4F0hF8IKuB6bXX5
	 x6hMy1KLfKHJSXTrw+VXwy5IbuG+rXKwchr1AbiYL5zhGA21ccKftwCJVzOD4tZSdl
	 PABRBzyImtJbWFASVHnhmsbJrU1HbiO4u1r1KQWdKNrLrfeYZ6LW3JEDWmogEuNzuU
	 +HGZIj7rkMtC/NSj/W0rgLCVbO2ojQyc4oPyOz+PqIe9lfb7OPi9HrJr6WNJVVKscF
	 aWumgQqyl1ZDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0C555800B;
	Sun, 27 Dec 2026 08:35:47 +0000 (UTC)
From: Sanju Sabu via B4 Relay <devnull+sanjusabu.proton.me@kernel.org>
Date: Sun, 27 Dec 2026 14:05:30 +0530
Subject: [PATCH] wifi: rtlwifi: btcoex: remove redundant branch in
 btc8723b2ant_ps_tdma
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
Message-Id: <20261227-rtlwifi-cleanup-v1-1-91e31b875ef8@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDXRikpcRSxGOxiRktZfIu6uW
 H6L9y4I5JkCVMkFnnYOPLsImSZgBnQ9CbbRoDKlpVKl8Ot0cMfCTIRuW4TGXGJBGq3NIVaLp47
 P71g3v8PWjmTWdwP3/QCMgq+QcwAAAA==
X-Change-ID: 20261227-rtlwifi-cleanup-6a31a5e6add3
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Sanju Sabu <sanjusabu@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798360546; l=1214;
 i=sanjusabu@proton.me; s=20261227; h=from:subject:message-id;
 bh=Z7bBzThXrjy8ybGYfqiCJyDD0FO3O/jNSsDr1ghv4AQ=;
 b=ahUv3IpotyGrY+Ixl/dgvN2xxiRjpRL8ccx+j87iOmagD2WcOkXjeNO2UJa/yC4bOFp0DedRP
 bo1SpC0BJGFDORY6Q1Jo01qBMIu7ZWLl+HNF9HAIgFnX49qaCx/TEtJ
X-Developer-Key: i=sanjusabu@proton.me; a=ed25519;
 pk=lR2xornkxiR2/9RtB4kNKtBavW2pFguT+kNRkWjADec=
X-Endpoint-Received: by B4 Relay for sanjusabu@proton.me/20261227 with
 auth_id=2006
X-Original-From: Sanju Sabu <sanjusabu@proton.me>
Reply-To: sanjusabu@proton.me
Content-Transfer-Encoding: 7bit

From: Sanju Sabu <sanjusabu@proton.me>

Both the "a2dp_bit_pool >= 35" branch and the final else branch
set wifi_duration_adjust to -10. Remove the redundant condition.

No functional change. Not tested on hardware.

Signed-off-by: Sanju Sabu <sanjusabu@proton.me>
---
Remove a redundant else-if branch in the 8723b2ant code.
---
 drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c
index dac0568f6..61728a057 100644
--- a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c
+++ b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8723b2ant.c
@@ -1273,8 +1273,6 @@ static void btc8723b2ant_ps_tdma(struct btc_coexist *btcoexist, bool force_exec,
 	} else {
 		if (coex_sta->a2dp_bit_pool >= 45)
 			wifi_duration_adjust = -15;
-		else if (coex_sta->a2dp_bit_pool >= 35)
-			wifi_duration_adjust = -10;
 		else
 			wifi_duration_adjust = -10;
 	}

---
base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
change-id: 20261227-rtlwifi-cleanup-6a31a5e6add3

Best regards,
--  
Sanju Sabu <sanjusabu@proton.me>


