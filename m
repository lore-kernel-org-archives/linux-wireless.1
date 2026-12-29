Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516594;
	b=pJCNmyJ51fK6H39bdEU0EUogHjxhkXQznflC5YWVzMiYAv2kYUSH/HP8A8RHRna1slfr
	 Q10ACEn020Lc2bin3+whb8WdYZ/slT3kglVk+JfeX5ojFf6IyK7Y72HZejb3VlyqWkmAX
	 hLFJujCbEJ5PkQWjS4RD+cdu0x0P+n47MwGJggqOkE2r/c/P0Wapu1Zheu0I/RDkJumJT
	 Z1t3VWvEAEaNxu76GYgejZ/o7uXIdk5fllWRf00KNvPRLVUocFYaLt+HLZ212AFl3DxV3
	 P263PEGjW88AIQ++RwfPsgsIYJ/2aX1IUWq23Yqqz205HIEvAWweYQn6MVE7uZ2RZ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=n/i98Z33lh1tYfmqGetSjPJJPNb7S24pgawjRfOPQus=;
	b=37nYFBb8KikKroPs+aPJA09O5pIZDnQgc2pxeHUw4CPv58jeeMn0IEe5nBjWDTM96LA+
	 /yR3MCRvLeEI9R+2aG+eoP4qNdtl1NQ2yBKcuwhy/Ug1c4U7coy/WJa8z1jPWBrHnrwXE
	 FAIQJ+nWE+DchfEe9JdG6autZ0HxjJcI7WW+J+bWtj8kh+kQ0ZYcvr4V4itV0jDKA/2+d
	 hUz64Z2GzenQNGzUwj8eR5UaqKqkmpI9dJ9fPvR/VE1UWFOahDeM8s1Vt5TBdiiP1EXnE
	 NxtC3+2s8HfpZAF9zqISnLTl+or+cJpUX0KpkNzJxSiI9p/7JT0/0e+TkWq06OrNinA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kP0vCu8n;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C113606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 03:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C113606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kP0vCu8n
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so4967962a12.3
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 19:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516594; x=1799121394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/i98Z33lh1tYfmqGetSjPJJPNb7S24pgawjRfOPQus=;
        b=kP0vCu8nNRP0f4IwHPWeDTo4+CyNOHMKuLGD6W/5r327RamvSVKsJDUobuPm64DL+A
         4zEPhwosvkcJVN3vhNFeLj4MAWCjRth3p4UVzZgK9kokLGyMtHsmJCEBCsqWs/yhkCEE
         ApRjS8Fw8hoo1pXXeuywzMpsF+qqzf2k/UjhIrFfvooYeUyxxoL2a4/6QGTI1pvAnx8K
         YjMgy6NUI+oM2ybhcSv7/wVVbEqgYIzpVi/GU3auEJHPSTc6O1aKym4OY2Q44UzrlPxG
         71zCiM0mZ8lebq4wMochrMwrpOimMRPqmgeymriRV3pjuEVeNS0h1YzmoqWY6TMr50qh
         e9XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516594; x=1799121394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/i98Z33lh1tYfmqGetSjPJJPNb7S24pgawjRfOPQus=;
        b=AZyFn19aEWzxYEVnSUMjpEBOMsJVkiqjtb7VbfJUxI7v/XT+lH8PwSKQ7Qp2vpzlhG
         9YZhX7qSq7Y4h4thYvvjkaaHG68HPNdZy4Rp9i/RbkFI67H4SFI+OT0KBxU+0G1nom+7
         aIsRhnRhqBDF1jZutnbeM88zTgKPi5+Mt+vOIAS7S99ZPph6S/I/Nkm6ittS90/vc9JA
         gMf0Erz/mt2AG41YvU6C3wpwxLgxGiY4tSx79sVqWLromFECWzZsBvs2JTrdd0pJIAKF
         OXu8BHcGx9llXfI+K5ghn22cfcuXnpLssdgALoru617gE5hitWanbb28MN7QcXfuHdUb
         v8+A==
X-Gm-Message-State: AB4q+uHHnpaAOhUL3WifFqOtFUDdF7JNSlvIPvkTpFsymxZK+SrZjmUr
	xAlJXJoRfFbhqSQ4tH1Ih90EOJXbYRU/IXq243nCeMsoT6HgM5W36mSE
X-Gm-Gg: AZFdTZcV7viXXXgE7egH1J+uj2JaRT2ddH2knsJIf8mL5niyqwoi65H/svIKCRFOVhM
	JnAffHXY0COaeFszix8nKRYb4ck7uzrs3+IZW2qXbh6/N3sdCd64XhCILjO7GEnpJYOikNfvgJV
	xQZuOZeswk9RNAyufZWKajtsCLGLLEMJ4ZQpaRzt8FVbG7jnyVY1909IzayRdwBmAY9J1iuHW5D
	SUWSyx3wv4QFLJgKmuSygW5VwGRV31a0oY7fIM1w0ZHgKevsWRSbK12G6WZ2LddSwrvwZXowsp+
	7Uvpm1aOF/POcXRCjU1ESTHrf3+gvOmSrAIgU3ycfVkw/S0gePFb6eQrTVvy94hmjMP6JEkh6hw
	mIRSDVymmwMVYnvCl3PQUZWMHR0Fp+7WeWH7XYkOA+Vx1lIgg+Wbjk9Ih1ctgl71ysFxU70bj/v
	Lr87oUuDkZIiq5eM4vikhrFT0EebINb/FIB16m9vsgLfKi/GKfd/E+ZB4kLRwGY2wcy7Auuw4X6
	0bkfnAtwc3ZTJ8rXDeSYdu33bMmaAzQbEnV9gMJ7rMHUkDSdcjxKNNTA7FXCHVx7F11WgYChgF5
	4mLCKNg/ZK8EQR7DOw3eGVIXvBadYfgrgSR1DY1dJsiMVqSINXODqbADqxkPIYw5xnJISB69HsE
	3BUzq99CCOq+WZT7LRPYSM8dFAqI3IqaEUEiX2D6ZKE7CRP2nCV4233URJv8oMa3SfGHVuic2yL
	fUlIR51bgtsXM3N3lSm736
X-Received: by 2002:a05:6a21:e081:b0:42f:9446:a1f8 with SMTP id adf61e73a8af0-430dce3ab7emr19044139637.17.1798516593608;
        Mon, 28 Dec 2026 19:56:33 -0800 (PST)
Received: from [127.0.1.1] (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm4829396a12.22.2026.12.28.19.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:56:33 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
Date: Tue, 29 Dec 2026 11:56:27 +0800
Subject: [PATCH wireless-next 1/4] wifi: brcmfmac: create the P2P device
 without IF_ADD event on BCM43752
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-brcmfmac-p2p-43752-v1-1-3f5260229115@gmail.com>
References: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
In-Reply-To: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>, 
 Angus Ainslie <angus@akkea.ca>, Kalle Valo <kvalo@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Hector Martin <marcan@marcan.st>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, LiangCheng Wang <zaq14760@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798516589; l=2296;
 i=zaq14760@gmail.com; h=from:subject:message-id;
 bh=iw3iHlhdTKqrxH4MhzDzp1IrU+UEl4JiVRnw8AQbITc=;
 b=eU1gPOhS+0Wz91XxxjYaaVVGmnLjPK4ppXz/C9e+dgOTIbHXWG+AKiwDQ1TnIYr1GU6IHzYEW
 8xxhPk9/6ISBehWoBiWOv90N15QUkiJINTT4XFgsiuKI6EcOYP/LSHm
X-Developer-Key: i=zaq14760@gmail.com; a=ed25519;
 pk=5IaLhzvMqasgGPT47dsa8HEpfb0/Dv2BZC0TzSLj6E0=

The BCM43752 firmware creates the P2P discovery interface but never sends
the IF_ADD event for it, so adding the P2P device fails:

  brcmf_p2p_create_p2pdev: timeout occurred

When the wait times out, read the bsscfg index with the "p2p_dev" iovar,
like the vendor driver (bcmdhd) does, and add the interface from there.
Do this for the BCM43752 only, and not in the legacy P2P mode (p2pon=1).

Fixes: d2587c57ffd8 ("brcmfmac: add 43752 SDIO ids and initialization")
Signed-off-by: LiangCheng Wang <zaq14760@gmail.com>
---
 .../net/wireless/broadcom/brcm80211/brcmfmac/p2p.c | 28 +++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
index e6f73188d42d08ae2142e95ff69fd9beee65f8b2..7633849e68aa7a72b44b0368c9abf3b7f424423c 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
@@ -9,10 +9,13 @@
 #include <linux/unaligned.h>
 #include <net/cfg80211.h>
 
+#include <brcm_hw_ids.h>
 #include <brcmu_wifi.h>
 #include <brcmu_utils.h>
 #include <defs.h>
 #include "core.h"
+#include "bus.h"
+#include "common.h"
 #include "debug.h"
 #include "fwil.h"
 #include "fwil_types.h"
@@ -2218,9 +2221,28 @@ static struct wireless_dev *brcmf_p2p_create_p2pdev(struct brcmf_p2p_info *p2p,
 	brcmf_cfg80211_arm_vif_event(p2p->cfg, NULL);
 	brcmf_fweh_p2pdev_setup(pri_ifp, false);
 	if (!err) {
-		bphy_err(drvr, "timeout occurred\n");
-		err = -EIO;
-		goto fail;
+		if (drvr->bus_if->chip != BRCM_CC_43752_CHIP_ID ||
+		    drvr->settings->p2p_enable) {
+			bphy_err(drvr, "timeout occurred\n");
+			err = -EIO;
+			goto fail;
+		}
+
+		err = brcmf_fil_iovar_int_get(pri_ifp, "p2p_dev", &bsscfgidx);
+		if (err || bsscfgidx >= BRCMF_MAX_IFS) {
+			bphy_err(drvr, "retrieving discover bsscfg index failed\n");
+			err = -EIO;
+			goto fail;
+		}
+
+		p2p_ifp = brcmf_add_if(drvr, bsscfgidx, 0, true, "p2p-dev",
+				       p2p->dev_addr);
+		if (IS_ERR(p2p_ifp)) {
+			err = PTR_ERR(p2p_ifp);
+			goto fail;
+		}
+		p2p_ifp->vif = p2p_vif;
+		p2p_vif->ifp = p2p_ifp;
 	}
 
 	/* discovery interface created */

-- 
2.34.1

