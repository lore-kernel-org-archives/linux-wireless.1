Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797461803;
	b=vz87ONJQemlKzPgoc92ukKAv43IrdaHDsZlCGh4gAjD6D/iSdqtpaGtj2uZbYAnvS4fj
	 sxy7c/rAfsxWO1nXE4FWJwbo4n6yi98thFKwHsF2dHzPw/NcEgSUZvjwH0S8JDDVj0noK
	 D6kS3Qgoca2ZDLea7/NJxX9c316VFZOLMNO2UyJW4xDlJ1nLHZAbYUs50BT2z/8ILopiN
	 3MC0F8RosssEn0tOexlzONWxen61/Ytz7/cYmmgQpmA77SkKmN3g8tguuTcCCYyV8zlTK
	 rEoJubg15qy7xiCme77dDdpGUuM66YWdXiLClwD+OnqTCym0xaAb3dDxMKkMaGqmX8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Bd8pVb0y1QyAnNUUtFP4Cye4iTFcRf0KjNAf0zpCIh8=;
	b=P+m93qyJDeeWbebDtqSVfZRQvECfaP/O8T7vr/KfF+qPCy1gWXohuV8abKW9a8Kuye1b
	 XBe1nOcTM3UH7RduCCECzpeQyGbTGOLlvC2n0nHvM3Vgs1R19Z3lURUpdWAa7zWG/foz8
	 YwtFQjRe1936sbZx8LT3XrvEg/c+WkPgRleckNjln1Neh3zMBl04YmDMg/p+YCYekcbWc
	 oVe2ZpyctoaKiccOYDEqt/zywj1cSs37Bj0kYVXMVTjZxhvqqiovfh47XayjFsTO0Gcqi
	 ZEWR0N8VzZWDXOuu5rMgsmiyC9wMMkZjxNeSBVXTt7yun4c84HD2Y9NPUgC6RwCrJMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnmEYICh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8068A606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 22:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8068A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnmEYICh
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921d59aa5d2so331816d6.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 14:56:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797461802; cv=none;
        d=google.com; s=arc-20260327;
        b=n+jonnuOUsVGH0j/XgueBf4nsi5f0i2HYyuAZVuOmhlWR8NJsgCjCIfKLH29W8EjIz
         zg0/wYbscWga8/fWoniWznoJNLHB5O5BUUKLwO/ldqlZnQK3h3hs7GhASLO4NNf1tESP
         vuyFkNyZxEVdrwSMQoyoMhschoLn2khwu+EAE/ZLcNjqEDhYXitciB/vcw7KlqtGrA3X
         af72111DbLz27XN77+YW6aHaVcgBamo5v5kIIK5Zl2xu/jYgiEcfZYAXNY/bFtrMC5ul
         Zy1scBVQ0GaYn0BlcfcWtozEyJWwrqF3hk6KhsFqg5JnQFac8RdI41bENFljE8t8xi7a
         FvJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Bd8pVb0y1QyAnNUUtFP4Cye4iTFcRf0KjNAf0zpCIh8=;
        fh=g4qIvl6/31HtnerxyVK37f4FNVcorEF6JuBH5wiMpis=;
        b=OpMGtIJJcBWzqbfFVc1IVW8Qsh33Z43TfzavYVywqKofssk0CPzJcybld3OJrO8rcP
         rS8FIldAUtQh+FgjDB4wzd9ii3GsRrD4G++tXu1MGbOK+nXLc2YbE4GScCn4q05a/pV/
         2LHCzORIMWp+wjy6kpTCIBYoDR2dwhQyUsJyLbTYONyp/9aYwOKqeKNbu7lYnFnSEm6q
         Sp2kLrOBiAInCusNxvtYCYHfr+vpqbLlIMqAk4FdEapt189QAVQCxJTD7usjeqfBtKh5
         hIMSGnaKddX4S56U+Yjv8hVV3i1+KCELVsEdHa9Hp26WgV5cMX3zw3OBSiHOKVeOfm49
         3OOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797461802; x=1798066602; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bd8pVb0y1QyAnNUUtFP4Cye4iTFcRf0KjNAf0zpCIh8=;
        b=VnmEYIChwguUifuAL7fCbEdWOq8QmNqjRe6WZveClUEclmPHNJuBtfMKR9DaLbKHQ9
         yuDCqHhQhA56rj4/HNqgaHVGQ4G+34x/pRt3gf/6WzWkX9SK3H7aYfbBkQuJFFaALhbw
         +3G2zhnHJeVb0PcHtGWHPBxCkrDbYRMAcjEZyQtcuBRwDrlE06CGl2C3MdfdZPNinXFZ
         hMq8Av/4tivEMK+T/3ydKih5iXBNR4FQQZ+N/C2jUaBYEgLuetKMkMRA9QddNG//94sk
         sQ/Bh7HOce6uzfM1SqjeY8SmJhr5Ou6XKRLQCcM8eBla529jEqOT0Pbl3Y7XP7nXT/7Y
         Spfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461802; x=1798066602;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bd8pVb0y1QyAnNUUtFP4Cye4iTFcRf0KjNAf0zpCIh8=;
        b=KFw5U1OFeS7At3cV0VFm5E/RkDTJN4HbQp1AFDDdq9l0FNdQGjRLLXdGGKvsdrPOfL
         Ky9fZPhlqbzafKd7jhJk+PSGa0tAcCU6rXgYih1N5M9jkCz4FNKjgm0qd85qMowiFY+S
         u/HxwN7r3DsBeuMEX1wr8rONxotiYJspJ39+NmgFESfBIF3Pgvw/3rKP+hB0rvkGsZJz
         kLo9twqeudzllOvtsJ9lHm4hZPBpWuzjrwR/KOf8LwXZXdVgLyLkIvYtcrd+iGbj1Z8C
         A/XZwqfBwwG0cXh9JnAqiq4qjAtin0wG+lN4VVXnWQJlV3WxT3rU4bCeE4I34b0kZoNZ
         BcHw==
X-Gm-Message-State: AB4q+uHGRdVzjuRwBzFQnQtGJAuW/JUQrR/f6otL9c7fbW+UBJUuksS5
	chhKgL4sBeK7MaShVT+zu0X4cj0x/cRaLFzoZgxmhUltuedqTDZ5CGjjG5TiFWmOvmPhrxZEf+3
	RrtSHWnYxqo3jqsn+/G7faSgujgTkZ1702oEp1CzzAA==
X-Gm-Gg: AZFdTZcT656VQNC5MRteQVaYztpv7UKePmlnlp77OmPLvRCnYYw2sveCoHYgyFYnm5t
	FYq5rffrZbJHI9DPm6Vl/ng+02uwiNC7HPU72crlKuSPY2LjzGupQFy/64CmVzLEwGBTS6MzaVp
	a2Ne0rCjCyknCtdfHbFVAxB8r3VWV9n0lNI0KvZx5W5vdgu8IlyTFTkFxUHpkQod49OrgLWy9Tg
	EuDVD2dcVAdXnRJERnrScOURfPLKTdWBqgInrJzCVMp0Z4UWtLRoAxnGLowraktzR4IrOOALJTJ
	c2jcskUPdYnPkd5X7L1o0W8k4IKozsjx4YagDg7rBOeVV0EQYUdzILzKk6Dn5YnFpVtKAFyfYzG
	jMrXdV9B0iZXGOMdDHTsHju4lxY6DpdsbUhaqigAeKF1b9yYAVvYs+5uXqMmYwLHOkrodc2l/g1
	a2Ayy0tyNxXWBqn6V6dQNnP6RT3vcD1zwgwcIh7Pr1uYPThJ2VHj68QwfLodbyKlscnKt7vsKn9
	w==
X-Received: by 2002:a05:6214:19cf:b0:921:d246:a90b with SMTP id
 6a1803df08f44-92436690127mr74394246d6.21.1797461802290; Wed, 16 Dec 2026
 14:56:42 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Rahil Panchmatia <panchmatiarahil@gmail.com>
Date: Wed, 16 Dec 2026 22:56:28 +0000
X-Gm-Features: Aa3M54pdxUysXiqQODDZkkfxw_EMIep4WzLLPSkRjyOSLdUiydG5Ylf8CoCGR0I
Message-ID: <CALr+1TCgy1EfxY_NJXdrN9vZv5Af3VxAagph7dsz0tQCZ7geCw@mail.gmail.com>
Subject: wifi: rtw89: NULL pointer dereference in rtw89_ops_tx when injecting
 on a monitor interface (RTL8852CE)
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ping-Ke,

Injecting a frame through a monitor interface on an RTL8852CE panics
the kernel every time. The crash is a NULL pointer dereference in
rtw89_ops_tx, reached from ieee80211_monitor_start_xmit.

Hardware: RTL8852CE PCIe [10ec:c852], driver rtw89_8852ce, on a
Gigabyte Z790 GAMING X AX (BIOS F18b)
Kernel: 7.3.8-1-cachyos (CachyOS build of 7.3.8; I haven't tried
mainline or wireless-next yet)

Steps to reproduce:

  iw phy phy0 interface add mon0 type monitor
  ip link set mon0 up
  aireplay-ng --test mon0

wlan0 was connected in managed mode on 2.4 GHz channel 6 at the time,
and mon0 came up on the same channel. Adding mon0 and pinging the
gateway with it up worked fine. The panic happens almost immediately
after aireplay-ng starts sending. I reproduced it twice.

Trace (recovered from the drm_panic QR code, so it starts at the
Hardware name line):

Hardware name: Gigabyte Technology Co., Ltd. Z790 GAMING X AX/Z790
GAMING X AX, BIOS F18b 11/09/2026
RIP: 0010:rtw89_ops_tx+0x3e/0x100 [rtw89_core]
Code: d3 48 89 f0 49 89 fe 65 48 8b 0d 25 f6 fe ce 48 89 4c 24 08 4c
8b 7f 60 48 8b 72 40 48 8b 10 8b 43 28 c7 44 24 04 00 00 00 00 <80> be
90 0a 00 00 01 75 56 a9 00 00 00 02 0f 94 c0 48 85 d2 0f 95
RSP: 0018:ffffcc0b6a713848 EFLAGS: 00010286
RAX: 000000004001009d RBX: ffff8b060453a700 RCX: bee5496a79b09f00
RDX: 0000000000000000 RSI: 0000000000000000 RDI: ffff8b058f300a20
CR2: 0000000000000a90
Call Trace:
 <TASK>
 ieee80211_tx_frags+0x216/0x310 [mac80211]
 __ieee80211_tx+0x9e/0x100 [mac80211]
 ieee80211_tx+0x11f/0x190 [mac80211]
 ieee80211_monitor_start_xmit+0x2af/0x340 [mac80211]
 __dev_queue_xmit+0x900/0x9c0
 packet_sendmsg+0x175c/0x18e0
 sock_write_iter+0x158/0x1c0
 __x64_sys_write+0x251/0x470
 do_syscall_64+0x93/0x390
 entry_SYSCALL_64_after_hwframe+0x76/0x7e
 </TASK>
Kernel panic - not syncing: Fatal exception in interrupt

RSI is NULL and the faulting load is at offset 0xa90 from it, so it
looks like the vif (or something hanging off it) is NULL for frames
coming from the monitor interface.

I'm happy to test a patch or collect more information.

Thanks,
Rahil Panchmatia
