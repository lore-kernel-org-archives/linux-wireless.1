Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.154.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595463;
	b=jG5H+qP9Qjl4BnyvlF4hQAAcSxbb/zBMLHUpFnzG2gdXpKVMUAOiJslhzjRswV2rSdOY
	 oQ7K9rvSdOslQ/Utajhx+LZ+tmh7HVjVC8I4Cjo48UhrKsNq7aU1zpomie6U6ur8gaGfW
	 VuhaQz6O6S7nJeYlnYAhNeQ7CV2NT+j5KcBt9msC1Z+U/fJayQYjq/u68YBLPKoHMJ8Pb
	 uhuIwKOvC2FbAOZ0DnzSbWfBo3c/Lj3kI9GPziOSLYEcgG35SAD/sgK37gqQ8q4TfpoVz
	 jY5g7T0llMDRAJ4q3heP4lQWDmjnK/AD61j74bLr4mpPkV0dU7EEKRp0RiFe7xS8E1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595463;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-MDID:X-PPE-STACK:X-MDID-O:X-PPE-TRUSTED;
	bh=YaxvISA6A2lmJTDCnuDohD5t1wEAZjdDYQ7UYnfAuIs=;
	b=4EaYmitgdHLW4rUkn01KGkskBgVD93yEPR31FIXywLlrR/KQEyrctc895a1Rcf8EnyFx
	 Pov5iL8LFDof3H3m45Q1aIV0o2UWF56HEoktwCGTRshnPqvPtcZM8hZZNVmrxoLQ5H/c8
	 KnluK4Bw4DJ+l9v0T4QX4Wck0pImFOO4uWAY8ItOBUUD8tksvOwHH08igYh1hkD+6G/g/
	 nK836V7n1voh5Bf1JaErSJpoGnSr2pFqVeSjRXnUNiPb1iqGYwIE90k1RS0WbwE4Ztqq1
	 q4sf8TrN3vkQyU+/aDTi6ajxz9Ha+/nJoJmRRLwRGa6fLP6100wynXekyLFWX2gUMdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=candelatech.com;
	spf=pass smtp.mailfrom=candelatech.com;
	dkim=pass header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=JvPUM4Aq;
	arc=none smtp.remote-ip=67.231.154.183
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B257E606A332
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 22:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B257E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=candelatech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=candelatech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=JvPUM4Aq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candelatech.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:date:date:from:from:message-id:message-id:mime-version:mime-version:subject:subject:to:to;
 s=selector-2026-11-03-0; bh=YaxvISA6A2lmJTDCnuDohD5t1wEAZjdDYQ7UYnfAuIs=;
 b=JvPUM4AqJe6pS2IetXNSwuDhi3EhwmwXVZWSUK3Si1f7gUjQqqKqXIadNFXhS6iCBqPeHH4aIK4iZXpMA23dcgkZi8LQ6av3NOI5Nh5l+RVlfayJMuzXZxEKQcoeXf0MR7VKUQ3i7DKemDcRo0NcmiEHHI3kAE17m2rJfNhvc2I/JN2JqQESvEGyyK4uhpRf1xrkqTNIzk3OkJg06XBbGYsoZ8vTdV5iTuajQBDXgkPuIM6vT1pZjRJ35bbJcIMueZEfzvX3DSarC6ps5bYrg62da51gDHirFTZzcgf28QbQvLlQcD5/AhQf806andZN9fVxNUs4hUyn/1fqD34ccA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from mail.candelatech.com (mail5.candelatech.com [208.74.158.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id B3FEF940071;
	Sun,  6 Dec 2026 22:17:33 +0000 (UTC)
Received: from ben-dt5.candelatech.com (firewall.candelatech.com [50.251.239.81])
	by mail.candelatech.com (Postfix) with ESMTP id EE97160310;
	Sun,  6 Dec 2026 14:17:32 -0800 (PST)
From: greearb@candelatech.com
To: linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org,
	Ben Greear <greearb@candelatech.com>,
	Prashant Gupta <pgupta@hindutool.com>
Subject: [PATCH] wifi: ath12k: fix QCN9274 single-band radios ep_count
Date: Sun,  6 Dec 2026 14:17:24 -0800
Message-ID: <20261206221724.2333229-1-greearb@candelatech.com>
X-Mailer: git-send-email 2.42.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MDID: 1796595454-hZmymbA2eOfw
X-PPE-STACK: {"stack":"us5"}
X-MDID-O:
 us5;at1;1796595454;hZmymbA2eOfw;<greearb@candelatech.com>;f5823de5d7384467c019f5b3fe34eba0
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Ben Greear <greearb@candelatech.com>

QCN9274 single-band radios (such as Compex WLTE7000E2/5/6)
have only a single endpoint, and radio instance will fail
to load if it tries and fails to load the additional endpoints.

Limit to single endpoint in this case.

Tested-on: Compex WLTE7000E2/5/6 with QCN9274 chipset, x86-64
Signed-off-by: Prashant Gupta <pgupta@hindutool.com>
Signed-off-by: Ben Greear <greearb@candelatech.com>
---
 drivers/net/wireless/ath/ath12k/htc.c | 7 +++++++
 1 file changed, 7 insertions(+)

NOTE:  Prashant did the hard work on this.
I do not have any non pcie based qca wifi-7 radios to test on.

diff --git a/drivers/net/wireless/ath/ath12k/htc.c b/drivers/net/wireless/ath/ath12k/htc.c
index a9241d290534..e57c1d181382 100644
--- a/drivers/net/wireless/ath/ath12k/htc.c
+++ b/drivers/net/wireless/ath/ath12k/htc.c
@@ -775,6 +775,13 @@ int ath12k_htc_init(struct ath12k_base *ab)
 		break;
 	default:
 		htc->wmi_ep_count = ab->hw_params->max_radios;
+		/* QCN9274 single-band radios need to cap to
+		 * the fw reported count.
+		 */
+		if (ab->qmi.num_radios != U8_MAX &&
+		    ab->qmi.num_radios >= 1 &&
+		    ab->qmi.num_radios < htc->wmi_ep_count)
+			htc->wmi_ep_count = ab->qmi.num_radios;
 		break;
 	}
 
-- 
2.42.0

