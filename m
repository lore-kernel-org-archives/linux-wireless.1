Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191767;
	b=kSRAV1GoCBCZ4YT+7opFV7Pg8Y9EMEwAt7vmVZ3bmw/v6NlDfFil7Qwd/34t/uCh0Vp4
	 NRnm0bwlsj/lhGPRTRnHHbEZCZreBWojuuILOxtFNLhdv3kkNBd+gKXVssHTxmg+CGAoM
	 ps0Z+KUP2X9XjHvOXb0jzbql5xwxHOstZQxJiai7JHj0Y5KVgDJQf51AWtAxiE7JADGfQ
	 Q8m64b9JblpjHfxn6AGA68sCTf+A7LSkpz/023RIigB9qTQ7EHZd773A5Ezk5L2YPkciD
	 4dmaSyKKTpMA1bzC8x6FxGe4ouCZKVr0V5v+oqqeedIEbfcpYOkQHWUkvZfnN7/UTiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xXz8LqeLynaGRcew6n40VonK9nBH6dIOUr7TkwS1viA=;
	b=zGb2Ovtd0rHGb4x+ndae1f+/F00hJsyOYVgNJhn+hCpXIzHh/o2o5sA4qtdSBckliq5f
	 Um735SOry/jB1uyMRhErsF/QymohbHnkZ/b9df3vyb5G7zSxE1KxZ5DjfOk/pAdr1wZpa
	 BQY6C9A9NghVsXqwFQcqNvDQMXjETxKnBP8Fauet4RXF5p7wO5DDom7A8EgQByiAwKYT1
	 MPB90MbELJsf/8UjxgNUSbDGVvA9d6OS/yeJvGPNL+30mxJwR6EaF7c6GHSDb/QNKNPRH
	 Ms60gBuwYbgzb+g9REdnXqVJ0U75XZaYh2sh3fk4txop1vzNv0DmHvGnwEB8zMP4hqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i+kfPABY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dRT/tf3i";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7232606A325
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7232606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i+kfPABY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRT/tf3i
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uNZ43302518
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xXz8LqeLynaGRcew6n40Vo
	nK9nBH6dIOUr7TkwS1viA=; b=i+kfPABYyj2hNldb2x4EQNfaurZsYN61uNSfZZ
	bSaNHb+MUXrItHvwHDN4hObyQhfiO2e4QBX+/mvDb51szFAiCPZrdkzNx/4hzJyt
	Z57hU4EujBdetjxY8zdIjFzIMk9wKNcH6PL5hr8bJgQFQt3LRIyJuq1eJ+zCHng4
	vobaepBvY2FfqcwrUPL2C+w9WykZK6OLOYaQIEr/cWDukif8/1MUDFGC0Bm700EK
	KDlO+71gfIt1A5QdizfCgV/5WP0bst3qRI1xAQ8z0GmUWiYrtAt8Hf22D//9v6P1
	sBImk4KXi+3SBfYGJOnKajaf7LdbCbNLQEUAxpJStQ+3CkXA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9hys8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:25 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so8288974eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191764; x=1796796564; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xXz8LqeLynaGRcew6n40VonK9nBH6dIOUr7TkwS1viA=;
        b=dRT/tf3i9Av/UGlihGGRcR2M79RnfNNKZEEEXqMOhCm7axCEN2JGuTWV8hV2g+dxKH
         O7NIKnq2Wp6mtL1joEEDQI6X2EeM1mfc2UqvZPRTST0gC2uXAixq8zaM/G8oFf+zih82
         zcW/DbVZMeFoagFewVNjLkCgPfduWmMM6LRNtSGHK4f8A6/DTR125ImlL0Bi8dE0BvRq
         4p3egm/qDr8Rya1K27iVXaFsji/DL8ezcv/0VzQ2o8nBJ6KKj4WKpLxBU/NhvksK1E6F
         58Mislzr2fP7A17UPaXcVDJC9wQzAtYYgISRbJDPhDA7FlycvvX+UhhGJT1y/HhRcP89
         12+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191764; x=1796796564;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xXz8LqeLynaGRcew6n40VonK9nBH6dIOUr7TkwS1viA=;
        b=luHZ/K4t6ug+THvZOYo6E3k02A2zV2O7cMxduqxrRIYLOHiCocYMImwYiKdsiucv26
         8qdr/teEzGugol6R0gFiXRf1v+87hT0lflC6DoJhUsfWI/mXmJ9n0ABBKtw99MuGIGCh
         qYOTw7hgeKydG+Jbw0ZeFwzwJB1Bxwe2ITnVdQZF/dq5RkOyflYqAZeTqHW7hcbyGgGq
         a0SODeXCY8+hnq4dDeEW2QoHAjsTwtq7ZLUCfQvsYl3inOUBDfYs5FpAxkQkG6iuHYbN
         M1OJZvFV8BPE4eYX+PvtMad4IUFFZSqLVD/rSQ6EKfju+4twrctTQ7MnmJ0HB/H5aFFC
         iTdA==
X-Forwarded-Encrypted: i=1; AL+hErEHo3Dh6rRQ4gojs0Gk5iMzSGGeS4jb0NRWhSH+DqI2mQQHYTMKryLzd2rkDK/eJhf8vFmr2Gje4GmwvRSCZQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+O+e1Zv5LM/wZvnsJB9Ge7VIbdZba2U/SsPk2wmwbtvI9ERwWa
	l3HIN+5lBRVzi5b6V15xnHfVCgCvu7u4srmx4QqEnyUWZWzczJZ7CUJhYzCcC9eFCaEaxcnXGM1
	RXvWHGgB9a1XKhouytCC85LD13XR5w4j9Npdcf/K6+yDRqZyywYzMX4wz8oma6yo3gKI7GUKuSn
	9Bw3q8
X-Gm-Gg: AZFdTZcNFohXr/91fo0i+4CcxvIhP/i3Kc7ww7vR+7y5/dzW6MfO0GpVe2Z3cAkMjPq
	njSm1L24CmDpqCVCapKXjnFbVhed+CINavh/G3g+63HOXo2Ytopv/okJbB4YT4Bye85Ba+m9iIT
	Wv2liDOSTdbcs1r175TkyT7PIUMZwy+fj1tkZsbzF05gk1/9w5DAvHy6H8pwTKKO86VncMuw/uV
	WdvFnF5+vDP5QXKzO+/h9Ugu1wqCMBe1tsRP0tHpFRCVhuUs6/LIq6EitVoN0crw5Igf4h4lhXb
	OE4t4a8ugwgMnoOutustxjgSXsAHOxn9VKTESqaNGRf8HcX1EiaDhC+ELsENlky8+CiUPPzGGrU
	b9mGvZ3m4z3k36xx8d1C+V1XMiGHpG2s6jsRYzxkFrIl1RPaE79VB427m415DH53iYA5vJFfG75
	FJGd++NzDLEWjEYSVHDkHZIyD6
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id 5a478bee46e88-3856f94ed95mr40726671eec.7.1796191764239;
        Tue, 01 Dec 2026 22:09:24 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id 5a478bee46e88-3856f94ed95mr40726648eec.7.1796191763666;
        Tue, 01 Dec 2026 22:09:23 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:23 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 00/12] wifi: ath10k: fix recovery and WEDGED
 failure handling
Date: Tue, 01 Dec 2026 22:09:09 -0800
Message-Id: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAW2D2sC/yWMwQ6CMBAFf4Xs2U0oWhL8FeMB21dYDsVsa4Mh/
 LtVj5PJzE4JKkh0bXZSFEmyxgr21JCbxziBxVemru16Y8zACrcW6JvLhT1ssD6YM4ZAtXgqgmy
 /243GPHPElun+N+n1WODyd0bH8QEQG/qqeQAAAA==
X-Change-ID: 20261119-recovery-v4-de5f5df13e9f
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=6015;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=EIMP8YeVWp0uzVoX++9D+66ktBhBAo0TstcZmvSA/90=;
 b=xRkrCWTkH+xyYk2fAuPVchq4nYrxTxlexUZi7aQoHbQOr4mew+c1JwNLmNeUUniUbDpDOP6gM
 k6TIcWWP3tPBS+Uhg7YRxw597xbipWh4D5DGak/IRoV2In8P8snjhMB
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: NwUutNz6mDBvQMgEg91x35N2MP4kgKtg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX3DAsJU9Fgeoe
 7COBWZ01hABVqlgX7yvOukrhzef99RpMuSTqPpUvKXhxOocv4L/0qOdKg/drZG3DdWwxgUH3AqI
 dA5flpScvY2LYv3Vlta80WeCK8Kg9XM=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fb615 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JfrnYn6hAAAA:8 a=oeaOjukntpuB9agaaR0A:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: NwUutNz6mDBvQMgEg91x35N2MP4kgKtg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX3ILwBGnyD89g
 TWCIR6mEVyLLJyj8nmmYc3IGoJNToAHT6KDft9UdiGeVTbwaOKejg6udcqrBMLh9801Lh7GzTgN
 AAyKI3WlVpPHqsIHrXZY+SU9LkkK8/W27StJMpFE10b+2nKyDygXzNe0KGdMK3XcCWPE2BSVllU
 wPEocxhtM/I+MGGOitiVFtphG2TcqWkuJVxUkI07n6EgGzV/crYzKTL9yUFnlcKzCby1QHune8M
 wRc3RQOz9sz8FCqRqLrorz0mjp8S/LTghMov2tDTefwmXCKzHeDXRGxoCkUOQuTY8Nx6ATVMhsN
 gs6TXiEFOA0MDnDkG1KymWqvFm2BQVi+4g+Q9mtijNn++wqy47qHy3+hzU+5QDndHe7dtbE93EI
 b2ksEFAEvXeASy9nMDeCpTmyzRX8Ylq8NHmen8IufqAG2H5OgE7Hv8J/QDAZkgpAfUADRign6p0
 A3P6l/G04rpd7d/GHAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Recovery failures can consume significant time before the
driver eventually gives up and enters ATH10K_STATE_WEDGED.

This series fixes several issues in the recovery and WEDGED
failure-handling paths, including recovery detection,
recovery time bounding, waiter release, and PCIe error
handling.

Several patches fix specific bugs and therefore carry Fixes
tags. The remaining patches address closely related issues in
the same recovery path because the fixes alone do not fully
resolve the reported failures.

Taken together, the series ensures that recovery either
succeeds or transitions to ATH10K_STATE_WEDGED within a
bounded amount of time, avoids unnecessary waits after
recovery has failed, and reduces the likelihood of watchdog
timeouts on affected platforms.

Google has reported this class of failures for an extended
period, with more than 4000 observed crashes over the last
month.

---
v5:
- patch 2: in ath10k_reconfig_complete(), move
  cancel_delayed_work_sync() and the pending_recovery reset
  in front of the ATH10K_STATE_RESTARTED check so the monitor
  cancellation always pairs with the reset and the final state
  is read after the monitor can no longer run.
- patch 5: introduce ath10k_peer_delete_start() that wraps
  reinit_completion(&ar->peer_delete_done) and
  ath10k_wmi_peer_delete(), and use it from all three
  peer-delete call sites so the reinit-before-send pattern
  lives in one place.
- patch 9: trim the verbose comment next to
  ath10k_sdio_disable_intrs() down to "Prevent IRQ storm.".
- patch 11 (new): move irqs_disabled_comp into struct
  ath10k_sdio so a late complete() from wr_async_work or
  ath10k_sdio_drop_wr_async_reqs() cannot write to a dead
  stack frame after wait_for_completion_timeout() has
  expired.
- reformat the series' multi-line block comments to the
  "/*" alone on the first line kernel style.

v4:
- patch 1: also clear pending_recovery and cancel the monitor when
  ath10k_core_restart() has nothing to restart (OFF state), and arm
  the monitor before queueing restart_work.
- patch 2 (new): the monitor never restarts restart_work, so its
  periodic re-arming and fail_cont_count only measured elapsed time.
  Replace them with a single one-shot deadline and drop fail_cont_count
  and ATH10K_RECOVERY_MAX_FAIL_COUNT. The time allowed for recovery
  stays at 20 seconds.
- patch 3 (new): shorten the recovery timeout from 20 to 10 seconds.
  This replaces the old patch 4 ("bound recovery time before entering
  WEDGED") and its recovery_start_jiffies based 15-second deadline,
  which a single timeout makes unnecessary.
- patch 4, 7: adapt to the one-shot monitor, no functional change.
- patch 9: reword the commit message to match the order of the
  calls.
- patch 10: fix the function name in the commit message.
- patch 11: describe the change in skb ownership in
  ath10k_sdio_hif_stop() in the commit message.

v3:
- rebase onto the latest ath-next.
- patch 1: fold the old patch 5 ("check the recovery deadline on its own
  timeline") into this patch, so the recovery monitor is a self-rearming
  delayed work from the start; move recovery_start_jiffies to patch 4.
- patch 4: reword the commit message; recovery_start_jiffies is now
  introduced here, where it is first used.
- patch 8 (new): on SDIO, mask the target interrupts and start recovery
  when an invalid HTC bundle count is read from the lookahead, to stop
  the SDIO IRQ storm.
- patch 9 (new): reject scan requests while the device is not running.
- patch 10 (new): sdio: drop pending async writes and stop the sleep timer
  and work across power cycles, so stale requests cannot touch the bus
  after power up.

v2:
- patch 3: also wake wow.wakeup_completed, peer_stats_info_complete and
  wmi.radar_confirm on WEDGED; reinit peer_delete_done before each
  peer delete command.
- patch 5: remove the early-return time_after() branch from the monitor;
  in ath10k_reconfig_complete(), cancel the monitor with
  cancel_delayed_work_sync() before clearing fail_cont_count and
  pending_recovery.
- add SDIO Test-on tag.

To: Jeff Johnson <jjohnson@kernel.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org
Cc: ath10k@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

---
Kang Yang (12):
      wifi: ath10k: fix SDIO aux workqueue starvation in recovery detection
      wifi: ath10k: replace the recovery failure count with a single deadline
      wifi: ath10k: shorten the recovery timeout to 10 seconds
      wifi: ath10k: wake blocked waiters when entering WEDGED state
      wifi: ath10k: also wake remaining blocked waiters
      wifi: ath10k: hard-block the radio when entering WEDGED state
      wifi: ath10k: remove now-unused driver_recovery completion
      wifi: ath10k: trigger recovery on PCIe MMIO wake-up failures
      wifi: ath10k: trigger recovery on corrupted HTC bundle lookahead
      wifi: ath10k: reject scan requests while the device is not running
      wifi: ath10k: move sdio irqs_disabled completion off the stack
      wifi: ath10k: drop async writes and sleep timer across power cycles

 drivers/net/wireless/ath/ath10k/core.c | 111 ++++++++++++++++++---------------
 drivers/net/wireless/ath/ath10k/core.h |   9 +--
 drivers/net/wireless/ath/ath10k/mac.c  |  37 +++++++----
 drivers/net/wireless/ath/ath10k/pci.c  |  24 +++++++
 drivers/net/wireless/ath/ath10k/sdio.c |  85 +++++++++++++++++--------
 drivers/net/wireless/ath/ath10k/sdio.h |   1 +
 drivers/net/wireless/ath/ath10k/snoc.c |   8 +--
 7 files changed, 178 insertions(+), 97 deletions(-)
---
base-commit: 1983b40acfcb3c3464b291c85977290a785bcfdc
change-id: 20261119-recovery-v4-de5f5df13e9f

Best regards,
--  
Kang Yang <kang.yang@oss.qualcomm.com>

