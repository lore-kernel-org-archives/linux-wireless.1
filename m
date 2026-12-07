Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630857;
	b=P7vd9sBLBbeFPtWK+IL+fS/5+JODMQq3ObvgQkEMvT/ydMIwBLBuCosFIUR9Sy+eWyyq
	 +TYm+GxOl0Byg86hRg5jIIVUi+V2Pd7GWxlFrz4XYGsdvVxT871vWfi+UaZ76Eax9WGDv
	 6O5yQlc1/sY4YD1W1ZSQlh9jvBOrUuEejreOmKyMAT/aFRaUv5Dkx8tA/xhzFFjxgBMcK
	 ZYb0mSRzvjsW39T+i1Y1tkITc5w13ZEXbMlFDmrOn0j8GPSpFHxwmg9QuJ+eMpkcyD+Nm
	 mLWGkqDAtLtTJToyxDrOi3u0B0BUgKJBRQWKoe4biS43SbzYbKbu1TKqrg1wIHRLWhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QPaQqQ74shodJQrWmMKPzgmUSogdrkG3GYfkKQmBTLk=;
	b=LQ/G8ojm2CI8fy4W7rsft0R6AAljDC9AS2khbbEXkk4YbUxE0KWKiVsK1I6/Zf7Cvt4H
	 xSqGDRYq8f2wuHhhYaRlcQ/6/WBwHKnbupDexYi+rwkhtmLqQQK1Mr3HKMkbH5r5wet4O
	 lt6G4opb3mGREMxVg8dqc5760AkiR3x3I4AogKY+j2EtiyGbdP23Z7JEuzIsbnMKr1Vos
	 Tk2HAhkSaATROyA7nCBBUrCCSIMTqfMcVz+ftnJ6GBfaxu1F5a53vYEz0YtUm54WifGsp
	 u8eB2oFKFJr/ioE/fC5fdjp8syYdFhLYt+QBrOpg3gwf4C0NQ/A7M4iRRMDWS5xckrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgFMx0HN;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE09606A321
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 08:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE09606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgFMx0HN
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1904236a91.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 00:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630856; x=1797235656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QPaQqQ74shodJQrWmMKPzgmUSogdrkG3GYfkKQmBTLk=;
        b=ZgFMx0HN0vAKiL4sbc5HMxvFKt78fzl6JAmeI4zU+330JCv6pDvC9jbJY190+Phc9e
         qSQXcimixUMYjiwhqb6JY4Dc+Y9Ij6V3Wn+J/1+tSJsF4WOE/cjjylE3fomUuHvO+sWh
         s86a/jYCb7bR/++oxG/GOumPWQgXk14j0ueqO6xq1DMD93/SK7joN59m0szNsAuNfxQU
         S52FA008BG4bt5b8WuxLYTMUF/4jmgFIUxtJ6aAEfnZXOHSppYALMeaW482KaKArgKdy
         52gMnbBYO7GXV7lQjh4TiQg0WeSB3xuLfX04URGcotmYTOofm3aPeVuL1rLheT3E2Fbm
         Uhow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630856; x=1797235656;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPaQqQ74shodJQrWmMKPzgmUSogdrkG3GYfkKQmBTLk=;
        b=n4h/nVBla2QdL1Jvw/VcF3ExSly/PBfHGz7znDRKR6LM9+Il1AzCf4o0Xh+p8BPdCD
         ar7s2V6ncR6+gf9Zl024lzkV3MHVQ5N5BIl8HhAkVODoCxOeMromZ21GoG/ymMUy7IAd
         5N5rWHI++CtSFBkK3+BpiMLl0pJT/gAub1ZrVm4ndNuQrd7geDhAo5kHv4j/ujCmIjaB
         08wdKvJl7lLonJ065vpQc7On8O2Vn+m1KnZ0w6+RK2g31BVYxgdZuo0Cjw2f2cSgAsFR
         n2gFpf7Tw2DVspfGtSCydqVi+YuJNDu/ufcmJOkrPHnzAfy1oCZZT8pycQ4kCMD8q12R
         xM4A==
X-Forwarded-Encrypted: i=1; AL+hErEeKx0D93IaVPdIqvzIWnb1Z4OPqRwGxfxQgMYlHDMiR2TsmNr9XeGOfB+HWPLOJjg42On8hhyLhRbmuMmYCQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRWKo7RDJqnJTOnhsReLjuTfx1BrLAcaXbw+p3bvJ0Vb2W7oI0
	GTOjG3riqKtb/S/KFfJMS3LKLu04ACeYyibNMNbjQwKdKLlWVhtd7Bll
X-Gm-Gg: AZFdTZexh11hXCJVY9CmXFPIigNkyNEEcfDXKecny0BQ49Yc40dxXwzb41NGLwEaVw2
	wLuBQ9EDQ76pIDOIX2iYloJzNmYESlzU9/wrm2XRerJivKnVJTsOE/71GcQe7EUBejo8OubHOLJ
	eVZuduY35U7+RZDceCuNntGk8pUsVfX/IRgFnk9m6Q69F3pCckOBguQpX2WW3dx0ic2DY4JftrM
	ovdm2wu9/etvL2MTZ2GLPfsnS9tZT1hUp3OyhoUqV1Ucg0fNPZIZToi4JQLQ0c1cg0v9oFYuf2H
	DYb0NlpNBa3aR32Pei3mCQcMNJiC4wBpzGsjqsnKG4BUkn39Y1IuPtyQnhWehDZ2NMBGBHR889J
	FQeK1TuNetdXlm+K5J7moyjjtnd5ge9GWp4lUZacilzvYmTkDcuukpr8MkE2GXk0q1zdSxSlw6p
	8PfdLyrwPLorTsxbl8v3EnNXcP6BXwGeNuWd0ifeYKBw5zdHRwdVUwWOzqj05xgyelbNijVAuE7
	DwGV7FoKQv5y+gZ7pzWa4Cz3C+GPjPIvBIeR6YV7uLMTGhZtMsebNckf/0jUzu7r7C8B4TlXNm5
	zqHq8XucYVTw3TWFKlf7l6STcp34A0Y0/bs4GrW5H9cSq+dnXyU31g==
X-Received: by 2002:a17:90b:3c42:b0:3b4:f507:1f38 with SMTP id 98e67ed59e1d1-3b5cb638dc8mr8931705a91.6.1796630856383;
        Mon, 07 Dec 2026 00:07:36 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0cc88c543sm1865055b3a.39.2026.12.07.00.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:07:35 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Brian Norris <briannorris@chromium.org>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: mwifiex: fix skb double-free on TDLS frame error
Date: Mon,  7 Dec 2026 16:07:30 +0800
Message-ID: <20261207080730.3314967-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Both mwifiex_send_tdls_data_frame() and mwifiex_send_tdls_action_frame()
allocate a sole sk_buff reference and pass it to
mwifiex_prep_tdls_encap_data() or mwifiex_construct_tdls_action_frame(),
calling dev_kfree_skb_any(skb) if the helper returns non-zero.

However, the IE-construction failure branches in
mwifiex_prep_tdls_encap_data() and mwifiex_construct_tdls_action_frame()
also call dev_kfree_skb_any(skb) before returning non-zero, while the
default switch branch returns -EINVAL without freeing skb. On paths
such as WLAN_TDLS_SETUP_CONFIRM for a peer without an existing entry in
priv->sta_list, mwifiex_prep_tdls_encap_data() frees skb and returns -1,
causing mwifiex_send_tdls_data_frame() to free the already-freed skb a
second time:

  BUG: KASAN: slab-use-after-free in sk_skb_reason_drop
  Read of size 4
  Call Trace:
   sk_skb_reason_drop
   dev_kfree_skb_any_reason
   mwifiex_send_tdls_data_frame

Remove the redundant dev_kfree_skb_any(skb) calls from
mwifiex_prep_tdls_encap_data() and mwifiex_construct_tdls_action_frame()
so that skb ownership consistently stays with the callers on all error
paths.

Fixes: b23bce296568 ("mwifiex: add tdls_mgmt handler support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/net/wireless/marvell/mwifiex/tdls.o with W=1 on x86_64
(0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN QEMU
guest via mwifiex_send_tdls_data_frame() with WLAN_TDLS_SETUP_CONFIRM:
before this fix, KASAN reports slab-use-after-free / double-free in
sk_skb_reason_drop() via mwifiex_send_tdls_data_frame(); after this fix,
10/10 iterations unwind cleanly with -1 return and 0 KASAN, BUG, or
WARNING diagnostics.

 drivers/net/wireless/marvell/mwifiex/tdls.c | 48 ++++++---------------
 1 file changed, 12 insertions(+), 36 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/tdls.c b/drivers/net/wireless/marvell/mwifiex/tdls.c
index c71ffe839..41b140e4c 100644
--- a/drivers/net/wireless/marvell/mwifiex/tdls.c
+++ b/drivers/net/wireless/marvell/mwifiex/tdls.c
@@ -488,10 +488,8 @@ static int mwifiex_prep_tdls_encap_data(struct mwifiex_private *priv,
 		tf->u.setup_req.dialog_token = dialog_token;
 		tf->u.setup_req.capability = cpu_to_le16(capab);
 		ret = mwifiex_tdls_append_rates_ie(priv, skb);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		pos = skb_put(skb, sizeof(struct ieee80211_ht_cap) + 2);
 		*pos++ = WLAN_EID_HT_CAPABILITY;
@@ -499,17 +497,13 @@ static int mwifiex_prep_tdls_encap_data(struct mwifiex_private *priv,
 		ht_cap = (void *)pos;
 		radio = mwifiex_band_to_radio_type(priv->curr_bss_params.band);
 		ret = mwifiex_fill_cap_info(priv, radio, ht_cap);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		if (priv->adapter->is_hw_11ac_capable) {
 			ret = mwifiex_tdls_add_vht_capab(priv, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 			mwifiex_tdls_add_aid(priv, skb);
 		}
 
@@ -528,10 +522,8 @@ static int mwifiex_prep_tdls_encap_data(struct mwifiex_private *priv,
 		tf->u.setup_resp.dialog_token = dialog_token;
 		tf->u.setup_resp.capability = cpu_to_le16(capab);
 		ret = mwifiex_tdls_append_rates_ie(priv, skb);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		pos = skb_put(skb, sizeof(struct ieee80211_ht_cap) + 2);
 		*pos++ = WLAN_EID_HT_CAPABILITY;
@@ -539,17 +531,13 @@ static int mwifiex_prep_tdls_encap_data(struct mwifiex_private *priv,
 		ht_cap = (void *)pos;
 		radio = mwifiex_band_to_radio_type(priv->curr_bss_params.band);
 		ret = mwifiex_fill_cap_info(priv, radio, ht_cap);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		if (priv->adapter->is_hw_11ac_capable) {
 			ret = mwifiex_tdls_add_vht_capab(priv, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 			mwifiex_tdls_add_aid(priv, skb);
 		}
 
@@ -570,21 +558,15 @@ static int mwifiex_prep_tdls_encap_data(struct mwifiex_private *priv,
 		mwifiex_tdls_add_wmm_param_ie(priv, skb);
 		if (priv->adapter->is_hw_11ac_capable) {
 			ret = mwifiex_tdls_add_vht_oper(priv, peer, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 			ret = mwifiex_tdls_add_ht_oper(priv, peer, 1, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 		} else {
 			ret = mwifiex_tdls_add_ht_oper(priv, peer, 0, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 		}
 		break;
 
@@ -767,10 +749,8 @@ mwifiex_construct_tdls_action_frame(struct mwifiex_private *priv,
 		eth_broadcast_addr(pos);
 
 		ret = mwifiex_tdls_append_rates_ie(priv, skb);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		pos = skb_put(skb, sizeof(struct ieee80211_ht_cap) + 2);
 		*pos++ = WLAN_EID_HT_CAPABILITY;
@@ -778,17 +758,13 @@ mwifiex_construct_tdls_action_frame(struct mwifiex_private *priv,
 		ht_cap = (void *)pos;
 		radio = mwifiex_band_to_radio_type(priv->curr_bss_params.band);
 		ret = mwifiex_fill_cap_info(priv, radio, ht_cap);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		if (priv->adapter->is_hw_11ac_capable) {
 			ret = mwifiex_tdls_add_vht_capab(priv, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 			mwifiex_tdls_add_aid(priv, skb);
 		}
 

-- 
2.53.0
