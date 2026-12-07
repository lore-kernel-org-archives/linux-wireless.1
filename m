Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659233;
	b=yFv8PKzXjlkefEbumNAq2J1dzGdfwtZeT2D7FYhRcJ8+QmNVlGwJimHIy/sTvZNHhkxj
	 3RJ+0yPnptDK9fvZ0Ahg6HriWLwuAYqZSgHFaDJw57grmOwkgmscKOOV01FiA6yNAS6Nz
	 5hJ7UntOFdbFNHQKepIE8eR62bL2D+GzHbhtFov1Jf4qPANiI9EF0MIOmb09SNnT3UjJ4
	 wFpHSF9r8VWYT6ueVRfy3u5zeAoLI+yJseKXRgoz7N4mIi1Q1QuPfwsN2zpphSiVDpaqV
	 st/9rrXy0ejv6vXLBN9ZgUJFfSabwBGpsCZfP13udtOjLrVHay6G9w7ZW4S7F2Tx/6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=f+tlVvW0k7yu/gxEM38gzljNvoVC6TwsjQBGvPkw6BI=;
	b=fJxl3yjZ8384Fes2ANpwcX+JFbh0Q7gYH7UjjzZjKbFsxnKtXeXfQcA5GdIsNZsb1grT
	 qRcwKgiHH5j5e2z08/eSH6d1thg4FfePf++NaGae+W8RhGMSHbpqyaC2ewf93P+jdQmTp
	 +OkkwKUuFfA1h0YkD98r8cob5yZuSDLSwMsPCocA4BgPWO6g28RWJuDerRC8AQ+ii83zB
	 3HUvHIymyk1qzWGnsMV9Tk1HaM2yVUt7jFPUfkww19nba6S0ZZRaZcBCJbWQhBbm2CRs+
	 JqT8zDOAX2Sl7rN4IibpEdF3ifHhO3b6dSuph8qcLKTng62p2J9lle4K/uOLrF9jzfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=fTegver5;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8B2606A683
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 16:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8B2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=fTegver5
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1583718a91.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 08:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796659231; x=1797264031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f+tlVvW0k7yu/gxEM38gzljNvoVC6TwsjQBGvPkw6BI=;
        b=fTegver52oxauyiXQ6XZdpbeaZvGDcjBew9EUcipD3gwFtstJ0CeBzB8bdKLfOYFp5
         6radqLkTnOml881nCC6jbUOfEr9Z8t5cYkqCeLtsH21Tw75jlIH4k9uJZ/dCwi+yrHk0
         1hIGt7clEsAq4udZ5xkYx9Susp2+SR60DUcgI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659231; x=1797264031;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f+tlVvW0k7yu/gxEM38gzljNvoVC6TwsjQBGvPkw6BI=;
        b=HK5A3fyBytRUf97geQTljDz6c7H70nS6pjZSA08itpuPRbsEPEMyKp8DCGScyFXIKk
         pspX0tNojv/4DIX/hGjAapNe6RaWB4Mq/JFy9w4m/+IIIFZi/m8SEzvxCHfE9IUYhW8a
         6UHkSV5nRwtb8YcM3XKoKehKve2C/wKBNynAUxZ1EOjm8vI4IBE08AvQl+udyZyIRFej
         4oBz7JdrlnFz1qJvzFNS1W1Gh7C0AstElPWGcyzZfLNg3I869Z9HJD+bjqr9Qy5tf7lL
         CHKAlyssW7aUWFTw5ohjU23M39FCLCztxgd5UgrB+jZLtaUIXXYmxmSIwLjGSC3IrjRb
         7seQ==
X-Gm-Message-State: AB4q+uHmUEX9Yrx0DWTvTbO92Wq82nciRPPJinmAD+SNdgXjhxpd37dH
	ZfXiCUDpHaNU5x6hAOYeBjQI4dwmtfmgAwPgUtcvruz1UmMAyY+6oVP2wtBbBtRNPD4=
X-Gm-Gg: AZFdTZeGRhLf0p57yfShceN5QYF/wlXBILqJJPlQH8969gIN/wPheZbqkVAWl8ZNPVe
	Ph8O1adHvy1A3zX4jQlaREZpUdiHxiU0EmbDgOHD2K15sonHnUXNd3hYLAbyDRVeUQa3Mfjc6v3
	/XLRXvDlrB4D7YTjcgWL/lcxnGVcqr+03lGM1b8HmvO5xVgxiiXa0yUJon2XxUTG/jWboaBuqwR
	2gyCv07N5r2iTg2yoH04C4Wm68TfgVWStqbxu6vJFfze7Jl2Pt/MYlzYC5Qurvaa+jodzm5hkXl
	2VJgUx7jT8GI2hnBbvOzhNiFbK1CJqdkaCpEhZtOsB8pGQHpttKR7AlVxk4ISxZLs1r4/SogN/G
	unkain+Z0cSj00uxms1soli58Vvsy4DYYq0+0CpG+k9ZOBb1UE8R+iOYS/fb0GyB7NaOVqN5MEU
	5089c+OMlZs0XgK405OD36yZ5C0eTe4SUloXLBcEYtxW4hR9i5K2skbdEvLw2Po04013Oa47Z+O
	BqDSu8tddteOcmpo07tJsEvbfauIl3LLyqfgLhm3DUIy/ie4acDSqO8oXx5uPYZ+TYsyqE=
X-Received: by 2002:a17:90b:50:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b5e060527bmr9514786a91.27.1796659230894;
        Mon, 07 Dec 2026 08:00:30 -0800 (PST)
Received: from localhost (c-71-236-167-169.hsd1.or.comcast.net. [71.236.167.169])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e298b5518esm1477331b3a.5.2026.12.07.08.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:00:30 -0800 (PST)
From: Linus Torvalds <torvalds@linux-foundation.org>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless <linux-wireless@vger.kernel.org>, ath10k@lists.infradead.org
Date: Mon, 7 Dec 2026 08:00:27 -0800
Message-ID: <gmail-patch-mxdgikns.j83zarqvktvr@linux-foundation.org>
Subject: [PATCH] ath10: set 'hw_restart_disconnect' for qca6174 hw3.2
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 17 Nov 2026 08:23:51 -0800
Subject: [PATCH] ath10: set 'hw_restart_disconnect' for qca6174 hw3.2

I suspect all the ath10 cases should set this flag (or the test for it
in ath10k_reconfig_complete() should just be deleted), but this is the
only hardware I can actually test.

I've been running this on my old Dell XPS 13 for most of a month now,
and for the first time in the years I've had this laptop, the wireless
no longer needs a manual restart every once in a while when the firmware
goes tits up.

What apparently happens is that the firmware restart resets a wifi mac
sequence number, and as a result the AP will no longer talk to the
machine because the sequence number has jumped to the past.  End result:
everything _looks_ fine after the firmware restart, but no actual
traffic goes through.

[ See also commits 2c3fc50591ff ("ath10k: Trigger sta disconnect on
  hardware restart") and 75bd32f5ce94 ("wifi: ath10k: Trigger STA
  disconnect after reconfig complete on hardware restart").

  I'm just parroting that first commit message, I don't actually know
  anything about how the ath10 hardware restart works or how the AP
  sequence numbers affect the time of day.

  Somebody who knows the driver better should decide if this whole
  restart should be made unconditional for all ath10 versions or whether
  the list of entries that set the restart flag should be extended, or
  whether it really is just a couple of special cases ... ]

Cc: Jeff Johnson <jjohnson@kernel.org>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
---

Note: I've now committed this directly after running it on my laptop
for the last three+ weeks, because it really does make a very
noticeable difference - even if it migth take a day or two for the
firmware problem to trigger.

I'm Cc'ing Jeff and the lists mainly because of that whole "Somebody
who knows the driver better ..." issue: I do suspect that this whole
restart shouldn't be conditional at all, because I see nothing that
makes me believe this is limited to the particular chip my XPS 13
happens to have. 

But I don't know the driver, and this particular case is the only
one I can actually test, so ...

Comments?

 drivers/net/wireless/ath/ath10k/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index 7c2939cbde5f..286eeaa0854c 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -388,7 +388,7 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.tx_stats_over_pktlog = false,
 		.supports_peer_stats_info = true,
 		.dynamic_sar_support = true,
-		.hw_restart_disconnect = false,
+		.hw_restart_disconnect = true,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = true,
-- 
2.56.0.313.g975a75ca90
