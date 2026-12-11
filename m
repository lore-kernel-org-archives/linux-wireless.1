Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953812;
	b=Fa36I3lNf5uyo3wOFSCrUVdA7/+zfVZEqgHIp9Fi8DTidJuAnbw8v/88yvtYtO7IHLUd
	 A3fmQHMy5od2l/ptjK/Cbfbz1tTfUKA0Q6CUOm9mwWUYKnkHcl/7p4h30JTLu7q6aKxaU
	 +AcVbXUWUq81D4CrVq4aiKFukIfKXfLNt5AAfcREHPqvkBf1E0m+L/5O0I0c3BF5uEJLM
	 z7wpZ9NpFjAoO4YfGfhn2zUCNoMRreiis9tkwZuIHvw0NVWDTK06O6VRQgjIiNioOdvXn
	 4JSDpsfLr1Pm5a7crW5swofEEtu6BKccUYHwL/bVOOzOV/Oxb2SiI8J5GM+tsj+jJPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rGdtAUYNrlqAQcuPirVSJ0tEgkvFui7+57Y+1Lsv0Hw=;
	b=oSm6VpJkuzsBJnGmFZF1XErJxxph5FOY1jK0tPC6qtHcvpW04FTusOiurmsbac+y87aA
	 aanEwItuvYs4HvkrYn+6k46dXyas4JHSlkY2vsVkrhNluRurmYVP1Ad2GBZopzmVsxTlH
	 YTn2fLFxY0gmxygEg3sR0seou5CP2VoWUnlALjs5owaBmaprcej7PG557Ysws7qu9MrCr
	 yOE2dgnyYq3JabQQD0i3ns6HjeC6xz3Zu+k/y6AQ2l0X/lIAE9IcDtMEdGIyfwG8EOmu2
	 FV7eQfTyvPqHhOqBfDP5iwXy+bt5cPK2aMSFvZFcsNJ/Wd/jnGdNZxFxmbMR2kxgQZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8dJwdJb;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C66B606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C66B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8dJwdJb
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so293017eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953811; x=1797558611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rGdtAUYNrlqAQcuPirVSJ0tEgkvFui7+57Y+1Lsv0Hw=;
        b=g8dJwdJbEDFKzsYs049qrLe9C1FYFGXp34y6W22C9s68l6qYSGjNxQXIMSE1rLIUr4
         zssa96Er/MFjmjKYivPQMiItiTzvzwq04JA+czagzQf0EQ9QFBhhGv3Az0ib+LlLU2lL
         PoT9TUk8E14945lIiaIZVUuAB//02iVUrLbwZFVqtedW1JJQ8t4208Y7U4OR8HPExDLn
         ANNQ/ZYud80/gIzrv7NkWBPTjz1whVHynLuxpxT27Ktrm/FuxvD6EJNCtY1dCkgqamAv
         3RpwqLeZC+erLCzgAn4NySihRNGC6jGqtsVUG3hMZGY69CU2R1nJWfJtgmp0SopAHw02
         gDIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953811; x=1797558611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGdtAUYNrlqAQcuPirVSJ0tEgkvFui7+57Y+1Lsv0Hw=;
        b=cPhdHiy+0RfiZ6eoj3CsL6j91GqWTJKdKjawxzDvn+zJhk6jXk01CjWHB3bfEy/QpG
         il6tz1s/rToZfqu6N/km11Zfp9+nOR+XokIOpS7mxst5BFILueg014JleBh1x7legGgu
         YRSy0uUIduZ6Xt5JyjvAy5fuxLLJGkOQ7W12M8MRUFzxyiLNWXyV4oT7a2exjcLqcNE+
         dpd9HeqXvrQoYRHNypLCqAlxZvoSG6hRfpnABK2zBi9f0eukkj1Lo0Ea3uuYpiZf186Z
         pekyA/8HhqYw8zfm2qouyNtDNP4Vmt88tPaLRmeiRTBm26ydQV2uxtWvZ4SlqXMeM5Zg
         OH8w==
X-Forwarded-Encrypted: i=1; AL+hErEJP2+GlPDxzbd1UlwaLzUco0vR9AYfytoELOinitxHl/oUo1ubhjKMONn0OS8PBmjOsf/tFkAbFiI8+pwrmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlNHVcRyYYtFkU/8qOHyX7fTWIfgA/ZQ3uJROxsgyrdOehUteE
	3dWa3/WSzbXiv5q8Fp5/m3xtxpD5mvj81w9KOyD1DnEyz39NTOiM6bCkVXMTyw==
X-Gm-Gg: AZFdTZcWh1nJ84UB+IJnIlYX4y+zmxtHDnjXu9xpmXZA3z7Ft3fwi+4h2Efbrk1DQB6
	bQHBYGIKnpKPrl8L0ye+B4oL0p1JqkJvvrF5jeG8SbmqkWtPFcf2uXs8Quk7CFCqXS7bmCIcmA6
	gtkexGJmtzawjiQqnDRzxi3EGDOjKHY5Idp1ChFWoTbZrhgvQRoyuKGyHHNxbWhB/LcHDQCojwo
	AXYEWRaijh2ZTq7sRx6MKW8CWwOkBi8+fBWy29McaHNAwEreKnSvgkpQfwa7LCe2nCu2v5Ja4HL
	USIPXjgUo9Sapj4kHQgbdGRmvmuQq4k9+395uswt16EOvpUU0lRJkkweoZGzrZVoI7xSKjVdVpd
	Fv2FlO77923qX73ZrqotuD1bBrkxHbGtYm4pc+GpE9CJQoI1zaOHi9WS5c11mvlPQTAEMFJNnKW
	XMPvvA7aYTr8r8gAaUI1M9wSaFWMTJ3FSDYIMnxSpx7icM8K/6wRcSW+nAugXT+mh2z7zzj3Tw6
	Vs6artg0ectXF5fVjefNkALKiKGY5ssF5cseWiDrzvJgEhYfHw4QnmZITajkDd5PxmcRK3Pb5+C
	J4wrgDm7eB+qp4eIsxpKKZuDCimEztbZgEoF
X-Received: by 2002:a05:7300:5346:b0:389:cc12:c59b with SMTP id 5a478bee46e88-389e3652b89mr1153088eec.24.1796953810570;
        Thu, 10 Dec 2026 17:50:10 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b8d7bsm393213eec.23.2026.12.10.17.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:10 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: mt7915: validate bandwidth before shift loop in fixed_rate
Date: Thu, 10 Dec 2026 17:50:05 -0800
Message-ID: <20261211015005.2959184-1-yyh94306@gmail.com>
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

mt7915_sta_fixed_rate_set() parses phy.bw with %hhu and loops
`for (i = 0; i <= phy.bw; i++)` with a u8 loop counter `i`. Passing 255
wraps `i` infinitely, and any value above CMD_CBW_160MHZ (3) shifts `gi`
and `he_ltf` past their valid bit widths.

Read the complete bandwidth token into a full-line buffer (%99s, so an
overlong token cannot be split into the next conversion), validate it
with kstrtouint() against CMD_CBW_160MHZ, and return -EINVAL on invalid
values while preserving the existing incomplete-input RATE_PARAM_AUTO
behavior.

Fixes: 9a93364d6595 ("mt76: mt7915: rework debugfs fixed-rate knob")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
index 14a800b..90a83bd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
@@ -1376,9 +1376,9 @@ static ssize_t mt7915_sta_fixed_rate_set(struct file *file,
 	struct mt7915_dev *dev = msta->vif->phy->dev;
 	struct ieee80211_vif *vif;
 	struct sta_phy phy = {};
-	char buf[100];
+	char buf[100], bw_str[sizeof(buf)];
 	int ret;
-	u32 field;
+	u32 field, bw;
 	u8 i, gi, he_ltf;
 
 	if (count >= sizeof(buf))
@@ -1401,8 +1401,8 @@ static ssize_t mt7915_sta_fixed_rate_set(struct file *file,
 	 * stbc - off: 0, on: 1
 	 * he_ltf - 1xltf: 0, 2xltf: 1, 4xltf: 2
 	 */
-	if (sscanf(buf, "%hhu %hhu %hhu %hhu %hhu %hhu %hhu %hhu",
-		   &phy.type, &phy.bw, &phy.nss, &phy.mcs, &gi,
+	if (sscanf(buf, "%hhu %99s %hhu %hhu %hhu %hhu %hhu %hhu",
+		   &phy.type, bw_str, &phy.nss, &phy.mcs, &gi,
 		   &phy.ldpc, &phy.stbc, &he_ltf) != 8) {
 		dev_warn(dev->mt76.dev,
 			 "format: Mode BW NSS MCS (HE)GI LDPC STBC HE_LTF\n");
@@ -1410,6 +1410,10 @@ static ssize_t mt7915_sta_fixed_rate_set(struct file *file,
 		goto out;
 	}
 
+	if (kstrtouint(bw_str, 10, &bw) || bw > CMD_CBW_160MHZ)
+		return -EINVAL;
+
+	phy.bw = bw;
 	phy.ldpc = (phy.bw || phy.ldpc) * GENMASK(2, 0);
 	for (i = 0; i <= phy.bw; i++) {
 		phy.sgi |= gi << (i << sta->deflink.he_cap.has_he);
-- 
2.43.0

