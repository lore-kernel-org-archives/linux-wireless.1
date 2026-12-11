Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953758;
	b=b8PMng2gI+gUEFcRdUP527QfYSSLu6yCu5khTyfcb5+wijZ4Zb3DfNKHjYQ8sCafY6fZ
	 CjjDxOu4kZMnf5T1N0Hu/gQd8xMZjsFjqp+Cpjd9X+2WZiul4g/W8OfpDllabFFD9u9DC
	 /wFB7Edj8+RHJ8U4GyO32ZJh/x4WqiR+CHTz4NV4+T7z+xsOPM/4qqvb6WUguNrkCZv0+
	 2NstHkVRZxfiO4zaqsNPPppUSC+NW1SP1IoIrwlLd62kthPV5B7LMaSrxE0IXDcC3nKw3
	 rnmv75pSJpp/d14bgRruL5b3l7nbeTrWrGYCp9Nmns9aoEdlPQvO049cUxfnuUPUnmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TFwtOFK1UFSWhTNeCedSqeY+AJRARcpbsrja6mopzYg=;
	b=3nvzv6yVBpjxSzspnTLEx3mJtT+hf8DhyilQk0YlbC9tuGJ4/VklCBuLYlDSqeEZ611m
	 0UILIkTcIoP+vq/q7hf+Fxx5uafh9ePAwBcxXCq7g0LqQnfQkPTDf/7ewf1ghpYSkhw7f
	 kCqcMEAoIPGvokMkMh8f1B07YjfI5PfMItZkCW2LBxofpNxiOe1+Yj4+CmMDkpBCdGDw1
	 ZEck3AXjfunWrX2MqzTfGbXPbRSnOjIDUBiKmQr7E96/W2XfqIu8fozqzuuRo4H4qX1u3
	 NyZ9fVuln0ugjo6PS16XJw47EpKEuMGXLyVImVKEZXK24W/tp4vVt4+1blKZ1cJcUkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBi4NP6Y;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0013606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0013606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBi4NP6Y
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso253270c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953757; x=1797558557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TFwtOFK1UFSWhTNeCedSqeY+AJRARcpbsrja6mopzYg=;
        b=OBi4NP6YtpmRVmV3JuaoCdT5gkYmYwhHSAYfXfxUTrGQi6APO2KfYpl4e9FcJpqWKb
         vthvpQlAf/573sfW5EnrLmdLLd9uxFV/SIQaQlY8HasQtFhI62EnsdZ0PGuIc0kTDRtk
         9ZogIxm1u97z3pHxuSVpK58T4f2lfqlqP7w9lPWdjmh9pwIRhCB/p6h2aMJDRyaf5Tj/
         BMGDcP8Y/BJTFXRH/Y6UKLpwf117hitf0GAMQIunNRY3vDpwI+t9SZsecJqjWnEKkK0a
         gs1pfn2n/NjZ/W+Grleo169ghPDW7vpjqrP1ketiB+0MaVhIHROGs8lZrxGYe1vat5sI
         sGKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953757; x=1797558557;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFwtOFK1UFSWhTNeCedSqeY+AJRARcpbsrja6mopzYg=;
        b=nVp4/FKs/T/1qlVniHDjTIdQcPoK/NPXz2YAnm+qF7MeyJeRVNjp8X/ypkpvYDDl74
         1WR4BmNuuZHS4WZPv0rTABemijSU1HHTRaNrXLtY1lvdJIoe9QIkws/VK+hsM+iBRVYP
         VJGccWritpZFjvw/9+ZQkx3F+YMbE3LzThmIsaE8gOLQAmzzQywnKxOfOzaXktGnwrbK
         59CO95V1hZe5EPfdhGr4OxpgGj9eVC49yDuWtqghi6O/BQH+XiDGvf512AzyiAAtvzsM
         tm0OX8Vllo+ZvS5ZthYRNq9VNgXjDlSgMYzJxutHpN3RtGhCf99ckZJI7r3n/6RkKqIt
         3ocw==
X-Gm-Message-State: AB4q+uGrqzHUCXFAhckX5Uyu6BZ6HgBK8m8FNrPjMbsDgqb3GxZfjSzk
	53/AEwWnQ9Lkcp/2kAl86Agrg1gFOsa75h75l0/dd1IWpF1MpfIGFsa718BVgTOC
X-Gm-Gg: AZFdTZdhJP8UamexFt8dSUEqk1ddxhFeLcIWt/AeVz9WnBQep+nzoka/Pt8RhK7A4R3
	I/C6YzZllvy4VDBq9qd1xOyBMWmrVPdiy/qZOgYTMNKkjFpjrTKf5jEepuOM9zM7v+1aQpmAJ9h
	OPs6dNmJpXGTF12NNEUqTtcVXZdM8bQBnJQr2jxwcj5yTZ0qhMT1/piJxPw/TXeWpFXXf0kN3wt
	Ykx0u6kocTUnKZOTor1Gp3G61lGLQXu8mD/E88GgXUfLb7+zNSsXhIwkJohlm99ZqPq6WxMOkmn
	iD/YMEnpIWyo9JtkgnjPMyS+JyidEIQlfAshBYXXA5To/n/ehyeWZ/ZLI0Dlfe9lb8PwvJOIt+B
	zHMYzM4OMmmwnn9oYI/iUMSD1ESHSgdS6L+lio8RcRRI6WvMj0GMFQ5k0CtyiSjtwk3VrfLP/G6
	HFvxZfqqTBahwdzod5Rvb6x8w7iDUYGn6GVWnIy775aO7eEtMfsre1oA/dvFnpUBmS2QE0rCksh
	P+sX1Wu5B0nibOk93BT+5IZ+N1kIrrO3o2QXWftoYZCzeFzm1/Vjj+3UyxO5clGAgz5wshkDqQ5
	6vEFr0S8StpUJu1HQc+igjeRpSBGSRmk+9tV
X-Received: by 2002:a05:7300:a283:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389e361c2bfmr1359104eec.14.1796953756670;
        Thu, 10 Dec 2026 17:49:16 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm657461eec.3.2026.12.10.17.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:16 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH wireless] wifi: cfg80211: propagate per-radio RTS threshold callback errors
Date: Thu, 10 Dec 2026 17:49:12 -0800
Message-ID: <20261211014912.2957306-1-yyh94306@gmail.com>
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

nl80211_set_wiphy_radio() restores the previous cached rts_threshold
when rdev_set_wiphy_params() fails, but then unconditionally returns 0
to userspace. In addition, because nl80211_set_wiphy() dispatches into
nl80211_set_wiphy_radio() whenever NL80211_ATTR_WIPHY_RADIO_INDEX is
present, a request without NL80211_ATTR_WIPHY_RTS_THRESHOLD would either
fail with -EOPNOTSUPP on a wiphy without set_wiphy_params or overwrite
the cached threshold with 0 and invoke rdev_set_wiphy_params() with
changed == 0.

Return 0 early when no per-radio parameter attribute is present before
checking set_wiphy_params (matching nl80211_set_wiphy()), and return
result so userspace receives driver errors when setting a per-radio RTS
threshold fails.

Fixes: 264637941cf4 ("wifi: cfg80211: Add Support to Set RTS Threshold for each Radio")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 net/wireless/nl80211.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index e7dd328805..0fa75c00cd 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -4348,15 +4348,18 @@ static int nl80211_set_wiphy_radio(struct genl_info *info,
 	u32 rts_threshold = 0, old_rts, changed = 0;
 	int result;
 
-	if (!rdev->ops->set_wiphy_params)
-		return -EOPNOTSUPP;
-
 	if (info->attrs[NL80211_ATTR_WIPHY_RTS_THRESHOLD]) {
 		rts_threshold = nla_get_u32(
 				info->attrs[NL80211_ATTR_WIPHY_RTS_THRESHOLD]);
 		changed |= WIPHY_PARAM_RTS_THRESHOLD;
 	}
 
+	if (!changed)
+		return 0;
+
+	if (!rdev->ops->set_wiphy_params)
+		return -EOPNOTSUPP;
+
 	old_rts = rdev->wiphy.radio_cfg[radio_idx].rts_threshold;
 
 	rdev->wiphy.radio_cfg[radio_idx].rts_threshold = rts_threshold;
@@ -4365,7 +4368,7 @@ static int nl80211_set_wiphy_radio(struct genl_info *info,
 	if (result)
 		rdev->wiphy.radio_cfg[radio_idx].rts_threshold = old_rts;
 
-	return 0;
+	return result;
 }
 
 static int nl80211_set_wiphy(struct sk_buff *skb, struct genl_info *info)
-- 
2.43.0

