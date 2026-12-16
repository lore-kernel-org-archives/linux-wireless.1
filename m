Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423524;
	b=VAgXTQDWiWhH2c36ugB7N5IBV8rUsq9S5X68DMxTcg4cbbGDFqaISTRgt3pgEhIpJZMN
	 1TIhyESGb2jYGvnMheDJwbZ1l6sR8wdglfRURkbqlGJm/imdR9Ks/Ou0kkD1rKN8wf12p
	 /xFTgrxdrL27qNPEcqDxhzDpmVrPge/5x9qrgOuwMAr4X46EFndsj7lWLWmpSNk6bU9xu
	 iJuOPma+SIZcgbnJVGynhdBika+AneNU0eEWYu9DMeEV0pW2CbLt2LRoIcK74bu+SDkBS
	 aqbKLj39ay7lZmB/EkPCgzcMh3iB4No+/Tsnd0497UGcj0mWCaFxQjrBXpF+UWQ7DIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423524;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TI9D6FldjzLGrLi/vfjjGQ+BOcV7VkOM73mJDOuRZHA=;
	b=vVnfjdiY1b5M9MyRHZUK8yCTJmsAjJAjhyJS2hVZ22J7H949SgX8fMsyGwRWkGPt6Jcu
	 CV9RRm2HywNB9LcJfnis7y53Pm4qH9Sqz0/mjjmRcsDrn/w6q5echxV8iSmJHg94DvVud
	 GW0WaGJySo8h57K4pAfC6DqCIx36lMP6qgIVeuhmDzQDXN2aM8WqnMTHcw1zKMglX+5k4
	 hbXz8N/c7YxMn5QrxuI52a3eSEgzR5igCx5NFEmUtpiq4adqwccQLTe/bFxjS72FLIs14
	 WUU5viuvtZy6/ShnW5crP+CBm8oSzeOJO+gNLeFrPFBJZc+cZyckdpZvtGfBD345ZKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=b9hDwvHf;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F1B606A321
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=b9hDwvHf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=TI9D6FldjzLGrLi/vfjjGQ+BOcV7VkOM73mJDOuRZHA=;
	t=1797423524; x=1798633124; b=b9hDwvHfRIRxDpjcR9r41le91Y4eImWFmSIvqyqyMgNrzj3
	MdZpCvAU8exwznFmep6WWMomeNELWBgRtOPIWV5+of/XRdzEwF0058XBhEH1LL3TIrGxJ1PqDO7NQ
	T8WwSru6xK3u+iHhzwpC3Nhy2dnvs5C/XnPwmHou4QrusKkPamdK+Vu8A2HJNZX8Vf72/0HJqGOJn
	amOGk+50RPw1Gamiz1+R6o+vT/Dhjau1YebiozA3S0Qs54+O6a+OZPtWaEwkfmq3vcwrwAmXpBKDi
	g31a0fgo6AJ6crw6j8TAW6ZVN4JVjIcUed0XJFWcPZLXJo69QQ+xcDBMTUrUgHtw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnxw-00000002gob-16Qt;
	Wed, 16 Dec 2026 13:18:41 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 02/30] wifi: mac80211: disable BHs when waking TXQs on PS wakeup
Date: Wed, 16 Dec 2026 13:13:24 +0100
Message-ID: <20261216131828.465578d6bff4.I4c129fc543ec43ade6d08ddfdda8bd1d90e7d123@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216121828.123460-32-johannes@sipsolutions.net>
References: <20261216121828.123460-32-johannes@sipsolutions.net>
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

From: Johannes Berg <johannes.berg@intel.com>

ieee80211_sta_ps_deliver_wakeup() can be called in process
context, e.g. for mesh when the peer link is changed via
nl80211, but drivers can dequeue frames from TXQs when
wake_tx_queue() is called, requiring soft IRQs disabled.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/sta_info.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index 99d777b4930a..2a98f4b809b8 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -2042,12 +2042,15 @@ void ieee80211_sta_ps_deliver_wakeup(struct sta_info *sta)
 	if (!ieee80211_hw_check(&local->hw, AP_LINK_PS))
 		drv_sta_notify(local, sdata, STA_NOTIFY_AWAKE, &sta->sta);
 
+	/* this can be called in process context, e.g. for mesh */
+	local_bh_disable();
 	for (i = 0; i < ARRAY_SIZE(sta->sta.txq); i++) {
 		if (!sta->sta.txq[i] || !txq_has_queue(sta->sta.txq[i]))
 			continue;
 
 		schedule_and_wake_txq(local, to_txq_info(sta->sta.txq[i]));
 	}
+	local_bh_enable();
 
 	skb_queue_head_init(&pending);
 
-- 
2.56.1

