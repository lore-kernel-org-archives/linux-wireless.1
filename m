Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847485;
	b=OdCYUB9dTKIhCoW8+bumBhfBK7JD9ToXV75cN/pNff+H7q1bMeibJlLAVqC4jamnR9LQ
	 Zx2FDLJtsFHAI0r0YgC5BVhD36/cCv8juQlUDd/wDL1B5YykiLgGIt+1wbC1Bj5bt6/rt
	 ClEId40RIfKhtECisbYsRBe7Pm8M7DpH1qnLhn5/NLCMGrQJ+C6HCTVmfhE8752ZcGgWI
	 08uZsbbxjX4pPx1hhIIVGmfCn4LlFISwSpNRK6a44B3/I27DLx0jKj2O72jA+ptF13B1j
	 1z6or+HevFJQbcV2srRehrE/93LryF0cQR4c9xVpV5R8S9o/4wAywgZ3iXVHiqEkmwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Content-Language:To:Cc:From:Subject:
	 Organization:Content-Type:Content-Transfer-Encoding;
	bh=4d/7oVq8nOjejCh3nYwpU0L3lDgb7OhvflQ8xI+259E=;
	b=R6nOdghxshT4R8NDNOJykyAqtj3R8wwuQRu2Bnb3C5Jkua07SkqKy8SqDQHv6LQkfSnn
	 xKO0C+lfXoGL92/7b7iktW3AI5MW+Tc8koxqKrCTfR0LUZnAOI8djpKtc4nAX2IFOsyLC
	 me4ibg6Du4/bPryhcs8Jj4BQV7GgSNRnQsymNJbxiJxHZP/ES4f6BinldXixWro3FvAAg
	 vxZWSMTtmO0U3tLUUKq+UtyWb1qKFQQjv5MTKoXz7rxn9KBzDvZx7cALyUBny3aRdqILT
	 4B5wRA6t0OovT6wr0+Jyyv4FEh51eqrRGYGKs8hlLkQc9P6E7ECcUpBo39EXbxergAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bongfrog.com;
	spf=none smtp.mailfrom=bongfrog.com;
	dkim=pass header.d=bongfrog-com.20260707.gappssmtp.com header.i=@bongfrog-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GgngqvpF;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992F4606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 20:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 992F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bongfrog.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bongfrog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bongfrog-com.20260707.gappssmtp.com header.i=@bongfrog-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GgngqvpF
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4cde045b023so930347fac.2
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 12:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bongfrog-com.20260707.gappssmtp.com; s=20260707; t=1796847483; x=1797452283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:organization:subject:from:cc
         :to:content-language:reply-to:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4d/7oVq8nOjejCh3nYwpU0L3lDgb7OhvflQ8xI+259E=;
        b=GgngqvpFTbK4shbEtciL9nomMpif9AU9qONHK3xcMyRBqaBXGZvFX6WLJkAzOScDh+
         gd54GeMbMGPNl5+4UdT1L01JMRAAzP/SQffqX2V/9n9X+2K7gQbs9r8ASqmVDUV0lyB0
         PmN3myw/f2Rje+V9hI1YbS8DYe7xrHjrccK1S9crZfqwYQYq/X+bvfvYdZ++zV8d036V
         +V5eDlFXJpqpWgjHDyEXqK2fH48tbwU+7+zS6+qwCs/AYq/YUCk4SCBLfFNcDwQ8yy/E
         FP5ERlL8unkUBZopI+tIi7tq6RetpuCjllBcRjSdVmPwAG2ShToADyG1JJhCiLPm6oKS
         bX4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847483; x=1797452283;
        h=content-transfer-encoding:content-type:organization:subject:from:cc
         :to:content-language:reply-to:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4d/7oVq8nOjejCh3nYwpU0L3lDgb7OhvflQ8xI+259E=;
        b=wn9TzWFESeuqeHsEa4CTshECript3d5VRPbs3puooogcFODMlTZFC0IZ8HxZTGHeiS
         +3SoLySLhZjYmTqFRZSgiTo84poclcSOLotwfPjbOiF/XmO3K2pODG9upogcJm2uR43m
         wdWDmhddLx7MQa4d5wNwOxB/p005m0fTT6jaWBZLRWKEboKtBZQ3n/NhqCAm7CKTcAYR
         4/wRpF9uh9xc39jbsjDdwGyyzSIX31Q2OZrTOgCWCNIB862CpV+tvF+FpM637h/RWwkB
         gbvNi0bEhqy+TqBxEf5I6K5mlc/1pn17AaghCN61gyziaIrc95yxA1yABtjtbJ5aBbl+
         pjXg==
X-Gm-Message-State: APuU4Z9maQfcBVrCmi98iJXB+wJARmgxqqa521fBf0dieu2Avs9GHcvR
	qekmOiBq4ObX857xfMdPaaPXke9H+7P+hNgT8G8ulrKWr4PhJq3UZySxmi7QWsiGqewn+o7vZ47
	ZUfTY
X-Gm-Gg: AZFdTZcT6kd8rmE73MYDSmOXf53UmIGOdwKLEvppwJRMXfPgadVHz3Afq7S+61nLlZT
	T+SwSwZ4HRhpXStPy/AF9bBtzEMdGSuyNqMItX7FTBqaHWwKFkkrE3Laahet6lR/ZUVBrY/MmVq
	+g8h+QEQ6kBiHGaTC2jC0KHZSEeQ1uWoX+fTjMAFMGmrlEqoHA4jbPaIbePATMveudVxUKU1F7G
	mHreit+AillKOAZdiEmzxGFxBWu8ztZJ9FXmQFf9/D+EZlWwj55SdVKg6SZuiBNeWpofjm//kkV
	Ik3ckzeBUlLpnpjamjmv1M2FSMxb2MGV1MwA4OixsLiNP7AD+Wqy9w8Slv3M/gm7HcDuWmSB2ci
	AFTXSdicteA12W/seH3zfLbU5lPSbOmtxMv9Cf5Z3Wbd6wS/tw0W+ADBFzNkmEri4ZbulAT2tDv
	ajYo7N+X5jbm5xAVLqXhK7AriUhjPGYvOOoB4XYZiyF7Q2VQmhxA9gFDeSHR9Eji/b0eDLLDC7+
	YSo2NH19MQCJncOKyqv7C9gWcr6qVHeZnNRgplFvTUqQx8Qu8u9+6BOg/D+vJGYgZCdxBWqOkj4
	LaLLyBZS7Q1ypxR4KqwQNhAo6K0KfJeUiN2JuJS3GQsv62dX1Q==
X-Received: by 2002:a05:6871:1cd:b0:465:8554:94b7 with SMTP id 586e51a60fabf-4f512bdf439mr3246973fac.12.1796847482968;
        Wed, 09 Dec 2026 12:18:02 -0800 (PST)
Received: from [172.21.123.54] ([136.47.11.64])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm2743570fac.9.2026.12.09.12.18.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:18:02 -0800 (PST)
Message-ID: <8ecb0013-ffb9-47af-be89-9e089bbdb4fe@bongfrog.com>
Date: Wed, 9 Dec 2026 13:18:01 -0700
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: mikey@bongfrog.com
Content-Language: en-US
To: linux-wireless@vger.kernel.org
Cc: miriam.rachel.korenblit@intel.com, johannes.berg@intel.com
From: Mike Dewey <mikey@bongfrog.com>
Subject: iwlwifi: AX211 ADVANCED_SYSASSERT in SCAN_REQ_UMAC on resume from,
 suspend (~1.8 per wake, 2855 events)
Organization: Bo0m - zIp - poW
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

I have a reproducible firmware assert on an Intel AX211 that correlates with
resume from suspend rather than with any radio or environmental parameter.
2855 events are recorded over ten months, across three kernels and five
firmware builds. I also have one clean control window with zero events.

Hardware and software
---------------------

  Adapter:      Intel Wi-Fi 6E AX211 (Meteor Lake CNVi)
  PCI ID:       8086:7e40 at 00:14.3
  Interface:    wlp0s20f3
  Driver:       iwlwifi / iwlmvm
  Distribution: Fedora 45
  Kernels:      7.3.4-300.fc45, 7.3.6-300.fc45, 7.3.8-300.fc45
  Firmware:     ma-b0-gf-a0-89.ucode (currently linux-firmware 20261124)

Five distinct build hashes of version 89 have passed through this machine --
89.d2579d43.0, 89.735b75a4.0, 89.df9556fc.0, 89.b20dcd1f.0, 89.a67023b2.0 --
with no change in behaviour. No revision above 89 exists for this device as
of the 20261124 snapshot.

Symptom
-------

LMAC takes a fatal NMI while a UMAC scan request is in flight:

  0x000010BA | ADVANCED_SYSASSERT
  0x20000070 | NMI_INTERRUPT_LMAC_FATAL
  0x00AB010D | last host cmd        <- 0x010D = SCAN_REQ_UMAC

Most events recover by firmware soft restart in about one second. Back-to-back
crashes escalate to a full driver reprobe, which brings up a new randomized
MAC and acquires a new DHCP lease. That is the user-visible failure.

Distribution of "last host cmd" across all 2855 events:

    count   value   identification
    -----   -----   --------------------------------------
     2563  0x010D   SCAN_REQ_UMAC                   89.8%
      138  0x010C   same group, cmd 0x0C (scan path)  4.8%
      100  0x0516   group 0x05                        3.5%
       44  0x020F   group 0x02                        1.5%
       10  other                                      0.4%

So 89.8% are SCAN_REQ_UMAC specifically and 94.6% are in the scan command
group. data3 reads 0xDEADBEEF and IML/ROM error/state reads 0x00000B03 in
every instance I have inspected, months and firmware builds apart.

The correlation: events scale with resume count, not with time
--------------------------------------------------------------

Counting events per kernel resume ("PM: suspend exit") rather than per hour
collapses the dataset onto roughly 1.8 events per resume:

    boot   kernel / firmware                resumes  events  per resume
    ----   ------------------------------   -------  ------  ----------
     -7    (older)                               20      24        1.20
     -6    (older)                                3       8        2.67
     -5    (older)                                5      22        4.40
     -4    7.3.4 / 89.b20dcd1f.0                 16      31        1.94
     -3    7.3.6 / 89.a67023b2.0                 15      22        1.47
     -1    7.3.6, never suspended (control)       0       0           -
      0    7.3.8 / 89.a67023b2.0                  0       1   cold boot

    totals excluding control:                    59     107        1.81

Boots -7 through -5 predate some local power-management experiments and -4
and -3 follow them; the per-resume rate is 1.93 before and 1.71 after, which
is inside the per-boot spread and which I do not consider a real effect.

The control window
------------------

Boot -1 spanned 3.7 days (2026-12-05 16:37 to 2026-12-09 08:30) with the
radio continuously active and zero events:

    PM: suspend entry       0
    PM: suspend exit        0
    Freezing user space     0
    Lid close events        7
    systemd sleep targets   7
    Scans                  35
    Associations on 6 GHz  41   (15 at 6135 MHz, 26 at 6775 MHz)
    Events                  0

Userspace attempted to sleep seven times, but lid-close on AC power is
configured to take no action here, so the kernel never suspended. The radio
stayed up and performed 35 scans across 3.7 days without a single event.

Two conclusions follow:

1. Scanning alone does not trigger it -- 35 scans, zero events. It appears to
   require the scan issued on the resume path specifically.
2. The expected count for that window at the observed rate is 10-15. Zero is
   not consistent with a time-based cause.

The single event in boot 0 occurred at cold boot with no preceding suspend,
which I assume is the same radio re-initialisation path.

Factors ruled out
-----------------

Each of these was tested and shows no effect on the per-resume rate:

- Firmware build. Five builds of version 89, listed above.
- Kernel version. 7.3.4, 7.3.6 and 7.3.8 behave identically.
- Band. Events occur while roaming freely across 5 GHz and 6 GHz; the
  per-resume rate does not track band distribution.
- Channel width. Both APs confirmed at 160 MHz; an earlier 320 vs 160 MHz
  comparison was negative.
- Signal strength. Between -37 and -44 dBm throughout.
- Power management. Interface power save disabled plus iwlmvm
  power_scheme=1 (CAM) gave 1.71 per resume against 1.93 before, over 31 and
  28 resumes. Both settings have since been reverted to stock.

Environment
-----------

Two TP-Link EAP773 / EAP783 access points, 6 GHz channel 37 (6135 MHz) and
6775 MHz, 160 MHz width, WPA3. One AP advertises a malformed Country IE
("Country: US  Environment: bogus", "Channels [33 - 233] @ 0 dBm"), which I
am reporting to the vendor separately and mention only in case it is
relevant to scan handling.

A note on dump completeness
---------------------------

Only 839 of the 2855 dumps contain the full LMAC register block
(trm_hw_status0 through flow_handler). The rest, including all recent ones,
print only interruptlink2 and data1-3 before moving to the UMAC dump. This is
not log rate-limiting -- the kernel ring buffer shows the same abbreviated
output. The complete dumps correlate with older firmware and kernels, so
either the error-table version changed with a firmware respin or the driver
now prints fewer fields for the new layout. I include one of each below.

Exhibit A -- current firmware 89.a67023b2.0, kernel 7.3.8, 2026-12-09
---------------------------------------------------------------------

Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: Microcode SW error detected. Restarting 0x0.
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: Start IWL Error Log Dump:
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: Transport status: 0x0000004A, valid: 6
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: Loaded firmware version: 89.a67023b2.0 ma-b0-gf-a0-89.ucode
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x000010BA | ADVANCED_SYSASSERT
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00001CA2 | interruptlink2
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00000798 | data1
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00000798 | data2
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0xDEADBEEF | data3
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: Start IWL Error Log Dump:
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: Transport status: 0x0000004A, valid: 7
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x20000070 | NMI_INTERRUPT_LMAC_FATAL
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x80285356 | umac interruptlink2
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00000002 | umac data1
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x80285356 | umac data2
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00000000 | umac data3
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00AB010D | last host cmd
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: IML/ROM dump:
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00000B03 | IML/ROM error/state
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00008266 | IML/ROM data1
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00000080 | IML/ROM WFPM_AUTH_KEY_0
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: Fseq Registers:
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x60000000 | FSEQ_ERROR_CODE
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00840003 | FSEQ_TOP_INIT_VERSION
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x003B0000 | FSEQ_CNVIO_INIT_VERSION
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x0000A652 | FSEQ_OTP_VERSION
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00000003 | FSEQ_TOP_CONTENT_VERSION
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x4552414E | FSEQ_ALIVE_TOKEN
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x01080800 | FSEQ_CNVI_ID
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00400410 | FSEQ_CNVR_ID
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x01080800 | CNVI_AUX_MISC_CHIP
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00400410 | CNVR_AUX_MISC_CHIP
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00009061 | CNVR_SCU_SD_REGS_SD_REG_DIG_DCDC_VTRIM
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00000061 | CNVR_SCU_SD_REGS_SD_REG_ACTIVE_VDIG_MIRROR
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x003B0000 | FSEQ_PREV_CNVIO_INIT_VERSION
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00840003 | FSEQ_WIFI_FSEQ_VERSION
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x00840003 | FSEQ_BT_FSEQ_VERSION
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: 0x000000E6 | FSEQ_CLASS_TP_VERSION
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: UMAC CURRENT PC: 0x80284e14
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: LMAC1 CURRENT PC: 0xd0
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: WRT: Collecting data: ini trigger 4 fired (delay=0ms).
Dec 09 09:35:00 kernel: iwlwifi 0000:00:14.3: Device error - SW reset
Dec 09 09:35:00 kernel: ieee80211 phy0: Hardware restart was requested

Exhibit B -- same signature with complete registers, firmware 89.735b75a4.0,
2026-07-06
----------------------------------------------------------------------------

Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: Microcode SW error detected. Restarting 0x0.
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: Start IWL Error Log Dump:
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: Transport status: 0x0000004A, valid: 6
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: Loaded firmware version: 89.735b75a4.0 ma-b0-gf-a0-89.ucode
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x000010BA | ADVANCED_SYSASSERT
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00008200 | trm_hw_status0
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000000 | trm_hw_status1
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x002DDF4E | branchlink2
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00001CC2 | interruptlink1
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00001CC2 | interruptlink2
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x000009B0 | data1
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x000009B0 | data2
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0xDEADBEEF | data3
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0xE30086A9 | beacon time
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x41ACE95C | tsf low
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x0000177A | tsf hi
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000000 | time gp1
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x4A5075B6 | time gp2
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000001 | uCode revision type
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000059 | uCode version major
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x735B75A4 | uCode version minor
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000441 | hw version
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x58480002 | board version
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x809FFC03 | hcmd
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x24020000 | isr0
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00080000 | isr1
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x48B80002 | isr2
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x04C3281C | isr3
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000000 | isr4
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x0147001C | last cmd Id
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x0000B8C6 | wait_event
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000094 | l2p_control
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00018034 | l2p_duration
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x0000000F | l2p_mhvalid
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00C700D8 | l2p_addr_match
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000009 | lmpm_pmg_sel
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000000 | timestamp
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00006818 | flow_handler
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: Start IWL Error Log Dump:
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: Transport status: 0x0000004A, valid: 7
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x20000070 | NMI_INTERRUPT_LMAC_FATAL
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000000 | umac branchlink1
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x802602B6 | umac branchlink2
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x802851EE | umac interruptlink1
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x802851EE | umac interruptlink2
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000002 | umac data1
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x802851EE | umac data2
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000000 | umac data3
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000059 | umac major
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x735B75A4 | umac minor
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x4A5075D8 | frame pointer
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0xC0886260 | stack pointer
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00B2010D | last host cmd
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000000 | isr status reg
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: IML/ROM dump:
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000B03 | IML/ROM error/state
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00008434 | IML/ROM data1
Jul 06 20:23:06 kernel: iwlwifi 0000:00:14.3: 0x00000080 | IML/ROM WFPM_AUTH_KEY_0

A separate, rarer failure mode
------------------------------

For completeness: this machine also produces a distinct assert preceded by a
stuck TX queue, which I believe is a different bug and which I did not
include in the counts above. One instance, on firmware 89.df9556fc.0:

Feb 03 08:35:21 kernel: iwlwifi 0000:00:14.3: Queue 3 is stuck 25018 25072
Feb 03 08:35:21 kernel: iwlwifi 0000:00:14.3: Microcode SW error detected. Restarting 0x0.
Feb 03 08:35:21 kernel: iwlwifi 0000:00:14.3: 0x00000084 | NMI_INTERRUPT_UNKNOWN
Feb 03 08:35:21 kernel: iwlwifi 0000:00:14.3: 0x0000001C | hcmd
Feb 03 08:35:21 kernel: iwlwifi 0000:00:14.3: 0x05C2001C | last cmd Id
Feb 03 08:35:21 kernel: iwlwifi 0000:00:14.3: 0x20000066 | NMI_INTERRUPT_HOST

How the figures were produced
-----------------------------

  for b in -7 -6 -5 -4 -3 -1 0; do \
    echo "boot $b: events=$(journalctl -k -b $b | grep -cE 'ADVANCED_SYSASSERT') \
  resumes=$(journalctl -k -b $b | grep -c 'PM: suspend exit')"; done

Note that each event emits both ADVANCED_SYSASSERT and
NMI_INTERRUPT_LMAC_FATAL, so matching both double-counts; and journalctl -k
without -b all silently restricts output to the current boot.

Offer
-----

I can reproduce this on demand -- roughly two events per suspend/resume cycle
on an ordinary desktop session. I am happy to run debug firmware, apply test
patches, enable tracepoints or specific iwlwifi.debug_level masks, or collect
firmware dumps via the WRT/ini trigger that already fires. Please tell me what
would be most useful, and please keep me in CC as I am not subscribed.

Thanks,
Mike
