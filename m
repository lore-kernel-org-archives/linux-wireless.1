Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022787;
	b=T+DDY3OQedlbz0KhG6tS75Bo75uvtU5XjyLr2bNnNzLDUEIxMpceOnx0D3BCCLN+do3D
	 SgrnQ7uB1g5RtNx3uN/m5DfegXKLDm4z+J8EW8cAhzWSRISvtCMcQH5X3MjuSucfZJCRJ
	 Ly+fsYTDHDFXgq2aTyIH1WjPnHoBxE+Zy5MngkFE0KEdxs4s/KXzVQ/5eFv3M0FKJSpNo
	 /BVmEosvzezeU/CagwkFJDveUtPu48OFxd02meobLm70oby8YDtMnTt8K4/CQxzdj3xn6
	 Fzog5MfqSXOgUels34P+W8zOziJzhz61+4ocAtplOiIIuz8X5jgNx4m+G9wtjXk5V6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022787;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JnOt4n67rOVECifSFUJVFmtasKGngDQyoyked/bp2PY=;
	b=XU8DO4oHo/14NLNv9H1ae9g5+KLUiYsMjpuC7VesZQ1+xd/0h6uhk6mnt15Ss6KWNEx5
	 cNY53pEYkn/eywAjS7x4nnCgTddLRB9+q9RrfnVZcHvWx15kwwasfaz5MwjcBqif/RzRK
	 MhG6QcNB5qto+GUKVohEf5R3fOZ0eLPH78i+TcDOCa8c+exrBJRf+TabRxJqlsNQUQlme
	 z+3ucA4HcKw1ln+E+fiAYgE/MZ7txcU9oxxlgX1Aa7YzcsHOrU/8Virbi//IOOZwnmNdH
	 V/HcqGMYveVP5Bzn26hR3WEDki9Y0OOAjy1lq94Ej9ZSagfTSs1nEeEhOwUWUU9gktw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=blTm0GR7;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Lfddw5YS;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE339606A33B
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 07:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE339606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=blTm0GR7;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Lfddw5YS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796022773;
	bh=pc37XssqJsqDxh3D1BgzrFczG/7T2H453MN5rEhhO4g=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=blTm0GR7C3LwPG6xS9KMHalmh4flj2ZofFlb1uXcLWv60/ccOOXHDlA/3P0IEFrxy
	 bCA+yqBaxzFkqs9aCS8um456TSed/XmWwcGoaxp1q7p0g4/nwvaqZmOMAXvET/MkFO
	 HkqJnI+W2gYUqZxFFr9pbM65MAisFIdcTOnakZxFlxt9m09Iq+EtNU9NRb0ucckqZd
	 WW7gWiYJil4WVnxxiU/TmqaBc4OTibYdBaGqQRxXPoK47G3sXH9yq8nnJgD9g8n3nF
	 /SF3tP3qtUu5y6VZYwF2u4t0MmJjmAyh63NpHzCUjsnwXGnhPCGfOOY9k6o7/pH7N5
	 B4hBijeQmlTVQ==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id IoOVApNhRk69PHXOuWlxSA
  for <linux-wireless@vger.kernel.org>;
  Mon, 30 Nov 2026 07:12:53 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796022773; bh=pc37XssqJsqDxh3D1BgzrFczG/7T2H453MN5rEhhO4g=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Lfddw5YSl2iB0/nOCqOHKPEi1Ex9t5zZhqoXysJqZGO0d2f5KwhDPU1hQlDip0dPp
	 fvbGPFyoR3fuRhUUwzRgYfBVI5H/xYmyR61Gv9Ae4ZiUGJo3jijEKuHn4OMQgO8MA5
	 N7a7DaS8HYI6/bmxnW+VMvKE0Z3vVVoa9hSRWWSofIv/TfzawwFWFVtuvaCbjgeKSj
	 h2I327dourdxYF1AbdD4S7lIkwmxQFY5LOVlPfMx2ims+DUEidX3rGy5iFbVdAeLNj
	 13z/phOX/calN4cvbZa4dfOB7sD1agYBPzJUXxMO6pNG5lgQQ598WicpetOXbLLnfU
	 4mu1nKLBM4/ew==
X-Session-ID: MV61B-RnTd6hJMsEWpTkEQ
X-Works-Send-Opt: w/KXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAFYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: UZKlaxElFqJZ+HmZFqKm+6E=
Received: from d20be28ee783.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id MV61B-RnTd6hJMsEWpTkEQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 30 Nov 2026 07:12:52 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: wait for beacon users before releasing the AP channel
Date: Mon, 30 Nov 2026 16:12:52 +0900
Message-ID: <179602175450.3865049.6756750658060669769@skku.edu>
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

ieee80211_stop_ap() clears the beacon of the link and later releases
its channel context, but nothing waits in between for RCU readers that
picked up the old beacon. A driver that builds beacons from a timer can
still be using the old beacon when the channel context is gone, and
ieee80211_get_link_sband() then returns NULL in
__ieee80211_beacon_add_tim(). With mac80211_hwsim, stopping an AP while
another AP on the same radio keeps the beacon timer running gives:

  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:__ieee80211_beacon_add_tim (net/mac80211/tx.c:5273)
  Call Trace:
   <IRQ>
   ieee80211_beacon_add_tim (net/mac80211/tx.c:5334)
   __ieee80211_beacon_get_ap (net/mac80211/tx.c:5743)
   __ieee80211_beacon_get (net/mac80211/tx.c:5829 net/mac80211/tx.c:5935)
   ieee80211_beacon_get_tim (net/mac80211/tx.c:6077)
   mac80211_hwsim_beacon_tx (drivers/net/wireless/virtual/mac80211_hwsim_main.c:2512)
   __iterate_interfaces (net/mac80211/util.c:775)
   ieee80211_iterate_active_interfaces_atomic (net/mac80211/util.c:811)
   mac80211_hwsim_beacon (drivers/net/wireless/virtual/mac80211_hwsim_main.c:2548)

The same window lets __mac80211_hwsim_beacon_tx() dereference a NULL
chanctx_conf.

ieee80211_stop_ap() synchronized RCU on every call until
commit 1c0d21c4b33a ("wifi: mac80211: remove only link keys during
stopping link AP") made the synchronize_net() depend on keys being
removed. Wait for the RCU readers right before releasing the channel.

Fixes: 1c0d21c4b33a ("wifi: mac80211: remove only link keys during stopping link AP")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype. It reproduces as any user
with mac80211_hwsim built in, in its own user and network namespace,
with two APs on one radio: threads start and stop the first AP while
the second one beacons. To confirm the window, we widened it in a test
kernel with a delay before ieee80211_beacon_add_tim() builds the TIM:
without the patch that crashes as above; with the patch, beacons that
are built while the AP stops still find the channel context. The
reproducer is available on request.

In wireless-next, commit 37a2d8f2bed0 ("wifi: mac80211: free keys
asynchronously") removed the remaining synchronize_net() from
ieee80211_stop_ap(), so there every stop leaves the window open.

Found and tested on mainline 9437ee8b6cf6 (v7.4-rc4-571, with KASAN);
the patch is against wireless (35c42b20ac87) and also applies to
wireless-next.

 net/mac80211/cfg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9d7c03b6a6f8..8726049d5fde 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -2441,6 +2441,7 @@ static int ieee80211_stop_ap(struct wiphy *wiphy, struct net_device *dev,
 	local->total_ps_buffered -= skb_queue_len(&sdata->u.ap.ps.bc_buf);
 	ieee80211_purge_tx_queue(&local->hw, &sdata->u.ap.ps.bc_buf);
 
+	synchronize_net();
 	ieee80211_link_copy_chanctx_to_vlans(link, true);
 	ieee80211_link_release_channel(link);
 
-- 
2.43.0

