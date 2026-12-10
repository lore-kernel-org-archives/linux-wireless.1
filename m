Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.154.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861162;
	b=uJv3EazvjayAuXBCyLDZ38+wsho83fwXTQmb8EYlp2H8Mj0Tnjntmk05LVoPHQTNFwOm
	 d16gKoXFw18ToIWP7CWjIbCSIuZSPMT/VpieflPZtWSK0zfqxYlAgcx9UFDP4QjwPWhC/
	 UsZrRN8aeu0mWwZnUtFMtDw9jir+T1JpasfB/pjjpKslygaR+APAdO6fFIzGFDE29JfBf
	 T2jst84nBNmri4KOQ1MNsUKN+xjSOCbOa7WactvhwTdoYBDkLFx4mCSfJ8/YcKlPolB8d
	 FRNscdEQN7ZfLbuDhdFNJ0abIyHo4s3DOMmVItuanSFLI1SjTvl0ZUggf4W8LtsXUfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861162;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-MDID:X-PPE-STACK:X-MDID-O:X-PPE-TRUSTED;
	bh=r7jayucg6A1WWTkrmGZw62y141rvyTYIqLIognPxn8g=;
	b=aqTMA20P8cRg+j16fh/Bzs9f7jmqdVW0ca0KNcnE+7T15OehdZadx5Q5UwuVgSjaMS6r
	 bz0aaIkpGH1pYNxLiDx5WnZwqkAncpove05I6ppX0NM3k2OEJHRcckRdap+GtJEVcT7/w
	 0kD0v4cRDxgfMoOtoIKCDkotzgHS6dRzdXL3hKAmwRPPP5Uo+HwxDQOdU5doKKg45hFqr
	 HkjMlE0unzgnar1cL2MQonsfm3PS4xjH1dqeuZh+/5OGpLr5KdcIZTMaRjiIW3uqjx//q
	 T8TgTZ4q1A6KmjV7dpD0HsFsBXnoZMp1q85uvh3OTe8lXegS5PNSPlk5UcDpeOI5EIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=candelatech.com;
	spf=pass smtp.mailfrom=candelatech.com;
	dkim=pass header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=Y3c7xXxQ;
	arc=none smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADEA606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=candelatech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=candelatech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=Y3c7xXxQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candelatech.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:date:date:from:from:message-id:message-id:mime-version:mime-version:subject:subject:to:to;
 s=selector-2026-11-03-0; bh=r7jayucg6A1WWTkrmGZw62y141rvyTYIqLIognPxn8g=;
 b=Y3c7xXxQldV97NhNWxlyRdmm3Ha+TDaHgk1kXivr6+oj1Pa5QC6KmHSVdP6Ob002bM6z5nE4BfBSmnxP3tHA+GWUpeZkRXz4qkjM82dx4nh/hUjmUne4/gKA8V8g6NLAGekSal4/B1U9jWMcK1u5MRp3WscQRxjDJ1gZiTEWlsDIEKxMsRD2EeYkuobt2/L3vIdMNcG/3mJNvcubBkoXNdzpB0NZjlS/mqpskBPWLLjsjMbiPWQP+y4UPfrvmtsbDRm4YcQtHmsoZbGPPOTuRX5qX1cC9ljHhJlwSejRO/oqx/K+FGSFlf6s7qTKx0jH5LdzzkrkiAGk3Kq3UTzzVQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from mail.candelatech.com (mail5.candelatech.com [208.74.158.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 6F7FB900089;
	Thu, 10 Dec 2026 00:05:59 +0000 (UTC)
Received: from ben-dt5.candelatech.com (firewall.candelatech.com [50.251.239.81])
	by mail.candelatech.com (Postfix) with ESMTP id 42BB760370;
	Wed,  9 Dec 2026 16:05:58 -0800 (PST)
From: greearb@candelatech.com
To: linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org,
	Ben Greear <greearb@candelatech.com>
Subject: [PATCH 1/2] wifi: ath12k:  Make debug macro easier to use.
Date: Wed,  9 Dec 2026 16:05:54 -0800
Message-ID: <20261210000555.3758892-1-greearb@candelatech.com>
X-Mailer: git-send-email 2.42.0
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
X-MDID: 1796861160-WzrW4obcvl5E
X-PPE-STACK: {"stack":"us5"}
X-MDID-O:
 us5;at1;1796861160;WzrW4obcvl5E;<greearb@candelatech.com>;1d261a5eb7ce79ff7748be14410c5123
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Ben Greear <greearb@candelatech.com>

Change the 'mask' variable to __mask so that one can pass a variable
called 'mask' into the debug macro.

Tested-on: Compex WLTE7000E2 with QCN9274 chipset, x86-64
Signed-off-by: Ben Greear <greearb@candelatech.com>
---
 drivers/net/wireless/ath/ath12k/debug.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/debug.h b/drivers/net/wireless/ath/ath12k/debug.h
index 658b8083c9c3..fe7287444cfa 100644
--- a/drivers/net/wireless/ath/ath12k/debug.h
+++ b/drivers/net/wireless/ath/ath12k/debug.h
@@ -65,9 +65,9 @@ static inline void ath12k_dbg_dump(struct ath12k_base *ab,
 
 #define ath12k_dbg(ab, dbg_mask, fmt, ...)			\
 do {								\
-	typeof(dbg_mask) mask = (dbg_mask);			\
-	if (ath12k_debug_mask & mask)				\
-		__ath12k_dbg(ab, mask, fmt, ##__VA_ARGS__);	\
+	typeof(dbg_mask) __mask = (dbg_mask);			\
+	if (ath12k_debug_mask & __mask)				\
+		__ath12k_dbg(ab, __mask, fmt, ##__VA_ARGS__);	\
 } while (0)
 
 #define ath12k_generic_dbg(dbg_mask, fmt, ...)			\
-- 
2.42.0

