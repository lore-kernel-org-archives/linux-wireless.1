Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798428887;
	b=E73rEnpgWNX0m4yy6KccYkJzV56vIaa1a4PEPnRNHYW4WDZr5AJ9WvmV+EwGKz3kAKcv
	 gb3DnOzECwQi2+Zp6e5M176obQM5dNRyZUs/TZD/tdCG2kbSoMBhAJi+b57iUO3PplCnr
	 hoHqxIKu/MX+8N2rfN46D96HRNpjnUovIlF0jHOCvJkvcTkG/Sl7LmrqZSBJNinqiZQDC
	 P6NOnTxmyyZbnp+S4AFVQHj9nTUuRrzt7j+QwwTRzzSzknbX/rywsOhEKkV51vKpXQOZT
	 0FSxj0NILXS94QEZQJmLJNfGqx7+tU+UPTNTVYldE0L1JzheUg0VvlomM3WJnrhDipQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798428887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=UeFTPICWFKiLO61IYxyKWQZq4lUzapubDZ+tAw9nZIg=;
	b=T8J8Ph5wNu9kaPg4w8p9W3MxeH/lMhWTD+yhLgmDEiuhfEmj3SJ90hiih7PR3DBCuYXw
	 hEIfHAAjYJXl6Gbw2q3RFlRaK+GmOyWSTNIo7dSALVO7mzXrjg1mkCCy9RA9WeS7fBH7y
	 gr1Ypi5YMC7cRhkHA4l053MV6HtRFjwS4/WBPcSsIzqN3CVwWuRh2CyxJICXFuF5Rxxou
	 M1AhuRe9aT9Sti/p8LVTQ/d8CgTErZEgrMlgz3iLRU+PluUC70ARdTtqehQAtKF43IYzO
	 6SgcTeioN5RpbPPuUq86AxjGtU2TZBRFXtm8MMGU093tWb34Ra8054CuBsCBHKf9EWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0arV8DFN;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03C5606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 03:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C03C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0arV8DFN
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598afac7ebso618027166b.1
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 19:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798428885; x=1799033685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:cc:to:from:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UeFTPICWFKiLO61IYxyKWQZq4lUzapubDZ+tAw9nZIg=;
        b=0arV8DFNXi5xnNnpT/tgJw2vYfDe1A1qS29B1SR+MDhekVse1UmHApKNWjEZL/F5wB
         rrecouDEVwMxIwVvflHHa13EKyI2Yy+IiYZYB1Wpuk0LGLUds3vj+Xh4g/paoTaPMfPA
         3mHaipJWE+wkXck8FcLePfrQUiGDrWjMUCHtfuOBTLTqCGuaGEt4IUJk37jWyP6shkj4
         Pnrj4t9rCM+y5j7fapN80V1pUnkgfZG15IYkLkHSfHeXv+WxCVquu6Fc5fKoAlpf99v7
         aEWJo9/oxYtpCIKO/+GnrHW1w1YPgbBpvV7C1b7Eb20xLAgdo2477ODrc9mlWZPGfpfP
         H+/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798428885; x=1799033685;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UeFTPICWFKiLO61IYxyKWQZq4lUzapubDZ+tAw9nZIg=;
        b=ARckO4H3YppjKZcC5zN+8grHGUuVxPxJqZkkzMBFBWa0Kqr4T1BJ11kj98OCzh4LyK
         bl4riIaRDaiIhD9esoWG416xDnxVH0dv5P6tHLKfTGM7DeQl3NXR3WdQUjWa1oOTCXsA
         ccc0uXOfdHJ4PnvmUgdBe+QQmCxD+SLlfOZ8aoRpjzddEQOSRLWyKkeEz4lHaedcYngr
         /6CJwwt+YbK5QG1n/wTnpOh0eItKaLPJJliVATW2x7kF85ZwOarKTFIFOTvmWRFMpKSf
         79C8fP859lQxsayj/c0CTdJ5l/SS6jWFRPzfKsheyggCCPTI2YYQpyGZRx5NwdnrqO3B
         6OAA==
X-Gm-Message-State: AB4q+uGKuyV/lMheMFvkecFSbOKFKYk+WQWfKAz5aiRamdIeqV4ABzUO
	pA/Dcl17PpYYPGiuQRy42M9HFdJj66CRe7x5OcvQd2XhoV/jht1tzpY0X57G8SSz
X-Gm-Gg: AZFdTZe7AoJjCf1c7r2cjDQtnEhwIn6CzXJwO9l538ULQd3gDVR4aQsmDWKg9Nn+TRT
	ENVNdqO7FLvcmaH6BGejSjqibAJfDj9QZW8K8zlLh/KVQEkgsMJPEkCiIipo1Aj6gm9yyeuSocp
	BteaPKzB3o5plGRU2wABYWa+T7a9To1ou5XHvgXnX0K0p9M6L0t4wcwZSVzy84ZZsPd7GImpk2a
	HF3acysiW0VUjG6pAq2Xah9wNkMle0iTu4N5cZ5tMVZMB+1wsITF9pR7rAICKjVOWSl8MnTACHS
	KVh5lyQU/Lh9HDKFPQrhHeI4F449d69t7Fp19/7u4TOHX1QHfPLn3r3UrrjMDLdWEd1T8+Dad+7
	lK2TX0mZaNg9Ig3mm0nqh84EbBlgBkKvHJxGXOMYJfmBSdfwmm1UNA9zcMPz1O2Ml+MkFPk/Edx
	QNkpNHEDsjmWSQYAgi/PJAU4bfuMZsc3uT0Z8vSxJ925ST9RVym2CvPeGeuMNIr/YBkRkGCmGCH
	de/cCtOg+CcCcXubHvjDhrYk0sSb5pKYamxLfTUjgwpEz04VA21GQL2FP0M55ULljjUt1Oyuek2
	qQjpSWwHoQn2klANLK2WHf/VOwLB3kKQF5zmqib9Uaj4BXMo0tuNrfGdI9Cp9Ucs3Wc=
X-Received: by 2002:a17:907:2d2a:b0:c55:8652:d134 with SMTP id a640c23a62f3a-c59ea7ffca3mr1090096466b.13.1798428884697;
        Sun, 27 Dec 2026 19:34:44 -0800 (PST)
Received: from localhost ([185.103.153.40])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d65ae04cbfsm3393996a12.20.2026.12.27.19.34.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 19:34:42 -0800 (PST)
Date: Mon, 28 Dec 2026 04:34:40 +0100 (GMT+01:00)
From: kornel11051986@gmail.com
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Message-ID: <e946d888-7ebc-4c4f-8855-441782108491@gmail.com>
Subject: [BUG] rtw89: 8852b: 5 GHz TX power drops ~8 dB after every scan
 until driver reload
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

As you asked, this is a separate report for the scan issue I mentioned in
the "fw 0.29.29.19 breaks 5 GHz" thread
(<242926879.0.1798194859090@localhost>). It is independent of the firmware
version.

Hardware/setup: RTL8852BE [10ec:b852], RFE 1, CID 0, CV 1. Kernel 7.3.9
(rtw89 identical to v7.3.9). UniFi Dream Router 7 AP, channel 64, 80 MHz,
regdomain PL. Power save disabled. Reproduced with fw 0.29.29.18, and with
0.29.29.19 plus your TSSI v1 RFT patch.

Symptom: 5-6 minutes after the driver is loaded, the AP-side RSSI of the
station drops from -58/-59 dBm to -66/-68 dBm and stays there until the
driver is reloaded. The station-side RSSI does not change (-53 dBm), and
other clients on the same AP are not affected. The drop happens at the
first background scan (NetworkManager/wpa_supplicant bgscan, every 300 s).

Debug log (CONFIG_RTW89_DEBUGMSG, debug_mask RFK|RFK_TRACK|TSSI|TXPWR|PHY_TRACK):

  10:08:27 chanctx pause (rsn: 0)        <- HW scan
  10:08:31 chanctx proceed, [TXPWR] set txpwr byrate/limit/reference ch=58 bw=2
  before:  [DPK_TRK] txagc_bb = 0x4..0x5, txagc_offset = -4 (S0) / 13 (S1)
  after:   [DPK_TRK] txagc_bb = 0x0, txagc_offset = -64 / -64 (all 298 readings until unload)

Analysis: at SCAN_END, rtw8852b_tssi_default_txagc() writes the 0xc0 start
point to 0x5818/0x7818[7:0] and toggles TSSI_OFT_EN. Two things go wrong:

1. The offset converged by TSSI tracking before the scan is lost.
   rtw8852c_tssi_default_txagc() saves it at SCAN_START and restores it at
   SCAN_END. 8852B does not.
2. Even when only the saved offset is restored, tracking stays frozen after
   the scan: txagc_offset was constant in 215 of 215 DPK_TRK readings. It
   resumes only if the full enable sequence from _tssi_enable() is repeated
   (MV_CLR, TSSI_EN 0->1, RF TRK_EN, RFC=3, then OFT/OFT_EN).

Workaround: lock the BSSID in the NetworkManager connection, so no bgscan
is configured. AP-side RSSI then stays at -58/-59 dBm.

Fix tested locally (two patches on rtw8852b_rfk.c, out-of-tree build):

  a) keep the TSSI tracking offset across scan: read the TXAGC_BB offset at
     SCAN_START (skip 0xc000 and 0), restore it at SCAN_END (fall back to
     0xc0), and clear the saved value in rtw8852b_tssi() on a full setup;
  b) at SCAN_END, re-run the _tssi_enable() sequence with the kept offsets
     instead of writing only OFT/OFT_EN.

Results with forced scans at ~2 and ~5 min, fw .18, AP-side RSSI:

| driver                        | before scan | after scans                  | txagc_offset after scan  |
|-------------------------------|-------------|------------------------------|--------------------------|
| v7.3.9                        | -58/-59 dBm | -67 dBm until reload         | -64 / -64, constant      |
| (a) only                      | -62 dBm     | -61..-63 dBm (1 sample -69)  | -4 / 13, constant 215/215|
| (a) + (b)                     | -62/-63 dBm | -62/-63 dBm, no drop (24/24) | varies, S0 -9..-1, S1 11..17 |

These were short runs (about 10 minutes, two scans each). I have not yet
done a 24 h run with normal bgscan.

I am not sure (b) is the right way to resume tracking, since you know the
hardware sequence. If the approach looks acceptable, I can send the two
patches as RFC, or you may prefer to fix it your own way. I can also log
the TSSI registers before and after SCAN_END with RTW89_DBG_RFK if that
helps.

Thanks,
Kornel
