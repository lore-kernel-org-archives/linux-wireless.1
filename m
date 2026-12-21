Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839122;
	b=bEFmXqMWkwQUEXXommsNDJAeyforp2wZ2Zm3By9/Qnghk6WLXTP5cpCHK6N6SnY6sKYU
	 9vWOo3ua6yPsHw7ewEqR6xF4ydqF9jOxcWH7UmsDSHQ1nWpwoHyI0WCXgv+Wekk69LJak
	 Cca8do/14nmPWmzSzEelVfQ4xF99bhnrmiAkkz6TMZ/BK3YYEwJF/e7TgYHp8vm1s1DP7
	 uZ9JanGgyZ+P0y2DUGKXkHTBQqey85EEnbWU0tfaNfn9C5SPputs8XsJR3b0NkASo1jEz
	 nK9K1yZr+J4f/fehxRgSNeA/SWhkjqB07B5voj/Wjv88Ay1WJUKgF7KN0V1yQgQbVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1bFYXTnvDkifYd7WDUhsw95oUF/6djr4LXNq9vP4k/o=;
	b=MNnEWBQkTfoNXlqWEB9GCX31yOB59rEEG6ECXhQ759ETu2b/oXs+mWsEtH/aYW7RIVwD
	 9o+/knRvnYXJ1bXnCxA+19II3ekRmGhnQbg9BESulcwg+Dvm6InH/bfLuWHwyj8SahNuC
	 kpxNHb7DaqQLxKOpTxIFwQAaZGX1ac/frX1mgd2239FG/ivtEmhXeGyccxksPKmuKrN0V
	 s5akS+4Bap3f7ooBx98On7nn7rIPSv2R0gaBn5zh6cU6iZmzaHEeaRaILayKzchlWOohx
	 Bbeo+6KwnsVBHOVr/DgMJoYUM0lp5wOiyAtQYU0aEsVshKkzUzKngrscVY0qtKLWcVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKN12ZLO;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0135606A6BB
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 07:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0135606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKN12ZLO
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so5644065e9.0
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 23:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839120; x=1798443920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1bFYXTnvDkifYd7WDUhsw95oUF/6djr4LXNq9vP4k/o=;
        b=XKN12ZLO4LxZxz85ftz77j/zY9Rl6tmE3ckJAq/gEjAXB3p/xSdHFdDfxNuJ8gyLVc
         ATgrkBhErC3lsQu2u7ulnekvanD7FEgMZtktQvFyzG3PZXZz+CideHZZ56w7cIt5Y4Y4
         L2Pwn2wlWD2p5l/kbDJydUF64MNK9SAbixRVfxjMah3B38Sy3kI7+rXNiQSD07X9eHqz
         yuaWV71i2pDUnrOb646AqZNeQqx3AQ6x6MJ6imh0Z8VgP9g+9+ynQFmYdR6jb+47pyce
         msi3Zr4qaNsrHaI7PFBH3Vxz4apzKUsI3gikQGha+qf1Om0eHbm3NieT6qxpHfnJPUzv
         ApCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839120; x=1798443920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1bFYXTnvDkifYd7WDUhsw95oUF/6djr4LXNq9vP4k/o=;
        b=xzIBG07F9K0qkNuDmPNywKpCZD0Rx87SidoEK3TLxmaj1XyscD0GF36f3IEB1Y0aT9
         j//zgJlo+NpFOSVT58roV8ofYwQNXXfUQh4xhuKot8g9+BE30penyzs/CZp7SEoWKbjX
         IR1ecCAUYEvJdpAWrUtRMvD8pU32RFNB1SB9tXOOn7lVNR+GEk7ZEyTQdlkivV/RHDTb
         CS75uGwLMFRWLidyvd3yoAwTyCAGpddZrT9y5IBvZeKAH7xmAr9xG4nhtMmxxqRQsBo1
         9Y5m22LTKMLrMVu3/X5iC/d8HEfY2tLYmOQWT93MtRX2S7XerLod0IBagCq6slCA7tDr
         J9Xw==
X-Forwarded-Encrypted: i=1; AL+hErHT9+bea/RHk9I4QH6F4P+BySDw4xT2L9lJ1EGnk91hVTBlym7aV6t+eMVHjKoYxo4FyRNx0m0/7kBFEGKWwg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHNrh4OZXObVVEfJwMH1x1Pd6frBej6dx6E034SG3dXaqd2i/rv
	sLkmNXs+u/Fhpa4ypoCn40es+UwV61L9+5L6FiYIWyB2VxYY8itZ169q9fZ+znAs8p4=
X-Gm-Gg: AZFdTZcQ2nOhtt9euSGH6gEiJ79aOQP9TGkAlrC/ezUcmkFrSkWozSXYYP9gxORLNeA
	JgacRSGC5Kp7Xzu8FyXKPZzDmH1L9g/zKTaqFvaRf1okIYDs+yNCQTEbINjEZFKMRr85mUPCBvI
	A7yRdVblhEc3xP5U3WOUHE1vUhkqMjYcp9cuJGqM27fnAail/QwTP9QimL8wKggqHyyvq3kqToX
	MQHhff5hhHoVjWi+0dxdx56pGVNf1OsPt0G7Oy2VUQR/0WRa6+pO/dMcj9XREM4qH89tD5dmdEI
	a5gT71lexH3tsTwouB6J5tTPuwLFoefGvxmvx4utycpagyAVxWepgijhgPYOnhnZmDo5V/xiDHb
	Fu0IFW32QDbOqCqQL7tqul/ioE412SGlwKTIPoenjptcPp7oil548MsRH+tcLSiOput2dGcCeXv
	NJwiQXv8oUP4hvXrXF2dR5pkhgSIqXFy8HWatHyySpDDzvJnHiDM82+akEbek0WUCtexRG/Qult
	ZMIOquRJW4JjxjvsL4dZVNx8h4F8cvdXpOLkGLEiBqLTC2XBNWNMOS3aTkN4vFFjI6Z3hJMHgM6
	IbQ/4ZYh7XdapnG72Qh6Q9CU/spPbddKziMBVBu7H7Yei2gMuunwPTpQjjngdLq6OQF1vOJ4enO
	XeTRHSxVHbPw/TT5RJ5y0GkJfUHO9IjrJJ62eBcHmX3elvaKzw3nH9fyEcfraCLLZCpyPr/OrLH
	Eh+eJ2WRCp4+hOeOEv5H8XRVvWp9/5w3XPAG80u/I5d/lIIC2mFxLb5b/Lm3q6LNhmztGFyTPj7
	rIKV+OZG9Reky99Ei9J
X-Received: by 2002:a05:600c:8b18:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdb2533637mr103266965e9.1.1797839120084;
        Sun, 20 Dec 2026 23:45:20 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:19 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 6/6] wifi: mwifiex: pcie: enable host MLME on 88W8897
Date: Mon, 21 Dec 2026 16:45:09 +0900
Message-ID: <20261221074510.27297-7-antoine.pichot@gmail.com>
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

Laptops with the Marvell 88W8897, such as several Microsoft Surface
models, cannot connect to a network that accepts only WPA3 because their
firmware cannot do the WPA3 login (SAE). This patch enables host MLME on
the 88W8897, so that wpa_supplicant does it. As on the other chips, it
is used only when the firmware reports key API v2.

This patch depends on "wifi: mwifiex: fix host MLME STA disconnect
handling" (Link below): without it, the driver stalled for 10 to 61 s in
7 of 14 disconnections by the AP.

Tested on a Surface Book 2, firmware 15.68.19.p21: WPA2, WPA2/WPA3 and
WPA3 networks and hotspots, roaming, suspend.

Found, written and tested with an AI coding assistant (Claude Code with
Claude Opus 5.5 and Claude Fable 5.2) under my direction; I reviewed the
patch and the test results.

Link: https://lore.kernel.org/linux-wireless/20261208-mwifiex-host-mlme-fixes-v1-6-ed6d16639549@gmail.com/
Signed-off-by: Antoine Pichot <antoine.pichot@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/pcie.c | 3 +++
 drivers/net/wireless/marvell/mwifiex/pcie.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/pcie.c b/drivers/net/wireless/marvell/mwifiex/pcie.c
index ba3b711278f5..359d8025bb3b 100644
--- a/drivers/net/wireless/marvell/mwifiex/pcie.c
+++ b/drivers/net/wireless/marvell/mwifiex/pcie.c
@@ -160,6 +160,7 @@ static const struct mwifiex_pcie_device mwifiex_pcie8897 = {
 	.mem_type_mapping_tbl = mem_type_mapping_tbl_w8897,
 	.num_mem_types = ARRAY_SIZE(mem_type_mapping_tbl_w8897),
 	.can_ext_scan = true,
+	.host_mlme = true,
 };
 
 static const struct mwifiex_pcie_device mwifiex_pcie8997 = {
@@ -399,6 +400,7 @@ static int mwifiex_pcie_probe(struct pci_dev *pdev,
 		card->pcie.mem_type_mapping_tbl = data->mem_type_mapping_tbl;
 		card->pcie.num_mem_types = data->num_mem_types;
 		card->pcie.can_ext_scan = data->can_ext_scan;
+		card->pcie.host_mlme = data->host_mlme;
 		INIT_WORK(&card->work, mwifiex_pcie_work);
 	}
 
@@ -3174,6 +3176,7 @@ static int mwifiex_register_dev(struct mwifiex_adapter *adapter)
 	adapter->mem_type_mapping_tbl = card->pcie.mem_type_mapping_tbl;
 	adapter->num_mem_types = card->pcie.num_mem_types;
 	adapter->ext_scan = card->pcie.can_ext_scan;
+	adapter->host_mlme_enabled = card->pcie.host_mlme;
 	mwifiex_pcie_get_fw_name(adapter);
 
 	return 0;
diff --git a/drivers/net/wireless/marvell/mwifiex/pcie.h b/drivers/net/wireless/marvell/mwifiex/pcie.h
index de901b3b59ad..0e3db47de9fd 100644
--- a/drivers/net/wireless/marvell/mwifiex/pcie.h
+++ b/drivers/net/wireless/marvell/mwifiex/pcie.h
@@ -154,6 +154,7 @@ struct mwifiex_pcie_device {
 	struct memory_type_mapping *mem_type_mapping_tbl;
 	u8 num_mem_types;
 	bool can_ext_scan;
+	bool host_mlme;
 };
 
 struct mwifiex_evt_buf_desc {
-- 
2.56.1

