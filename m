Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105735;
	b=AfPvokMQT4Itm0b5mLgbiAeQLeCw49Gi1MyAWgU8cgqnUt8fGubqjRgk2VqslF7o2zGk
	 QVbBdAYF8gk/Agm/autHDNlPFoG+11oz/T4+QytOsgeA+lRZhfMHa4HgnY9RmtOv0UeFb
	 LJileXXC3UKGy4e1bqd983Qb0RyZlMWwS0dhVE9vi8qKLnyqv6lbSpdw2lYSmTcyqwnDc
	 3MntlnmPAujlL93DcaSDB67b6axYRzXwglpj05RQM/efv6DiFBAp0ltoykeHk442xtoZg
	 7Jg+UNHOb8lbJoR9/8e3zPW3lGsXivGL6uu53NDtXjY6GqksfMSQBhEu31NJBSaSeVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105735;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xNnZE44dLJFckFOS6bxjkvD3AM4UZoNJl/GWhNMV+90=;
	b=Yb2Ekx5SefjDIBt5PQrvnaqr7bCghXEprdjs+YPpVHmIdDutxAXmfYaK9OOhDm7A9hnQ
	 t9PSjnVdrYO84euJMMuieedWU1ZsAgLdSrNAunr7WXSXHZbqpbxbs7TOoRBbZAh+FXQg8
	 sbFJtEQH8wzbl/qgvBVXlVZk7JUe7ZUqpaSmq99SFBp8z2OkJZjnaG7jYXyoK8FfOBkMD
	 XBcTxyGBbiiyKhsGxXbIKJEpdCy8aRWT6rzf/RCzdIzXImzCAqVCQfqoMn86rcifgIXdf
	 RRRiXER5pwO2J9N7QkRxvPhEEDAwk1F+lr7X+SvoN5Xwaogpn7+pCMgAnm94j2ygSjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D842606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 09:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D842606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 38d16d02ff7f11f19a56ed5b684f684d-20261224
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ca596171-89ff-4efc-be4e-88d36efa6b48,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:1fb40adfe9993034e8603fcf2c6b6bc8,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|850|865|898,TC:nil,Content:0|15|50|99
	,EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,O
	SA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 38d16d02ff7f11f19a56ed5b684f684d-20261224
X-User: zhangyunfei1@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zhangyunfei1@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1097268840; Thu, 24 Dec 2026 17:48:50 +0800
From: Zhang Yunfei <zhangyunfei1@kylinos.cn>
To: 1850029304@qq.com
Cc: jjohnson@kernel.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH] wifi: ath12k: fix TOCTOU use-after-free in ath12k_mac_op_vif_cfg_changed()
Date: Thu, 24 Dec 2026 17:48:46 +0800
Message-Id: <20261224094846.441293-1-zhangyunfei1@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <tencent_B6FFF9D3DF2DA16459CE779CD47563C1A805@qq.com>
References: <tencent_B6FFF9D3DF2DA16459CE779CD47563C1A805@qq.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Syh-Xiong,

I could not find a window where the second dereference can go wrong.
Once a sta has been published, every free path I could enumerate ends
in __sta_info_destroy_part2() -> sta_info_free() -> kfree() while
holding the wiphy mutex: the direct __sta_info_destroy(), the deferred
sta_info_destroy_work() queued via cfg80211's wiphy_rcu_work_queue(),
and the flush variants (direct sta_info_free() is limited to
never-inserted allocations, and the insert-failure path passes
synchronize_net() before cleanup).  Lockless RCU readers (RX, TX, NAPI)
are covered by the same protocol - the sta is unhashed and a grace
period passes before the kfree - so they do not rely on the mutex.

Your callback is not a lockless reader: it holds the wiphy mutex for
its whole lifetime, including the sleeping ath12k_dp_arch_peer_assoc()
and ath12k_bss_assoc() calls, and I could not find a wiphy_unlock() or
mutex_unlock() anywhere in that chain (the handful of wiphy_unlock()
sites in ath12k are work/PM/debugfs contexts that take and drop the
mutex themselves).  Both sides use the same mutex, since each
ieee80211_hw has its own wiphy.

The same serialization covers the ABA side: every write to
ahsta->assoc_link_id I could find is inside ath12k_mac_op_sta_state()
under that mutex, so the two reads cannot straddle a change.  I also
checked the driver-side async retention the mac80211 contract leaves to
the driver - dp_peer->sta (readers hold peer_lock or RCU, and its
cleanup runs synchronize_rcu() before kfree), arsta->update_wk (a
wiphy_work cancelled in ath12k_mac_station_remove()), and the key cache
(entries dropped on the matching DEL_KEY or a cache flush) - none of it
outlives the callback-driven teardown.

All of this is static code-path review; lockdep_assert_wiphy() only
fires under CONFIG_LOCKDEP.  If you see a free path or unlock I missed,
please point me at it - that would change the conclusion.  Otherwise
the snapshot and the added NULL checks look fine as defensive
hardening, but the commit message claims a use-after-free ("a station
or link removal concurrent with the sleeping WMI operations can free it
before the second dereference") that this locking appears to exclude,
and the commit message itself marks the finding as static-only and
unbuilt ("Triggered: no").  It may be worth rewording the description
and reconsidering whether Fixes: still applies.
