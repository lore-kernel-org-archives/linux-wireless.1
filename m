Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114398;
	b=dSFSvqbletfrXl4fHdb3//9yqR7//uXKGKqa7gt13Ci664kQH4fRvTFkji+R3Zr6KZOm
	 FZ+znSx1/toBMGl5EJikoTXehqUduT74XpqQTvrhrVCCBB7261NCQYnIrdwokwTJ3Kg6Q
	 DvoVpPhNsmZWYHtqLRIXD67U9SiTv8sylMKWv9OYje/cu7fLpsWeGQJmaalI/Rx9WDp0l
	 jSv+pzXfImUyGxzEP3LPTIcUi03yvap0Odp4aW8CUiWPhc13XCHMXo3Urju/dK03Za1vz
	 6FKpoBC7po8kHdMkAOIUZePL7Ug2nZYp6mDBlnmlfKMLHHp19aJRDvgQ0976JxQ42gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
	b=HpbUKSRnMYwa90s6HnD/kC02HGMmPM0ecao/IdFheTUrq+KUqfEwFG7wXZyJcLXShhkz
	 9Gg/qpSHEZLG8aOueHJlqHaGTg32cSUOkSIAIHYiBP1T6Ow9FvzS4w4sF2Vq6jsjxN0xy
	 thUKuwaOO7ToxlRAmSLGSZsuPU/0PZG7CfqURjy9LbpiBFy+XrVlutr20epLHS2OhUwl0
	 vv4m5ytuOOmUTSlTMxERwaxcOi8qFHbZg4UyBbFMrqPZ4XPjBRWrYFDIx05tX4tPoztp3
	 aDNZPnFnpdiTkAkBkzMaZCelmW+sHWolxWYbq4KJu4eHjBJjFijDfunc4eW0vLloxNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="G1t/NHtP";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E71360A3825
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E71360A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G1t/NHtP
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so93089825e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114397; x=1796719197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
        b=G1t/NHtPmisOFJG8FMWcsLdc76By/pqEO5N5bZ/oYkzC630WOC9jurFnNNZxdVrbuG
         Ok9PmlOzX+mtoUqKvXgoy1jY72Z566hiAH96gP0MyoYPfJAi/ehr8xnRrwrdVCYELrE4
         CGjf/4+keTg/iOlh74FUBN2IQWqIQDNO6zUg6Ps6T1BAKGMmef3Y1uVjZ204FzXredO1
         gYmcYWyE6OqjUl2xkEQ9i5rxw7lXHHGdHSWQLVtiU5B4+cNNC2GAwoGXdb69IKtdIom6
         lG1xq8arrtZEgsypXCt4Gj45u+1Y8MA6xOFuogUikMzidnT08mIZU1fMHnr+6GTXIYGF
         C/oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114397; x=1796719197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
        b=lECufQMCUAtTz5CfiW6rp++QZy4TIKH+rES5Px8QFus+5qA9pvPfDBCZKCq427kh6z
         MxtJy/4t7Bn6y56blap2nmL+w4qfZKbRiL7FRh92I80c/wd9P1S4n0YQ3F343346s5Kx
         0zCPWLejYlUAWXey2LZ2Upu6WZ3qn3G4nRLaGZG1qW19oCOra7djPnCiTa+onGqGDM2n
         dXZ17hFlGlI7lfzBZejDdbtXWZMx3/f2zzlTBAjeZcLNG2pUP92FqpI9UOc86dikAMdB
         jhIilViU3Bl7W5TzjVZ49R+8kfh9VOQvsxMnS/DPqxIk+WjbIR39NOBIfcljzZTbZIem
         +tDQ==
X-Gm-Message-State: APuU4Z9F/6xvyzln23nol0vTgnbFPNUA5Xn2AfIrkyEF4YlatHUgkQRD
	jDU26McN9voxbjzjcQoE/8AooRqv6ub0m5E13WqL3JJ0fu5rxZIMAsDY+mkXgAndHsuLfY3SGgS
	gFUG0Mlw=
X-Gm-Gg: AZFdTZdmP22ps9VHvVMWAnMzs2LZVkrf35aobcI+pUsj7zBe05Q7Z6AnNYBrPy5cfqQ
	+0eQKO9SAAiVtSSfo7Vm2oQ40URnaOytRTabpdIZ23wroPx5N4aqm5qa6HCifV1XYSKDYLSBzhM
	+NzoHpaQUVnJ/s8j/ZdMKX/qfVbByzGZRKnR5ZtPFhSJrIZICZrd0BIAxWE4vmOOz5JftZywhvF
	95C/kdP+5R+DVWRKKkcng6r/YFiC8lzqwzfYSUS/EWXw9DOvzkmZE23oxgqSKDX5B6xagbGrlKO
	DMZ1LSObjUbw6CFdSGbjlYqdRlLIl2/tIK/vPkBF1S4YQNi0Js5icL09yNmFbGHJpXDYXByGRFB
	PkDhqajiT42a44Sbv0GuZ5PDHJBhr5/j8nbGpBYixJpQz3B2kJ2jTU2TX+zKYA0FkpH9i6xS8/B
	cplDDwXJnB+s0/qONjDKfS7WZuIy/pk0PC3Aotul/s961+3AVKheG67qQLr7AOGAAoIvbWKfzBc
	Fp8TUI2pZKJWlRqMXON+4mnlieGCTNZtuW1aU5CDrTDQlAaZO4Q532OQpsAfM335eqdguLIDTeT
	pA8yIEoF6egM/2jy1MZlLk0DQQc+X11Is5qz82VCRFyc9BazxSdxC4hgs0Yjs7pYOdkG8jVpk7f
	yl5IJA2jLE3JBIen2YtmLrEFNDFfIbz6p+Uu2YmQ1lIzy3WmZcOsnKabJN2KgDpM5LwG5/wQUJc
	KpBdKAtQXvdgb7hvboYkv0yx63G2uhR1v7JGZs4PnohwugQ8Ha6Vrk6yBsoQhliBqqMeI=
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id 5b1f17b1804b1-4bb8882677cmr751763395e9.7.1796114396945;
        Tue, 01 Dec 2026 00:39:56 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1569431875e9.14.2026.12.01.00.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:56 -0800 (PST)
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
Subject: [PATCH wireless-next v2 09/12] wifi: cw1200: copy platform data into per-device storage
Date: Tue,  1 Dec 2026 09:39:45 +0100
Message-ID: <20261201083948.2283803-10-arthur@aheymans.xyz>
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

Instead of pointing self->pdata directly at global_plat_data, copy it
into per-device storage in struct hwbus_priv so probe can override
device-specific parameters without mutating global state.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 4f4bd668ebd2..2f25cf0028eb 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -50,6 +50,7 @@ struct hwbus_priv {
 	struct sdio_func	*func;
 	struct cw1200_common	*core;
 	const struct cw1200_platform_data_sdio *pdata;
+	struct cw1200_platform_data_sdio pdata_storage;
 };
 
 static const struct sdio_device_id cw1200_sdio_ids[] = {
@@ -324,7 +325,8 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 
 	func->card->quirks |= MMC_QUIRK_LENIENT_FN0;
 
-	self->pdata = global_plat_data; /* FIXME */
+	self->pdata_storage = *global_plat_data;
+	self->pdata = &self->pdata_storage;
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-- 
2.56.0

