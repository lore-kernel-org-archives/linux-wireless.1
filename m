Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698408;
	b=PGrZZOcOwnRKSEPrVmSnl0e9MEK6y7OX9TXI+/mqxnUmhn/GPjal3rBCN2MWEfM5fepE
	 jbyC+3bXf6X3KwMqAg+4K7D4Vrhog7p8mli+p39tEhPb5h6sEEPzzb8DUjELSfoJgZNVx
	 h9wZ8UfMMUJuPxTyB1zQnbCw8DWqn0CIWoqMfIgYu2AnViZuy6I9mBnz63OwA4lzYsLl1
	 545ZOWfUOYn+CZt+Xio9EMNIds5M1R5WElci+mnCyyJQ5TlqJZ92hCUtKe9d7j7HYrkLw
	 8vdizHA9oMPqsZcN7f7H5EJklEpecrdHAjn3YeGrj31twvzYrppz+ubN79xE4JSm8bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BsBCYGQeMSSHNsrCnz6Bg1Z6vwS5QSE0PAWb8d3teOc=;
	b=S8M0Wr/KgxrjDHcvg5tBbN8HLaDTMSCZs06U/Kuls+kpXpLrMEnPdtJ5tgPCyBu1QuFx
	 Znz/R4Lz+Jl2c6eHJlI98a3ZfNXZwfaVvDOcSxqyeKcFfcP5ff7Mu7txDLBtPUaEOk5+Q
	 h/4vD21FDlxctzvDiUO+s8i2YijBqkOyHmP26ZmamSUhQm9WMYOR12Rj4LGDrpXr3Xb3E
	 JsVMs14PRH/vA6jai7tVyoRlGtNUCK/Ll3rWYebMWou2cEfCFBEomJXU6Srk26X5blxZB
	 k+7gqghaopswFaLvwcVhn3wN9uQv66cdpljF57nhk21ws7WGL+exVnS5bpF71SYne0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn70XEnh;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5A1606A33A
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 16:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5A1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn70XEnh
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f59c999af7so1997105ad.2
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 08:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698407; x=1798303207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BsBCYGQeMSSHNsrCnz6Bg1Z6vwS5QSE0PAWb8d3teOc=;
        b=Dn70XEnh4ZGaediGqj/KUME6bYNPCWLStYUA1jgz96ox7RoritPZoNmQ6k/2/k5LhJ
         DUysbePPC/LsxtFIQHrDvsLM9erXEWxSK+3q52+WrpegS05MQ077m5ifO5nP9Dy8a1Z9
         v0oNIccTHwnJHx/SWpJpihaPLMoBV2N2NgKQk1nCHNE7bYmuTOHAuDkjMS0OOec75noU
         IdFTYgWVLdBnI2K8WJrusSIygcEj80e/N9TxzPcAhNp3MeoY+I1YcXP7a+me5fGS8hUC
         1p4l5S8Q4xL1nY2aXL3geL9772+FD/JCp28EyRHqg53MJm2BfjtksM0LshZgCl5GdlV0
         BZBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698407; x=1798303207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BsBCYGQeMSSHNsrCnz6Bg1Z6vwS5QSE0PAWb8d3teOc=;
        b=Omrqwj2w+xkX8Y5zjPsfgWyP1O6QHXtH8s+irlzwYxB7g9kU5MHdEQXcnYtw0T+0FY
         N2kxX1DIUnyPKVqIBh6KHPLFiV0ehZ66a5DaPfzG2vBSUhBP0iuswySNJL2yXQDqmTJn
         K6P97lZ9mRC+/Y9WRJRbAafZVGgbUYGE0oBCpSGLOMDCGPjXp0xQY9K8ZjAktLHSVE5T
         zzTfIPu2CZ8wfbm+mWe/s33JSmW9ZkTVUTRDDG8VASeSFIHH8HYq6I1t5YXGoOIh58/x
         rWc7nRAAZcwfeHAoS21f27yEsU7m5eclqg8lFUwy70o9T/GcFWvZcaAyurzUBjv+TKx9
         b+nw==
X-Gm-Message-State: AB4q+uHe5/6iPI3wWrczVaa8lV0re9+yaR+LAWZLb38uXnvEeR9C/RX9
	pTZQoTqhFDzS8EyTDbH1BGPbD9vlC9slt/tHKk0M4I1ZcynTvgaYf939
X-Gm-Gg: AZFdTZfUk0jsi68ETcWkszwxpKu94KX/Fa+oJHNdcYkK1tYEponvYgjdoVIdSOHGdzB
	4aNmediZHElHYZm+XaZ2nFm/6N5YDto8Y1Hleaj6W81WocPM6feo6NC1ogpQQAJsuq03uX9+9hQ
	J6cTd30I7bFwuVdOqwAUTI2yg/m1EsniFfs6IR2jfVWt8lT5q3gQqD93MPqnDe038RSJCcmgHPa
	DwWM6i3tWVRJk2jASkeEPUnunhwRejODK4byBXFPl949c6uJQfIgobjqoGTbNfmF2XlxyY95+rR
	d5GJrqpn9r/Y92X34CI5HV4BlDOgfHRkXgl+6Kq8FMwgfnpQ1hOn296VeUF0Xy87QUWcLvN8WiO
	4lV60+E+jT5MIe0nVHs2HGOYX1Oz2TgwRFMPpbTGeONlT2Z27mrhnom+0BGJ+GEWBD/Q0a88J2e
	E8dUkYQjR9hkNZYEz+W2pgtjj/1hLTkJExREl7d87IwI8PDX5y4PlRR+KFjlhsCDQjIIAddTEYh
	8wEFPSkm2fctaZ/WSWw9W055PmJvLq3VD1IkSPzYzQON62iQaLzezycN258KYLylK4hUIc8spJi
	8nRFO4LZgnITWy2/gY880y8vJrlbRCb7D1k3MY4So6uf/d68defBwsTYN8lCZaqK78/5eWYGt5Y
	UEnNkaoof0VkZdvhIwZ8S
X-Received: by 2002:a17:902:cf0f:b0:2f4:984d:5757 with SMTP id d9443c01a7336-2f58cb2feb5mr16610705ad.2.1797698407395;
        Sat, 19 Dec 2026 08:40:07 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm1723955ad.39.2026.12.19.08.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:06 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH wireless 3/3] wifi: mac80211: pass actual removed links to cfg80211_links_removed()
Date: Sun, 20 Dec 2026 00:39:58 +0800
Message-ID: <ae14e277f4abf9c89db0729b79fa2d0ffa30a70d.1797697005.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1797697005.git.zong.carry@gmail.com>
References: <cover.1797697005.git.zong.carry@gmail.com>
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

When an AP advertises link removal in a beacon Reconfiguration ML
element, ieee80211_ml_reconfiguration() stores the mask in
sdata->u.mgd.removed_links and arms ml_reconf_work.  If userspace
locally removes a subset of those links via
NL80211_CMD_ASSOC_MLO_RECONF before ml_reconf_work fires,
ieee80211_mgd_assoc_ml_reconf() removes them from mac80211 and
cfg80211 without pruning sdata->u.mgd.removed_links.  When
ml_reconf_work later runs, it removes the remaining link(s) from
mac80211 and passes the stale sdata->u.mgd.removed_links mask to
cfg80211_links_removed().  The stale mask includes links that cfg80211
no longer has, so the WARN_ON() there fires and the function returns
without removing the remaining link(s) from cfg80211, leaving mac80211
and cfg80211 valid_links out of sync until disconnect.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, mac80211_hwsim)
with a 3-link MLO association where the AP advertises removal of links
1 and 2, userspace locally removes link 1, and ml_reconf_work fires:

  mlo0: MLO Reconfiguration: work: valid=0x5, removed=0x6
  WARNING: net/wireless/nl80211.c:22199 at cfg80211_links_removed+0x228/0xad0
  Call Trace:
   ieee80211_ml_reconf_work+0x38b/0x4c0
   cfg80211_wiphy_work+0x30c/0x6c0

Compute removed_links = sdata->vif.valid_links &
sdata->u.mgd.removed_links before ieee80211_vif_set_links() and pass
that mask to cfg80211_links_removed(), and prune req->rem_links from
sdata->u.mgd.removed_links (cancelling ml_reconf_work if empty) when
ieee80211_mgd_assoc_ml_reconf() removes links locally.

Compile-tested on wireless/main (7da4f133091d) with KASAN and -Werror;
the fix itself was not runtime-tested.

Fixes: 8eb8dd2ffbbb ("wifi: mac80211: Support link removal using Reconfiguration ML element")
Fixes: 36e05b0b8390 ("wifi: mac80211: Support dynamic link addition and removal")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/mac80211/mlme.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index 9ee623a07d28..086312b3bdd4 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -7654,19 +7654,23 @@ static void ieee80211_ml_reconf_work(struct wiphy *wiphy,
 	struct ieee80211_sub_if_data *sdata =
 		container_of(work, struct ieee80211_sub_if_data,
 			     u.mgd.ml_reconf_work.work);
-	u16 new_valid_links, new_active_links, new_dormant_links;
+	u16 removed_links, new_valid_links, new_active_links, new_dormant_links;
 	int ret;
 
 	if (!sdata->u.mgd.removed_links)
 		return;
 
+	removed_links = sdata->vif.valid_links & sdata->u.mgd.removed_links;
 	sdata_info(sdata,
 		   "MLO Reconfiguration: work: valid=0x%x, removed=0x%x\n",
 		   sdata->vif.valid_links, sdata->u.mgd.removed_links);
 
-	new_valid_links = sdata->vif.valid_links & ~sdata->u.mgd.removed_links;
-	if (new_valid_links == sdata->vif.valid_links)
+	if (!removed_links) {
+		sdata->u.mgd.removed_links = 0;
 		return;
+	}
+
+	new_valid_links = sdata->vif.valid_links & ~removed_links;
 
 	if (!new_valid_links ||
 	    !(new_valid_links & ~sdata->vif.dormant_links)) {
@@ -7701,7 +7705,7 @@ static void ieee80211_ml_reconf_work(struct wiphy *wiphy,
 
 out:
 	if (!ret)
-		cfg80211_links_removed(sdata->dev, sdata->u.mgd.removed_links);
+		cfg80211_links_removed(sdata->dev, removed_links);
 	else
 		__ieee80211_disconnect(sdata);
 
@@ -11657,6 +11661,11 @@ int ieee80211_mgd_assoc_ml_reconf(struct ieee80211_sub_if_data *sdata,
 		ieee80211_vif_cfg_change_notify(sdata,
 						BSS_CHANGED_MLD_VALID_LINKS);
 		cfg80211_links_removed(sdata->dev, req->rem_links);
+
+		sdata->u.mgd.removed_links &= ~req->rem_links;
+		if (!sdata->u.mgd.removed_links)
+			wiphy_hrtimer_work_cancel(sdata->local->hw.wiphy,
+						  &sdata->u.mgd.ml_reconf_work);
 	}
 
 	sdata_info(sdata, "mlo: reconf: adding=0x%x, removed=0x%x\n",
-- 
2.49.0

