Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465199;
	b=XhRZmmhf0d7Z9+f+aoxTVS5C0b0F8qkHZduDZCT374IgFZHn3+41OTQFZxW5AdilyP3T
	 E2J9CqBO5B/p3RkxxiNFXp4Snza1XkyPBin1bTb3yYR9yRdd3Y/gKeKwvv7hIT0eW7Ofv
	 A35vD2MdtCScecJtjBvJ/VzGp2uVmXLH7efMk3ljOsjZ0fStPfM1wGmXd9S2XURdYqUUX
	 0wMzHHIdfssdQ+4vXYCwPglPQaIkASH41dN6ybkScZLrLyIdG8TerIquJFp9mw2GsgqiK
	 usrvtgn7esIzs/O8b7rW25+P35kLqLITGbLeum6q637Xj9Ykl59VwTSkRiTFAOqjz/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iXC1iASVD3t/k6IzhjfrHaHaDx4rXJdGXaTQvl+4X3Y=;
	b=bAfvECaBI6IB3BNyLzaHDOHnklB0KUDsH1v5hidhFdBP95mlBnLxrY2G+A2d9DjT2apX
	 t3akfepkeM8Vy/VgxietRYEqMp8XZpNBii/ONn5SrI8cOgx+vWXZze8Or9fn53cOQ9wlt
	 AlqSiNaonhPKCoxMeL/lfXNB6GpqwYiDW0okjoWZrZGCu6IWgVv5AVS1uYTYv53ZWuA/d
	 w9GBvYgfwrPRzJGqqT55++NsEmLyY18sG6TiLSRrQUDiTvJOIrEIgGjb/ZLFgQXl1LWqH
	 c51U6z24DvP5xiPmWfEtccB5ZEvGQPO7dqiAX+OhRyHXD4ESqwCZ7T+XlhNTMJcKhGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AObacwHa;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FFC606A692
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FFC606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AObacwHa
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so5962429a12.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798465197; x=1799069997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iXC1iASVD3t/k6IzhjfrHaHaDx4rXJdGXaTQvl+4X3Y=;
        b=AObacwHapgl/w8LBkv+CviQ3TF0dwUloJTnIUOtIuLkSilvkDSl3naTFN4q+Ul2zpi
         CDHOSf0OJSoQj0V0t4mZ+Q1NIofW4VSjHImt0IzUaivQIiz4dVx9pXNLSHZVHcMSeqEV
         wfM0rORTk6hR23nstfKajzMh1uzFeXMvcCw+OD4fECVGfu96e7dn7rUp9Aga5+jLeges
         nRu1x+PXoyX5WPmC2Q0bhnjdQ17i3lY24bnvE5aNHXd9h8atSnGCcbB11k15wg4uzpVj
         EroGkDGIXvsVmJBIlsqJlFP5LmZ3LpqJV9uT22SH95XkWedUMNd6+ZzFdB3i8lc/fqmz
         uaqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465197; x=1799069997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iXC1iASVD3t/k6IzhjfrHaHaDx4rXJdGXaTQvl+4X3Y=;
        b=066KjjvMGORbMkE0Bcl8E9RR/QOzNM/pdqB8/AydyYkTX88RmUBFGrw90VWOPJzOiA
         ssVzvSNXotXESOrKvib6JHypUfGqRo7td7c0O0jg9FkKtxTOQMtcomW7Yxp/ULF38aTY
         Ck8boXwruaBGYqORvFFu1ESrJH893HGzm+8oAjKlPGWmX3GrF4/u5ST8r5oIbaGGT1nn
         BlaPuXWpC45J1eU4Ym81KenUc99PHICmApZrrjGoOcpoHQmJaTB200F927jQ6ms50kvA
         m1H32ulvGZkcB9v56/vRdTJG2IFfrLRBxE8zL8P/RtWl7sbrs1kWFROx6qehkpNkkkiL
         u/rw==
X-Forwarded-Encrypted: i=1; AL+hErFEnFGJmNsxxY7FBMA3rfuuCHETEapcd2sq8drZJHYiJZ8MXZu+sws59tcpRuBaAY38+r+JJ8av6Kq287oSyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmkYgRApK2IViPT8fdwNQknGImw4mY1FjgLrf43Vi0oU+t+UZt
	+4bqJeMWUeXwe41Thg1jJ3OTC1EXztz4KG6lMkQ39D07LcMDc9bBPDWx0o1h94tU/w==
X-Gm-Gg: AZFdTZf5F3B6Dv0roV+UYiCCkSAxalR2t1+uXQ560i2aZXcW4UNeRDnWBpDnM6JLO7n
	zktixqdcrpqKdH1GspzzPnQNe+OtUWeQPtvG+woa32TKwCivFXRhc5AsmoLUfyIyw3s7OWD1m21
	YyRUNszJ/W7jVcG3mXGbX57vVDVc4Ivqg/VwHtqrkHFTnEhACFwytNHtRduho9cupQo5FuD4n1I
	wLy6cW8GzcH+rVhuisohspR+evb9sJb3shDorE0jiaaa2NnIet7h0fMQvPucX/rhpEPlbdVvwSw
	1tp0xXTv1GQbATxIbZgbxMJwFDprT/KDGT5ZDjk9CgT85G4ihsW2UcdueQNtduhUFnE7zWIjyFm
	p5rg3HnvCUw/wK1+heMVY19Vv1kEa7+W7hU8z+ne6rQlFYrKfTQ51KpjMbDZJSPedrzItnfDTwP
	W5BBJBSM1MgOy8xjPpiUSRWoL0xiBMps4JlnjCcbccxm880IfCzJ7W8O/yMMPvx6rE53xUBAd0g
	mPD+zhkp1aSl6gJcUEMp5Qhox0AofBIN9qEn/wHmoSbIKYTeW6hnD03CPIEiDzLB2LMRC7rz1ZQ
	PfVkKyNdUJ6Yg9G+sVCCW00VbyTTh4YQsnP7OQV9sy1yjsIvgOUEY/f3EVTo08uedEC4KmvSQwE
	NeLCTOvQTw6Z3AZ4POhAZl0LZbOjcAAPy6fvdgnVFJkTqdfehcfoxrZ0RUtyH7bXqVrvryz0GGo
	Ni4h/kDKkyS8diCF7O3tpjDqIwnt6k3x/IHjwyz0QLHzxyx/AlJ1AYooRhdr/kc91SnGDzusdBn
	1A+Dv4OAvcU3R4fhALUqpjZwyx8IqJkKNp8puGiCS2Mz4lDjLvIyg3417BgM50vZKDlngOyUl3R
	ppd8KrspyGuJeU6b+D/pfZkHQCHDEV6AMOKNJhlK8UK59wEu2TdvTWtdlBsMffc=
X-Received: by 2002:a05:6402:916:b0:6d6:9006:2ac1 with SMTP id 4fb4d7f45d1cf-6d690062dd8mr5475919a12.39.1798465196963;
        Mon, 28 Dec 2026 05:39:56 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm6115023a12.4.2026.12.28.05.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:39:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ben Greear <greearb@candelatech.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v2 1/2] wifi: mac80211: restore debugfs files when adding links fails
Date: Mon, 28 Dec 2026 14:39:50 +0100
Message-ID: <ed82e628924153a94b8909535d0a0410dedd8666.1798465182.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798465182.git.julius@bairaktaris.de>
References: <cover.1798465182.git.julius@bairaktaris.de>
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

When an interface becomes an MLD, its debugfs directory is recreated
without the files of deflink. If the driver then rejects the links, the
interface goes back to using deflink, but the files don't come back.
Recreate the directory in this case as well.

Fixes: c942398f95ef ("wifi: mac80211: handle debugfs when switching to/from MLO")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/link.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac80211/link.c b/net/mac80211/link.c
index 2d0263ee2fa37..e2fe44486c944 100644
--- a/net/mac80211/link.c
+++ b/net/mac80211/link.c
@@ -453,6 +453,8 @@ static int ieee80211_vif_update_links(struct ieee80211_sub_if_data *sdata,
 		for_each_set_bit(link_id, &rem, IEEE80211_MLD_MAX_NUM_LINKS)
 			ieee80211_link_attach(old_data[link_id]);
 		ieee80211_set_vif_links_bitmaps(sdata, old_links, old_dormant);
+		if (!old_links)
+			ieee80211_debugfs_recreate_netdev(sdata, false);
 		/* the new links were published, wait before freeing them */
 		synchronize_rcu();
 		/* and free (only) the newly allocated links */
-- 
2.53.0

