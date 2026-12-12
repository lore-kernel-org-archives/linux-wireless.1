Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039822;
	b=cG6JhNNxTumC8m5g0mDEuNMQjbYH9b+PbAqtOz5fG4iEbeNn4F+ZsjbZCXkwAQk7fE/a
	 7PiyOHY7/p+34Zo2KN0B27Txu6GLoL6z+buqyxQ3LqJYuMhoB/p9iKbDu/fffdFzSinxD
	 Y2JsuzTYRL7Sp6Ayh93IaqtHX6M4FHYLQgoc2YP9Uzb9gpCxYhF0h535Xg7t7hHdeh4m1
	 k8kuJPrG1QqYs/33AosZNepYPCPayk3pxwqglo8HIR+sQG1E1BgcC+ExhEGLH980Bfd2r
	 nR9WZLy3d3FdwSwPqPMWjogRlrAw7xRuDrb52qZpRoo2m/lKK6lGMcbbafVP57RB03A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tgdWqMPdlqhpEDmI2R4kxGqX4JDjvApAI8wuTPTKpds=;
	b=JrUUn9WZSnpCKrMX07bmR2ycasJT19xBwrAQD2eImy/+F7MBMmvlb5tmsn2QTL0EpUqW
	 9aYO/cFsc7NnBe3IBjNpAaG/LKpZ3WAIDQLqJ+GIiWNJ9QfxfdD/HXbb7Sr9hzpAwHmEX
	 MgNljMA5Mv4mq0WcOI9sNKxnyEAsNC6V9zOS9b9PawE290Sx8iOZwwAzYaukJlFyHCMBQ
	 OYwp1ctqiVw5GvDQvzrLs7BRsJ4HiAVpRMx4RxRdMXykUPpFORTq9X7fzg/ivo1OmfGyf
	 LFgycmSFReCTR3wnvGoukrJdzSKizJUlYCpfZRBJP+kun4m7jo9IZF8JACPMfvDZG5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqKOlDt3;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A96F606A327
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 01:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A96F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqKOlDt3
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so2706865eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 17:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797039821; x=1797644621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tgdWqMPdlqhpEDmI2R4kxGqX4JDjvApAI8wuTPTKpds=;
        b=nqKOlDt3GiLBHib27JbB03/fbhoXeMr0dg/2P7xfNsXD0y5zHzHlPFwlZ+ac2gcv1D
         5rbbiC+MqwwfOvQ0v2OblRMjPa5mSUpH6kqkqzT6bO/rZta7JCRnFTXYbb+awUhxLJfM
         /kJt4xLRxX0rZXxaMjeHPE0H4SqWticT1ux8OBh5wSXp6nhEm/zvG5O0uzkGSOQNngUw
         E036lD1pLvtVsqL+5CbtaWDRsErqzX07U3aNGQDIYIgoafXg3mMHA+0Y0J0Sv6cQMQJF
         NjkMRRcFhcmOKRAX6OvHKzo65Jwu5xeE7TIRwxDQVHvPIGnWYsPmxW7s9JOKtZke4H8F
         MOTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797039821; x=1797644621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgdWqMPdlqhpEDmI2R4kxGqX4JDjvApAI8wuTPTKpds=;
        b=Z/ypCC+B8f0oQmSN4fLovMd0WGaawcoACbBTknGbZi8wEii7qex9XnmO+um+CEuMLx
         YLHmg9AyC1xGiLWhiLTleheobPaJiUAxdeqSlC4xk5OV0O/zYoMHd3Ao1hYAuxo89BWS
         60u6wYYOdJV2rzVa2xaCpQ6pPGh2MJh2zjqvI1pmzkhvESnIHdtbnYM5wsQUxxpLfgzm
         pTd19QzILw7r75tDSC1ya5XBU4Q820prjWoME7ZtNMjkknXlmKV72F8yx5KFcla+T0Qs
         L9SjUFY3JE1aMWjiyPvHbsSpxxm8zzTJquarlBGSAbHrCF9YFoH+LWWnyRqNrldc20hp
         eVlg==
X-Forwarded-Encrypted: i=1; AL+hErGRNHNr+4rjWsol+4b8vQlkrXKIcxChcrbAtSuCV2vzhek0BhgFNpzKXCw2AcscFULf42vIue4YcR4QnvkgpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFl4BM+sL4PbcKO5sSIhpfmuce7YXt3StISz0ATIsPDWb1NPAr
	dZc2kWpGLPqZNcVlm0nROKN/yHssPT+uQCLsfaFiSHEYVlY4OYRRdE8w1eJt/A==
X-Gm-Gg: AZFdTZe8M5eGCEMg4btlcS9+MawJImrdV/ZBn2HIz1faPECtiqRZ1byfCO14whIRq7s
	IwflBFlsLXxMxUHu43KCqTlBRx+2ZwkzxxssfmOfMBFf2hFjB+qyQoXJFZGTqR93DIO7o6IOKYR
	4ozJxfLpQuLd2MolXYZTv+UkQ3sPiHpbIPf08A4BzZJ/gZ9RaXb7rHSg8JWYdLs24RcS1zA8IH7
	rPMkOIUwvzYsa+6FV3aM7cUw+JlQydWlTCBC0dGcLc0rnT1rwfgLn9rV6G+EA29gvd2NoEh/GFp
	QvjW2qhj/pSoIonzwfM5ALxKxVAicQuDUZWc77ZXAwlKAGtjpc5hKjNXTn4OFQz6tYiwgS4z+6T
	FSwkqnupzrkU+UEF7G6WXQh3vIILtGYxDEoz/QF6pfJgSdOUGOc+m88BUOHzzxQvEmGJRwxrIps
	rHF6Qf87+FX4JgSZpHVsWsVbxv/rPbCr0fNVFp7E5BuClOicI9RH8xxGenRXPop/65en8MnShGl
	zfYcN5Cq+y9IXI9t9+VG1EnNYV4Q7YDU33ZZ38n9JnksSVWqh0Ch+upOES9A4WmVA4le20Dkd6Y
	3eIYFNBVSx+APOckKuslfPlf9wJiuDWrCRPfjWtWmMhlrVh7dYW/ES7SInsus6c+rELevkUM15M
	baZyhDddcx+dcfdtgcFDAUJDeX8VdRbP1dpc6d4z/bGJTfE7k/04I4ICJ3QfRkxUbFONz5pPD8o
	VWnZ9TWJkDE780/Zt0SrJiIn3Te2KLht1NWxldy0tiEaECJcoI5c3l2TxnyVo=
X-Received: by 2002:a05:7300:231c:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-389f63aaa1amr538966eec.27.1797039821181;
        Fri, 11 Dec 2026 17:43:41 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm1441812eec.7.2026.12.11.17.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:43:40 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-wireless@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH ath-next v3] wifi: ath9k: mark static lookup tables as const
Date: Fri, 11 Dec 2026 17:43:31 -0800
Message-ID: <20261212014331.730781-1-rosenp@gmail.com>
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

PN9Data in ath9k_build_tx99_skb() and bits_per_symbol in xmit.c are
fixed lookup tables. PN9Data is only used as the source of a memcpy(),
and bits_per_symbol is only read by ath_compute_num_delims(),
ath_pkt_duration() and ath_max_framelen().

Mark both const to document that and have the compiler enforce it: a
future write through either name now fails to build instead of silently
changing the tx99 payload or the frame duration calculation.

No change to the generated code: GCC and clang already notice that
neither table is written and place them in .rodata (or fold PN9Data into
immediate stores).

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
v3: reword commit message: describe the tables' only users, drop the
    .rodata/optimisation claim (codegen is unchanged with GCC and clang),
    fix PN9Data continuation-line indentation.
v2: mention bits_per_symbol.
 drivers/net/wireless/ath/ath9k/tx99.c | 16 ++++++++--------
 drivers/net/wireless/ath/ath9k/xmit.c |  2 +-
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/tx99.c b/drivers/net/wireless/ath/ath9k/tx99.c
index f2144fd39093..4451e03111dc 100644
--- a/drivers/net/wireless/ath/ath9k/tx99.c
+++ b/drivers/net/wireless/ath/ath9k/tx99.c
@@ -39,14 +39,14 @@ static void ath9k_tx99_stop(struct ath_softc *sc)
 
 static struct sk_buff *ath9k_build_tx99_skb(struct ath_softc *sc)
 {
-	static u8 PN9Data[] = {0xff, 0x87, 0xb8, 0x59, 0xb7, 0xa1, 0xcc, 0x24,
-			       0x57, 0x5e, 0x4b, 0x9c, 0x0e, 0xe9, 0xea, 0x50,
-			       0x2a, 0xbe, 0xb4, 0x1b, 0xb6, 0xb0, 0x5d, 0xf1,
-			       0xe6, 0x9a, 0xe3, 0x45, 0xfd, 0x2c, 0x53, 0x18,
-			       0x0c, 0xca, 0xc9, 0xfb, 0x49, 0x37, 0xe5, 0xa8,
-			       0x51, 0x3b, 0x2f, 0x61, 0xaa, 0x72, 0x18, 0x84,
-			       0x02, 0x23, 0x23, 0xab, 0x63, 0x89, 0x51, 0xb3,
-			       0xe7, 0x8b, 0x72, 0x90, 0x4c, 0xe8, 0xfb, 0xc0};
+	static const u8 PN9Data[] = {0xff, 0x87, 0xb8, 0x59, 0xb7, 0xa1, 0xcc, 0x24,
+				     0x57, 0x5e, 0x4b, 0x9c, 0x0e, 0xe9, 0xea, 0x50,
+				     0x2a, 0xbe, 0xb4, 0x1b, 0xb6, 0xb0, 0x5d, 0xf1,
+				     0xe6, 0x9a, 0xe3, 0x45, 0xfd, 0x2c, 0x53, 0x18,
+				     0x0c, 0xca, 0xc9, 0xfb, 0x49, 0x37, 0xe5, 0xa8,
+				     0x51, 0x3b, 0x2f, 0x61, 0xaa, 0x72, 0x18, 0x84,
+				     0x02, 0x23, 0x23, 0xab, 0x63, 0x89, 0x51, 0xb3,
+				     0xe7, 0x8b, 0x72, 0x90, 0x4c, 0xe8, 0xfb, 0xc0};
 	u32 len = 1200;
 	struct ieee80211_tx_rate *rate;
 	struct ieee80211_hw *hw = sc->hw;
diff --git a/drivers/net/wireless/ath/ath9k/xmit.c b/drivers/net/wireless/ath/ath9k/xmit.c
index 3413bb4906d4..b644749f01c3 100644
--- a/drivers/net/wireless/ath/ath9k/xmit.c
+++ b/drivers/net/wireless/ath/ath9k/xmit.c
@@ -41,7 +41,7 @@
 #define ATH9K_PWRTBL_11NG_HT_SHIFT      12
 
 
-static u16 bits_per_symbol[][2] = {
+static const u16 bits_per_symbol[][2] = {
 	/* 20MHz 40MHz */
 	{    26,   54 },     /*  0: BPSK */
 	{    52,  108 },     /*  1: QPSK 1/2 */
-- 
2.56.1

