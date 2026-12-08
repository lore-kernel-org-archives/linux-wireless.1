Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734296;
	b=cRc5VwKk0Ddq4YbZ6q7JwysR8aWcREFysSbSdOPDXgA3TgTOnKf/wwrEAXLl9FVT7xcx
	 AlHfk3vqIYj30lMZtDACVaPU8YnoDuLN5Mccf9XTSK0TgJpq6nTdR0ealZxgCwSx7JTOz
	 LKLuXQxL61b9XzJMgUdAd9HinmilmBXJiUq1mX9LhDODWpbP05Yq0qH5TDx+rQ6Gxu408
	 WhlV4wncCmOoneOQxqykJZ6UmR4vYX9XsN3mggXk+MCzZua6SPNFXc5S3j9W09rgW3OL7
	 hv/+v1xroYDrxWQDMaJMMz+5+EN0aFzEv1rqEb56tDX8Jmp4g8cLurvqyB7luf31zcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734296;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HRConLJ9Hbokt2GlVH6kUlUSZr6rKCtzgMBaLr5mN/M=;
	b=xfRXup2m5NmW+sIrUZyS2Esn+XSNyvmj6SUkD5m3S5wZBy+P8QROtnQJCevp81cka/62
	 n86lC0DE3HkOKtnX39Hlag1NF7W10IoUDB2iiphcgVnATZsgfWG1t6xgxqK0UU3BB2R5/
	 f0Wccvgd54yV9RClC/DrY4ZoEm9/2eq5IdA0z/qMBKiJxmXpcI0eROsID892TodWST970
	 RrrIL024cxHuzOx+HYkOGpWQ006FDCZx3M7iss6sG10JYrSnJIVg0SQFY2F6QR/FMInoM
	 8LY0hYmjoPkBjrdfz0lIaG18roEAA8ely16TAHeBHM1Lpc7KWOKZdeknVutrBd6fdvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=uriah.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D33606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 12:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=uriah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8629c7cc36eso2701221a34.3
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 04:51:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734294; x=1797339094;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRConLJ9Hbokt2GlVH6kUlUSZr6rKCtzgMBaLr5mN/M=;
        b=NAQftdiOfIaWmYKxC+Ay4uA1z8IDd9MeE5pQiwD4wLaBZ3wYxjYPou148m+3G6ET2x
         Y+bF3HTG8xQlHX2QQxl4O8rbkXEEZ7Z4cOrrtnBZfIpHQJpVPQ6yGj+Y7JuUqATwR6Jz
         /DgZqqNZYEltzCtesVBgXkJELlDJQ2G68hr1mVglhE6JMtru7K+zeOjVyzyK2ZQyd2QN
         1WxgNobQwgAPw/ts0muwCw2ZuSUyGFs0Y1wtIDk+ZfOqNsqilSbexuU2WTjstbheUkna
         qTdrzUW14jGbrSamD6ayPPuD8LuNkwGVEKqMKxG+IHpFYUdY245hfDyVh7/dm1mi1k76
         OfEA==
X-Forwarded-Encrypted: i=1; AL+hErHLes+khvt6X0DB4CriPuG8S4fDSDi7nuOeGWFljHEXbQqZMjPiU+NHoBf9KkRajIRHn+zHSWLLsxTgLMwmYw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+eXI8AFdsuY/bS5Rq5EZNqhSMejeDajHb8D0dXd2jf/kC7Q//x
	qU0A1ZiZVXyMFeVcmW0T7KDb85ahsOy2McBO1MbKu1SzlwKJRGNDf47N
X-Gm-Gg: AZFdTZcsQwqygFc3PwHZ20C5PS/jPFmdVHpHa42vS2KQ2I+Skr2ATBPRVEw/zqevlz2
	DuVwDCqHzZfq0HmRPrB5ml1xD8T53DlzFdnCPnLcnAuTxeDAFDHIThSCqyizULxLMrD6x2g9cRf
	KlvU/XtZArfPQYjfuUj0b8Ttxr9wBQhHBB2t2G6oKolU2SNyr1yhm/l0UpvUVKylD20dsepQEFC
	ok9k9OqRrWO/M4Ae+A01zfKdUhMVuanRKJqgQVcUhChb0LkhkSmhtLKkKJT3YSIVkT0bnH6wN3d
	wWbJqqQ2YJgotAtanOg90RY6pw8xU+AHR5gT+rEeFn9dZEIgeVgxrWEpKTsdekcBPFGQdTUeik9
	kHtNgAjASw79gBJJBLxzuH7TiS+MGqKhHE4yhFZm9XfUei06y0CV7rQKfcdrcrQFq3feOa3GwVD
	O1tm6r4wIp2RN8OAAaAUaq5TUzY5N91keZJZapC0j68yDzhLAU+9sJ87uuYXrIiLGiYLp313QJO
	AHxC37vKdL94xTwadWemJjbqIWe7cmB8lkifE4BA75ch6s3iPqVGXwG+HId5iCK0LlxQRXFeg7T
	P/K2guWJUBGB7ApuIVslqlmU79u67cp+mBoPdxxtE0PKCUQjmT+FwvJjKt74lpytsjisFweVdEy
	3KNJb619IKKsJncxNWqoTZZh/L3Jy034OaOP6LuGP+o51VKTYlgz0g1WmC3FXWTPM0w==
X-Received: by 2002:a05:6830:4422:b0:863:161f:266b with SMTP id 46e09a7af769-863f89cfb05mr13572174a34.6.1796734294661;
        Tue, 08 Dec 2026 04:51:34 -0800 (PST)
Received: from pliny.home.devrandom.net ([2600:6c4a:6b00:2a30:3b38:38d7:e028:75b3])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fbe50sm12858155a34.12.2026.12.08.04.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:51:33 -0800 (PST)
From: Uriah Welcome <uriah@uriah.dev>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Max Honcharov <max@honcharov.dev>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Uriah Welcome <uriah@uriah.dev>
Subject: [PATCH] wifi: ath12k: set cmd->scan_priority in ath12k_wmi_send_scan_start_cmd()
Date: Tue,  8 Dec 2026 07:51:30 -0500
Message-ID: <20261208125130.274961-1-uriah@uriah.dev>
X-Mailer: git-send-email 2.56.1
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

Commit 591de41d7008 ("wifi: ath12k: add 11d scan offload support")
updated arg->scan_priority in ath12k_wmi_send_scan_start_cmd() so that
host hardware scans use WMI_SCAN_PRIORITY_MEDIUM when 11d scan is
running, preventing the firmware's MEDIUM-priority 11d scan from
preempting or canceling the host scan.

However, that commit accidentally removed the assignment to
cmd->scan_priority. Because ath12k_wmi_alloc_skb() zero-initializes the
WMI command buffer, cmd->scan_priority is always sent as 0
(WMI_SCAN_PRIORITY_VERY_LOW).

As a result, when ath12k_mac_initiate_hw_scan() triggers a host scan and
immediately calls ath12k_mac_11d_scan_start(), the firmware's 11d scan
preempts the host scan and delays even single-channel quick scans (such
as iwd's autoconnect_quick) by ~7 seconds on boot, resume, and after
disconnect.

Restore the assignment of cmd->scan_priority from arg->scan_priority.

With this fix on WCN7850 hw2.0 PCI (Microsoft Surface Laptop 7,
firmware WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3,
iwd 3.12), post-resume autoconnect_quick scan time drops from ~7.58 s to
~0.42 s and PM suspend exit to Wi-Fi connected drops from ~7.94 s to
~0.70 s.

Fixes: 591de41d7008 ("wifi: ath12k: add 11d scan offload support")
Tested-by: Uriah Welcome <uriah@uriah.dev>
Signed-off-by: Uriah Welcome <uriah@uriah.dev>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index b0610ce7d..5c79b8e33 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -2704,6 +2704,7 @@ int ath12k_wmi_send_scan_start_cmd(struct ath12k *ar,
 		arg->scan_priority = WMI_SCAN_PRIORITY_MEDIUM;
 	else
 		arg->scan_priority = WMI_SCAN_PRIORITY_LOW;
+	cmd->scan_priority = cpu_to_le32(arg->scan_priority);
 	cmd->notify_scan_events = cpu_to_le32(arg->notify_scan_events);
 
 	ath12k_wmi_copy_scan_event_cntrl_flags(cmd, arg);
-- 
2.47.0
