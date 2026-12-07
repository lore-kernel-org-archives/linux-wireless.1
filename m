Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621523;
	b=sQWO9X7LDkTZ5kbUV+om4Fb6ZoJpju71rJ93LP13FSo4Pv6PpVIBRG/ZwIHwQ2B1//3N
	 4RLH19ClCqHKyGy+Hjhl8AN4Z8fnXGc2GvIrHpI7+6w9gqYbUihmIfbwxblMTFMGClxY2
	 /Qk+zfEXXQQFW1+jFvVACZXCt8pH0atk2PcfZvVbaOiu4TgyJ3rnO6piAifuKPDcBiuF8
	 vwX7UCWbzREu/3lynum3glm+n6FdHazt3KOdcSyAU1yceZU41AI7ZH/dZ8gUGmK1WlYC/
	 MmQ7Udw+TJHnOoloZ8apfeEXbxjKc/UVWBjmK+AHt8bonOX5w1BpYz8jLvKZrj7kJ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y6D9A/4wC5zIcRA/DQMSLAcnn4OgsugUXTsRTGixJ2c=;
	b=w1ITtBCcs0xyQkYbd2RJLqFbrRto4NAB635ZdfmP8S2zp5s4kM5pAJuykISnzf8O+OaD
	 xa1q7DJsp1DP4K5flqPRkWmBX0F35UhBVcTqRB/y7z7AW/OMlzUChWY5tvtpNGiPN6oCF
	 H8n4/Q+1Yzi8W3hqWeQqYU+0/C8kPTU3IPtrmg0BllQAxNkDdvuEvFMrD2AqFwLiwTQCq
	 EklPTLayEWjJ4Cwb8kAgTY+N8j+jUZl1vpFlI4MzLP0BzZwBCGqS2uMzaTB1gdvVF69dY
	 sTwIU+Togfl7bPpi+HkJLzUnNrQyj7GINb727HTSBxdlNCDJMg6D1xn7tG5H4+bhrNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPwI29zO;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89279606A31F
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 05:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89279606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPwI29zO
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso19185175ad.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 21:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621522; x=1797226322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6D9A/4wC5zIcRA/DQMSLAcnn4OgsugUXTsRTGixJ2c=;
        b=cPwI29zOSDMY0wYlnIXmgDgqSQwaBZzHsVRDGNst28WMEFtSYSiChx5m2k9CifS+MM
         veZeLpuX+m+UwvpIW8sgFiOtx83ljy2cTuGtHO2J1RJuOywKA4zonHYomamLNItG/XGG
         XOj/APipoiYcTUgcbU9FOijuwKx26vWCi6GPrfevBZwzJEBUlOmwnLvaB9h9KHasZtZ0
         LQjYacFRgT5+wL61Ixgf0A3ZieB3jVRmXDVKHRr5Q+ed6duRokgxqHOx9T/O2Ym5DJDO
         ICXUBlXTr91QDajLDhDVqEpXKl769iNaqgGXzObpUTWV2QLOBc/4b77IEeZQcH/kzrhg
         hUiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621522; x=1797226322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6D9A/4wC5zIcRA/DQMSLAcnn4OgsugUXTsRTGixJ2c=;
        b=mMdDvXneINGsbK0gRXCALm40PD6r8y9xNxPphbnN2ujQ7kwt+IkeKVb7UBd7A66J+h
         ylFeP2YJOvDELkxCNWIFxEAl1iobn4qOBM6e2Zb5WLEH8nBKjdsNbme6wScx445K6npa
         YQU7p+uPZvKsQampgQenwyxf3wgRvLkVqliwoOsMnFdqQyuzDNbHzFUNzBSRhGC9pTUg
         06uLn53dzft58lzevKbPC5QRccI7SaUfN4w7pbtEZzFDufaYYcxzaIC5Y1QY8dq93L6O
         a5cr2vzfPT3PDdr8K7f+WB5RBN70DAmkOuqtGuJukRZRTSFeI9/G/MAi+qjhXSselz7e
         w82w==
X-Forwarded-Encrypted: i=1; AL+hErFOFV4gocOlOksELp8Bj1JlMCbYnRUfm0cCCsbbCjMqSLkDve0p5O7NXi55ydkjsm6VGmdLhy8oecy0UOmEkg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqcrzifkswAAeyZc/ohfK8RYHXozFeQNrzczPyvrDYR55C4lXo
	Moq4v0pMDH8zb8LGBS35tGV+4ZCemPL6NuViH9qahLIW6xsklKFjX+6m
X-Gm-Gg: AZFdTZdWGPQiCLQmcsLczMrnNUazBl+VZRo6xQfHwAUaSwUEk9P49BpaKj/36Z2FfXj
	Faot20OLvE5R25cNmfcOwSGWbXAdtMoEerw0Nx9Ab8Pjlik3X1tn3s98npYebv/WiJVYlGUa37d
	XtQxJWPvinDAV8soeBsJS5lVv+pU4ujc1WfQhkrq7J5bIhhfl19sgKoRV2hBCPqEZIp901TQkoS
	2LTirSDeqbzp/MtbPSD1bNGcnqKVdQZyaec3X0xDLirf1d/6LrkeWHEbiRswa1tPjieAQyCrYht
	Ia8WvBD4clLjjySm51icPrkLrK4+fcyKfewkDgyIhHu6Zp9YoyvPxOEHgu2lJqvVy3noo42yMg5
	WcltVgo9UWKiIl09yekek79tatr3C4A0Iq7x54UkNCEWCwEho7lIpfGuCaCkSewU03DqR3iFzSk
	2SUiX9zbyM3WeEnxOt9rHDhFvjIDTEOplsnLtOc0ZaxicQtSKZafLypNXgLGkCD72vo9ctiduEh
	ICv4dlfLjpLdXJgwG9FurnH/yYy1dKCz9MhC1SV6FG6a8CHd4hqnDVuU4Q1QguHXeoIZGfBM2NT
	krLe3KYcjttT9YEKXM925Wma2Bq+zWReNl8RQw1S6naORB3QOr30mcjjFZztnVTdLrxiww==
X-Received: by 2002:a17:902:ec86:b0:2e9:5e06:3345 with SMTP id d9443c01a7336-2f197076780mr94883635ad.2.1796621521746;
        Sun, 06 Dec 2026 21:32:01 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ef28sm43193975ad.74.2026.12.06.21.31.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 21:32:01 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: stable@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 6.1.y] wifi: mac80211: fix use-after-free when MLO link setup is rolled back
Date: Mon,  7 Dec 2026 13:31:41 +0800
Message-ID: <20261207053141.53959-1-enderaoelyther@gmail.com>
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

commit a155ef2ef79531c139244289c5b8f15c05d16a0e upstream.

Rolling back an MLO link addition can free link containers while RCU
readers still hold pointers to them. ieee80211_vif_update_links()
publishes new links before checking for duplicate addresses and calling
drv_change_vif_links(). If either fails, it restores the old pointers
and frees the new containers without waiting for readers.

On this branch, readers such as __ieee80211_beacon_get() can acquire a
newly published link and dereference link->conf. Wait for those readers
after restoring the old pointers and before freeing the new links.

This is adapted from upstream because 6.1 lacks the later per-link
rollback cleanup added by commit 952c02b33f56 ("wifi: mac80211: tear
down new links on vif update error path"). Its CSA and OBSS completion
paths also queue work on deflink rather than the newly allocated link.

Fixes: d3e2439b0f33 ("wifi: mac80211: fix link manipulation")
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
This is a 6.1.y adaptation. The branch predates the per-link rollback
cleanup that follows the grace period upstream.

Validated with W=1, sparse, smatch and instrumented hwsim/KASAN; both
runtime arms used the same test-only beacon-reader hold.

AI assistance was used.

 net/mac80211/link.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac80211/link.c b/net/mac80211/link.c
index abca9d627cfc..1bac539608c6 100644
--- a/net/mac80211/link.c
+++ b/net/mac80211/link.c
@@ -257,6 +257,8 @@ static int ieee80211_vif_update_links(struct ieee80211_sub_if_data *sdata,
 		memcpy(sdata->link, old_data, sizeof(old_data));
 		memcpy(sdata->vif.link_conf, old, sizeof(old));
 		ieee80211_set_vif_links_bitmaps(sdata, old_links);
+		/* drain readers before freeing the newly published links */
+		synchronize_rcu();
 		/* and free (only) the newly allocated links */
 		memset(to_free, 0, sizeof(links));
 		goto free;

base-commit: 1ca1436ccc68275d0b43b6a730b3940fcc46b7c2
-- 
2.56.1

