Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512275;
	b=UW56VZrQSnV3CuMI+0AdRqfcQfEoeQVv0Ey3C9LSV4WQXIpanw6C5jWGUZ3NI+G2HUzq
	 b45k/aDjwrxuPOGcs7dqy9Gq+s+Y91E63QfQY5Kt8ANEN78rCjWIT1N0NvNuL3HrHbyFF
	 9XTEfU77K39Mf5JpTsfrYScFw1hwfMn8C83TYGz+ANWiksyM9aZfQ2GZKijAFb396taXR
	 xBmog00kJomLIQiPGW3yKa0PlCI7aVpVnhZjLBYgXXXOEvVwDC95FxyoFMEC0ilp2HeAd
	 YIGx2kSwRJpEIkEIxQFIhGP8N2v8XWKIxgacNyt2dQLsu3iLNnWTNPHbZ+JeiRv4JRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4S43SXFRPe0BAK7+pHMLuCVMcGoDb8gt43u9EP2U4rQ=;
	b=Bc+1QRtCiQfj3ooLc0SiaCzz/kEu56dPGj3D4tDiP2FjHkAWuz/t0jiDVY6x+uXL1ugU
	 m1RI2QVYnPwT+BjyLkDIXZLJTga5/ZccqcpVV6x4zjMMezMhAeiZwsXNw+UZr1MNGZSql
	 c1r1dE+bJcPH97JMWuwEp96//z5oPjWj325Zr6jVAfOgJUng0xKnNtnsBemkOMVB1UvJV
	 k3Jm70tISFqaMQHoTX3D+dTCE6nA6BNYiFLXPBFOt0dYKYnmPTOzQisXHEUKDhuzjITg9
	 nPFwNyxN7cSkfVVjm5jk2JiBtYo+3bm3GnF3O1pbL8RzXzoJyiiNfVQHsZG0GqWRf7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jgRIi6Rj;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B33606A682
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 02:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B33606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jgRIi6Rj
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a3bf5d0fb9so588697241.3
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 18:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798512274; x=1799117074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4S43SXFRPe0BAK7+pHMLuCVMcGoDb8gt43u9EP2U4rQ=;
        b=jgRIi6RjJk9Q8hWyc0+akyHtg+Oa5gzNh3s30MA9+hvpxl+SjBvJLBzCWn33XHfeyd
         1E0emdFAcQTDTO4TqjkxDVQI+1AhPoF4Cu2QHl8vpSet92dmJMV+go7aeGbT46f7zS8j
         U+fmXRld1MUJN6lnQaFO+wOWyrgE9g1kwLdfNNBFIjwdL45eauwHF7DI9bBQ3IUeJEOk
         Ua8xtiMuReFla0uO82fdnwkroSAUUwZDiqhYiyRC+YMsXL6JvLSl46+V2uh7bMRE6P69
         hOtHDuOkOrVGOOqPnIUV9OBo3Si/YOfJLNKDAtRX80+oNSPcmma1k9rl97wmViiAq1zB
         O4iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512274; x=1799117074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4S43SXFRPe0BAK7+pHMLuCVMcGoDb8gt43u9EP2U4rQ=;
        b=Ju7kebCZR6jVdozsNvcHRs4Ed6mcVr4Zo5VYnJSza1ZfpLaiqWOJmwPbayJTTiiuYX
         kOfj1WSOdCWtYmC3Mf0bH+I/h4+2iNVMiGLsEazEXOylpysNGH2KFl7/osPbgiIP0PR3
         y09w0/lbZBMjtoGZ6XzS91IZi3XCjJYdEBSswL/8MJ5B3L5o8uJOQWsFVcDu8haoOhRO
         j+HzOU68cXJEAnTrNSh8PsbhSEnlgX0Z9xRB4bQaX5PQXklbCtPsnlEzYFELlS117gmP
         9qCIdqdfZKvkC4gEEeNlUVylwXNgW9uYXq38Own5XpZrfIpwbFlyHkuTZnGgWCkfAA3x
         PsQg==
X-Forwarded-Encrypted: i=1; AL+hErHd/p6hfU2nTEYSoyhnSQtdZZCzJAYRmwyjrWbSrpm5LAPPX2wwNn0ANKVjd9gnl+mqxNkh5hDcCAwAyEqlzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuwyLSuKXd1KukTewba0KOGBMZlSjE+uLBUuJyDvsQMuPb6dqz
	PgtkJnC1zdsmjrQ0c2izcwk9TjcROeuaVxNTlMGPvIOpHTlT4FM2ULktDN9Twzf76vs=
X-Gm-Gg: AZFdTZddv3IiUvXIf5vsEwuerzNt8vyVnTxfieLYsAWP2KEnrA65fQV7EMs7T6xVD7M
	cMLC38lCzHiUYYPvvfuh9WsUg10q5j7c29lZwdTTd2916q/j+BZ+9e+3NwSq1f9mD+YqHZf9FYs
	+BAwfk03wi6k6ZgDCREvZj8hRrc9u04HsRg1mKjWUHOMj1Qvt655w2ilrYfU1THWB/QtlhnMnS0
	kjlmr2cgsFboQAs5LBOfvwk54WWEooL8vWh3YXD+tM6wAcecRF5DSid4/Duk4IHPmIzdFIdaUVG
	UMj1yzuuWidJlc7pC+cEDkb/t+Vg5M127OsnAcv82N5TARPXpxdEmVr6G5l+tTHVL+1ygWK1CI+
	hJ1+75p4XZqJY8srUYQfp7q26OaDWnnDFjFqw/8fgsRmDgFGYxlOCNhPz/PkeVQ27r8kkqOhT3u
	oROwRbXKdR1lgElshdSVf+7UT3NaIHVystZjaBptsRl8r4tjyGXlUNHN2bvznkHAa6BAAXVfLfz
	8ixID1Q1JF7Ix2BSopuOgicd1J/2gG8s6KPMtwzA0vh6DfwkLB26QmEZ+nMHRIK6Qtr3m045CrJ
	PRDO5CjZmW7C2HIEHgKJNT7OM6NfhN5fgNkhX0dZTy89j8EPWDlZ/lAf0cLB2GyBL3NaeUIMin7
	GC3RswTcW
X-Received: by 2002:a05:6102:5088:b0:7db:1890:ba6b with SMTP id ada2fe7eead31-7ddbffe5467mr5400158137.13.1798512273733;
        Mon, 28 Dec 2026 18:44:33 -0800 (PST)
Received: from localhost.localdomain ([188.241.177.232])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a3b0b43c8bsm3647486241.1.2026.12.28.18.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:44:33 -0800 (PST)
From: Augusto Cesar Perin <augustocesarperin@gmail.com>
To: stable@vger.kernel.org
Cc: sashal@kernel.org,
	gregkh@linuxfoundation.org,
	johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	regressions@lists.linux.dev,
	walt@mckelvie.org,
	Augusto Cesar Perin <augustocesarperin@gmail.com>
Subject: [PATCH 6.6.y] Revert "wifi: mac80211: chan: chandef is non-NULL for reserved"
Date: Mon, 28 Dec 2026 23:44:24 -0300
Message-ID: <20261229024424.981-1-augustocesarperin@gmail.com>
X-Mailer: git-send-email 2.48.1.windows.1
In-Reply-To: <b9a73b8f-d8bb-4967-a2ed-b81f41c68f18@app.fastmail.com>
References: <b9a73b8f-d8bb-4967-a2ed-b81f41c68f18@app.fastmail.com>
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

This reverts commit 32d0b58079eda1019c0c6d012d8a13f74852b532.

The reverted commit relies on commit 0a44dfc07074 ("wifi: mac80211:
simplify non-chanctx drivers"), which removed the last caller passing
NULL. That one isn't in 6.6.y, where ieee80211_chsw_switch_hwconf()
still passes NULL and has been failing with -EINVAL since 6.6.97.

Drivers without channel context support (most of them in 6.6, e.g. rtw88
and mt7915) now warn and disconnect when the AP moves to another channel.

The reverted commit was only picked as a dependency of commit
d87c3ca0f8f1 ("wifi: mac80211: finish link init before RCU publish"),
which doesn't need it.

Newer trees have the missing commit and 6.1.y never got the reverted
one, so only 6.6.y is affected.

Tested on 6.6.166 with hostap's hwsim tests. 9 of the 11 ap_csa_* tests
fail without this revert and all of them pass with it.

Fixes: 32d0b58079ed ("wifi: mac80211: chan: chandef is non-NULL for reserved")
Reported-by: Walter McKelvie <walt@mckelvie.org>
Closes: https://lore.kernel.org/stable/b9a73b8f-d8bb-4967-a2ed-b81f41c68f18@app.fastmail.com/
Suggested-by: Walter McKelvie <walt@mckelvie.org>
Signed-off-by: Augusto Cesar Perin <augustocesarperin@gmail.com>
---
 net/mac80211/chan.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/mac80211/chan.c b/net/mac80211/chan.c
index 29a6ad65c9a8..9ae0ca1a528a 100644
--- a/net/mac80211/chan.c
+++ b/net/mac80211/chan.c
@@ -89,11 +89,11 @@ ieee80211_chanctx_reserved_chandef(struct ieee80211_local *local,
 
 	lockdep_assert_held(&local->chanctx_mtx);
 
-	if (WARN_ON(!compat))
-		return NULL;
-
 	list_for_each_entry(link, &ctx->reserved_links,
 			    reserved_chanctx_list) {
+		if (!compat)
+			compat = &link->reserved_chandef;
+
 		compat = cfg80211_chandef_compatible(&link->reserved_chandef,
 						     compat);
 		if (!compat)
-- 
2.98.0

