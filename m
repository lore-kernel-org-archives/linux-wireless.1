Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544636;
	b=EIuO1O95M3JwiJ+vjnRwdtfb19MmIwvnjxY7p9kU/d8mGhdD6ihZZVjSgPZHSGU/Gfor
	 FJyCtcDlGrbpOhWX+uyeE+hXLLS5JIMkXaEqIjeJGk9L8UXzRSfLE/jyvx/wJzJOQcu+7
	 kn5eLrurCnV9ozy1QwdGLO6oIuIYJSH/H6sVRz47gAsQb+njqw81vongIEkW+FVHEOm4K
	 aXRIapj46uT81uwvNWsnBhBBiBKHlY1g/53eXxcu39nU3Vbzj9yJKQfpoIkg/8ELPMwzl
	 LA8a/pe9w336xdgmgfvXKKFY+wiedi9yp8bhCu6BqlRrRvccnxNYjqQ845fJF4uKkjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1+eNg4uGG4WWfxqmZ3ColRTogXO9Nd+ult4VQoB+PzU=;
	b=2mMpsY73LbU4QTLdE1ES7t/oM8gQulsGyxoTasNW2Yno9as2rs59Q9PR4ZJpcZn7cxgN
	 x/QhxPJcGn7aieJimRcN2UqIby9iTOkceKm+qP6ZdlJi/wQZZo432dDfqtRoxtpH50xhh
	 VhHWPdobHFSl13yDxtsoBQSRWilo1g7sarP2oqfplrro85rNWtu9scq97WF1B0q7NuBQJ
	 GCjOntW7JP8twJf+dyfIiGeaURGQh3zsz/6B7A7VT+YfleWV+isCqbGRQZGdAe/oUmpZN
	 zdQRlZ53YeePXeB5VAgKAFHxQMA8nSHpCYg0p1pnZa+iJrqgafc9bmGdAxxgGdRHQ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSxMALkx;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F648606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F648606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSxMALkx
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce490455db2so745306a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 03:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544635; x=1799149435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1+eNg4uGG4WWfxqmZ3ColRTogXO9Nd+ult4VQoB+PzU=;
        b=PSxMALkxgUx5C4dGxnq6w8Ceds2QMZEtSJNPONaR8F/idE2olnIL6OEv/RZfa+Ydrx
         HMcTRRwM1B4OhxHG2xpht3WtFFRQdSfWNTYe+cV8WGj7oqpAUH/RGJvpzHYx937o9EIl
         V+0q9HMzPL6zoZELIqIPBW+2PT5W79YOMJQw2ARsPo9TAjanqoKPgb78omsmf748OrLE
         CMQ25xdzimWo5LCfgDYEwjN/Jqzc1OwtmqqMaLf7jn2M4Ff8LfSWFJL4HFmRSB36oe4f
         SUARvVF0fBSrJdfz+olieKZO42oKw3VJPoAgvclMK7aLguUnLmnW7xe/flJ6USbGTBIN
         Q3Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544635; x=1799149435;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1+eNg4uGG4WWfxqmZ3ColRTogXO9Nd+ult4VQoB+PzU=;
        b=dlf3LOFgDavLD5UIe9VPv+DLgM37NlAIaxj6czsVVMkejcyULPWVj59brrAgoOmdof
         hqOadrBZ7IIvN1LkWQ+AmS9yTNyFqiQan++Ux//u/1mC0jIj2CqO/Fgv7f7oX/sffCHv
         sNhr/WEEXtGQ+U+acZPG7FKBGeaNuMIvAy7WmJOGLDrk6S2DWaDwke8pBDtIBilVhKsa
         eNrA1CXYpJHCvWA+0k6+ySa53oZcdef06daCNvtk/9jDsQfuHpAPAfmruAfCSK+RdAF1
         wuc+UROFFLO/I7dVsOSwpMcXYVGOV5n/jWwRN5bkvSEx+Sz3lVr9yjE+sk2U8RiGmvoz
         Ijrg==
X-Gm-Message-State: AB4q+uGjMl6A53ihwYP8yoBNS26K/LuuTwfyGA12knS+Ks0/C5zdvgmX
	iaTQdSn+5a5gGKndgkDI9V42IgmWz0aXL6lGv/JRYC/dKgsuEVFxN5rX
X-Gm-Gg: AZFdTZcWcIu3299jFX9IjrCNQZf/uFNG5xBaZIl9d1+9s/tkSaWmNX4f3BgV3+ep43C
	VueDZ7iOgaq5CTp+a4Q5NiCbxX+p392m15gUxrTEcrcldfdZlDItF/05DRLifeCnt48HVP+Vgkk
	gKq9wkTiFj7cybptEiAYRMRhAwuOlx1lzU6yXlhcI+zJE5/b7cR/VHGoTX1C5alTcuHpeXvbbo3
	y4R33NJ9i2C+es2YkQZHIp+nMeIqWPPg0mshTvQeHHLwSQIaYNgSSjiycosRw72gXiVKh36TNgu
	2m3Fq8LSEs3I1Jz66DebCFTFX+4CEgqgCBQXXudJvkSJijwwY0/BIq+3uwXbybcYzKvdk4vZNkK
	Bi6krkqkRCJvCxzgTk2bopXi4L3TBGmPiQuh76VnfqXpxSZgZkNTNfRqHqBaLy9vE4+mcRTDmbr
	85KtuY7hi7rq2m9XRFUuswGLIHS9uJHzX/g3F1ogf3PHnNF61BiWtyy19pR+pxLcbh6x3zzPv6v
	6qX7kqDmiOH23l3EZ445MXJjel1pB6uFGEtgOXqFZbQzgKcl0/MsbsqOhab8+rM5ixYuE39WYD/
	3WsmtekpFS580ujGEgi6bg1nKGzDxsThxhpk/gj7z7RqABJnFDUNZjzm5DGGrt5HZdroR0SwtYE
	=
X-Received: by 2002:a05:6a21:608a:b0:424:fe1e:ecff with SMTP id adf61e73a8af0-4306be78e66mr15610200637.12.1798544635392;
        Tue, 29 Dec 2026 03:43:55 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm21990891a12.8.2026.12.29.03.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:55 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH wireless] wifi: mac80211: let ieee80211_prep_connection() set MLO links in assoc
Date: Tue, 29 Dec 2026 19:43:51 +0800
Message-ID: <20261229114351.695212-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

When NL80211_CMD_ASSOCIATE is issued for an MLO AP without a prior
matching authentication (!ifmgd->auth_data, so no AP STA entry exists
yet), ieee80211_mgd_assoc() calls
ieee80211_vif_set_links(sdata, BIT(assoc_link_id), 0) before calling
ieee80211_prep_connection().

Since commit eb7186bd827d ("wifi: mac80211: verify state before
connection"), ieee80211_prep_connection() checks:

  if (mlo && !have_sta &&
      WARN_ON(sdata->vif.valid_links || sdata->vif.active_links))
      return -EINVAL;

Because ieee80211_mgd_assoc() has already set valid_links and
active_links to BIT(assoc_link_id) with have_sta == NULL,
ieee80211_prep_connection() unconditionally triggers that WARN_ON and
returns -EINVAL before reaching its out_err cleanup.  Control then
jumps to err_clear in ieee80211_mgd_assoc(), which neither clears
sdata->vif.valid_links nor skips deflink notification on an MLD.  The
same valid_links leak also occurs if a secondary link fails
ieee80211_prep_channel() before ieee80211_prep_connection().  When the
interface is later stopped and removed, the leaked valid_links triggers
a second warning in drv_change_vif_links() via check_sdata_in_driver().

Let ieee80211_prep_connection() create the MLO association link itself
(as it already does for ieee80211_mgd_auth() and via
ieee80211_vif_set_links(sdata, new_links, 0)), run
ieee80211_setup_assoc_link() immediately after
ieee80211_prep_connection() succeeds, compute override only when the
link already exists from a matching authentication, and guard the
deflink cleanup in err_clear with !ieee80211_vif_is_mld(&sdata->vif)
matching ieee80211_mgd_auth().

Fixes: 81151ce462e5 ("wifi: mac80211: support MLO authentication/association with one link")
Fixes: eb7186bd827d ("wifi: mac80211: verify state before connection")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/mac80211/mlme.c | 30 ++++++++++--------------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index 7d0d459077..0211235929 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -11149,27 +11149,12 @@ int ieee80211_mgd_assoc(struct ieee80211_sub_if_data *sdata,
 
 	assoc_data->assoc_link_id = assoc_link_id;
 
-	if (req->ap_mld_addr) {
-		/* if there was no authentication, set up the link */
-		err = ieee80211_vif_set_links(sdata, BIT(assoc_link_id), 0);
-		if (err)
-			goto err_clear;
-	}
-
 	link = sdata_dereference(sdata->link[assoc_link_id], sdata);
-	if (WARN_ON(!link)) {
-		err = -EINVAL;
-		goto err_clear;
-	}
-
-	override = link->u.mgd.conn.mode !=
+	override = link &&
+		   (link->u.mgd.conn.mode !=
 			assoc_data->link[assoc_link_id].conn.mode ||
-		   link->u.mgd.conn.bw_limit !=
-			assoc_data->link[assoc_link_id].conn.bw_limit;
-	link->u.mgd.conn = assoc_data->link[assoc_link_id].conn;
-
-	ieee80211_setup_assoc_link(sdata, assoc_data, req, &link->u.mgd.conn,
-				   assoc_link_id);
+		    link->u.mgd.conn.bw_limit !=
+			assoc_data->link[assoc_link_id].conn.bw_limit);
 
 	if (WARN((sdata->vif.driver_flags & IEEE80211_VIF_SUPPORTS_UAPSD) &&
 		 ieee80211_hw_check(&local->hw, PS_NULLFUNC_STACK),
@@ -11245,6 +11230,11 @@ int ieee80211_mgd_assoc(struct ieee80211_sub_if_data *sdata,
 	if (err)
 		goto err_clear;
 
+	link = sdata_dereference(sdata->link[assoc_link_id], sdata);
+	link->u.mgd.conn = assoc_data->link[assoc_link_id].conn;
+	ieee80211_setup_assoc_link(sdata, assoc_data, req, &link->u.mgd.conn,
+				   assoc_link_id);
+
 	if (ieee80211_hw_check(&sdata->local->hw, NEED_DTIM_BEFORE_ASSOC)) {
 		const struct cfg80211_bss_ies *beacon_ies;
 
@@ -11272,7 +11262,7 @@ int ieee80211_mgd_assoc(struct ieee80211_sub_if_data *sdata,
 
 	return 0;
  err_clear:
-	if (!ifmgd->auth_data) {
+	if (!ifmgd->auth_data && !ieee80211_vif_is_mld(&sdata->vif)) {
 		eth_zero_addr(sdata->deflink.u.mgd.bssid);
 		ieee80211_link_info_change_notify(sdata, &sdata->deflink,
 						  BSS_CHANGED_BSSID);

base-commit: 8a4df7805a923c5064cfbd342a3a37816f262368
-- 
2.49.0

