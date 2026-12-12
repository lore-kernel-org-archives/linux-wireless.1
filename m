Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797041355;
	b=dgcVTy3iP8iCxcCqU305eKoHuJcsRESPsPiluMGH2DgbxUGn+3VWIjLXegshTiulXFas
	 bDKpdtjsfGTK8l/X1oxocdGpEUXKYhfj7Pq/MpOb/GlUZtNBqVkAJmoUFeAI54SvhWknv
	 vtQ5XE+CPQQga4u/O6Gr3Gb95j9I0gWjqrK4XblXAd3fuYdQ9UFqPzMTI2+t9zSuig4FF
	 l/rI16cudXCOwc2dBp8GcHcXd2j1qjkF9QuqXVLtc3zCP7Nj16Kb4lijdo6Sj4BUUUUtl
	 eH23dkc3yKjcCdvdA5cy1OdiXZUsK4MafkBtZtSr93+VNAtkBAvBNiP+N17lJ8ukgxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=IAeJ4HbPlw4PKmqned68iifZrp7c8OZHrgHxlNKq8XQ=;
	b=FBMXJJH8MtpZ8blREypdmE4OEGa8/N9rC2usGI0juy4NOB5yWnhMiTZLr9+boA6HVvPX
	 l6KTv8R9Kx1exopanHHr++HVxhc8sTZS3Zq7v1SukPWhdK2RVabzMo/78L0ns/fPDxSqH
	 qr9ba0Iae0kBnGt7fv2XciGe+QVok9278Gtx7yK3pend+Ci+PiiqeH175oznQC/xRMZN+
	 QLB3NgMfageJqzMpA6yOKrlXOi/gXt4jl+FimFiU2cJmxtFFrN1zIDqubrvR5Bu2s986C
	 4Ab3XJDHUDEKyhzFYH5FK5+GdEyJ7xPYKfij3teh2N6uYFnb7N4CTDKcBwwSSkdwXgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQCw0zNw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A295E606A330
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 02:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A295E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQCw0zNw
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so795207a12.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 18:09:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797041354; cv=none;
        d=google.com; s=arc-20260327;
        b=pHHS+TtiMPqzmy6C2WscBAcVh8wGFDklMhFLCEroYKysch6Pi+GvFJfR/atNrDg2bG
         ywddwHtSRQ9w9mGLwGL7YrfUzVlU1DE4TEviOuW8Llca0NlRynr4CdbL1US0z7iUiMyS
         tGsVia5HFBHp2G2Wy5K3hP4dSc2o079rQXoVQZfJqVVqGAEiY0ixsKJj1VM07WLOyqxq
         a84R0xDHVjrMYdLx63RsY/5T23GCIR5+7SmZCUsukhkDTsju6s5UxEIBIZ7GOv79NZQI
         Osv6ZukFiucKfMBWNskpq6bq1RCXylVXIxyWyrJ/Z45DwL/8wwnEXCCjP12ruwpMOi3A
         lFOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IAeJ4HbPlw4PKmqned68iifZrp7c8OZHrgHxlNKq8XQ=;
        fh=9WldBRlRtbXZDyFR8AAB0r3m1QxMTnrA0PJPmHd+ThE=;
        b=P5V7dBe1m4BjXea0uLQTgzprULOyWqXy+8WSpLV5LGiUGMa1hGM8uAYJl5dORY61mX
         ixKPXlPxR+WRxdo7mynqOUrSs49Dht+ByMm7BqM612EmZ2SXUPX9095zPep/tYNWAUz6
         di/GITb18ZXaQSOec2pjOMeyD/nCKysDx3Xw4EEmPKO0elJTfk6XPGheXy/8e5MrkOiV
         u7Tm6ZtEupNDKolP/KUL4TEx3tNljXDwvSCIwkTg/uTGxjLhVl+BOQIauFSR40zj+rNq
         jKqml158L4HkrHY7fzGLKkZoxql7rcubQd7MRUqrNckUZUh6KVc6+EFAPK5u5QzvfPk+
         bfFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041354; x=1797646154; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAeJ4HbPlw4PKmqned68iifZrp7c8OZHrgHxlNKq8XQ=;
        b=FQCw0zNwmgCyqhCdrRgkRP9zCqa/xJYr1u9XLYmHmCbYjE2V9eKa4sSQ1A71aPkcXT
         H7pnaJf0TFwO/DYJxV6AWhjROBoV5hu0WtrYrjsJuGZiIQaHr4ivI+UElDLCqLNOWN0P
         /os60Fy5y6SyH0SWr2V0MoRQHSAJLC/9pKFjitcgEXf8HQ2kgd3W8ncy1naG+Bb601XO
         2S54lX9PokntFQ2opmvKwEpjUAfgyiQ1YseeVX1LwaE+K2cE5XnGIPbx1rLyV5jApQda
         6pmOm5ixHuK2B+2L/I7RadLA0zqF+b6mZuXcgPG1nj+0bejkr7TNghG+p2JVMtDV/x2x
         L/8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041354; x=1797646154;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IAeJ4HbPlw4PKmqned68iifZrp7c8OZHrgHxlNKq8XQ=;
        b=nnM3JyTurBeoaU2fng2NGhRSbQSySWe4e+J2bxW5sCx8DSIvau4jhvEl8pE/i9XIJW
         cupQFDOMXml32zEuF+zmJrE1sG+66lhDW2jrCNunORQ8AHTNozWl11snQb5f7TPFrAXV
         4cKTZXIACg+wQttGw5qVu2XWeRuHhhCcVdOfL72NwpRZrVK5O8ZgTxijLQpciqgv5yJQ
         uNn/9bno/wz3ZMp8/q2vU2NvL8lVNZ5wUuEKHhUZcw9zVGI1TmE/MWdfVJDH/HtSsQWY
         xHK3s2fuWmL0yDH+d+tGkytwuWbkwT8/Ek0C67j5fc1eWmPJkcAQc6DiGs9sVloDCxdj
         iCEg==
X-Gm-Message-State: AB4q+uHtJT0wydgMbyZesjIrYcTNuDzL5Kjo5WzVmUCVvIijZqlAtal+
	VcxW/tFsIeqRujpUKF7hCXFXs92V1QjefBzv3JZeT/DVPMmRZlUeU7hOMOjg/W6bD/ULxDmjPv7
	0JXuimFO01cwPRtUAElcoUYwjPFGHH3tdHxNDtXZknQ==
X-Gm-Gg: AZFdTZfogDmleZTrKQDka8QxwCoJojsuqZoco/07LLcmh2kRlfnD8S5BCBDHMrmpG5x
	e9kY3lRGRCP487H+Ki8xj6hjV0fFRhIgVJtY9JQm3NEKFaUnf8yxxDm6Vy4ESsoohSYA4YTsREd
	EkZgMLBc9KQPum/5wrWL3R7w+W2bK3wb0SiOqMXoSZ3d8BsGrYdlpMYBcmPfOfk24cpbB+nu5uW
	AMLYbvCwHl5NpSLQolrg7Vz5rt3P3iGeAuEixu6F5QzYIIo7slxBzk78lyI7dOhNapwSIT5ptQi
	qr+vs3owtT9T8CoAztvmsqjYEjGz+ZonmNvC7rp+YZ6+gnoYMjZAy4y0PKRM+B/MDEHJ6mrWAeS
	R5Zz+41MOJefW6tVm4dUeEdGueOPg4YJvIVauwFmFfcnAG280wpay0vwFy8rdQoc7cJsS9glopi
	RE18KhL66qhC4ltYYnlQewVUmpDgc=
X-Received: by 2002:a17:90b:5291:b0:3b3:a9a4:a60e with SMTP id
 98e67ed59e1d1-3b8ba8351abmr4112693a91.25.1797041353761; Fri, 11 Dec 2026
 18:09:13 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Saathvikr <bicoll638@gmail.com>
Date: Sat, 12 Dec 2026 07:39:02 +0530
X-Gm-Features: Aa3M54olE7H_8O9vUYvdDGO6SkL5O3lOZy958sTb-YrZzJWmNSmLjkjZGJs4I-o
Message-ID: <CAKwd_0xXQ3yTBKQosVcvY-XsWLXQnAs7WObR5k6gqbAuaN-6KQ@mail.gmail.com>
Subject: RTL8851BE 5 GHz Wi-Fi chops during A2DP; coex falls from WL_5G/FDD to FREERUN
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com
Content-Type: text/plain; charset="UTF-8"

Hi,

On an RTL8851BE (rtw89_8851be), Wi-Fi on 5 GHz repeatedly loses
beacons and drops whenever Bluetooth A2DP audio is playing.
Freezing the coex policy via debugfs (btc_manual) while it is in
the WL_5G/FDD state stops the problem completely.

== Hardware / software ==

Chip:      RTL8851BE PCIe 802.11ax (AzureWave subsystem, 1x1)

Kernel:    7.8.3-1-cachyos (CachyOS kernel; earlier tests on the
           CachyOS LTS kernel and a 7.4 rc showed the same)
Driver:    in-kernel rtw89_8851be

WL FW:     rtw89/rtw8851b_fw-1.bin, 0.29.41.5 (4bd6ebac)
BT FW:     rtl_bt/rtl8851bu_fw.bin, version 0x048ad230
Distro:    CachyOS, linux-firmware <version>
AP:        Samsung (One UI) phone hotspot, 5 GHz ch 149 / 80 MHz,
           WPA3; 2.4 GHz ch 1 also tested
BT audio:  Boult Audio Q, A2DP

== Symptoms (5 GHz) ==

With A2DP audio playing:

  wpa_supplicant: CTRL-EVENT-BEACON-LOSS (several)
  wpa_supplicant: CTRL-EVENT-DISCONNECTED reason=4
                  locally_generated=1
  kernel: wlan0: authentication/association ... timed out
  (reconnect, then the cycle repeats every ~20-60 s)

Signal is strong (-30 to -41 dBm). With Bluetooth off, or connected
but not streaming, Wi-Fi is stable. Independent of application
(YouTube Music, YouTube, Spotify) and window manager. dmesg shows
no rtw89 errors or firmware crash.

== btc_info comparison ==

5 GHz, BT connected, no audio:
  action:WL_5G()  ant_path:FDD  gnt_wl:HW-1/gnt_bt:HW-1
  profile:None (A2DP_active:Y flag set, stream open but silent)

5 GHz, A2DP audio playing (Wi-Fi chops):
  action:FREERUN()  ant_path:FREERUN  policy_type:0
  gnt_wl:SW-1/gnt_bt:SW-1  profile:A2DP

2.4 GHz ch 1 no audio and A2DP playing
(Wi-Fi stable in both):
  action:FREERUN()  ant_path:FREERUN  gnt_wl:SW-1/gnt_bt:SW-1
  (profile:None/A2DP_active:N idle; profile:A2DP when playing)

So the same FREERUN state with software-forced grants is stable on
2.4 GHz, but on 5 GHz the policy leaves WL_5G/FDD for FREERUN when
A2DP data starts, and that is when Wi-Fi breaks.

Also in btc_info:
  Coex:9.24.1, WL_FW_coex:7.9.0 (Match, desired:6.0.0),
  BT_FW_coex:0 (Mismatch, desired:7), BT_FW:0x0(patch)
  ant_iso:10, ant_pg:2, 3rd_coex:0, dbcc:0, tx_num:1, rx_num:1

Several btc_info samples during A2DP on 5 GHz also showed
action:WL_OFF / reason:NTFY_POWEROFF. NetworkManager randomizes
the MAC on rescan after each failure, which cycles the interface,
so I believe this is a consequence of the drops, not a cause.

== Workaround ==

With the link on 5 GHz and btc_info showing action:WL_5G:

  echo 1 > /sys/kernel/debug/ieee80211/phy0/rtw89/btc_manual

Afterwards, A2DP playback no longer disturbs Wi-Fi (continuous
ping, several minutes). echo 0 restores normal behaviour. I do not
know exactly what btc_manual does internally; I am reporting only
the observed effect.

== Questions ==

1. Is it intended that the policy moves to FREERUN on 5 GHz when
   A2DP starts, given ant_path/ant_iso "dedicated"? That state
   appears to be fine on 2.4 GHz but not on 5 GHz on this board.
2. Is BT_FW_coex:0 / Mismatch expected with btrtl-loaded firmware?

I can test patches, bisect, or provide more data (full btc_info
dumps, iw station stats, fw_log). Full dumps are below.


Here's my output for btc_info (made sure it was for 10 seconds to
detect any anomalies)

--- btc_info, 5 GHz, no audio ---
[root@Swen swen]# for i in 1 2 3 4 5; do grep -E
"action:|type:|A2DP|gnt_status|dm_steps"
/sys/kernel/debug/ieee80211/phy0/rtw89/btc_info; echo ---; sleep 2;
done
#At Idle
 [hw_info]       : cv:1, rfe_type:0x2, ant_iso:10, ant_pg:2,
3rd_coex:0, dbcc:0, tx_num:1, rx_num:1
 [profile]       : profile:None, multi-link:N, role:Master,
ble-connect:N, CQDDR:N, A2DP_active:N, PAN_active:N
 [bt_info]       : raw_data[01 00 cd 00 00 20] (type:reply/cnt:3749/same:325)
 [status]        : type:dedicated, reason:UPDATE_BT_INFO(),
action:WL_5G(), ant_path:FDD, init_mode:NORMAL, run_cnt:5064
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [tdma_policy]   : type:0, rx_flow_ctrl:0, txflctrl:0, bind:1,
leak_n:0, ext_ctrl:0, policy_type:2
 [gnt_status]    : pta_owner:WL, phy-0[gnt_wl:SW-1/gnt_bt:HW-0],
polut_type:NONEphy-1[gnt_wl:SW-1/gnt_bt:HW-0]
 [mailbox]       : send_ok:412, send_fail:0, recv:330,
A2DP_empty:0(stop:0, tx:0, ack:0, nack:0)
---
 [hw_info]       : cv:1, rfe_type:0x2, ant_iso:10, ant_pg:2,
3rd_coex:0, dbcc:0, tx_num:1, rx_num:1
 [profile]       : profile:None, multi-link:N, role:Master,
ble-connect:N, CQDDR:N, A2DP_active:N, PAN_active:N
 [bt_info]       : raw_data[01 00 cc 00 00 20] (type:reply/cnt:3750/same:325)
 [status]        : type:dedicated, reason:UPDATE_BT_INFO(),
action:WL_5G(), ant_path:FDD, init_mode:NORMAL, run_cnt:5065
 [dm_steps]      : -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [tdma_policy]   : type:0, rx_flow_ctrl:0, txflctrl:0, bind:1,
leak_n:0, ext_ctrl:0, policy_type:2
 [gnt_status]    : pta_owner:WL, phy-0[gnt_wl:SW-1/gnt_bt:HW-0],
polut_type:NONEphy-1[gnt_wl:SW-1/gnt_bt:HW-0]
 [mailbox]       : send_ok:417, send_fail:0, recv:334,
A2DP_empty:0(stop:0, tx:0, ack:0, nack:0)
---
 [hw_info]       : cv:1, rfe_type:0x2, ant_iso:10, ant_pg:2,
3rd_coex:0, dbcc:0, tx_num:1, rx_num:1
 [profile]       : profile:None, multi-link:N, role:Master,
ble-connect:N, CQDDR:N, A2DP_active:N, PAN_active:N
 [bt_info]       : raw_data[01 00 cd 00 00 20] (type:reply/cnt:3751/same:325)
 [status]        : type:dedicated, reason:UPDATE_BT_INFO(),
action:WL_5G(), ant_path:FDD, init_mode:NORMAL, run_cnt:5066
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [tdma_policy]   : type:0, rx_flow_ctrl:0, txflctrl:0, bind:1,
leak_n:0, ext_ctrl:0, policy_type:2
 [gnt_status]    : pta_owner:WL, phy-0[gnt_wl:SW-1/gnt_bt:HW-0],
polut_type:NONEphy-1[gnt_wl:SW-1/gnt_bt:HW-0]
 [mailbox]       : send_ok:422, send_fail:0, recv:338,
A2DP_empty:0(stop:0, tx:0, ack:0, nack:0)
---
 [hw_info]       : cv:1, rfe_type:0x2, ant_iso:10, ant_pg:2,
3rd_coex:0, dbcc:0, tx_num:1, rx_num:1
 [profile]       : profile:None, multi-link:N, role:Master,
ble-connect:N, CQDDR:N, A2DP_active:N, PAN_active:N
 [bt_info]       : raw_data[01 00 cc 00 00 20] (type:reply/cnt:3752/same:325)
 [status]        : type:dedicated, reason:UPDATE_BT_INFO(),
action:WL_5G(), ant_path:FDD, init_mode:NORMAL, run_cnt:5067
 [dm_steps]      : -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [tdma_policy]   : type:0, rx_flow_ctrl:0, txflctrl:0, bind:1,
leak_n:0, ext_ctrl:0, policy_type:2
 [gnt_status]    : pta_owner:WL, phy-0[gnt_wl:SW-1/gnt_bt:HW-0],
polut_type:NONEphy-1[gnt_wl:SW-1/gnt_bt:HW-0]
 [mailbox]       : send_ok:427, send_fail:0, recv:342,
A2DP_empty:0(stop:0, tx:0, ack:0, nack:0)
---
 [hw_info]       : cv:1, rfe_type:0x2, ant_iso:10, ant_pg:2,
3rd_coex:0, dbcc:0, tx_num:1, rx_num:1
 [profile]       : profile:None, multi-link:N, role:Master,
ble-connect:N, CQDDR:N, A2DP_active:N, PAN_active:N
 [bt_info]       : raw_data[01 00 cc 00 00 20] (type:reply/cnt:3753/same:326)
 [status]        : type:dedicated, reason:UPDATE_BT_INFO(),
action:WL_5G(), ant_path:FDD, init_mode:NORMAL, run_cnt:5067
 [dm_steps]      : -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> NTFY_WL_STA         -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [dm_steps]      : -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
     -> UPDATE_BT_INFO      -> WL_5G          -> OFF_EQ0
 [tdma_policy]   : type:0, rx_flow_ctrl:0, txflctrl:0, bind:1,
leak_n:0, ext_ctrl:0, policy_type:2
 [gnt_status]    : pta_owner:WL, phy-0[gnt_wl:SW-1/gnt_bt:HW-0],
polut_type:NONEphy-1[gnt_wl:SW-1/gnt_bt:HW-0]
 [mailbox]       : send_ok:432, send_fail:0, recv:346,
A2DP_empty:0(stop:0, tx:0, ack:0, nack:0)
================================================================================
--- btc_info, 5 GHz, A2DP playing ---
[root@Swen swen]# for i in 1 2 3 4 5; do grep -E
"action:|type:|A2DP|gnt_status|dm_steps"
/sys/kernel/debug/ieee80211/phy0/rtw89/btc_info; echo ---; sleep 2;
done

 [hw_info]       : cv:1, rfe_type:0x2, ant_iso:10, ant_pg:2,
3rd_coex:0, dbcc:0, tx_num:1, rx_num:1
 [profile]       : profile:A2DP, multi-link:N, role:Master,
ble-connect:N, CQDDR:N, A2DP_active:Y, PAN_active:N
 [A2DP]          : type:Legacy, bit-pool:0, flush-time:0, vid:0x0,
Dev-name:0x0, sut_pwr:0, golden-rx:0
 [bt_info]       : raw_data[49 01 cc 00 04 00] (type:auto/cnt:3820/same:332)
 [status]        : type:dedicated, reason:NTFY_POWEROFF(),
action:WL_OFF(), ant_path:WOFF, init_mode:NORMAL, run_cnt:5357
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO-> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO-> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO-> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
NTFY_SWBAND  -> FREERUN             -> OFF_BT         ->
NTFY_SCAN_FINISH
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
NTFY_RADIO_STATE-> WL_OFF              -> OFF_EQ0        ->
NTFY_POWEROFF
 [tdma_policy]   : type:0, rx_flow_ctrl:0, txflctrl:0, bind:1,
leak_n:0, ext_ctrl:0, policy_type:2
 [gnt_status]    : pta_owner:BT, phy-0[gnt_wl:HW-0/gnt_bt:SW-1],
polut_type:NONEphy-1[gnt_wl:HW-0/gnt_bt:SW-1]
---
 [hw_info]       : cv:1, rfe_type:0x2, ant_iso:10, ant_pg:2,
3rd_coex:0, dbcc:0, tx_num:1, rx_num:1
 [profile]       : profile:A2DP, multi-link:N, role:Master,
ble-connect:N, CQDDR:N, A2DP_active:Y, PAN_active:N
 [A2DP]          : type:Legacy, bit-pool:0, flush-time:0, vid:0x0,
Dev-name:0x0, sut_pwr:0, golden-rx:0
 [bt_info]       : raw_data[49 01 cc 00 04 00] (type:auto/cnt:3820/same:332)
 [status]        : type:dedicated, reason:NTFY_POWEROFF(),
action:WL_OFF(), ant_path:WOFF, init_mode:NORMAL, run_cnt:5357
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO-> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO-> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO-> FREERUN             -> OFF_BT         ->
UPDATE_BT_INFO
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
NTFY_SWBAND  -> FREERUN             -> OFF_BT         ->
NTFY_SCAN_FINISH
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
NTFY_RADIO_STATE-> WL_OFF              -> OFF_EQ0        ->
NTFY_POWEROFF
 [tdma_policy]   : type:0, rx_flow_ctrl:0, txflctrl:0, bind:1,
leak_n:0, ext_ctrl:0, policy_type:2
 [gnt_status]    : pta_owner:BT, phy-0[gnt_wl:HW-0/gnt_bt:SW-1],
polut_type:NONEphy-1[gnt_wl:HW-0/gnt_bt:SW-1]
---
 [hw_info]       : cv:1, rfe_type:0x2, ant_iso:10, ant_pg:2,
3rd_coex:0, dbcc:0, tx_num:1, rx_num:1
 [profile]       : profile:A2DP, multi-link:N, role:Master,
ble-connect:N, CQDDR:N, A2DP_active:Y, PAN_active:N
 [A2DP]          : type:Legacy, bit-pool:0, flush-time:0, vid:0x0,
Dev-name:0x0, sut_pwr:0, golden-rx:0
 [bt_info]       : raw_data[49 01 cc 00 04 00] (type:auto/cnt:3820/same:332)
 [status]        : type:dedicated, reason:UPDATE_BT_SCBD(),
action:FREERUN(), ant_path:FREERUN, init_mode:NORMAL, run_cnt:5374
 [dm_steps]      : -> NTFY_WL_RFK         -> FREERUN        -> OFF_BT
     -> NTFY_RADIO_STATE    -> FREERUN        -> OFF_BT
 [dm_steps]      : -> NTFY_SWBAND         -> FREERUN        -> OFF_BT
     -> NTFY_SCAN_START     -> FREERUN        -> OFF_BT
 [dm_steps]      : -> UPDATE_BT_SCBD      -> FREERUN        -> OFF_BT
     -> UPDATE_BT_SCBD      -> FREERUN        -> OFF_BT
 [dm_steps]      : -> UPDATE_BT_SCBD      -> FREERUN        -> OFF_BT
     -> UPDATE_BT_SCBD      -> FREERUN        -> OFF_BT
 [dm_steps]      : -> UPDATE_BT_SCBD      -> FREERUN        -> OFF_BT
     -> UPDATE_BT_SCBD      -> FREERUN        -> OFF_BT
 [tdma_policy]   : type:0, rx_flow_ctrl:0, txflctrl:0, bind:1,
leak_n:0, ext_ctrl:0, policy_type:0
 [gnt_status]    : pta_owner:WL, phy-0[gnt_wl:SW-1/gnt_bt:SW-1],
polut_type:NONEphy-1[gnt_wl:SW-1/gnt_bt:SW-1]
 [mailbox]       : send_ok:2, send_fail:0, recv:91,
A2DP_empty:84(stop:0, tx:190, ack:111, nack:0)
---
 [hw_info]       : cv:1, rfe_type:0x2, ant_iso:10, ant_pg:2,
3rd_coex:0, dbcc:0, tx_num:1, rx_num:1
 [profile]       : profile:A2DP, multi-link:N, role:Master,
ble-connect:N, CQDDR:N, A2DP_active:Y, PAN_active:N
 [A2DP]          : type:Legacy, bit-pool:0, flush-time:0, vid:0x0,
Dev-name:0x0, sut_pwr:0, golden-rx:0
 [bt_info]       : raw_data[49 00 ca 00 04 00] (type:auto/cnt:3827/same:332)
 [status]        : type:dedicated, reason:UPDATE_BT_INFO(),
action:FREERUN(), ant_path:FREERUN, init_mode:NORMAL, run_cnt:5381
 [dm_steps]      : -> UPDATE_BT_SCBD      -> FREERUN        -> OFF_BT
     -> UPDATE_BT_SCBD      -> FREERUN        -> OFF_BT
 [dm_steps]      : -> UPDATE_BT_SCBD      -> FREERUN        -> OFF_BT
     -> UPDATE_BT_INFO      -> FREERUN        -> OFF_BT
 [dm_steps]      : -> UPDATE_BT_INFO      -> FREERUN        -> OFF_BT
     -> UPDATE_BT_INFO      -> FREERUN        -> OFF_BT
 [dm_steps]      : -> UPDATE_BT_INFO      -> FREERUN        -> OFF_BT
     -> UPDATE_BT_INFO      -> FREERUN        -> OFF_BT
 [dm_steps]      : -> UPDATE_BT_INFO      -> FREERUN        -> OFF_BT
     -> UPDATE_BT_INFO      -> FREERUN        -> OFF_BT
 [tdma_policy]   : type:0, rx_flow_ctrl:0, txflctrl:0, bind:1,
leak_n:0, ext_ctrl:0, policy_type:0
 [gnt_status]    : pta_owner:WL, phy-0[gnt_wl:SW-1/gnt_bt:SW-1],
polut_type:NONEphy-1[gnt_wl:SW-1/gnt_bt:SW-1]
 [mailbox]       : send_ok:2, send_fail:0, recv:96,
A2DP_empty:90(stop:0, tx:141, ack:284, nack:0)
---
 [hw_info]       : cv:1, rfe_type:0x2, ant_iso:10, ant_pg:2,
3rd_coex:0, dbcc:0, tx_num:1, rx_num:1
 [profile]       : profile:A2DP, multi-link:N, role:Master,
ble-connect:N, CQDDR:N, A2DP_active:Y, PAN_active:N
 [A2DP]          : type:Legacy, bit-pool:0, flush-time:0, vid:0x0,
Dev-name:0x0, sut_pwr:0, golden-rx:0
 [bt_info]       : raw_data[49 00 ca 00 04 00] (type:auto/cnt:3827/same:332)
 [status]        : type:dedicated, reason:NTFY_POWEROFF(),
action:WL_OFF(), ant_path:WOFF, init_mode:NORMAL, run_cnt:5417
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
UPDATE_BT_SCBD-> FREERUN             -> OFF_BT         ->
UPDATE_BT_SCBD
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
UPDATE_BT_SCBD-> FREERUN             -> OFF_BT         ->
UPDATE_BT_SCBD
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
UPDATE_BT_SCBD-> FREERUN             -> OFF_BT         ->
UPDATE_BT_SCBD
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
NTFY_ROLE_INFO-> FREERUN             -> OFF_BT         -> NTFY_SWBAND
 [dm_steps]      : -> FREERUN             -> OFF_BT         ->
NTFY_RADIO_STATE-> WL_OFF              -> OFF_EQ0        ->
NTFY_POWEROFF
 [tdma_policy]   : type:0, rx_flow_ctrl:0, txflctrl:0, bind:1,
leak_n:0, ext_ctrl:0, policy_type:2
 [gnt_status]    : pta_owner:BT, phy-0[gnt_wl:HW-0/gnt_bt:SW-1],
polut_type:NONEphy-1[gnt_wl:HW-0/gnt_bt:SW-1]
================================================================================

Do forgive me if it looks rough , im relatively new to this kinda
stuff and had to learn most of my way here with the help of chatbots

Thanks,
Swen
