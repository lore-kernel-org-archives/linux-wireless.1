Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161674;
	b=exgsnDGD8hDpzthJCjNAd+vmTS3APbgLN6ikqv5LMoVPVJQDanGF8EasycgL4qfkmqRy
	 rz7iLuGMvetjgWnjyXeDs9hLSIsN3X3DThPFABy2TAUWOO4Pf04gxH1Vz4kmnKD7elQdN
	 2KvTg5pN6NLj1qxBDLUUfJyTckppjcuvo5W1q/oBa8Tn6e4ww8cI4pjJf/IwSkk/lqnOW
	 buDYis8q/1PL0PH/SF3JXAJb1vwKmfEH3jst7Ykej0AK31WsNYEdkKUG+FTxrtlVcRLg3
	 HmMJNivdoMGfFUpbtR/AN2m87Vv73+4o/cP9APL2UDQSRVqrmrpwRTunv9pxQBq0zSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
	b=TeyYrFbgqV3Cir23jGFpAfRcYPYHbR79qt+XN96U/nNH3FFJ+gDd1j1LAIr2/pfaoBBG
	 /pNT/axN2RgpO1k0XuTGJ9Q4tpI+ynWZ9aHuIVN9FNHyNrgyghB6eizpZ4EPl4PfSR08b
	 0YpSK4K+F/VtnDGenrT38M0BoU2bFscGqMtkPCl81bj41MMAbrT0upW9ndysb0dT2JhwU
	 BQB677tXEC4jYRtiruzYPAYbA8nEAp82xk1iFO28stjtUOSdZofbCGLM1yDK1LE/fO50s
	 /FI+Pj8ZW4Oe+cYwE7zTGdayC3FmzjqN9B/G1qyEt8xuEhU2nfMJ2zql+hw4IyFvWCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJaN5T38;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D0660A263F
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D0660A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJaN5T38
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55abbe80d3so412191166b.3
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=qJaN5T3898fhLaxUQNZhONMRazlww699UppHTxCIZtwqeNNILcYIawDy0pPyJ7eVRX
         dSIC/RJkOv+khlY5UxIr4eO5Lwh8V5OW/81uDRbH/SkFfpIw6yL+5PDda1gbRbRntSSC
         poOofZod/zrxvyIqYEgtMetv2uOL57Iluvv3yRcjXinW2Y9jsfUhpuDryl0/s9YnTyho
         UnmBNoNkOUVZ6JdoHuiWHE21UCWvV5hrA3aWAMQCYA0Wp1yQuA1xjLqsOtYOIPYA/8+T
         rIPMyEW30t2NWv+CN9fKBxcB8ZBz2Sk/e9Vfmgo2As90hs/LlFheP+zKbVvWfL3OFjHk
         cAog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=O4rtpRDHWYE8nAngAEzJPMCyzTaKVP4v9ybfrbMPVCcOALhqCY7/hHL3pQBzs3C6sG
         06QJ04CFbO/HdSyHJ2I9eFo8Ahx4iYPtz0KLan6GNN60Wh4ULYQHT0KH+ss6/1BcJ5M6
         cgXnzLtwdz6lIxXuwZ4EPUYcmi20MMXttWnrvzKXA0Z5CfVJHL/xMDVXk5TUNVR0ZQL/
         Q7iXKUcibXtK8ArM9V1v98dFR4RfncxVhLXAgVY6bK653zePGlcHrv3cvPnisZN900M6
         u1bMEpi5eFyO1bMoS3ZAMrWOAArrOJql4+5xtSfuBxQhystmNMG8LgvKn0BqvpJ1uZVs
         BFWw==
X-Gm-Message-State: AB4q+uEcZOLsmFvNdW02e2dBhPBjo08IHEkBpN4elP5GSI9cvvDkrkdM
	YECm+xY4/Z2c+xLCNCRJXtA93SV9wbhi8nckKp++pSDtHPVaOSxhSARePSVG5Twu
X-Gm-Gg: AZFdTZe8nZfJGM4HzfBhJv7j46KyD5aXfpuotwoHxodj24435K3PWrUu38QEKWa39Ya
	/t5YPAgeszcSCY1HRmtoBq/HJ3WN5c9nJVyW529DebQPkOMBtbGHQNUBVew6Vdw2Iwyf3ix7bfF
	TlKElZxfzF3LBAaT75/DByhGzZu530ZEVerxUKprlzGn/h/ZUVxEXX0dPGdQpSMIXAmR9vP2Wky
	VJWvy0ggZMBcNJppT4IgMpUbUk/NyK4pVozfl9+Nmc4r2RZcnl31o5ZgNq/a5979nk24taAYOqa
	G+r10IVVEb73Yan7oVHciFc7vqxjh2A+Q9MRivJF+HSJ0OWRKVqmQZIbLL3XGP7iOs4o2UNH+JV
	ZUS7BFj0mYXpqA/6bLTjn8c2LzMsERKRVPE45O4oFYmArm6/IePqYPSN3cNAcltAYxyHIAsGNwE
	9LAM8m+lp+2hdhfjdiTwoqzWzK9sAiVB8xT21T+pAp7GG7HQ/VOXqSD++9GsV3XHp6cgrXZjZcp
	Rme09PAPnin3wj/Go2kuZ7KxVZRPxm7w4ELG4Xr8No9Vm6d0dVBwyuRbZGd/4DsRykCidwrgY1+
	oEprWrJhFU+pOIrCqV2UT+MCcw==
X-Received: by 2002:a17:907:944c:b0:c55:8c17:379f with SMTP id a640c23a62f3a-c55ed956a3amr211557766b.2.1797161672482;
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm57297766b.47.2026.12.13.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 09/25] bcma: scan: Skip cores with slave port at address 0
Date: Sun, 13 Dec 2026 12:33:44 +0100
Message-ID: <20261213113411.2139181-10-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

On the BCM47622 WLAN bus core 0x090 (UBUS bridge) has slave port 0 at
address 0 with size 0x84000000. This is the path into the SoC address
space, not a register block, and no bridge descriptor follows. bcma
stopped the whole scan with -EILSEQ there. Skip such a core instead.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index f764e7d1c573..7c4dbac4206d 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -393,10 +393,20 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 	 */
 	tmp = bcma_erom_get_addr_desc(bus, eromptr, SCAN_ADDR_TYPE_SLAVE, 0);
 	if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+		bool zero = tmp == 0;
+
 		/* Try again to see if it is a bridge */
 		tmp = bcma_erom_get_addr_desc(bus, eromptr,
 					      SCAN_ADDR_TYPE_BRIDGE, 0);
 		if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+			/*
+			 * A slave port at address 0 is not a register
+			 * block (e.g. the BCM47622 UBUS bridge), skip it.
+			 */
+			if (zero) {
+				bcma_erom_skip_component(bus, eromptr);
+				return -ENXIO;
+			}
 			return -EILSEQ;
 		} else {
 			bcma_info(bus, "Bridge found\n");
-- 
2.56.1

