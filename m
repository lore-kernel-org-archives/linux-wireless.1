Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798901729;
	b=Jgc095bkQ33iPBHQWLwu/AIULs30jBf52cJJgRO9ise0MjNv54QCAgL5txhMK38A41aZ
	 uaWFO2QUMq5RRzpi1otgiSJHgKWjeLuj1Yzl95/tr2qmcebWTYX07RJen8gSe30avJJm0
	 7bceapZopiODFFwCfn8XgI2JeI1Gtwsvc3J8Xx72+02xI0vY+MajWqSY/1q3Efdu/PydH
	 OFdf9iGkIH2XX4hWkM4+hfds4A08CcRkSupv9YC0W+SBxBgc3ZZnCvXWplMfDMCQMiFX/
	 jw9S7lnb8SqP2N3NYNsU2MO7jJAXxCozdwMBFxWwHarXQNLszVNyo4ZBmUiqZkauSwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fbJIJGqCxJydRVyrPTWuYp50PMYJlpG1FwylgeCcqwo=;
	b=UMaj5tZjAEDXLdKN0LS4IdFdCtxzr1BqjgpUU75HgZKtzFfoqmzQtlKmnOSbYUvB0ldg
	 uzQHRDBnxLnnhtO2mL0887Ruu6JIOAfCLRVyU0l6Bi/4R8awpnzATPGZW2TMW6OyblBvP
	 ZSrpAELgFq/PRE9RU3GK7hsdBBcogt2ElPODrE5iEbymFF5Hgb/8tbG9KBqhPqiljkTe9
	 X8+b9Ylty3vir/2ZLQE7N/otYeGRwFLwm7FyY+oETiFHjV8V5iyuIwuk5geIek12p3XCr
	 U54d9+FguXMCNbNVTJOjmS+IuFHT4btpF0Lfn/e9Nl+fSOVoreLHgDQFey04DJEg9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oS36TQTI;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA31606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 14:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA31606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oS36TQTI
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7a7d28898so64463915ad.0
        for <linux-wireless@vger.kernel.org>; Sat, 02 Jan 2027 06:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798901729; x=1799506529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fbJIJGqCxJydRVyrPTWuYp50PMYJlpG1FwylgeCcqwo=;
        b=oS36TQTIZvbBmu8NEkIop6GSV30xwTzHTnOK9n77C3GfsAlZsoDG1AWuOGyM4wgiLo
         2DDnxvvWxHuKmVmOFs26xW60RzZ/q7D+U4bmJ6YY9M8pQ+hFHth65T+luhtY0Sdbj4wL
         aHu53qe3CH7ZNdqBaKkoFeqYyhCqge0//r0KQNIRLSQiq4TMZRqOTjVaqLhl3ZeD5weo
         6lheIPRGhPat0fO6wKYqpDGFTJWzSnpX7nlWrqfuls4crBbb9wYDZ5CSfrngggAnVJdb
         3GcLj+qKBwLF4YJsyXZt8bTZtjBI+50kOPpCxJGGOkqWo2RI6hT3Dfwh3dSj/x776qKR
         w5+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798901729; x=1799506529;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fbJIJGqCxJydRVyrPTWuYp50PMYJlpG1FwylgeCcqwo=;
        b=EjQ1PCmwKj6r4orBxcD/Q8s5X0gkiMA6nddytkdG0ZKF+Bo1ttp7S/YCjzWpN6PJ6v
         xstePWjETK2qlqd0fBK3uxK0ZPR0cZ0v2lfJk9LjykofIQS0zIz80uHsoVMoItNtEiIo
         KemjSzd+drqyC1lj+x+mGs/xmf7lnVYaYLMGPIFIg3ZnDKghKo+14N30vH9Gmm2PoUHw
         cLoob3SQMTa0CxTwyLNg7oxnO/5EQX99CQihoPmcHpIGzzFmENNHMUqzIBJ2K1apJAOq
         uAQ846CrsHS3gI5VTbcmFZsGvgpwgu5ArvJEdCtAl0JqlO210ADrGEKNydeHNSFk/dO2
         9IDQ==
X-Gm-Message-State: AB4q+uHkM/1p9RWpCsN/VyU+GgTL2xhi0tVDOFuQv4XHDUOfGO4Z1EpF
	ylTBp7NFcmKgUlQurs4YJ++WGO3oeS+B90nHLuWPL8YLcBygBbv4GRse
X-Gm-Gg: AZFdTZen6/uyRlOW1DJDNqs3lj12NFRsVnKG5lS9fGLIsNBmy2oHGJeYP+hU5F0p7pQ
	nvPAsblyV5zZ9rvFqQKsgqqO+AXl4Hyh9Gk/YBGySdmimK1Fi0mOhG/Vvd6yU3sWE3BoZyA3iwk
	yaJHGLx4zRxDDP1T4QuRAhoW2vcg6nBwMbFIRrfrcvBjmEImdlAKknPpwHPq7yqzwWxKELyUiUG
	G9ucGiM5zeFqMGXTyaDLPW7CG5hx5NbsIK9MD+9pCga6/PvBqVI5FLxzccTvXH0jbjqaWc3x6mB
	jlugBAythBegvBwQhug7ZTsNeyESOfr3gDlnh/W+s8LW2SuFJqfVDSv6K8+0wm2nk32Nckz2jXc
	civ7iB8/YLz//Afj/mg/VSvdgzpYTALBh0wjEXY6C2/AddlyvKrWUq/O3OqqmQFdJZEDaU6XxB6
	lJFbOOuzy0p6xw2Rf/608bzSu13ayYjM7yOewrEudwLDARtbOGpWBCj4jXWHEDQMDEwZVKeidDg
	WdWOgQnjZr7AkDuiVuckaAlSOStdiWp4JkdUbTw3Ulwo/NnK+340PRxyRGKLtUmR+UsI4QcbM68
	FpExmo3MOQY+G5PnO/hMXtBOP6nA/7sJjw3oSA+AH4MT/d4kLJJ/xqijhnbLUUO0it5bdahU4bT
	lqi+biawyfFepk5LL+hs47SKCxGi/hqmaELbSjc6RI3hXC8fe
X-Received: by 2002:a17:903:166e:b0:2f5:a1cd:62ed with SMTP id d9443c01a7336-2f77215fdb0mr326313225ad.53.1798901728757;
        Sat, 02 Jan 2027 06:55:28 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm257475285ad.76.2027.01.02.06.55.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:55:28 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>,
	Eliad Peller <eliad@wizery.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	John Crispin <john@phrozen.org>,
	Vasanthakumar Thiagarajan <vthiagar@qti.qualcomm.com>
Subject: [PATCH wireless-next] wifi: mac80211: free pending frames with their ACK status
Date: Sat,  2 Jan 2027 22:55:12 +0800
Message-ID: <20270102145513.1242746-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Deliver an ACK status of a frame whose interface has lost its
channel context when it is dropped in ieee80211_tx_pending_skb().

Free them with ieee80211_free_txskb() like in ieee80211_tx_pending().

Fixes: 55de908ab292 ("mac80211: use channel contexts")
Fixes: 50ff477a8639 ("mac80211: add 802.11 encapsulation offloading support")
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 net/mac80211/tx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 9568be77c3b1..70c2a1db9bb2 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -5517,7 +5517,7 @@ static bool ieee80211_tx_pending_skb(struct ieee80211_local *local,
 			chanctx_conf =
 				rcu_dereference(sdata->vif.bss_conf.chanctx_conf);
 			if (unlikely(!chanctx_conf)) {
-				dev_kfree_skb(skb);
+				ieee80211_free_txskb(&local->hw, skb);
 				return true;
 			}
 			info->band = chanctx_conf->def.chan->band;
@@ -5525,7 +5525,7 @@ static bool ieee80211_tx_pending_skb(struct ieee80211_local *local,
 		result = ieee80211_tx(sdata, NULL, skb, true);
 	} else if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP) {
 		if (ieee80211_lookup_ra_sta(sdata, skb, &sta, true)) {
-			dev_kfree_skb(skb);
+			ieee80211_free_txskb(&local->hw, skb);
 			return true;
 		}
 

base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.98.0

