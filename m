Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759426;
	b=pU5+xnP5dBTiUt+3voFV1ZQK1/MW4M4JMycYsdUBg/0Ngu7gwqoqs0oRLtlu6lvI4bLd
	 03TY9s7wrApgINWLCcOTuRgc2JrT1IGzsTyry3/MidmLetWm1G0bXTFzYXzP9Sf5Fngbv
	 Atignx+TsWyHNx0AStIawVcT2+EWjSoQ+poD2dHwD8yTjegDzQVlfvioW9hDqHxp0JoSj
	 qvzT0hhoxFLrjItTR4mZMaWjEu3au7x+QTeJZSr8pmqCtprYwpmpHBz0yJHIglzCgIrMC
	 kyYYcQC13zAZ0wxaVV0aSm9IySfo75NeoqU/q9v5LrZYH4aYcRgvFoO8h99Xn7NuT7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NvEzbyqt/yMiRFNGDP+TcoQSmMfYfGkRYEGGEV3AVSc=;
	b=Qx3WLJFIrB5PYF+wR/o/KhGGBsgUFeqsAQcQmhZc3Q5GHUCg1cAor4btQ3wnCpO67Gez
	 VcPKq/SBYXj+Z9CHAs7FOJ4zefr+fPhqOPzw0D6iyBJqrwdiPT9kQ5pUYMCWp+1bcwjLs
	 RrIS0aJgAtUerQ4acAIRSKxreDMai4NU8um/3iEubYQgGWFMU0CoYw+PdxVTo5+cmXPhg
	 RCIxydy4eSIOGgUZ+PAgfoyK+Wn+UJH3gSnCOt/NtPo/hVxzY7ss6b5+EyjnQZtIbvlBM
	 k7LcK2+d2xQd610LSuNKF+uneDnAQtGwYB3smlBWB/xXg5hLOKp0TFiUwy5zLyJ6NjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3RLk552;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611A9606A335
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 09:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611A9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3RLk552
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f52b18e6d0so15675165ad.0
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 01:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759426; x=1798364226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvEzbyqt/yMiRFNGDP+TcoQSmMfYfGkRYEGGEV3AVSc=;
        b=S3RLk552qtA8ntbI6u4Ba6m42b7xYJyasSupxYe48bjlajNQJ728bWCmJCSwsUrhly
         szFtpMc9gfuGL17d0hXcPp3cU3k1FOlvey9RxYNIqpQJiNvzP0fojkq/lAF6iB/7ERmN
         9jlQ0bb1r8Uxy9izjtalthU1t82tC8wLb7Mlzr3OJTViLDagVjSdJ+dw3+vWv05yAphP
         S3jWnyJywe8omz2Xl9M7US+ipsEw+UrndmTjMB670T1fbxWSIwjtWQwM6YJNOec8lYO4
         a8voK2R+KhPSCOBMpo6SPBuPuPglMYNJtvCbjnNEOABCE1KBFnNOHq/Uy9WmWnPv4tVW
         V5JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759426; x=1798364226;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvEzbyqt/yMiRFNGDP+TcoQSmMfYfGkRYEGGEV3AVSc=;
        b=aLrLPD4xBfr8I7kzZqEcT9YuzqNPBSLMUI3GH0ail3c4e6CEISLIoyz+TeVHOsfBlT
         0vw7EZJoLGQu7xMp4tiP33mfvsoyJAwEvc5Yx/ECc0oeRY0ACJMh+lsitK1vArWH/Stx
         6uN7J7E+2iLHefjmLaWiJPXyl1HG0UWNR50lslg+Jfcfgt4qL6TJ+CyHjeKNnHvmYfC8
         jJo4g5ghXBzNHe4N1U+B8cgRJZQr4u9SQtQvM+e1SV5g256zlSYDjv0sTZOHiqMHeQDO
         ypDBYXTr1SkEKfWjgU4RE6cRZLnqfEuOkcOf1L7IDC4U/hm1MpDpRm9LsFXTTX+PYzXj
         I/Xg==
X-Gm-Message-State: AB4q+uE5cOH8JdKy2u22CWvp5QtG+Y8mnDPaXlHkluw+hIxrQ+edrz9v
	utLomUF+s5sCZG09wvfuEoWmtPlkoGOjwBqROUE8ZFT049G5E+WpZNNQD+MuZu74pNE=
X-Gm-Gg: AZFdTZdX20FzWELsLEci9izgojbMMWqaR0Bc3HSeYLXJWvQj3hWAn/PSzNQDMVKTUKs
	lOvPGO33B2D7cFoPOoyR7o4QKIDc6tyKxu9RbTqfyo4g/Zj/bj191Q7Td//+t4ud1gR9F2+9/BV
	/+sGydVCJLNiBFqzOG9T+o/LDqbeQS+fusaE+wayj7kmu3yV5d6cWht4uwQJRiTpBLoI1ams7h2
	U+yMX2lxUlwcIiuLxM3//jRmg/e+Za4wZvynHWJGsyC0i5hpIObgV+67uQeFHEUXYB0YbDKcrA6
	ai7/zAyWc33UHmZuiGZ8s928HDZMDhTXpXCdQHMr6+dpE3oqGkbe/KuJqYORi0xqKgw56hl1Bl6
	Ku/nLiYQJqusHyc2EwP42wMbb9yVmn/DKhKId97oAD49RtLDB20L11fMlQF6aKCZmLFr+c0BU5U
	502raTUDsv9apndFq7WKaj2ddfXlE39Ql/QZEmt/Ob89PvCOy27f4/iQmXX+/CyAQnNuXupK2Dy
	N0KahiVcUCxbdbpUFtHdhX/oWfXyTt0+WpmFe2mo+yt+6jvtDG2LPLdgPt4bz+n5Ra3SpdBArj8
	0zxQV5L19SWYDW79/hKQdKmdeYnmmtm4xg/AD5ZfYoLCI90oiD/1zxOQHn89M4XBAEAv3oJKsqj
	xBNIB07vYqtYGVw9D+zgsINKvDDii6mg1IoXfAA7D
X-Received: by 2002:a17:90b:3810:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b9b35f1864mr2968635a91.5.1797759425565;
        Sun, 20 Dec 2026 01:37:05 -0800 (PST)
Received: from localhost.localdomain ([2405:1202:e10d:a400:c9d5:6084:9df9:1183])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b22abesm7757662a91.8.2026.12.20.01.37.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 01:37:05 -0800 (PST)
From: Haruki Maekawa <mahaerukakiwa@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jeff Chen <jeff.chen_1@nxp.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	Johannes Berg <johannes@sipsolutions.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev
Subject: [PATCH wireless-next] wifi: nxpwifi: Mark region code mapping as nonstring
Date: Sun, 20 Dec 2026 18:36:57 +0900
Message-ID: <20261220093657.31143-1-mahaerukakiwa@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The region field of struct region_code_mapping holds a three-byte
country string (IEEE80211_COUNTRY_STRING_LEN) such as "US ", which is
not NUL-terminated and is only passed to regulatory_hint(), which reads
the first two characters as an alpha2 code. With
-Wunterminated-string-initialization enabled (GCC 15+, Clang 21+), GCC
reports for every entry of region_code_mapping_t[]:

  drivers/net/wireless/nxp/nxpwifi/cfp.c:138:17: warning: initializer-string for array of 'unsigned char' truncates NUL terminator but destination lacks 'nonstring' attribute (4 chars into 3 available) [-Wunterminated-string-initialization]

Annotate the field with __nonstring, as is already done for the same
structure in mwifiex. No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

The change and this changelog were drafted with an AI coding assistant
(Claude Opus 5.5) and reviewed by the submitter. Compiled the affected
object with GCC 16.2 using allmodconfig for arm64, x86_64 and arm; no
Clang kernel build was performed.

Link: https://github.com/KSPP/linux/issues/378
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
---
 drivers/net/wireless/nxp/nxpwifi/cfp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfp.c b/drivers/net/wireless/nxp/nxpwifi/cfp.c
index 9d18bde01..cdacdc0c7 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfp.c
+++ b/drivers/net/wireless/nxp/nxpwifi/cfp.c
@@ -131,7 +131,7 @@ static const u16 ac_mcs_rate_nss2[8][10] = {
 
 struct region_code_mapping {
 	u8 code;
-	u8 region[IEEE80211_COUNTRY_STRING_LEN];
+	u8 region[IEEE80211_COUNTRY_STRING_LEN] __nonstring;
 };
 
 static struct region_code_mapping region_code_mapping_t[] = {
-- 
2.55.0

