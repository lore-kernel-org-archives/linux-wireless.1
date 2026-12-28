Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465197;
	b=f3eYXshRbsrZrnM75z7nvDrsAxKPgb9GzTGLYjtXnkGqAA0lYyn2ltR6hHlb9KqWmM7Y
	 jY0y3hMF9ICZxYwRojadueEiKu2D0B5+Nd+LFL6VCK+xUalbZFEXihDpPhFjEtfK6wjos
	 TC8Li4Wqsmm2Zg9+M3mwIb4DqN4ixA4vOlMonF6xc5VYMUlAik+5tQ8wIRomtTY8e+ws6
	 0INFm+Z8omFkAOwG1qJBNpigLjGTeF195dhzIQbgsPbMs4MSIdNmU8VBat4+jpAkJySj9
	 a+LeWzlRJF9VuRp/BqTCIGSrkrTc0n7XFGoGZcxI8OHZ6RWYqwdntJi3MiFJ5Hg0lnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rpSUwQM/P6K+V90oGWZKu9soZH1m+33C/8Sl0F8Hx0U=;
	b=GKagT//+Yneds8WbQwiqbA6+N42UK3jEfuPrKZ1JIkSlvxt1kizumIzy+kmMoiqtKEpL
	 wQMPCLp0eYZ2FXFTykOZvtAJf7R23EOKuMF98bv/bTnzgtgslTaC7vHj+FGNfo4wipgb0
	 lG5SLr+HT0zZkIUEN909FpFsT7MXO6G7w5VIBgE8ga8pl3O8NaZFwkUJutH73cWEjMXXE
	 +osZqs44ki/DSR2UTjTwXMXRHjp/6aFf68Vv+0o6jdooYpSCYt8WPi0I206EMD5xNTK7B
	 FBibve52XI6djn1idVboe5dAobV6gMAupDc420E+LfQ6ZI3q1jq2Sz6A77rYm4ZpSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xK5TMwwX;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00354606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00354606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xK5TMwwX
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6de3e5774a8so521766a12.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798465195; x=1799069995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rpSUwQM/P6K+V90oGWZKu9soZH1m+33C/8Sl0F8Hx0U=;
        b=xK5TMwwXdJh8G8JIO1hUW08Q6lTaB8SwBMVh/5CqeWXP/zJglQeYC4ebhBezyfUNSS
         3yRM53QM/ocEYeKHnbXytrEbTkaDlJV+9s7LTkDSeXHVmjxx+88hqEqlFA0wzh3wNqdG
         xALM5b/yXlgfmAdNZrouhyAuRk3LzCPgEeNcMLGJvUx2FTlgv1ygR34Dnnvxv7m+Z8vo
         pKxXu80gCViuTerwZ27hk3x1Efq1UoDMQZREJqor8ms43J3OikjY3PPUPRzwx/bFlegz
         1Lauogo1QJc4L/36JtXhnSjO4qy2+MzrLCIOgV+VDBOqXNBgW0GpxOlL8vEWlMoZaHDH
         Hh0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465195; x=1799069995;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rpSUwQM/P6K+V90oGWZKu9soZH1m+33C/8Sl0F8Hx0U=;
        b=PayvxvFYXSbxRhQVI4Ai4VuXiJHBbp3rT02noQozxexgYKhZAqWB2z20NmkZgDgCNA
         Lw7+i5Xi7lT2vF73LGLr5vF5GTND37xOxA3zwprIsnnn88wSrmcd8V9gPDHDZPigK1c6
         s+ept6qu2KYWlYZQDbiwZ0JOvQj8F75Ok8DcNnQ1pQHBKYzmnq0wBtYC4zIpNqShf1Nd
         pJo2hL8RdmCfiMojjT1a69XwQMVl6+yU6hWPmlKDQE9Tczd3GU5DX5fM0ShmztXY2M5+
         D8HHK4KMVm5pLOzU0hvdWj5ejz1l2x0FBjiBfjZ7GdhHUZqiAV5bzF9m/MoRC5n32kvq
         PpAg==
X-Forwarded-Encrypted: i=1; AL+hErHDQAyIA/a3xX0Vkrdc4bH2RTYZDv+WczeVcdmdlqh7FI17ABRcq7X2UPIsgZArECUJ9s+cQBtY5UulcK67LQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGO8YUTVz1vxrBwak43aY4CJZeormMMrPK2z9KgdD6c5bY+qC7l
	6/9eqf683lUaHzRZ2v/F6C6+QdDOUH207MOc/HSH2/OA+FjKD8Brw/JWaGz3tTHnzQ==
X-Gm-Gg: AZFdTZdaxnwhylrqAQVDeeNTXOUATJiLa6LlBOd6RNp9NMpchlCZWxx6qhj58xtAiI+
	11k7rQbiqu9psbJf4bJ2orSgVmHL92/4kYFaft6jpJnhcNv+2KTpYtNq8EqblM+bDcNvH9HIIS/
	e69AV5irvLcuwXrJq6ClICvXICIVqXHVAr9fkgBDLB0A9vzIEI8e2acDe6LBBDzD90wOmN4mfHr
	LLV1m59W4pSgmN1VZnLXMiX7ag66sLP7eS07Nz5zv8EXn3HBTOJ4N4uI5WFfTKHhk89DZdWAKKG
	v1RZkhu1D0LBZuyGRSDVEbPFEjm0iK3wHcIgLZDaYpp/XLB49xUdeuZToc4z5qiXGC9fjzOzGvk
	Vp/G6AlLcz80MW4nEIhn9DlopQPqSQhzSUXq1lhPGHwh1ZEIj5UB3496QT7mP5ZFO6k2O/7b15K
	rWfKOn6v0E9u179ahzdWKLRzzORJQ2EguAOgFkhfmXNl8ymss92TiG/1P0JXmibtJC3K4+9pFEu
	mFnstPnNEnmd7gTebxrHvE2RF4lq73YPzCU9zp/muDVF1cv/i5EAoEUj1g223uXrHP78ydFeVtg
	qjktoPaRB55NM+lFatd73mzpjHuHIsNGnD/k7+QdIi/W/n5Jnqx9v0EtUxscElVo+/TwSXpH8Gx
	Z6IpxdrDvWbzD5T0VEIJcwvEnrdnoT7fXxXtgQl6fU5Vuu8LZDyPcqFDmS0DcRu/jYRVBpkdlc9
	5MVMR5GpelVHGxjh9dzFtlzCjs9CjZXdUnd3WwpFbTqAK7KE2+dt3w3ulgNv6UMOc1wN4n6dbfX
	u1Kbx9cfFW/zTA1uQqORYCE/EFkP50oUTEQLfF3m2LS20ew7fjTHT8Y0Nj/2eBSMx5abpLgioLf
	eufuTTIebXP92gPscZbzw9kCQgh66VFO2QK2IlNfi8rDpi2yDr32Zqg8EuabN1oBkfCuaqi774q
	MEPQ4wawl
X-Received: by 2002:a05:6402:916:b0:6d2:398c:34e7 with SMTP id 4fb4d7f45d1cf-6d2fef25edfmr10762872a12.15.1798465195360;
        Mon, 28 Dec 2026 05:39:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm6115023a12.4.2026.12.28.05.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:39:53 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ben Greear <greearb@candelatech.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v2 0/2] wifi: mac80211: debugfs fixes
Date: Mon, 28 Dec 2026 14:39:49 +0100
Message-ID: <cover.1798465182.git.julius@bairaktaris.de>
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

Two fixes for when the debugfs directory of an interface is recreated.

Patch 1 is new. The review of v1 by Sashiko pointed at the error path.
With an hwsim changed to reject the first link of an AP, txpower,
user_power_level, ap_power_level and the driver's skip_beacons were gone
afterwards. With the patch they are still there.

I found the use-after-free in patch 2 while testing hardware restarts
with mac80211_hwsim and KASAN. These crash without the patch and are fine
with it: suspend with an AP MLD and then remove a link; a restart that
fails (I made hwsim do that) with a station connected; and the debugfs
"reset" file with a WPA2 AP, for the group key.

Ben Greear posted patches that clear the link and station pointers [1],
[2]. Patch 2 also covers the keys and stations that moved to a VLAN, and
the link directories and default key symlinks are still there after
resume.

I used Claude (Anthropic) to help write these patches.

v2:
 - patch 1: new
 - patch 2: add the default key symlinks again (Johannes)

v1: https://lore.kernel.org/r/20261222225302.1830374-1-julius@bairaktaris.de

[1] https://lore.kernel.org/r/20260312170026.285494-8-greearb@candelatech.com
[2] https://lore.kernel.org/r/20260312170026.285494-11-greearb@candelatech.com

Julius Bairaktaris (2):
  wifi: mac80211: restore debugfs files when adding links fails
  wifi: mac80211: fix debugfs use-after-free after interface removal

 net/mac80211/debugfs_netdev.c | 41 +++++++++++++++++++++++++++++++----
 net/mac80211/debugfs_sta.c    |  4 ++--
 net/mac80211/driver-ops.c     |  5 +++--
 net/mac80211/link.c           |  2 ++
 4 files changed, 44 insertions(+), 8 deletions(-)


base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.53.0

