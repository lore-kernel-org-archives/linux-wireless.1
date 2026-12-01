Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114392;
	b=yOVMZu5oiWwOej6zdIXMd3zkdy1ZX3IgxfOKf6t4X6te52kOPAOhLPVrNeMLqDgmkql/
	 HtO27oWs9xAylLCk1tJsq9iARNSOFenhD0RybQCn++jl/u5Uso2Q1TfJoCyJwvzcDPWUd
	 D51NyyWlX8bJ/qOZ+Ll0aBa4hp2WVB//z+J3FdTMdtsANaYRf8NwriJVNaKUQmt0wDVjz
	 cU6474T9t1lkncy5F3PPmcKXGHRkgoPvvH76H9XEBq4ssgbDJFB+aBQR7NJ1d1rVciLH5
	 Znc3Pp4bdYBG+ZXJ4nsmyAGkULsyQo1ZhOLVwneNA+JqTtSyOV5Ue8IgWdU0ezqE7Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
	b=HbTD5bkSUFNr8l6GVSKrSiYEdLmRXAZ5GVVvL6M1rpU68m2botNvDaMY3I2ugvGgYOBk
	 Qs3dkhhPTgBXroT8rd3NTagmQ1nX7oYLcW+SWVXpDz3M/q6qtZeWB23b8kDBJZM9jU/fL
	 U1B9Wf+ohiI7VXhKGC6CBBzWc7pIk3HvSZSBWpx0MK8YHU+WH0hJYQUCGDyO7iwV0gp1o
	 90hBaAQF0/pc9pMKf/Q3X2vAKSjEqJFcANFry9F3J61BfbAJEYyvPso+hyTX6Z8ewFds5
	 OE6nQg1fv2e8SNZDp/qYFraibcIP5qIUJocFgPXnrNGWPPfTurPy36hNKQ/h7TcR+mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gIUDKXnr;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C11606A32D
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C11606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gIUDKXnr
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5072326f8f.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114390; x=1796719190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
        b=gIUDKXnrg7E1s/fW/zBdxTe2KV9ibLx5uG2ogN860w3J0YgkiMM6lfl6zF0Qn8dsx8
         FKouvOYci3ckMJtfa6m/1Sazr4JWNPO1534ZZakjz6YFdOrK4GBHjNAVRhR1s/rCSTU/
         UFobTxQTprsOpD8xlCzqBhuxblbpx/SydU/uqhmvh0cpee04ndxuwjbEK5Ro18q31Nlc
         Xfh/zFa0+Yyh7LZM/KQhuMT7X9AvgQQj1WmDjzmq9j9KChLr7pc9Ysz+wmdTaW4IjEvV
         JYFcoE1GDS1kBLRsvBBFRadh/ZhwJXVN5F8GtnLc2dp72t1z55ylbfV5NKz+VSz3vhIV
         pYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114390; x=1796719190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
        b=tnnmaY5+KC5WGNg4iJ3XZEU7XWdp6axvWzq0vqpW+Va6Bu7ztY7CR3iTpc8QmUram2
         53Pizn8LO/25MEvXHjab/vcW7d9VnzGq3bvfyK64PRUbtEqF4FaHMIB2FN5PmeHD7CjA
         kSUUpV5yo+2e1xUcjrdMGq5mRsfpqQo0g4iTQtJFdKpSUwM2tP6l90p0n2xIpDcjqIKx
         wGBIUUwN8quKZ/S07wqfkOF8IHvB/QqUcYRE3y3x1MNKJfG0L/ewrIrBokd4jAnlg5A/
         SvRFj607RycZTljM48Z3koKdWfxDIgCiduy9KL2CycQ8MGfGXjmBpMuQ1C7Vqy2Iexnc
         2rTQ==
X-Gm-Message-State: APuU4Z/1qxZ5f4s37zhFS5toT5Gurb3LkIPqfrCrkASoNYvT5AZ++bgM
	OBTNyZXkw3HIGMthLDkm642cS4aoOsnZhavH2VcyeU9MLZMBy/SyNUqh/9OeJb5/gPAelch81wo
	BQ8wX22w=
X-Gm-Gg: AZFdTZdFi9rqt792uvgVHB9Hbs3D9BcTPRwIA2lqdDhnuqCOBtJVEsrSjspZAs1w90K
	ntZv6FAHQqGmXr0c8T6/SR4k41hA00qQguOj/PyDCzkwaADn9dAw/bw3cYx+ad2Yj6Mc/klLBux
	lPxbxbLiSYh9pSscATWcYd4oESpFsRLMnHfV2+ysXk37d1oZn9woz+H9MtcQ2l2mIAdqV6jJO1q
	6SLg/k97w1CuNs32Sn1g/H1QsqpXGlaWCviRHjRq2YBjqW6vLXGcbV9odQeUBK8fwRHzVefzH+c
	6ymLHC+ueEmlf5JSBLwKwHDtcqzG485YE7ncjUpxuHj688b/tyXwhJ05uFhGSyTJLOe/iR+CVWC
	iM5VBpnhTfcROYvpdxlLOKF/uq2tzcBxbyX4YpUEO+RVbKWVg8gNvTyG53ej3reZrGdqjmZ4L2i
	YNlwKHcD5OmnrjzEgNZPndwuadC4d0mSr7E4pJliTUPOQERBXubmHhzs/vxGF08D7BSwivcr0oz
	zj6h/J0dB5H3rmjyseXzJSS3Oh43KZ+L7/8cNp0ZAbUBV8BxlEvPKzJEtKv/AMT37A/VOoRG9oF
	zxo1fgIWdyy9IdPqmTspacMPaJ+oxuCZ+HqHxYZAtOHJBrPfPNMsapLxu7HfTOeYFXwsQh+VSAy
	rRjklR3rBXt6ZaG63QrRRzGC53w60qQsB/mG5kfG8/5kVt/pHlJ3klmPbweqE8CQ1NM+tx03jpd
	n2g723NceosROrCIlYlyMXqeclro9ysAKqQdh33hbqxOD/5itBiseS3K+fG47Qt19oDQ==
X-Received: by 2002:a05:6000:2382:b0:4c6:5d10:b9f0 with SMTP id ffacd0b85a97d-4c8dd42313amr5059218f8f.14.1796114390130;
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm68859767f8f.1.2026.12.01.00.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:49 -0800 (PST)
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
Subject: [PATCH wireless-next v2 01/12] wifi: cw1200: avoid removing the debugfs directory twice
Date: Tue,  1 Dec 2026 09:39:37 +0100
Message-ID: <20261201083948.2283803-2-arthur@aheymans.xyz>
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

Unregistering the wiphy removes its cw1200 debugfs directory. On SDIO
unbind, cw1200_debug_release() then tries to remove the stale dentry.
Leave directory removal to the wiphy and free the counters as before.

Fixes: fa8eeae10257 ("cw1200: Remove "ITP" debug subsystem.")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/debug.c | 19 ++++++++-----------
 drivers/net/wireless/st/cw1200/debug.h |  1 -
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/debug.c b/drivers/net/wireless/st/cw1200/debug.c
index 7dad6d3ba239..6b8b6ca35103 100644
--- a/drivers/net/wireless/st/cw1200/debug.c
+++ b/drivers/net/wireless/st/cw1200/debug.c
@@ -359,19 +359,20 @@ static const struct file_operations fops_wsm_dumps = {
 
 int cw1200_debug_init(struct cw1200_common *priv)
 {
+	struct dentry *dir;
 	int ret = -ENOMEM;
 	struct cw1200_debug_priv *d = kzalloc_obj(struct cw1200_debug_priv);
 	priv->debug = d;
 	if (!d)
 		return ret;
 
-	d->debugfs_phy = debugfs_create_dir("cw1200",
-					    priv->hw->wiphy->debugfsdir);
-	debugfs_create_file("status", 0400, d->debugfs_phy, priv,
+	/* wiphy_unregister() removes the whole subtree. */
+	dir = debugfs_create_dir("cw1200", priv->hw->wiphy->debugfsdir);
+	debugfs_create_file("status", 0400, dir, priv,
 			    &cw1200_status_fops);
-	debugfs_create_file("counters", 0400, d->debugfs_phy, priv,
+	debugfs_create_file("counters", 0400, dir, priv,
 			    &cw1200_counters_fops);
-	debugfs_create_file("wsm_dumps", 0200, d->debugfs_phy, priv,
+	debugfs_create_file("wsm_dumps", 0200, dir, priv,
 			    &fops_wsm_dumps);
 
 	return 0;
@@ -379,10 +380,6 @@ int cw1200_debug_init(struct cw1200_common *priv)
 
 void cw1200_debug_release(struct cw1200_common *priv)
 {
-	struct cw1200_debug_priv *d = priv->debug;
-	if (d) {
-		debugfs_remove_recursive(d->debugfs_phy);
-		priv->debug = NULL;
-		kfree(d);
-	}
+	kfree(priv->debug);
+	priv->debug = NULL;
 }
diff --git a/drivers/net/wireless/st/cw1200/debug.h b/drivers/net/wireless/st/cw1200/debug.h
index 80bc1567533a..339a375b4c18 100644
--- a/drivers/net/wireless/st/cw1200/debug.h
+++ b/drivers/net/wireless/st/cw1200/debug.h
@@ -10,7 +10,6 @@
 #define CW1200_DEBUG_H_INCLUDED
 
 struct cw1200_debug_priv {
-	struct dentry *debugfs_phy;
 	int tx;
 	int tx_agg;
 	int rx;
-- 
2.56.0

