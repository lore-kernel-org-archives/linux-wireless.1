Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762862;
	b=MCqseBwwAFBgk911N75srM5k182OWAFtaQkKeURuryPxQeecEAQ5EkYhG+VRU6hrYFno
	 hzBdBZJhUz/5DfY2YORE8KdqT9Ge92U7N8/64YJIlQ0OH6w8j+BKMlsJBjLHmbo1e/zZB
	 KpCUzRxIq/bEZXDLJDACYg4w+cEI/HaLaloQQ8XfNNaaSAAyfKDjrPb9nmE4vLkGlJjoo
	 y4JWHH5QjPhklz0ZFw48azRURazRDutWX/YT0IID6+MVYDJTy7jy/wXxflGof3Vnrqrb/
	 ZZIY44bpGb1uXqODMk11FqoURWnBnkNthijYq6f+i8cRZRf/lS35D5G+ieTe31EFHJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=CX5kkh5JODU/BJDqja2J+oZfoEu4pYkQhiyN0soXYsA=;
	b=SduHaLVX5IVI9kMsyUQvIvQlus/Sr9O2A4wBDg8yomzkk8fKBXb3Rl1fTm5DXqcYeCvs
	 w73cbgEiCn4/of6UV/KyuUiDfjkCY7XDZiVHWYPk69CySGz+XzHWjgtaezb15OmdakuG1
	 aiOJ7ERzGXjweDi1Q/V74OkDatcYjeEpT4moWyRbrDnVcKB7xT8H6YXj+kq5nPQ9eKSRG
	 gDYmyNiqrlfRx+ly53boU+KWpjG3wnR+1LaAjEM6kevKUrzcxxCBQ2SMzSKnUUCWV69WL
	 9Q1CVfWZardLGygnv5Zur7i3m9C5xFZAT1cr8Kbupf0xgoBfHfSWf2mW2Hz1JWJGdTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N9/9ZcxR";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2044B606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 00:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2044B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9/9ZcxR
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so75673995e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 16:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762860; x=1799367660; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CX5kkh5JODU/BJDqja2J+oZfoEu4pYkQhiyN0soXYsA=;
        b=N9/9ZcxRrLR7h4nCyjOtE4fBWRZK5+RBy+cgALxD3yrSza0QJQtMPq75nxCFnTt5gq
         rPx6EFuV7Zx8Hb6IR71DSX3IXuJacnqA5ZH1xHntODk8Hns9dqUGikaP1ksTtBImMjS1
         HAlC1tn5eRh494FhF3lblL2ZSicRhOnU5x4u/VGUVcgDOOsAiglMyLlUv0RQBGwKErah
         oFa4gTXRaQMDtOps3WH6wrHWRrXUEVUx7beKsstsnMKDexGay+DDazvg1PjUApu8gk+x
         XfQYX2EtqonDQQ+W5BQ8zQlZSvRMocsgwnPd0xjQLOdK4XRlsYhcCMj91C3shpmgjonM
         sHLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762860; x=1799367660;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CX5kkh5JODU/BJDqja2J+oZfoEu4pYkQhiyN0soXYsA=;
        b=T7HsvYOy9dO7XbJjhx3JO8wqWIajpO46pRWTTuPEXRyJbxq1EnFabkuFelMruzMffZ
         hY8A5dLgirY5pXYf4Idc4mjZ1X3e3fniSbKXGY3AhQ8tWGz1+lmctaH9enilOwU4m4ax
         /rjtxSzWDxjKu1SDwF6v1kF8do82AOW90tGDFAAafHJaRX6UMmDEYTP4mhKLaEczpoa8
         tO4SZhyqUxWHzh7Oiljx+klQp+j3XGSIIqMibT1re+0JK67J40lNAsPo8ey242qk51fN
         8MVeZq6PYcqNh8+hK/Q5eCwGY9GNnVSdSkEawZkvGSw8vQyOsRODtB2OjgzWlziChETR
         bsKw==
X-Gm-Message-State: AB4q+uF1/ris5o/WJdVj3qdH4LbGv0kGEdgMV3LMP01Fbdoui/746RkD
	CzEDDZWtQTH5IgodMth4tu15ddY+lsB973fArfbUhWYfaikx5WU7QE/m
X-Gm-Gg: AZFdTZc+AcHXLEEOBPou4FMsGU8f6+OByqLUoVDGa/VjlLMauJByB0Li9yvElvlNxVP
	/OGJK2DeUmNq3f9yMBJQ1lU/6hiK4hCIEok701AyBdVcTc1AHT7O1NDj7etlSfv40EKzb5tKr+N
	P8rJW9EMR7drQeWDCJa+1gW9igDOM0JObRPDIfIDiAwAGPme6C2yZWe1eA9bHTJqwgsgPQSTq2x
	VUJ81hSE7kQjZ5x42fJF9rCa/xOAkB58v5P3GDOvQ+hXvS3BXEp9TrjJSBd/iwqE+o06TeBrRg0
	4+SkOMHR82KQ1VzKOL7jIcOojBjQhtwy+EqvTlpA769TdoDDIGlustk8Eo7JWimuUhLre7ixQi2
	K3bqVzuoI/Pa7iicPsC5JpoxIyK+1jm8I6S1ucchN5NHTa3Uws5onK+uVUHjhtc7jTg0ARfY8TJ
	vvL3+WqYuIO+kc6TJw7BtpQrpduMSUugSfM+FiiznI+rZ2zh2o5Y6I4STgr5H7fyxdov7qSfrIU
	A1zstSh5Md2unC4QFeBDR8yrCy/UJg0R8F8MyL5yZQrrS0oNTCxD/JkeWgDXBwv+z0TQwurkE2J
	8k9TS7c9MKmZBbMRZIoYbrHYFrESSGwFu2GFJyGjbeUlM40YSNCR2vUa1A==
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdcf8ab6b1mr347482875e9.18.1798762859584;
        Thu, 31 Dec 2026 16:20:59 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm830744775e9.1.2026.12.31.16.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:59 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:54 +0300
Subject: [PATCH] wifi: mac80211: Don't WARN when an AP's DBE capability
 comes without EHT
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-mac80211-uhr-dbe-warn-v1-1-558fac1f27bb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMAyA4VchPduEjmSCr2I8dKNASZymAyUhv
 LtTj9/h/3fIYioZLtUOJi/N+kgFdKogTpxGQe2LwdXOk2sI7xzb2hHhOhn2QfDNljBw573QQP7
 MUNqnyaDb73u9/Z3XMEtcvjM4jg/ZtLHVeQAAAA==
X-Change-ID: 20261231-mac80211-uhr-dbe-warn-ba966e1f167a
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762858; l=2135;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=x9uHdfVCwrmR+kssY1GkEiO6ng0ULs01fl33fA2tqnI=;
 b=KAlSP1CfXuwVEMSCfGIj95Gd8vVIeFRCHpt4kbUnQVHyXg0S4BLy7qkmYVpckT/ue1rvcnGc3
 NQkwI9xRWbyAdUwfvCTv6LSA9CFJ4zKscZ2BxTak47wQ0lA9G+ItJw+
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

ieee80211_uhr_cap_ie_to_sta_uhr_cap() warns when the AP advertises DBE
but the station's EHT capabilities were not taken over. That can happen
with valid-looking elements from the AP:
ieee80211_eht_cap_ie_to_sta_eht_cap() returns early, without setting
has_eht, when the PPE thresholds are larger than eht_ppe_thres (for
example a PPE header with NSS 16 and five RU sizes), while the element
passes ieee80211_eht_capa_size_ok() at parse time and the connection
stays in UHR mode. An AP can then trigger the WARN at association, which
with panic_on_warn takes the system down.

Keep ignoring the DBE capability in that case, but without the WARN.

Fixes: 4a516bfadb48 ("wifi: mac80211: track APs UHR DBE capabilities")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
An alternative would be to drop the connection out of UHR mode when the
AP's EHT capabilities are rejected; I kept the change minimal. New in
this merge window, so no stable tag.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested with real UHR hardware.
---
 net/mac80211/uhr.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/uhr.c b/net/mac80211/uhr.c
index 80e02f5ccd..daa68aea9b 100644
--- a/net/mac80211/uhr.c
+++ b/net/mac80211/uhr.c
@@ -34,8 +34,12 @@ ieee80211_uhr_cap_ie_to_sta_uhr_cap(struct ieee80211_sub_if_data *sdata,
 	if (!dbe)
 		return;
 
-	/* must have EHT as well, EHT function must be called first */
-	if (WARN_ON(!link_sta->pub->eht_cap.has_eht))
+	/*
+	 * Must have EHT as well, EHT function must be called first. The AP's
+	 * EHT capabilities can still have been rejected there (e.g. for PPE
+	 * thresholds that are too large), so this isn't a driver bug.
+	 */
+	if (!link_sta->pub->eht_cap.has_eht)
 		return;
 
 	if (dbe->cap & IEEE80211_UHR_MAC_CAP_DBE_EHT_MCS_MAP_160_PRES) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-mac80211-uhr-dbe-warn-ba966e1f167a

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

