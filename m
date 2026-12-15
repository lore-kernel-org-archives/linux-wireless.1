Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345859;
	b=J0yMNWlIu+rW0/Q3ASF+olD8s+GDrCRoOhnDZEp6uNbmimrLZpOR7FrbPRaEux0c3geO
	 GKlFn0n2VajZrh5J1WAbKJRhGhL7+hZtbcUQjqB+Xm+eG4978jstNOamJnWUmrvkkNu6O
	 BlKcZbiyvOHbuZaooZulDZ8sZjRZt2hPY5PenNclO0aNEIFaue0W8o6szvMLdBa+rk5gW
	 I4kJ7WlwBsxLfO/SFnsrux6RHL6E4F7BwsUecN4/R4ldpCs7uWCRSN8XTMsljcxn36gob
	 gq0WSbOMnhJybMPApBPr0o7qrJeI9jdCfZOionoSUlIcbW557w7rZ+cW3jXvsRGcT0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pRmoxe199j1aF2EqmPUrR2l+124gYTR2OPb3gRK9NPY=;
	b=Mfke78tFejqLy+qx/I4GorIclRepmCj/h/9rqK+Q0w8EyoLwBJnH5cFo7k3MIUH2EkeJ
	 Hk/egKlp+n45K9mOuqRmn4thhHd+rF8C4SagnRo6O8W2Y1FEZYy0h6K2oZaSD+7A5+sMS
	 sOjAbgK9c1KAuDGZyGcONhckPBqcHbrOA45+/wVIq5xyJsKdKhhNoS93KV7p5usCDThre
	 Q5eDxNYiZ8EZBFgfgizibV8PZAZ8BDKTnTkHe6rxmpx2gYCpZui/p2BePD3PUPtYdQ33z
	 IssYR3shR3vJVxUgLEsumRGH+OEqq76ux4x1B9cUWTJfcni5wP2TCh4ZjcfGzUxiejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJ+zY7rX;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BF0606A339
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BF0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJ+zY7rX
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so1162541a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797345857; x=1797950657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRmoxe199j1aF2EqmPUrR2l+124gYTR2OPb3gRK9NPY=;
        b=lJ+zY7rXp3lJMpG9cex0TvWvIdGgNAQUQE6tWqufn/JpV5oJhTvHsprRRrJJ3h6Kkh
         joVQcVAXw5F2qJJDsxyCaFUGTSVD1l+J7aEhC8uVgjzPa1wvJDV/5raSSGrU/8hnWaCw
         6IoGVMhGmdVopZ20jsPb7DMlagCev6PiURK2TI5vG4ZTIjXf9BaDrhs3FQ7219mGSTtD
         YiBirsPrkfPoxAkc5x9d7BT5jYgPnObZ15MYBidZlPvjFuCX/mSpKB3baaMPlXaWMnG4
         4WcQSUWOnvZGjJQ/Uc6muMUSX3yY4Yd8So/xhepbHnyJgO8TQael3K+j53G3aGNeFHVq
         sBnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345857; x=1797950657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pRmoxe199j1aF2EqmPUrR2l+124gYTR2OPb3gRK9NPY=;
        b=VeC7Onnrog/AuST+YYQ6CIQZqU5ytN1PN3Q42cOkTSkaDyi7N1FrFBSnWpL7dzlrE3
         3yMro81bTCZ59VyVtSLs2O4etC6OYjDdjenMXhvWP8rpRSrIC5XksRpd2nLMunQRlBzL
         5Qs5kgK/RheJp9mQ+TKCG4RrMofut3tnrPysQWSPw8cK2r2hZv5pWDHUn6AH/n+7Q1jw
         sLWWUKofEhz8FTXVI1oOtotEdZfgioDpYd27UTY2ekHJQIFN44aqDyD0LFB2y/joaN5f
         Q8P+nS22bHZaKobao/AIaoUSmavUWmwNa32DJKcwDGGp0ghQwtkIgZp0iQBF32rvB+dm
         NcvA==
X-Gm-Message-State: AB4q+uHOp5bTo/TWIQNwQFTu3Zp3dVlTYfMYkBcuXmXQEZL1wtAZlIbL
	JMOvFjqyHMRNu4EmfHU+5OuqB2dGJAmcqi2GibThfNekhws1IucXOpwfL0qlSg29
X-Gm-Gg: AZFdTZcxeDKsoL1mo8zwrOWOOr1bVovbW2A9VJ0QNvu3vbM4zVH/C/GlpRjoeOJFUZA
	BgFFEKssBgaMq5De5SKoYiBzoLAp3IVVAeNdF/dSRzXbfDfhB72O0YaB0EdTg7sV+7cDNO0Re5u
	OWpu1x26a5UFci7OLcvboAzjTPkx8eVLrvTClBJ2/ldirasME0CM5upzv3uVI2FQTstsDbQGcZu
	vqOj2ljq7nlNzQUAAPEtQ7d4gEWHNKXa0icOPWV55IPVJDVUC5uuSaeQKr8xLpmTlCvRjmtMYCv
	VhpxaHKIMVJOBnBHOJfXYUwpxI1CV1NUQnWpLPA4Zr4BfbDytehzRT/yqfTv87SN3OXPbWf0h2C
	r7qxUm9yAqPAafBxTHN+oiTMNi1kVUoxZQ2p6dwKET5Wozt0BPambEBnxyIbfpA8Hq4lvXfgtX4
	E4DO3vAd16G/4/R/yHvo9Hyc5ae5oRmHfU9soFAdfwdKyBmZ1NrHDAORvLeYi0/cTegmRjfOp/M
	Sodt0O4O7xWOXNDIzYAUGSqSUprAmq3Pdfnn6O3VicEoO9ORPcWi3JaRj4D1GXaBNPvJJg7jBTw
	7KYikSVi4UWI8LE1I0RPv+DqpACkhYQyQspt10+BjpkS2WaM/VJTyBs=
X-Received: by 2002:a05:6402:f10:b0:6c8:7d56:a0e3 with SMTP id 4fb4d7f45d1cf-6c87d56a5b8mr895484a12.10.1797345857199;
        Tue, 15 Dec 2026 06:44:17 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm782772a12.28.2026.12.15.06.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:44:16 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 2/2] wifi: brcmfmac: delete the flowrings of an AP that stops or goes down
Date: Tue, 15 Dec 2026 15:44:12 +0100
Message-ID: <20261215144412.31778-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215144412.31778-1-kudzo51@gmail.com>
References: <20261215144412.31778-1-kudzo51@gmail.com>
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

An access point has a flowring for each station and access category,
and one for its broadcast and multicast frames. The rings of a station
are deleted when it leaves, by brcmf_proto_delete_peer() with its
address. Stopping the AP deletes none of them, and neither does a
link-down event: delete_peer then gets the address of the event, which
names no station; on a BCM43684 it is the BSSID of the AP. When the
interface is started again as an AP, it keeps the old broadcast ring.

Seen with a BCM43684 whose AP was stopped and started again at boot:
the firmware no longer read the broadcast ring in use when the first
start ended. The broadcasts of that BSS, ARP included, stayed in the
ring, and once it was full flow control stopped the interface for all
of its stations, until the ring was deleted hours later by a change of
the interface type; the firmware then served new rings normally. The
vendor driver deletes all the rings of an interface on a link-down
event.

Do the same, and delete them in brcmf_cfg80211_stop_ap() after
BRCMF_C_DOWN: brcmf_flowring_delete_peer() without a peer now deletes
every ring of the interface.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---

Notes:
    v3:
    - no changes; patch 1 makes the delete safe when
      brcmf_cfg80211_stop_ap() and the link-down event overlap (Arend)
    v2: https://lore.kernel.org/all/20261116124935.685189-1-kudzo51@gmail.com/
    - the call in brcmf_cfg80211_stop_ap() now comes after BRCMF_C_DOWN,
      in both branches (Arend): before it, a broadcast could open a new
      ring between the delete and BRCMF_C_DOWN
    - commit message: rings per station and access category, what the
      address of the link-down event names, and the restart at boot
      without a guess at its cause
    v1: https://lore.kernel.org/all/20261110231145.206744-1-kudzo51@gmail.com/

 .../broadcom/brcm80211/brcmfmac/cfg80211.c        | 15 ++++++++++++++-
 .../broadcom/brcm80211/brcmfmac/flowring.c        |  5 +++--
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 28a94d94b6ca..b7381ea696fd 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -5496,6 +5496,8 @@ static int brcmf_cfg80211_stop_ap(struct wiphy *wiphy, struct net_device *ndev,
 
 		if (ifp->vif->mbss) {
 			err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_DOWN, 1);
+			/* the BSS goes away, and so do all of its rings */
+			brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx, NULL);
 			return err;
 		}
 
@@ -5511,6 +5513,10 @@ static int brcmf_cfg80211_stop_ap(struct wiphy *wiphy, struct net_device *ndev,
 		err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_DOWN, 1);
 		if (err < 0)
 			bphy_err(drvr, "BRCMF_C_DOWN error %d\n", err);
+		/* the BSS goes away, and so do all of its rings: no station
+		 * deletes the one for broadcast and multicast frames
+		 */
+		brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx, NULL);
 		err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_SET_AP, 0);
 		if (err < 0)
 			bphy_err(drvr, "setting AP mode failed %d\n", err);
@@ -6754,7 +6760,14 @@ brcmf_notify_connect_status(struct brcmf_if *ifp,
 	    (e->event_code == BRCMF_E_DEAUTH_IND) ||
 	    (e->event_code == BRCMF_E_DISASSOC_IND) ||
 	    ((e->event_code == BRCMF_E_LINK) && (!e->flags))) {
-		brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx, (u8 *)e->addr);
+		/* the address of a link event of an AP names no station:
+		 * the BSS is down, and so are all of its rings
+		 */
+		if (e->event_code == BRCMF_E_LINK && brcmf_is_apmode(ifp->vif))
+			brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx, NULL);
+		else
+			brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx,
+						(u8 *)e->addr);
 	}
 
 	if (brcmf_is_apmode(ifp->vif)) {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index f03d0c68d67e..be879c1113f0 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -479,9 +479,10 @@ void brcmf_flowring_delete_peer(struct brcmf_flowring *flow, int ifidx,
 	u16 flowid;
 	bool sta;
 
-	sta = (flow->addr_mode[ifidx] == ADDR_INDIRECT);
+	/* without a peer: every ring of the interface */
+	sta = (flow->addr_mode[ifidx] == ADDR_INDIRECT) || !peer;
 
-	search = flow->tdls_entry;
+	search = peer ? flow->tdls_entry : NULL;
 	prev = NULL;
 	while (search) {
 		if (memcmp(search->mac, peer, ETH_ALEN) == 0) {
-- 
2.56.1

