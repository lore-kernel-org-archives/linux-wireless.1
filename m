Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664257;
	b=ptRTHESY1QgVIQaZDIhKPK7eMUb9MCKyUA4XXNkfPcRqxcXVdtg4ugaclFmD95sMofr5
	 N7yu5MNlqtemoVF85I/yE9VH2bNSaHPxDIP9bWIqBva8Udnpi5cexgJ2qI3OHLFVgmsGJ
	 rbGid7tBfA4bLzkd/2SvtBOZoJ+omkpVuCOO9KaDaaQCLfxntrw+uS3P41SHb7gGJyExS
	 hfgxktb20kDQJ+kucOFDKuJkxBc3wyVgI4jns4vGaYP7tCNbIhsrrzNlYiMg+BiEE2TQ6
	 iYSEyebFmu44k/qXx/8KDnCmcxB7/ZmQw663ouR8u6TNl3Ht4FMaSCKEHAiILCq5FDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R29GozejCQEX9Ubs1hOE7nwbU2vtuU6tB4bgsUAlKoo=;
	b=4zC9rzP9swmvZXF0PwOOGhGa1fOfyjBIZ3xFtN3W8M6lYLAOsXSYt0VCl1ctgJABMoa/
	 Sd4bhWrkOcEvAVZziLq1dZYyZOmqxo/8i/Ao7Ury50odb2KSpPrGcAvd0w6ZqCaldR1/i
	 OyPfRg8iSQ8OTYqE+cZpcqJSCbvobCQ3Af/2OgbQH2NXXWyUFPG3h/pNJPX0H73nh9Kox
	 L30Teke0JdgaCw3jQdow0H3wTMoejsCwFYGahfZOeeDZ560jEauTLDyRI5SUc/4VHbLJh
	 zMd31zO5PFM9apfAK06i6iZdU6xStgy1aaq6kKz7VP4jbhbTWUV0tM0nxvmgvGH4SEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X6V+/eJe";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92ACC606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 07:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92ACC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6V+/eJe
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1216942a91.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 23:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664256; x=1798269056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R29GozejCQEX9Ubs1hOE7nwbU2vtuU6tB4bgsUAlKoo=;
        b=X6V+/eJeRrFg/w2vnZlBq/LKRq3YvMN5is9goh87xRQIpfYhXN/pRJceyIAJjvVyM4
         EpSeCrmhnkOWz52zsZFMEIQYDxC9VbL8ee40g5NomlngJGiqArXuFbKhdIOQ0JIsziXE
         tQlK82F0jVayxTobynoxj3WQGgOidLuaqMnn0UNSo+rFOKfXQkkgNSaHb1iHODuRpv8X
         1qJtj2Lbu/RMx5tAxKpGZPJrkuIIxshQh1c5ROPdVren9VgY2y6R1U7wNAwXWptBg4GR
         m6Q67O67NqNTMk160Ca1C2XQE/GWap66tWrHyPDz+dYcO3JbRFyfDJ4wxKuk/FjvqyOn
         5+fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664256; x=1798269056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R29GozejCQEX9Ubs1hOE7nwbU2vtuU6tB4bgsUAlKoo=;
        b=GHBCV9YysnJcZ2ektThMGajOt+cg0wssszRQWVQDbhG0B//bQ45tr48KmqvApOBp85
         4MVRZQu45W+rqfbe/ZzMm3jyXa05lVl2EU9R6HiV3hb1bGimDiwd1rUxFQBLusPlfFCd
         SBetVhYj8TL7LrtL3/YsijBSBG+cab6RSxNdbAB08VdZwgnBDDelFwX7GpOQB7A/uNwP
         cDufl9BAAfeyrwVUPyiKaqdfDjMeROwhkAl25DOn+ByBNGLxogBjCnIn/LdlOxqFknKj
         lqSjCMBfkGUe/CUUmTSKFUHazv3ccexeIoSDfSYbXpbBafuCBE4XRRBDPVZ1PfqJJpN1
         BOyw==
X-Forwarded-Encrypted: i=1; AL+hErEYhHQIX/FVRs7H1v22ed7sNFeCdtzXplf0nmY16A9CO3BYrov7pJdLylKMofgLPDvr5jZY0OOeXbuzIVWFhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHVu0mvw1K4i/+0LSJL7zBe6+d3FD0GSywJSrdW7RFy1yZMamtO
	wlsZh5QwhEw/vDKTsTmKbsLdfqmJLzRJFGkWlt0LxsK6fKMBQM8SBJha
X-Gm-Gg: AZFdTZd1Krdxa0DGeo780M7Dv/7NHRh9Jh3dE0P9dIdcBe4Nhxre7vUHFxyBoaFapSq
	KxIBB2bCOVaoPshlpm9nlj6LrP1sNyBY3MMTqjbEl6M7sgum5sBOm6sQYm+8DomcKTpwfvfLdDj
	2ZqWTa7ck7M28Uk3odc8+tMWpHNYZjygmEnLOPMhsjBRB0cEWBrl7QJmMXGU6C5Nn/1YXfjl9ob
	E24rJNlSz+XKhYUZ1Q8fwEQdsVAQNIDpeJxL+6VT3h40ilJClyHU0uV+yjEG3LU3jlD0Zi0xFTi
	Tt7a0tZm360Qrg2p+1m1dB56kTcwk+3+wC1kNlTdXpmcPm0aQo5bsS3T+yQgEJghUrn60HfMjAX
	5/XGBrGzkK74czamXgmypoIsIG+gYnpeeOmb2gTDEQHqt07PgKY2Pm4YxrkAHKLs06pCjoxDy07
	sM8pGdTsvSJ6b5klmEPogwAEIiQeWJcwPrxTnf0bAg/J6tOUw+pkvXxnmDLfL/5sut6xOsIIfDb
	07SpRxFqepDFBnA7jyUyn4cWumCOiTqim93W/HE73tTma3gdC7XhKBnWmm+MRter9SfLlLA1wZd
	6Qpq85ftzCi/TWi1/FKNukWYafmP4SCRoJEECAjeWmRwwV2es3L53w==
X-Received: by 2002:a17:90a:a88:b0:3b9:b44f:b797 with SMTP id 98e67ed59e1d1-3b9b44fbb3cmr574057a91.19.1797664255638;
        Fri, 18 Dec 2026 23:10:55 -0800 (PST)
Received: from localhost ([2602:feda:f39f:a729:2149:e0d6:f628:e5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm2631325a91.12.2026.12.18.23.10.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:10:55 -0800 (PST)
From: Jiaming Liu <jimmy233lau@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Johannes Berg <johannes.berg@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Nidhish A N <nidhish.a.n@intel.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: iwlwifi: mvm: fix VHT NSS encoding for injected frames
Date: Sat, 19 Dec 2026 15:10:52 +0800
Message-ID: <20261219071052.77041-1-jimmy233lau@gmail.com>
X-Mailer: git-send-email 2.50.1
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

In iwl_mvm_get_inject_tx_rate(), ieee80211_rate_get_vht_nss() returns a
1-based spatial stream count (1..8), whereas RATE_MCS_NSS_MSK (bit 5 in
v3, bit 4 in v2) is a 1-bit 0-based indicator (0 = 1SS, 1 = 2SS).

Passing `nss` directly to u32_encode_bits(nss, RATE_MCS_NSS_MSK) inverts
1SS and 2SS in the firmware TX command on Intel AX201 (5 GHz 80 MHz):
VHT 1SS MCS 7 was encoded with the 2SS bit set (0x5317 v2), while VHT
2SS MCS 7 overflowed the 1-bit field and wrapped to 1SS (0x9307).

Set RATE_MCS_NSS_MSK only when nss > 1 so VHT 1SS clears the NSS bit and
VHT 2SS sets it cleanly.

Fixes: f9f5cc864533 ("wifi: iwlwifi: mvm: support injection rate control")
Signed-off-by: Jiaming Liu <jimmy233lau@gmail.com>
---
Tested on ThinkPad X1 Nano Gen 1 with Intel AX201 (8086:a0f0,
QuZ-a0-hr-b0-77.ucode, 7.3.8-arch1-1, TX/RX masks 0x3/0x3, with a local
lar_disable=1 change applied identically to base and patched builds to
permit 5 GHz 80 MHz monitor TX in CN regdom): probing
iwl_mvm_set_tx_params() v2 TX commands (n=3 per case) showed VHT 1SS
MCS 7 changing from 0x5317 to 0x5307, VHT 2SS MCS 7 from 0x9307 to
0x9317 (SGI 0x105307 to 0x105317), and patched VHT 2SS with explicit
radiotap ANT_AB encoding 0xd317 (same-window v3 initial_rate in
iwl_mvm_hwrate_to_tx_rate() matched; no independent OTA capture or
base explicit-ANT_AB re-test was performed).

With this fix alone, default-antenna VHT 2SS frames still receive a
single TX antenna bit from iwl_mvm_get_tx_ant() (matching existing HT
2SS behavior), and these probes only verify TX command encoding and
firmware completion initial_rate rather than over-the-air delivery.

Note: iwl_mld_get_inject_tx_rate() in iwlmld (mld/tx.c) has the same VHT
NSS bug; left out here since I only have AX201 (iwlmvm) hardware to test.

 drivers/net/wireless/intel/iwlwifi/mvm/tx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
index d3c2fe8..5a4823e 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
@@ -305,7 +305,8 @@ static u32 iwl_mvm_get_inject_tx_rate(struct iwl_mvm *mvm,
 
 		result = RATE_MCS_MOD_TYPE_VHT;
 		result |= u32_encode_bits(mcs, RATE_VHT_MCS_RATE_CODE_MSK);
-		result |= u32_encode_bits(nss, RATE_MCS_NSS_MSK);
+		if (nss > 1)
+			result |= RATE_MCS_NSS_MSK;
 		if (rate->flags & IEEE80211_TX_RC_SHORT_GI)
 			result |= RATE_MCS_SGI_MSK;
 		if (rate->flags & IEEE80211_TX_RC_40_MHZ_WIDTH)
-- 
2.50.1

