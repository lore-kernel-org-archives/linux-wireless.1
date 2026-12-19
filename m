Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660000;
	b=scirE2IfU6pH40qjzDOR0+Ql8H9Qr0NFrUwJTbBCML82vvDnAuM9pajM1r0K6ner8k5l
	 2Q/HJcJVYC52wPRj55kkjOPEkYw8fUth4D6CClMowq4zY/FofjAbOOUCUh2wqt5UFBA4g
	 Tz/J6M7cJ5TZQB/ugCOoHduOCZUqKDgFDZMeGe8G5ZAITigC9Y7Y/+a+CO3KOl2Efp00Y
	 t/VgrDsfd0zZukqky7f8lqU1slnLFqbTC/WDqIfWaryo54ZyQ6Q5PEloIR0L2UD7eCSX/
	 XOtqxw/d6uOKAQqjPs4uwGgkz8xajFK7gv+zoWIVncrV/DZ7fbmM6W1jmVUED6DqPdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8tTDb1j2bhvZeZbE6xTtr9sHg0QX4r/A6qQdQUk55t4=;
	b=ONRlGq4GV9ViJmj7gfrH9RJ/+HJ9m3N6fD6e6oVNwdZN5Es4wxCmiDS+O2eL2eqoKgZO
	 +TU/+Cd1qxFd/7vE7mfPpU7bK4Xa1IQudJlOgAxux4lJIahuO1nENInONzlJIi27JyC2o
	 PiLorVVk91qFiWErTepXkIH1vKhC8QiXuR0ekHA8SXokYAiDiuLgdNFXRGOq18VMiND4R
	 5jGZLAFcTnRf7RRHVo03XTkGmg5FNfMBWcLqyGXW47Y62B1czbWtc1zrKM1Jgi4odAu9M
	 RacimsEUp1P1dSUijcUDxza6Dz8cB4J5v50Z573UVIS1Uh2JdT6tg9r1NJhvHuYBEEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X3OR5NsK;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62762606A32D
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 05:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62762606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X3OR5NsK
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c530a7692bcso382181766b.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 21:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797659998; x=1798264798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8tTDb1j2bhvZeZbE6xTtr9sHg0QX4r/A6qQdQUk55t4=;
        b=X3OR5NsKPFRvu7spoPoSvyj5QIxffIljN9ostvHtrvgNx0sLME8l2zZSnCkgTi6i1y
         dEF0U+HzXgkh6FCACvyXtwBXXbHKdVAi18UOExksQatcxFdoTmhnZpGNEpUrwaHTC6it
         to5alr9nSGBdE9W0mayHzUI7H1UeeIQ4jB+t1oem9zOvs/3soPtZkizLN5ei9QpeN1bb
         PbYQBhblcWte2EB7xKINU4BgMrrzh4wzUaeY5WUhCVtVvB8bgIYxuZYbi8J4X+FPYrdM
         rmejyZMLT+/kmHx2T7vopvEWixYHlYW4fDhvxeXGSBE4YNylV0as5B1SH292R5WZnxnD
         e78w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797659998; x=1798264798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tTDb1j2bhvZeZbE6xTtr9sHg0QX4r/A6qQdQUk55t4=;
        b=NCejLX7LnqXSpA/1G4kdWDIkwsJlD9kcvtRuzSbo3p1zZS41Z3Vie7jsxpstg5RUCl
         VnQwQDJ1NXZ5vZP3cuBgxjobHzwravBzRbMk0fq4CPrkCzueq28TWEYPI1yojIG9Ip9f
         Z1owscUgTLYGZxP5I7SHv8/tbdnDKd/j5EMTtI1KOhJyLQ+2UOX+WL7b2tobrYvpbqFP
         wSHEHCa9h0ylamABzpmGp/GHEJnk+JmIM8F9rW2mW8nAwa1UrQaFMzbNU3/6swYQCWL4
         fd9/VTP78X5r4/drMD12zcdgfo6wvNn5IsJlbWfLTmAD3t2H2cCiJhS2RZgMCxhJnQ8i
         kdsw==
X-Forwarded-Encrypted: i=1; AL+hErGNIBaXWLvpR1G/WP8TL62UxTjTWdMG1JD5GoDliLMlySpam0xS4YKs8O2OWsUCNiDJtqVOcCqpOtUsCmz3mw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7s5Vle/GXDOxju/mAxtLTt8PW3hSgL5Vm1CGpcCFzQ72LGu+6
	zxcgJ0ppMth5rY3RVldwmJpiQLSeDMy7nOKrLGRsgi9+97cvGuG+zWWZD73OlJpq2g==
X-Gm-Gg: AZFdTZcSg9POo0g1hC8Hdjmo16+7u67nfYe2Eo1FWIDab/yx8/4q8UHnt/GqGXwsj+5
	ifWL62b8IU+m8Ie/rvY6WGQw58xb2fJKxBksYMTjbZ8ElGPlJFxKD6gCn5nc03dxtTdVh0i+nKf
	LTI0Lx2T5LFNgaKP9sPBkTWT2+eYbiL2NBfZtW13iyh2oVAzXsXiie/Ljfn+TKShtVkfOt42d3O
	goVj0g9kaCWjApxE7sfyRDU0DWO+/n1J1VdrCTU9UygGMcEJyUrgDLUHVta1yZZUfb1tdv74Qt5
	lP7Za0VMbDBImSTqsGsLBh+qCawNJYKHiU89mr7k8DmxIHXeU5KBqXFEpdaEzzLnvUpBXEBI0cG
	GrmQrL1pBOxzZlXj5rQAZTLK4K/ElnEQ1z6AMMqHr5VskApRNLpaXbB09kEXgJtKq9zVel1HxIs
	Zy+qAm2WYfrq2C7qa9RHgOYoWTsMYpNnXBRqoWsjPKm+4I+htPUveMScCEST/LrXqjrbjxMNeFR
	DZMGmwTHU2zZSXtgS382zT2UgacnhtF0V/HGYtlX6hJ/Z+iKW5LZ3bWuves7B23Igvo9kdCLFaE
	lklvaJkhho26gqpXuyt9KhqphztTEM1d+W3tj1ANqOJquSH0jHgmxQ5Bu93bBWRkAPaeOmPK+UN
	E7LqvZtirYR6GEiit4BqFpoRos4Lo2ZLCG8+R5CCeX4t2AF4mW9ehdYP/526Ar40glkTfNKzAAn
	mNcLzgkXfprhFCz8W4hMFge0Ml3LkwtrWG2d5Ud533onV9+Xpn/inp7hrdVihgI6aFXlPDDjmUl
	gShsriO+cpzzNn5EdYmzeZJtuBmT2KxFdCu0Y4SOegn3sxmkxCZhmfJXLGIQ8SVLLTAQj7ldyXj
	wIMM+7ToxoLgtE3BW5XeET3k8Nm4tSoEs9sOiJV0zq9xURWIXHp5NWU=
X-Received: by 2002:a17:907:6093:b0:c56:c2ac:cd0e with SMTP id a640c23a62f3a-c599c655619mr29066266b.17.1797659997648;
        Fri, 18 Dec 2026 21:59:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.21.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:59:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 00/15] wifi: ath11k/ath12k: reset and teardown fixes
Date: Sat, 19 Dec 2026 06:59:41 +0100
Message-ID: <20261219055956.3803827-1-julius@bairaktaris.de>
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

Reset and teardown fixes for ath11k, mostly for PCI devices and
WCN6750, and the matching fixes for ath12k, found by an LLM review of
the code. They were written with the firmware crash recovery fixes [1]
and are sent apart because of that series' size.

I used Claude (Anthropic) to help write these patches.

1/15: the IRQs requested before a failure in the PCI IRQ setup stay
attached after the probe has failed. 2/15: WCN6750 leaves its wake CE
interrupt enabled across a firmware recovery, which then enables it a
second time. 3/15, 4/15: the RX replenish timer survives the CE cleanup
in the PCI stop and in a firmware recovery, and the restart work
survives the PCI removal and shutdown.

5/15, 12/15: a reset ends by decrementing reset_count before it clears
is_reset, so a reset that starts in between runs with is_reset cleared.

6/15: ath11k_core_reset() waits for every radio to reach
ath11k_mac_op_start() before it power cycles the device, but each
mac80211 restart holds the RTNL there, so with two radios the first one
gives up after 10 s and reconfigures a firmware that was not reset yet.

7/15: a reset ends only once every radio has reported from
reconfig_complete(), so a reset with a radio that is down, or whose
mac80211 restart does not complete, never ends; is_reset stays set and
every later reset waits and counts as failed. The reset now counts the
radios it restarts, and every end of a reset is under base_lock.

8/15: ath11k fails station state changes down the list when the
firmware does not answer, and mac80211 warns on each; two early returns
leak the host's state for the station. 9/15: mac80211 frees a station
as soon as drv_sta_state() for NONE -> NOTEXIST returns, after its
grace period, and ath11k deletes the peer that holds the station
pointer inside that call, so an RX or TX completion that read the
pointer just before can pass a freed station to mac80211. 9/15 clears
the pointer in ->sta_pre_rcu_remove(), as ath10k does.

10/15: when the firmware crashes again while mac80211 restarts a radio
for an earlier crash that the QMI SERVER_EXIT handler recovers (AHB
devices such as IPQ8074), ath11k does not tell mac80211, which goes on
against the dead firmware and warns; a radio still in
ATH11K_STATE_RESTARTED when the firmware is back is marked wedged and
never restarted. 10/15 requests another restart at once and keeps the
superseded one away from the firmware. That mac80211 then ends the
running restart without warnings or shutting the interfaces down is
the mac80211 patch "wifi: mac80211: let a restart supersede a running
reconfig" [2].

11/15: on PCI devices, a crash while mac80211 restarts a radio for a
reset waits for that reset, whose restart goes on against the crashed
firmware, reports the radio recovered and ends the reset; the new reset
then skips itself and the firmware stays crashed. With 11/15, a crash
reported after the firmware of the previous reset is back ends that
reset as failed and runs, and a restart during which the firmware
crashed no longer ends the reset; on AHB the SERVER_EXIT handler ends
such a reset the same way. 13/15 does the same for ath12k, whose reset
also waits for each mac80211 restart it requested to reach
ath12k_mac_op_start() before it halts the radios.

14/15: as 7/15 for ath11k, an ath12k reset with a hw that is down
never ends; every later crash then counts as a failed recovery, and
after ATH12K_RESET_MAX_FAIL_COUNT_FINAL of them no reset runs until the
driver is reloaded. With several devices in a group, the hw are
restarted once, by the restart work of the last device whose firmware
is back.

15/15: ath12k_mac_op_sta_state() stops at the first link that fails a
change down the list, so for NONE -> NOTEXIST it skips the removal of
the station's peers, which keep the station pointer after mac80211 has
freed the station. This is the ath12k side of 8/15.

Changes in v2:
- 9/15 (new): it changes the NONE -> NOTEXIST branch of
  ath11k_mac_op_sta_state() that 8/15 changes, and its fallback skips
  the peer that 8/15 keeps for the delete after the vdev stop.
- 15/15 (new): found while checking whether ath12k needs 9/15.
- v1 9/13 (now 5/15) moved ahead of 7/15, whose locked end of a reset
  replaces its barrier, and applies to ath-next's end of a reset in
  ath11k_mac_op_reconfig_complete(). v1 5/13-8/13 are now 6/15-8/15
  and 10/15, v1 10/13-13/13 are 11/15-14/15.
- 1/15: the affinity hint is set only after the IRQs are requested, as
  __free_irq() warns on an IRQ whose hint is set, and one helper frees
  a DP group (Sashiko); a failure to set the affinity no longer fails
  the probe.
- 2/15: WoW suspend and resume use hif ops of their own instead of
  reading ATH11K_FLAG_CRASH_FLUSH, which the QMI event work sets
  asynchronously (Sashiko).
- 2/15, 3/15: Fixes tags corrected (Sashiko): 2/15 blames d455e805de70,
  which added the CE IRQ disable of a recovery; 3/15 blames 7f4beda2ba03
  and d455e805de70, as ath11k_ahb_stop() deleted the timer from the
  start.
- 7/15: a reset flushes the restart work before it sets is_reset
  (Sashiko); radios report from op_start() failure and op_stop() too; a
  starting reset ends an unended one as failed, so reset_count no longer
  leaks after a timeout; a failed firmware setup ends the reset.
- 8/15: when the early vdev stop fails with the firmware up, the peer
  is deleted after the vdev stop, and the duplicate warning is gone
  (Sashiko); a failed deferred delete drops the host's peer entry.
- 10/15: firmware stops are counted under base_lock in place of the
  driver_recovery completion; the superseded radio is halted in
  ath11k_core_post_reconfigure_recovery(), not in op_start(), where
  ath11k_mac_peer_cleanup_all() freed the peers of a running radio; its
  WMI commands fail except the firmware setup; op_start() returns 0 for
  a superseded restart; the restart is queued in the data_lock section
  that sets restart_again (all Sashiko).
- 11/15: the RDDM callback requests the restart before it sets
  CRASH_FLUSH, op_start() waits for the reset outside conf_mutex,
  reconfigure_complete is reinitialised before the restart is
  requested, and the CRASH_FLUSH path no longer wakes the queues
  (Sashiko); a crash on AHB during a debugfs reset is recovered.
- 13/15: the reset waits for each mac80211 restart it requested and
  flushes the restart work in every case (Sashiko); ends of a reset are
  locked as in 7/15; a failed firmware setup ends the resets of the
  group; a waiting reset skips itself only if the previous one did not
  fail.
- 14/15: the restart is requested once per MLO group, under ag->mutex
  (Sashiko).
- 1/15, 11/15, 13/15: lines rewrapped to 80 columns (NIPA checkpatch).
- Cc: Sven Eckelmann and lkp@intel.com (NIPA cc_maintainers), and the
  authors of the commits 9/15 and 15/15 fix.
- v1: https://lore.kernel.org/r/20261206230436.620621-1-julius@bairaktaris.de

Tested on an IPQ8074 (AHB, two radios) with the series and [2] ported to
OpenWrt's 7.3 kernel: 14 runs of a second firmware assert sent 0 to
20000 ms into the mac80211 restart for a first one, a plain assert, a
debugfs hw-restart, and three hw-restarts with an AP taken down during
the restart. After each, ath11k reported both radios recovered, with
no reboot and no kernel warning, and the next assert and hw-restart
recovered at once, so no reset was left open. Each patch was built
with W=1 for x86_64 (gcc) and arm64 (clang).

[1] https://lore.kernel.org/r/20261121230731.1206043-1-julius@bairaktaris.de
[2] https://lore.kernel.org/r/20261206230433.619549-1-julius@bairaktaris.de

Julius Bairaktaris (15):
  wifi: ath11k: free the IRQs requested before a failure in PCI IRQ
    setup
  wifi: ath11k: disable the wake CE interrupt for a firmware recovery
  wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
  wifi: ath11k: cancel the restart work on PCI removal and shutdown
  wifi: ath11k: clear is_reset before a reset ends
  wifi: ath11k: power cycle on a reset once the first radio waits
  wifi: ath11k: end a reset when the radios it restarted are back
  wifi: ath11k: do not fail a station state change down the list
  wifi: ath11k: clear a station's peer before mac80211's grace period
  wifi: ath11k: restart a radio whose firmware crashes during its
    restart
  wifi: ath11k: do not skip the reset for a crash during a restart
  wifi: ath12k: clear is_reset before a reset ends
  wifi: ath12k: do not skip the reset for a crash during a restart
  wifi: ath12k: end a reset when the radios it restarted are back
  wifi: ath12k: remove a station even when one of its links fails

 drivers/net/wireless/ath/ath11k/ahb.c  |  16 +-
 drivers/net/wireless/ath/ath11k/ce.c   |   1 +
 drivers/net/wireless/ath/ath11k/core.c | 445 +++++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/core.h |  47 ++-
 drivers/net/wireless/ath/ath11k/hif.h  |  19 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 304 ++++++++++++++---
 drivers/net/wireless/ath/ath11k/mhi.c  |   9 +-
 drivers/net/wireless/ath/ath11k/pci.c  |  37 +-
 drivers/net/wireless/ath/ath11k/pcic.c |  50 +--
 drivers/net/wireless/ath/ath11k/qmi.c  |  11 +
 drivers/net/wireless/ath/ath11k/wmi.c  |  39 ++-
 drivers/net/wireless/ath/ath11k/wow.c  |   4 +-
 drivers/net/wireless/ath/ath12k/core.c | 248 ++++++++++++--
 drivers/net/wireless/ath/ath12k/core.h |  14 +
 drivers/net/wireless/ath/ath12k/mac.c  |  38 ++-
 15 files changed, 1135 insertions(+), 147 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

