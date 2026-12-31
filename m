Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677776;
	b=bF+azvJb+hfxOqVKx6/mgTZqoSGWK9FxCT++1f64u+9QAGzb6A0Av/cl5f7CNimBUWTs
	 97P8caOBzmiwjfZ4UjHGb+6rlEniyz5+8xVYZaVb52hfdU8AIPinrKndg3Hf1B1sMZfTD
	 lwhSpxJrnyeQCE5e3MMf9wQ4vgoqxndQNpYmDc3UmC0IVSAQ1hBQYdi3IbEXJMAeg94vD
	 l8nNydswJL7FN0xqKGn3XLA/DdFNrPFOX5NQOlzg3ZnDck/MjYHuBH3wymwOGTCisqSgh
	 y68lOnj5NufOyYwYS+sY0oUKeH4w3pIiFJNvppNWCq9rGJqryiAhpOQmVpUZersjPiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yMIPPY8T7vWy2r5tJzHNv0v5UPX1Kj1x1uKOC4htxuE=;
	b=CB/YrpMT5tcL1LTUcDUYs+/jY2H+vpgVVQjqq8hHcI13Q9527vWSTKfaJAxiPTNNOQOm
	 /KFrl4L6JpkSyMBAEpm+1lSnqJNcn+30/Rs7eo82wpAkrFXpspvZmZ4ZkKB8YKroKbVC9
	 JdtQLQ9NVhBcMdMfWP48Qqa5adqbXGIRSc36/cNQsemn9VuyZL7Z8L7D//8X2Atzy5I6P
	 +tD01q4XVLKmavkn3xpeNurZ4BySfkNs11BDN+sZjc5ElrUBeKCLT09VmX7jma9m1KIPI
	 qyiLWsJtpV6ErJlnlPgXiPEanjdWueWN69d/+yCHEXSCikb3B4vZ23vEhAEDXjuoSBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J7+/kDrU";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BB6606A684
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 00:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77BB6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7+/kDrU
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so14370289eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 16:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677775; x=1799282575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMIPPY8T7vWy2r5tJzHNv0v5UPX1Kj1x1uKOC4htxuE=;
        b=J7+/kDrUx4FZFOUsjHjkK3xe0QLen3LOrVpe9QyydXhrhUUwlBv5lh6vdFWqz6SHs8
         g86v682lZoeL72+UZ9Ix+SgNKT4bYclC3Vk/KPtglSVc0nf8lbCJ045enoHZ12xlV+v8
         TFZfgzm9+eIAKjmsZ8WsLet0ZDPD+e+y+aD0vUPXN/1DIub6wDIQtDiC7WnhT5lJ2dLW
         A4UfPO0ooJMgJr+bqMaqxZ/RtUqMk2GnGGGvoQxjzTXtWomnfLT3Lkb6MHv3UY6JSdVs
         OY6kKH1Az+509WqiNLsJkgmRflXyZ5JoQOHey2flRtMcMHSUs8HKZvzwmh2x3pvbHtTy
         h32g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677775; x=1799282575;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMIPPY8T7vWy2r5tJzHNv0v5UPX1Kj1x1uKOC4htxuE=;
        b=Ck34YVDv5gRj3R5wNKOfqxdhqKYOvS/Yw1BEQ5OsNL05InSfbzkJS+bok01lVbZwyv
         B//8Xkw1XpTctK0AY12F7Z9OstgfXgpynW+rKYVVqc3Sddff6t11S8C5BDrt6+RvAmoP
         R7yke2t6ztdMdjsGNI82OUDfD0BhGshPqCn8BYiOE0yWtk4Gs9LmuHmgvq7AJW+9wC50
         a/6QyUPwl2DioMafRMJ+m5KgetusN2iJTo1OrgGYQfLwzQwU6TxW2L6EP8YbYQJJu9gg
         /UomBsXWampT8yPEhWX8o+BoBJNTLtyB5WEt5kZrB4irt8E5JCfgaWFH5uHUAZ2gcB65
         xbDw==
X-Gm-Message-State: AB4q+uEoa58I0AoVOzGRlt9QLtdM2GQJe5NZ30ZvaIHdNU7UpLkOvwN5
	0PnV40t8vEcbZgIvJd+lMhVrPSNM0YtHFVEj5BL92x5dgtbqptf6CPRt
X-Gm-Gg: AZFdTZdKNXpL8JOyJcqAawBNb/ztNjBMswXJuSgq12+OlbJanbffRRGwYBXHlY/usWD
	kdAOqjW0q6twnmz4xV3/enppFYY2JxMAU7fOe+yuET4QoLLLbizXVNOvmqtvpIJr9Ibvjrxvv7f
	nkIOaK3TIo20FpuS1V2YLHaIjbxKkXNYufgiBGhv0+tQg42hgeFdrulhQewLYFqclRp0loLH9mp
	+MRe/luXqm6ipZwruYIANEvSlCiMI//M+nhC9iY3Sx3s7iH5t4Uc1DrRto7I2xxyn9hJmDd6M6q
	3OVceQc17bRv3ZMx1ohD+DY9oeUZDJe+hVrjkyVbszqk2Ys6ul+Xl4uHDZABZqM5R3qxjuM+nHF
	o6jxHo04Vvnx+O5j6aBzLDUQNpDBSb5v40G/zTgDMFVCxnpmSFm4K29UeIYuvBHGO6DoLRc0hgY
	k6azYlpFQcGqo6V8z0WLW51dDgqYhF+g7D77GZQqlVCDxTB+ZjE8TVsFhbMrAhyHyBXiiaB3Bus
	dr5N78Y7ZXZ2WOi9UtilPc5e0WAueksGYFCruodW+SE8TEuUEhXGBcRxRsXzN3p3ufLDkCCU6vD
	dXmid5eIwXtEr6XUcSEWi283yCr/mRBkSJ1JjP7d2NVFhRa7tJXRNbfN9zf6XngY3I4klc04piE
	uvmOgQoWRH88f6qfMb8Y=
X-Received: by 2002:a05:7300:f692:b0:38a:808c:bc57 with SMTP id 5a478bee46e88-38b278e403cmr39059740eec.22.1798677775342;
        Wed, 30 Dec 2026 16:42:55 -0800 (PST)
Received: from mpc.phoenix-boa.ts.net ([105.208.111.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm32540939eec.5.2026.12.30.16.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:42:54 -0800 (PST)
From: Denver A <denvera@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	regressions@lists.linux.dev,
	Denver A <denvera@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: cfg80211: clear wdev->connected when reassociation fails
Date: Thu, 31 Dec 2026 02:42:37 +0200
Message-ID: <20261231004237.1120734-1-denvera@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When a driver that implements .connect reports a failed connection
attempt while the interface was already connected,
__cfg80211_connect_result() drops the old BSS and clears ssid_len, but
leaves wdev->connected set. 

From then on:

 - cfg80211_connect() returns -EALREADY, because wdev->connected is set;
 - cfg80211_disconnect() returns 0 without calling the driver, because
   ssid_len is 0.

wpa_supplicant reacts to -EALREADY by disconnecting and trying again, so
it never gets out of this state:

  wlan0: CTRL-EVENT-ASSOC-REJECT bssid=xx:xx:xx:xx:xx:xx status_code=16
  wlan0: Trying to associate with xx:xx:xx:xx:xx:xx (SSID='xxx' freq=2437 MHz)
  wlan0: Association request to the driver failed

So one failed roam keeps the interface offline until the driver happens to
report a disconnection or is reloaded.

This path used to clear wdev->current_bss, which was also what
cfg80211_connect() checked. The commit below split that into the
per-link BSS pointers and added the connected flag, but did not clear the
flag here. Clear it, as __cfg80211_disconnected() already does.

LLM assistance was used here.

Fixes: 7b0a0e3c3a88 ("wifi: cfg80211: do some rework towards MLO link APIs")
Cc: stable@vger.kernel.org
Signed-off-by: Denver A <denvera@gmail.com>
---
This was discovered on rtl8723bs, where an unrelated driver bug made every roam
fail, and reproduced with brcmfmac and virt_wifi.

Tested with virt_wifi and on a Raspberry Pi 3 (brcmfmac, 6.18): without the
patch, a failed roam leaves it stuck offline. With it, wpa_supplicant
reconnects by itself.

This used to work: 5.19 recovers, 6.0.1 gets stuck (both unpatched,
virt_wifi). I have a reproducer if it's useful.

mac80211 drivers are not affected, as mac80211 reports the disconnection from
the old AP before it tries the new one.

Not tested: ath6kl and wilc1000, which look affected from reading the code.

 net/wireless/sme.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/wireless/sme.c b/net/wireless/sme.c
index 7a6cbc2e0..50bbad20c 100644
--- a/net/wireless/sme.c
+++ b/net/wireless/sme.c
@@ -840,6 +840,8 @@ void __cfg80211_connect_result(struct net_device *dev,
 		wdev->connect_keys = NULL;
 		wdev->u.client.ssid_len = 0;
 		wdev->conn_owner_nlportid = 0;
+		/* a failed reassociation also ends the old connection */
+		wdev->connected = false;
 		cfg80211_connect_result_release_bsses(wdev, cr);
 		cfg80211_sme_free(wdev);
 		return;

base-commit: 82d24687e952478cfa364386f16db49a3e55ade9
