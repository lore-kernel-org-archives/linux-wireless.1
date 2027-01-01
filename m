Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770248;
	b=1XsmJsIvYC1RyLVI2ewyNv5mQxWmZ90Ub/PFn0L60kSMCUPTknr71X/SgaY8nk/HRepK
	 S+cSLEtHHC1ScV/BBnvn8RRVtZaDJnlmDpOTijpUz+6k7Zmnp439VqWivp+zw8fFYnsc+
	 qY5Ure6EzZ/itlPT9q2ZyOzY3lCmpEWbK4c6lWyEkVf8fdBRASpZr5+9TXBUm1ddSHs+w
	 FTEbcn6Cl87e0gSqX7PLTdQLbvepGSWqlzkDUaGkK99gID/KfJ+gMsFoPRSuIcNpWATht
	 fN7Zrk2ObPm//V6dgsOjII70Mr1P82WgmRilg1B4Yp9xLm4xuUjmuk429DIPHIfccnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GPCqNPXVPfpy2nAPh3MmB2C9njWalEOvXjVCUUOorcI=;
	b=AjZ4HJeZz6XMty+MlX3Ps3Ifw/m6IW/IatDr8P51Aguu9GIrHiu3B3cNpa1kpJZHzuh5
	 8moL9X8wepajQ5gyIwFnxzgPg3ihHMw6pdL6HV4+Q5Wob38j8H3BMZJphPC14NzHrOBqX
	 Sc2R3O2OzII61aPUtctFj9+OLdFOMYQN827xOKDn8ekyyYFIiomGhNWpoNim6/hw7v12D
	 aLJ+x+8D2RVGjVh4mGxzon9bGLZ7yPAzNYzJG1xgDIZvWXohm9Vuox0blSbo8KKxLWME6
	 C5c9Jx4IFCAvhXHAnExr+55K85tAFgL5AykVy62dmwJOYiD4RZgaOb/3nzJB4D21Dzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSbib1bd;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D1A606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 02:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSbib1bd
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb70efaa29so1304121a91.1
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 18:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798770247; x=1799375047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GPCqNPXVPfpy2nAPh3MmB2C9njWalEOvXjVCUUOorcI=;
        b=OSbib1bdnzCO7lIUzyg8vZBBG9cnnoXKT2AAqaxBeDnCLeQW6+6yBuWkuf2nolHmR2
         F7TXYlErOb1s91sN3ygmWqMVQt+zOPOIbqLfe9AhD83p3O9XBXt/SL5h/mLE6FPt8NY/
         KmDsOmDgHY7V3dA866RHhqeQulXNhSUZn+2JJOL6Itz7UyD8LnVBXiQ5VKw9gt15oWk9
         hOpWFjDEniVt2lfNrrCAS6V968gODqkoSWkduY2iKO8EZy7YdJFFyt9PT27Sw9dUzbLp
         QWlVyel42/3rSzY+h5JaU7ZlPMwHjK6K7ggrHEJRymR8FoQ/1hVv2aepcJiuEyWFe++o
         2yPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798770247; x=1799375047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GPCqNPXVPfpy2nAPh3MmB2C9njWalEOvXjVCUUOorcI=;
        b=Rpu283vp7vNdRoLOoDS2G4L+RxO6CpjISDSGbG21uFlcFd+A9xMp1eQ+fTrzUu2mVV
         aq/RWBX8V60fCH/jferLez5DgbTbklOpbQebaVPoZudsQPxhnfPOtlETjdNh6SaYZJ6E
         PeZ7GlE470WjrRZA1MqosmG4tNt7p3vcCAPv3HSQGSHLNRd1QB1fZrUoKmgb4gpYrw6L
         FnEnwQcbNtmOLHwgG83aqOg+ZKKA9LGDlXxu3fBP/59AeTMbMwxyEM/pySFxV5SyF/Lr
         A2BgdgVJRCMFKu4pBAkc1UNMJzUUV3UHNyDgSkX6zMpAM9GJyYUyxCn+iSdaxTk3gxO2
         eynA==
X-Forwarded-Encrypted: i=1; AL+hErGmR6nmD9zU/cS1zxrz62mB+QOL+yPL8lw9YE2y7rSnTunGA8pxT77XUkIbqL3qCd+9KSkf/u0EBW8CRt5liA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXKTbwcnQRIF8SjypeQKWPqz6Ii5uRLv8MjZc3U4UpbyDv2PVE
	TVEYWGi6OOR4bFmVF+YTFjLlTB1Xff7hFuRKtzQRSt2vW3GQMTLNDq5Z
X-Gm-Gg: AZFdTZfi7F8rbqtqIBRq9jY29E8DeeGWiYuq8Oo/Vpd+LlFkVswZJTNb68f2OwshkF5
	9qUx80Sa73hnnBnznwSKBus6R6N+eHjhlE0AqFsNhvGDgyOCZPfjfdFs8ov8eLtiJtTu1UQDvOK
	G+AHuvLTAWn2KMiGXO7Az/ZJBWcy42dsnifcAWaYXSY0NzPABySXXFxx5+PlaqakueUt7GvI1IC
	sH/1WkRJDAPmm93Oyp78aNfnsW+wrnjj/gXWKUuwAL809J8wWwpxyKRK999i+n8SnWlpSh405yb
	YvpWhu70SDwjFpZgiYCRYsck4Epa1NF/nnutI90RPuC4bj2ZcNENs/2j2rfFM75K3pSh1eLdIxl
	tLVsQlbf3QCJZuJb+wtijCvKmxYmPnd14+zto2t0ZMNvxU/Vje8m9bOaWRz0EOOtW7aO0qfphsm
	3AK5r8QRpGplUwSfkYqVsMslTyjnqlAiwnfqhhpmPeaMiXfhNHvxkqESERDbP/6BRA3a/hu5QVp
	5573dl/JaERzr94KEwMNYc8kVZOUBcYTUBHtsW9K1eJb+VJ7zrGiR5UYTrBHtBXFSC40Jif4RuQ
	wCAYaUFcR3mVVLWk/5tcjmjLlOJTldFwgE3cR36naNQlsmw/sJ7QKwRaXxieqoTnvN4VX4I=
X-Received: by 2002:a17:90b:4b0d:b0:3bb:885b:cdde with SMTP id 98e67ed59e1d1-3bbbb459400mr41373499a91.4.1798770246719;
        Thu, 31 Dec 2026 18:24:06 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb71eab5csm8305096a91.0.2026.12.31.18.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 18:24:06 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Junzhe Yu <junzheyu1@gmail.com>,
	linux-wireless@vger.kernel.org,
	Imre Kaloz <kaloz@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: mac80211: check the replaced context in ieee80211_chsw_switch_ctxs()
Date: Fri,  1 Jan 2027 02:24:03 +0000
Message-ID: <20270101022403.1426-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227140507.36801188-1-junzheyu1@gmail.com>
References: <20261227140507.36801188-1-junzheyu1@gmail.com> <20261231170758.5067-1-kaloz@kernel.org>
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

Commit a1dc648aa76d ("wifi: mac80211: remove chanctx to link
back-references") turned

	if (!list_empty(&ctx->replace_ctx->assigned_links))
		continue;

into

	if (ieee80211_chanctx_num_assigned(local, ctx) != 0)
		continue;

in ieee80211_chsw_switch_ctxs() and its error-rollback loop. The count
has to be taken on ctx->replace_ctx: it is the links still assigned to
the old context that decide whether the pair may be touched here.

At this point link_conf->chanctx_conf has not been repointed to the
replacement yet (that happens later in ieee80211_vif_use_reserved_switch()),
so the count taken on ctx is always 0 and the guard never skips. Every
replacement pair is then processed, including pairs whose old context
ieee80211_chsw_switch_vifs() already swapped in the driver with
CHANCTX_SWMODE_SWAP_CONTEXTS. For those, drv_switch_vif_chanctx() has
set new_ctx->driver_present = true and old_ctx->driver_present = false,
so switch_ctxs

  - calls ieee80211_del_chanctx() on the old context, which hits
    WARN_ON(!ctx->driver_present) in drv_remove_chanctx() and returns
    early, and

  - calls ieee80211_add_chanctx() a second time on the replacement,
    which has no driver_present guard; drivers that allocate chanctx
    drv_priv there get an unbalanced second add.

Reproduced with mac80211_hwsim (HWSIM_ATTR_CHANNELS=2, two APs on
different channels, a channel switch of both to the same third channel so
that the reserved context carries one switch and one assign):

  WARNING: net/mac80211/driver-ops.h:1012 at ieee80211_del_chanctx+0x458/0x530
  RIP: ieee80211_del_chanctx
  Call Trace:
   ieee80211_vif_use_reserved_switch
   ieee80211_link_use_reserved_context
   ieee80211_csa_finalize
   cfg80211_wiphy_work

With this, the sequence switches both interfaces silently, as before
the regression. The sibling occurrence of the same change in
ieee80211_vif_use_reserved_switch() was already fixed by de3c5142349c;
these two were missed.

Link: https://lore.kernel.org/linux-wireless/20261227140507.36801188-1-junzheyu1@gmail.com/
Fixes: a1dc648aa76d ("wifi: mac80211: remove chanctx to link back-references")
Cc: stable@vger.kernel.org
Tested-by: Imre Kaloz <kaloz@kernel.org>
Signed-off-by: Junzhe Yu <junzheyu1@gmail.com>
---
 net/mac80211/chan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/chan.c b/net/mac80211/chan.c
index 9cba795..407d7f4 100644
--- a/net/mac80211/chan.c
+++ b/net/mac80211/chan.c
@@ -1881,7 +1881,7 @@ static int ieee80211_chsw_switch_ctxs(struct ieee80211_local *local)
 		if (ctx->replace_state != IEEE80211_CHANCTX_REPLACES_OTHER)
 			continue;
 
-		if (ieee80211_chanctx_num_assigned(local, ctx) != 0)
+		if (ieee80211_chanctx_num_assigned(local, ctx->replace_ctx) != 0)
 			continue;
 
 		ieee80211_del_chanctx(local, ctx->replace_ctx, false);
@@ -1898,7 +1898,7 @@ err:
 		if (ctx->replace_state != IEEE80211_CHANCTX_REPLACES_OTHER)
 			continue;
 
-		if (ieee80211_chanctx_num_assigned(local, ctx) != 0)
+		if (ieee80211_chanctx_num_assigned(local, ctx->replace_ctx) != 0)
 			continue;
 
 		ieee80211_del_chanctx(local, ctx, false);
-- 
2.53.0

