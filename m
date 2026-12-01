Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114393;
	b=iu+A6MJpWrrI6vAE9SsIntV0Z9V6M7CBUx2zLxsTbY0q53xP0BkE/sRrXea1FwJZevIm
	 Zg+a/qMDQ3Ns+CUlXufg5tBdzXksGYWfN41x7/zbP9XdAWb4sY2GC07wID2IEQI333x6k
	 wlLBRXSyZJQWRiiGUM76lNqp+dne0Kwn9Ucz9Oswe0akudiHr39vknnRRHI2ZhqbiVyoH
	 UWk8WsfyAfIq/PnXjcMTtLrKK4oX5ppKY2mXjLTUuDGHabK8JtJOThpJgtWOo0pKyKVQh
	 kYiJzXSw15f9xiIznTJ+oKDzchffcS4ukrzZiZ99RbYBuyTGkTJ+dzc8jin9m0APJyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
	b=AfeeOECBY8zeYMBsGxdYOHbjm3q9ftxNn4nCRiITKfCgWwvdO93n2dvzvuGCAIwXqLfW
	 oeBMCzMaE7oJnHhix3KoruIbKmMzw3foCSX1eDABagL0wDWPUOrAuu+6h4E8aAP0JpyZu
	 wrbFX6TBOaSj4nBG8DFsqNNXBztopY7WZYg6+9Hjo/iZGZw882wPK5H+WY5X3m6Mzuldj
	 ttlcc4+hlGW3M9aO9/a9hw63ZoJ06xP6P4ya3JRRDLGY7q+V2u5Y8QW61pWnjgBrLCq84
	 gF+xoEKouXS+TQmCwSyx+9vhKk5eZx+7j4GQL8TVvWvXRIZQz6wn+Vz50RbMAf0OuMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SW5g2YcZ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47AB606A682
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47AB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SW5g2YcZ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so53565655e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114391; x=1796719191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
        b=SW5g2YcZ1c+s8MG5Sb2qVgXC/iPTUprN99J7ylfY2Pfsky6enkXr95emOBJ5KzVPMh
         q860WyS7mWDyxZ2UkecQ48IvgIqXSUYN3yqAKHvJYMYRP1RGJ6W43RytLWl3J9pJEyqz
         +REZTjq/3XsVPTXM0A8wJE6tgNWKFugjEaHBAvZeV9WOzoB9liBcM24pPUerxf8tEmpP
         1etmL/ZnRD9so4YRo+dBqGaLSfPBo3blzTxHFbC9KVeLDbf8pw/BAZ3kQcM3tJzau279
         yLkIBkl7YsmYHb887mO5WmJvcXBJLNBO0w/mLlqba8etFnNUSPoQ8IoB5dl3u2aOECkW
         jSIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114391; x=1796719191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
        b=toq/DLDWzby1o6C0+dhK2owaXaRZ1A1ZqRwrKy3jKH88zu5plL8Bzg57bv21WEL9xb
         Si6PmO7TmwRrl9eqbaxt8J8CRojH0Js0jeQ3lWFtuZ1OhMB6vRXUzNEQtZM6/yUQGyNQ
         UWFvtTbSJ01u7Fd0cWzc94oZldCX65z0BjbnOZD4jvJVTTjMVH6NhkrMfYkTAxrj4dPv
         KxGDglXdz+vqts79FtbvxnZnWbYlRCRYPOzUGDIvfrW/6t5HbmyJBW7YZ4tXHiPWQmVs
         PiaT7Q3Y1TL1tPCA+vfi6Q+sJJ3cVKi6uDyQXi3LqOio6W7vAcSdtigP9PDv9JerGj8J
         fzqA==
X-Gm-Message-State: APuU4Z87zMbpcGfpwgv5ok9lIs8Ahs4erImBPpEM/TNuH+OwqtUSKVIV
	toWlP2oT7RWoL6ubWGfBIel5+pMNHLwyUS9Rf4F5l7Y8unWByvlhAk49GYmbsu2kX/lRUuKL6XH
	HR4UnD+4=
X-Gm-Gg: AZFdTZfNClHHa2daqLApBaHvxfVSYlOHZL601Z0PGRMPCgD3oHpT/1Bwt0xBan6rxPj
	8VbWmh3p6etC3c3JRN2AqDOflg+zqRN8ptuTIliepm5zO9972B+i/Z/wSxpSiEDrMk0usb4xVLU
	67zDK1Tj2e0E4z6Bi4Ei7MfK0Mm66xRiW8eSM3LtSfU9SHHlIwl1iyPJBdYvWhvrCNi/KUu7ckU
	9WHUrMsw++H5zxyiyvWhZSbHqZbbkEnhgg217aDIP/huY9gmYPIM8bC4MYB4GeTJeXypnwXD6s0
	rhizoAqhU2L2lO1n/WW1dOECBVG7t3e+j/VgL8YdfhHH19nDK2dHW0NqCpx6WWiAH5nRSsEmSBi
	6kn4bCoU+zaM2ipHaz6t9MajKYs/GX9uEqAc7zJEKbtPeZGvNPxHWXY4L3YfE17d6FGbKfudkH8
	Sgsm8ImaIPJqS7n4SgTTXKKnFIsthWO23cgdZmbwVF2ZKTbShlNh+ZV6zB08Sto6P4khG6/P2Aj
	Jcoi/IVOuPhT0vfCcFqR5//+TDtmilESOc/UQ8bc+sDm5TjlA7WfJ3ONzXzvb5USyJty646c2p2
	CXvh54JntiTix2JB7ldQT1LRK9beFo/oSvlqRg8DFXw2o9n/zYLEh8/aUGs3Lvajnk85oVtvbnY
	15JC74qLTJYv0tEXkzssF971tP0pV7uycZRIQllq92rm2RijX/qSv8fGohcLXWSrw5loqVTQnLZ
	KPwcJsJZEp9yjlTZrAKKSOMh0Yzdm5rlf4Pft6pezqthVKX5TWhtqDWdu1Uh0GEt2W9A==
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bb88826937mr671370855e9.9.1796114390898;
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm914260125e9.1.2026.12.01.00.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 02/12] wifi: cw1200: check SDD element lengths before reading them
Date: Tue,  1 Dec 2026 09:39:38 +0100
Message-ID: <20261201083948.2283803-3-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

SDD elements have byte alignment. Read the PTA and reference clock
fields with get_unaligned_le16() and reject short elements instead of
using incomplete board configuration data.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/sta.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/sta.c b/drivers/net/wireless/st/cw1200/sta.c
index 5d8eaa700779..db9f0c4a07aa 100644
--- a/drivers/net/wireless/st/cw1200/sta.c
+++ b/drivers/net/wireless/st/cw1200/sta.c
@@ -11,6 +11,7 @@
 #include <linux/firmware.h>
 #include <linux/module.h>
 #include <linux/etherdevice.h>
+#include <linux/unaligned.h>
 
 #include "cw1200.h"
 #include "sta.h"
@@ -1072,28 +1073,34 @@ static int cw1200_parse_sdd_file(struct cw1200_common *priv)
 	while (p + 2 <= priv->sdd->data + priv->sdd->size) {
 		if (p + p[1] + 2 > priv->sdd->data + priv->sdd->size) {
 			pr_warn("Malformed sdd structure\n");
-			return -1;
+			return -EINVAL;
 		}
 		switch (p[0]) {
 		case SDD_PTA_CFG_ELT_ID: {
 			u16 v;
+
 			if (p[1] < 4) {
 				pr_warn("SDD_PTA_CFG_ELT_ID malformed\n");
-				ret = -1;
-				break;
+				return -EINVAL;
 			}
-			v = le16_to_cpu(*((__le16 *)(p + 2)));
+			v = get_unaligned_le16(p + 2);
 			if (!v)  /* non-zero means this is enabled */
 				break;
 
-			v = le16_to_cpu(*((__le16 *)(p + 4)));
+			v = get_unaligned_le16(p + 4);
 			priv->conf_listen_interval = (v >> 7) & 0x1F;
 			pr_debug("PTA found; Listen Interval %d\n",
 				 priv->conf_listen_interval);
 			break;
 		}
 		case SDD_REFERENCE_FREQUENCY_ELT_ID: {
-			u16 clk = le16_to_cpu(*((__le16 *)(p + 2)));
+			u16 clk;
+
+			if (p[1] < sizeof(clk)) {
+				pr_warn("SDD reference frequency malformed\n");
+				return -EINVAL;
+			}
+			clk = get_unaligned_le16(p + 2);
 			if (clk != priv->hw_refclk)
 				pr_warn("SDD file doesn't match configured refclk (%d vs %d)\n",
 					clk, priv->hw_refclk);
@@ -1147,7 +1154,12 @@ int cw1200_setup_mac(struct cw1200_common *priv)
 			pr_err("Can't load sdd file %s.\n", priv->sdd_path);
 			return ret;
 		}
-		cw1200_parse_sdd_file(priv);
+		ret = cw1200_parse_sdd_file(priv);
+		if (ret) {
+			release_firmware(priv->sdd);
+			priv->sdd = NULL;
+			return ret;
+		}
 	}
 
 	cfg.dpdData = priv->sdd->data;
-- 
2.56.0

