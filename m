Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976318;
	b=Cqbc5AR+HTSE8jI9sLoUbMymWNoB7Z7dlIbp5pcHUKUAWTLHWj0cn/EesWnx52IlzClS
	 yYp/hLRk7O2alB80s/YJplElZGU9ve6TusOzebBao3GAN8QF7OYups5Pz2M1pGtcw0qZT
	 6Ftum29c0mehrgRDx211Aiak7aP+hTMbtsTVZj6ISI+M8bUA52Bu8rKWhiApyS6NoAqUi
	 FjKUyOf55yLHXXlYB/xKccr1mYrMvyiuhGmhaSPLUuFj5FFYU9WSJM10NsRdT0UUSbhOX
	 iJC8U57MBqF9Uwul5Fu8ajkmq86pe5Y8a3jujEmNmbVSgW9D+2TO9doPtbhmaMqI/Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cJ5FNEkEdotO1K6XXtH4jjr6+lhVqpHUrqJpszjKQ4o=;
	b=Zf6sPW/7yaCd99xeC4uAZYpx0nmKrqX31Fdbl5NMNOj9UIlSmauIGgAiaL6WydRHAQYI
	 aepmu7zkGdyINyqL2/O85rNv013TAuHxAQBPBZeZpOIJbf52Ad3Het/ZI7aVbJ+SVv0IZ
	 g8oW/MQMWcyfOrnP92m2PKCxpuOBBL17q3cgUevF2bsUw+NYjK3vL/dRyAlPbj/PtIT5r
	 yfY5irgTC+6f3lB53/gkis4jpRI+pHG2QN/5j3z1IrP7w8HGoH/bdok4sOs2pH0SYxjK0
	 VtoHzmoitMxz3A4XaMh1dsUTq5D+YfU6kA2S3tX6hpmjmrZx0EFjQBDhdxJTxBjr/mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DofN6JFj;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41A3606A33F
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B41A3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DofN6JFj
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8668ee26fc7so354726a34.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976317; x=1798581117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cJ5FNEkEdotO1K6XXtH4jjr6+lhVqpHUrqJpszjKQ4o=;
        b=DofN6JFjv6eb25GdTtLHqSvkENUH0PTcDxT+j47m/j4BezKgG74zVrzslQnLSVkhIi
         bxKOLXEoiBJSx6ND71TUoaa6wZEpgoT+OYXFPBoA/ReDQU1wEY6jNWp8CNO+C7Nq9DT9
         yw5srKbrP1pbLZNBpu0+JZIrj+m1aDSwTIM2zPbPteCYuLh6Z02rYhksdexhW6701jHP
         UfBen/YqR7AIdHJfic4tpL08ZXQvzKcreJgyB2Mdjla1v45Y8ySfXiqs0zyXPsevc/wX
         oVUmimTIWqsJATOJwDVU5rMtm7Mf4jOb0ktbFHx4z7BxpT12HYuIv4M2rfCfYmqBx+OA
         VDGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976317; x=1798581117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cJ5FNEkEdotO1K6XXtH4jjr6+lhVqpHUrqJpszjKQ4o=;
        b=0YjTROGDUI8CBPehpuQkCUKAEbHj++0chXDXawb2PiJLdagTrJKSxUDVAjkoKY0Khr
         jyAPewL960tX/oRS2EDmRrSWEGXKvCmulK2z728xgQeJuK2PZPehGK4Ia0oOWT1hFUea
         alFN+ShnQfwDrpPXV2buru4HAKcnio+bLKBUMmmmCjc8v9rs9nHXXaLbRfVDT0NxfFuw
         6A+DzeKVVkASGlVroE9SWqnbPIP1ZBKq+tnIyzc9XsEloJX4vMqtlTXZjfwf00dJ75Dd
         AROXplvn7KADoWnBNrGOmWTU/Le4D1nASzTlC79jMeNlc3fQnnGJJUCER8Q5YZHpFZgm
         tDrQ==
X-Gm-Message-State: AB4q+uHg/9UPvsEplPMRJN+F5lBPuR+0/xrX0FTQhqz7v02qbYBZpAdH
	h0IMY9W2p1Thu8CMdYF7F+ytk+Ax8U6pEej6ztjq/ciV+zowe1Kor706
X-Gm-Gg: AZFdTZdNaDJemFU2wvIcFyVHlwEah9lPl7TODNwpkunukNQUjGN9k/C2i9zDSehTm1G
	YiZ7rrdDiSZRfV9ssRzRCTj/nQ14ZOHcYjg/JERFvNoP6x4DL+tbfpRl0qcPSlLkLG0a2bhGs80
	WnCK9jgDwRh/9DMo694OoJGS//J94GGhZKGfpUBtbd/o2UJ+JIJSWZHCqm+p4IBzR9rtfveOdax
	mr0h7Wmec3nmX/OzZmfMmc9D4qvhXTabeILjPj2nbikjJDOFKUKZkGD4KIETKgKdywmRZc4QuA4
	SAAb1L6PZmP190PbflTqDTQWVwsIIcwtyEzQHEw1QSgS+QI0thKCXJU908Ff9IXUgwcmgBcOy5s
	tx3hbYQkANm7C8CB5u6GEOj+tXC+3H2mk+DlMJdVRNN8Yp2iHamGHowGbUEcg+Vv2fxlSPsUQeM
	KSYyZ+/22qN0KvgLK6/LLzKa+geYBJsZnjC9NiDr7uzuxJFumvFBb+kMatmqiruaMY6wnZzdbWl
	txuxVCORYneNsORH5zfsudmPx0PzgdBAr0BxpeVEnx2FmMYfi0tEQIyiuEinc0b+PtuloIpiKrD
	ZQBET6M3ahMQYEMlOLkyGL3H9TK6C3VrjkgprxHLq8z9gT3sikcWkFZKVVWnyqy+0NTVWemCdG3
	JZ3G/qi6FI6c6yMMv07M4uh81PrFvePWDC9FEfcU=
X-Received: by 2002:a05:6820:3385:20b0:716:bbb5:feb with SMTP id 006d021491bc7-73abd9e1011mr2393994eaf.7.1797976316648;
        Tue, 22 Dec 2026 13:51:56 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b79ebdbsm9879068a34.9.2026.12.22.13.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:51:56 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Ayala Beker <ayala.beker@intel.com>,
	Shahar Tzarfati <shahar.tzarfati@intel.com>,
	Ally Heev <allyheev@gmail.com>,
	Daniel Gabay <daniel.gabay@intel.com>,
	Benjamin Berg <benjamin.berg@intel.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: iwlwifi: mld: clear resuming flag if resume alloc fails
Date: Tue, 22 Dec 2026 21:51:53 +0000
Message-ID: <20261222215153.2691465-1-bailuyao1997@gmail.com>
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

iwl_mld_wowlan_resume() sets mld->fw_status.resuming before it
allocates resume_data.wowlan_status. If that allocation fails, the
function returns -ENOMEM directly, skipping the out label that clears
the flag again.

Nothing else clears fw_status.resuming, so until iwl_mld_wowlan_resume()
runs again, iwl_mld_add_key_to_fw() and iwl_mld_remove_key_from_fw()
return early without sending SEC_KEY_CMD, and keys installed or removed
by mac80211 never reach the firmware. The direct return also skips the
err path, so in_hw_restart is not set and mac80211 is not asked to
restart the device as it is for the other resume failures.

Jump to the err label instead, like the other failures in this
function.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module that registers a mac80211 device with
the driver's private data and a software transport, and calls
iwl_mld_resume() with the allocation of wowlan_status made to fail.
Without this patch fw_status.resuming stays set, and a following key
removal and key addition return 0 without a command reaching the
transport. With it the flag is cleared and both commands are sent. The
iwlwifi KUnit suites pass before and after.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 8580be27e2cd ("wifi: iwlwifi: mld: don't remove all keys in mcast rekey")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/d3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/d3.c b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
index ce959363f62c..28dbaad29701 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
@@ -2281,7 +2281,7 @@ int iwl_mld_wowlan_resume(struct iwl_mld *mld)
 
 	resume_data.wowlan_status = kzalloc_obj(*resume_data.wowlan_status);
 	if (!resume_data.wowlan_status)
-		return -ENOMEM;
+		goto err;
 
 	if (mld->netdetect)
 		resume_data.notifs_expected |= IWL_D3_ND_MATCH_INFO;

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

