Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376231;
	b=oZDier7crLi+EEGbzOSjvRYNArrEldVPDR30rzByHhrWgE5nGMAec3pE+OPwfH4OmkQT
	 pAVsCn7J3UVVhyswzKjaAPyK0ZHgZWQfn5b0gR1p6wOPmK7/BR4C9eVZQOye1NY51U5CZ
	 01dJRfz/D0ePRcmlDq+m5mAfQqJ8fFgZb0L8JemktU0UomTb1TASZek0Uk47o2NnAeH+m
	 aeMTrWPrDKr+3MCz3Ddzq3/lU/Teljhh3+Jp6sUVa/rPSSFPK4crh9nSdttyjt0+q4V3J
	 rwJXRYXD/zjmcz64jgcOi4B1NhIpOyRmjAGed051I3PCQJrmDKOJHGE3ytQx1B4UkrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HCKyQPfwxdxkaaqcB2mTInFvuPGDKhQODxsdzJFYCO0=;
	b=rN16j0IMectvZzxlEbz5k3qrqfhQqmZMkXR0tow6FWgL1UhHnqaBD5xvlEwPme8c/cIV
	 OZZEaw7Kj41+gEAtvTAVbdwWdgDbmbnZ0QRR24/T6DZvts2NeuuUe6/slycLfxx+4Jljm
	 itWwfN0VaAi0BjcbMz2SNCBp8b3scAhY9x4cJlUvqrycZXpcASqPz0rtHKlb5kApWfhc3
	 mV9TSBZK2R0c95zyiBJU4tsCSFrF6NMfb6GJUO5Pn7A/0rLExoEZMVmbjTw9TYJ97nHOs
	 qQSqVVreKpoMk7uLU35xx9SFS1Ezp5iizgCvAW0p4M0fDGTKhdZ3Jds5xapmhLf+B2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L2hhi/xV";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E290E606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 09:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E290E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2hhi/xV
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso15272725e9.0
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 01:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376229; x=1796981029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HCKyQPfwxdxkaaqcB2mTInFvuPGDKhQODxsdzJFYCO0=;
        b=L2hhi/xV/mDXe/K7i54p6XppiwoJk5MQdhy5IyTbrP1SGr/S7uX8Yunk3+hTJFlgZg
         qurUnO1h+Fa2FHTqxbS690+3DP2VaVhm0EngA6LIpmUaB/4MP2mgdsF0uQfuyZ6K0t0Q
         0v5o22D2yrE+k7GiB2iOgU0AG9+UkatvXbg1Xumyb6jtsuZoraChX5LvrxXRv1fpLVay
         +1tcwY31sP2nv7QCpXhM/xCW36AdAthWugGR4a0BNtnL6uk4z6dpNz+4XCGzJSBmkGHY
         xImLsZwsXQBKQ3+TffnO0XShYikAiz31pphn1o5ksMlsAJjkiEotHN8r+AphEg78D3Fz
         QmwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376229; x=1796981029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HCKyQPfwxdxkaaqcB2mTInFvuPGDKhQODxsdzJFYCO0=;
        b=Urnby7t29GFP9MYM8GXPiANEMIbI32gZJF58EpICx9QW5Kwmd+7fWalms8Co+qR0N0
         c1vhGl/vnWhFwLsrVKSwSM6kYIYYvi4Oj6Us1Xyc+l54C+ftqg9R9er75BEeRYULTkVy
         9tusEJ/PD75VKIz/JNiY2o/Xdc8S/xPbJSaPui6p0FiWF40vFqGFMt9QPSNs2OGxE+qY
         Tggum/rH+IHHqQwhdYwYSjUrMLVKbpcHc0nrmMOewSZ+QgD4j3Nnj1eI+POSdVzcNEkp
         xuSmP3O4CMFDvtgXYs8QWpu5lcV+OLvTXpBRe1TesYGPI+8QPeG4pbfXuMemaDxaWyJH
         7Jyg==
X-Forwarded-Encrypted: i=1; AL+hErGnM+OCeklxSSgBgatqqR7enjpYZ3lljvE8KmlhTjN7wObluJ0TbjyM+iLjsgUQK8g6bdN0E0vP5yuZ4uNPkQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8FysXIOWeE8aQZzDH02q0kvgXw6NyGK5byuQWH+otnuGpWoOS+
	6eKBTc9y6QHTasAd+PjlY0u56arzdcEwb2mbfKXMiRgQJV/YGRut1mhx
X-Gm-Gg: AZFdTZc8b603nqLsYRwO6ebMJph9qFUWSmiF6x316uEmXnxpQTN0+JZoekJngqH8lwa
	kOlTNge3UkrZjqsqHEgrjx5b9bW3gXRfZ3BMdphrYjiKe1SYWLJTOXtr+DlfC3qmuNvNmSAQI6t
	kOOKQjKrMacsbdapPr2pM7dab9wjVcLRQAiuXyvqu4sJWofOoNNwlf5Ve3dSjJcEwXt7XYA/EpN
	OOz3uTMKqQjkpmQI7l2BcXLbkCCO6B99uN1EGobZ3Nj+WNXZ2fylb+cAEaWRtQ5CnKNFuAKCK3N
	vH6sO5qMWGTAUlyhkDwZ8FSbZXTxJ9ET/7tAJlFSyWy4KiTn3xbVXdmISkbuGisgEAZOmzvIQId
	TPGl51Cfa17R20tmIShyjyU+dxYO0Bh6lWxzljowEj9PQd6GeLxtf7dYlJnOM8B/q9pWTScXtG7
	qn53V/pGl8zrTfuYBiYeOiAIV1vGhfbv4jWXu7p3C+kPNRAiHrOL0yrrZT+Mn7ecDk4dZ+GGIbl
	V4So/4X/5epDQkdjjwGxztJKT5BzxefYvvDglU/gfNgcjEMQ+5n/SZhq+1VP5CZ2ivUGMSPUKzL
	QiP5wG932a8DunEKt9XNX8BpnCLZrkFGOWY=
X-Received: by 2002:a05:600c:628f:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbeb88b99dmr26247605e9.8.1796376229195;
        Fri, 04 Dec 2026 01:23:49 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm143279705e9.10.2026.12.04.01.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:23:48 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v18 0/3] wifi: rtw88: channel switch in AP mode
Date: Fri,  4 Dec 2026 10:23:44 +0100
Message-ID: <20261204092347.2233531-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

An rtw88 AP cannot change its channel, as the driver does not announce
channel switch support. Patch 1 drops a second beacon fetch that steps
the countdown, patch 2 counts a switch down on the firmware's beacon
page, and patch 3 times the downloads from the TBTT.

With lockdep, v18 on the RTL8822BU and RTL8822CE switched 60 of 60
times as AP, and the RTL8822CE refused 3 of 3 switches with a station
up. A station in LPS calibrates after a switch in 3 to 68 ms instead of
up to 7.4 s.

v17 [4] ran on an RTL8821CU, RTL8822BU, RTL8822CU and RTL8822CE with
lockdep: stations followed 96 of 96 switches, and 240 AP switches gave
no lockdep report. On the RTL8822CU the calibration after a switch
keeps the AP silent for up to 1.7 s. Not tested: SDIO, WoWLAN with a
countdown.

v18:
- 2/3: check for NL80211_IFTYPE_AP in pre_channel_switch() (Ping-Ke)
- 2/3: leave LPS before the calibration after a channel change (Sashiko)
- shorter commit messages (Luka, Ping-Ke)
- 3/3: Reviewed-by from Luka; his v17 one on 2/3 not carried (LPS line)
- rebased on rtw-next

v17:
- 2/3: phy_calibration() runs after any channel change outside a scan
  and outside an off-channel period while an AP is up or a station is
  associated, so also for a count of 0 or 1, which mac80211 finalizes
  without a countdown, and on a station that follows the switch of its
  AP (Luka)
- 2/3: the switch_calibration op of v16 is gone; that the RTL8812A
  keeps the AGC tables of the band the AP started on is as in station
  mode (Ping-Ke)
- 2/3: the commit message says that the firmware repeats the beacon
  with the count of 1 on the new channel until mac80211 replaces it
- rebased on rtw-next, which has [2] and [3] now

v16:
- 2/3: after the retune, the RTL8822B, RTL8821C and RTL8822C run the
  IQK of the new channel through a switch_calibration op; the RTL8822C
  without GAPK and DPK, which keep the AP silent for 0.2 s over PCIe
  and up to 1.7 s over USB (Luka)
- 2/3: pre_channel_switch() refuses a switch while a second interface
  is up, as mac80211 would stop the AP at the end of the countdown
  (Luka)

v15:
- 2/3: the CSA state is in struct rtw_csa (Ping-Ke)
- 2/3: the countdown no longer starts again after a WoWLAN resume, as
  WoWLAN covers only a station interface and the restart was never
  tested (Ping-Ke); it still stops on suspend
- 3/3: Acked-by from Ping-Ke on v14, only the field names changed
- rebased on rtw-next

v14:
- 3/3: the margins scale with the beacon interval, a quarter of it up
  to 10 ms, instead of skipping intervals of 20 ms and less; no step
  runs less than 5 ms after a TBTT, past the TBTT hold time. The commit
  message says that counts repeat at short intervals over USB (Luka)
- dropped the comments that repeated the commit messages, reworded the
  commit messages
- rebased on v4 of [2]

v13:
- 2/3: beaconing that is enabled again keeps the retry of a failed
  count download, so an off-channel period after a failed download of
  the count of 1 no longer completes the switch before that count
  reached the firmware (Sashiko)
- 2/3: the declarations of rtw_get_rsvd_page_skb() in reverse xmas tree
  order
- rtw_core_check_sta_active(), which rtw_ops_stop_ap() uses for the
  refresh, no longer misses a station when an allocation fails; sent
  as the separate fix [3] (Luka, Ping-Ke)
- rebased on rtw-next (Luka)

v12:
- 2/3: a failed download of a count is repeated before the next step,
  and the switch completes only after the count of 1 reached the
  firmware (Luka). The work steps with the count that
  ieee80211_beacon_update_cntdwn() returns and no longer calls
  ieee80211_beacon_cntdwn_is_complete(), which warned when the AP
  stopped in between (Sashiko)
- 2/3: the work never clears csa_vif, and rtw_ops_stop_ap() downloads
  the page again whenever a station interface stays (Luka)
- 2/3: the countdown stops while beaconing is disabled, for an IBSS
  that is left or an off-channel period, and starts again when it is
  enabled with the switch still announced (Sashiko)
- 2/3: WoWLAN suspend keeps the interface of the countdown and resume
  starts it again, without iterating the interfaces (Luka)
- 2/3: a failed download of the replay after a hardware restart is
  repeated before the next step
- 3/3: each step reads the TSF after its download and the next one runs
  10 ms after the first TBTT at least 10 ms away; no step runs less than
  5 ms after or 10 ms before a TBTT, the one that finishes the switch
  included. A late step delays the switch instead of taking a count off
  the air (Luka)
- 3/3: the commit message says which count the first CSA beacon
  carries (Sashiko)
- 1/3: the commit message says why there is no Fixes tag and what
  mac80211 reports for the double fetch (Sashiko)
- rebased on patches 1-4 of [2]

v11:
- 2/3: the channel_switch_beacon op is gone, the BSS_CHANGED_BEACON
  path starts every countdown (Luka)
- 2/3: rtw_fw_csa_start() does nothing on a device that is not
  running
- 2/3: only the countdown work advances the count. The beacon of the
  reserved page is fetched as a template while a switch is announced,
  so the replay after a firmware recovery and the page of the WoWLAN
  firmware repeat the count that is on the air
- 2/3: an AP that stops in its countdown downloads the reserved page
  again if a station interface stays behind; the downloads the
  countdown held back were lost for it
- 3/3: the first download shares the branch of a late one, and the
  comment says what the branch catches (Luka)
- the beacon interval that stays at 100 TU on the air is fixed by a
  separate patch (Luka)
- rebased on rtw-next

v10:
- 2/3: rtw_core_stop() clears csa_vif and cancels the countdown work
  again once it has the mutex back, for a switch started while the
  mutex was dropped (Luka)
- 3/3: the first count is downloaded by the countdown work, 10 ms
  after the next TBTT, and no longer when mac80211 changes the beacon.
  My reply on v9 said v10 only drops the back-off; that is not enough
  on the RTL8822CE, where a TBTT shortly before the download sends no
  beacon and the next one stays out too, so a count of 2 went out
  without a CSA beacon (Luka). The switch completes up to one beacon
  interval later. Ping-Ke's Acked-by and Luka's Reviewed-by are
  dropped for the changed code
- rebased on rtw-next

v9:
- 2/3: the countdown starts again after a WoWLAN resume that worked,
  which mac80211 follows with no replay (Luka); Ping-Ke's Acked-by is
  dropped for the new code
- 3/3: Acked-by from Ping-Ke on v8, Reviewed-by from Luka
- an IBSS left during its countdown and joined again kept csa_active;
  that is mac80211's, fixed by a separate patch [1] (Luka)

v8:
- 2/3: Acked-by from Ping-Ke
- 3/3: the TSF read retries once instead of looping, rtw_fw_csa_queue()
  reads the TSF once also on start, the port 0 comment is gone, empty
  lines where asked (Ping-Ke)

v7:
- new patch 3: the countdown downloads are timed from the TSF, 10 ms
  after each TBTT, so a download that runs late by less than a beacon
  interval still reaches the firmware before the next beacon; one
  later than that is followed by its successor at once. Ping-Ke's
  question on v6: with the absolute due time a late download and its
  successor could land in one beacon period and leave a count out of
  the air
- patch 3 takes a TBTT within the margin before the start as the one
  that sent the countdown template: a TBTT between the template
  download and the first TSF read made the stations see one count
  twice
- patch 2 keeps csa_vif until the beacon after the switch: a TIM
  update before it fetched one beacon past count 1 and hit the WARN
  in ieee80211_beacon_update_cntdwn()
- rebased on rtw-next

v6:
- the wiphy work patch of v5 is gone: the countdown work is an
  ieee80211 delayed work and csa_vif is driver state, both under the
  driver mutex, so rtw88 takes no wiphy lock anywhere (Ping-Ke)
- rtw_core_stop() cancels the countdown work and clears csa_vif, which
  covers the IPS path and the firmware recovery; the wiphy_lock() in
  the recovery work is gone (Ping-Ke)
- the BSS_CHANGED_BEACON path says why it starts the countdown, the
  replay after a hardware restart, and stops it when the beacon comes
  back without a switch announced (Ping-Ke)
- the downloads are paced from the first one with an absolute due
  time. Queued after each download, they drifted by about 10 ms per
  beacon interval on the ordered mac80211 workqueue; on a count of 50
  the AP switched half a second after its station had, and the
  station re-associated

v5:
- 2/3 is new: update_beacon_work becomes a wiphy work, so that it can
  look at the channel switch state under the wiphy lock; it checks
  RTW_FLAG_RUNNING instead of being cancelled in rtw_core_stop(), which
  runs without the wiphy lock on the IPS path (Ping-Ke); reverted in v6
- 3/3: rtw_fw_csa_active/start/stop() assert the wiphy lock (Ping-Ke);
  reverted in v6, they assert the driver mutex
- 3/3: hw_scan() takes the mutex with guard() (Ping-Ke)
- 3/3: a comment on the association download names the STA+AP
  combination it skips the download for (Ping-Ke)
- the whole set ran on a PROVE_LOCKING kernel without a lockdep report:
  switches with counts 1 to 100, hostapd stopped and restarted during
  a countdown, scans during a countdown, a firmware crash during a
  countdown, three stop/idle/start cycles, IBSS, 50 switches with a
  station attached, and on the RTL8822CU a station interface
  associating while the AP interface counted down

v4:
- 1/2: Reviewed-by from Luka
- 2/2: the countdown work is back in the device, initialised once,
  with csa_vif naming the interface; no interface iteration and no
  lookup through the reserved page any more (Ping-Ke)
- 2/2: the countdown is cancelled before a firmware recovery restarts
  the hardware, instead of guarding the work with flags (Ping-Ke)
- 2/2: the page download on association skips a running countdown,
  like the TIM update and the PG backup (Luka)
- 2/2: the scan refusal comes before the scan offload test, so that
  firmware without scan offload does not fall back to a software scan
  during a countdown (Luka)

v3:
- 1/2: the beacon out-pointer is initialised in the caller (Luka)
- 2/2: the countdown work lives in the interface, remove_interface
  cancels it unconditionally, the queue wrapper and the comments are
  gone (Ping-Ke)
- 2/2: the TIM update and the PG backup on set_key skip the page
  download while a switch is announced; every beacon fetch advances
  the countdown (Luka)
- 2/2: the commit message names the refused hardware scan (Ping-Ke)

v2:
- 2/2: a hardware scan is refused while a switch is announced
- the rtw89 mention is gone from the cover

[1] https://lore.kernel.org/linux-wireless/20261025193615.1123718-1-mehmet.fide@gmail.com/
[2] https://lore.kernel.org/linux-wireless/20261121191528.591334-1-mehmet.fide@gmail.com/
[3] https://lore.kernel.org/linux-wireless/20261118104738.2020747-1-mehmet.fide@gmail.com/
[4] https://lore.kernel.org/linux-wireless/20261203184700.3636262-1-mehmet.fide@gmail.com/

Mehmet Fide (3):
  wifi: rtw88: download the beacon the reserved page was built with
  wifi: rtw88: support channel switch in AP mode
  wifi: rtw88: time the countdown downloads from the TBTT

 drivers/net/wireless/realtek/rtw88/fw.c       | 184 ++++++++++++++++--
 drivers/net/wireless/realtek/rtw88/fw.h       |   5 +
 drivers/net/wireless/realtek/rtw88/mac80211.c |  63 +++++-
 drivers/net/wireless/realtek/rtw88/main.c     |   9 +-
 drivers/net/wireless/realtek/rtw88/main.h     |   8 +
 drivers/net/wireless/realtek/rtw88/reg.h      |   1 +
 6 files changed, 244 insertions(+), 26 deletions(-)


base-commit: 502a82be9995bfb157118e62ab920c5633df5eb3
-- 
2.56.0

