Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499706;
	b=IPDuXZEfPoGnXmg5RwtVtxVtLOsW5on2Y2nZIwNnAB0Mxi6HEj0844+HPfew7DvF5i+V
	 /LVIGOLiqqd1/U49hRydPc5n2OuavM4iFaHfxhjFReQKi+5mOx5jG/SteVT0Uk3WbWSyf
	 PTxgaaxDPWDtPIpbV+cYcYTBMO37yTZG0NAzhjx0KdB3/FdrkNExA//TG0cPH/UoSM+Fe
	 Ksbp2eUkM4bH1mVRDcLmMV4hs2ZAZTEtSdDuhuzZoKv1bd9p6/L0hIVcba8tcJZqjW4sm
	 vWaJotPhhlYXb5GtFpd4sEhEqDysjYoPVTgE16hjK958f7+xZgmlKFvvlB5jEMISi+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WbV4TxB3rpDP4SVOhjXvKFRgzV5PudIhL6cKNf/2Tdo=;
	b=GbytRMENSrPVPJ6WNwwRyjEz+j9ecCcVf65CcGzXh/McaL3UPnBt+cT+dASVmCviWyGi
	 viPVD/82JAhVcOapi6q3CY/nEd5+NOPGBrLnL0WEKXitEYd8qdS4vkN95BJFmktiX9lT0
	 mz5PUpZFj3536h1zirH36NLt+Yq4O3oD4dsQQRu6eEDW4THnlI2AseZBnFFSmjN3CuG7g
	 FYS8x7mz1NVg+C2ZX8EBUJdnx8TUy58y4glXGx9xvjrKqbmST6K8VeAr56ErGZx93vlyK
	 D2xERcI8rGKYVYYZx6vZIYaqulJVS48ZatMCySUrqk1XEPV+KwJ8GjtKMSRfd1lZs1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VLsjh/YO";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A665D606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A665D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLsjh/YO
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387609bc451so816776eec.1
        for <linux-wireless@vger.kernel.org>; Sat, 05 Dec 2026 11:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796499705; x=1797104505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WbV4TxB3rpDP4SVOhjXvKFRgzV5PudIhL6cKNf/2Tdo=;
        b=VLsjh/YOxDatHATHiYbwcmiQYlgukDoRc8UeSYJq5duIAl413m1EuLENKur2qladZc
         x5IWg7vIS+rEU5GPAl+YzvXFZ2Ak4AC+qq6NZkBJC5aB9o8xtt4S5vNN1W12RRvCFNf2
         Bw6JH0QzDWMcB1C+cp7cSIpEJeNaIKZ/rkkY2MwNfIjZjMOvFIQiJVUWHH0cCW8M9r5E
         U8h+9qd9d6jg1Mb4r8TxqN0uFXYrOwMvaBMJZkYat/qJPb1YXpcWQNaFC0d6QoPvI66p
         NHIiE3X69ANcFWk3r5cZxqYLv3up5q784HtncwHcscPJSZLX+ViHmqP7VeDMgu2TzLio
         jWLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499705; x=1797104505;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WbV4TxB3rpDP4SVOhjXvKFRgzV5PudIhL6cKNf/2Tdo=;
        b=R758qh46ww+/uukyd5fs2OO3TAfIU+YsoMg/uASczyA0b8O7SSFhzKehM085pWqApm
         EDmAfjeF77l8G/qcp8D4qHZpULNI8XvqF3m/G+IrHHzUfPnUTLGrlGFAGaWJEjOL1iP/
         Y6d6xjpJC8mxwyZeIGQhIxAvlJjNyi6yJqMINWrGtkcguYbazP2Mh5QUkurNUWq9ueqI
         zoPz2c1J7j91c9+nLdL+iTv9gchetRL7AmIDQku6JE1y4GwUkXUYMxs/G0dL2Wdsz7SK
         bdVdtnnAIBumfHMw5MIy35rp5agE/vm8Y3gHatMheOWy/ugPrnnmPwxmGZtzWLY6NWsV
         ZLYQ==
X-Gm-Message-State: AB4q+uGCMZfD4Ln0XzCO1KruCJEqqXvkolx+0a/VEQiAuijB58HoHwrG
	NJPkkc/S+w+nBd/j+xcbYlcoXZud0iV4XAk8AzRx0PzxOZUUcDkm3Jwa
X-Gm-Gg: AZFdTZcUFxBKuqKUp3ELHcEuCDXeTT9qzocGckw9KRKGcOr57awvBpc30fXDiXOToHf
	Vprpyll2CzQyXizXrXqWQ4JGFgIMwy4I/MFmAjTQX+ASXW71zYcoyOLdyyM/cB5RjjJZCj64zvB
	36gwKnIEDnxhiKu/XIc0Rr0VqE5NALgt++OfCr1yX/HiGkVtc3uyBrpNMQNBQqhth2B1Mv33xUl
	NV99BSBuO5Xo7SPlTuOKxQIc1OtxQgI3EoG4Z/TYSvJiru5YG3A5EqMCn/RvLpk13ps6ra5ydgR
	gdqAvkYimhFleE8gde/XlTnxJjwCvfFy+HNMvOvCY/HRGq378S4BwXID952u6oGzCBieWsryqDo
	gnSBOgueoiSCzfUeBo6ibGKC2X+OWKfGEds7NQgyGft7Nx2bR4xq1xfUBCdYHh2M1n/BnOj9Tek
	33JRz5fp7ab8TG9XfPb4d6fYeIe/nkEb7rqqVVm41YQVWnpOGb817iwWSINxfFTmpk1eEDrHvUB
	MXIKAvRdRPoRHPVsEYDUzv7AqUWwIiZUv0fCfkMK9Ga6lH8oYVuuUp2F79CvgiRu5NsAL9rqxvs
	tiZfMzuPYeOA7mMlXtukKKbU3SB4IVgXlMCy7zlnNT9aCRhvB4PtLWorsg==
X-Received: by 2002:a05:7300:4312:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-38742d574b9mr12199849eec.13.1796499704529;
        Sat, 05 Dec 2026 11:41:44 -0800 (PST)
Received: from nirmal-arch ([61.245.169.173])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm30696759eec.7.2026.12.05.11.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:41:44 -0800 (PST)
From: Nirmal Savinda <nirmalsavinda29@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: wifi: rtw89: 8852b: TX stays off after a channel change that saves R_AX_CTN_TXEN during a firmware TX pause
Date: Sun,  6 Dec 2026 01:10:03 +0530
Message-ID: <20261205194114.2249269-1-nirmalsavinda29@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi Ping-Ke,

On an RTL8852BE the station can stop transmitting for good while it
stays associated and keeps receiving. Beacons keep arriving, but the tx
packet counter stops, ARP to the gateway goes INCOMPLETE, and on
disconnect the driver logs "timed out to flush pci txch: 0". Only a
reconnect or a driver reload brings TX back.

It comes from the TX enable save/restore in rtw8852b_set_channel_help().
If the save happens while firmware has TX paused (a Bluetooth
coexistence slot, for example), the paused value is written back and
the data queues never come back on. During a stall R_AX_CTN_TXEN reads
0x0000. The code is unchanged in rtw-next (51e4ff5), and 8851b, 8852a
and 8852bt use the same pattern.


Setup
-----

  Machine:   Lenovo LOQ 15AHP10 (83JG)
  Wi-Fi:     RTL8852BE [10ec:b852], subsystem 17aa:4853
             firmware 0.29.29.19 (b65396df), CID 0, CV 1, RFE 1
  Bluetooth: same chip over USB, rtl8852bu_fw.bin, fw 0x127cfd78
  Kernel:    7.3.6 (Arch 7.3.6-arch1-2, stock rtw89 modules), and the
             rtw tree at tag rtw-next-2026-08-02 (86c3125) built out of
             tree against the same kernel. Both show the problem.
  Options:   rtw89_core disable_ps_mode=y
             rtw89_pci disable_aspm_l1=y disable_aspm_l1ss=y
  AP:        2.4 GHz, primary channel 7, HT40 with the secondary
             channel above (40 MHz centred on 2452 MHz). In a crowded
             band it switches between 20 and 40 MHz every 1-2 minutes.

Power save is off (disable_ps_mode=y), so this is not the race fixed by
97eee380fd73 ("wifi: rtw89: leave PS mode before switching chanctx").
The driver never puts firmware into PS here, and TX still stops.


How to reproduce
----------------

1. Associate with a 2.4 GHz AP that keeps switching between 20 and
   40 MHz. mac80211 logs "changed bandwidth in beacon" for each switch,
   and each one goes through rtw89_set_channel() ->
   rtw8852b_set_channel_help(). Scans do the same when they return to
   the operating channel.
2. Stream audio to a Bluetooth A2DP headset.
3. Ping the gateway and wait for a few bandwidth changes.

With the headset streaming, TX stopped on the 4th bandwidth change
after streaming started, and again on the 5th change after a reconnect
(2 of 9 changes). With the stock 7.3.6 modules it happened twice in
about 40 minutes with the headset connected. Without the headset it is
rare: the same build went through 50 bandwidth changes on one day
(Bluetooth off) and 15 on another without a stall. All five stalls I
have logged since Nov 30 happened with the headset connected.


A stall on unmodified code (rtw-next-2026-08-02)
------------------------------------------------

  00:20:35  A2DP streaming starts
  00:23:07.950 wlo1: AP <bssid> changed bandwidth in beacon, new used
               config is 2442.000 MHz, width 1 (2442.000/0 MHz)

  No TX after this point. iw station dump at 00:26:07, while pinging
  the gateway:

        inactive time:  179787 ms    (last frame at 00:23:07)
        tx packets:     48875        (not moving)
        tx failed:      0
        beacon loss:    0
        signal:         -49 dBm

  ip neigh: 192.168.1.1 INCOMPLETE

  00:27:15.493 rtw89_8852be 0000:03:00.0: timed out to flush pci txch: 0
  00:27:15.697 rtw89_8852be 0000:03:00.0: timed out to flush queues
               (reconnect; TX works again)

  00:30:56.122 wlo1: AP <bssid> changed bandwidth in beacon, new used
               config is 2442.000 MHz, width 2 (2452.000/0 MHz)

  TX stops again. Two more bandwidth changes follow (00:31:00,
  00:32:06), and TX stays off. Register read through debugfs
  read_reg ("c348 2"), five times one second apart, 00:32:56-00:33:00:

        get 2 bytes at 0x0000c348=0x00000000    (all five reads)


What an instrumented build shows
--------------------------------

A) Nov 29, with logging added to rtw8852b_set_channel_help(). This
   early test version restored only the needed bits (saved value |
   MGQ | BE/BK/VI/VO_0) when the saved value had data queues off:

  11:23:59 wlo1: AP <bssid> changed bandwidth in beacon, new used
           config is 2442.000 MHz, width 2 (2452.000/0 MHz)
  11:23:59 rtw89_8852be 0000:03:00.0: txen: ch 9 bw 1 assoc 1:
           saved 0x0700 restored 0x070f now 0x0700 ret 0
  11:24:03 wlo1: AP <bssid> changed bandwidth in beacon, new used
           config is 2442.000 MHz, width 1 (2442.000/0 MHz)
  11:24:03 rtw89_8852be 0000:03:00.0: txen: ch 7 bw 0 assoc 1:
           saved 0x070f restored 0x070f now 0x070f ret 0

   The save read 0x0700 (management on, every data queue off) where
   it normally reads 0xffff. Right after the H2C restore the register
   still read 0x0700. At the next change it read 0x070f, exactly the
   value the driver had asked for, not the 0xffff in effect before the
   pause. So firmware applies the host's request when its pause ends.
   With the stock code that request is the paused value itself.

B) Dec 4, current local patch, same setup with the headset streaming.
   14 bandwidth changes in 10 minutes, 3 of them saved 0x0000:

  00:36:20.221 rtw89_8852be 0000:03:00.0: txen-fix: ch 7 bw 0: saved
               TX enable 0x0000 had queues off, restored 0xffff
               instead (register now 0x0000, ret 0)
  00:40:48.305 rtw89_8852be 0000:03:00.0: txen-fix: ch 9 bw 1: saved
               TX enable 0x0000 had queues off, restored 0xffff
               instead (register now 0x0000, ret 0)
  00:40:53.323 rtw89_8852be 0000:03:00.0: txen-fix: ch 7 bw 0: saved
               TX enable 0x0000 had queues off, restored 0xffff
               instead (register now 0x0000, ret 0)

   The link stayed up after all three. A periodic check of the
   register (every ~2 s, from the track work) also found it at 0x0000
   on 1-6 samples a minute while the headset was streaming, back to
   0xffff by itself within 2-184 ms each time.


Analysis
--------

rtw89_mac_stop_sch_tx() saves the current value with a direct read:

    *tx_en = rtw89_read16(rtwdev,
                          rtw89_mac_reg_by_idx(rtwdev, R_AX_CTN_TXEN,
                                               mac_idx));

then clears the queues through rtw89_set_hw_sch_tx_en(), which goes
through firmware (rtw89_hw_sch_tx_en_h2c()) once RTW89_FLAG_FW_RDY is
set. On exit, rtw8852b_set_channel_help() calls

    rtw89_chip_resume_sch_tx(rtwdev, RTW89_MAC_0, p->tx_en);

with the saved value, again through the H2C.

Firmware also clears TXEN bits itself for short periods: 0x0000 during
Bluetooth coexistence slots, and 0x0700 in the Nov 29 case. If the read
lands in such a period, the driver hands firmware 0x0000 (or 0x0700) as
the value to restore, and firmware applies it when the pause ends.
Nothing turns the queues back on, and each later channel change saves
and restores the same stuck value, so the stall survives any number of
further bandwidth changes. A reconnect or a driver reload clears it.

The same save/restore exists in:

  - set_channel_help() in rtw8851b.c, rtw8852a.c and rtw8852bt.c
  - rtw8852b_rfk.c (four rtw89_chip_stop_sch_tx() callers around the
    RF calibrations) and band1_enable_ax() in mac.c

I only have 8852BE hardware, so I haven't confirmed the other chips.


Proposed fix
------------

I'm sending an RFC patch for rtw-next separately. In
rtw8852b_set_channel_help(), if the saved value has MGQ or any of
BE/BK/VI/VO_0 off while FW_RDY is set and SER is not running, it
restores B_AX_CTN_TXEN_ALL_MASK instead. On AX chips, every other
caller of rtw89_chip_stop_sch_tx() restores within the same function,
so nothing keeps these queues off across a channel change.

With the headset streaming, the RFC version caught one 0x0000 save in
19 bandwidth changes, and TX kept working:

  01:54:47.574 wlo1: AP <bssid> changed bandwidth in beacon, new used
               config is 2442.000 MHz, width 2 (2452.000/0 MHz)
  01:54:47.576 rtw89_8852be 0000:03:00.0: TX enable 0x0000 saved
               during a firmware pause, enabling all queues

An earlier test build did the same, restoring the last value seen with
those queues on (always 0xffff here), plus a periodic check of the
register that never found TX stuck. It ran about 33 hours (186
bandwidth changes) plus the test above without a stall.


Questions
---------

1. Is it expected that firmware clears R_AX_CTN_TXEN directly during
   coexistence slots and other pauses, so that a host read can return
   a transient value?

2. Which fix would you prefer?
   a) the driver keeps its own copy of the last value it requested and
      restores that, instead of reading the register back;
   b) restore something firmware reports (for example in the
      TX_PAUSE_RPT reply to the SCH_TX_EN H2C), if it carries the
      requested value;
   c) check the snapshot, as in the RFC patch.

   I'm happy to rework the patch in whichever direction you prefer and
   test on this machine. Full logs and register reads are available.

Thanks,
Nirmal Savinda
