Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232326;
	b=AMETAM24eXmV05spaJxNPcXhHBzZWboPLIkB0zj6rIQMDTHmZho6f/fsBH5A5cLwZjoI
	 cyXyzYB+MOix0AYkEMoCDBEW01+RYIYJTfryzUZtgurb/9T9s9EsHTQjEq8CJwwZ+uNO7
	 zwub+2kbAaGP8w046Lbp83N21OnyEDgiLqK/dPl9RNWXi6sGk0SrHCXNfVKku1V9PSgUK
	 B/mKHocM1veN5jw6yA73svYyyTXy4Dfk2dqdAl3GCC7OIaaiGIbjfLKmIt/tDNwxd4BPt
	 9dL1ZLV0nEmyHjOVcuOrDG6DiTM4ZW884bR29WafXOMUWEiuz0BPRkP7DhxaCqp5J5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/71/Lm12FZbkjmMud7bWGyu2N/0LpLgwpqnEqdexBnY=;
	b=YVLd3V9KUCeTqFWkvV8S5SVMeaw/6zGSZ4YcPBSobaF3jDCwgUbLQpyMhpaPRNNvL/jo
	 wXGU4kLYFI+J9LaoKzj4dv65mBZh5l12FP3/+c2l750pZSHGmU/TPu+Djg198JYgZ0XO5
	 VyaKTW7mhIU1Zap0h8cuVaU/OXtxHchPzmZ4hbw1Ghhm+HZwp/X3sS04JQgCKavfzj4WO
	 4PfsNeoMgn4/IeSYyGMURuYiLvmXCnLGp/infpAgnDs5io/RlVpZm82eY5L7Hv8tVKn2j
	 ZVIrxWCqJltPwvPTI7GH8cWWvKo2Yw8zZFUPqnzOJfqyeHlLD+rsX9AKw7dAv0ccboQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUDu5V2E;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A02606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 17:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUDu5V2E
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03eeda984so72505965ad.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 09:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232325; x=1796837125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/71/Lm12FZbkjmMud7bWGyu2N/0LpLgwpqnEqdexBnY=;
        b=tUDu5V2EO4OIHio701o6wMoOmm6l8S0SjmjOKlRCEB2+JYgm9fTfmPp7rVuyJsASFe
         oPCefHuG4N6cn6A7GWOoD6njIj9hkAIXKzZogz6XF4Z7Y+7YVZb+eaJ1l2LgfVixl7EZ
         Nz6L/yShz1AGlDlo0z0eFG7NREJZTupCO7g4sR7Wq0syQha4+rUxJXO32ACEovdiKCD0
         KXuXUfsOWtgisj3Ms6Xg3GOz2XzDenykqB3bq3249SQdNeEX15dF3eSa/5oxibFON4Ba
         VubVvLdCGGOwcloIDfSG+Q74RfZKl5+/Iab7QRxjIRi/F/Q8n8J2YZCVn5KgeZN5xqec
         kOgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232325; x=1796837125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/71/Lm12FZbkjmMud7bWGyu2N/0LpLgwpqnEqdexBnY=;
        b=XU6jY9czdrv3bwVUMDxIHWRY/JlEHALJZw9uKk+3i+GCm/mI1AzmOv5QN1hohOD8n5
         QPiStRt8horNXOM/Q+pBc6vk5SMNAjKFcPjqAUxBcKr4G+00DeLr9ZmZbpy+sWkDLl7a
         tzF6UAmGItrkprnaRmcSZmPGNnI0H0axxA7VwGRp1YCrwyWCvbx7CxEM6q0EMQQF+p6e
         p3PLkYSyvsj10BGdJI1uBF6p86GJWGkvhOrVPJ6TRgIs+kF9dKF7qiFljvNoJyjBjc0I
         6WuHkutIRlGBeazm0Asae90B4Q8kWWG+2ul2DsmP5aU92Tt8PYv8DEdzL0Kp3+UDbDUA
         YmuA==
X-Gm-Message-State: APuU4Z/z+eXat9hkoRfJa+oGkljOnJHx3oXPmAgGuZJRO2rE3MzTMrmG
	/sI56REPf0+DxCWj5Liu0bfJzcuaHjH5PPri1y5otImMcAOaZRxJOP95
X-Gm-Gg: AZFdTZcM278wvv9GqYbTDbXTQSw1VreyFSzYv/H7vHQBlfraU9kIRUrOopql4JQnrw7
	XKRP6lqZnCR4xE6jUB/JHGjlGdR6HP2kUwsrA3//WgYhdn/gpQ9IR2xLJYDaaUoHGkndkRBS4Xn
	etpFwxU8GR+29GcfkX+JPCfsu1jZz57X18lfJeR9BKNEkfZR9Fp/n+6qOnwf1BXDK1C6TtbkApM
	Od1+hum1kX6PNthm0oxtZ9TGwPT9E+rbl3S6J5fbMIVlnHfeVm6ysPAz8dGvU4gZX92IIpkF5xA
	x1s2VpzutlA3N7H+/bRJ2ggPnAXSfVRnH7NAhahotUi3x+xf5TVQrI2OW7/00tiY4KZuos8I+kA
	1N2RMdHvsQAUrM8kXZTomSmDNRrvQdPK175ISGoAqEqKDZuyE93YaylIPYCn0izmaDm4ih9kddj
	mSheGC7vjXIFzi6FCz/6/KQavRWU+N0leuNEUCtkqZ2s0k/3ksfe0I6B+wXwh4R+auStgd5qf3l
	whPsNXuWB4jV6Q1db19uw9wGqtbeeaLK+VAPjrDExVnjg90ea9wKmZ1Mh2l+VKIfAtWXnpMNkf9
	lrDcznbry1PU1AQHcSBwB/ZLHjiDN9l7iioIKYKIvyAXC0k6JdMxFpd26PidXQCujy/C4SdqDAK
	tBder8oC12X1XuqkEwRC3Ng==
X-Received: by 2002:a17:903:22c8:b0:2e2:dd98:59e8 with SMTP id d9443c01a7336-2f03ef59ce4mr407447685ad.3.1796232325498;
        Wed, 02 Dec 2026 09:25:25 -0800 (PST)
Received: from acemagic-m1 ([2401:7400:c804:b668:2cb0:9e6f:8e7d:c2f1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm153199695ad.45.2026.12.02.09.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:25:25 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next v7 2/7] wifi: rtw88: skip the dynamic CSI rate without a cfg_csi_rate op
Date: Thu,  3 Dec 2026 01:24:54 +0800
Message-ID: <20261202172503.1699801-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202172503.1699801-1-hjf3108@gmail.com>
References: <20261202172503.1699801-1-hjf3108@gmail.com>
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

rtw_dynamic_csi_rate() runs from the watchdog for each vif that is a
SU or MU beamformee. new_csi_rate_idx is only written by the
cfg_csi_rate chip op, so on a chip without that op such as 88xxa,
an uninitialized value is compared with cur_csi_rpt_rate.

Return early when the chip has no cfg_csi_rate op.

Suggested-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw88/main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index adac9b3236..e4d975c2ad 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -174,6 +174,9 @@ static void rtw_dynamic_csi_rate(struct rtw_dev *rtwdev, struct rtw_vif *rtwvif)
 	u8 fix_rate_enable = 0;
 	u8 new_csi_rate_idx;
 
+	if (!rtwdev->chip->ops->cfg_csi_rate)
+		return;
+
 	if (rtwvif->bfee.role != RTW_BFEE_SU &&
 	    rtwvif->bfee.role != RTW_BFEE_MU)
 		return;
-- 
2.53.0

