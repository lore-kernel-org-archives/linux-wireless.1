Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194864;
	b=T+DT25aHV2jaShDA42DoBsCXZvBvNMnk23/BIhFcdkvt3fnOc/2hLl5L4dqeiKP0nopg
	 WC8A+f9F+zQjhrc1QPW6QvOIIRhxYtDlVceO040EkHiS1s2L3nvO6IVBUsE8UwKfdyLTW
	 zXx3bB373IQX/gslSm4+Hq5O7jBv+8PHVijqsT9fgUynpRNUHfNdYlj/gC6S6bJuHfQn4
	 PWWDVEAYGJfv4pk+5QO9Lqmaf4FbwvYl6v4lT5OH/nG7fPy7m4nBqFyq+0upYIih+16bx
	 FemILDyuMfdRrxINsr/krPERuaiU9S24BVeyZCmd7pM8wZUzHlzsAl8Kp0s8u6wbn+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Message-ID:In-Reply-To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=SNirRRdDMK5WIQCjJMKlYJua0FBdFJRLnbodNqewhcA=;
	b=bxvU8i6RcY53/C6wLEM810XIEJSK+qFyrwyu4CXk01U3M/gyUkJNb3KL6YWYGoZkw0NY
	 hZ/TJDGkiTVDSbvby78yZBosy/OWBGXnOxe1kXyy8xCZ3thxz+xn1w8J+NDUYUL5WIyjC
	 AhFQlzijvFYeukB0gvlnT/tSoNMkaFsYuPijt9G6oWxM2AeyzppY2DMr9p3CFRebyQeMx
	 mp1ndo5Q8zPb+D9lZOlt/PJr8rAAWstOfAnPt+jVYTAAxTFM4yKIc0jAuCAGQlYsyD7vb
	 feUPbQfpJLAaQy0B0LEDrAscmjvcT/I44ZBkL20Wwm/L53S5zn4Y9pvkexENmepgluQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5rg6iog;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0076F606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 10:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0076F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5rg6iog
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ca0025c1so550288766b.0
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 02:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798194862; x=1798799662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :in-reply-to:message-id:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SNirRRdDMK5WIQCjJMKlYJua0FBdFJRLnbodNqewhcA=;
        b=s5rg6iog4AqKrOLAJKm4v088pvBzQczH64RgwJurSzfoyjbbpDu0gxqPWK63prf7u6
         rd+zFSyJ4dgpPp5iNN60pA/ehKZ0fqb+Idn/puj2ylcLf/GCNiGLMHmC2aljvk8hE+iF
         xH/MtD4VynjEXcrxEZhRGiX6pw4+uxlEciQakbFs+1600x25g7o35SYrn3rDiaCgIbeV
         sLbTRYGiQyBA7osGAgM40RgGuVQJKxJbOY1+sd3YyZ6I70si6mW7PehuVTtVt2odCWbW
         ycTJMrrTHNmrz0C6SX49nX770ISvPDp689IuXP1q6BLZ/F53dP+B9w2nni6t/RbaUX7z
         HgWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194862; x=1798799662;
        h=content-transfer-encoding:content-type:mime-version:subject
         :in-reply-to:message-id:cc:to:from:date:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SNirRRdDMK5WIQCjJMKlYJua0FBdFJRLnbodNqewhcA=;
        b=zDS0j+Qbk/QrxYGZhZery00oh0o3XRZ+z4OtUUPQxNAMI6f8HW+xx2ozw02GKmRQ4Z
         wAbv6LAq/xF6M2VSeDuj5uorhq2jXzPmAhT2Dpa67AnIpykUmG9DuV1vb7VWjEP++3BK
         V+ert+5a9GnQMpgJkIWDlLlcVJ9gYyJtBciUtDDdUlhFa8BYrXapVa3q6igEtOoZInbB
         DhYEgnefuY+PHc0CF6GIySIR3/JNJlgENrIWRKEZFOAvaiLfmIdQfgRYcz/2/BO27Ekm
         ogla4hCH395o9NETi6U9H0LWaDtjtUx7hR850Bzhq5mykUOZ3l20raoShzDkglWh4ZlI
         Q47Q==
X-Forwarded-Encrypted: i=1; AL+hErFzPdHM2N6hYQW+IxfOD1TQ/Zlwv7kDwGvVx/RiFLRYJim34PTmP87tif+mH+kaT3QL+OAOWGIltgoXODV0Rw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwk57RX1vtJPCS3ENzg+wTuJBVGsljKX/AT9DVJ3tPQhFF/QjQ
	RrbszrqTU94Z6U6a5vlr8OMZsjAaz6Bg2owaZHM8nIbEFpz/VIBB3jg1
X-Gm-Gg: AZFdTZdhiyzBec2l8jVMZFCfxVs03RnlfkrlhRd0j2TCG3ddtZ19grqLlT6+sjHLGXN
	LeAV5YQMgQMbqNUU/ZhQiJwJ0OewGJn3rOiVyDW5ZZQoZLJ3xEWSk5FFe0qY4UwDBOQMRDp15FJ
	QW96f3EUidpG3VGZFyL+DWo2beqbHSDMi/MpB6PGKx9JeKRn6ZIr9PMFCgZOfNAtZXAiieu+bZc
	c7jLjb/WEtWKJ1kQyjlwvnzVfFKrFM3XU5lFgrNNDUT7ZBnuDozFSCBDROeYORRFmrMfqb1X8aa
	nz9TIoJabSoV+1Pqm6OHAC44EsJA2anT0w2g9y8Ib0NC1XmieIqztSdmLRWwh/4XryViaB0lYOv
	aJxWhDh6xVaGtabJSTKY3Uktm+VnnxYNhu28CdRtxXDDyMVzpZ94mOG71Q4YeOAkzLseBER9IiQ
	k7OYji7EL8zwPlXYKlsTNE+eN1Iokxw/trvc64Rt1ezStYpnNMz/MJwKySKOsteBLANSfCWfRMO
	+FWRSweCoizYXYGFya6td1d1txBIujrTKMazvstKU7tNJc42UEefZDd3Bk2sY41mZEQDs52nwTL
	1ScWd72y8nuZtk0cMGlBnCL74UpGloH92hoXndoR+qWkRc61FEO4OTbjZNaPI4KAxqQ=
X-Received: by 2002:a17:907:3e99:b0:c50:f0fe:438a with SMTP id a640c23a62f3a-c59ea7d0c5amr776606066b.8.1798194862151;
        Fri, 25 Dec 2026 02:34:22 -0800 (PST)
Received: from localhost ([185.103.153.40])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376f3sm518836066b.64.2026.12.25.02.34.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 02:34:21 -0800 (PST)
Date: Fri, 25 Dec 2026 11:34:19 +0100 (GMT+01:00)
From: kornel11051986@gmail.com
To: pkshih@realtek.com
Cc: Michael.Bentlage@web.de, linux-wireless@vger.kernel.org
Message-ID: <242926879.0.1798194859090@localhost>
In-Reply-To: <73f1f337-bba2-464d-ba74-50e047d569d2@web.de>
Subject: Re: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18
 works
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: OmniMail

Hi Ping-Ke,

An additional data point from a second RTL8852BE [10ec:b852] (RFE 1), measured from the AP side, which the original report does not have.
The setup has a strong signal, so association never failed here. The symptom is reduced 5 GHz TX power instead.

Setup: kernel 7.3.9 (Liquorix, rtw89 identical to v7.3.9), UniFi Dream Router 7 AP, channel 64, 80 MHz, regdomain PL,
power save disabled (disable_ps_mode=Y, ASPM L1/L1SS/CLKREQ disabled). The station-side RSSI of the AP stayed at -52/-53 dBm in all runs.

Two A/B/A runs (firmware switched by driver reload, nothing else changed). AP-side RSSI is the client signal as reported by the AP
(UniFi API, fresh samples only):

| run | A1 (.19) | B (.18) | A2 (.19) |
|---|---|---|---|
| 1 | -69.0 dBm | -60.0 dBm | -70.5 dBm |
| 2 | -70.2 dBm | -61.0 dBm | -70.3 dBm |

So with 0.29.29.19 (RADIO_A/B 0x44) the AP hears the station about 9-10 dB weaker, while the station's RX side is unchanged.
TX rates also dropped (fewer streams). iperf3 UDP sent by this station to other LAN clients over the same AP lost 29-34% at 20-30 Mbit/s.
The first observation in our AP logs is 2026-12-20, right after linux-firmware 20261124 was installed (-60 -> -74 dBm at association).

I think this matches your TSSI analysis: with v40 RF parameters and the v0 alignment, 5 GHz TX power is mis-calibrated.
At weak signal this shows up as unacked M2. At strong signal, as a constant ~10 dB TX loss.

Results with your RFT patch backported to 7.3.9 (only the core.h enum context differs), same AP, channel and position, 34 fresh AP-side
samples per configuration over ~40 min:

| configuration | AP-side RSSI, first ~5 min after driver load | after ~5-6 min | station-side |
|---|---|---|---|
| unpatched + 0.29.29.18 | -58..-60 dBm | -66..-67 dBm | -53 dBm |
| unpatched + 0.29.29.19 rollback (b00ffa5) | -58..-60 dBm | -66..-68 dBm | -53 dBm |
| patched + 0.29.29.19 (c8cfb34) | -58 dBm | -66..-68 dBm | -53 dBm |
| unpatched + 0.29.29.19 (earlier runs) | -69..-71 dBm | - | -53 dBm |

So the patch fully restores .19 to the .18 behaviour here.

In all three good configurations we also see a step of about -8/-9 dB in AP-side RSSI 5-6 minutes after the driver is loaded,
with the station side unchanged. Other clients on the same AP do not show this. With a CONFIG_RTW89_DEBUGMSG build (plain v7.3.9,
fw 0.29.29.18, debug_mask RFK_TRACK|TSSI|TXPWR|PHY_TRACK) the step coincides exactly with the first background scan
(wpa_supplicant bgscan from NetworkManager, every 300 s):

  10:08:27 chanctx pause (rsn: 0)        <- HW scan
  10:08:31 chanctx proceed, [TXPWR] set txpwr byrate/limit/reference ch=58 bw=2, tssi_ofst_cw=172
  before:  [DPK_TRK] txagc_bb_tp / txagc_bb = 0x0 / 0x4..0x5, txagc_offset = -4 (S0) / 13 (S1)
  after:   [DPK_TRK] txagc_bb_tp / txagc_bb = 0x0 / 0x0,      txagc_offset = -64 / -64  (all 298 readings until unload)

AP-side RSSI goes from -58/-59 dBm to -67 dBm at the same moment and stays there until the driver is reloaded.
rtw8852b_tssi_default_txagc(SCAN_END) writes 0xc0 to 0x5818/0x7818[7:0] and toggles TSSI_OFT_EN. It looks like the TSSI tracking
does not resume after that. We can repeat with RTW89_DBG_RFK to log the register values before and after SCAN_END if helpful.

Workaround confirmed here: with the BSSID locked in the NetworkManager connection (so no bgscan is configured), there are no
background scans and the AP-side RSSI stays at -58/-59 dBm (checked 13 minutes after association, unpatched driver, fw .18).
Note that the A/B/A numbers above were taken within the first minutes after each reload, i.e. before the first background scan.
If you prefer, I can send the scan issue as a separate report.

Thanks,
Kornel
