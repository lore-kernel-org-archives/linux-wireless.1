Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216318;
	b=T16ICD6g9MCnmELVvrOtOgcGDo5UcZWeVdbO5q4fX7fMETDcbx0+dG5IldCzpn53av8N
	 AYrfCJxTNKfbZsGzVXUfBH0ZXPpDrn0Xu0BzFrE+Oj966ddAcNdXUOUEEZghmf2GQ7G/j
	 kB8jnAkNQBSgv6eXwhJ9xA3+eDdlUYtVb89LQHm7cYCdtuxHa9k6hIEPcuHTGGYSb2mIC
	 iUvyoQbBsT21AxSFPz/0lWffs7Vj0xNa5n5ujJQEWzTlKqMrEX0kZV1wBu2OsiStZFbOq
	 m1npU66m2AsTBlC7BECBQG/dLat5i09BI4j6tpiiP1abhtQ4Tjg5Y9CTzL5aqAWBQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216318;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UwXIgn44YwxwHa/+2kOnIxqbfirySW1x0KPzHQYeyNE=;
	b=SZpOrbZHejIQicD+WPrymUKH7XL+gCUYS+os1pehmzuwuQkzwXGo2KC2afVBVOE3HpY6
	 J6hBaWDtHzmSoK4UBAdAarUDdLeRoON73tai9i0b6I9Yb7fnM41pvWkg0mUvkdzLI7p1l
	 XoOxYsX9jlBO1pyIfZUPEIIDStWfGXYli/bY0VG01FairD/ywCfLorIIwRDOY6nDofe5S
	 amEmK6ijGHrrn2nvNGORAf992vC80ZvAk9UOEQp/fOdbHmlZcxaARlmmYQSJlqC2kalfA
	 Of5gVKYlgSU8c6VrK2E+5C/GOXHjjvpmlzX58Jey2EQBrMv1ioVyOZESKFnAkRC8ZHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rCcUm3Zs;
	arc=none smtp.remote-ip=95.215.58.15
Received: from out-15.mta1.migadu.com (out-15.mta1.migadu.com [95.215.58.15])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DBB606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 16:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rCcUm3Zs
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=L7/ohNpTICPFpkwkTCm9+Prn8xUf9RxUxN5Glra7b7s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216316; v=1; x=1798821116;
 b=rCcUm3ZsWiDMGBsfccTah92u59QuTJWAnFJAsFeB7H88Yr0K+P2YVSb7/WBlcls7zH2hBMLL
 C/6Lq/9io+eRH1QUfzSJ7xOflS2muiZjHOS0VlqEIBx1+TqcNYv5lVaUHNTJycDhkhcmMr83F+H
 bIQUx5UTgzzQYvU7/KMa/+34=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id da75858696df5629;
	Fri, 25 Dec 2026 16:31:56 +0000
X-Mizu-Trace-ID: da75858696df5629
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 12/15] wifi: brcmfmac: accept a handshake that waits for the group key
Date: Fri, 25 Dec 2026 17:31:00 +0100
Message-ID: <20261225163108.685822-13-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225163108.685822-1-luka.gejak@linux.dev>
References: <20261225163108.685822-1-luka.gejak@linux.dev>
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

From: Trijal Saha <trijalsaha2012@gmail.com>

With its own supplicant, the firmware of the BCM4390 reports the end of
the pairwise handshake with the status FWSUP_WAIT_G1. The unicast keys
are installed by then, and the group key follows a moment later. The
driver takes this for a failed connection, and userspace keeps retrying
the connection.

Treat this status as a completed handshake.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../wireless/broadcom/brcm80211/brcmfmac/cfg80211.c  | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 9dcca11ee1a1..d10c5c2aa040 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -6277,9 +6277,12 @@ static bool brcmf_is_linkup(struct brcmf_cfg80211_vif *vif,
 
 	if ((vif->profile.use_fwsup == BRCMF_PROFILE_FWSUP_PSK ||
 	     vif->profile.use_fwsup == BRCMF_PROFILE_FWSUP_SAE) &&
-	    event == BRCMF_E_PSK_SUP &&
-	    status == BRCMF_E_STATUS_FWSUP_COMPLETED)
-		set_bit(BRCMF_VIF_STATUS_EAP_SUCCESS, &vif->sme_state);
+	    event == BRCMF_E_PSK_SUP) {
+		/* unicast keys installed, group key may still be missing */
+		if (status == BRCMF_E_STATUS_FWSUP_COMPLETED ||
+		    status == BRCMF_E_STATUS_FWSUP_WAIT_G1)
+			set_bit(BRCMF_VIF_STATUS_EAP_SUCCESS, &vif->sme_state);
+	}
 	if (event == BRCMF_E_SET_SSID && status == BRCMF_E_STATUS_SUCCESS) {
 		brcmf_dbg(CONN, "Processing set ssid\n");
 		memcpy(vif->profile.bssid, e->addr, ETH_ALEN);
@@ -6334,7 +6337,8 @@ static bool brcmf_is_nonetwork(struct brcmf_cfg80211_info *cfg,
 	}
 
 	if (event == BRCMF_E_PSK_SUP &&
-	    status != BRCMF_E_STATUS_FWSUP_COMPLETED) {
+	    status != BRCMF_E_STATUS_FWSUP_COMPLETED &&
+	    status != BRCMF_E_STATUS_FWSUP_WAIT_G1) {
 		brcmf_dbg(CONN, "Processing failed supplicant state: %u\n",
 			  status);
 		return true;
-- 
2.56.1

