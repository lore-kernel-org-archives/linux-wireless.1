Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592884;
	b=RUPxAfbTDmmXxYF30jRWNfVhUIMbGpKoi8RQ/OfR1X9zc3y7RGHEjbuqds9pUJVYcVC8
	 0CbRrHT/N+3ZFhDensAsu83IeUmVCbgsKC9neO/WKlPBjs0U952MHZofZLpL0UuLBmFX/
	 5E2vxpzPL3vZg0c5mKl9aIpdtJB0egH01SAmyKFd/aLkDc73cSYfzuKRVomRJfEqSMXOY
	 ywuEuWJHQhYrMXwrAToSrvmufQgatBxjcLdZAa8OceWOy443QXG+xI/3FLmJ3xq74Z6M9
	 Y0Xe1fpTrkHwhqr2ZdrUcNaguZPfWMUuEFhcrtC6XI7Sioef4lVo0CAROa3RF1fDjlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=;
	b=RqJb/RGTVewVZGWzju9Xg01QGu98TQ2FWUSsF3xuD6Tmg6XOq0mXHuOZw2qbQsNfPz3t
	 wBftp1T+du+I7xahIDyQbmfL4mGbU0iYgpgXZaWXK96lEFY4EerehGJjVi0SiQPa0Vi+A
	 Tz/yVp9c7dLAPuOyfKDbAIDRqnjx/Y36TKlAZ6xW/g4AouBRp7CFjI5rCS16dVjLJ7a32
	 p4Kuc0wyz8G7J6Lzm/7rNAm4UEmt6QgCOEYW0cEPDolXu2Y1vutDClV3C75ewZk+Oq9ml
	 iZZC5nKpF0vkgK+B0Ubesqt0vz+DEr1wAgvBO6yVX576tpRD/gJd62L5Ut09gpdu+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ebxz0evw;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DB4606A69C
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 21:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DB4606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ebxz0evw
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3206413a12.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 13:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592883; x=1797197683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=;
        b=ebxz0evwww4ej6iMA43aRKc0gBFMFrilljwiKqa+2kGrCd/kiqSaGIY0YaorRnyApT
         toPWkyTpcTT1vCS819jwZcCceTibfBVdgfzjzpfPVnG0mgBwuMtKn3ksf5NKO35e5Ax+
         IoUN+/JwEA61xbPJiZIPUsEtZYhQCdov+SZMnw2qbs4QrKegpPh6Ge2NEVYaVR4QzsM/
         cbWbgO/wQ1jsHftq27k/bIC4geNffaI9DPQ3yE217cxGmjG0Q29gg+yqwhahT0up8d9U
         SZqT8p1PNFilRhKIaiqScuWl/cuCCn6N5lmk0Qdf8102SCRMKRg8SDCLd+VEyiVcDKna
         iTCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592883; x=1797197683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=;
        b=Hsfsx410jOfhzHMjyjjVbLbhxjdS3AgH3UqOnBENpodNMmeFRIlSn07Wn1F7N+6uqm
         O27RUzAbg5NS6xrwi4o/ynHeKuOgAW/sKxlVgK6hixIr7fRGxzrC9SmFasCjjMhqHywt
         yuInous2FF4DO3pFBwuwta+jcGCPIGyiA4mqKxkYkS1Bs+3QrXd0HxzjQtvcerhGCc4Q
         RaZhqIrBSjqi13kZbaHtHsignrnfYNeOlAb8Xw07+8tDwloA7Tx1NGe2jwV8Fc+yBslO
         hJn1CFeTljfcjXU4dTmLAzJwM0Z04xUQxzN9mg1G+02xkCt1m38nGl/pPYCx6iXrKqq2
         Qy0w==
X-Gm-Message-State: AB4q+uH8fKWbguQYq+Rzhoe80TuqAhqR8xkoEBDlmQEZOzKqbRZHHf49
	AVo7fV/p/mrNfvX25HodFZ0c9xZCvnOfe+zz96Tl0WBOEF1Uc5NVPA1h1E3jx+QG9eHOzDf+pP0
	Eujl3Arfp
X-Gm-Gg: AZFdTZf2c/qirDPrZXrBf1wi4P7/pEhgXZwufbd2PVc8U01OSasp05bSNHhAJZpTYoE
	5pfKNEuk7MjU7tAMRbKorVXxo2fb/OpWPmXPojL1mkpTTtE3ISr977rOjxQrQl/6drVZbeWJ/bL
	Eeq5mGSRNylUDmJqd/t4O5SMiTwI44rKnv8HQ7gPWxc8YQu9XgJwj1vfNnO+WOmB6SRU6RBtOsr
	dHe7XO5yUfYSPD4ensdSMil0DWKilI8ocFnXpjwZH4SOaIFAYgbCpaAxGspcuyW1gc+WjyxlTDn
	LXbnDobEYM6nM6psT6ncBpNbmH+bUQ+RcOpooSsMIfmnIyBrjetgpLArHfTLqmPtDCkXXBVgyKE
	dsE7Ihb1/riAwom2ywLVhXT/tzc2JK/l1kaekCY3q4W8HuwyRS/4jQspVa+oNjfr/94FtaoNGgs
	56Ky/iw5olkS6Z+g8XkbFLfELMNYXr1wQoof95F0FUzijlNcFG3+M7PlHwhkO8VIwq1v7m61g8F
	EIVIPTgquf5vj0sVxPB66SqNYvcWn17IBb8XEa+WnPcMp+aB9mULSx3wHjdJ3STgJgPu39Csjym
	yjgzTBt2DBAkOT+m6Rts1M9iNFwV4Qv7iwXPygk6+yBGE/5GvlGcmuTsSPJBdW8mqWmEv61s3nP
	CFSt4nkmFyt0bTgfjs2hZMMo3W9SmZf8nx+YuxvLy/Gr2+K2i44MPEyf8peyLKLRLm3g7w3PKMV
	IuoYItRCwm0YNSb9bWkrA59R52hNmqO6e3un9J8zpx9nJlFXupQ1YEx98txUDKM0RXlEEE4PLnO
	MXaDXOtqGyXhcPpNC13N9SYr/8mzyVGenzC8EJs4Yu7hId9qmKF6pKvlj0cjfLkHj0ifEsUVoP+
	Vy+BXFf7wOuXkEukCGcyPvUxRasw4XRQVmBXWNzmDy06
X-Received: by 2002:a05:6402:1d4d:b0:6bb:7b26:d01a with SMTP id 4fb4d7f45d1cf-6bcc0c58c2emr4498484a12.11.1796592882793;
        Sun, 06 Dec 2026 13:34:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 6/8] wifi: mac80211: take the TID of an 802.3 frame from the driver
Date: Sun,  6 Dec 2026 22:34:31 +0100
Message-ID: <20261206213433.2093409-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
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

__ieee80211_rx_handle_8023() clears struct ieee80211_rx_data and never
sets seqno_idx, so ieee80211_rx_8023() counts every frame received with
RX_FLAG_8023 in rx_stats.msdu[0], whatever its TID. The native path
takes the TID from the QoS header, which an 802.3 frame no longer has.

Add a tid field to struct ieee80211_rx_status for the driver to fill,
and use it as seqno_idx on the 802.3 path. A driver that does not set it
leaves it 0, which counts the frame on TID 0 as before.

Fixes: 80a915ec4427 ("mac80211: add rx decapsulation offload support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- No change.

 include/net/mac80211.h | 4 ++++
 net/mac80211/rx.c      | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index 32c1e68e33d7d..969d96d0bbef9 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1770,6 +1770,9 @@ enum mac80211_rx_encoding {
  * @ampdu_reference: A-MPDU reference number, must be a different value for
  *	each A-MPDU but the same for each subframe within one A-MPDU
  * @zero_length_psdu_type: radiotap type of the 0-length PSDU
+ * @tid: the TID of a frame received in 802.3 format (%RX_FLAG_8023), or
+ *	%IEEE80211_NUM_TIDS if it has none; counts the frame in the per-TID
+ *	statistics of its station. Not read for other frames.
  * @link_id: id of the link used to receive the packet. Set and used by
  *	mac80211 internally, it uses @freq set by the driver to identify the
  *	correct link per vif. Set to %IEEE80211_LINK_UNSPECIFIED for non-MLD
@@ -1813,6 +1816,7 @@ struct ieee80211_rx_status {
 	u8 chains;
 	s8 chain_signal[IEEE80211_MAX_CHAINS];
 	u8 zero_length_psdu_type;
+	u8 tid;
 	u8 link_id:4;
 };
 
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index a2356cd176914..9fabc9b5a9769 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5303,6 +5303,7 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 				       struct sk_buff *skb,
 				       struct list_head *list)
 {
+	struct ieee80211_rx_status *status = IEEE80211_SKB_RXCB(skb);
 	struct ieee80211_local *local = hw_to_local(hw);
 	struct ieee80211_fast_rx *fast_rx;
 	struct ieee80211_rx_data rx;
@@ -5313,6 +5314,8 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	rx.skb = skb;
 	rx.local = local;
 	rx.list = list;
+	/* the MSDU count of the station is kept per TID */
+	rx.seqno_idx = min_t(u8, status->tid, IEEE80211_NUM_TIDS);
 
 	I802_DEBUG_INC(local->dot11ReceivedFragmentCount);
 
-- 
2.53.0

