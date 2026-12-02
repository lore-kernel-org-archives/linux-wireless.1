Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207675;
	b=AONvMTGll381GnOL3cClAGIa1Cy17Wjp60rIAK+XOxzbj5iP96q73w8SgJvTv1Rwa/Z5
	 r29bJwowO/j2Y32iMuioLMUD4gTKnnaJ0dVxN4t6f5WEsqF7H1feNyp42gmkktsUEGy6w
	 SNBHP8STo+xOH/Tov9+IkplckNSJc/kcJ8B9681HD+hEFWMVBgACbIxiAvbPO33XoJ/gh
	 c34HLupGOFbxOIJrLugPAWG5Gi91sA27BryQph//TY7dqWf2IZTC443AXLtsYdgBOa+OX
	 ag+VvFTGbLsGsmUSEEOzPGDgBU2vaysCPc1bvSwRcHeKMFsIncyONk9rbspBK4oHHRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
	b=a1M2tRY3KAGgWBkfUa177EF2JjTCggquHLUd16TvsGxdaUHDJAkf+KWqlX44ZRm7ympf
	 F4BkXQkZCFdJtSgF4Rw3IhgUkGZKsY4ulhBMZ3ec3oE1tgJv/yf6aRXq11PUEKuNaIHxp
	 7jVc45pTxmFbW76S8rfypc88l6ccMB04/W5XioRcxNad7jblw0+ofrpf7iqb7+3mMDsqp
	 X89j4QP3DY0I9ukREFq09k4uEmGWgZSHo8fi/RrPLINO5VZtWQ8id5+hOdEhe3T2ukj2P
	 aA+jM/ljdfj+vsDQx5qQnmy7TE5xYyEVthqWZXLofdX7yo+LRPtASvyiQRQlLjTfsFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="kx/yM5uP";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0BF606A338
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0BF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kx/yM5uP
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so8200888f8f.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207673; x=1796812473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
        b=kx/yM5uPMuYwU7y6+noji2gigOZBcaLMKOIAPRAlybdHx3f8aRm5NRQ4ZXme5O6+ok
         IqPetv1RYAz8LduRg6CWDDYkv/0Ci64UwGV0rs/6rsquhjLROdMt3FhxLd5Ia7QBKrXc
         3BKPw7Xr/AVhRjgPRnftiguUxbvEVShlY9lCKXLkSRH79KWN0qY+uGMWXowgUYyk8ph9
         CKJn1SxYEf+HZSm2HdLUOrpmchIVrfVHbfC5itnZnj8EN+sY3IncSDyVRJiV3hKotwDO
         i4nvNFS5ATNu90BNdojNSRaa41ozNZwdP5zjHNxSjkTKAYzhn1MaNiGpM7SXm/CLbFCE
         1G4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207673; x=1796812473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
        b=eRy4jw7DViD/0udhOw7Qy/Y6UNrMfMLXmC+SrDWm4WVNuBaBbj8q9yvtW4Qi4WVh9l
         3yXX+dI0S65Y3+He2/tAcDe38DLoF7Xuzhei8qxXoaBWQC17yAM9bZEQs1gYE1j2NtB+
         4wFgd8/OCj/SR0lnNrYEqLNbiQKjCBfQT9krAPnihY559fGISlWlADjThsrIsF3p3H0Z
         M7iH4Gr1N78z1BfK/oo57XHaW6Dp9DlnwQIdA9IO8LWw0GLZNRLpLN42ni0AxY2LavCi
         sNixKIjksZ+R2zc2QBOegsRDTX9cbhjQ8LiRropZ820K1qfg1K5KGraO68V+xQYTwo3K
         yYAQ==
X-Gm-Message-State: APuU4Z80EVE4hS3SYcqNILL4cFqt4IpZJc/3LrU1W1sFVX/wu2N/YTyn
	PGNjOAU8TyUeeY7oeM87V6JCBaaogtvfBJj1MresWGL7sRbr7JsaezLAvadDJ9olEHmjD5hFkjc
	s5r3ua2g=
X-Gm-Gg: AZFdTZf/lLLyMLo3mVPBwsIsbNiBE0SxaE2n7Z/fEDpP0KUchp+j5DXXdCLLFfJXPni
	cxU90FPe4WZGtl+T/f/9PnhToQXfODx8f2T/AtUHlFvePgME1KW5E8poQKaFpnj8Dttz+aRT7+O
	J/wSU03eYsAsx2cLrlbDgn5GoA/Caj10L3+IEVOhM/Av2hcvg/JpDp3L/uwCFLJpPsO79wVr9/1
	jSURmoYQgfT2mMpTU3perGwneyslairVhCFJsDu06zpXZGRd+zdVJbOMvlx/t5IOHeBZxLbpKkp
	hsCD6mivmc9ZeG2vHCYhAERVADorMHUWFizpKF/1p6RPd2IMf0HeHOOU+i9TML54gzfIM/Wz54v
	z77wTUsIqwsm6WDuI3PRUaQkjn++uGNeXiYPkB8hIkdUDPAJGpuVvnr84GVbuuHghRYCfbWocWH
	w0G6f8P6OoQ1IVpLiizuGTCfubah7fRFaeRe7Ai/vuoxB5hcARRK3LseuWGJ2yf6VttSJSmFbn0
	bTpogAdeF1YhHL2ftFo/lmrK324wKKnK2doWp+JQ+3/MY2iNme5eKhnVSuik7ARTSTHdDcMAEZV
	tNtWwrKPS2OES9OEdIH5YDKc3D/ioJjzwfFIBsPH6KIYqKRzaNe/s5AJbFwGZ2kfdIPwGhWPcQq
	QDWWWTVknSzIS60PaGw5NnlvCUvQdYa1U2SQlWRpjcbsXc1NmCZJwh4r5PrbfKBavbUKk4u3Onb
	kSR4SXcIXVa80FmC8gplqDf68XNFz3cnmiqTey5bCPlH7FfMe+PyGge9mDd92wpY/YYg==
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr57635288f8f.41.1796207673006;
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm78474793f8f.58.2026.12.02.02.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:32 -0800 (PST)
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
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 01/12] wifi: cw1200: avoid removing the debugfs directory twice
Date: Wed,  2 Dec 2026 11:34:20 +0100
Message-ID: <20261202103431.3727508-2-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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
2.56.1

