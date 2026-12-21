Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839116;
	b=I2D9XPCV0MJnayS4tUO92RtUlYwGRKIMrpsn1/tthzophA7qbEshmsKfyes5DxIUV41S
	 0OFgPdyia4JK/+ZKW6eOab1ix/BPiRmS+JcasZVw5Ro3GEGi0unjXnaxHdq2kbOhjMoBG
	 gBiMKmLVOnTntddLFZz636zpl0plN75OV3kqA9aNS3VsQAzBLSA+jSBLrBjrJSj+4e1co
	 d5cNhR24s3ZiM1g8cogr/iObL958hxFUDPvv6yp+CG5eUok1cvEuYhfGmetJHH4ltR1rK
	 VFWGQ2swfwDywfc+yX18161lheKofaQFCUgwVKVqZXOTssB/8R8ufAjIAdG/qxADbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IrdPl2mqYEa0AYBTJS5nArMKOh7kw+nYrUxwfX67rC8=;
	b=Va8iI+OrpsUStxtZBGM7tGtSWln7LX6U9vwJi/s12YPvBXiaiAIY381OBtn5gubbmMsp
	 W8urkIqsK0ghnhtfT2Vet4K2Ocd37N+gNPWiAWzUPzdxG3+Z+XC43qiIUZTAvwvaJ9XiT
	 ZoaoqRWF3deDe3U3YVi6tuUC4JHfoDaXcKzb5j3RxhRRxXUnnS9crB8coicZ1VBPw+eNQ
	 bu8uUHIrfgmrSaE1z6TO/+DrexQ1VbeU0CAq1ReVTxMcEFAuQhsnNoZCX+GOg9R1aDg5A
	 rQMTLQ5MPFXV3wu6KDieNDvt7yJ92ZFfH5n/8jad4rsNb4y7HPLhVxVE9UJTM8DmMlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDBqrLS3;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D477606A686
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 07:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D477606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDBqrLS3
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff2ea1ba5so4704f8f.3
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 23:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839115; x=1798443915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IrdPl2mqYEa0AYBTJS5nArMKOh7kw+nYrUxwfX67rC8=;
        b=CDBqrLS3QtJdgdoXpejmBkpWUhZdTuJXuCbJREJghm6/EDIgCe1l9vb8wx508GRY2w
         MGB1regh8bDgR6M+wpht74wMY5q2+lw4XAk27vFFutZKChWQRbSJ4PgOm5duIkrLFA1C
         9dAIjd/D19qoSLYn+neLfZQTcXxzaEyJJfpCL/PFBKa85FfFpqODiaD+PrqQhw4wQWNL
         XehZqJiJM8ZuOBju5AZW8blBvnyFLWvKAa/jexEhNGLHXi80HW+BmCHP4LrSIQ7EF2zR
         puFSnO7AEBZcoSURSWtBIR2qlzBj2ZasqYZ/9U1+jrt9FxfZLkXQiZzdLHBnjgnPWkcb
         tZQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839115; x=1798443915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IrdPl2mqYEa0AYBTJS5nArMKOh7kw+nYrUxwfX67rC8=;
        b=RnFAiY2St/EktDaOgqp2DKoP/9gednpbyafRKime7OffyIfqDXEa2AwyWNOzqh08Ou
         tBTqhtK6VnMNg68UG1ANHx7GOIkPPuNxcnMlIn8MQ3upd4/jqwEGCZ9X/4FhUYaFCCIx
         jLJRxODDh34SSA18xFBHzi0wFN7O2l0qfOX07c9WL+DfwGJwfG7p42Rx+wAkVSfsgnIF
         I9G14rS0w5SFoGkhd0smtKBetKOMdiHQ3qaxhkXSyBwJlWAvk8a2AQwAhl7TmBIZO904
         nKsfGchLfvsVdy2lvvp4168qIpUw0Pdw4Yr6wFsyN29m7/ub2u/C80MPDa2qYx3j6+/F
         lvnA==
X-Forwarded-Encrypted: i=1; AL+hErFTKbbiQSoFcEaPZTAgiv5YLI09UCskaCIU8Vl4HoxqXBF4v3DfLN4QNEdMdWoJVVVr68T9yXu7NIFhJq72JQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEP459NIwDfeOaw6aWpj7in01qoNagr9XdgfIrnegRB+nwcG3OR
	1Rg3KIIsni9EaaduuMlx5FViBV1Yet8AHZk5UIBFSy1SCfJ4McZapOYh
X-Gm-Gg: AZFdTZe1jAQq+3NQ+KFCEhmqEO0auhLIPcOfyDoHkXKihkLnvfkIGz8baQ2/cdKibCH
	AxD0uS8swAN0UCIjPeTTilMWdHGzBFfTsKSJUaEWICm905h4SJXltWMkSSVCSV77t3GomZNdJLi
	rK/oPPplVLLOsJrykRth31uvuEVPI4WSItNDI4yWvNNgRBvfjv3/jxiX5sUqxucGtMTrgR/ew5y
	THN5vui+l6z6Hp6OUz9moGvlD80O4c6pN7G9+KOqjL9jvZ/u9LYstX60KYK8kF76QZBDCSQJURs
	/x6eW7XMnJYO/SYfvzD2Uq90HqGu+5ATcxRfCzvt2nZl6dOK6NZqCGBtvxsjtYn4H1hXgWlEK+t
	qcRodluNgeW0yO2culWDTP278oTDk3wj14QDnVVufUxsDZpSpHGttYTcCBWl/UzaZ259UIRnlEy
	d0kssLCWovCz4voq9BFYWR4l6RST9VPdTElLwh6wTVzeV1/aAsarWJpUknDbOBwVjpiLLH9xkpx
	idCml+VQ3/MXt1J7urkRukF6gHIJR3BhYCRjODZ8LFYmIxYvoayFToWGvAjCZA2ka76EWCfcB1A
	dQ44t9uXPGbGS931VK1wb6/7gi917rdjgNF7Ttcw+TD9Ulg/SyaGP7zvwupwqk45VYhjyLBodQi
	sefROPBzGM54RehLWjw48Al8KvKAfcSUxi4AY5/LaH0wEu8BxZkx0ReB6lfH5+/LQ03/CDVCxNX
	qKKcQeqmpP7kp7B5weeGZjmlrsFue0kfG+GxM/+IdRWam6nasknKYw0m5xiDKcZFzr67z3SmGo9
	4GRJxQlVxz96z9rGah6
X-Received: by 2002:a05:600c:3e16:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdb2539ea0mr105345235e9.1.1797839114876;
        Sun, 20 Dec 2026 23:45:14 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:14 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 2/6] wifi: mwifiex: leave the current AP before authenticating with a new one
Date: Mon, 21 Dec 2026 16:45:05 +0900
Message-ID: <20261221074510.27297-3-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221074510.27297-1-antoine.pichot@gmail.com>
References: <20261221074510.27297-1-antoine.pichot@gmail.com>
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

When a laptop moves from one access point of a network to another, the
switch sometimes fails or leaves it offline for several seconds.

With host MLME, userspace can authenticate with a new AP while the
station is still connected to the old one, and mwifiex keeps the old
connection's state: its RX reorder tables drop the new AP's first EAPOL
frames as already received, and the port stays open before the new keys
are set. This patch disconnects from the old AP first, as mac80211 does
in ieee80211_mgd_auth().

Tested on a PCIe 88W8897, 80 switches with traffic: 4 failed and 18 with
dropped EAPOL frames before, none after.

Found, written and tested with an AI coding assistant (Claude Code with
Claude Opus 5.5 and Claude Fable 5.2) under my direction; I reviewed the
patch and the test results.

Fixes: 36995892c271 ("wifi: mwifiex: add host mlme for client mode")
Signed-off-by: Antoine Pichot <antoine.pichot@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/cfg80211.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index 8004401d6086..61ef682a3fd0 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -4317,6 +4317,13 @@ mwifiex_cfg80211_authenticate(struct wiphy *wiphy,
 		return -EBUSY;
 	}
 
+	/* Leave the current AP first, as mac80211 does. Otherwise its receive
+	 * reorder state drops the first EAPOL frames of the new AP, and data
+	 * is sent to the new AP before the keys are set.
+	 */
+	if (priv->media_connected && mwifiex_deauthenticate(priv, NULL))
+		return -EFAULT;
+
 	if (!priv->host_mlme_reg) {
 		priv->host_mlme_reg = true;
 		priv->mgmt_frame_mask |= HOST_MLME_MGMT_MASK;
-- 
2.56.1

