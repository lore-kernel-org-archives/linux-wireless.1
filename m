Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821537;
	b=v/m4oWI0HEGvgZMhAhjD1c0SHzHohpv13L9BacrtfKFPmVYTzAXkM/mDSZskDU1OlCml
	 XL8ZRzjp16p8sB2B2YLeAT6MSs5Ew0mdDU547GmUXSN6DvL9VvsEYLkCfqJjHdH/SXMnP
	 4RadbvpxuLdVEGdp8QpuyY5MJOGuEGSDWirwjMJtZXmMXGRz136qKPoC9ua7HD+fQhE1a
	 CuX0bDx92Jd8gm8J4UyfgALgYxgs9BZATUvAKrkOil0tqQiZwLxeTqOVyFpQpzOtQZJi0
	 8fI1Fu1BGIbX/FYa7rygCySDn6y8DtNR0mMpXabxswN58FbHbPJAcIi8BS6oiwosxMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer;
	bh=rbQJLyZu0nOU62eNv1rkxuEbRQCdYbr9vF/204Gp3gE=;
	b=4R4Rs7+8Xl2gr7yz/ibhk4xcBPw6Fydlo4QFYL9YZLaDnFmz0UDe7SEDxPP+JslF3Eok
	 ShSXh+NaQwgtmekpjcD01FM1hB44+OC025ZC9C+FQicMh4yzmaGCBIVHx4sYvtBOHdzhY
	 XhV4LJL4sehQ3r7hZP75cuVH8R6zwCiwc8mcwNpxRDwEyqMwH0QF/6gp+uxco0LbX+uXF
	 iw8zJjBUJqRNAWNIkE5naqeukQxPUjAKkA+BOjXTfm80DXcC0WmocEJARUb8M3+rgD6wj
	 UsDu2DYrlY+7ddnQinrrnCRRv5oETIf+EOSMsXX8oOqpG8ONKhiKS8qBCT6I8MExvNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=q592CtYu;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E27606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 16:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=q592CtYu
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso84503655e9.1
        for <linux-wireless@vger.kernel.org>; Fri, 01 Jan 2027 08:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798821535; x=1799426335; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rbQJLyZu0nOU62eNv1rkxuEbRQCdYbr9vF/204Gp3gE=;
        b=q592CtYuCFXoZ7xp6qyPv8qEY200ieEOFgIxoyqKIAyVQ8pUXM6JkYEILwRVyyEGk4
         p0zGPuNT8uUm+H66/schjiPzyDh2/i7NXhevjbFkXeEEf2lYINdn/bJK8MuXQZagZBZR
         GbqVqZ/a+HGpTLpjjGGN5SP16rWvAkVkjSvKVMCPMPQIv0gfvVmC8QKm2mvbHSFILS3O
         ma6P62hmAbvZ3cItlKtxDvOWQggTXrLVpGNFB+MWHiUNm6LUWYP3w36Tml6zKj2HAFOQ
         +wDUIDT/0VJve06eOkpb9eSnmN3HMm5esnPEse6zbnLs2qqro0l7L1ryv8z0wmDy+ef5
         rkkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821535; x=1799426335;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rbQJLyZu0nOU62eNv1rkxuEbRQCdYbr9vF/204Gp3gE=;
        b=bCIl1xzlF1jOhWPK6i20BfNHoE4/oWnn1qswOrYCA+oyyGmA33WlsGpU4DZ9U/ICxC
         1Mmu5VtbacFchm0riFiTdVWx/AQ6lC6P7Yn6yfAi4YKS8HpnMwRY6a3Rz56JHWwFuMx+
         4xnUbubFYhXikh5ZyE03tGEQvb8TGHqoE8bggy5doY5yG2qlEa+UvgJhXNBcrDV11hdO
         ZVjSLjtdjiVeeIqRWwgm1/YX3Os63kaI/LGDtzRYjH31UKHC4lh0LEyAYQAeG4PpSvms
         niq+brlwOPxjUcpG+2mEn6XgbNkxxGgCzTLfAKghQgMbUZoACDuy60AZvSc42GVORnlW
         ezUg==
X-Gm-Message-State: AB4q+uFBMgFM/dth32NRrJcbWtdURdPCMBY2RuvOAGp3GZfRGKpS8607
	B48R4U7Sifatj6UHRlZ7yEgp0MaQuyrRA4KXONlxX9jOF+vnGaNlw9MC
X-Gm-Gg: AZFdTZfjMM57z3FrD3DpxIrW6ewRYmUSfhP5NmDfqQRW749eznu4K/MXSYjhLiCTBVg
	Cc3S2Nt6n04GzJuqifXZR2a0uwVuL4QJTJh5eh8MDJu9DhjPB3TYeXFqwin062zbbs337MXSXr8
	ZEMvsZJZPHVbl6eBuGgrTcp64SoRzCiidGGzhs2puRWw9M+ZacCNJi1tm82WBikUq8bF3hAC6YK
	j8wcrSFjK9jpZNhVGD21eG1/dM0iXCgPXDOQU0gAA71Mo9uiyGLa4Rgq2xv3BafBCGzdfRGnn+k
	msIc3mvx3zUVUXP6GQ38Qf1n16TgFhcIQx6f5z9Clf8TAX5tCdU1igk0nZTp/wA/STQCs62Rski
	gR6+XQ19rLOIxWzOD8w/mPeT4O8p2NeSex6iTrnTJfghkcPzsLOJkpeC8Ok9sfhv4mV9t8wlKq0
	3XkEZoqShHLvw9zE/Wvyj5SWBNOeeQ1LCkQ3+filpU9cknXUK4ynr90XwmvO6n1UznzfDLxQfFl
	iJYV2uiEOcyz7NLLS0sus+vZ/c2B9ZqSMvBNC36EJlLLHds7T95cp6KUVXCKeg3fToP0G850+E+
	ERIyCbJvHv4W+bC0k1deW9GL0EWNqJRqX/hYl3xahHuVkuYr78lIpZj6Lc6ysuBhEV4eOJ8s2OI
	LHweLFx+JrVuGXHmXqck=
X-Received: by 2002:a05:600c:37c7:b0:4bd:9fe0:fa2f with SMTP id 5b1f17b1804b1-4bdcf8dc9b0mr522721435e9.30.1798821534947;
        Fri, 01 Jan 2027 08:38:54 -0800 (PST)
Received: from smtpclient.apple ([2a02:810d:2c01:df00:c966:b22d:7604:6acf])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm81091615f8f.58.2027.01.01.08.38.54
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 01 Jan 2027 08:38:54 -0800 (PST)
From: =?utf-8?Q?R=C3=BCdiger_Nauert?= <ruediger.nauert@googlemail.com>
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH wireless] wifi: mac80211: free stations only after their TXQs
 are unreachable
Message-Id: <323EF4A8-CC1A-4536-8EB4-A50F2B5C7EA7@googlemail.com>
Date: Fri, 1 Jan 2027 17:38:43 +0100
Cc: linux-wireless@vger.kernel.org
To: johannes@sipsolutions.net
X-Mailer: Apple Mail (2.3901.200.71.1.16)

From: R=C3=BCdiger Nauert <ruediger.nauert@gmail.com>

ieee80211_next_txq() takes a TXQ off local->active_txqs and drops
active_txq_lock. After that, only RCU protects the TXQ and its station.

When a station is destroyed, its TXQs are purged and taken off
active_txqs only after the last grace period, and sta_info_free() then
frees them immediately. A TX path on another CPU can still be using the
TXQ, or can even put it back on active_txqs with ieee80211_return_txq().
(Mesh has a synchronize_net() after the purge, so there only the second
case is possible.)

Destroying AP stations from sta_destroy_work doesn't change this, since
that grace period also ends before the TXQs are purged.

KASAN report with unmodified mac80211 (mainline a79543c10b20):

  BUG: KASAN: slab-use-after-free in ieee80211_handle_wake_tx_queue
  Read of size 8 at addr ffff0000074480f0 by task churn/73
   ieee80211_handle_wake_tx_queue
   ieee80211_hwsim_wake_tx_queue
   ieee80211_queue_skb
   __ieee80211_xmit_fast
   __ieee80211_subif_start_xmit
  Freed by task 72:
   kfree
   sta_info_free
   __sta_info_destroy_part2
   sta_info_destroy_work

Set sta->dead before the TXQs are purged, and don't schedule TXQs of a
dead station. Since the purge takes active_txq_lock, a TXQ cannot get
back on the list after it. Then free the station and its TXQs from
call_rcu(), for users that got a TXQ before the purge. The existing
rcu_barrier() calls cover the new callback.

The problem was found by an AI-assisted code review and then reproduced
in QEMU with KASAN. The stress test was made to provoke the race: it =
uses
a modified mac80211_hwsim that emulates a small hardware queue, and most
runs used rcupdate.rcu_expedited=3D1 to get more station removals per
second. It has not been seen on real hardware. The patch, the tests and
this description were prepared with an AI assistant (Claude).

Without an added delay in the driver, the unpatched kernel ended with a
KASAN report in 24 of 32 runs with ieee80211_handle_wake_tx_queue(), and
in 42 of 43 runs with a loop that often returns TXQs with force=3Dtrue.
With this patch there was none in 21 such runs (1.3 million station
removals).

Fixes: 1866760096bf ("mac80211: Add TXQ scheduling API")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: R=C3=BCdiger Nauert <ruediger.nauert@gmail.com>
---
The same change applies to wireless-next with a small context difference
in __ieee80211_schedule_txq(). I can send that version if it is easier.

Test setup: modified mac80211_hwsim as described above, KASAN, arm64 =
QEMU
guest with 4 CPUs. A small nl80211 program adds and removes an AP =
station
in a loop while other threads transmit to it and to a second station.
This is a stress test, the numbers don't say how often it happens in
practice.

Results on wireless 82d24687e952, runs with a KASAN report / all runs.
Both kernels were tested for the same time. An unpatched run ends at its
first report, so there are more of them. The emulated queue holds 32
frames.

                                                  unpatched  patched
 no artificial delay:
  ieee80211_handle_wake_tx_queue(), rcu_expedited=3D1,
   emulated queue drained every 100 us              23 / 27    0 / 9
   the same, every 2 ms                              1 / 5     0 / 4
  TXQs returned with force=3Dtrue for 200 ms periods,
   like rtw89 while off-channel but called more
   often, rcu_expedited=3D1                           38 / 38    0 / 5
   the same without rcu_expedited                    4 / 5     0 / 3
 artificial random delay between ieee80211_next_txq() and the dequeue,
 only for stations already removed from the driver:
  up to 60 us, force=3Dtrue, rcu_expedited=3D1          14 / 14    0 / 3
  up to 300 us, rcu_expedited=3D1                     19 / 19    0 / 3
  up to 300 us without rcu_expedited                 1 / 3     0 / 2

ieee80211_handle_wake_tx_queue() without rcu_expedited was only run
earlier, on unpatched mainline a79543c10b20: no report in 4 runs
(48,000 removals).

The wireless-next version on ce5f3ec3f7a0, rcu_expedited=3D1:
  up to 300 us artificial delay                     13 / 13    0 / 3
  force=3Dtrue periods as above, no artificial delay  23 / 23    0 / 3
  ieee80211_handle_wake_tx_queue(), 100 us           2 / 5     0 / 4

A kernel with PROVE_LOCKING, DEBUG_ATOMIC_SLEEP, DEBUG_OBJECTS_RCU_HEAD
and kmemleak ran six tests of 20 to 60 seconds without any report: one
unpatched with the stock hwsim TX path for comparison, and five with =
this
patch. Two of the patched ones included removing the hwsim module
(mac80211 was built in). Built with gcc 12, no new warnings, also with
W=3D1 for net/mac80211.

Not tested: real hardware, mesh, MLO, encryption, AP_VLAN, kernel
selftests. Not built with clang, so the context analysis didn't run.

Not changed here, from reading the code only:
 - rate_control_free_sta() still frees the rate control data at once. A
   late TX path could still use it with software rate control, mainly
   with drivers that have no set_key op (e.g. b43legacy, brcmsmac), =
since
   those skip the synchronize_net() after WLAN_STA_AUTHORIZED is =
cleared.
   hwsim has set_key, so the test above doesn't cover this.
 - __cleanup_single_sta() returns before the purge if a PS flag is set
   and the interface is not AP, AP_VLAN or mesh. I have not checked
   whether that can happen.
 - the interface TXQs have no such flag, ieee80211_if_remove() purges
   them before its synchronize_rcu()
 - if a frame is fragmented in ieee80211_tx_dequeue() during the purge,
   its remaining fragments could be leaked

Related: "wifi: rtw89: protect TXQ scheduling with RCU" (accepted) and
"wifi: ath11k: wait for the data path before a station is freed" (posted
for ath-next, still open as of 2027-01-01) deal with the driver side of
similar races.

The modified hwsim and the test program are available to the maintainers
on request.

 net/mac80211/sta_info.c | 33 ++++++++++++++++++++++++---------
 net/mac80211/tx.c       |  5 +++++
 2 files changed, 29 insertions(+), 9 deletions(-)

diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index 99d777b493..3835f946cf 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -189,6 +189,9 @@ static void cleanup_single_sta(struct sta_info *sta)
 	struct ieee80211_sub_if_data *sdata =3D sta->sdata;
 	struct ieee80211_local *local =3D sdata->local;
=20
+	/* from here on, don't let the TX path schedule the TXQs again =
*/
+	WRITE_ONCE(sta->dead, true);
+
 	__cleanup_single_sta(sta);
 	sta_info_free(local, sta);
 }
@@ -458,6 +461,20 @@ static void sta_remove_link(struct sta_info *sta, =
unsigned int link_id,
 	ieee80211_sta_recalc_aggregates(&sta->sta);
 }
=20
+static void sta_info_free_rcu(struct rcu_head *head)
+{
+	struct sta_info *sta =3D container_of(head, struct sta_info, =
rcu_head);
+
+	kfree(to_txq_info(sta->sta.txq[0]));
+	kfree(rcu_dereference_raw(sta->sta.rates));
+#ifdef CONFIG_MAC80211_MESH
+	kfree(sta->mesh);
+#endif
+
+	sta_info_free_link(&sta->deflink);
+	kfree(sta);
+}
+
 /**
  * sta_info_free - free STA
  *
@@ -506,14 +523,12 @@ void sta_info_free(struct ieee80211_local *local, =
struct sta_info *sta)
=20
 	sta_dbg(sta->sdata, "Destroyed STA %pM\n", sta->sta.addr);
=20
-	kfree(to_txq_info(sta->sta.txq[0]));
-	kfree(rcu_dereference_raw(sta->sta.rates));
-#ifdef CONFIG_MAC80211_MESH
-	kfree(sta->mesh);
-#endif
-
-	sta_info_free_link(&sta->deflink);
-	kfree(sta);
+	/*
+	 * The TXQs might have been on local->active_txqs until they =
were
+	 * purged, so a concurrent user of ieee80211_next_txq() might =
still
+	 * have one.
+	 */
+	call_rcu(&sta->rcu_head, sta_info_free_rcu);
 }
=20
 static int sta_info_hash_add(struct ieee80211_local *local,
@@ -1703,7 +1718,7 @@ static void __sta_info_destroy_part2(struct =
sta_info *sta, bool recalc)
 	/* disable TIM bit - last chance to tell driver */
 	__sta_info_recalc_tim(sta, true);
=20
-	sta->dead =3D true;
+	WRITE_ONCE(sta->dead, true);
=20
 	cancel_work_sync(&sta->drv_deliver_wk);
=20
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index ed12ceb05b..3351551137 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4285,6 +4285,10 @@ void __ieee80211_schedule_txq(struct ieee80211_hw =
*hw,
=20
 	spin_lock_bh(&local->active_txq_lock[txq->ac]);
=20
+	/* the station's TXQs are (being) purged and will be freed */
+	if (txq->sta && READ_ONCE(sta_from_pub(txq->sta)->dead))
+		goto out;
+
 	has_queue =3D force ||
 		    (!test_bit(IEEE80211_TXQ_STOP, &txqi->flags) &&
 		     txq_has_queue(txq));
@@ -4309,6 +4313,7 @@ void __ieee80211_schedule_txq(struct ieee80211_hw =
*hw,
 			ieee80211_txq_set_active(txqi);
 	}
=20
+out:
 	spin_unlock_bh(&local->active_txq_lock[txq->ac]);
 }
 EXPORT_SYMBOL(__ieee80211_schedule_txq);

base-commit: 82d24687e952478cfa364386f16db49a3e55ade9
--=20
2.54.0 (Apple Git-157)

