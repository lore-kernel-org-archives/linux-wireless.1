Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567981;
	b=NXMJ72/Ih8b5B5LsuBtA4YvUTlKWHK/KhIwtWfRARX4H/dGUICRwcliSufSmJgo2HAa4
	 uTfevgBCJe2rJDjprqeEUT2isGANn+i3FeWFu8VizUQ+D6gQ2Icz1PSFpeMG6VWq4bjw8
	 8wofD9Zu64pLmKCgZ0umb+W8BzXIyRzdNifBTv+ZFhzIH50RY6UWPa3mC8HnT9RmUQckE
	 HeHqjxy+2xRB3gVFkNjsdPRwD9fhlaMJiXGmYfnx0cZ+1n7zA6dmabl0037NKLmvkgFHk
	 8uGPbIDPFUbgJfh8FmdItfOTnR4ydBSMZxUsVC2/b80FXPDqQ9NPRyWTTQYbdBhcw1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ddxbHG26tz0zUU9kH9tHfFQOpqUsvB9GePJbZSNh4I4=;
	b=JoSsVzSEX9WFPmmrr2QLTBJ8nvOVLymsvOY5MRzAIsXtFqJnIChYRle76hCq9Uqg05EM
	 SM4W6/Rh7Ebp3GFc+mwR4wFY0BVOl+4iYwFZYsx1vZYsFXWrkQX3OMgTCbcSF2L25ScMv
	 F9kq7lS9RTHEpbIBrnnkdV+iNSF9R7mowJ5o8rkguOwElKjK5rrK1hW0v1cqv2+LNs/Nn
	 L8u68EhW7h0FskGwOAuIrE1CHfCYUzPA1qE9SCrkYvUqb8JKTyX8m7SMWoipGX76zFxz8
	 7BKjT6FtT2QjPodXGBtvLKSbMXysV3bjCafZ4BGIu8LeswttZjawn5u4MnHESfiJseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S40+ISfc;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDAB606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 18:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDDAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S40+ISfc
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so45892435e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 10:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798567979; x=1799172779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddxbHG26tz0zUU9kH9tHfFQOpqUsvB9GePJbZSNh4I4=;
        b=S40+ISfc+5ldjiUDercoCjffDs75V3IOVPeFl0eRdIT64FIokYecm4rHadJnrZRdOZ
         1EsTnVZRrbeaifF74qPQ03qJApGfz2f/ueGdz3+SPfcZDuY9F5rqfWrrLmngdsjMPBSW
         4kQ90Lr5Y7lqmri8eOAzcQoRJngKI5tT7M7dtIQ3IY6hnj1JN+17HdxqARyHd8sVbry/
         0nL0lBYDDZOjPEvRWmziNmxls5dfahawbOI19WP57Xy6/ybm1qGdeq/LBySkL77FMRoc
         5PizBtx82fOCQoTvyH4gtLHU96W+8U4TA+K/Za5wwL4BitNnbr93S0uO9lOn6MhxHx9f
         2TcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567979; x=1799172779;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddxbHG26tz0zUU9kH9tHfFQOpqUsvB9GePJbZSNh4I4=;
        b=nt7EFH3VeF3tBxD4+oiZksji40iadeR1CLe2RaKC7Rtm61+erERq+vM5qegdA70xNs
         nM2gPqr5DXwPNt4R6xkvL57R2O8d+SI2nBjZAh+0LgZ6Cqi5RVYs+SlbrW6Q+W4XbOwV
         dO+Esj1HesOvKx1uB339RVXmbAWyAuRsHJYS5T6keQdbmygipgCo8hQGkfJGipXDWtPw
         rYO+sp51o2IR4sVquy6kAt3SBRtQQLEmiBRI2IuBgIWW4ju/3Cl1qjp3Dhrk4O9vBOJ5
         uH74VU7KZ+p/5XnZ3KRZPKXdS1PE+VhxbbIJWLp99k+Jta3fzjle/tR8CMJVyycreJ7H
         pBbQ==
X-Forwarded-Encrypted: i=1; AL+hErEvq0uJqc/UEFQ5Fo+UUeCMjC6uZEmWTy8p6BAVkk7cxt4CFr2ncFy57RFfkkMpu12Hf0E9ffCGtaSC6vTD9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGe410HKtkmD2V7oyelgwpqnD7rZOD8BD3hn2o3X2PImrwl+evA
	WBMMOTTYPTK1Y84PfMcW67G5HS5CPaFsybRBxyEzWdWUw3CO9OpVSjba3CIIruwD
X-Gm-Gg: AZFdTZcW0xCsCu+MDGmsBlgDm7aULDhCOd3e/wLOMkZi0tgzVIqlG/hZOZkeSaqsF7b
	z2EDKM0tjFrlWfFAHl4KOO/H8zoxExyrgAaYNz6aH3Tn2BmKSRmZuPoGYzV/ssuWMlwNB1MSEg3
	dhRNZmGYYNU60rD1zytVsz3JbKRHnp/lx6KgHfM6UXMq0CQMalP59leblcsuy6+teoHcjqmLTaB
	swVsLRLnxJfe2msWoIVGw+TldBTC+ok+ae24C8LApK+Kmk7DrRhsTwCFBd+StG2X5M8CT7/+NQ4
	XSki9At8/sxoGrps993Bf6skdhGWalTBCvvweTnReCNIlM86vbvDM+xPqPcaodMqLWVVOakH4aM
	wwhs+Abi/coK97Upos7Xb3qpTUcZUgH7kWB0c/073gynzr5wagQBcUqAsrY6UkKsHvab8cOXQGc
	e8J1RrscF+jKfsW7cpSUAg9D9AXMn0E60+2cHYZpPsXHxwEd3eQ4eVI46iZzxcuLWri75BAumRf
	kvR0xj5UinBVEnXG+qoTaMBVu/ANh1YBzLYGlynEpt02eZDaQX0RCbUv5c8FqIVuiu5ErixoH1B
	n5xiNuRR0vqN5CN155U2Iz11+jEsS0OKJPgRgHbsbG3yiL09UnHENv10KrVOi7gmpjh/XsLaMAm
	P7NNJEN8sW8WSEN1Ck1wGh3/OseixKEeCo3PTX5PjDJBNNWxB+calbANLFamXXGcxaRdAc0te1i
	orsU612WrMtQXct8qkAyGGWqSTzuoYWbtIBzhhmgOVRWtZ2Em4SU8ULk2PO0N7GkIz3j0=
X-Received: by 2002:a05:600c:3150:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdcf8cffebmr393336025e9.20.1798567978927;
        Tue, 29 Dec 2026 10:12:58 -0800 (PST)
Received: from localhost.localdomain (90-154-202-172.ip.btc-net.bg. [90.154.202.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm589154045e9.10.2026.12.29.10.12.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:12:58 -0800 (PST)
From: Georgi Valkov <gvalkov@gmail.com>
To: briannorris@chromium.org
Cc: francesco@dolcini.it,
	jeff.chen_1@nxp.com,
	rosenp@gmail.com,
	miriam.rachel.korenblit@intel.com,
	skyexpoc@gmail.com,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	gvalkov@gmail.com
Subject: [PATCH] wifi: mwifiex: use a separate TID for group-addressed frames in AP mode
Date: Tue, 29 Dec 2026 20:11:14 +0200
Message-ID: <20261229181114.21383-1-gvalkov@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In AP mode on the 88W8887, group-addressed frames go on air as QoS data
on TID 0, with sequence numbers taken from the TID 0 counter of one of the
associated stations.

An ESP32 station applies these frames to the reorder window of its own
TID 0 block ack agreement. When the borrowed sequence number is ahead of
that window, the window jumps forward and the station drops all unicast
frames as old until the AP's counter for it catches up. It stays
associated but is unreachable, in our tests for minutes at a time.

A capture shows the station's BlockAck window moving to end exactly at the
sequence number of a preceding broadcast frame. Sending broadcasts at a
high rate reproduces the problem within minutes.

For comparison, the same ESP32 stays connected to an mwlwifi AP (radio1,
88W8964) on the same router (WRT3200ACM). There mac80211 sends
group-addressed frames as non-QoS data with a separate sequence counter.

Send group-addressed frames with TID 3, which belongs to the same access
category as TID 0 (best effort), and do not set up TX block ack agreements
on TID 3. Unicast traffic with user priority 3 is no longer aggregated.

Tested on an 88W8887 (SDIO) with firmware 15.68.7.p189. A capture shows
broadcasts going out on TID 3 and the ESP32 station answering broadcast
ARP requests. In an overnight run with concurrent broadcast ARP requests,
24000 of 24001 pings to the station were answered.

A six minute broadcast flood was also captured. Of 9757 group-addressed
frames, all on TID 3, 4720 were numbered ahead of the station's TID 0
sequence. Its BlockAck window stayed in step and all 382 pings were
answered.

The host MLME path (uap_cmd.c) has not been tested.

The analysis and the patch were developed with the help of Claude, an AI
assistant. Reproduction and hardware testing were done by the author.

Cc: stable@vger.kernel.org
Signed-off-by: Georgi Valkov <gvalkov@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/main.h      |  2 ++
 drivers/net/wireless/marvell/mwifiex/uap_cmd.c   |  2 +-
 drivers/net/wireless/marvell/mwifiex/uap_event.c |  2 +-
 drivers/net/wireless/marvell/mwifiex/uap_txrx.c  | 14 +++++++++++++-
 4 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/main.h b/drivers/net/wireless/marvell/mwifiex/main.h
index 5dd01bacc7cb..856491e7dc6c 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.h
+++ b/drivers/net/wireless/marvell/mwifiex/main.h
@@ -307,6 +307,8 @@ struct mwifiex_tid_tbl {
 #define WMM_HIGHEST_PRIORITY		7
 #define HIGH_PRIO_TID				7
 #define LOW_PRIO_TID				0
+/* TID for group-addressed frames in AP mode, never used for TX block ack */
+#define MWIFIEX_UAP_GROUP_TID			3
 #define NO_PKT_PRIO_TID				-1
 #define MWIFIEX_WMM_DRV_DELAY_MAX 510
 
diff --git a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
index 1c0ceac6b27f..87cfa6e54897 100644
--- a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
+++ b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
@@ -910,7 +910,7 @@ static int mwifiex_cmd_uap_add_station(struct mwifiex_private *priv,
 	}
 
 	for (i = 0; i < MAX_NUM_TID; i++) {
-		if (sta_ptr->is_11n_enabled)
+		if (sta_ptr->is_11n_enabled && i != MWIFIEX_UAP_GROUP_TID)
 			sta_ptr->ampdu_sta[i] =
 				      priv->aggr_prio_tbl[i].ampdu_user;
 		else
diff --git a/drivers/net/wireless/marvell/mwifiex/uap_event.c b/drivers/net/wireless/marvell/mwifiex/uap_event.c
index ba1bdbbff687..ee0e9231480c 100644
--- a/drivers/net/wireless/marvell/mwifiex/uap_event.c
+++ b/drivers/net/wireless/marvell/mwifiex/uap_event.c
@@ -170,7 +170,7 @@ int mwifiex_process_uap_event(struct mwifiex_private *priv)
 				       sinfo->assoc_req_ies_len, node);
 
 		for (i = 0; i < MAX_NUM_TID; i++) {
-			if (node->is_11n_enabled)
+			if (node->is_11n_enabled && i != MWIFIEX_UAP_GROUP_TID)
 				node->ampdu_sta[i] =
 					      priv->aggr_prio_tbl[i].ampdu_user;
 			else
diff --git a/drivers/net/wireless/marvell/mwifiex/uap_txrx.c b/drivers/net/wireless/marvell/mwifiex/uap_txrx.c
index 318bd4ed8399..9c178cc6a5ca 100644
--- a/drivers/net/wireless/marvell/mwifiex/uap_txrx.c
+++ b/drivers/net/wireless/marvell/mwifiex/uap_txrx.c
@@ -479,8 +479,11 @@ void mwifiex_process_uap_txpd(struct mwifiex_private *priv,
 	int pad;
 	u16 pkt_type, pkt_offset;
 	int hroom = adapter->intf_hdr_len;
+	bool group;
 
 	pkt_type = mwifiex_is_skb_mgmt_frame(skb) ? PKT_TYPE_MGMT : 0;
+	group = pkt_type != PKT_TYPE_MGMT &&
+		is_multicast_ether_addr(((struct ethhdr *)skb->data)->h_dest);
 
 	pad = ((uintptr_t)skb->data - (sizeof(*txpd) + hroom)) &
 	       (MWIFIEX_DMA_ALIGN_SZ - 1);
@@ -493,7 +496,16 @@ void mwifiex_process_uap_txpd(struct mwifiex_private *priv,
 	txpd->bss_type = priv->bss_type;
 	txpd->tx_pkt_length = cpu_to_le16((u16)(skb->len - (sizeof(*txpd) +
 						pad)));
-	txpd->priority = (u8)skb->priority;
+	/*
+	 * The firmware sends group-addressed frames as QoS data, numbered from
+	 * the sequence counter of one of the stations. Some stations apply them
+	 * to the block ack window of the same TID and then drop unicast frames
+	 * as old. Use a TID that never has a block ack agreement.
+	 */
+	if (group)
+		txpd->priority = MWIFIEX_UAP_GROUP_TID;
+	else
+		txpd->priority = (u8)skb->priority;
 
 	txpd->pkt_delay_2ms = mwifiex_wmm_compute_drv_pkt_delay(priv, skb);
 
-- 
2.56.1

