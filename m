Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798571431;
	b=LSjJxQ7bJJ6ImJYVPTqDK07/QiGTFdOz8N6qvBt1nxdLWpcPorpamSZHWf+ap26ADDV7
	 /oz46psUTKhJ1EHTxCmCe3BQBMJnhj9PKgmfAj6MSy0fnOmqWIkLElpO/K5nBufksQ58N
	 QbcebqD2+pumiNoa6e9yf+oMozHl6VSKrsUS3qB/wSvy/zci7h+IdRrOUcfDx4/CQvr5k
	 G47MLUFaIbFpGQmotbAhuR5E+HJMewh7DI5XJT56PCZPdG9+whpIU95vaTD6IqC3TgZeY
	 zPTU1+lT842JkUXgMUEuKXMvBinukXJucetJmo7raeSF8QJXQaGiVfa1cp0Vu9ZHjGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Nh+GvzK7ss0ceK5rMBCdiuGHWvBizdVfzgCVaJqyO3k=;
	b=RJTpTc+CDVsv6sCH9XkPFEf7kT7j33Op3koFdPKofw/qFeUVEYeCXvRrJ05h/IXuQaab
	 6ia692uuKcjRvBBy9xoDFqtDJE/UXG+vgZAa1RTrOV9JATRsR5wbu6NzutvDdhmrEPCGb
	 lx4rFfF/PErR5Bz7khCq0blzWNtuZrqZ3MKPuScgtTnVQOF99F513s75tGm+7zpmGuCOg
	 wafcFSfxuJwKin8J/SyCw9qhlED6pA1CYO+Tzd7EInv29YE0hZSM+xLBIhWsDSdfxMjDI
	 48cUrqXtErL9Setkv1MpRu19xeXMrc4AcU+aWGYL5anVyRlydN5gEHqpJ0gpJ3ilADQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzOmF68h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.133
Received: from mail-ej2-f5.google.com (mail-ej2-f5.google.com [74.125.228.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C629F606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C629F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzOmF68h
Received: by mail-ej2-f5.google.com with SMTP id a640c23a62f3a-c56c256485cso409156466b.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:10:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798571429; cv=none;
        d=google.com; s=arc-20260327;
        b=j4rvf588RhyrZHhLrmZh8OLKFnDaiyV/1PTHpAAGQE6BIWv2U/22g8xNFdNNQb8WWn
         wXIZJhmNgcoZkqerTSaRnsoBpmhP39XraSVRThowsUKkAy6okNmbjhlasZXgSkI2pU9F
         wvirNtyIU313rxtutJHLii4FDycoFLGXkTYFrs8I2idEjGNgGS0hvI1OAi2BleoxmWi6
         oaUtd9gzdUo9zFomUUP/jpYNWDkbvkvXSlScrI+Irvvr0DEqbngRxjON58OWgbjInw9o
         lLrOPEXNE0dm6sBkNgnesY9d4Acevkajopq7pS75keCLM1agreIyLf+zF0FXcnr3UVFV
         72jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Nh+GvzK7ss0ceK5rMBCdiuGHWvBizdVfzgCVaJqyO3k=;
        fh=9WldBRlRtbXZDyFR8AAB0r3m1QxMTnrA0PJPmHd+ThE=;
        b=Vf1PigVNFo0Iyhal7okpugy31cU55MD4uXeBqse1QJ9ehI63QBXgTUsfKAcZkcI1q9
         QfQuckZi4ZCkg7FxUe0gb7zbD2cqzTSQ2q4FFknT9TypYZ6vlPVEjKneMZDUFxJQgmUm
         mxQARmCJIGFwdBS6DDsXhR4c64UJI/wQx4D4E1/lNm+lTJ11r9xXBTRwnLYYb3f1jpIN
         MDXGa8yplMK3Kmdhw1Fx/oTAKCZnzXGs+6MUjcssP3EJQHgUw1bw6KSnB7SXka+kvJAi
         NyrQaYpBC9fOkA3Kf2jYS3O2Tn/o4EwwFb6v5vlxqZddMJfGLTmG598rwauyXQNhCh1y
         T27A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571429; x=1799176229; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nh+GvzK7ss0ceK5rMBCdiuGHWvBizdVfzgCVaJqyO3k=;
        b=MzOmF68hiBqocLEyjFe+ARFSznfPLFyztMEDZ9bfDoRvLElQk/+VWVptsbPsGC8PYn
         IOD9ofdm8MlA7VPk0I02G+itQ7orrpFAbWzwMbUGnFd9lMEnB3/IJW6wWo3vyMA52WI7
         /UigeeKn5tyz6ww2qonRraPSlBkv1Ydp7/xGzPX7gLOkro5XWImdnNlm80cv/AtpkbKQ
         1lfYffYV38poJWSRBiWpjPftddfJMSvAiSmEpo9g31ZvAfwo/GnExxWLGPYYXObvtJjG
         BMVF15Jj2HRJHLQffDHD5CZSMiJqt8qkS7DM4QADAQO7tFEmzge5VqGdXOZxFBOa1kI7
         UhaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571429; x=1799176229;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nh+GvzK7ss0ceK5rMBCdiuGHWvBizdVfzgCVaJqyO3k=;
        b=ENd2veywLPLIrxRN+y5dWwyg3a35eHKMh/Zk+1t0Dv1gw6MP9z/wm02AiDt6+y5tOJ
         XN/YwyFpdCtVxNqMkxV3OPrZSL/9nsFPGdijI6VuyTNnnw+GuUmLoFl6TuDERZ7RS0Ux
         zOqCnvVxiYvHh4il73Rr6fPunhHAUO2MgKTDckvXYVwUq1yXISPT4uveXexhwLD+ulxL
         9ApJt4KU3piPp2vNHG6BSov7THM0Wzmedx/U943jHmbjze1l8nUCEBxmr/UOkDov+UYa
         pEdIyqCzEd10kpaAXIJvjxuX1JFgBAWxZgvWLZ5w6fyL8l7dZgdLW9Zsijy/+dxK+Uhn
         jnHg==
X-Gm-Message-State: AB4q+uEy1G9o9r0G9aoEstb8Z8cZk5CwC3SBfoKIhlCtiwBT9yyZcfOq
	fPrBtFe/ZAV55rSjhtlA9ofzoIM9mE+mumTykBjsECK/K7Jcr7kMGq2DNGxjvf6xwUxvu48yVpJ
	ZIODO6m67QOZ3IwCCmaGkOugewfCJKtoxKLggh0xt+A==
X-Gm-Gg: AZFdTZfn2rGHqF0Q04PBQvZFdM0itHc69CYs4N0Z+HwvvnzufcNLaYZMuBWN9/HIeK2
	IgL/xb7eYo87THMy5LJrsceVK0ytfrjGhzZXo7w1GYle+xQKnbgbkjrZPhYdOMeTaFYMMGrIZQk
	P/qpZ7kJfbHx+N+RvL+VdJy46LX/ibONjXtnowaPI5v8y7pVmsnu/rdGoNGxmmZ0Ok7EhYxCjX3
	B2YfCoKShVFtNENWbgj+A6A5M55+UO7ixrtGuJ0L21ONkKl3TIsYrisOg5vsY3rP/lxV2UYLQwn
	7jgktR7j5T1tS3rlYEJxLVCXicuwJS/YRyPT8+iL4Be4BEw9o3AJiUL/GwCp8i2dtjCVYIdUqi7
	l/z1cbQumExr7dqQzeS5OgZqjwSW0MdUInXkCRpqxiEvqPwin0VrdYqDZ5LDbXFL6NSjgSq0jaK
	x4VUA=
X-Received: by 2002:a17:907:608d:b0:c55:8a17:785 with SMTP id
 a640c23a62f3a-c59ea80ee47mr1484785966b.32.1798571428879; Tue, 29 Dec 2026
 11:10:28 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lucas Trugeda <pluskittydev@gmail.com>
Date: Tue, 29 Dec 2026 20:10:17 +0100
X-Gm-Features: Aa3M54otbyHOTF1hb--KIb3ZzZbf1QRecfQi5fMwoVUIfQoBHk6KqXp26mbBxcA
Message-ID: <CAHLzBMqQP8-brXbs=SBZr7-uQ+qydmMF+pRig6WqpCOYsR1OPg@mail.gmail.com>
Subject: [BUG/RFC] rtw89: 8922a: 5 GHz OFDM CCA baseband hang triggered by
 overheard EHT NDPA/NDP frames
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com
Content-Type: text/plain; charset="UTF-8"

Hi Ping-Ke and linux-wireless,

I have tracked down a reproducible 5 GHz RX+TX freeze on RTL8922AE
(10ec:8922, subsystem 17aa:4922, Lenovo Legion 5 / AMD Ryzen) running
Fedora 45 (kernels 7.3.10 and 7.3.11, stock rtw89 and morrownr/rtw89 7.3)
with firmware rtw89/rtw8922a_fw-4.bin (v0.35.80.3; also reproduced on
v0.35.42.1 and v0.35.71.0).

Symptoms:

When associated on 5 GHz at 40/80/160 MHz in an EasyMesh Wi-Fi 7
environment, the radio silently stops both RX and TX every 7-15 seconds
even at strong signal (-37 to -50 dBm), ending in:

  - wpa_supplicant: CTRL-EVENT-BEACON-LOSS
  - rtw89: timed out to flush queues
  - Disconnect/reconnect loop

Register state captured at the exact moment of the freeze:

  R_BE_PHYINFO_ERR_ISR = 0x00000004  (B_BE_OFDM_CCA_TIMEOUT_ERR)
  R_BE_DMAC_ERR_ISR    = 0x00200000  (B_BE_DMAC_NOTX_ERR_INT_EN)
  R_BE_DLE_EMPTY0      = 0x0ffefffd  (WDE TX queues non-empty / stalled)

Root Cause:

Passive monitor-mode captures (comparing 20 MHz vs 40/80/160 MHz) paired
with register polling isolated the over-the-air trigger:

  - A neighboring EasyMesh Wi-Fi 7 AP sharing the same 5 GHz channel
    periodically transmits 802.11be EHT NDPA (control subtype 5,
    AID11=0, header bytes 00 f4 0f 08) followed by an EHT NDP sounding
    frame.
  - Although the frame belongs to a neighboring BSS, the RTL8922A
    baseband attempts to parse the EHT MU/NDP preamble and latches its
    OFDM CCA state machine stuck high (B_BE_OFDM_CCA_TIMEOUT_ERR).
  - Once CCA is stuck high, TX is permanently deferred
    (B_BE_DMAC_NOTX_ERR_INT_EN, DLE queues stall) and RX stops until the
    baseband is reset.

Ruled out during isolation:
  - Power saving / PCIe: disable_ps_mode=y, disable_aspm_l1=y,
    disable_aspm_l1ss=y, disable_clkreq=y, iw power_save off.
  - BT coex, rtw89_track_work(), DIG PD_low, bfee, bcn_fltr, swcrypto,
    no_ampdu, WPA2 vs WPA3, 802.11be vs 802.11ax/ac/n (at >=40 MHz).
  - Dropping control subtype 5 in R_BE_CTRL_FLTR does NOT prevent it
    (the hang occurs in the PHY/BB before MAC frame filtering).
  - Setting B_RXEHT_N_USER_MAX=0 in R_BRK_RXEHT eliminates the hang
    completely (0 hangs), confirming the EHT RX decoder path, but also
    breaks legitimate EHT data RX.

Observations & Working Recovery:

1. rtw8922a_bb_reset() in rtw8922a.c is currently an empty stub.
   Implementing it via rtw8922a_hal_reset(..., true) followed by
   rtw8922a_hal_reset(..., false) clears the wedged OFDM CCA state in
   ~40 us without dropping the association, keys, or active sessions.

2. Enabling B_BE_PLCP_RXFA_RESET_EN |
FIELD_PREP(B_BE_PLCP_RXFA_RESET_TYPE_MASK, 0xf)
   in R_BE_PLCP_HDR_FLTR (mac_be.c) plus a lightweight LPS-aware hang
   monitor checking B_BE_OFDM_CCA_TIMEOUT_ERR / B_BE_DMAC_NOTX_ERR_INT_EN
   (and on LPS wake in rtw89_leave_lps() / beacon-loss C2H in
   rtw89_mac_bcn_fltr_rpt()) has eliminated all drops in testing:

   - Synthetic VoIP test (600 pkts @ 20 pkt/s, 5 live hangs caught):
     600/600 (0.00% loss), p50 2.21 ms, p99 17.70 ms, max 68.70 ms.
   - 22+ hours continuous uptime on 7.3.11-300.fc45 with default LPS
     and ASPM L1SS enabled: 320 hangs silently recovered (153 on LPS
     wake/C2H), 0 queue-flush timeouts, 0 false positives on a
     non-affected 2.4 GHz network.

Questions for Maintainers:

1. Is there a known BB register / init-table setting or newer RTL8922A
   firmware (beyond v0.35.80.3) that prevents the EHT MU/NDP RX decoder
   from wedging OFDM CCA on overheard OBSS EHT NDPA/NDP frames?
2. Would you accept a standalone patch implementing rtw8922a_bb_reset()
   via rtw8922a_hal_reset(), and/or an RFC for B_BE_PLCP_RXFA_RESET_EN
   and OFDM-CCA hang recovery if a firmware fix is not yet available?

Happy to provide register dumps, monitor captures, or test any candidate
patch or firmware.

Best regards,
Lucas Trugeda
