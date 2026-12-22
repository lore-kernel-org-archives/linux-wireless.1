Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976503;
	b=pyiCsRm/tIGTuTNMkzYxrieb/hXlo1vKPuYDGP/D3eof0jG6xcyGnbhRuguHmdZN+DrO
	 jthpP6QRxZsh+EN1jh4ftZ1fQdcG6bvTM5AsssjJNpaxqbM4jIBqTA0ME7Gd54c109Thr
	 KNSPGJKqzKwOD3EdD9pceMLb227Dz8+c3arc+Df8TslbCahs6Wr1+DIh+BFuXq9b/my0a
	 vpmTMvPGKUlNM/zTWQKHlZmVD+mZdYMCOBO6GvXUogfa+zZmNrBorXMCXhpDxMFiUFVsU
	 pyAMXHKCaoJsWml7yv8j7FtsTHlG1lnpxmtzX9/j5do3c8SexdGX1SIAMZmAi1Mti9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3v68SKmqq/GZVJ2D+sCGRXSNuAzPsbN5WmdOfLdXEsM=;
	b=hBvrEl9iOUIK+SwIzT63vAobGKlfcpBZnIAa6vXqTJuQJkMdJAtE3z5j4ZbQUQ25x6Bs
	 9qEvVVFgTa6A/OwJH0e14l8UcxID5q2JOXZXD3Z6GUz0I0D0d+lPmBeBTjWPnURMVTlCS
	 6OyqEsb/P77dSgztPB6vRt26u7Y/7Vadi6Vgaky2prC1EKs9kRFloHHNB4CGl6H9cG5wq
	 NzFT2zp3fqYvGj2qc00UnNWwGuCwc0/rOpgEtj0U+vqcgEMOooRrzfoW1c7OdxjZ7f0cf
	 Vess7Vj6uH7yZMAnP3wUWdAEqfqxdxe3mKyyfRJIGW6slOG8JbSmbo5G7lWBrdSmMEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NyiL9hhw;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368C3606A333
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368C3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NyiL9hhw
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1526434a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976500; x=1798581300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3v68SKmqq/GZVJ2D+sCGRXSNuAzPsbN5WmdOfLdXEsM=;
        b=NyiL9hhwsZFvkVyPpcn4pdPPMlUCzZCEZYFOktKNliJ8hk1ISgwGByWWZWF6bbAC0b
         eStCHkvbxvsVhKP33VJu/je1dB753wQFHZ3b9xac0bJkaeSU4EAkD87e3DNQsMpg4KmX
         TcYYScSfGWrUEtmhRDTGV+JrCwfOzJno4WzsfLV8gzAcobSSXnBMtApXpoZE4Ms7YgGo
         Fq1/A70VyMr/NA6k6ZNwsBzkbIjX5G7Zp2OfbefCZ/fDOVW59ZIFYaZkukKr/9v8m4HW
         icJeSpqUeGva92b5IDrWAwZJbOKXjP31T/pCTPJDVGJhfTCWNey8Aq2W9fAII4UYNARt
         U1Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976500; x=1798581300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3v68SKmqq/GZVJ2D+sCGRXSNuAzPsbN5WmdOfLdXEsM=;
        b=2G/CR3z5PmlKVDI1gYzGWX/rrtzXDpgvUnX+354/X6O44/OhESQqzmqS4gcEAfG8zi
         lI/Bp1/njFHIQ5IhqMJIPV8u97IZU7m+NXhoFXToolWpXu9AoLWOfUQ50B1+Q9UKof+Q
         mSt3czuf2E9FeG7bSIi+nOqJW9Z8/RHTJpNdIqOi1zdP/3zC8Dq05YM5YrEuqMRb3+Rm
         cHL1Ly8Ck+pG1qmRhaEI0+IwkK6BjxjbBKaL6aW5Q9H7vnvlBF/XzQkEMXDcq6F+9j6k
         0IVzpZSE+5pU8hqC7w4zJVDrQMnjfi+7bwXSDUFt3pNMCHWLgEvHlqBmx/7VN2LnbTeF
         +CkA==
X-Forwarded-Encrypted: i=1; AL+hErHcfl81dWCmycBco/Sd/NIUslDQoKCDplTS3eJeIytxnRVyzqyrCbF/EKvJU2j7aXXX0uHfAwk+PVDin13Dhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbd3VHopyOG0GB33thVNmu4+qerR7brx+Ip7C7rivQM4qs0vrO
	Oz6I9/HaRNsbHUovr9uB8fy+B+qjoCUbulyrNjzzBEhO4aCfu4IgH8nLzN3cUaTuNA==
X-Gm-Gg: AZFdTZePcPTABrUbBScmLiP1LZ4ME4dkHDGGoqnw2OYz/vUBcOLbOLVrNEFAzOmJZEJ
	yg6OUXPT3ZGl/Zq5OA253hqcp8J7WYxWrIqcdq+JCdjUFIBpMaInBpgahF31YZJ6M3OOOavD5y7
	g2jmaMAeT3OOUtUOoDaeF4J71vqYO4gfkIsuLhBi5i0heqFo3L7mbKF+BcKLo8NtHcf0GkUpG52
	za46d1wl8q5D3TkHV3TJLOJF0dsEUVQwKYohDdSKTsYjiFubcsTz+5wyKCXwVfvem7pcsFuPxc2
	HXB+0QyVheKfSAtV0YGf3hL+xxn4j3SQks/OAHCNvxjY3qwNxXMPFRJriDY3JyiV8wqKGYsrVLH
	LSPIbR/sD/mOkgF/8xRBCNXzUPlwuxZpnkFl61hzE4Szjb8jZZ1a5c6pGxLinxgkIZMlOV4oXdq
	cFQgTsg2MAUPtBy04eBGyJQe3uqtc7EHMDqP/Q7E2fCDXQPbcxCWYFNz0ulikgmSVnXhj7cz259
	LwLmn3yQofwe+wpbUJWZV+hNOV1uwOUq8wliLvjiJDyGhuwUkcrHpB7VDxPfUFQrDD2BbaPJSO/
	NMwNHFc2Ixs3KJRVVsVj4WFy1rPOYYwET4Oa54RJYPL6WRnPeCEBeG7HJNRnXgusdK4T56eDr1n
	f1YO4zNGB2VVYAUzaubEt5yfdh23ztZrmzUHOkt0MSqIWy45/UQf7cZWP/Ug/lQ7lvFJyFQ4EUq
	sVoTV0xgUtFpC7y1wAlFwNKiW9Kyltx0qNlES8W80uqzSytKKCREP2FJAz2ZzfGeNe+CqD3rVBw
	51+n6+rQrFejEO8ioz6zybfJGVPbacrOnucxvaQmVB8vWmXLSwWH3O1aPsguyK9L/WwGLEaOB7F
	4Q4S6qHfoJgfk9sh/6Mp0p8DmzldGtg=
X-Received: by 2002:a05:6402:234f:b0:6c0:88dc:ff72 with SMTP id 4fb4d7f45d1cf-6d2fff8efc1mr2252029a12.26.1797976500582;
        Tue, 22 Dec 2026 13:55:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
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
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 00/15] wifi: ath11k: firmware crash recovery fixes
Date: Tue, 22 Dec 2026 22:54:42 +0100
Message-ID: <20261222215457.2646267-1-julius@bairaktaris.de>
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

Firmware crash recovery on IPQ8074 resets a waitqueue under a sleeping
WMI sender (1/15), frees radios and ring memory still in use when it
fails (2/15, 3/15), sends on rings it has not rebuilt yet (4/15), and
lets cfg80211 commands crash the restarting firmware again (5/15).

6/15 to 8/15 are Florian Maurer's AHB recovery fixes [1]. 9/15 to 11/15
fix error and teardown paths of the QMI service and the AHB probe that
12/15 relies on. 12/15 stops the restart work of an earlier crash before
remoteproc takes WCSS down: a crash while that work sets up the rings
ends in an asynchronous SError. 13/15 keeps the thermal cooling devices
across a recovery, and 14/15 sends the throttle state to the restarted
firmware. 15/15 does for ath11k_core_reset(), which PCI devices use to
recover, what 12/15 does for AHB. 14/15 and 15/15 are new and were found
by an LLM review (Claude) of the code.

Tested on a Xiaomi AX3600 (IPQ8074 hw2.0, firmware
WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1) with both radios as APs:

- 1/15 to 13/15 on OpenWrt's 6.18 kernel: nine runs, eight of them with
  a second crash at a growing delay after the first. The router kept
  running, both radios came back and the firmware took the next
  simulate_fw_crash command each time. When the second crash came during
  ieee80211_reconfig(), mac80211 warned once in
  ieee80211_reconfig_stations().
- 14/15 on OpenWrt's 7.3 kernel: a cooling state of 80 takes TCP to a
  5 GHz client from 95 to 32 Mbit/s. To a client connected after a
  firmware crash it is 95 Mbit/s without the patch, although cur_state
  still reads 80, and 32 Mbit/s with it. A state set while the radio is
  down gives the same two results. One run each.
- 15/15 on the same kernel, with the reset fixes [2]: ten debugfs
  hw-restarts during the recovery from a firmware crash, eight of them
  74 to 216 ms after the new firmware was up and two within 10 ms after
  the first radio had recovered. Both radios came back each time. In the
  last two mac80211 warned in ieee80211_parse_p2p_noa(), as it does
  without 15/15. On this device the SSR notifier of 12/15 already makes
  the calls that 15/15 adds.

I used Claude (Anthropic) to help write these patches.

Changes in v5 (v4 was not posted):
- 14/15, 15/15: new.
- 1/15 to 13/15: code unchanged, rebased onto ath-next 6c17058df513.
- 6/15: the sentence on the pcic change is dropped from the message, as
  agreed with Florian.
- Christopher Griffin's Tested-by added to 1/15 to 6/15 and 8/15 to
  13/15.
- v3: https://lore.kernel.org/r/20261121230731.1206043-1-julius@bairaktaris.de

[1] https://lore.kernel.org/r/cover.1793531790.git.fmaurer@disroot.org
[2] https://lore.kernel.org/r/20261219055956.3803827-1-julius@bairaktaris.de


Florian Maurer (3):
  wifi: ath11k: don't disable ext IRQs twice
  wifi: ath11k: depend on RPMSG instead of selecting it
  wifi: ath11k: ahb: stop TX before WCSS is reset on a firmware crash

Julius Bairaktaris (12):
  wifi: ath11k: initialise the CE descriptor waitqueue once per device
  wifi: ath11k: keep the radios when a firmware recovery fails
  wifi: ath11k: keep the srng allocations when a firmware recovery fails
  wifi: ath11k: clear CRASH_FLUSH only after recovery rebuilds the rings
  wifi: ath11k: hold back WMI commands while the firmware restarts
  wifi: ath11k: release the QMI handle when the QMI service init fails
  wifi: ath11k: ahb: configure the IRQs before the firmware is booted
  wifi: ath11k: free the queued QMI events when the QMI service is torn
    down
  wifi: ath11k: stop the restart work before WCSS goes down
  wifi: ath11k: keep the cooling device across a firmware recovery
  wifi: ath11k: send the throttle state when a radio starts
  wifi: ath11k: stop the work of the old firmware before a reset

 drivers/net/wireless/ath/ath11k/Kconfig   |   3 +-
 drivers/net/wireless/ath/ath11k/ahb.c     | 135 +++++++-
 drivers/net/wireless/ath/ath11k/ahb.h     |   4 +
 drivers/net/wireless/ath/ath11k/ce.c      |  16 +-
 drivers/net/wireless/ath/ath11k/core.c    | 123 ++++++-
 drivers/net/wireless/ath/ath11k/core.h    |   5 +
 drivers/net/wireless/ath/ath11k/dp_tx.c   |  11 +-
 drivers/net/wireless/ath/ath11k/htc.c     |  22 +-
 drivers/net/wireless/ath/ath11k/hw.h      |   1 +
 drivers/net/wireless/ath/ath11k/mac.c     |   5 +
 drivers/net/wireless/ath/ath11k/pcic.c    |   4 +-
 drivers/net/wireless/ath/ath11k/qmi.c     | 391 ++++++++++++++++++----
 drivers/net/wireless/ath/ath11k/qmi.h     |  38 ++-
 drivers/net/wireless/ath/ath11k/thermal.c |   4 +-
 drivers/net/wireless/ath/ath11k/wmi.c     |  44 ++-
 15 files changed, 689 insertions(+), 117 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

