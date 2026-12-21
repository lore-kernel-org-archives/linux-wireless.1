Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858108;
	b=HsOYA+m5XbJ9BDR44Tg7AzS4m6MZkTRjWKwHx6KGaVWVRp3bDZ+0f4NZEmemGKqSOIzh
	 OwBM7Nik9rCYA1Y9E5mTNFOBUixPalwdgz5uMiA4fDlc7iiCmt4WZYcVWzo16MpNCQMJs
	 QAaRW309qyacsiS6jUuY9LTLhF6y20CjDJmHEe80Ontqc9mTrdbN3IJGh2+9VxcfBP1Rl
	 8ir9w/HZpFRHRsNrfQjqfDOaV45UfZYrDI2eZ+DsJS81h+yrxZkEQo7uHSdhqVNXgLQkl
	 HYD/0An9xo/KLD6RMl0lzR85pDYiY8LHEjQ4oN6wgw5iZ/HxbV2gb4AxbCpRgFMYyuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858108;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fdUD7jj7kzOT7vfyEoaWi9W0PkvdDvTIZYhWOVkw4v8=;
	b=t6K06fwUlkfgqcEQjP4weyTjUHev1YVHJKRTkucxEL4F3YKH9uTiVEei2IPWm31UwKU2
	 T8QZlbd/fHhZCrrbewXJQ58RUT/YYyw6s0tMUnaTTU91PKbBTLetNjYF72hNebvXOp7+2
	 2apF0pAJa3tvfhzUJKUM0IsumYAQe8FUbNFkVgLdPhGLpHLLB8gPSxi8q9bpTaDpUxP6U
	 Ax/4GLhZY+HZYcROMel8dwmc0tcaa1Jdc8gsBGj5v+7XnYWjkHdLlJsG9O8Ts4LufKTyu
	 MDS3gIPRjBjrRic9/2YUTYG3QHaCzXaNK9Un2R6tpfrXfXZjOagOhdQH8G3nVHSajOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=r23v7HV7;
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB2D606A334
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 13:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB2D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=r23v7HV7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797858096; bh=fdUD7jj7kzOT7vfyEoaWi9W0PkvdDvTIZYhWOVkw4v8=;
	h=From:To:Cc:Subject:Date;
	b=r23v7HV7afjAo9OIK+Zg3e+ovYOeEkxXwBYdF78Omw6+Ty6KXax4zlbHmZiHA7Dng
	 gJ3wXehZdhMv5r/KSUTUhGyuOKvcQqgtBqk+1ihGeYy2F6gGZagzu+CjqYwA/0b6Zb
	 Qlznmfe9sJ9+tPtVO/1M6vITajPhDfN852SGayvQ=
Received: from server36.. ([2001:da8:b000:6213:5e7c:5217:a5c:3fbf])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 63010E5; Mon, 21 Dec 2026 21:01:35 +0800
X-QQ-mid: xmsmtpt1797858095t96i6ojcj
Message-ID: <tencent_70A15D03177AFA973E0FDCEE4AACE55AC609@qq.com>
X-QQ-XMAILINFO: Nzo0GAoeEyp0V8vj3T1NrwCPE0LrM3JReGw3aKPPf7mf0z86DmmkHILHs2MXPK
	 mM8auIxNwNf+lzBeZmvxKckdQ2ZXze8yBZ06o7Iw5y8HJl4Tre0zXELuQyEoJJzSQFXnefwvCpQP
	 bJE8J5YS5zwqHhRWcOU214rLC5dD6MHvamn2wv7h3BQ73gW2Xt3VHsWmmhpkkfsd99ma9eB3j1Ve
	 GbsugxmZOA3udOL7cCawgc2IMbI1lAX+Yu6lYjqKA6+9x8gimHcmsbtZkwpqew3eAWqtx57NrV74
	 rpV/8eyaNNK98NbbiCvg2K3MLc1bTj8VzBcJZQnkKahPBxM4VQdOQ6zS+uFyZ/9JagGi3lO3m/tu
	 Pnh7O9t+XfV8lkBl0qEh2X7/r1InIDuwlmDJ65prrJwnhJuQuyE9IjbCd2+MHi0MpGwsi5ITLKcF
	 yKf80T1Weh9emMPQ+P/DgziqN1op2PNY7sAeSz2q+Xlp+ypeDBE/gQS3pcfgP/x8F/cJ6sm7AtzJ
	 yZx48bkIwmZj3tDsnO6hqNvaMFTcTLVV05MBHCwPkVc9oacPV/yP/c9ET3gzI7Br2qvhSVcbmYCF
	 abseaprcVnYmvALPmMeN/SmEDSd4HRgnijTnTjL1r36K5VsenWfFvg1rVPtP26e+nPCvCZyB1vdp
	 MJXEf9H89ab1fnRXyxggncc8DLXMdZ8/S+p7AR/3XvEEqZNfxs/vh7txtxpM+PkF/7/ZlLEM1iiM
	 NkzGoMcoe3t0RLxN50VZjgjZWkEhLMtk+8R1boRWqsC9TnfsasKfzPuFrGjKqobNybHPpS7bL75W
	 jJb7XP3WakkCatAndIpfD0BqeKD9oRGxvTwdC0D29DNucD0UOKAc/dAWEIRFTpVjWyfBzYxa8nXF
	 dj4PTC3rwhCu85dzFlhRHi84vYknHIB3fvtTxrN/fnpNVsWQBUmZyhcHeE33dSTX9UWaDjwGhUZb
	 +z3TIsQx1zSVj8v57DO/3vQrnSVc9d2GxNei7t2vmgNDyvp7Z4NJsUPqyRpaK51ziAU0eU48CP5E
	 Xx2hju6Qf7yRJ5Kn+W7jJI2lzuzM362wK+HkeWc49KTHt6WjYTWseu4f/NU8PqfuY5ZCRRFu2f0Q
	 RxYoY9KI/h6jfpacyOxprmAhxa7w==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Syh-Xiong <1850029304@qq.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] wifi: mac80211: fix TOCTOU use-after-free in hwmp_preq_frame_process()
Date: Mon, 21 Dec 2026 21:01:32 +0800
X-OQ-MSGID: <20261221130132.444763-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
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

hwmp_preq_frame_process() looks up a mesh_path via mesh_path_lookup()
inside an RCU read-side critical section, stores the returned pointer in
the function-scope variable mpath, and then calls rcu_read_unlock().
The pointer is nevertheless used later in the forwarding path to read
mpath->is_root and mpath->rann_snd_addr, outside of any RCU protection.

mesh_path objects are freed with kfree_rcu() by mesh_path_del(), path
expiry, and interface flush paths. If such a deletion runs after the
lookup and an RCU grace period elapses before the forwarding path
dereferences mpath, the memory may already have been freed. Even if it
has not been reclaimed, the fields may have been modified concurrently,
so the forwarding decision is made on stale state.

Fix this TOCTOU bug by snapshotting mpath->is_root and
mpath->rann_snd_addr into local variables while still holding the RCU
read lock in both lookup branches, and use the saved values when
computing the destination address da. This keeps all dereferences of
mpath inside the RCU read-side critical section and preserves the
existing behavior.

Fixes: 3d045a54488b ("mac80211: Fix the generation of PREQs in proactive RANN mechanism of HWMP")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 net/mac80211/mesh_hwmp.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/mesh_hwmp.c b/net/mac80211/mesh_hwmp.c
index 2172161ea8b1..29d10b64a4cd 100644
--- a/net/mac80211/mesh_hwmp.c
+++ b/net/mac80211/mesh_hwmp.c
@@ -555,11 +555,13 @@ static void hwmp_preq_frame_process(struct ieee80211_sub_if_data *sdata,
 	struct mesh_path *mpath = NULL;
 	const u8 *target_addr, *orig_addr;
 	const u8 *da;
+	u8 rann_snd_addr[ETH_ALEN];
 	u8 target_flags, ttl, flags;
 	u32 orig_sn, target_sn, lifetime, target_metric = 0;
 	bool reply = false;
 	bool forward = true;
 	bool root_is_gate;
+	bool mpath_is_root = false;
 
 	/* Update target SN, if present */
 	target_addr = target[0].addr;
@@ -603,6 +605,10 @@ static void hwmp_preq_frame_process(struct ieee80211_sub_if_data *sdata,
 			}
 			if (root_is_gate)
 				mesh_path_add_gate(mpath);
+			if (mpath->is_root) {
+				mpath_is_root = true;
+				memcpy(rann_snd_addr, mpath->rann_snd_addr, ETH_ALEN);
+			}
 		}
 		rcu_read_unlock();
 	} else if (ifmsh->mshcfg.dot11MeshForwarding) {
@@ -621,6 +627,10 @@ static void hwmp_preq_frame_process(struct ieee80211_sub_if_data *sdata,
 				/* Case E2 of sec 13.10.9.3 IEEE 802.11-2012*/
 				target_flags |= IEEE80211_PREQ_TO_FLAG;
 			}
+			if (mpath->is_root) {
+				mpath_is_root = true;
+				memcpy(rann_snd_addr, mpath->rann_snd_addr, ETH_ALEN);
+			}
 		}
 		rcu_read_unlock();
 	} else {
@@ -656,8 +666,7 @@ static void hwmp_preq_frame_process(struct ieee80211_sub_if_data *sdata,
 		--ttl;
 		preq_id = le32_to_cpu(preq_elem_top->preq_id);
 		hopcount = preq_elem_top->hopcount + 1;
-		da = (mpath && mpath->is_root) ?
-			mpath->rann_snd_addr : broadcast_addr;
+		da = mpath_is_root ? rann_snd_addr : broadcast_addr;
 
 		if (flags & IEEE80211_PREQ_PROACTIVE_PREP_FLAG) {
 			target_addr = target[0].addr;
-- 
2.34.1

