Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=152.67.88.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199640;
	b=Zk4KWDGtqks3BaMxiEOE2BsXX7rv5VAlSPFMB+bsg+nR3KbDjfNzLf+U7e/CgBvOQoBX
	 FaHyXoRhB1j1xp79QRfr6fW0U0TeqNDYPsBAhLwzhAUIV/cCLQ8VHbFjq1hVO6nKmKJ2z
	 HRLehAmD4hlo5WGyXCQd+n9BZcBqZ9/XXWhSmNZgICstHG95qhmiqSPKLGEVrgbnN3wIc
	 Do+900yRA3JKPthSZhtMog9mB0VbndlsCGcT565HYFVsIwaZV3IowdrvDzYW0hYN3EYjn
	 zcRDIvLHFRxDnl68q9HqYyyVeYCaiu5ILF+63tgX64ZDeHRAyQAbaVYNEaOQbiyNVmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199640;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nf+Lqu97Pv2/uKE9856Q3rRPFI5Ec/CSPo5oxCkeDKA=;
	b=gxv9wk48HXh1STxO8pxJvY4nzqgCmLiJqGzUEEpp/K8cM+Q4bseY973oIuFv6W9XekDl
	 Rn7fhhvXqxp+MBlbJx7UbME43SWWhcCyudkuAYo+sgzBpsVkWqaP2jxrsRNcpiioVhsHH
	 w+YubhmonKPBpYJ3LCOYnWbeauk/lNw6A+fD5Ewi6jr1TwcJz9RLPDitbck/NmWrMt7P/
	 rce2gsWJA/Bt/WzAPtA8URnge1eAL6ddUwUS+5Gkdj2QbGMliWFPg9+7PobcGiOxjGNvT
	 m2WQF38cMG5q9ckppLGsbTHH38hcsuKgSJ1LfrmRZLZ/geKiFpRIC7FiUqIxPgLgGOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cubiculum.net;
	spf=pass smtp.mailfrom=cubiculum.net;
	dkim=pass header.d=cubiculum.net header.i=@cubiculum.net header.a=ed25519-sha256 header.s=202501e header.b=PkfVpB7l;
	dkim=pass header.d=cubiculum.net header.i=@cubiculum.net header.a=rsa-sha256 header.s=202501r header.b=HLdNFsOG;
	arc=none smtp.remote-ip=152.67.88.11
Received: from mail.cubiculum.net (mail.cubiculum.net [152.67.88.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F48606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cubiculum.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cubiculum.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=cubiculum.net header.i=@cubiculum.net header.a=ed25519-sha256 header.s=202501e header.b=PkfVpB7l;
	dkim=pass (2048-bit key) header.d=cubiculum.net header.i=@cubiculum.net header.a=rsa-sha256 header.s=202501r header.b=HLdNFsOG
DKIM-Signature: v=1; a=ed25519-sha256; s=202501e; d=cubiculum.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1796199586; bh=Nf+Lqu97Pv2/uKE9856Q3rR
	PFI5Ec/CSPo5oxCkeDKA=; b=PkfVpB7lKRj+sEAoUqONSwCUHjrDZrSONVfUPRd/Jhscm+cJem
	TfeW4x2s6iy71+aAbr9tXEOKnB6AyvAnC2Cg==;
DKIM-Signature: v=1; a=rsa-sha256; s=202501r; d=cubiculum.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1796199586; bh=Nf+Lqu97Pv2/uKE9856Q3rR
	PFI5Ec/CSPo5oxCkeDKA=; b=HLdNFsOGSKjBiTlGIsmmbzUZIXehWckQueVeqRPVPMW4CEXTk6
	C355Jmqmned9s1D80RRk4L6QwZ6eZUClmjfGwXZ2dyQtPEEbRoyUIZWyWZPbX4TuBUBuORk7SpN
	PEdciWW1fvx7O4tMYuA/e6aRj9SBnaKFSUU4mzySKlHR6U7NeXjrZhNqo41enfFl8C5BRI9e+AM
	KT2dt1aspTLk61m5L8E5EEyQ+V7MxjE6uD93y84SCjPOf79hlG5jpFyCWndn985MtrgRcfC7s4z
	rFvzI0YECjRR9unsPq5v+FzC02TEBGWdyHcweqngaAsAb2a4f2wPpUKkz6+fiVLGNNQ==;
Message-Instance: m=1; h=sha256:ZTxDnyuFa/gYxn7V8deabIoJ1FxOgQYTL2lG5rsn
	MYw=:BPOWzKNVCJiAinKx1/dp/Lv5Lfd4wS/4VV0okCCzZUo=;
DKIM2-Signature: i=1; m=1; t=1796199586; d=cubiculum.net; mf=PGtlcm5lbEBj
	dWJpY3VsdW0ubmV0Pg==; rt=PGtlcm5lbEBjdWJpY3VsdW0ubmV0Pg==,PGtldmluX3lhbmdA
	cmVhbHRlay5jb20+,PHBrc2hpaEByZWFsdGVrLmNvbT4=,PGxpbnV4LXdpcmVsZXNzQHZnZXIu
	a2VybmVsLm9yZz4=; s=v2-ed25519-20260926:ed25519-sha256:XKE1QlcEtr+5KUFks4Pt
	csUvjDjBgsiTfCKfQ5mvGtKhwrpkgzHMDZ9aloNIO7Z0HL0yNTPikPDH8KoSKeAdCA==|
	v2-rsa-20260926:rsa-sha256:oQILJsGZhaj9JmhBSclwjwDjgI3qYtlNeb64PSAqXYV03sn3
	IOkloGCG6290c/klHhRm9R5zd/ZZ51RrZDrY1kwuZ5JrCtbVY97QhltGrxZ6HITpYEd5Al1U
	QrPY+7AHXc7MZKKvOd8rbJQAhofr7wykBIOfI8hLvBQ4DJxqaz1XjfPbXrtcCGSQCbfNCZTp
	DBpQTSGbmIO0PqIVBjSSKpr76owS+8yCSbufwEI7hAo2RZOEAY6x1dWHg6nMblw4xAb3eJB7
	oYy7La/GnpoiqRsxXNxeYbrZPEqqf3FzFhmhyuB1xNtikTqlcLX1qrZk33r1X0AfGogbjDrJ
	QX2IkA==;
From: rcfa <kernel@cubiculum.net>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Zong-Zhe Yang <kevin_yang@realtek.com>,
	kernel@cubiculum.net
Subject: [PATCH rtw-next v2] wifi: rtw89: allocate rfe_data with kvzalloc
Date: Wed,  2 Dec 2026 08:19:34 +0000
Message-ID: <20261202081934.2897419-1-kernel@cubiculum.net>
X-Mailer: git-send-email 2.53.0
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

struct rtw89_rfe_data holds the TX power tables from the firmware
file's elements and is 1190784 bytes, so kzalloc() asks for an order-9
(2 MiB) contiguous block. On a host that has been up for a while there
may be none, and probing a USB adapter that is plugged in then fails:

  kworker/12:1: page allocation failure: order:9, mode:0x40dc0(GFP_KERNEL|__GFP_ZERO|__GFP_COMP)
  ...
  failed to recognize firmware elements
  failed to setup chip information
  probe with driver rtw89_8922au_git failed with error -12

Tested on an RTL8922AU (a USB 2 adapter).

Fixes: 5ee7b2ea07cc ("wifi: rtw89: load TX power related tables from FW elements")
Signed-off-by: rcfa <kernel@cubiculum.net>
---

Notes:
    v2:
    - Commit message reduced to the problem and the test line, as asked;
      the rest of v1's message follows here.
    - Rebased on rtw-next ae6b9e98b904; the code is unchanged.
    
    On the name: rcfa is the name I sign with everywhere, and it is my
    GitHub identity (https://github.com/rcfa), where the out-of-tree side
    of this rtw89 work is public, e.g. morrownr/rtw89 pull requests #139
    and #141. submitting-patches.rst asks for "a known identity" (since
    d4563201f33a, 2023), not a legal name. I hope that is acceptable.
    
    v1: https://lore.kernel.org/linux-wireless/20261107230713.3675421-1-kernel@cubiculum.net/
    
    Only the CPU reads the tables, so vmalloc memory is fine for them.
    
    Test details: the out-of-tree copy of this driver (morrownr/rtw89,
    which carries rtw-next as of 2026-11-05; hence the module name in the
    log), kernel 7.2.15. The failure came from replugging the adapter after
    16 hours of uptime, when the Normal zone had no free block of order 8
    or above. With this change the driver probes, connects and unloads
    cleanly, and it has run on that host since 2026-11-07. A test build
    that always used vzalloc() for rfe_data, to exercise the fallback path,
    put the tables in vmalloc space (1196032 bytes in /proc/vmallocinfo),
    showed the same debugfs txpwr_table as the unchanged driver on the same
    association, passed traffic and unloaded without warnings.
    
    The problem was found with Claude Code (Claude Opus 5.5) while testing
    the driver; this change and its changelog were written in the same
    session.

 drivers/net/wireless/realtek/rtw89/core.c | 2 +-
 drivers/net/wireless/realtek/rtw89/fw.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index 3a80ac8dbbd9..273546964f45 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -7839,7 +7839,7 @@ EXPORT_SYMBOL(rtw89_alloc_ieee80211_hw);
 void rtw89_free_ieee80211_hw(struct rtw89_dev *rtwdev)
 {
 	kfree(rtwdev->ops);
-	kfree(rtwdev->rfe_data);
+	kvfree(rtwdev->rfe_data);
 	release_firmware(rtwdev->fw.req.firmware);
 	ieee80211_free_hw(rtwdev->hw);
 }
diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 89559454ebe2..654bc2ce7428 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -1285,7 +1285,7 @@ int rtw89_fw_recognize_txpwr_from_elm(struct rtw89_dev *rtwdev,
 		return 1;
 
 	if (!rtwdev->rfe_data) {
-		rtwdev->rfe_data = kzalloc_obj(*rtwdev->rfe_data);
+		rtwdev->rfe_data = kvzalloc_obj(*rtwdev->rfe_data);
 		if (!rtwdev->rfe_data)
 			return -ENOMEM;
 	}

base-commit: ae6b9e98b9045e47f609ec2a8197a3f3109627cb
-- 
2.53.0

