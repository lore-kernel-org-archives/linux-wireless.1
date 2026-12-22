Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976314;
	b=A0akpuMctsP6fqtghfdcK+9q83ZmoiAncgOH7NRWkkXZOQqqbSgsAcRaqNTxvC1sdJ8P
	 ap3Z6KQAZ6+T1ef7bka8cfVKaBZPys/+Mv1lrwc63QglRVCsPPZGgQ8CEAUg1auBV0Qv2
	 nBfw2R+xrinH0844LmVpjtDsWnXwZwGQR4f2yqenT4Y34zMAIbq7zv9AeVPMPq5XRFb9U
	 HiFnz4Vnvujm6wcSgDkP9KoKWzG9+bR0bNN8nLzDUJ9DMWX+klpZvkCNlBygIALZkeG+f
	 Ybm4sacyRuwcDLbem7+nUl41sfM/ZemcGZ1ZShIC8cqrLwuGmjEf5VhZC8CNRaTIwYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FBVw8bWndWDvnrQ8RmHuoJeW8jsRXHNifkqdBBaEx7w=;
	b=JMVH9UXWWd/C1fZozTDoz9m1Vhktyw/wdrt4eIxdt9uEcZaNOs0N2h6NEPJxGo5y05/E
	 kbMYHj8TzZ0DL/E/1kFBdNPwnMEcxVWyPBT5TaJoNhFdqkr5pIFVhz1SwE2Ma1p2NiDD2
	 RdrLRwyXO27nxGvbvBETUSZzVjyC4C0o1SmdGd4yWKSgApkwhPh2TM3aKoU2YBajtNFOW
	 yW0xojb29YNQu/mtDj9N7DugZLHKJ9/khAEDaedTVwDT3z+3ymDMUJ7/NzG9vI158Yy+s
	 icWukzxWkGHU3L+jlr0adi02D4+wY/ijpUs2UIKYuFY/JQHrmdMBwhwgVRf7ujuA3MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ca+QQecP;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510DA606A336
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510DA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ca+QQecP
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-72fdbc0d8d6so460557eaf.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976313; x=1798581113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FBVw8bWndWDvnrQ8RmHuoJeW8jsRXHNifkqdBBaEx7w=;
        b=Ca+QQecPT0ns2tpMBeS1m2OP7Od1HNRf6fKZ5kfg08/yXGEu2JdIEJ9A3TwHKYtrZ3
         vRQ7jZKV+xH56CyzEAKCY3EOSVFcwAS2T+99dnvSYsaJ6KvTW47zN0N4ctgIcYVrV3oZ
         ZEgUQiuUOjXiuTih9CcKCidPlVTTjkdVVFyZcPF2ZATPk/EOg7dpfUp+ImIVx2qYV9Xo
         Enu8bQccT60HbKqeMxbhxUbM6j+CFLY/3OYoIRWM5opKET+7ZTV6h8oaJh0+QqCgG+g1
         A+OWIeSpo0KFz5xo40xalFoqS1TKFA+UOrTfwm7aVJgREyfR+cImjnk4nrjp7MEDyAA5
         3isw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976313; x=1798581113;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBVw8bWndWDvnrQ8RmHuoJeW8jsRXHNifkqdBBaEx7w=;
        b=QDYqHMu+UduizcPoHEOFgwfcOKIJhXHSja+hUTxB/KSUojh8iQVOZVQL9T+in+nWYx
         5FGeOrkvGRBvDR0NoBgGV/gM+BHP+gUUmqv3S/n2gqBpOr72lE/c3w9wtMMmTKkZQHQ7
         L5D2fCEZaLsufLgyysYqcZSbqKIKyIbChyPBbaSHtUlzJi/VzV0Ryde1p7mzwbuqYFQc
         fsXCjhZ3dM7x3LIZWrLcm8UObH0ioYRYP0z6GJHcLJyN6kMZ7YYs/xF/IlwrKK26rV9K
         GLo01q7as0piDba6ER0wSrlCg46NSBibBPOfbzESWdSyPh9Cj2HHkwnjuYpmlBXf0ImD
         +nSA==
X-Gm-Message-State: AB4q+uH/qWuWnx02RdxExY5SVdn8tcw0ZuX5I6gj/VJhNAdhwe2WL6+F
	0We6AgmdxztNANifWF5x5zaix5rj0r+VQzbZkll/dRPti1S4lLD9obG1
X-Gm-Gg: AZFdTZdlgwspb1jan+KfDEhQKlWWOI3DryrY3UUkoly51AsoqnjuNulUeTf3RHsCjap
	G2UuVIsgDLEpfNU/HV1aQP/1/TAcJzDSe+H9pR1yMj6SvoTh68DA95V4hZFSJfA/khUk23e6bwS
	0elnu4t0K6x79RDs76JwAF7X85Iimh/cJvVQGWJTmyaaSOwKB52hImVAdQ7IRna+G6r89Mm4TUW
	kYIsT9RCce5mw8r0xzd48aFVWZHQPrAPOvLVM9F3goT5qBCEyqbJSdJflbFoCyMK04+DIVkAvwj
	+POK8Yn1dFs/ecUZdjzujPAXMmqirdPeCxklaFbCKlSACHB5GeM0JPOL/GsP5otJ9nUM5m+kB+h
	LikYOONE4G5OLzCSYLReeun4gYGD35yH+y2IIDBVyNYKUHcz8vYd0F9XJr4HgjjTlFMcHwhpbXY
	Bj8GiSTg9Fnr8KrAYVxmISqkaFordmGRJ60cehiebY9cnpXEeQSN0cYh7d1Yg3Lw+q53PfwFFhY
	RoMM/4EZfwH1vQseJSowwTUcvFdfflLbT04g0YTrEfhkx2NO0mcCgtrY9J+L+Mzl22YEohOrH3L
	HCWcjGZJIdA1a5YjyUjDe4fydavFGUIxT6x5yrBiWAoDLZlqpIvviHdfAI/B/DtxCOzh1+EvZcF
	bjsbha7RwDvDuP6BUjp5/sx0VyP6KEgGg54oDBZwoG80x10WnuNxw5pwSZpFA
X-Received: by 2002:a05:6820:f027:b0:71b:bfbf:d457 with SMTP id 006d021491bc7-73ac6398c64mr2697713eaf.50.1797976313264;
        Tue, 22 Dec 2026 13:51:53 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-513118217e4sm10373557fac.5.2026.12.22.13.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:51:52 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>,
	Kalle Valo <kvalo@kernel.org>,
	Po-Hao Huang <phhuang@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtw88: fix skb leak when hw_scan probe buffer alloc fails
Date: Tue, 22 Dec 2026 21:51:49 +0000
Message-ID: <20261222215149.2691389-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

rtw_hw_scan_update_probe_req() builds the probe requests on a local skb
list and hands the list to _rtw_hw_scan_update_probe_req(), which
consumes the list: skbs are freed as they are processed, and its out
label frees the ones still queued. The kzalloc() of the page buffer at
the top is not covered: if it fails, the function returns -ENOMEM before
touching the list, and the caller returns the error directly. The list
lives on the caller's stack, so the probe request skbs (one per SSID and
supported band) are leaked.

Jump to the existing out label instead, which frees the (NULL) buffer
and the skbs still on the list.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module that builds an RTL8822C device by hand
and calls rtw_hw_scan_offload() while fault injection fails the page
buffer allocation. Without this patch each such call leaves the four
probe request skbs allocated. With it none is left.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 10d162b2ed39 ("rtw88: 8822c: add ieee80211_ops::hw_scan")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/fw.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

Based on v7.4-769-g64d0b2eb8742. It also applies unchanged to
next-20261221, on top of commit 432441d951ca ("wifi: rtw88: fix skb
leak in hw_scan probe request length check").

Not changed here: when rtw_append_probe_req_ie() fails,
rtw_hw_scan_update_probe_req() does not free the skb it got from
ieee80211_probereq_get(). The test shows that leak with and without this
patch. It has a different Fixes commit, so I will send it as a separate
patch.

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index 945fedcd375b..cc2219f06962 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -2053,8 +2053,10 @@ static int _rtw_hw_scan_update_probe_req(struct rtw_dev *rtwdev, u8 num_probes,
 	pages = page_offset + num_probes * page_cnt;
 
 	buf = kzalloc(page_size * pages, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
+	if (!buf) {
+		ret = -ENOMEM;
+		goto out;
+	}
 
 	buf_offset -= tx_desc_sz;
 	skb_queue_walk_safe(probe_req_list, skb, tmp) {

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

