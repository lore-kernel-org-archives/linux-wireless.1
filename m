Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570978;
	b=b4sovCbDeP2y59qi7ZpD/xUczo04VUXRrW+B/+3bEgZwueB/ntR+h+yRul1J9Pw0ShmK
	 /s0Gdl4jAloudj60RFpvSKbPKdjUcQZX/GlEP1oby2VVgIweIJyie69H3zvWLBDm631U/
	 ITblCShBYpwNA942GVn9ZBQ5CnAyo156VgMzkul1dWU1nlg+kuffoHe3oN8sdUE8XF5x0
	 Lg27JTwDOlcNVoC/bGJ1pJsTe6QEi4eN6EVI51j/R0AN5oBJb8L3yqCkDxOvs3cx3/RIZ
	 1G+7DKCySDikfCAQ59iH+o89N4SFF94luVIR0aKdLd099LnMQl//VtGYp5TjiJ5Mb8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E4zq4noXcKqKQUkdGhi2UoCDhoRL5th2wDYWr4rcuVc=;
	b=cJrfexCUFgcwMZRwUU0AwHp4pHIa+6+3sidInp9e7htMtjTBBRUSRw8lG93ZydD3E46A
	 LcaxIbVJHJumasTY9gwRqNJmTtYBuPBo5Moxnm8AEKSRH/n2wu13QbHE++hmk5UIaZVy/
	 l2TZG3rIuUfA677x6PztQCKI7M25Abtun6/mnhzhfJoRMwA+RUizBQZ7tUAGZ078yyyRf
	 xoNy5mI9j2w1sFxBm3Qk1xq7N2flu2Hm/4P79GOsYBEwjDbWaNdKfar36zEgz2ofn6pcD
	 7MUjq51FrrkSlCzvrSx5StoHpeyxL7DABW4uv+H1CE5o63SsuEZLg7JGk0WevnuWBeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us7qTS9F;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA65606A683
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDA65606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us7qTS9F
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso15564565e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570976; x=1799175776; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4zq4noXcKqKQUkdGhi2UoCDhoRL5th2wDYWr4rcuVc=;
        b=Us7qTS9FUY4SIZy9tFbTz0gpnCVukHYHuLgKZZ9owjbP161P1/TxT6WmQt3k1JuUmh
         DyqnvSoX1WecmCg9WnaFZa2XtGiDeQt/5/PmqK+43cSB1RfsLka5pi0HnaCQvrI7nKOq
         AhhscBwlEo6fKEqRJzIvS8WQVkGizuwCbZCtQoyZXJEUOykxjfJs4WDmvk5eNSAOvRcb
         y5IC4TJAp9NQ/v0yp+hP8Pj30r5/MuXY4S0zU8NiBWmK+htaQO1aAzshdTOPpZJHkvt0
         W+IYtBE4kF4VfzAgpE+IZr14Mle65qFmWdC2FaMZEPHz06zjMavMxAIvqmw0cb1HTA4q
         FpMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570976; x=1799175776;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4zq4noXcKqKQUkdGhi2UoCDhoRL5th2wDYWr4rcuVc=;
        b=hgs7I0z4iLdIvoLrh+l6HSBVJksWjGD/qLShQIt6hvLWWTbFcWxrh0xC2nwiztKKDc
         d2jiVXAJhWCZWf2x5117gqqsZBJ3T5b/O0bK38nJCFsGebHV9RJ4v7xuCdak9xr9aN2h
         nVO/6pT8CZb3mzl6YOD7GJ/M+ybZm6A7qTt277vFGlcvPyEqedxzg7Xm30uSokQWAhyN
         QfH81sTuTBk4wkDqoUh4yJvlD6z3qC1E982Iyt21qjQMMN4NNzxigZQOIxvqKsX1CsMj
         KQ8Lh7pqtohtwSVJMJ0crwLuRTQ6yEry7htdTp/Xly7T8GfoCRTjZkpwSsMX4zzDLOkL
         y2vA==
X-Forwarded-Encrypted: i=1; AL+hErHz28yzlmDLofhWGmvtVuEUbz3LmGcPn1Gx9A02fQzZs5irLtva8pBDqDI5ikxCssmWJJ2DdsbIhrkVly+uIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGag4mLWc4+SbJB7F2JCdJND9rp2DvHlxABejfkXDg+W4pr0VLk
	7s/uIOCD4eSyF2N1P1dlQ90lE639VLogMHftq0GOIx7dpXtJK7uhMLGe
X-Gm-Gg: AZFdTZdWqg9SQGBCp/njMmD8tRIvi0h8qF2comHFXX1k3lB7VogyQ+u+sI14mNl7V5K
	uYitSBrCBKnXRkBfQvbNkm6TkOlQ3Nd1t/2FQlUvYROuCHof2tO+dI5lfbg5SKxOY27ulUZHnFp
	35HV24TMUgP1KJEocr0IAP0N2wQQL50szXgCAsLGGQTtbr/O7vbR32BVILnLFyzrqJ9QOQQ9Gfs
	4Ez4RFz/owQjK6CIeAhu/6xl0m9cmD7n7JjhGXE0ITk11f13A7CCPfJeRIBwlCxZVIdd7hrfr3F
	VMHBpdNvTxEszjq5Le4KnopRFMMf2HIM2uimhTUjPUQzDAS+7aoVzi8w8hoi7/xXMsqmJudG0hS
	D4oL9MJd8N01tmDsWn+Vb0yJt0tf/SzWRDSPBfbA7H4xwRN6ABfv6VisJCYs3jOlTSQkS/iik6z
	5SLL22NPD6s5DAEXbePVqFGdUtqboDFcLudE3Z9eijPRMGhPy0HG4kbuplHLlVwEVs3/vzDntZm
	2rndQLN2sZwIL2jbFmeP4LxycSzQ0prCkmYPprwYLrkK5JRxoHJxcWiGTMHya2IlilIZ8e7E0m7
	luVqx8vJK3R92eKcoSP/rEpygOizXXUnMi4aq7sg5PlmyJ6D1vmd2e7ZjhVOGnsmkRyzDu2HlLP
	SOg==
X-Received: by 2002:a05:600c:1d07:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdcf8e3456mr383166325e9.26.1798570976186;
        Tue, 29 Dec 2026 11:02:56 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm685815325e9.11.2026.12.29.11.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:02:55 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	Alan Almeida <alan241093@gmail.com>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v7 05/10] wifi: rtl8xxxu: set macid in TX descriptor for 8188e
Date: Tue, 29 Dec 2026 20:02:45 +0100
Message-ID: <20261229190250.3651374-6-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229190250.3651374-1-mehmet.fide@gmail.com>
References: <20261229190250.3651374-1-mehmet.fide@gmail.com>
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

From: Georg Müller <georgmueller@gmx.net>

rtl8xxxu_fill_txdesc_v3() does not set the mac id in the TX descriptor,
so the hardware treats all frames as sent to mac id 0. The vendor driver
sets it in txdw1.

Set it, so that the TX report attributes the frames to the right
station and the per mac id rate control works in AP mode.

Signed-off-by: Georg Müller <georgmueller@gmx.net>
Co-developed-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v7: le32_encode_bits() with a mask of its own for the 8188e (Ping-Ke);
    the Tested-by tags of v6 are not carried, as the code changed
    
    v6: Co-developed-by instead of the note in the message (Ping-Ke)
    
    v5: no ra_info fallback for the security CAM index, ra_info comes from
    the station of the frame (Ping-Ke)

 drivers/net/wireless/realtek/rtl8xxxu/core.c     | 2 ++
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h | 1 +
 2 files changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 069cd2e6e5d6..69d1a35aa762 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -5575,6 +5575,8 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
 
 	seq_number = IEEE80211_SEQ_TO_SN(le16_to_cpu(hdr->seq_ctrl));
 
+	tx_desc->txdw1 |= le32_encode_bits(macid, TXDESC32_MACID_MASK_8188E);
+
 	if (ieee80211_is_data(hdr->frame_control)) {
 		if (sta_info) {
 			rate = sta_info->ra_info.decision_rate;
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index aebff0e936f8..f52e9fac3e59 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -491,6 +491,7 @@ struct rtl8xxxu_txdesc40 {
 #define TXDESC32_AGG_BREAK		BIT(6)
 #define TXDESC40_MACID_SHIFT		0
 #define TXDESC40_MACID_MASK		0x00f0
+#define TXDESC32_MACID_MASK_8188E	GENMASK(5, 0)
 #define TXDESC_QUEUE_SHIFT		8
 #define TXDESC_QUEUE_MASK		0x1f00
 #define TXDESC_QUEUE_BK			0x2
-- 
2.56.0

