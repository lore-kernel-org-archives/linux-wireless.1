Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422960;
	b=k5ZNXTKpbJ2mUuxZHDzXDh+plx9Dt6jBxz/jZldSFW/8pKypkr/wF4SeM5aMEDjkfVc9
	 tAZyDLWSgX/7Yo6bELWeFQTg7kK7Y1bILqmbM/HrfO+x58eMHN2TzPDcZI2v/G9ZAnoAI
	 6phHUuZGTXH6ff+1z/MbPNo+Zgca5ie5RhFyTCQTdSzIArw2dpBpKir8gRmOjw6PvPfZ1
	 w09cxtJ1+QxyXCuA0+m2ZAGdhGdWxUCRkEsXwDsQNj1R+ZDWQPwu5rSjzXEFd+YQ+o4Mb
	 nAOBmvtjx+JjmtOlg1xLOEPludwseCZz6a61N0QPsVAts5iOl1oJ8up0AbdhIUDEp1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422960;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TI9D6FldjzLGrLi/vfjjGQ+BOcV7VkOM73mJDOuRZHA=;
	b=Mb6BTuRf8QqAoYLTefUVKPMw6XS4dnSwcniXHCd8tMFPmLD2zUdD/8Zv6foLDW6nNnGB
	 OvWNJAN0QOQGd8KdrNAS/byK5m8NHN29YB+jZzJc2aBsrF2zufPNrDIii1gAn8rm6Z1aF
	 FH9yq43CHGIz7FjbJFSEOd7MB/zbLWDCwLlcWLv52bwXshHpbtaf5AvlFiMA5QpGSsLC5
	 MLLXoDbp+098NoYpN/EAktIVD+WYjfz0ZqPtzS6JU5qWVY8yqApird+LBvSKusZ0K/z2d
	 gtRzCHR3aVjE9myLIPwzOXyFSPB5KAhUcqNxTQjzX+GpJEH3c49PLBrkORU353d43hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=VXiCAupv;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352A3606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=VXiCAupv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=TI9D6FldjzLGrLi/vfjjGQ+BOcV7VkOM73mJDOuRZHA=;
	t=1797422960; x=1798632560; b=VXiCAupvtqWcDMnyLVQ5rYSWzQ4fX8bdM3o/sNFG9Fj5sBx
	BxTqKtvrqvP8gUpdnBdWWoOn2DBt14g1QgnNI9U68ZGibeFEZp8RNaCRdRTpj7kVY32z5V03RdKA6
	3ko3snVbUmZduZxca3hO+t2uClIcliqw/hhvU4FAL9oF/Qqw54O+t08oW4VWjESG0Ncq2/0iiRCJR
	NNud8WB0BaF2aEM0Bnvc2XsrWHGgIWXL/vEzz0OjQNyTEpuG+ld9tpEIcrLSgMjli+Tvsgn/Us5RJ
	f44z8+7g+VGkhuHN4loGIes+UVbouGQzdc3PpXUkCsHGrT8+NLGoi4s22QdxDjWQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnop-00000002aom-1bM3;
	Wed, 16 Dec 2026 13:09:15 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 02/30] wifi: mac80211: disable BHs when waking TXQs on PS wakeup
Date: Wed, 16 Dec 2026 13:07:03 +0100
Message-ID: <20261216130817.465578d6bff4.I4c129fc543ec43ade6d08ddfdda8bd1d90e7d123@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216120817.121243-32-johannes@sipsolutions.net>
References: <20261216120817.121243-32-johannes@sipsolutions.net>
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

