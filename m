Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651791;
	b=qnCXyvfrB/JLNmv4MYIHNzDfJx/PQRYrWQsX5q35dnqO3GotvUA/GL73IpcNKm08m/6x
	 snyPLto3Q0Y3s8fn88726NPWQp4JvbPh0j9eK9cUHPewGuIV+7RSeMO0NMiJVBzjGvnpB
	 q9LOhMGcNUttYOl7bX1rH5PvieE0eVAoS8bmks8TXROYSXp58bG+Gg4FD4OYxsNt2nFmN
	 ll/UdvpOpNscrGwpDKfcaiNJsiB+AcAFLQgXvck7KziLSGftMUpZomM5c7lEDROu0/j/x
	 rY4K6uOJdwSuTn1BV+rF4d9w3HK8Q3Q43eeWhRbNfmv9AEi1FidmbMN+LpjZ2jtxifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=2oD7tWS20iiOE1c0sIT8FK8v6EjyQTHHNx890WV6Zrc=;
	b=UfRYKHpQjfHYpxdOqMIGVjiz/cufBU6EG0ysJpotGnuQbSkDohgOgKEkyKJE4rSsTvQU
	 3mar+C+NFfUoplIjSqNfBqe7ilCNmAnvCo0HMn8En2+OB7tbtPQl2O9kqo6dw1gPxRqB/
	 Nh7uambeYsMUZH07GJ+S3qZLN7ed25YRSzp+nXm3rn3Y9n4qPemRXDKK5T6vd9ZUuV0rj
	 YCufOqsr0VfuSHeLoWTUjokxkD41/19f+OU9CADRkVcQv0/gnQAxJrvx6m7zR/kiLxJnP
	 70O6Qxg435diSzVRSI/y32kWGHrisN0z/0WXPx74a06qXS3DjMGwSjyO1Fu5MX2eVrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJQzw7NH;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682F8606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 13:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 682F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJQzw7NH
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f045b921caso22896435ad.3
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 05:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651791; x=1797256591; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oD7tWS20iiOE1c0sIT8FK8v6EjyQTHHNx890WV6Zrc=;
        b=gJQzw7NH3GTsU1mi6XgE5xXIuPbj/PxTUo9kSRDKLgjppN6FcXR6RjZgMtF/Wte09v
         ydAwec6Rv44UTBFfzBpFdQF5KDzmBKr9ct7ZEysciz1aFUjyiIQ4FCgChNBgv7Wpdcpu
         X+V+/a5QMXr2nkm8oFOhYv+9H7jUhKkSJ0RikTLDpd8agdacJe2VjNn3YoUVSxWxVdrY
         NuXY0oeeAv/n6k4fGvZPctdfMzoioQ9SSx6D7tQ5TNXTlXbg00zNdzz0rSexl+z2ZiDD
         8LRDz36HSoLW6RKs2zQXQ7sgMVYt8NfbrQcG7b/oI4qzsvuQCoXe2Bf5ehASuoYXcsZ+
         ohSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651791; x=1797256591;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2oD7tWS20iiOE1c0sIT8FK8v6EjyQTHHNx890WV6Zrc=;
        b=hEJYjfVATSe1711c2+UnvsPdE3refsJK+ksfJxUo33wLkBOzNGjT+GXSa5T3JksMWr
         OkQ5BMQtRORI5rFAnQ6Dxyg3uvLZb6l38xzaHeWrRm5NoX158USJNXPpdktCggUlZ97X
         UypFgFJbABBqFrTUkK0xBBkOO4Gqy9vFk8UVFcNxbGw+tBDnr6WQpyG4RHU5eZIqimQr
         N0P6r1RWZOmIOJDYuOpEkf/lzBMIH96AMLuySXLBg5BGkQ8JkwYEAzXUoRVzLnqGSMBy
         d/g3xVeY2WHZmdXakHUf4aQcPWoE1ZuMLlUiolwNdZRCTGxlrY7QRAOYWRprK/scra1u
         VlCA==
X-Gm-Message-State: AB4q+uG9DZIxaeLvvhWeTwdbMG6BgUKdW8wCmzRxlqAnagTDCMW3j6/i
	3yt7F97GLwezFUjKZAjdan4O+zxOerVGbdWW0hr8APbVcoy8qWwNUgv+/sJoLIBx
X-Gm-Gg: AZFdTZfnP1aY1zVBdUnjBOsue+LuTDbCFK/wlVBf8CbNYPkk8zmyqGEuTfuo46jFhW8
	ov/DY7+LVJUUUf5UfIM8o6+6ESTXoqIwZGMvguZM/iHB+oG6GMazm5vE9MkKPqikETjgb6DTLbJ
	nTJM7KtSFH/SQO9mXYJ3eQ3GV1HijidFS0vl9Rkhd+jahY0XkdJeydcbOFaofpf+QQWfNUIK/VT
	Ud8jjci7rbyhqaaMINZBfRa2+fcRcM1nh/NmULrR9+qGIWoR91A8+HNVDCn24XRudrYW8nqsSwG
	e2IGY/w4HMySYPQyl4LbtswyV9Sg+xOiRiOnc+NZOHau2BA/11mx8hiWB07T/INAXs/EVBy2lS9
	zXGbBbXZtV5PORneObzkhuznrjX8wtnab0yEHibxMCURoK698VJ9HPJ5Ckq7AWfN43GuWtL+dXX
	No4j4H8ar0CSpR8gMdIH06AFJyGeYoEfsH++XDpmfjg8EhRkkRKYh5R2LONEhEQnHD8T1ygHmdU
	bRgGz4hevRLHEbOrlK6N3moLJjNtgkMnE50jJiKcl5E60ZQpZhPbeT9YtaXOUslkspJCFA0Nva5
	hTIXJx2SRq7itsNfZcQVUvg0GyzriMF8lR8YJEi7xQ==
X-Received: by 2002:a17:903:41cc:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f1b9e65cc5mr108812935ad.4.1796651790491;
        Mon, 07 Dec 2026 05:56:30 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0f1sm51797255ad.30.2026.12.07.05.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:56:30 -0800 (PST)
Subject: [PATCH RESEND] wifi: mwifiex: Fix leaks in mwifiex_add_virtual_intf()
 error paths
From: Alex Guo <alexguo1023@gmail.com>
To: briannorris@chromium.org, francesco@dolcini.it
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 13:56:17 +0000
Message-ID: <179665177777.1160286.4794545314522921409@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list

mwifiex_add_virtual_intf() calls mwifiex_init_priv_params(), which
allocates priv->hist_data for station and AP interfaces. The buffer is
freed only in mwifiex_del_virtual_intf(), which does not run when
adding the interface fails, so every error exit after
mwifiex_init_priv_params() leaks it. In addition, the err_sta_init and
err_set_bss_mode labels sit below free_netdev(), so a failure of the
SET_BSS_MODE command or of mwifiex_sta_init_cmd() also leaks the
net_device allocated by alloc_netdev_mqs().

The leaks are easy to hit: dev_alloc_name() fails with -ENFILE when
the requested interface name is already in use, e.g.
"iw phy phy0 interface add eth0 type managed" while eth0 exists, and
each attempt leaks another histogram buffer because the next add
overwrites priv->hist_data. Firmware command failures additionally leak
the whole net_device.

Move the err_sta_init and err_set_bss_mode labels above free_netdev()
and free priv->hist_data in the common unwind path, so that it is
released on all error exits after it was allocated.

Fixes: cbf6e05527a7 ("mwifiex: add rx histogram statistics support")
Fixes: 7311ea850079 ("mwifiex: fix AP start problem for newly added interface")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

 drivers/net/wireless/marvell/mwifiex/cfg80211.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index a30fd0c936e1..64f43c35e0c3 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -3207,10 +3207,12 @@ struct wireless_dev *mwifiex_add_virtual_intf(struct wiphy *wiphy,
 	priv->dfs_cac_workqueue = NULL;
 err_alloc_cac:
 err_alloc_name:
-	free_netdev(dev);
-	priv->netdev = NULL;
 err_sta_init:
 err_set_bss_mode:
+	free_netdev(dev);
+	priv->netdev = NULL;
+	kfree(priv->hist_data);
+	priv->hist_data = NULL;
 err_alloc_netdev:
 	memset(&priv->wdev, 0, sizeof(priv->wdev));
 	priv->wdev.iftype = NL80211_IFTYPE_UNSPECIFIED;
-- 
2.43.0

