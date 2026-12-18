Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595467;
	b=nc2bA9b/K9X5l/IrT5eVgynmnjk2+GAD/retMUMxJsuw9yuvChVgCw3b0MKQxEGWqpkT
	 D25fPdxlrUtnZusF3NjwBm2TmbE/ouRT6LxaLxTabtcSKnxIu+6hBKZ5ctyK+/rBGk4kg
	 YLTcjNqnnAcC26Tv6Z4MM/OMh7xC3/jt6ui6yg5g6P/xj6lcDQ9cDKhfb0ED71LZ9HDyz
	 zrSXUl+F72oSgA31pUFcMU6pIWv7OzIQaQ1PKzukFDKhDJ626VCnxgFYvry1OHSahLhYj
	 5L1zJX8mtM5M28DW8nObnabQQNnfuker7jwYRlZpOugLtXj4F7jkMj9moBS2UNf7bvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bYlHEj8I6E86kL358NefYZ3HGLxqHvRSML0ag4/M3WI=;
	b=kHadTKwmPKYN/5HhZ+hJY3XDRqUwTQ0MbhO8KJLbrQXyV/TP4oBMXEAUhFPWFw0axLJe
	 2DjLOoP/YmGw4INXugl729907XPeu9rY0y+9wE07aJF90Ud1xBlA/Jk3vqjRDkDAW+MW9
	 DlGRXue8dP6i7Xmjj82xTwZ91gKq/YuLhpOJpUO0wIifBWvic9ncOGeUoZ57gQAw6k0z6
	 18p6W4mAPTMgSSaQNJZQZsqtGoNzU27jNt41Sp8ONTOGGa3JrCAbvDROuZGQRIXahu04e
	 LyXBlhtloXDrySYntZGbsOwO/Yy2YdGs2Jgswc749A+W/caQkHHGn5RMcD4Tz0m3SfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6sTTSM5;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720E8606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720E8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6sTTSM5
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1384787e87.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 04:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595466; x=1798200266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYlHEj8I6E86kL358NefYZ3HGLxqHvRSML0ag4/M3WI=;
        b=h6sTTSM5bgI66AdlAX49NNnOzQyjvg068cHdmJk2N8eB1fr0zXUbF/B3NK6+y4y8ka
         PfZQuiCHWI6xPklhMhTKgC2VCINU/1aUKGKDsqU3POFz27fFDbPfP5LD3l62FndCUByc
         7UoPT6DW3aZgtTw9lHnelLPd0JS3li8E/jntY1plDqdlflPJCUSuaQM2dwZ577pf9LNb
         d/2GoETJGObTDA/gfcVJoioCUALJFTiOgljLOggAwZG7+/StcUihFqDe5WQnlIx/hxJz
         XlMJHnN2q9mR32m0Ak7eWqyiEzzojSsquL28cP4kk/7TSMBSt/K+kgVgBlP98Q1Bm9kq
         8YiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595466; x=1798200266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYlHEj8I6E86kL358NefYZ3HGLxqHvRSML0ag4/M3WI=;
        b=dFYeC/eV6EqYAYIYV2uF/IljSnfpxLkDhqEAXPo7P+OzJ8ywlffeAwWI7HTg8HrQyA
         YfZ7ulgHt9G68ux/XSqQPFKC6vOc22HkaxITtCtNPigQDL82L1HkSY6eK6RbHOJlE9ga
         8yqzor5WOD+sqyLaPHz7v5zAEJTcYgN9Z3xCqCKll3winxz/OOXO4vkq8mT9kiu00gla
         /12bq8NkFFfIEYMgDzJkTfYqFvxjQQpmyixEXra0Xu2MCRSKZPTE+OxbjdkvUOZsdLEx
         XG9urfGY2dPT7+QwCP+2rHF+mOmZvcjt55qagqN9LV2X2WpI1KpSSYz33KP2+8ncTdi6
         g/7Q==
X-Forwarded-Encrypted: i=1; AL+hErF9K9W72llIPzyaovt/c2JnW47tIThfxR+f/eFI3kyxMLEBfxTSJI/B1arhnnacC1nOa0/eKY55f9xN5oQloQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHV6VQpPemfmehKcw0nXup/9mO6U6W1/8q1J2i5K/2l5a/Eam+r
	w8paIRdzn4oZ9IzkGYRP0UkpxzUFKreVegD+FOCUPShd/vEHu/1ToIfPs5SQSpn/3OI=
X-Gm-Gg: AZFdTZf3Ne5fW9CBLkjucWGmWEmO8oyzYXd2SJMmTIGR74RFX7st8xhdFYF2dPGDq8q
	x6PdijJcrzWdQlK8adgpKjk6T1GDa90F9PoNUV83LZQTOU5lVXxX75DeGW+Rd8LiCrYh+coQnFB
	ceVREjK+M6b7svAoabtYWXThIqrDuk/d6K6ALxr9UiEi7rNgQxjm+OE1jhjGga2wvsMbMJy2gaq
	bzfuE1gkty7AbOUI9Bs/zR+oM9SDEHa1/BO/VMrkyol4cXwPed0BRvCUz8ZeOXOzLUxsw84OZAU
	Lns+O6mebo7JKUN5rqrz5YNP/A+NnsAIfJekQaPbLo0DTPrJ77mhjxh0EQ0Z935Emn6ddTqP5VP
	JAz9QcOE+t/erJTh5FtfRNbod+hr5Lk4aEkguCUyckK9NDyO2AWzGc1R8weDv60GjWgNOfsuUt1
	037Y0HP/B07NqV3HVwxAtepY244L+g66a/6uJHbwvr7pMAQ9Asl5E6t4yVRC7SKueEldrZ2g8xj
	06NXx/le803V7UgJPHpOGWBabC5Ub3vRlDML/jIPOPPXQLxkmwSq60aE7QlPLFm2QmqinoVDZ5N
	CoeQOLta3yqDv4LOMqzjbLUvsm1Pj1uyuSBep49SYvFihOjbmzdOdefhWlEcewSpROYSzPqm4GV
	PyrYG405fk2i2dHqN3ygVaffA0jQ+l4HP
X-Received: by 2002:a05:6512:401f:b0:5c5:6ee5:f1c5 with SMTP id 2adb3069b0e04-5c56ee5f333mr416622e87.36.1797595465300;
        Fri, 18 Dec 2026 04:04:25 -0800 (PST)
Received: from localhost.localdomain (163.51-174-76.customer.lyse.net. [51.174.76.163])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5687725efsm602515e87.43.2026.12.18.04.04.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:04:24 -0800 (PST)
From: Odd Anders Hapnes <oddi1985@gmail.com>
To: loic.poulain@oss.qualcomm.com
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Odd Anders Hapnes <oddi1985@gmail.com>
Subject: [PATCH ath-next] wifi: wcn36xx: restart RX BA sessions after pairwise key install
Date: Fri, 18 Dec 2026 13:03:25 +0100
Message-ID: <20261218120325.6601-1-oddi1985@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When a pairwise key is installed in station mode, wcn36xx_set_key()
sends CONFIG_BSS and CONFIG_STA to the firmware again. This drops any
RX block-ack session the firmware already had for the peer, while
mac80211 still considers the session active.

Some APs send ADDBA before the 4-way handshake completes. The AP then
keeps sending A-MPDUs that the hardware answers with a normal ACK
instead of a BlockAck. AP rate control falls back to 6 Mbit/s legacy
rates and throughput drops to 1-2 Mbit/s.

This was seen on 5 GHz with a WCN3660B (MSM8940, Huawei MediaPad M3
Lite 10). With the WCN36XX_DBG_MAC and WCN36XX_DBG_HAL debug masks
enabled, RX_START for TID 0 is logged before the CONFIG_BSS/CONFIG_STA
pair sent from set_key. A monitor-mode capture shows the device
answering the AP A-MPDUs with plain ACKs. On 2.4 GHz the same AP sends
ADDBA after the key is installed, and throughput is normal.

Track active RX BA TIDs per station and tear the sessions down with
ieee80211_stop_rx_ba_session() after the reconfiguration. The AP then
sets up new sessions that the firmware knows about.

Tested on the device above: a 5 GHz HT40 download goes from about
1.5 Mbit/s to about 64 Mbit/s, and 2.4 GHz throughput is unchanged.

The problem was found and this fix written with an AI coding
assistant (Claude Opus 5.5). It directed the debug-mask and
monitor-mode analysis above and drafted the code and this changelog.
The submitter reviewed and tested the result.

Fixes: 701668d3bfa0 ("wcn36xx: Fix Antenna Diversity Switching")
Assisted-by: LLM
Signed-off-by: Odd Anders Hapnes <oddi1985@gmail.com>
---
 drivers/net/wireless/ath/wcn36xx/main.c    | 14 ++++++++++++++
 drivers/net/wireless/ath/wcn36xx/wcn36xx.h |  1 +
 2 files changed, 15 insertions(+)

diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wireless/ath/wcn36xx/main.c
index ad8a4bd910d..3607edcd1a7 100644
--- a/drivers/net/wireless/ath/wcn36xx/main.c
+++ b/drivers/net/wireless/ath/wcn36xx/main.c
@@ -564,6 +564,18 @@ static int wcn36xx_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 						       sta->addr,
 						       true);
 				wcn36xx_smd_config_sta(wcn, vif, sta);
+
+				/*
+				 * Reconfiguring the STA drops RX BA sessions
+				 * in firmware. The AP may set one up before
+				 * the pairwise key is installed (seen on
+				 * 5 GHz), leaving the peer sending A-MPDUs
+				 * that are never block-acked. Tear the
+				 * sessions down so the AP sets up new ones.
+				 */
+				if (sta_priv->rx_ba_tids)
+					ieee80211_stop_rx_ba_session(vif, sta_priv->rx_ba_tids,
+								     sta->addr);
 			}
 
 			wcn36xx_smd_set_stakey(wcn,
@@ -1202,8 +1214,10 @@ static int wcn36xx_ampdu_action(struct ieee80211_hw *hw,
 			goto out;
 		}
 		wcn36xx_smd_add_ba(wcn, session);
+		sta_priv->rx_ba_tids |= BIT(tid);
 		break;
 	case IEEE80211_AMPDU_RX_STOP:
+		sta_priv->rx_ba_tids &= ~BIT(tid);
 		wcn36xx_smd_del_ba(wcn, tid, 0, get_sta_index(vif, sta_priv));
 		break;
 	case IEEE80211_AMPDU_TX_START:
diff --git a/drivers/net/wireless/ath/wcn36xx/wcn36xx.h b/drivers/net/wireless/ath/wcn36xx/wcn36xx.h
index 8c43f67bd78..481bed2628e 100644
--- a/drivers/net/wireless/ath/wcn36xx/wcn36xx.h
+++ b/drivers/net/wireless/ath/wcn36xx/wcn36xx.h
@@ -185,6 +185,7 @@ struct wcn36xx_sta {
 	struct wcn36xx_vif *vif;
 	u16 aid;
 	u16 tid;
+	u16 rx_ba_tids;
 	u8 sta_index;
 	u8 dpu_desc_index;
 	u8 ucast_dpu_sign;
-- 
2.43.0

