Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323623;
	b=fpqs/kJmlOpvnEaPp5xhvBV6wtjIbXyNnsXFMF+aATeVatUvtKCnYPL85B7kW8gR376w
	 3wmInvx9boFOkQ8q4SgqrTIf24Z6PPrdcr+j+rHKFIHDffMElEPTXshZJL4KU4rOSSHIW
	 h/VtJGiis13xqO093V+0SYaOrlWVmu5BxwPPk6wbbPe/ZGAo5dAkmGjTQY0WfMfK3vO12
	 +h4o02KlsyXjYUEHKN7hs59/MFJpsXhDUPZwkbeGsB+8M7qgnb927nUwk7RK3hrasw7bH
	 b322ozqOYJyJDRASM9PgCoYDZNu7epXQ+cp9ETItTXYqmGMgoAE9wqqrrXItM4r7dQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mV9nbZufRWlGCP9Q928jY/r6/X6uYEEj7+VdePBKG6I=;
	b=r3s7WkgVttR1wus5Yy/10LkgGMhIqumMffP1x49NwjjrRyUVK+S/AHRC9Qpo7MJ8/LG1
	 hQsK3nbALtySinBNXOp/yTwcIwoIq982e2pVfJeA8zSmlMmtvxFrh9C6kr6rggFzZ93aR
	 Mgstg4mRUXzBxj5ozBld2qeygupC/nW8GvXgD/8r4GpgEBHhmV4ue4r/XKSwGtM6VfoQR
	 ZnGLZQdpjChBIEUr3kyemCABoHresEggGMh5FjSo15OG4BLgu19Fcc8TAg1bDAGK6SbLW
	 OFBv6Xue4EJZmj9OhZa/m4z/8GydopvOzXJ3hjs3iBKnD6RplwM+15VtvY9nuYR1dQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPVxirau;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4671D606A332
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 18:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4671D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPVxirau
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so97309f8f.2
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 10:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323622; x=1796928422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mV9nbZufRWlGCP9Q928jY/r6/X6uYEEj7+VdePBKG6I=;
        b=fPVxirauv+dHcYuplKuz+3LuQtEX7JA5CjDnNJ/X/o1YF9k7JRu945bCimz18LiCKm
         o2OC+mxJbLq2syqmNdGsjljqoWQTpc1xb0c/O7eA32E8scMP+58IxGr/TB0H+QUurmIn
         OwGi4f3ouGeHaMXkAXFbvr2XDFBTprtUpXxfE3+fMEgsHUAl12cFQaw22oNrxLHyLkIk
         UcJuf2gNB5swN+4U5Hll9alGIJgxoI5dJGPkoIq/D1YdvFBz2BIX3IVtj4FjkX7Vh4hz
         rtP3BkmUq6NrMyG8k/2xB255X9UQmDfrIMLbeoZndvqVq9orWcTCYnwO/rN6vr3EPyFc
         BB2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323622; x=1796928422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mV9nbZufRWlGCP9Q928jY/r6/X6uYEEj7+VdePBKG6I=;
        b=M6V2O6itwzDgO50rMMk95+XO35wo9bnt3amVG+ecN5AnB+6o+lRbCTXq3fRT5GUAJq
         QLu28hv/YcY8w7WGkGm3bSbCuzrrVvgXNtnee+bwx/uO7M1zy7Nl+Xy9GkxWLYqz9RfS
         gECu3X/7JtEvqQNFNhiS0Hl6dHVWLqiSmA/P+MPcA06uoELUJcxVgdn1XpboMWjbmMFQ
         fQbV8OForaatxLm+k8QHULXRVTsNlvyHWAJ3qTazRlWDB9F/Z6/fCtBUhdVtGCe0nU6H
         7MfSU79Bfwnyd+TXSHn4+Z80psZITX5OpZ5ot9L5m0EwmTlsWf7M0qy1+pCMDnwixJ+H
         g5lw==
X-Forwarded-Encrypted: i=1; AL+hErEGLJRjNcHP6NPBhciuZs8Z8iFd19fzWgF3NvVkFEJradqpzLJk2X/aXld3js7WxiPNCvVkbVaq4mTcxqb8Jw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+s8VG0HbKk7Et1YUQUP/tQxXbtp8oTNkgHdRApdcbMqjjeebzv
	fB+pBrbl3cuezI6ViCC/s3gXf3BB4sbh8/Fs+lQnE2WRFHHBbMQHAoxv
X-Gm-Gg: AZFdTZejyWiKKsKU2RM4kUXZVGT0yiDSK26xJKxaWyBWssEy8Hyvql/sJKFSd7jUGUh
	a1T5c0mWk2GEEHOSaIDQHQJlVXZteaDyIY+ZeITR/uyvqvsJ//Q7/eRRZxvULyhiDbQPAkI9J9b
	eKrdHiD50Iu8owjKM2CtCd2YbY+olekfQdz94Ou4ZXvMCgHUafZ1YTDkrdRSECN+akLREKUAflK
	zvIauqExVy67qj7bGpjuMXVAw5Xx9X03ibLY31go6lX7b1MoIGz3WgzI51biAVj4nAujyWUoOkv
	XLqOvAs9hUbMnI8j58PdL0FZRAsc/zqoVUwHNTJaplpz4ITljToOXSjUrXoB1/lK6+uNukOWu20
	JbYNnTbk3ih/wyaTl2zy3NZGhV9m/oMqieTEdkXci/0cvW2iwMJcLus02Vvaz3G6GXSuuiWpiK1
	Z0G9YX0TtTkk98Ln0cbeCBJKdFkSqIiZu+jRVF6Oxgb//iLSFdRjeUwItuSukwvmF3pv72nwiy0
	xImk5UOFJ3dct9JqxPR3PaCBK2UTmPiCV6/aKxhWYdMYRJ8/uMNkbSOVPWDBFDGK79HQmUVx+to
	ZbdRg/HRYCStEc+x8wSv3j1ZzOAcuTQ7VV0=
X-Received: by 2002:a05:600c:848d:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bb8880fd0amr869521955e9.16.1796323621528;
        Thu, 03 Dec 2026 10:47:01 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm868004f8f.12.2026.12.03.10.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:47:00 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v17 0/3] wifi: rtw88: channel switch in AP mode
Date: Thu,  3 Dec 2026 19:46:57 +0100
Message-ID: <20261203184700.3636262-1-mehmet.fide@gmail.com>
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

An rtw88 AP cannot change its channel: the driver does not announce
channel switch support, so hostapd's CHAN_SWITCH is refused and the
only way is to tear the AP down. The series fixes the beacon download
the reserved page build makes twice, counts a switch down on top of
the firmware's beacon page, and times the countdown downloads from the
TBTT so that every count goes out on the air. A channel change outside
a scan and outside an off-channel period runs the calibration of the
new channel while an AP is up or a station is associated, as starting
the AP and associating do. A switch is refused while a second interface
is up.

v17 was tested as modules on an rtw-next 04c998418722 kernel with
lockdep, on an RTL8821CU, an RTL8822BU, an RTL8822CU and an RTL8822CE,
with hostapd, in two rounds:

- with a count of 1 and of 5, the AP calibrated after the switch on
  all four on both bands
- an RTL8822CE, an RTL8821CU and an RTL8822CU as station of an
  RTL8822BU AP, and an RTL8822BU as station of an RTL8822CE AP,
  followed 96 of 96 switches without reconnecting, and the station and
  the AP calibrated after each. A scan ran no calibration
- a station sent off its channel for 200 ms, 40 times: no calibration
  off the channel, one on the way back, no disconnect
- 240 switches of the four as AP with counts 2, 5 and 10 and a station
  associated, without a lockdep report
- the calibration of the new channel takes 1.3 to 1.7 s on the
  RTL8822CU, where the driver runs GAPK and DPK over USB; a ping through
  the AP stops for up to 1.8 s and the station stays associated. It
  takes 0.2 s on the RTL8822CE and about 25 ms on the RTL8822BU and
  RTL8821CU

The countdown is unchanged since v15 [4], which ran 300 switches, the
short beacon intervals and the fault tests, and a Colibri VF50 with
an RTL8822BU. The refusal while a second interface is up is unchanged
since v16, which refused 3 of 3 switches with a station associated on
the same RTL8822CE. SDIO was not tested, and PCIe only on the
RTL8822CE.

In IBSS a countdown leaves more beacons off the air on a busy channel,
because rtw_fw_write_data_rsvd_page() turns the beacon function off for
the download. Not run: Windows stations, and WoWLAN with a countdown.
Patch 1 changed only in its commit message and comments since v6.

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
[4] https://lore.kernel.org/linux-wireless/20261128071858.42275-1-mehmet.fide@gmail.com/

Mehmet Fide (3):
  wifi: rtw88: download the beacon the reserved page was built with
  wifi: rtw88: support channel switch in AP mode
  wifi: rtw88: time the countdown downloads from the TBTT

 drivers/net/wireless/realtek/rtw88/fw.c       | 184 ++++++++++++++++--
 drivers/net/wireless/realtek/rtw88/fw.h       |   5 +
 drivers/net/wireless/realtek/rtw88/mac80211.c |  61 +++++-
 drivers/net/wireless/realtek/rtw88/main.c     |   9 +-
 drivers/net/wireless/realtek/rtw88/main.h     |   8 +
 drivers/net/wireless/realtek/rtw88/reg.h      |   1 +
 6 files changed, 242 insertions(+), 26 deletions(-)


base-commit: f496c65cc2870f2342ff37736dd31d0748588c72
-- 
2.56.0

