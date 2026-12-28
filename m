Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482401;
	b=F/lkjfH8IfSeiWVLs0S9WIOboqm9FH74f7p2AWY6Q8SXcH+4v9KYwb26AOH9fACHCJX+
	 uak5B8n34EjJvxYttqgMEOdIRfx5rIp6La5Jw9jhICR2WaFepgPgdf9pAL94Fblg1XRk0
	 JemyGNS1e2dT+zONZJVPZ2CBATvRkdGmryA06iMbqrG0CXrIR80suKFmN8eMYKWJoFscx
	 VeDhJ99B64iehR8aiL34eY2EhKeK8ZHOKjArFEcUyqJDSqWZVi0COOSZhrMMLXaLumNUu
	 Ar9jxbQznei6r4sbFg+tGRpm9PqWkZFxZ2Ad0ZsQUF3mnsZ+Fp/hMrJh1PhST0OEbqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=OTJcdRFz68bOf9aw5F9IWatsgReGiagwG9dh9YgGvIg=;
	b=f2E93LJVyJfjtumqGWt2YQkpihVNlRWNGrT6O0Vr4hpV3Uqdg/Qhj1apyGgUroYdxjR2
	 SdFdNe1DPqn9281HfTSPbVCwJFCslLt+79SVHXK8KyV8bWnR0GFkPI86a0WJ2oN9VRLGI
	 h72VUUz1lm62obk0gS6tJbbjb21jxUDSvHNZgZka8cUALDOYJk8DRcFV7biwKlP+QERO6
	 Py//Ei8Q1wvEoOrFWChJbkIp0YWSuZilqh4qT/hlRTqTqH4YBSBaB335MF8eaNkXrF7Ha
	 Y7a/NtAOPyN3CBz8bddUcS6+WM2GhzcIGr+H8AZTWdooITGGuqBeky2+8KG5/iJPeYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=QjGSNvIF;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E77606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 18:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=QjGSNvIF
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 267ED240101
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 19:26:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798482392;
	bh=OTJcdRFz68bOf9aw5F9IWatsgReGiagwG9dh9YgGvIg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=QjGSNvIFA+mdgXI8LbBtrAGqAPwstUa3GrMJSaPyKCdrFBNsy7/bimW2TMv8BIeRO
	 UCs7oBJ4N2djNgmpCxliggrgvBpwG4keUZbZ5BeSR+wTk7ZQ3xU6H0hkY0+Dt/PukV
	 /iyv273nojylHjkP8EFchAvuADND7rXz186TqaeckFJAib7a/jp/pIV27rzQAEQRoJ
	 4pjrNeciIBO49oxHlQ2tTiEPeqlBAx3aaHINaommpDErp2fp3i+/qCAjEFIb/gfgzH
	 voLKhzcLRZs3NMI/guG86y27NNi+DXj5XVDCq4PHTjXgpJEyc5p7AIPIvhnwrexDwO
	 LuMZX1gvFCa+Q==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jylCh2MPxz6v2K;
	Mon, 28 Dec 2026 19:26:24 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Thomas Huehn <thomas.huehn@hs-nordhausen.de>
Subject: [PATCH wireless-next v2] wifi: mac80211: apply the rate mask to probes of rate table drivers
Date: Mon, 28 Dec 2026 18:26:24 +0000
Message-ID: <20261228182612.20564-1-nick.hainke@posteo.de>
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

For hardware with IEEE80211_HW_SUPPORTS_RC_TABLE the rate mask is only
applied to the rate table. A probe rate that minstrel_ht puts into the
frame itself is not masked, because rate_control_get_rate() returns
before ieee80211_get_tx_rates(). ath9k sends the probe at that rate,
and it shows up as the TX rate in the station dump.

Apply the mask to the rates in the frame for these drivers as well.

Tested with ath9k (AR9280) limited to 6 Mbit/s: 465 of 3000 frames
were first sent at MCS 13-15 without the patch, none with it.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 0d528d85c519 ("mac80211: improve the rate control API")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
 net/mac80211/rate.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/rate.c b/net/mac80211/rate.c
index d74413fdaf06..2e4a9368fa4b 100644
--- a/net/mac80211/rate.c
+++ b/net/mac80211/rate.c
@@ -958,8 +958,15 @@ void rate_control_get_rate(struct ieee80211_sub_if_data *sdata,
 		rate_control_send_low(NULL, txrc);
 	}
 
-	if (ieee80211_hw_check(&sdata->local->hw, SUPPORTS_RC_TABLE))
+	if (ieee80211_hw_check(&sdata->local->hw, SUPPORTS_RC_TABLE)) {
+		/* the table is masked, a probe rate in the frame is not */
+		if (info->control.rates[0].idx >= 0 &&
+		    ieee80211_is_tx_data(txrc->skb))
+			rate_control_apply_mask(sdata, ista, txrc->sband,
+						info->control.rates,
+						ARRAY_SIZE(info->control.rates));
 		return;
+	}
 
 	ieee80211_get_tx_rates(&sdata->vif, ista, txrc->skb,
 			       info->control.rates,

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.98.0

