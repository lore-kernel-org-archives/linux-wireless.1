Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.154.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861162;
	b=X5rQsZrKJdfMQCQ0Rs+J8xEUhW+IdlDgXD93ATi+gDWi9WXWqWHMpzgwbIWl75Pvaiay
	 qUPs31mDfhmf5hjGo+bZhq76UrInL8wCCkA7HIRvPFy2JwcEx5oR3SNp34Pq6X5nye1RM
	 EfxE7I96DIYxnVjo5H6mabrVbA31POABww2qXkCr5l3jZYhYnwoMS5g5V6FuclE2qWMvq
	 pLSDKs/g7cGhGICPBuIDAeyZcwF/t+hyl87UXld7zDz0fykj4Nmm8GLI6zlkb5n2SqLX+
	 tJLA3HkAA45p28QPyUrGPysuGvqLlrfVsKw3sOjfIpwuHW1nEWSw6E5DIjmphyCHfAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861162;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-MDID:X-PPE-STACK:X-MDID-O:
	 X-PPE-TRUSTED;
	bh=AFNK1QbvVoiA+at1b7oCzxF5nrf7a2FsGwwD7Zy8VPM=;
	b=cLp8ezalBRbCqQlMwlL7l+edS5aGNMs+FHQ0dP4yRY29LvX6mllOmyS+IPYGQqWK2D0W
	 EyW0UQd4n50aA1rXoUibLygfs+mcZw+vb6To9MD45eAdAXwxGDkW5OTveH3/wqguwf+L+
	 eQgmKSpga4urFnV8zLzvKlXWW4L4T33dQBfR+MqHPxJD9OLzYm1h3ozKWI9MHA5Hy8Byi
	 dhvc5IZy61XAmdvDlJyNuv1Omi5ll66aqTvpT+0U+fgEzFZiq0oPAHO68c8G5EyRfqxUT
	 6UCHbh1gH9+KLapvu4y9AeC/SsgAA9FNG0gMS/MGwsR2XbGWejUb3eI4xDz7ABH55fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=candelatech.com;
	spf=pass smtp.mailfrom=candelatech.com;
	dkim=pass header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b="Di8B1/Kw";
	arc=none smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE37606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=candelatech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=candelatech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=Di8B1/Kw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candelatech.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=selector-2026-11-03-0; bh=AFNK1QbvVoiA+at1b7oCzxF5nrf7a2FsGwwD7Zy8VPM=;
 b=Di8B1/KwYIogq9SSxOIArFA/QIC4H30clVCLGHA+nn3XshG2d6pqR+0KgiPcImUiDCbgRIENd1BNbpwRsNGhLXeF4TWbohSFU216qfZNosb/cRfeaj5N1JbEv3XfnR1WtnBIxRNQJFlOlKP6bpuZ+i0bLWX6C8SnMTZttOYw/lCkfs15lr+k+j78Qf0m+UTzh8tyw8Rx9iIhitZHAOp5hTJqRnPrhYBamzoky+fLV+E5pyC0NJ94EyfJZ4EWTbIybhf7mP1iLsvYm3dQRJ/s/VPJjt7UrktJoPk/kZnsRng2p32orLoPDUt+gQPMqbS6t6lpwh23rzyZK5GsHVBw4A==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from mail.candelatech.com (mail5.candelatech.com [208.74.158.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 230863C006A;
	Thu, 10 Dec 2026 00:06:00 +0000 (UTC)
Received: from ben-dt5.candelatech.com (firewall.candelatech.com [50.251.239.81])
	by mail.candelatech.com (Postfix) with ESMTP id 70F8460374;
	Wed,  9 Dec 2026 16:05:59 -0800 (PST)
From: greearb@candelatech.com
To: linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org,
	Ben Greear <greearb@candelatech.com>
Subject: [PATCH 2/2] wifi: ath12k:  do not set wifi rates before authorized
Date: Wed,  9 Dec 2026 16:05:55 -0800
Message-ID: <20261210000555.3758892-2-greearb@candelatech.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261210000555.3758892-1-greearb@candelatech.com>
References: <20261210000555.3758892-1-greearb@candelatech.com>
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
X-MDID: 1796861160-rQixvJ1hbqbS
X-PPE-STACK: {"stack":"us5"}
X-MDID-O:
 us5;at1;1796861160;rQixvJ1hbqbS;<greearb@candelatech.com>;1d261a5eb7ce79ff7748be14410c5123
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Ben Greear <greearb@candelatech.com>

If a user manages to set the wifi rates (even to default values)
before the STA vdev is authorized, the 4/4 eapol message is not
seen on air and STA will not associate.

My assumption is that this breaks the firmware's expected
message flow somehow, so prohibit this in the driver.

Tested-on: Tested-on: Compex WLTE7000E2 with QCN9274 chipset, x86-64
Signed-off-by: Ben Greear <greearb@candelatech.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 51ee44e72abf..9404baf9aeb1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -6980,12 +6980,22 @@ static void ath12k_sta_rc_update_wk(struct wiphy *wiphy, struct wiphy_work *wk)
 					    "failed to disable peer fixed rate for STA %pM ret %d\n",
 					    arsta->addr, err);
 
-			ath12k_peer_assoc_prepare(ar, arvif, arsta,
-						  peer_arg, true);
+			if (arsta->ahsta->is_authorized) {
+				ath12k_peer_assoc_prepare(ar, arvif, arsta,
+							  peer_arg, true);
 
-			peer_arg->is_assoc = false;
+				peer_arg->is_assoc = false;
 
-			ath12k_mac_peer_assoc(ar, peer_arg);
+				ath12k_mac_peer_assoc(ar, peer_arg);
+			} else {
+				/* Calling the code above before STA is authorized will cause
+				 * the 4/4 eapol message to not be sent (and maybe other problems)
+				 * so we just don't allow it.
+				 */
+				ath12k_warn(ar->ab,
+					    "Skip setting ratemask in firmware, STA %pM not authorized\n",
+					    arsta->addr);
+			}
 		}
 	}
 }
-- 
2.42.0

