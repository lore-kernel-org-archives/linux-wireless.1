Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351550;
	b=y74fnl1JpRlZcKfI+8gsxl+NMwIygQgGuwRKj2PvnUG9EQjYaR+V4P0jgF2g90sSb9fI
	 H03syTClOdE7LCFvgHYbjzLi3F4t9CErkj4ndgAryLCoKtHE5mEhKhO8x3HSNILYGZgY5
	 yeQQYkhmQa9Zhxbh0FvEAhlT1rQqyO2wxY6CUNzlPOVImB+C3PETZ7SbCLFXBYVtTt5k1
	 ZL3H7bd8gW/un1NcC5oR8Zfte0OXAeAX/flJ0bNzrSYbprLeNbMcvaiyN3qyJq/bS8HOx
	 4DGNHZJkNkNKdo0hNr6dwuXdIF/bpdLEo4s9Lw43MaNTmi4tZrCs92+15Lykwg3snBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WhStDICouunahYMDnQEIJklMsySMIgv5M7r7odyx4rs=;
	b=3MK655qpcJ+ZMUpypOKaNhGSNXEzeJHGDo3BPcFbs/1JQNX8CoF0oAzDPP3mN2aVQ71J
	 Mf0Arxdqa0qFolFlPZQgCiARJNQfvTwpJnSf66ZZvdAckO6n2jTgzDu17Aj0ku5Uc0wbu
	 XX7GJRxQ1Uz7oWIKw0FgC9vr6x6JVDN4r+E09/bwLbXOILiHvc3yH1nH8vIdtz1iyPqzn
	 s4WN7OmtvDL0Q2eehvYuu/R0PzndYNlIP2tFGdTNAV/60XEotwf948GAfOmhOo8GEfoJv
	 oHVjTRnYQHXNZo0bjIUt97vr6qR0qowvHdlVZAEu+rzuzRndPDxIwqyZAzfT5zlcV3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CATXsb1H;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0989E606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 06:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0989E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CATXsb1H
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb6841cc91so632405a91.3
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 22:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351549; x=1798956349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhStDICouunahYMDnQEIJklMsySMIgv5M7r7odyx4rs=;
        b=CATXsb1H5eDMoobZsMJ1bTXo+6rrkf/ky5E7GBl1AVbAQF4tx8Agp8NcjeTrGgrWdy
         W+vT7mnspMnGZGg0mtXQmfrTLxV1HYhEML1ZTpajYvIP4r3e36kgzw50kbsNtfU2XE3V
         gT95aCFQ8GFxTjzdd3I2fnBxCWpVG/wL60B+dsXNL5WnBprvMkZQuYG8EnEBSK028PrN
         eLWrAwgCO8GOf2O531uOj0hoIpG5pMkNenYb4cY37JrEN8UegfP8bwVvOCO5VdvORy17
         lGjDRGxPIiuFlpg2qkRMMV3TGmFRXY41K9QbfRTMf8ufOqKKG/d4IQYngzE+CZdUnNYg
         Ao8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351549; x=1798956349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhStDICouunahYMDnQEIJklMsySMIgv5M7r7odyx4rs=;
        b=BybhkJR53bcT260YbQCiBij24076LIzJF5yd+ETtk4D6vLjknFtL/dPl0/5QHl3X8R
         SGm4HVltRXmTV5tCaLwt50U8RsI2z9ooLomQzoIBvkxWho4geZjI9ffOGRTNuCS91bah
         I3JyVRQ1uQXoL2boddlQoWml1vi1wroRY/WT4MolRE8ElfmLejmEge4i/fM3DS6cfqf2
         dc7DtGoLdNZtHdC0zwl2ivhb+FaJSPD2cJcRPYRl5QAguTUEwl1vCWNM+3j2yG3LwGMN
         YYn4n88PYG+DyWuAwlvAsQzfnys8AO4b6Ifc3WneLA6kkL8cw1AYGgs0ZRXuv+FARHsp
         +J9g==
X-Gm-Message-State: AB4q+uF1TZjHtIVgFdwnlS4IuSQa/y/sy0+OIu249VsZDpTi5i7tFTKi
	Sc5MTxbHVFaq0gQ7qeZo7Tzl1cEqL54u8wMxtJoxWADfS0kBahjtoYZf
X-Gm-Gg: AZFdTZedS4jxwHxNXvXRs5Uc1O4XTNszWWmsoR0jZlgVpNmi5pKRL5TaAf8+eVhxDQi
	45I5zAS+EKH7ylyR2HAyK1zZsDO9emdiFurc5bBAP1cCNL13rOBXfZO/NXsFTC2CZr8VtfTblx6
	ui/d/hsPO7M3E4FcdI6thKPfMBwDo14NmLDK3rZBj3JjOY0tQvcxY4ZyfHKduhIfhvrwO3Dbou7
	g7oizWNgyRWZvEC9DrDJPaxkVePIRZhNOalpbUmv/VwUvck+DyI1jEZHykgjR45z5DYo+SNgO3T
	Nx5KEMboGXIJpNbm+m+5rN2lwoM/bBTNr10G+gLoMHyCdNHLQaIYHg0m7kLNYRD+GIXUcpaNVpN
	UGnUk9Vag62E1h/zBnCOns6ZH4PaILWEnX+SxxytleJsLvVQA5+7dp+YX58ZuCJKiBOrGFHREFL
	Ow4ihJ223FjJ5rlAiYHAhws98ctKFg62s16ccY4/AnQDSsCRjeQ2xpU2O4oNN9YRqoll6BHKtGk
	TuUDvwaFAWHs9yz5y5cExDV1fPosCyVQX4nB/ZHW7yi0U5Lf9IKnRQSRMOXI+4OBz0/RyGidQbR
	YkcyPRH5kNBOGGSb5UlhDQbd5kLqOK/eNcWu2/+TvCiiqOaQqvvPEifFPhysB6Zc3vtpVcyD
X-Received: by 2002:a17:903:2284:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f77210d06cmr212194945ad.1.1798351549187;
        Sat, 26 Dec 2026 22:05:49 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626c7e8sm17716825b3a.36.2026.12.26.22.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:05:48 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] mac80211: ieee80211_chsw_switch_ctxs() looks at the wrong channel context; already-swapped pairs are driver-removed and re-added
Date: Sun, 27 Dec 2026 06:05:46 +0000
Message-ID: <20261227140507.36801188-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

Commit a1dc648aa76d ("wifi: mac80211: remove chanctx to link
back-references") replaced

	if (!list_empty(&ctx->replace_ctx->assigned_links))
		continue;

with

	if (ieee80211_chanctx_num_assigned(local, ctx) != 0)
		continue;

in ieee80211_chsw_switch_ctxs() (net/mac80211/chan.c:1884), and likewise
in the error-rollback loop (chan.c:1901). The count has to be taken on
the replaced context, ctx->replace_ctx, not on the replacement: it is
the links still assigned to the old context that decide whether the
pair may be touched here.

ieee80211_chanctx_num_assigned(local, ctx) is always 0 at this point,
because link_conf->chanctx_conf is only repointed to the replacement
later in ieee80211_vif_use_reserved_switch() (chan.c:2076, after the
ieee80211_chsw_switch_ctxs() call at chan.c:2047). The guard therefore
never skips, and every replacement pair is processed, including pairs
whose old context was already swapped in the driver by
ieee80211_chsw_switch_vifs() -> drv_switch_vif_chanctx(...,
CHANCTX_SWMODE_SWAP_CONTEXTS). That driver call already set
new_ctx->driver_present = true and old_ctx->driver_present = false
(net/mac80211/driver-ops.c:418-432), so switch_ctxs then

  - calls ieee80211_del_chanctx(local, ctx->replace_ctx), which hits
    WARN_ON(!ctx->driver_present) in drv_remove_chanctx()
    (net/mac80211/driver-ops.h:1012) and returns early, and

  - calls ieee80211_add_chanctx(local, ctx) a second time on the
    replacement context (drv_add_chanctx, driver-ops.h:988, has no
    driver_present guard). With drivers that allocate chanctx drv_priv
    in add_chanctx (e.g. iwlwifi stores a phy_ctxt id there and fails
    with -ENOSPC when out of PHY contexts) this is a second, unbalanced
    driver add. If that add fails, the error rollback (chan.c:1895-1906)
    carries the same wrong guard; from reading the code, the pairs are
    then rolled back wrongly and the channel contexts freed on the way
    out can still be in use by the driver. That part was not
    reproduced: mac80211_hwsim's add_chanctx cannot fail, so on hwsim
    the visible defect is the warning and the double add.

Reproducer
==========

Root in a QEMU guest, mac80211_hwsim only, raw netlink (no iw/hostapd
needed):

 1. HWSIM_CMD_NEW_RADIO with HWSIM_ATTR_CHANNELS=2 (real chanctx ops
    including switch_vif_chanctx with SWMODE_SWAP_CONTEXTS, and an
    iface combination limiting the radio to 2 concurrent channels).
 2. Two AP interfaces on that radio, beaconing on 2412 and 2462, so
    both channel-context slots are occupied.
 3. NL80211_CMD_CHANNEL_SWITCH on AP0 to 2462 (count 30): creating a
    third context is impossible, so ieee80211_link_reserve_chanctx()
    makes an in-place replacement reservation (chan.c:1573-1581).
 4. NL80211_CMD_CHANNEL_SWITCH on AP1 to 2462 while AP0's countdown
    runs: ieee80211_find_reservation_chanctx() attaches AP1 to the
    same reserved replacement context, as an assign-type reservation.
 5. Both countdowns end; ieee80211_vif_use_reserved_switch() runs with
    n_vifs_switch=1 and n_vifs_assign=1, so ieee80211_chsw_switch_vifs()
    swaps the pair in the driver and then ieee80211_chsw_switch_ctxs()
    processes the very same pair again.

Result on c44104f3642d (v7.4-rc3-803), KASAN + lockdep, plain hwsim:

  WARNING: net/mac80211/driver-ops.h:1012 at ieee80211_del_chanctx+0x458/0x530, CPU#0: kworker/u8:0/13
  CPU: 0 UID: 0 PID: 13 Comm: kworker/u8:0 Not tainted 7.4.0-rc3 #1 PREEMPT(lazy)
  Workqueue: events_unbound cfg80211_wiphy_work
  RIP: 0010:ieee80211_del_chanctx+0x458/0x530
  Call Trace:
   <TASK>
   ieee80211_vif_use_reserved_switch+0xff0/0x19b0
   ieee80211_link_use_reserved_context+0x206/0x320
   ieee80211_csa_finalize+0x1cb/0x14b0
   cfg80211_wiphy_work+0x218/0x510
   process_one_work+0x8ac/0x1940
   worker_thread+0x4ee/0xe70
   kthread+0x2ce/0x3b0
   ret_from_fork+0x52e/0x780
   ret_from_fork_asm+0x1a/0x30
   </TASK>

The warning is the WARN_ON(!ctx->driver_present) in drv_remove_chanctx(),
reached from the ieee80211_del_chanctx(local, ctx->replace_ctx, false) at
chan.c:1887. ieee80211_chsw_switch_ctxs() is inlined, so it does not show
by name.

With the fix below, the same sequence switches both interfaces
silently: the pair with an already-swapped old context is skipped,
exactly as before the regression.

The sibling occurrence of the same copy/paste in
ieee80211_vif_use_reserved_switch() was already fixed by de3c5142349c
("wifi: mac80211: fix channel switching code"); chan.c:1884 and
chan.c:1901 were missed. Both commits are in v6.19; master a79543c10b20
(2026-12-24) still has the two, and its net/mac80211/chan.c is identical
to the tested commit.

I can send the reproducer (a single C file, raw netlink) and the full log
if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: a1dc648aa76d ("wifi: mac80211: remove chanctx to link
 back-references")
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
