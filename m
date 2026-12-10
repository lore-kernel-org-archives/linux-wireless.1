Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879538;
	b=hpBqefWbCqW6bj5Z+sbJS5FfAx/Qid+ns79aClqqW8dOIkoyZVGeJjzSbJUX21HUkaj3
	 1B5Xi0gUEwYhFXni8lr+BmW3L0nZ5sdIvQqWaZ5wz71UnM4BhKDede84HlghggsbYXgH4
	 IafwufQng+lcAhwHZMzP84HgdvxZM8UNmmrD6LCDKbRyIpfizXMEHZUhzDBc3Eswfsb5N
	 a05rA8snqTgfx4t/a2krtj6oh0UrFdVhbRzv8fKMWbV6qjP21VnIwzEgw/imq/ycEuLdm
	 XuU76sjc4Yyc9ZJoHmUgE3FrAdSumGfRL5yE826xU2eCJyjUjrObLGwFrgj7siEeH2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SP3legx12PhQJw4izFrEsnP1b/QLJhCh6Yl0t6TdVWE=;
	b=EVNzUAyxX0toE1us2+8/KmDfeEvEaEINiIw2MuBvTgiC37H2Ilv3i9cIjrFLoN/Se2kn
	 O7aS208NDmE+SXk6W7yJgMEoF82nH6GHqwHRmOdZTkSikYQqsT39a+GmB/2b4AW5MQUha
	 C0QINGHkHnmRE2azBieZ9SsRgogjPEGmD2zvV9bhVGDpvISPfregZajt9g137fDynNVFI
	 LjIQOhLH0fVBQXIFKeC/s1AqYgPD2eO+Brl8jqGrMwBqNyTnKH8EMOZZMFocObqBid5jU
	 ovofHwzLjdCsq4qvj2b7xQ4Rump1OVoPzCkJNOkEcVAzVYhFtSDAhqDiS8fA4+wIFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlbPZRbL;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65935606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 05:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65935606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlbPZRbL
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b2f59de176so205770b3a.2
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 21:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796879538; x=1797484338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SP3legx12PhQJw4izFrEsnP1b/QLJhCh6Yl0t6TdVWE=;
        b=YlbPZRbLl0+dsRHlvldEhqwFG7veyIrQY1t/WkJSavapgoclQ9hmtzZYqFGBeOi2sI
         lhhhm6eSNpwdqpTSQwSNHWUIZcVCLbGFZVtFR+P8OusuKyzW/UtTnAiuFQdjAXKkmZC6
         hIJjM79C6AHRQiEBsXBOJlnDrgcpaKFiXZ54Tqp7GHsDRxwKL2sPU9jZGV1odOyDA/pb
         1vZuuCXjEG4Jwc3tjbgjUxhWAVYehAbh+upx5ft4h/sYgkUoxH+4z/DuJsaHChybUeH9
         cTY4r4Ca1wsWvbtfprQhF8wFV25QNgb2QVott25pIpZtP4oojlkfNJRVkUIHNdat86Ll
         sROw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879538; x=1797484338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SP3legx12PhQJw4izFrEsnP1b/QLJhCh6Yl0t6TdVWE=;
        b=UnprxY+sFN1VB6kE1fsLmLjEJXefk9JffpAfX0X/rh+wnMqBcaETOoZqNQ2WhP5Yka
         ibgyoUEsqUv9kjNlhWntejcRrhKA5XcLTJFd6sDl2XBUnCH+XKZ0ZkCt1S1m23mXG+Xb
         yJgB3T7YXe5t+rWgzcba6jQfcaxmMdTD17dp3bKPsYe3vnWerSyL90mCKqyV5VdvigFZ
         gyvxzcsjohLIqXzIMyd7rGcONqrCVyeDmlx71WlPHDhQEGy8nNEfge3ZENOX5E9ag9x3
         FsBle6ydZfq4eY213dyUWcjSGEHrQq2HMWmI+7FuCXMy7/fXfVK9eh8lACnTKUSAowcy
         A4ww==
X-Gm-Message-State: AB4q+uFb6iNd1LFi6UqzC+tbc4GIjTpayIJnAA/T25BRy0jfO8CJG3J4
	Xg2RimQKkVtOsuuk7RuveESgIblywz6NVvoCdI/xdB8M/NBxiY4avcpU9Uta1Ao1KTs=
X-Gm-Gg: AZFdTZcFJZ3BEr0swmc/4KBt3TZgRiOaTFgXG1ZxLBI+6OYn+SJwXaQT2Ckv/XTN+LB
	aZo6lyHBaA9NIeQ5qaGJVaX6HVrivKnC3Y0dTP1pfzXWMfTrGWhdAOHEtsVr3RChpZ+mVGDu+P0
	ndNqSnoSKBw8lQQ5uPEX7mD7i8Zs4jOYYYwRUhI46/+JWFpeo1pP5ZBUQSkyNK7mJcCchRu4pyi
	cP9V2hv1aHaKDKDM6pJqhD8zN/LKBvBAXjgdqmWsqhZ+VSo6t0mWq3lCpbdMm0yKzNXwC5EvY7v
	6jJxJ1AKyWfOKhQ5gV8IQT/m2LL4fMWshLPDsedXv5NzEFIhiR6NsPAM4ionSdEIwCH2+vaRVSs
	yvIHckKqrMVLVRVTfPwZB2ZUFcBjnS96pcS3Fx2zs8NcfGLP1dkQNCpg7Os3opIRLKG7124xIeq
	VwzKwrF6CxAVMpW7Yh38w6sZOsKNk+H8mgGrhLVV/HGvjOT1mvV/9ztaNbAzJ7fkD/zrRWGfztQ
	0kwSQJHwcpWLUdxtGYzwisrtSVNA1SrZN9SVxkmURK2gDKbedRr+pn8IprI+e4NXk0VSJtpSlPC
	zTcvo1wUMbfo09tbVq2Are4wS4nlzzVmSJ20yi/SkdutYnTPogR37Q==
X-Received: by 2002:a17:90a:2ca3:b0:3b1:96fe:f5d2 with SMTP id 98e67ed59e1d1-3b890462b66mr1837585a91.65.1796879537661;
        Wed, 09 Dec 2026 21:12:17 -0800 (PST)
Received: from kurosuda.i.sslab.ics.keio.ac.jp ([131.113.100.7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a065d800sm1466938a91.15.2026.12.09.21.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:12:17 -0800 (PST)
From: Hiroki Nakajima <3na7nanana@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	Hiroki Nakajima <3na7nanana@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] wifi: iwlwifi: mvm: Update net_detect->n_matches on match allocation failure
Date: Thu, 10 Dec 2026 14:12:07 +0900
Message-Id: <20261210051207.265027-1-3na7nanana@gmail.com>
X-Mailer: git-send-email 2.34.1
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

If allocating a net-detect match fails, jumping straight to out_report_nd
leaves net_detect->n_matches at the allocated capacity even though the
remaining entries in net_detect->matches[] are NULL.
cfg80211_net_detect_results() can then dereference a NULL entry when
reporting the wake-up results.

Break out of the loop instead of jumping to out_report_nd so the existing
post-loop assignment updates net_detect->n_matches to the number of
successfully initialized entries before reporting.

Found by code inspection; compile-tested only.

Fixes: cc0c53f4fac5 ("wifi: iwlwifi: mvm: Fix __counted_by usage in cfg80211_wowlan_nd_*")
Cc: stable@vger.kernel.org
Signed-off-by: Hiroki Nakajima <3na7nanana@gmail.com>
---
Compile-tested drivers/net/wireless/intel/iwlwifi/mvm/d3.o on x86_64
(W=1, CONFIG_IWLWIFI=m, CONFIG_IWLMVM=m, CONFIG_PM_SLEEP=y) with
GCC 13.2.0, GCC 15.3.0, and Clang 20.1.7. Not runtime-tested.

Drafted with LLM assistance and reviewed by the author.

 drivers/net/wireless/intel/iwlwifi/mvm/d3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
index 2abc4bc3eb34..1e418e985f0c 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
@@ -2677,7 +2677,7 @@ static void iwl_mvm_query_netdetect_reasons(struct iwl_mvm *mvm,
 
 		match = kzalloc_flex(*match, channels, n_channels);
 		if (!match)
-			goto out_report_nd;
+			break;
 		match->n_channels = n_channels;
 
 		net_detect->matches[n_matches++] = match;

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0
