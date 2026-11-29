Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967236;
	b=CWs/IK9cogtLkiCLOjheAXxttk40W692ls/hux4oiqJI3km7nIzmkQ2ASXoSYa9cGtC5
	 q/D+k/IjXfbuxie1uzg7CdlT657iA6vLStewF3YLjwQ2sqSTh99RkbihDLcPy17GSaj/X
	 r9d70exDyUCyxOUEBBfZ/JZ+7koUshRYqo7iWD53gBoaSbg0BrIP89sTL9MLZLZYU9pdu
	 uf9uHKD9vflizstEbscYEEVQ5rOAFKWKJykJ2RH+wDoHkWE/mQ08wSKp4Y9NUGGM5359A
	 5t3lzQq1sKXS7RleXzoodwYT9cSMD19ba1+lyM4EOab+20oNdG822QDV3NsIfVHr1zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xEPFGaSpwlGvVArYaBHGQWPPAH/5h5N/iMZHHIrnxzk=;
	b=CaIi0vbT7yjFQCEOGCNYa7PvfYg5XQaoF7CSyacGCrQJ+HjJRNkjumn4TQyy4joypzdR
	 ud59QDJjU+EOUrnXlEEdcrPDIF/C/6GJ+rTlE0tn5XLAQFREyKrdKMQpQ95znF8WWW2Uj
	 1V2vyCFXcqyqPw9kkHG3yTjL68nbWJeMoU4hFVm7NJloAF8f9mtDl7pqz2769n7GYO6p0
	 4Ky0/lPqbHmcU4OxXMSYbFWyMAf2PSxX7raIyF6fs8JVA6bmO3FZlUZmQOkE0vgx5we63
	 ovcbMWJwOG+EfCK35JkcGRjYTRCUNGQ3CKoXthBE8L/cngDws5A/eCFO5EYghCEsxSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe5bV9om;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E52606A329
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 15:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E52606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe5bV9om
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so66071185e9.0
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 07:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795967234; x=1796572034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEPFGaSpwlGvVArYaBHGQWPPAH/5h5N/iMZHHIrnxzk=;
        b=qe5bV9omMFnMmVAl7Yur/AidW9/Cm4IPLEWgwnRDAyLPtZXkOO191GbwfYb2Mmcast
         C61LSt2Y64L3DCYMRHAMWofzn+wbsBoZB9UctYfMbhD6A4lXPQPpZuTkupnLJrNlZVuE
         gK/5gBxVbgg0nAcb+2zPNSdDwYYZDHm3fKEKE/F398y7eNW6oIZpaZqHaLHaESUQfZaU
         oa7ox91vgbxGrHcIgkIptwnfhb1/tmLrquwGwDXBSvxTrp4OpqkOIoAe5x9b4E7HeAJL
         cbupgXTD50n1LhAa1KyJeNbnaiPQ9UkuQfIpiIwfern7nQTem89Ba5O/2DpC1brpLFWZ
         Yq/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967234; x=1796572034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xEPFGaSpwlGvVArYaBHGQWPPAH/5h5N/iMZHHIrnxzk=;
        b=eGXtNc671Oj3NB9vzIvlX7MXUmpDauBP+uAMy9ff02GKU0gxTHT1irOMe4hKlMezBD
         up16PKAHWlMHpTeC5t/5f+IOmIyuJW5+1VYJLXP8mSt+KIZdHu5sy90IY6KSd5oRR1p1
         OUXbhxh3daP4AGrWBL59WpsXwq8OJJpT6s6O5IZG3rIRZ4jUGOxfoZVhSQqqZrs5uZcY
         5gbqzWDrIjl84SkdVEmC4KGauw0SHhPgS1FkKZHykihiHnez0yfGvkL9pri0/vBlhl9K
         jNGGhollN66PzfmXwcCFnTlOErFsYppwMrdEyeFzigaY1oXVJzTdwB7Dau0TSb8VEPxF
         H2BA==
X-Gm-Message-State: APuU4Z97vCaQ2F6lDrupsyY1P8rcPpxQoudr/rL0ZDVyD24A2YXsfyJr
	Wj2cFjMppqhLT9pNtIY2tOyWJrs0FukAprusvL7LA+Zrjz7GFT9b0c79rY3e3euJ
X-Gm-Gg: AZFdTZeOp2gwqvCMEYSY1IbjI3S4L0Jkpg5vzT7J/fchRdbjpc/bmMK4Ymaw02Rrz9F
	CRIhV4wyWpPbkgt9rhk+R5Tu3kXCI9bOZb136Q+Z0ViZ7KCNq08Zy3aVc0D4ySXqCkpc0VTrWSa
	DG1BNinCZDUtp49EgtZBaO+u63pjxzq5cJBzCPTdZIFM0Z4rEPsS0KmBPisypj5AprXdSp5b1rw
	vrrAltv6+0j3QGnLp5eTz6qv6+/4/6g5vpVWzVcVETCfJ+8bvybke+PtisY1CnOO8DvlCZzmKl9
	b5dTcwfO+4hWtwWZ/ULwwha4+CAiwik3357qfLIS1lT5c7mNC0F8DeQqOe4azwhALgk4sCI6Wrd
	Swsxma1j7Dz/fZP151O5qCqQIuxd+jXUEHSkeItNmv8jKFW2KeWOHz4SjmB2OPziOqoAUBcgLos
	1GJaT3F97/XXcD2pzfDnbfaiqZg/aC27g1qM8x7TcLBoTuUwtg+IMFF2QtQMQyDXyyOUiImkt/1
	WGosltHErAhFcTQv4AKl0+v79xNLPPJAOTqSyycqFGC2UqMp1LdammAfdRN8GehPhXTyqTKnRoi
	+meIldGBCuHaUEjCuRhRSH0P+8S2zCXj6lKPAkfrwwh3ARsNYZlIsNq4zqtdiNbtaXFWs7Z2JkU
	/0bg95bZV4QImDAfbdzd5380g13+FyZAVjoNlQvugS1cR7Zo50IiyuA1yDuZ3cEXr4dXhzmhxsV
	a2ZRbKAjlbaep6M2T5VP2L0XhzHeBKv8u3vXOIbXAo09jtJHHYb8Sq
X-Received: by 2002:a05:600c:638f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bb8892692dmr565079595e9.22.1795967234350;
        Sun, 29 Nov 2026 07:47:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1161558905e9.0.2026.11.29.07.47.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:47:13 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH ath-next 3/3] wifi: ath6kl: use test_bit() for firmware capabilities
Date: Sun, 29 Nov 2026 16:47:10 +0100
Message-ID: <20261129154710.86640-4-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129154710.86640-1-pepe.schlehofer@gmail.com>
References: <20261129154710.86640-1-pepe.schlehofer@gmail.com>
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

fw_capabilities is an unsigned long bitmap filled with __set_bit().
ath6kl_init_get_fwcaps() reads it as bytes, which reports the wrong
capabilities on big-endian hosts. Use test_bit() to check each
capability.

With 64BIT_RATES, MAP_LP_ENDPOINT and NO_IP_CHECKSUM set, a big-endian
MIPS host printed "rssi-scan-thold,tx-err-notify" instead. With this
patch it prints all three (tested on a QCA9563 with backports
6.18.55).

Fixes: e72c27464cce ("ath6kl: print firmware capabilities")
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/ath/ath6kl/init.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/init.c b/drivers/net/wireless/ath/ath6kl/init.c
index 6481da4c1..b91d96cb2 100644
--- a/drivers/net/wireless/ath/ath6kl/init.c
+++ b/drivers/net/wireless/ath/ath6kl/init.c
@@ -1660,18 +1660,11 @@ static const char *ath6kl_init_get_fw_capa_name(unsigned int id)
 
 static void ath6kl_init_get_fwcaps(struct ath6kl *ar, char *buf, size_t buf_len)
 {
-	u8 *data = (u8 *) ar->fw_capabilities;
 	size_t trunc_len, len = 0;
-	int i, index, bit;
+	int i;
 	char *trunc = "...";
 
 	for (i = 0; i < ATH6KL_FW_CAPABILITY_MAX; i++) {
-		index = i / 8;
-		bit = i % 8;
-
-		if (index >= sizeof(ar->fw_capabilities) * 4)
-			break;
-
 		if (buf_len - len < 4) {
 			ath6kl_warn("firmware capability buffer too small!\n");
 
@@ -1682,7 +1675,7 @@ static void ath6kl_init_get_fwcaps(struct ath6kl *ar, char *buf, size_t buf_len)
 			return;
 		}
 
-		if (data[index] & (1 << bit)) {
+		if (test_bit(i, ar->fw_capabilities)) {
 			len += scnprintf(buf + len, buf_len - len, "%s,",
 					    ath6kl_init_get_fw_capa_name(i));
 		}
-- 
2.54.0 (Apple Git-157)

