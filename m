Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073894;
	b=rt1tuN4338F8ui6Bo1raKMdC2JuwNF3kL27CFtdQv+SGuM/CtMB02UXi5nzZgBxv+eBK
	 YeHEpf92Gv1DRchfFb8HdQ0R7KfzHwnll2PN7V3UwHKbjLx5TAEyprlBI8EoiFJs0f8lz
	 9wDQMVjRMfGYktv6vPUMfHDYHeecVSoJrztT84f9wSGIXNQ09QLLWeK9lYu5smg5PNQ1t
	 njBtC3QB2nr8EtWOW1IiOIoRU3HxqAOPCBOEIigK0jgQiM2YFFZYXEfZbw2Nb/NxEknMd
	 LTfKPXbQ/vYxTc/7RsS54AyZfr2/R0JKv0sKNs2GpdQZp2K4fx6Cs25F3cdPoSP0dmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dpWvjpsTgiiDBHCniPsnwJWvnAw0y6b3YixCQH3a0zs=;
	b=zOiuHDOwLV43sSVzvRCeXBtljIvVlXzP6clGRa2xtLXyzb0Jl4X6kaQtCVidsuRwQWTb
	 UOpEYrtADoqB3eb0L62vw7T9qvg9cZy6QF+xZxnPyJGNWf4leN/NH/HGPPDHro2TcSDO7
	 wVn59Sl6JnAeSSWTjyjUMtBJOfzr6azlDSeEq3XHfK/4vwiI79uPgApfyQ6dMMZhdtlQs
	 vuYx+d6cStDMbeFQqL/qwvmUlVz0+kc1NldX6xgL4ERKfqHzpDbCQt8MWM2GSzdA0KWJP
	 dVrN1jbOH6ST4QUrZibV8Guo97hqka8QlxyDsrMkz2gI2FS+r97Gb0L1BcTnOqRCphg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSLsxOeT;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83461606A32A
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 21:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83461606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSLsxOeT
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso18207428c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073893; x=1796678693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dpWvjpsTgiiDBHCniPsnwJWvnAw0y6b3YixCQH3a0zs=;
        b=ZSLsxOeTW7pua5iM8j8HI4DnAJ0IlcmYNhKtbelPizbxyVcle/edbzZe3hh/E7nlSY
         XqCuSe5ZEOUKwAE+wRAcWNkS1/scm+S5O/ZjJcilWFfG9q8FEJ+UpOQ60Chh+8gETnCQ
         5O5TmoEzCzyTAecBfv5AyVsaCqd3nCt9LLbV8Hl2WRcuA9q7+BaRonNXv5i1hxBQevGI
         +fPx/DVOVhkiJjjvLxNqIANZB1sa4G5OBq7dIZfr5UQISogOfx+CZSTVzM+7MYfG22W3
         ji0w5Ylm/vqu1mlD+WzNvpkR7NLy3PX/zfrcYCwg4NdvVkKZ7pGnY1Iy56rOP4EGvrMb
         adCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073893; x=1796678693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpWvjpsTgiiDBHCniPsnwJWvnAw0y6b3YixCQH3a0zs=;
        b=2h2MdtLnoA/TJ3cPF11QgTQbXbk5lJxD+4NVyzment/LOZmY590/CteoeZ1ybJc5ml
         IxTzkY9hc7CimYO0JnkhxoHkCKgyqKeWIuJw0vCCDvonE9vZ0raCTxfTjRigazMSFJ7m
         KKJywzIs2FmV7BkdomcgG5mVclbj7/ivRsJL18JVrfj3eba6WbfK5+x+iegA2zdhSrIj
         SnDHB8s02hTRhZkiY+6JFXmQbjPkBA4W9FOFfTkkm+wfArK3dQSqPEbRUnh8qCSeTyXX
         p8F4S/Wb9/NQcWjYx4o+DhRhaKLeyAszY5/1RndU6kWMaM2oPeOp3W96lnt0gwrh+3OR
         b8pQ==
X-Forwarded-Encrypted: i=1; AL+hErGCpyP7kew6cqols4h+SoWAFTMPCZgWA3yHLmW5oEx5evk4ZTn51EpDph1mSlXWnJD8gZ7/KmObczwdXzPMcQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+fWTV4hAEFdaqWuJWNbAm9QdMsjDbRAPaDAuvD7OL0OSUiZWjq
	94Zeloom2f9rUvuTos4U9jf3ei9zfV17v1iXqlrWgAoLhHT7Dzmd/Tz+
X-Gm-Gg: AZFdTZdQYZy6mpwjBeOYER4or3w7u95qLKLY7UIFfjxzvsaYQ+Q+acTgkxLKlXAW3Sm
	Cy7LqwuUfWwg1q8nRA2b0wA/uO8xJbMwXVvwr/on/vJZelG1rcsLHYTDrQP0xjrKn+xP4PO5wiU
	Ko7RkrwBbuZr/J7nk7eAYAYokozlHwsxy18vSJpUXFCefoSVISE7/L2h4QPYjgTLrW+9L68iD4Y
	B1emm0Q+Aa67e+ghtBpZCB5Y4gevSWVJZQ9pip8r6sed+DO1NtVD+gb9shRa7LxSnTyqyfO0JOB
	GBbrHc3Isvsa+DMBN7ShHTB4civ52vnl8c7nqILgGP5b1z8pidpjYnho31bhRgJA2hG8YmrYe+C
	zfaloSyTsNkqqbPyJpbHYFUjeRKwIvEtdEbtP+pQ6ds/ifJpPu/P1vKSpGbyezlEPtmFmJ2bh5b
	di25tATUo3QyIrQZJmh10a3Ys27hXA3PXEVjtj7Kdss0leZ59iShmjPFzdOsOw1viHWphvHEcRm
	BfbtgxxQ61ch1Sc33OC+qlD50tBGalCrckiC5noT9si+Z/ihuXN5kaADNBC3ZyA9HlJy2LetGmK
	zfD2jd8/e0Pw8SipyZMVCYNMRo3sG6J0jpYfTpzHBI5OTtes
X-Received: by 2002:a05:701a:8148:20b0:196:e2d0:129 with SMTP id a92af1059eb24-1b55682362fmr32781940c88.2.1796073892575;
        Mon, 30 Nov 2026 13:24:52 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm98505452c88.5.2026.11.30.13.24.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:24:52 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: arend.vanspriel@broadcom.com
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] wifi: brcmfmac: clamp SSID_len to IEEE80211_MAX_SSID_LEN in BSS comparison
Date: Tue,  1 Dec 2026 02:54:46 +0530
Message-ID: <20261130212446.85622-1-ertanuj96@gmail.com>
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

In brcmf_compare_update_same_bss(), the firmware-provided SSID_len
field (u8, range 0-255) is used as the length argument to memcmp on
the 32-byte SSID buffer without validation. When SSID_len exceeds
IEEE80211_MAX_SSID_LEN (32), memcmp reads up to 223 bytes past the
SSID buffer from both the incoming BSS info and the cached BSS entry.

Add a check rejecting BSS entries where either SSID_len exceeds
IEEE80211_MAX_SSID_LEN.

Fixes: 89286dc94520 ("brcmfmac: Update connect setup/handling routines for multiple bss.")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 7573171..fd09c27 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -3619,6 +3619,10 @@ brcmf_compare_update_same_bss(struct brcmf_cfg80211_info *cfg,
 	ch_bss_info_le.chspec = le16_to_cpu(bss_info_le->chanspec);
 	cfg->d11inf.decchspec(&ch_bss_info_le);
 
+	if (bss_info_le->SSID_len > IEEE80211_MAX_SSID_LEN ||
+	    bss->SSID_len > IEEE80211_MAX_SSID_LEN)
+		return false;
+
 	if (!memcmp(&bss_info_le->BSSID, &bss->BSSID, ETH_ALEN) &&
 		ch_bss.band == ch_bss_info_le.band &&
 		bss_info_le->SSID_len == bss->SSID_len &&
-- 
2.43.0

