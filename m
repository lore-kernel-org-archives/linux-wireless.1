Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920268;
	b=Od+fqhSJv3W+7bJXExHDW/lO5AmnkyEQo1QPfHaV/ntQ6wuZr9094I4Ljs3aFBF8kT0g
	 WwAUAU1+0uC1eBsq0oOAVwIUYottrLWVHArR08eAE2Rio8OI2DBfwk0gbsTrdAlXc98g+
	 G3B6km2/QL/1fOQaesl5jXSGH3QtMOHpSGO4dLhcZ7Mi4R0dlgeVCcLrUvfR6Xhmfgb7S
	 jWXgVOxGFsno0NQqJEMZHEFBo/2GWUYKKdNBnyf6ja0mnLStfTZ9bdHLrJBpa7sfw/DC9
	 SjJRKYZqHw5s3eOMaFWeP1DWci/Z8WSKICbi4znHJ2Mcvm/RVGUtnkWxQl9teDpLBow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=168IDNDW9GjVRgQbyJ9hWlFgn22i1ZU6OfYqNVDuJDI=;
	b=Z1wojJXjc+qIFO+WOoGf3NQJCypy7rzAFrpAOanzaJShqhFpVdELVvUE8fgZ0sj//ou8
	 dYoUsIODM+E1Hig7OAR4dh4wXP35U4rh+sp1PeG4IiO3NRjDHVohneMl+yA6KiRvxiFNY
	 TCHG+AAfYMb4m4xS0ehTZjiHRkqL0rCo1AroJ7ZzNK7Tae+j4VQYE6LMF4qE8MSgOF572
	 BeZFu1V9FeDJyQlVJsrF4iYVfQtVyb+XnOe48ovwNxR+GcFeRT7anVF8sE5UJtbZSXkzz
	 vr9MYlaT7mYSIeaE2vHPl4v30gugrs1cjH4gDGluHIHComHetaLh8q0hmjdo01vCE1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D+HGLb/o";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E969606A33A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 06:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E969606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+HGLb/o
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2761c69fbso879280c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 22:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920267; x=1798525067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=168IDNDW9GjVRgQbyJ9hWlFgn22i1ZU6OfYqNVDuJDI=;
        b=D+HGLb/oiFRwGYXReCH9Ra9SeTumkI21kqUtDVorOULpoaUBQoKIYU1aX733V/kSgz
         zYJw0XH7WDwfAGlm6OTNQcTW9NtFme0HhQkjk0ULQRDWPqFHvhdHpTIhEJ8Dz6bQ1KNX
         4YjmJkIFAm5R14tWf4zxobBiQ8UImIYHS8M0B+PuCrRVMSt3NFtB4wBgCBDLuBiXpn5K
         RLDvw8GJPwEoIuF92mwwX1PBPmjfEldasraVhblF9LY7pZJlq3aDx5DLQCWQA48ilRV5
         XROdafCiKwHCfeDW3OuwDfwoYLL2DQxQSv4R2LDG/f7JVBYq+P+ntn4Djn/8qNIUklC7
         6fgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920267; x=1798525067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=168IDNDW9GjVRgQbyJ9hWlFgn22i1ZU6OfYqNVDuJDI=;
        b=dB7FTQI3WVDrOYvsPnosrPK5x6AwA/bMGzVgYtqpoPP25WoaYvQ704vmcRjYEGCbfM
         mIxwiUzwT4oK28/17F8etCEj88sswrGjyt0EjIbzDE3bp3lk4tT2u5gTbyjbXQUUPOJl
         Gduj7SHycYooS2g5MLP4tkZh+NKu4yZdx+rjAtAeL4AP9AN7t5wG6J/kUYQ6Pr4royn1
         eEMTNlfW8rnGItIyH7rZ3WJ1duq48vKCINcuXDPFWbCm9iWCyHgHmEDufU/pKt163nIv
         y2VVZheZw63BiJ0ESOZR7C89cQoYwTcyyJ9NgjiEiaPzBqkVaPqyt+7S/ldeqHKPXjSg
         J9nQ==
X-Gm-Message-State: AB4q+uGZDlBteS6DoufdYlBLob/RXbTqOoGNcIK1OlEpjx60VpO4VYZe
	bjZSPt6o0zrrrkgdVQCMPX6c/Ika5ngqmD/3HGDdtL62JOQRv0tT6w/wC2lDdiia
X-Gm-Gg: AZFdTZd1xRQG8c1tDe/MsWJ33QsRPjOShmYmcaGLpSJX/5q7soVkt7qm7X2LauMHe9i
	nqOBHcigC8oHNbwFQgAwqHB++vlHn81JkK76gAXRjWjlurrisbsmilJ932i2tHeYSjc9bHJuZHt
	s9Q9+vPmO/aimiO0LxHbcbziD1V6Qux9BW7ybE0sYgLnFJQQoykDOkMlUR41Nc7gqtD4dvNzFhU
	4mmqIToYmVevSjdGzyJAlFPbv96wrhm9MgNMPjc+Q5Ii0ym+Y0bzeIOOCcYBGStTh2S8kpEWtrq
	nb6QQ/LX96XmxFA8PXKp+5hqb35BVio4Cki/3JPph7ucbNCN8QzFDYM8Ne0SP1mejs2ruzxCWHo
	+5EqP/G+y8y/Y3WBI2oGodwfpI+V+0QH8Qz9VU84L7BBJGxQwPIDFUoNeo6FVGH88CkqjWoEAxM
	mCYEN+XikxYf9lwD0i84vq+nUiLLr3NzYdlHNUmZrQzSLhyxW37S5ory27Y2XS1Uane/OzTERDX
	6o6Q4wZNC3wVugYKG42DzlVURu8eQ/+uI2Ep0x36wkOnGDDnH+dM3u793+e450Fnofg4S66lrey
	s+mPOfnMXC696gpfIVJfK5t3WiK0DNzE9q4XXPlIJzpE3Hjs94QkOZ1D3XgqCCI2h+myGp7CZdD
	rH0VaeA==
X-Received: by 2002:a05:701a:6958:20b0:1c3:b66d:e147 with SMTP id a92af1059eb24-1c9b7db1eb8mr1027977c88.23.1797920266690;
        Mon, 21 Dec 2026 22:17:46 -0800 (PST)
Received: from localhost.localdomain ([133.10.152.21])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm33416595c88.8.2026.12.21.22.17.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 22:17:46 -0800 (PST)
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
Subject: [PATCH wireless-next v2] wifi: nxpwifi: Mark region code mapping as nonstring
Date: Tue, 22 Dec 2026 15:17:33 +0900
Message-ID: <20261222061733.96580-1-mahaerukakiwa@gmail.com>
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

Annotate the field with __nonstring, as was done for the same structure
in mwifiex by commit c04d96913c88 ("wifi: mwifiex: Add __nonstring
annotations for unterminated strings"). No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

Link: https://github.com/KSPP/linux/issues/378
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
Reviewed-by: Nathan Chancellor <nathan@kernel.org>
---

Notes:
    Changes in v2:
    - Move the AI usage and build testing notes below the '---' line, as
      suggested by Nathan, and clarify their wording.
    - Mention the mwifiex commit that added the same annotation, as pointed
      out by Nathan.
    - Add Nathan's Reviewed-by.
    - No code changes.
    
    v1: https://lore.kernel.org/all/20261220093657.31143-1-mahaerukakiwa@gmail.com/
    
    AI disclosure: this patch was developed with AI coding tools (Claude
    Code, Codex); I reviewed it and take responsibility for it.
    
    Build-tested: the affected object was compiled with GCC 16.2 using
    allmodconfig for arm64, x86_64 and arm on next-20261218 with the
    warning enabled. No Clang kernel build was performed.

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
2.54.0 (Apple Git-157)

