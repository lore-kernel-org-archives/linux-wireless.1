Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919139;
	b=vu1oO4xvQ9/DXsl1Jv5kUnmu9j6kGtJwQ4yB5OasxHUKJn+DSaN+Pif4xyiHp08bKlyC
	 27D70+Z9JVBcbJXfY0i9fBFrnV3MwMgdea3WZhjruhHRIbLnQ71qXHU5T/36ilVi92NQK
	 15oCsXXTtDdpdFNNIHoPM6BC4noSJ96WntiobY9phQdtGaL2cy/A5SIxZc35h78dqFLNk
	 SkUWsQvYJPvcjsj+R0pC1eDKd++3H1zPQRpu1anwljmPzDJ4sH1H3tiAXiPGuAKT0EQSs
	 p5jxp8k4pZXmjp2Rmnt3y/jFW4AjfTU9fCKEX60gnQyUUOOgXCu4cXbqNq3XvQuOSvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZzHhApbKTwTG1S5bV9foaGUmzd5DUAAZC8/AvN+jI5w=;
	b=4rQjobvrN1OAIoLZtL4nEhdkBrF1bjMH1tLPVo3GP3eNEHUULFI6GkV0xQMFdFJdNhV/
	 q/jZqPbCdhP+p7fVQJ8bFNxxQB8L1TWo/rsihO669u6D2UNEoKmp9iAnSgYWa2W+FQzKp
	 FJraIJlPJSJ/fYfyyIe6ZfwkoJrmPiFYQxshqBICO0Mo+yFm5p8fxX+er0wbVgO3nZOI+
	 OHz2pJqwUFDN2nkHQXam2gAVGz+EnCzqRN53p0SgNdnyjGC0SHh0n/UaKPQ/3D+6ZpKau
	 04se+Bjd9+Z1b2EBnkTDqlKflc/suBsHN4Jr2pFJDQEK2pii2UKFl83s7BhqCMgfmHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbEqWG80;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161E7606A329
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161E7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbEqWG80
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so6120195e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919137; x=1797523937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZzHhApbKTwTG1S5bV9foaGUmzd5DUAAZC8/AvN+jI5w=;
        b=PbEqWG80qiENpny9+7iMi3EOfYGAYiz87qEFsLuH90/I9GJaCgz4g+i3cYYRCJm0IX
         5abskJPI1SjjzqV5oBzoMu14m/NPKiEGfCIi80sdPQK1YQ1t/Es3C5I3DX2Z+m4tkCKc
         /Sz3DRz3nsEr8JbYP13wg/fMwfxoRpycRN+NS8/GnUUa5kqhYjgp42j3kh7wuxV7ncfB
         oeGi3pEkeK6IlBods9sGgWaA6Wm+gvK92VR3s60mR5xZWtM85RJ8obi0HvzrkmSRgHQa
         Jm23DCzLoHqgaMhEiQkf/1AoGzF0H+xBK/h5qIV7BJQkgDZjX6KXo2BwG4OxieXD6yHY
         4hLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919137; x=1797523937;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZzHhApbKTwTG1S5bV9foaGUmzd5DUAAZC8/AvN+jI5w=;
        b=H/I5EtYE5v9V/YdlvnFLQaMTxeMVBm8gaLqYijOymeV/Ub/AaSeuDD04qucc+wkg/Q
         7LxgwY1Gm8ZomGCzApkvEFJT96TwFEsTE6c1AYdZCiamFtsP/INUeG9WiLSKQsU0Aq0q
         fFFtTiF4Lkxa9cPTP4siDrrvum94KvESS9QBCBjkzaEy76cik7kZ6bVTSrSJbYqOhL7X
         4JF6l7bHsjgAHOeKooACyq7Rgb8i8/Cf+wI+/KwWdXnmhOjNt+2LeLleZGLEPblfq1QX
         4DlWML40GvWeZ5WyI7neDWaiW5yECmvbFUIWQexpyR5Nr5RBEB9yG2EKvfK28z4oXD3t
         FHkA==
X-Forwarded-Encrypted: i=1; AL+hErEEpvlyM/Enrrv2Jy247PGllsj7BWlhTcSehxylsXMmtMBQrv/X4HDF2moZvxQIObIPi15L+vIY0KA/C2Z+3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9n09eS1ltPFI8ZU/hhexlZxYVHI8xeKfxAXp03PwHB66X35vMX
	oFh9L9tXrtKct+RFs6LF4GfxKR1QbiZ75bZuT4fAEBvYp3uA1rYMyAon
X-Gm-Gg: AZFdTZd5qtFMs+udZsvtEANkKcUvZuwIAVcf0am/+zHgKOxYByQvqwdrXFwGx3rFUUQ
	1+fjP0sXAxgwnNy/f6saGjhMcJaPCRs2l4JXhnmWiU3m3iFEPnPUUQmH7U+/vGpk4SNXpIj2FeM
	st9zcgmVoSfEQNNisCJsr8FT2z81Xi6LRK/9UziKWlOORVWX/c89w0eb0jZS2l1Im8wLlM6NIOJ
	MrObSEoJONsQ9i1PDValgevOCbyDMGt+d6NqRnp13ycuMjGFnGZwgpU0TwqhbEEqd9VIQOCLmLi
	WOnqZWr2iwsDnLtZsiqDqjI1NSHOnwchRWa2d0GttAiu3L4VL2/VoV7j4RJjRE0FhLbjAx+yut8
	m390RlR/ljiLtmFLruvjlHXfhvhfU8E0jLBbsHLdnmBbce+BDHWuDOQYE6/JCvXerD47keGBNWz
	hhDZd51SMb9RB1wuQSEZ7k4T0IkkQ4j+/XHrFI0gf9jF2pQghJP6SStNRHQGhS/xFRw/j60NtX3
	nmUIKQ8sYp9IhBtneq307DB7J/53r9J3iUiDQIsn7zozr8Nz3DT8nBNShFNYk8m1mQOGI2c7O/K
	KxR7h3rrabpEkp6GUpfBOkn3kGzfcswoYWo=
X-Received: by 2002:a05:600c:3489:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bc0ecc4d19mr110130875e9.4.1796919137400;
        Thu, 10 Dec 2026 08:12:17 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b7508sm59461645e9.8.2026.12.10.08.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:16 -0800 (PST)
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
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v5 1/9] wifi: rtl8xxxu: move dynamic_tx_rpt_timing_counter from ra_info to priv
Date: Thu, 10 Dec 2026 17:12:06 +0100
Message-ID: <20261210161214.3325378-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210161214.3325378-1-mehmet.fide@gmail.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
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

dynamic_tx_rpt_timing_counter is not per mac_id, but used across all
mac_ids.

This is the same as it is handled in other upstream drivers [1][2] which
support AP mode.

This is a preparation for having one ra_info per mac_id. It does not
change anything for station mode.

[1] https://github.com/lwfinger/rtl8188eu/blob/master/hal/Hal8188ERateAdaptive.c#L248
[2] https://github.com/lwfinger/rtl8188eu/blob/v5.2.2.4/hal8188erateadaptive.c#L285

Signed-off-by: Georg Müller <georgmueller@gmx.net>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v5: no change

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c    | 8 ++++----
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index fea5aec9ced9..d6f50e72d2ce 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1550,14 +1550,14 @@ static void rtl8188e_rate_decision(struct rtl8xxxu_ra_info *ra)
 	}
 
 	if (ra->decision_rate == ra->pre_rate)
-		ra->dynamic_tx_rpt_timing_counter++;
+		priv->dynamic_tx_rpt_timing_counter++;
 	else
-		ra->dynamic_tx_rpt_timing_counter = 0;
+		priv->dynamic_tx_rpt_timing_counter = 0;
 
-	if (ra->dynamic_tx_rpt_timing_counter >= 4) {
+	if (priv->dynamic_tx_rpt_timing_counter >= 4) {
 		/* Rate didn't change 4 times, extend RPT timing */
 		rtl8188e_set_tx_rpt_timing(ra, INCREASE_TIMING);
-		ra->dynamic_tx_rpt_timing_counter = 0;
+		priv->dynamic_tx_rpt_timing_counter = 0;
 	}
 
 	ra->pre_rate = ra->decision_rate;
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index 293cd5dfee84..5e228e505636 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1757,7 +1757,6 @@ struct rtl8xxxu_ra_info {
 	u16 drop;
 	u16 rpt_time;
 	u16 pre_min_rpt_time;
-	u8 dynamic_tx_rpt_timing_counter;
 	u8 ra_waiting_counter;
 	u8 ra_pending_counter;
 	u8 ra_drop_after_down;
@@ -1926,7 +1925,8 @@ struct rtl8xxxu_priv {
 	struct rtl8xxxu_btcoex bt_coex;
 	struct rtl8xxxu_ra_report ra_report;
 	struct rtl8xxxu_cfo_tracking cfo_tracking;
-	struct rtl8xxxu_ra_info ra_info;
+	struct rtl8xxxu_ra_info ra_info; /* 8188e specific */
+	u8 dynamic_tx_rpt_timing_counter; /* 8188e specific */
 
 	bool led_registered;
 	char led_name[32];
-- 
2.56.0

