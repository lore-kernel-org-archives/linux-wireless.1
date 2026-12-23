Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997911;
	b=aKCuBw0PohMMOmvHwiPIAUfpLyK3Qb43yuWtf5eq8yW/E3S4VAy+IbsoR62b02iDrOeT
	 iOU+hQ10cxpu1mvw0aMRsLCu7ARg5Qq8O+RMRAHsVashhKlYWYmDtKmEgtxhppv6DtSHR
	 lWaN9IIy830jt/kzY0EQdYB3uPWquIv6y5OuI4MxfqsYZyeTMb2j3HvATOrzsYA6ZXsQn
	 GlGiIwg+OtToMAlA9cjK3O08LsKrKNYHHdQMM17DXiCKIhLcJgrFl69XlUGTFd4ROKCTX
	 yCXIoVVMNygdBHniGAq2KRN3/KK9UrBS4loq+S4m1NHg+sYYhCvAip17oi080Xl8c/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZQl0CmaE0/nqo3Fd8b6tW2iH8srnDbahGwaHv8RcJ/A=;
	b=GHYQ1JGcHEjFC2dJTnVVUEJgZbjlHZxp/ecG6X5Nv+UmhQ6ITgCOZ8bBGT2T2IxllYCD
	 kstuyJRWJhiXg2xMOrtDwT9j5IhTp9r6djIxjz6mjkRzzOygetMguzD7VChrJq0SlYBzC
	 a9gTCFwtNUntpMxVgEXb6uAfrE2UTYYhbfxaV6fXNC2a3NrcjMtO0mkMk+bsPmZaXm6ty
	 8y9HjABs2PCItTqVcjjdUVTnFDWxOH1bHIe36VqArhPBYw97x/2i9QSk2SZLb9ZD8TF0W
	 h9IYQIur/dmhUbCLu1AwPKLQ4CfDK9kfrEWq7LBEYXHnUJcGzH7uPYD6aK45E4bJCug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcHDx8Et;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCAA606A333
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCAA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcHDx8Et
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b7839816d1so2631037c88.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797997910; x=1798602710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQl0CmaE0/nqo3Fd8b6tW2iH8srnDbahGwaHv8RcJ/A=;
        b=zcHDx8Et37yZ4ICfyG/BnPNu+R6uTdKRjf/mIjddRhwKTp9RhPhc0nirpLYS0u1Uq9
         7qDVmCdOPXlJTzPQiVNgf2I3+RGVwqg6Nbfoc3leT79hYcV+SBrI1/fkHI1D84yjIDah
         WpGGqIeajd4tVM051QfwtPu/Clh2EpkIHmHEHieLNoFQ1QoUg4MYeA5RYwOgsNkQ33ur
         bxCNF7JVhCOUAuE2BQxGTBs0HK6x1+5lD2A5ysHcWKSw8PRq1PKQC3aSjY9l+yM9TxmX
         mkHuqo+CAdurRLPlQN4u+21Qvl/UtrHlVTQ/SPyMJfnFOOBHuYePlGAS6PIRbeo31un8
         eFAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997910; x=1798602710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQl0CmaE0/nqo3Fd8b6tW2iH8srnDbahGwaHv8RcJ/A=;
        b=RXFDwCGHf7CP7l83O8lxKImarQQpZ+nbId1BZ/phEcyFwLABeaOI2ZFCsGM4CQ5ZIh
         9wXMVWDmRabtzeRZVI2y9ikrzL8HJPXl2l/zzcZDyWbDd4ymS9oNXDPdwXWfzTzSMKDD
         zPsewiPON+NpZdFz5/06P5T6bimNIDgdkjeK8h1SKry5wJ572zc9VyWMiTY7zXJi3+l5
         GNyOyCzCc8xKIUqIQyPxAqzMbTN3WjxYnwFuPcl9ZvRZ8Flb5KZjm2S4v+bIIK3yPRGv
         BApUYNFatTajGsVk4ih2v1PbudKOYid8rakFVDlXQ35mHgB7rm2goH4NER2+fJv8EmU2
         Kd8w==
X-Forwarded-Encrypted: i=1; AL+hErHVPwbo9AkjbG3BqQ7K5WJHIBZEwr3dwtofmX1YnWpx/4hMtPmm5mKwTWMVOIQnI7YzKlzqZsh2kKSjgMc1lw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEDLq0yJynxY94BROzT4WU321rf55sIPo1QRHciw98uDmOgk0c+
	4oInUh0Lhu02mEHKS4hxnFzoNxHqp8MKHA8djmqTe5NgdZsPRE8XF3UN
X-Gm-Gg: AZFdTZf/s6/AQX7zHdasIZM4d4NRY2no35t8HAPBTXkD39+9b2Zo4VaVYLL4AfTJKpZ
	QkLNXYx3wPeHZ4DnB/HeTsALn2zVwbyk5bEZzu/uBIMyg+Y7Ha3ngkWb0bfJ4VeCfbgCCkZxZkd
	sMoqD3TBP2HlypmRQ0JxB5R785Y9LtThtS0LIt2xFGEFBblNXhrUSt2GtpW1o8gVaCXpokvcPO5
	17XjbqEhXlr1CJawWIRG9pqcmwjaxH2MxQVZUiweRR8v3sxH7X9sHPFhzu3V5Z78X3uLSGRts6k
	dX60YaNe02ecrc/j/euciurGCLgK8BQtAdnXQqfMK3GX7+CYbLNtuCrTLiAYCan/54rwxvDFXpX
	U3P3BtzbCy1L6qU5EZx0UNE3O88DZ9PPJ6fZH7sJwZEoWJ2Mv2LH+Wh3jQi9rcsEt0jrpSjIbD0
	5ozBBv3loukNnw/nt4fJDFhAGDn/ioX7NNcMS7jJ/SF9rNgqs9ElbAF6X7xWqq8JFHPMlisu6cV
	YD+TOgGeTQVzGxsYvYB+IJjSPcm0sef/sVJVZXJly88+N3/bs5YRgrRaCpNzrZPtxAv0vkVr7M2
	97/7U66ehDHPwEyTG8/Tsp3Lhr7JVEo/1yp0z3gp0981WegApoCfrRc=
X-Received: by 2002:a05:701a:6987:10b0:1b6:2b65:a590 with SMTP id a92af1059eb24-1c9b81886f8mr4404647c88.17.1797997910426;
        Tue, 22 Dec 2026 19:51:50 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm36455962c88.12.2026.12.22.19.51.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:51:50 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Miriam Rachel Korenblit <miriam.rachel.korenblit@intel.com>,
	Peter Chiu <chui-hao.chiu@mediatek.com>,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH wireless RESEND] wifi: mac80211: use sta.mlo when selecting ADDBA buffer size
Date: Tue, 22 Dec 2026 19:51:44 -0800
Message-ID: <20261223035144.375786-1-yyh94306@gmail.com>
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

From: Peter Chiu <chui-hao.chiu@mediatek.com>

When a non-MLO HE station associates with an EHT MLD AP,
sta->sta.valid_links can be non-zero for the active link, causing
ieee80211_send_addba_with_timeout() to advertise an EHT-sized ADDBA
window that the HE station does not support.

Check sta->sta.mlo instead of sta->sta.valid_links when deciding whether
to use the full EHT/MLO aggregation window.

Fixes: 3979c8e6205b ("wifi: mac80211: aggregation: remove deflink accesses for MLO")
Cc: stable@vger.kernel.org
Signed-off-by: Peter Chiu <chui-hao.chiu@mediatek.com>
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
RESEND: Add Miriam Rachel Korenblit (author of commit 3979c8e6205b) to Cc.

 net/mac80211/agg-tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/agg-tx.c b/net/mac80211/agg-tx.c
index f3ecdd860..e94ca3640 100644
--- a/net/mac80211/agg-tx.c
+++ b/net/mac80211/agg-tx.c
@@ -463,7 +463,7 @@ static void ieee80211_send_addba_with_timeout(struct sta_info *sta,
 	sta->ampdu_mlme.addba_req_num[tid]++;
 	spin_unlock_bh(&sta->lock);
 
-	if (sta->sta.valid_links ||
+	if (sta->sta.mlo ||
 	    sta->sta.deflink.eht_cap.has_eht ||
 	    ieee80211_hw_check(&local->hw, STRICT)) {
 		buf_size = local->hw.max_tx_aggregation_subframes;
-- 
2.43.0

