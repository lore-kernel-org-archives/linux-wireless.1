Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902406;
	b=I5PSmiG8fUO0YhijQ6dITd3IgMnTowgvm2xdqf1C17CXUwFttQaWkI3N12BjybRF0lhf
	 a+dRKV5ib3yPjGvYtMdOGU/5WhTY1+cobTW59EtI12KsdV9B/3fNcH/o/EQl0US9wOyEx
	 F7+SAxZh6DfTTfyYCe6VJ0LUlDAmbnY8Q6GprqvqK7PZCc8jxjRpUnyiFyABxuLMemlxv
	 4HLLD3ODw8WO3S6MseIYvmGO6NOggAkNFnrx2yFDcb6YLIS5Wj1ts2wPCf32w1l6Iq4a5
	 BEwgZOhoEVZIPYlSG+J2baR/g3TRroLwlNIeHC1iQS5TUBq9mV8g+NUrSi42TSw6lPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hcpguju0Aqpki7E19ezLDCyZ4gZuEqptmtP8GzG3wrg=;
	b=CkWlj8P08JTeGksBov5vi7K+rH+evXPJm6bG6SUjW3MSq9NQWW8jK2QzgZH2bsTL++Cw
	 cLWFrshk+XLiyGzFRxlDSelXsb8A79LA3+3l5l9dtF9RQ/PWDFoBxeLbXT5gTwVKEWTbO
	 lNoH0EHoRFWdjA/ZcLcpMpsSMZZngOvvJxHP4ZAiQznKWwUW0CsBcqSz2o+HZZ/ndp7Fc
	 XvWBNEh/l2fUBu9Y7J2fu64AmapAMOx7N8QQyYwsS/jukHxLDw9jl/6EaW+5+ROJDyuWP
	 D0IlZmFavL+ICRTMrxVLrcF8PuXiAio6AYGXeuZ3VkB56pfrWi/JXo+ycVFReCtPBHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmC68mzX;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F11606A683
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 15:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F11606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmC68mzX
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f156ce1844so5213062b3a.1
        for <linux-wireless@vger.kernel.org>; Sat, 02 Jan 2027 07:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798902405; x=1799507205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hcpguju0Aqpki7E19ezLDCyZ4gZuEqptmtP8GzG3wrg=;
        b=LmC68mzXMAm2L90tFtoeQnlE26CgTZQqs9C0js6pAMJ/xDoWp+quJEL8Hz+0JF4HUt
         rOhsaOnNEZr/+o58P2UtJLoAm0SxrMSClCLxALuCZSDa6JxrKKHLO6jiM4RizfdWTZBK
         yhdgqK419/upJebyDgGCV1wqCjLDzY+o4gW75RcbYCZJD+dvOXLMNwF1p/N2CML6xEDR
         agJehDl3nYmlmjdsNLV6h4FBkd3V0up0wkl4XOQ+PrxDep9DDChmeSdJrjJ6twJ4Y9gg
         A96Boa2Iq+oEdKMic+AmxBKGVPj37Y8/6kOJBJjBeVZSx2fXj08jKNNd1PDjKAX6Db0l
         +LvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798902405; x=1799507205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcpguju0Aqpki7E19ezLDCyZ4gZuEqptmtP8GzG3wrg=;
        b=Iv4Cu92bVOuTbiXXU7NNdZ6yVgpt0toI7C9ar5U9Cj7nYAGj5SHUuOJM66MZWT1ACx
         53Ny3WXpyi7bh0UIiCcYYSbmVNc+55Mrc3dvapWBg0e87LBwI5+K/bj6cUa8Q2rQBSQo
         VYF4WwFRx8CwcL15YT5IUP+U5dFzdhwTJXSUAdPFBvdkUD9v7g3SQOUarkamd9D0xVJp
         Y20vT5DnS9TrXkMjDN1deKPWOetVSwqQigUKpAkXjEgQeXm6y+wPVhBvV8G4b+mFhI+V
         czmU+gUP/MexT3+87eMIuXjsAxuTtDUbpGGSLpROoHVrCPYCvMyrbPPi3JO7wT2JEYjI
         gNLA==
X-Gm-Message-State: AB4q+uGA/tAnXVCjw4WIz2OXvS4KqNRwM1eUmEdCMbqs9djVshW3lgBO
	8mQcH4kxGDmWDRHeC3MTOTjjLxSbaCsgQDAo0X2SBWA8jIQI2S3LDLTC8U29YdqjlYA=
X-Gm-Gg: AZFdTZfg1h0gCXboFYB3ZZlYR7FkaAUzNUP1ewUVrpBMqGQZOWwjsTv7HO6ufrpuiW+
	66QnQNEVxvtsshYFy4C+6VQMQbLAjQrpYcMMcZ3hukdYthHHJJVlXOpUhKapdwof9Uzm9Bf4eae
	G+K1tjm9FTugSuvvP0a6xwkwUUZ3uzLBhFcB6E02r/nWfpDEVwr5ihXOiBXigdPnVCS1icvRcgH
	v5TW+ekp0u3IkktaGHfxUC+LxLkwW66BXvgfyQQiwC+9k0G59ZYt4f1j1unOO9TzyTfCbIz2saC
	cfP52tS1U9xXwBCLFF93SuFDPUmvS7wFHMnayXJ+qQgVQ09u6e1XPARPlqavuQk+7aKTd5/vvRT
	Y/vIO+ZCKlW33QS0EbXHafQLM9n9k252Zki73kD+p61W/XwfLz/YfMDqBfOTNHwGRv8asw4a+O/
	+CplRBX06mVZbKVkGI5yNDXjUG/qfKr4/fIJbDOlLlhlWD+fA4aj0lbLMxNt0u6cbV++AAhz4lD
	BEyEqiboz0w/kEnwks2hkNQAhLjU1a8nHFUZB2w5gjXKp7rXm9hQ+Zg9OgfYckuRbBDpbjCE9zB
	N+GgmJwpV/V1pD2Il3q1FY41cy/Sz5uPYQrW2tUqpzbQUNd3tjJnAUXfqnBxfKnCdd9D6FiYaGk
	xJIN3QGicPFx33ANW+bIkh7JEG9QRkk87/MSjgcxNm1quo7Ns0A==
X-Received: by 2002:a17:90b:3fc3:b0:3bb:96fe:f0c6 with SMTP id 98e67ed59e1d1-3bbbb479eb0mr23087776a91.36.1798902404891;
        Sat, 02 Jan 2027 07:06:44 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bd26279561sm9512486a91.11.2027.01.02.07.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 07:06:44 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>,
	Sara Sharon <sara.sharon@intel.com>
Subject: [PATCH wireless-next] wifi: mac80211: clear MBSSID information at disassociation
Date: Sat,  2 Jan 2027 23:06:24 +0800
Message-ID: <20270102150625.1250841-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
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

ieee80211_assoc_config_link() sets nontransmitted, transmitter_bssid,
bssid_index and bssid_indicator of a station's bss_conf when the AP is a
nontransmitted BSS, but there isn't any code that clears them.

This can make the next AP be reported as nontransmitted, which can
mislead drivers.

Clear them when disassociating.

Fixes: 78ac51f81532 ("mac80211: support multi-bssid")
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 net/mac80211/mlme.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index ab296c966aea..459abd8529d8 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -4798,6 +4798,12 @@ static void ieee80211_set_disassoc(struct ieee80211_sub_if_data *sdata,
 	changed |= BSS_CHANGED_ASSOC;
 	sdata->vif.cfg.assoc = false;
 
+	/* clear MBSSID information from the previous association. */
+	sdata->vif.bss_conf.nontransmitted = false;
+	eth_zero_addr(sdata->vif.bss_conf.transmitter_bssid);
+	sdata->vif.bss_conf.bssid_index = 0;
+	sdata->vif.bss_conf.bssid_indicator = 0;
+
 	sdata->deflink.u.mgd.p2p_noa_index = -1;
 	memset(&sdata->vif.bss_conf.p2p_noa_attr, 0,
 	       sizeof(sdata->vif.bss_conf.p2p_noa_attr));

base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.98.0

