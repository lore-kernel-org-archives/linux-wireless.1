Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965384;
	b=mIn35if7tCgixa9C4DiXhox6Gja7mz8EWYayMcGqrk03iCCsssPubTYzOCTLXYKx+zyM
	 4SYj6ZSl3CFGP7yb4Z+mItnyPWD7yXd2fS5897rs3qdDWRBit8vUvZe5Y129wadTlBuEO
	 HGtT/IKRCyEM4+khdnuAS+QCLB/z9v955MJ38WZpLSRKlFLtyX9iP/W4j3st0NynUZjL0
	 Dgdf230M/f2JkOw19B8kEFu7L4CaeBTn2W+5ptG3fH8H1TEOu4mP0MHd44cLelTSdp6F4
	 s+SO36fyVIU+aAa/EANbJfrguTMjXVBPJ6vvZ1+VpgpP4XcXa857DMbqxqfkSS5+E6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xfzsZcynRlZ16fuxSy2J/UIZxKCNHoHVnckfOc15kVk=;
	b=aPD13RSH0YhpjZkRqpxeU0OjxzCrZM6FgTmdclBIXzFFoEF7Vbd4exuutxodOa+Btepi
	 EVN2fZRpRIpbcbB7ykNbkNsdH2JCavF+UzAjar0y3Uln3cefFMXDNvBuk+Q3+3U+3PnG3
	 +pJTs83lZfdo/Vupk9nicWIDJXcE5z6y8V6rP0YbYyi6oABIuVQA/GEBn+DZWuqf2PDXr
	 OEqORsNFiGLp1mZlaoxfq6lU3JCMEVm6zUG/hwnRDJw4ivzqRRG9owVMC2g4dQf5vlRpw
	 zBjOaRp6XOC9kq1nxVcoYHmsPWwzrloUx+oymPNusSdURCubPFBY2ofnCUapO7SD3Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsUENpWr;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265C9606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 18:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsUENpWr
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8223295e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 10:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965382; x=1798570182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xfzsZcynRlZ16fuxSy2J/UIZxKCNHoHVnckfOc15kVk=;
        b=UsUENpWreWukBtS/UYOaYcuHULu0TkjiyVYE+08xS6EfXsScy9RWws8GAK+N7dcohD
         SoXbM5nfszQV4D9JR7vgt5t+oXRS1mjenI6tXN5y+lGjnvnC8VcDzxBZAal3tWKu+AQo
         gzCUejWpFg/Ez48VcT6z5S91xq3BtrzrAIIvxnyI9nhFVuiP6G3pTSlpJIHtFH9YLUFi
         h2SUihg0iMnuB1COOWOXq7TTePP+YRzXebSaAjvpxClwQ1+FogSj6oXvtBmC7Ul5nAyn
         7wccQElDOs18+bTK6bkr9ZHRtKhruJXo+3sCkuHIuGQtjnH0B5ALyZGnoMw5Ek1TwEKu
         lDdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965382; x=1798570182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfzsZcynRlZ16fuxSy2J/UIZxKCNHoHVnckfOc15kVk=;
        b=oAAjfF00p4rQ6a963NLzn8aJTN46WClORID6kstpBq4NjEZ1NoKZR6Dmv5Uf6est6U
         b3FmRd7wGZwqYmSP+9Gj9F/GjyoP1/D/AXxYgsZm4eqHUsd73CXLsDK/uUyyfvQw2hKa
         i0XINW3PD+8bCNMMY2W5Q+GR751JLA5+B2e8Tda4iKwrJP/2Tb4d96XcS8vdd3bDlYBk
         LZNqjTMWfFJbe7hzVyp4WbFoAIYXTlstd+yoYRXjYhUGLS2tD8Bny+91e/a87HEs7WZz
         rlw8IrMwPdmye65rswz0LeAHUxoI4N8rroShijNf5s1grs/KS2AQDdFc9sb464ktogsE
         HehQ==
X-Gm-Message-State: AB4q+uFRYWidzaxb0FhxdbvRViCebepDQmLKvI22/Kv6SyewZAJZTI1P
	n4JzRDA6GOWo4rVccH1LY5T5iRLq4LWDxCqSB91rdggUW6V5uyK7RVMcmmcotUkb
X-Gm-Gg: AZFdTZfkoyu3n3Vi3TBajXDTT41VBLQjJ0fEHn1nJrvVc1htrHLAiOBvH+E+Dgs8yEW
	iGMs4Lq8bQKnVYsaN1WNibr6W+vWBheMU19EGX0w96cWW9KD5CethhPis5WqmPzIqzLOCEw6LrN
	Kdf/INL/PT29yhR0k9GzsFkxiQPWsWX/xQ1cWc43OMEHVhEzTIJqLihORpkEJYg3nksND9cA/gS
	3G/xfrc5St/6QkqoM8AFxY+ZIbIWpembZZFWfOOQmuOOi0PXkojIzQV+Ha4vQR4pz+O2ocS0Am/
	QfSkMkm1Vdn0pHDYSMRKZQUnBIqwgM9Ot1tUNwPuRPAsO8X3tBde+TSN5E/Q+BiOJJjh8/haNvj
	BcpqW2N7LynWln/sVIBKicgvpwpHc301whyVkZyK4R9mfVWAqun6JWEWLmtOpTise1kIZrsvJLa
	tGasjzXmuZuIL0Vd/zI0QwlXemQCVrqFDLjOFfGX6QqYieosXdQ2rdGCgVwZJQkmfKdmud1ATLZ
	GM4f7Tv16f4rfle1778Sk2XYE+0+boZga3yxiCmNJfJpCLdkCeKwbItkxbywJptSOvkurkG/ITS
	55zq0nS+dyukN04D8YsPlGjC6PirZK+rxZkL0tVnRGgdajh5QcGiA2SpY/8DRV9BceErIoPb4Un
	ZsGHkRcpzWBcMJo99LO+a5FOl4xIkGTkWGtC1wkUxwaEnkK/9cXvubLphrjl9RmBPue2PCL7rUh
	/oD48JPws1zzXdvSyqYgvptSERTkNJyYD+GjVnS9stmXPNsY3bquCK5rX21Fe7Mx3NNgOqBlTXn
	/pEZ9TL3O0LO9p7eMjpB7kc
X-Received: by 2002:a05:600c:e543:b0:4bd:8bad:b53a with SMTP id 5b1f17b1804b1-4bdcf85bd3amr45485425e9.2.1797965382314;
        Tue, 22 Dec 2026 10:49:42 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm4686155f8f.4.2026.12.22.10.49.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 10:49:42 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH ath-next 0/7] wifi: ath6kl: fix the removal of interfaces
Date: Tue, 22 Dec 2026 19:49:34 +0100
Message-ID: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The removal of an ath6kl interface can free it while the receive path, a
transmit completion or a timer still uses it. A removal of the device
while an interface is up hangs with RTNL held.

Patch 1 fixes the hang and stands alone. Patch 2 fixes a deadlock of the
device removal with connect, disconnect, a station query and ethtool -S.
Patch 3 moves the AP channel report out of the receive path, so that path
no longer takes the wiphy mutex. Patch 6 needs that. Patches 4 to 7
protect the removal of an interface against the transmit paths, a
deletion or an addition during a device removal, the receive path and the
timers.

Patch 3 has a small conflict with the AR6006 series that I sent earlier,
in ath6kl_cfg80211_ch_switch_notify(). Whichever lands second needs a
rebase:
https://lore.kernel.org/r/20261130095042.41330-1-pepe.schlehofer@gmail.com

The series ran on OpenWrt 25.12 (backports 6.18.55) together with that
one and a few other ath6kl fixes, on an AR6006 over USB with one AP and
one client. No run gave a WARN or an oops.

An AP interface was deleted under hostapd with the client on it, and the
client came back by itself when the AP started again. An AP interface was
set down and up again. Five interfaces were deleted right after the start
of their AP. The module was removed with the AP up and the client on it.

A second build had extra code that holds a path at a chosen point. With
the removal held for 2 seconds, a deletion waited and found the interface
gone, an addition was refused, and a debugfs read gave up at once. With a
deletion held, the removal waited for it. With ar->sem held by a debugfs
read, the removal waited for it, and a station query that held the wiphy
mutex then gave up instead of blocking the removal. With a received frame
held, the deletion of its AP interface waited for it. The extra code had
also armed the reorder timer of a station of that AP. The station went
with the interface and the timer did not run.

Josef Schlehofer (7):
  wifi: ath6kl: close an interface before ath6kl_stop_txrx() removes it
  wifi: ath6kl: do not hold ar->sem while interfaces are removed
  wifi: ath6kl: report the AP channel from a wiphy work
  wifi: ath6kl: keep list_lock while a transmit path uses an interface
  wifi: ath6kl: hold RTNL while ath6kl_stop_txrx() removes interfaces
  wifi: ath6kl: wait for the users of an interface before freeing it
  wifi: ath6kl: stop the timers of an interface before freeing it

 drivers/net/wireless/ath/ath6kl/cfg80211.c | 121 +++++++++++++++++++--
 drivers/net/wireless/ath/ath6kl/cfg80211.h |   3 +-
 drivers/net/wireless/ath/ath6kl/core.c     |   2 +
 drivers/net/wireless/ath/ath6kl/core.h     |  18 +++
 drivers/net/wireless/ath/ath6kl/debug.c    |  10 ++
 drivers/net/wireless/ath/ath6kl/init.c     |  34 ++++--
 drivers/net/wireless/ath/ath6kl/main.c     |  49 ++++++++-
 drivers/net/wireless/ath/ath6kl/txrx.c     |  48 +++++---
 drivers/net/wireless/ath/ath6kl/wmi.c      |   5 +-
 9 files changed, 241 insertions(+), 49 deletions(-)


base-commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
-- 
2.54.0 (Apple Git-157)

