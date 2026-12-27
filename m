Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411527;
	b=Bk1EBmk7ZC1CBKjHHdu9/gq6yfZDFKjH+kUiHa/XYQk9EydKzqm1m+Y2Qf1zjbBHJaW5
	 QCmuhbrdY2O4vPt2tB39cJV9clE9CGZUfoHgEKS4GX7Fvlq6DeXo0st3l5kWcfGIhg2n1
	 j9e3SMAshM7Fbfq79RkPpiV1xsA3p3HCFlqUvQGFFaC/rJENdlm//D4LckxKa/rOJ9nXI
	 7wKxhZg4WTFlQJKS0Wc/dxuntjWo7n//mPQOkg/LzxTvxtApZS9CbWFow9bb9UeM1VOD/
	 K5/wxOO2dxu3yQ6S99+82YJ0tHcAHyciBAvY1baBYYUQjhSr+iNb/5iM7nLuMceznSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2yu/UzEkrFzZMBz5zlJIcSrYNusA3Jkw7JB0F3y6an8=;
	b=tqVXEiui7VlIEB+pgVeVFpah9ZrVvzhrH9j7wikaH9IisVQ2sj6KGKadbsmqpphKlll0
	 uvFEMV2TZK7CpHe4X7lgEnKXmc9xbG5QQaLYEbDhoWmYircusX2PvDwdDKrHFynbhvGes
	 z8AkiYn5UyMU6IHU9KIwwqnMscmctAC2hAP0UF2BplmG89ofliDbyTXAvME8jiIFU8ke2
	 nvn9ouFXauzuIlL9AZfbU6jheoHsYK/UhXz8nGLYHYucPiB3+LYKdLwBAezmdNbm5JBwu
	 A8yAzG1CwqhLLrq2IZtLJvQfc9qDirpD2AffUYkK4v2Gvr+3GxiFME8vpd+Ty3WGNyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TN7DD9EB;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CA0606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 22:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4CA0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TN7DD9EB
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so1773873f8f.1
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 14:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411525; x=1799016325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2yu/UzEkrFzZMBz5zlJIcSrYNusA3Jkw7JB0F3y6an8=;
        b=TN7DD9EBmO3+DQ9V5gSBCmH3BRBoDAwiIE3vVIUgXlYhgyT4811O9zyF+urEt8qE0z
         UkK8wQAX1L1exqiVl0GQ1WOAshKsWE6ic/DXRxhKgGXQsO9ZcHm0neA4sfp3fh+YYnye
         fB82hLmBksdJ6sXf1Av5Q5AeKc+rEBDrEfmRA5yCyG5XuePKJ/88oL+CLHw2c8AL1Ncc
         KnGbnudMp/1+37MnnAmYd3GZw7g7b6Us1N60fpP5DUlogweSe7wppd2gYwucaa2DzKDZ
         siHEXIr9ENHVyW2SsofFxftSMw3uMqZK4KLDnlfMRnan9FQ4kOZ7Fceu5LLz0p74hIX4
         1Bvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411525; x=1799016325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2yu/UzEkrFzZMBz5zlJIcSrYNusA3Jkw7JB0F3y6an8=;
        b=qze8OktkrOjFqECyoi/tMSI51HYZQEZeKb95EQIX7xhXG5oneee0p7CRGUI9gKlzV8
         RCHgx4hVAFiLEgenbLCzQRsLjhd5mjgT+cBsXlWULH6DWbNs75Du0+03t6ELO02czxeA
         3HsCT7x0Ct0pfykHOTDvMFeImOSuj6nFTKe9wRIfmtN5ytbeVQTxnmjcouFcHd07ulz5
         c6DTzXyIdS7ZzA6FUx198kOthxO7Hi608IqSC+XJx5Zc5hLl9DT6VZX9MJ0AoWvlkXUo
         +XDty2k4E0t1x+XiZtdyfinbP0hpO+2+gLSinxSD4mMZbnlsZoPFBXk2HcfF4DjyVoge
         TJEA==
X-Gm-Message-State: AB4q+uEJBvtGsnP0ueTOZKXqjtdjvzw2zfjBSojnNmDZw0ATHv5fiP+d
	PfRpoJgiosbdXTgpB/nzU/dWcX8JVvc0sgRCqAJIWphPmIIVZdfKe1YLmdLMCKtgY4E=
X-Gm-Gg: AZFdTZdKvn3ZL6nINaJeVyTBWMfOJNrwO33xey+V3Cw02ZNskVJXRflVSmpnLU+4FU1
	jtIcbzeMgi7leYBvKzyhnDLuq6rWOqzvUQv9jHCl+gY0zjQ8rSDzv6ugRqJKSZr+z8Pe/uTqFr1
	GamE7wR97RWWdQv47g98BwOksiIRN3PzY3hIIjVVLLg2gwuq8sBEVmMzHsc2mDhT18Z+sP8jKAq
	bZ8GvNeT3LfuXfS/5bZx99ERDfWoD6TY7JiG+FGqT6SBBoeMlXVyURO16uPae8RKJkvYMh8faRT
	YoRbUFUMG/NejOk06qQjzxATF+RkJTVT1fMeLGN7wStjtGDQSCuxJ7C2IHtiZeqNBPvXyWQfmph
	2LLXSq7FUwA3lUEqtP0M/FUwroBNIF75SS6iPz4LVwAJ0lsOzwxHqTTrlhyi0YY3T9lC3NTvlP/
	gbe44ydPtS9HNSCrIujWn2HXixqdwuseDSBJirFCZktth4uHkQD2+zVU/SO/3ulYLBYueXfCFIk
	LUyvdgk/Qm4PAuivBExcPl8505Qkx1PxDJ8KcLmB5LTAXQtGffsgrCFyTBLHTS78mRaJj5QoyCV
	uDdlBnZC8qbxkUkNUmgQysvu5LYvef2OSZjRau/CAegNF4B2EdgsyMsbIAoIrIFnNjyQyeu/stw
	4ZKDimWn/Xbp5lqxYHeWh2pLjhSI0JBK/Y4iQoPz2KbCzaYXBkM9jmsr+G3vzKghIugRaXPAMRC
	tw06pkgfXZuFHyaaCiNV1QtBx7uF2vZ3UBIdzDhvxe3kyxrebIKZDmh5BHYfm4RLUZPmejnSqQZ
	FUvsXHyr18=
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr294824415e9.0.1798411525208;
        Sun, 27 Dec 2026 14:45:25 -0800 (PST)
Received: from localhost (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm664193985e9.5.2026.12.27.14.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:45:24 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: miriam.rachel.korenblit@intel.com,
	johannes@sipsolutions.net
Subject: [PATCH 0/6] wifi: iwlwifi/mac80211: PNVM, INI dump, HWM, DTS and AP_VLAN fixes
Date: Sun, 27 Dec 2026 23:45:17 +0100
Message-ID: <20261227224523.63753-1-divittorioluis@gmail.com>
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

This series contains six fixes from a target-path AX1675i audit against
mainline a79543c10b2022bbe6bc557a4c2f945f3b959e9e (2026-12-24):

1. iwlwifi PNVM aligned/SEC_RT length validation (IWL-CORE-01)
2. iwlwifi INI dump get_size overflows for err_table, special_mem and
   internal_buffer/mon_smem, plus overflow-safe allocation sizing (IWL-CORE-02;
   mon_smem and size_add() overlap a 2026-12-25 public posting, disclosed below)
3. iwlwifi empty HWM configuration TLV skip (IWL-CORE-07)
4. iwlwifi MVM DTS temperature response length validation (IWL-MVM-01)
5. mac80211 AP_VLAN rx->sdata restore (MAC-01)
6. optional iwlwifi MVM split-RX headlen hardening (IWL-MVM-05; component,
   MVM-only; mld has analogous code; rejects headlen > len in split-RX and
   tailroom-limited paths)

Threat model: IWL-CORE-01/02/07 require privileged firmware/debug-file control
at load time; IWL-MVM-01 requires a faulty/malicious firmware response; MAC-01
is reachable by an authorized AP_VLAN station in the same TID/reorder batch
and depends on bridge/VLAN topology (no hwsim/2-radio E2E). No unprivileged
LPE/RCE is claimed.

Novelty disclosure: the CORE-02 mon_smem get_size guard and size_add()
allocation hunk overlap a 2026-12-25 posting by Daniel Owens, "[PATCH]
wifi: iwlwifi: dbg: fix integer overflow in
iwl_dump_ini_mon_smem_get_size()"; err_table, special_mem, and the additional
entry_size/entry->size check are novel. Full citation is in
g5_novelty_recheck.md.

AI assistance disclosure: This series was prepared with AI coding assistant
assistance (OpenCode with DeepSeek V4.1 Flash, plus independent AI review
passes). The prompts requested a target-path AX1675i audit of iwlwifi and
mac80211, KUnit/KASAN reproducers and fixes, and QEMU VFIO hardware
verification. Code analysis, patch and test-code drafting, hardware-test
harness/log interpretation, and documentation were AI-assisted. Results are
reproducible from the included materials. The human submitter is responsible
for reviewing all changes, verifying the tests, and taking responsibility for
the submission. The submitter directed the inclusion of their Signed-off-by
and certifies the Developer Certificate of Origin.

The six git-format-patch fix commits include commit messages, Fixes tags, the
AI-assistance note, and the human submitter's Signed-off-by. The patches apply
to the pristine snapshot.

Luis Di Vittorio (6):
  wifi: iwlwifi: fw: validate PNVM TLV aligned and SEC_RT lengths
  wifi: iwlwifi: fw: fix INI dump region size overflows
  wifi: iwlwifi: dbg-tlv: reject empty HWM configuration TLVs
  wifi: iwlwifi: mvm: validate DTS temperature response length
  wifi: mac80211: restore sdata after AP_VLAN control-port delivery
  wifi: iwlwifi: mvm: reject split RX headlen larger than the MPDU

 drivers/net/wireless/intel/iwlwifi/fw/dbg.c   | 53 +++++++++++++------
 drivers/net/wireless/intel/iwlwifi/fw/pnvm.c  | 21 +++++++-
 .../net/wireless/intel/iwlwifi/iwl-dbg-tlv.c  |  6 ++-
 drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c |  3 ++
 drivers/net/wireless/intel/iwlwifi/mvm/tt.c   |  7 +++
 net/mac80211/rx.c                             |  5 ++
 6 files changed, 77 insertions(+), 18 deletions(-)

Thanks,
Luis Di Vittorio
divittorioluis@gmail.com

-- 
2.56.1
