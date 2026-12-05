Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479882;
	b=V38KXZh/UXpcup0f5uD2s4JvGjJeNMwhZTxkPkbMl9cMfz6NUpm7zWiJ/JWqOLxaZYos
	 H9pSsi/KUIMHtzSshSTrFsV93jD1x13Dn8muTslXw/uCbaMdqMmnRIVYC/7ndRHv4gE9s
	 Ay1C2qOeCC9euGCxX5MuIln4IJxuDnKgqglc1Zzi+c66FIhlSwBwykPjzqoCafDJZPUTh
	 lTg8ivuNSeUYL+uoFpO4/sGBLJCMKFKjupG+CquHqlQtX4jmVO3/A8N/vp5CFywlXw4rj
	 wVz8baVjnEXcxRaTBz5g36qcL2kfl2cMQyxwnb8OP3/IapzEYyTeXTwy8ZJh7k7UgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MyvOloj+TnE0tOaWZMlHE2ilAWic6aTuI1PFRRVJmGg=;
	b=vhpL7TBQShvGym4Z3+5+H/X6v4Gq8vzhLzwi8jX3YDV4wYxVysWnmn6BGes0UUZqbRi5
	 P1dwMEBKp9x/enTj1SB4RVSqRBDByrF8sQC5NWIxl1/WcUWeeac/Y7GpBTa7FNVO5b9eA
	 xTSosRlvuallwa1ZLDMF+TmUMnly9DPOej5/CAAtmjX1o38t8yHixxg1Ge0DwcJ634/oe
	 RMffZBII/e2282BNmfT7D++XoM464w2rVqDL8HYa8ldYug4jw2BDrcV5sJXPgdqx2plF3
	 5u4NZKDd3zkFf5e60IIHIJlj0eA7Zs1aVdri7g1LKwnrXkGExB7J0zUP/sE/Kygs59g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ud12vOx0;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A8D606A32F
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 14:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A8D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ud12vOx0
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso528966c88.1
        for <linux-wireless@vger.kernel.org>; Sat, 05 Dec 2026 06:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796479881; x=1797084681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MyvOloj+TnE0tOaWZMlHE2ilAWic6aTuI1PFRRVJmGg=;
        b=Ud12vOx0AEydsX+ThZ//CdxyWyl+LMSXwT7tD35gl/bthIo7WMtHTvGqVXpqVNYUyT
         lcaodkIIYJWA/ppRxUFV15K6Bqi5FUOCt89zTnMYxRWVWqnxoI03s1vqofEXD8invptA
         qx7CBzwZE7l81xKlNr8Ngr5MtM6OQoJlxLf6ljMiTw5CxFTs6THP50FBpFzHhmFgllZi
         Y7ffM5M1vh6U8hilSNWK4UOaWBPlvbjVpXmsoM9+No9T9l9tV41bnAxx5O8YfIVmf1tt
         7A3wr04hzpbdrQ6kziPd6I9ZB5nmyC3lSH+ar0spnSlZNGUhhB4MbcT1EYGcbCDybRLy
         XxwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479881; x=1797084681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MyvOloj+TnE0tOaWZMlHE2ilAWic6aTuI1PFRRVJmGg=;
        b=dwTRN4u541zcmDkibb2LkXdQ5i/bI3b31QAhDRxkotCKNuTgsC59/ceCCiC/uzOIjq
         zbI0mxqIprzO+ldVKAJUGhlla3ipFJeTWnYeyujTFHEv42owpAgMJUgPGqjkzeUUiOoa
         6WL5k9l+I8FOjBuJJmTAV5mQGCCSUliy1yPpQAoG3Ws/QznohXqwqi36fniNR/bJC5SN
         rqHVBtlwOk0yD9iLxLAntYRQSJ614jOL/ybb2BD5kgXlj93Y8E8zJguWE1H2CUbyZAFv
         ISokL0tnLvC/ZVzmAfgOp2ElwHtdaYra4n9+VnDLcgbtiZOD4RpoYqF+QaKSJXn7AzgE
         04hA==
X-Gm-Message-State: AB4q+uHovGKOihUVRlnSubL6/dNGtX9GBOCmnUbWRFCaS83J5aqhbmVf
	C2Z3PBdGbJNSprTnJWeS20Kc0FGig8FiO4dWWcYth0SikAkkFbS6Ubw5
X-Gm-Gg: AZFdTZc4hxqQKiHxDxHwGHEAIS6bpAELqYH9/qr4JtoUH9fsbfnIRL1uviZkq+66QCZ
	QyQrm03J75HGId+Azec6LXr2BQFcgGxRKFpZ0yAt3GahtHCQ+TRLvSz2LMov9Q6wTlYcrcLpT2I
	BSI21nkM57RcjmwlRNbMXg0sgtJ5w7ZpkbRgCq9zPqIU/V03lcZWVgSfoS+amLzTgvyWRqlEkYY
	c11lmKaJQ0BJSf2OCktizhPA7G/e3GgD1re88dFL2T2u2iV03q4o3cqbp+G3Vjvn25eZvQKW4j6
	WipGyrNllJot5I0oSYGJU/LMnDdz6fcSZVm5GgYotKdtDB5Adb6yrm65GXW9pvbzziqgyycutWb
	u2QQrM5wRDzrGL6QAimH3IUjwvsMo9WXYQRauXAXzqnzLZAeandtM+CzEYn60puegA96WySm2EP
	hbAfN0f5yg5u889Z8GdF3sd6WSDLmiO8TmQ8xkRMpxHxSNV+s0yLxybIacrIdFU5rJoS9LtptJO
	FwvRuplvPxy/CMM6hSnB/07DdNP5IGVhsKgVJc3/Fr6SEQMwr84DmXL2oQnpj5qo9yynBiejg4F
	nFHbVbc1D8LxauBCjBUqDGclgqMxEpFAMVfPbqPNtMDAJ0aOtAuTQ6ES
X-Received: by 2002:a05:693c:8310:b0:384:b001:4350 with SMTP id 5a478bee46e88-387521cd479mr5354089eec.24.1796479880819;
        Sat, 05 Dec 2026 06:11:20 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm27624419eec.7.2026.12.05.06.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:11:20 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Duoming Zhou <duoming@zju.edu.cn>,
	Pontus Fuchs <pontus.fuchs@gmail.com>
Subject: [PATCH ath-next] wifi: ar5523: cancel the TX watchdog work outside ar->mutex
Date: Sat,  5 Dec 2026 14:11:11 +0000
Message-ID: <20261205141111.3778160-1-zhangjiayi1014@gmail.com>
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

ar5523_stop() takes ar->mutex and calls cancel_work_sync(&ar->tx_wd_work)
with the mutex held. ar5523_tx_wd_work() starts with
mutex_lock(&ar->mutex). If the watchdog work has started and waits for
the mutex when ar5523_stop() reaches cancel_work_sync(), ar5523_stop()
waits for the work and the work waits for the mutex. The interface does
not go down, and since ar5523_stop() runs under the RTNL and the wiphy
mutex, network configuration on the system hangs with it.

tx_wd_timer is re-armed on every submitted frame and every
WDCMSG_SEND_COMPLETE, and queues the watchdog work when
AR5523_TX_WD_TIMEOUT (2 s) passes without a completion. ar5523_stop()
holds the mutex across three synchronous commands that each wait up to
2 s for the dongle, so the timer can expire inside that window when
frames are still outstanding at stop time.

lockdep reports the dependency:

  WARNING: possible circular locking dependency detected
  ...
  -> #1 (&ar->mutex){+.+.}-{4:4}:
         mutex_lock_nested+0x44/0x100 kernel/locking/rtmutex_api.c:580
         ar5523_tx_wd_work+0x39/0x260 drivers/net/wireless/ath/ar5523/ar5523.c:919
         process_one_work+0xae3/0x1e30 kernel/workqueue.c:3497
         worker_thread+0x6da/0xf30 kernel/workqueue.c:3661
         ...
  -> #0 ((work_completion)(&ar->tx_wd_work)){+.+.}-{0:0}:
         ...
         __flush_work+0x556/0xf00 kernel/workqueue.c:4602
         cancel_work_sync+0xcd/0xf0 kernel/workqueue.c:4795
         ar5523_stop+0xb4/0x150 drivers/net/wireless/ath/ar5523/ar5523.c:1080
         drv_stop+0x193/0x470 net/mac80211/driver-ops.c:45
         ieee80211_do_stop+0x1919/0x29e0 net/mac80211/iface.c:777
         ieee80211_stop+0x165/0x2f0 net/mac80211/iface.c:871
         __dev_close_many+0x29b/0x700 net/core/dev.c:1838
         ...

Release ar->mutex before the works are cancelled, as ar5523_stop()
already does for stat_work, whose callback takes the mutex as well.
Nothing after timer_delete_sync() needs the mutex:
ar5523_rx_refill_work() and the RX URB completion handler do not take
it, and ar5523_free_rx_bufs() calls ar5523_cancel_rx_bufs() without it
on disconnect. AR5523_HW_UP is cleared under the mutex before the
unlock, so the RX completion handler does not queue rx_refill_work
again and WDCMSG_SEND_COMPLETE no longer re-arms tx_wd_timer.

A watchdog work that already waits for the mutex now gets it after
WDCMSG_TARGET_STOP. Make ar5523_tx_wd_work() return without resetting
the dongle when AR5523_HW_UP is clear.

Fixes: b7d572e1871d ("ar5523: Add new driver")
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Duoming Zhou sent a fix for the same deadlock in 2022 that dropped the
mutex for the cancels and took it again; Kalle Valo called that a hack
and asked for testing with a real device:
https://lore.kernel.org/all/20220522133055.96405-1-duoming@zju.edu.cn/
This patch ends the critical section before the cancels instead, like
the existing cancel of stat_work, and does not take the mutex again.

Found by a scan for cancel_work_sync() called while holding a lock that
the work callback takes.

I have no AR5523 hardware. Tested in QEMU (2 CPUs, mainline 007722b8211f,
syzbot's upstream config: PREEMPT_RT, lockdep, KASAN) with a test program
that emulates the dongle with raw-gadget on dummy_hcd. It differs from a
real dongle in two ways: it answers every command with
WDCMSG_SEND_COMPLETE, which the driver counts as a completed data frame,
so tx_nr_pending goes below zero, tx_wd_timer is never deleted and the
watchdog work runs every 2 s while the interface is up; and it waits
1.5 s after each LED-off command before it reads the next one, so
ar5523_stop() holds ar->mutex for about 3 s while the watchdog work is
queued or running. On real hardware this needs frames still outstanding
at stop time with the last completion less than 2 s before the cancel.

Without the patch, 4 of 4 instances reported the lockdep splat above (a
fifth gave no result). The cycle does not depend on PREEMPT_RT: the same
test on a non-RT 7.4-rc3 kernel gave the splat too, the interface-down
call stayed blocked for more than 40 s and a hung task report followed.
With the patch, 4 instances ran the test in a loop for 10 minutes each
without a lockdep, KASAN or hung task report (a fifth did not boot). In
runs that keep the console log, each round on each instance also brought
the interface up again after a down that raced the watchdog, saw the
watchdog work run again, and unplugged the dongle while the interface was
up; no report. Without the AR5523_HW_UP check, the watchdog work that had
waited for the mutex reset the dongle right after ar5523_stop() in 5 of 5
instances; with it, no reset was logged during ar5523_stop() in 6 of 6
downs.

Build tested with GCC 8.5.0 and W=1 (drivers/net/wireless/ath/ar5523/
ar5523.o): no warnings.

AI tools assisted with the analysis, the code and the changelog.

 drivers/net/wireless/ath/ar5523/ar5523.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ar5523/ar5523.c b/drivers/net/wireless/ath/ar5523/ar5523.c
index 66ac396..62fd39c 100644
--- a/drivers/net/wireless/ath/ar5523/ar5523.c
+++ b/drivers/net/wireless/ath/ar5523/ar5523.c
@@ -917,12 +917,17 @@ static void ar5523_tx_wd_work(struct work_struct *work)
 	 */
 
 	mutex_lock(&ar->mutex);
+	/* ar5523_stop() may have stopped the dongle while we waited */
+	if (!test_bit(AR5523_HW_UP, &ar->flags))
+		goto out;
+
 	ar5523_err(ar, "TX queue stuck (tot %d pend %d)\n",
 		   atomic_read(&ar->tx_nr_total),
 		   atomic_read(&ar->tx_nr_pending));
 
 	ar5523_err(ar, "Will restart dongle.\n");
 	ar5523_cmd_write(ar, WDCMSG_TARGET_RESET, NULL, 0, 0);
+out:
 	mutex_unlock(&ar->mutex);
 }
 
@@ -1077,10 +1082,10 @@ static void ar5523_stop(struct ieee80211_hw *hw, bool suspend)
 	ar5523_cmd_write(ar, WDCMSG_TARGET_STOP, NULL, 0, 0);
 
 	timer_delete_sync(&ar->tx_wd_timer);
+	mutex_unlock(&ar->mutex);
 	cancel_work_sync(&ar->tx_wd_work);
 	cancel_work_sync(&ar->rx_refill_work);
 	ar5523_cancel_rx_bufs(ar);
-	mutex_unlock(&ar->mutex);
 }
 
 static int ar5523_set_rts_threshold(struct ieee80211_hw *hw, int radio_idx,
-- 
2.53.0

