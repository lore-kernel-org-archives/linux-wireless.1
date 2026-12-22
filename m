Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976329;
	b=eKx6/9uHmkx2tCOkbwGphqwx81dOawRJumD3AvY9E8s5krxGHMT08BD7znRA3B67T+sT
	 RX0sMcsx51W+UJWl4lonSN2U+53xxyu4mmN3BRNXH1KhBGi4CVgd9hLNaknh2G1U8x8a8
	 YcC8rWtj0k6/qdh4a15koNsYPvfYV9GwLJ5pJFSdqWfmnzLk7gjutcE5sf8ebFVg/rK+V
	 jkURVgezJ0TohrLPrZk9oTj3Endm5LyXwCKeQGB/h1PYtsj7qbHCqLLV2U4Pjlq4YCv/0
	 GdO1IO5qZEqu4vREU+8343tUr7xTpAllwss4IFuzP3ryr5NoZHY3ChX4+oDNqMfuggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ER8HV3hnaCwZopHmSh+V6bm3Mk77tBRIe8oFSvalgG8=;
	b=C7HkRkj+/KbbIir6EmRLY+uExx3HO7LfxLqJqr6/LA5G78yg9uInuI4+cnSXDoe6Hp4m
	 jFQzWMWktqjbL2r/S6XRW6sV6mwSldZI7iygf99bbqWO7adxJhEed1xUSAtjNAYLIuzFW
	 er5k2WEzbjed2ErlTaU6wHr982V5GvY1wRDX18tPkH1JKCvEbabgmagOTnANugz/06Fvt
	 7Fpw5KOIvC0KlRZW2wEGNeuEy7VbQa9RwVoqtHTucftTvcJ5zWULZn2jxxAO8YfSxjQAC
	 Y7nqCHkkrvQtF5YG8KDJaexVESe8RAZABH+gQfvgfDfz/N61uBKIFX5T3S47yjmSfHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNEos4eE;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1050B606A334
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1050B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNEos4eE
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86579a5c818so833654a34.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976328; x=1798581128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ER8HV3hnaCwZopHmSh+V6bm3Mk77tBRIe8oFSvalgG8=;
        b=qNEos4eEjaITcgN87/FZYtPPz47hG+BgnpBkNumuPtVg1+fPQ1nGaPsvesqthrTqLy
         CIa3bpS8UHkbKxJd4rVo+NCbaC3T3lGrrk5+l0/fNzxV9LSNuh0IaupfKu4sc+4qPWTX
         VlpHSC0HhjgKB1gFAyj4WvtwJUuvExos27/ujrZZkiEqMvleKeH1VGhSTd2rbKllv2kX
         zFWnKF4C0YdyeVAs6s/6y7Z4NK+j0XWZ/ESvDs0Xnz8xBxbxozjCPogi6TRud0TvG/9J
         uekd80o2xAA3tX4+VfMxUQCtXT2mMKRZ4uR4neOQp5C9Ob7DVh83xqBksQTmMpeJirEO
         sG7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976328; x=1798581128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ER8HV3hnaCwZopHmSh+V6bm3Mk77tBRIe8oFSvalgG8=;
        b=KhbCQVs83/jdCL4jvc95YcGQoFhgBKjjesjCOh967qWW3aBoBajr6fspYgP84ngH9r
         oFFi0k7mrcth7zXn98ag6bU6giGZLDZPzJMAJKfduSlOtAtoaFpJgiFL8H7V6R13Uzar
         kAmIKMe1Ll2xZUnyQoggHkGlYsM6t62XnIZT2tEVSVq4lkPzeveilbcTaBMziZp71so/
         ubyrzNk7I/gNjxFKtNX5lqTT8tMIzMo/UeufjI6fMZUHf94tMleQjo6aM7zlhbjRqffm
         65wpDKlw1sCPweFQ7ERVWXYuNPQhjJOgJf6pyUEIFr88s35SrokB9woxzJIljUCNMJJZ
         QAqA==
X-Forwarded-Encrypted: i=1; AL+hErH8EHoOt+Y25tLSjjwr5gnsecwDY+XJVFrNpC6Q5WBx/KxhGmtyZPjcGON9qNqLWFjqbuql7LFi9QBIZGh6ew==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbdyvt4Gter5kMUONcSvUO7uLjUWlG7JYAX9rAQ/37/7B+QP+O
	PBTQMC3EzeFkhhkeLXiwvDzVBMWRtMla6fudSFO0jbSjo46bwhPjfOPF
X-Gm-Gg: AZFdTZfNxnP2hsE9R7mp9YQNIqy7b/GGY+e30NKHEhxFobvHfEEtDVJLz5IEZkBameo
	6y8nwT6Y0R3RZmzN19Vm/0Mt+Ho6QFiOItl5I/kFlquj3ZP8SU8cCAaoRrw/w7UDDatQ11gQgkN
	nAzT8rynhuFpaeY8L9nTubi9ZjN4MA5ZTu3QAggn2SkOfZycr6UpZ7WzuJa2ytU+Khl+Kvr8jn6
	NH/KAo13hCga4C7I6UoExUUKvejd1UyFqvm5E3mnKQiaWNeDyXytXG0iRnXKGE1qWzr1af0tg/u
	7ZvI6r0pS0gW1L23wYDhdSwEFAfNXFYGjne5r6bUjLE9A/iOrMKGUxwRAo/Cg3p7q9MJsN35kob
	3Fi2wUd0wmsydT4qJ1VA0Bloce607eFawcSUdkDn9PzN0htErOVYnnKPDaYWh+7GrMb982PYilP
	AxlrwRvg0Bfcm70HsIn/tnw2ujWC/OIypku/6jARNzom+uu6JCC4OkVtwHh8XLyqQUBroQ4PZAx
	reTCbXQ56XcecWWAzjkP5afNOBrWYiqb0PpiwLBSlRTq1WzsilZ2IvYqOCQaYeEiTXgzBNPA5bF
	q1c+3UoGHkxucuvgjGifjipUIZzuutLWasPTREqVFC0mcZ4GrPVk3lEebAfakrb9vdIfZHkE3RN
	SFBKrONNWuKkfNunr47JkdrlqyqrMVzq1KLHTnpY=
X-Received: by 2002:a05:6820:2a3:b0:71b:c097:e22a with SMTP id 006d021491bc7-73ac997e6b1mr2109351eaf.87.1797976327934;
        Tue, 22 Dec 2026 13:52:07 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm12440403a34.12.2026.12.22.13.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:52:07 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>,
	Anilkumar Kolli <quic_akolli@quicinc.com>,
	Rajkumar Manoharan <rmanohar@codeaurora.org>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Miles Hu <milehu@codeaurora.org>
Cc: Sven Eckelmann <sven@narfation.org>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Ganesh Sesetti <gseset@codeaurora.org>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next] wifi: ath11k: update unsupported bandwidth flags in reg rules
Date: Tue, 22 Dec 2026 21:52:04 +0000
Message-ID: <20261222215204.2693841-1-bailuyao1997@gmail.com>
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

The firmware regulatory event reports the maximum bandwidth allowed in
each band for the current country, and ath11k_reg_build_regd() puts
min(rule max_bw, band max_bw) into the rule's max_bandwidth. But the 5
GHz and 6 GHz rules are marked NL80211_RRF_AUTO_BW, and for such rules
cfg80211 (reg_get_max_bandwidth()) recomputes the bandwidth from the
span of contiguous rules and only limits it by the bandwidth flags of
the rule. ath11k sets those flags only from the flags of the individual
firmware rule (ath11k_map_fw_reg_flags()), never from the per-band
maximum, so that limit is lost for the AUTO_BW rules. The ath12k commit
below describes the effect for the Central African Republic (CF), where
the band maximum is 40 MHz but an interface could still use wider
channels; ath11k builds its rules the same way.

Map the band maximum to the matching unsupported bandwidth flags and
add them to the 2.4 GHz, 5 GHz and 6 GHz rules.

This is the ath11k counterpart of commit 2109e98503bc ("wifi: ath12k:
update unsupported bandwidth flags in reg rules").

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module that registers a self-managed wiphy
and passes the driver a regulatory event with a band maximum of 40 MHz.
Without this patch cfg80211 allows 80 MHz on all 25 and 160 MHz on 20 of
the 5 GHz channels. With this patch it allows neither. The 6 GHz rules
were not exercised.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/ath/ath11k/reg.c | 31 ++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index 1030e119fd90..04e8f3e56c1f 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -316,6 +316,29 @@ ath11k_map_fw_dfs_region(enum ath11k_dfs_region dfs_region)
 	}
 }
 
+static u32 ath11k_get_bw_reg_flags(u16 max_bw)
+{
+	switch (max_bw) {
+	case 20:
+		return NL80211_RRF_NO_HT40 |
+			NL80211_RRF_NO_80MHZ |
+			NL80211_RRF_NO_160MHZ |
+			NL80211_RRF_NO_320MHZ;
+	case 40:
+		return NL80211_RRF_NO_80MHZ |
+			NL80211_RRF_NO_160MHZ |
+			NL80211_RRF_NO_320MHZ;
+	case 80:
+		return NL80211_RRF_NO_160MHZ |
+			NL80211_RRF_NO_320MHZ;
+	case 160:
+		return NL80211_RRF_NO_320MHZ;
+	case 320:
+	default:
+		return 0;
+	}
+}
+
 static u32 ath11k_map_fw_reg_flags(u16 reg_flags)
 {
 	u32 flags = 0;
@@ -709,7 +732,7 @@ ath11k_reg_build_regd(struct ath11k_base *ab,
 			reg_rule = reg_info->reg_rules_2ghz_ptr + i;
 			max_bw = min_t(u16, reg_rule->max_bw,
 				       reg_info->max_bw_2ghz);
-			flags = 0;
+			flags = ath11k_get_bw_reg_flags(reg_info->max_bw_2ghz);
 		} else if (reg_info->num_5ghz_reg_rules &&
 			   (j < reg_info->num_5ghz_reg_rules)) {
 			reg_rule = reg_info->reg_rules_5ghz_ptr + j++;
@@ -722,12 +745,14 @@ ath11k_reg_build_regd(struct ath11k_base *ab,
 			 * BW correction if required and applies flags as
 			 * per other BW rule flags we pass from here
 			 */
-			flags = NL80211_RRF_AUTO_BW;
+			flags = NL80211_RRF_AUTO_BW |
+				ath11k_get_bw_reg_flags(reg_info->max_bw_5ghz);
 		} else if (reg_info->is_ext_reg_event && reg_6ghz_number &&
 			   k < reg_6ghz_number) {
 			reg_rule = reg_rule_6ghz + k++;
 			max_bw = min_t(u16, reg_rule->max_bw, max_bw_6ghz);
-			flags = NL80211_RRF_AUTO_BW;
+			flags = NL80211_RRF_AUTO_BW |
+				ath11k_get_bw_reg_flags(max_bw_6ghz);
 			if (reg_rule->psd_flag)
 				flags |= NL80211_RRF_PSD;
 		} else {

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

