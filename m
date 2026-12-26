Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321567;
	b=4lKMlPzMrIa9UMM/HyFri9976UzqaQSFCbXlgePCX7nv5SgRirweSzj3pEBhSkvUDWC7
	 zRqIx+dSbkCSlweq6B13j8i9ES46vpiqjPdegPmcDupspVi/IRELRnSKPgZYSU8HdvDaf
	 zruQ07p0lfnE15l3zLq3MeEPqgTTGj36WJaYsEEiQge0ewEPo2J6QDI15i5z5di1pCopw
	 0fwdyLYaDZIfz+k6HIWv5IfoszfZP75fofogmMc/Yiiy8297hfHgjYgVa3kDRE4Qwyqba
	 tES8az3wVj/g6jVZpHSgam7tQ3yr0vIUTEHRfBhn3vRvCvVI6sBk1ZNn3URTRhAAbqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aM9DgYG+UPveojhsLA8W13sxUYaL+iOGq4QyhfBMGFQ=;
	b=qcTGxbaZ7/FskT1AxwqWqGASgIkrnh5QLbtbB1XJyITwAiE+SqStWWi+cQQbPMmWt/wr
	 H/62WU+0A1wEoxgvSbfkQX0QjxClnvbRZVsBQRvZApd3VMrPsrPrmypiL9I2TJvH8Xf5x
	 86/lAGb2tV+KBTHlo/u9kEN4UrmW9tsx9E71iG23bTBXMsr+trahZrlm1paljD+nG7Lyd
	 eDrPf3vN1U3QRyQKgkpLExTLJPQGBwY/7Sb64TFbo4bat7QlrKYq9SAo7kA84Kte3sCDF
	 E2DbcjEhispnH4lsiYNHTPIFkOf5MtrUXEWVZad+Zk3+qNeVvZq1JQd0cI0tCabRCQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3L4WqVi;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952F3606A320
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3L4WqVi
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so38913225e9.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321565; x=1798926365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aM9DgYG+UPveojhsLA8W13sxUYaL+iOGq4QyhfBMGFQ=;
        b=E3L4WqViuzW7wxTXcg7nPstywjlC1vSR+ZBHZy2BhKlTzf+uNfCl21ESkkNDxBgPiw
         YrIE6/xVL2MdbYe3uhTHDm7X+Ry7321MIJUuSVo5EdxpRWaDlyNeP182pEFVtiPbw16y
         QkiLdIzid70in+X4RR+y8jIx/CaSvKwqzVSIxW6PY3qNl6vwafpb2vv9mziJqkYfpxD/
         dxR32HEYJMst8C+Z2WK+miipwzZFGqxRHLDYgfM8Xg6CqLOKz+yW3rEIzKSU3So00dQz
         V8DBpY25qK5dHHgQmIwRXa2wfJuLf7aDNOXd81cP+fcwo9x8XQ9+5HCQc+p+1TvsrxOk
         39hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321565; x=1798926365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aM9DgYG+UPveojhsLA8W13sxUYaL+iOGq4QyhfBMGFQ=;
        b=jGLMsI7jK2pzpTmDABVtojFvXUTqOU2H5VfrQ4u0LpKFfjCkE8dfrjAB7BgpZ02MMw
         LK9cmZRe51W4SESHIp+BJgCtoPi/sEPkh00P51VBYRbAYDIqQAEwx+rST2gGfb6CuMpi
         UmXmma692AnOO2Q7ZCbRx96G4A6F5vQeV0cGvVZBiWNol4YL6eiEqq5h7Wcu7Xvr+Wft
         zw6y/hcbtf2FHnA28Gdj7OEJu9+7/H80TMf3mcL9f0G6G91J7ttPc8DTx0HyYMi/vCRK
         AARrxD9LY8wEAXYvgkxDbYVaKJodgRYV+oFN0Ue6qzq93Hn+s31PP5sZv0WFoVlHUjtE
         TTCw==
X-Gm-Message-State: AB4q+uGVjbfGdoxE4aTD+zT0sqqmxvFk3aI7YK6X1YdYlCuOWb3bqIJU
	NpXaBMFQYsTjP3YPbReDmyn01/IEOqHnkaJekwyG5g4+5+NFKeRHK4X6
X-Gm-Gg: AZFdTZfB3NsdF3jzSYcTxZPLfKEMIJfqy6cnnLwRMI8TW/vWq1RWu8jtQQSPyqvy5q6
	EFzWq2P9SViz7uSg8Wr6Xhs2eo68cRS2jb1tPPnKp6TAih8kThytAi0pilvtCKzolo6xjsG0AoX
	v2tvBPpVNOJmWKthu+kpzTyrZv/UUJ6AFBPMXioCk8jauVavW6r8P2hMvej6sZzhn4rCgrnrh7v
	gBmEmCUROTBJzaoUTyu+++dOPwJyTogVWLX2dWfJcAEf+V/CMCRUZXAgiwdkTv9xeqItMKUr3Gm
	l9kCOfzm/8u8DtywZEvRkBMB9DfAETOECe8Lx089n8+sj7rsAkNNhX2bdhKPOthN6uY2dURuLcG
	ZcRqfVoUpGmxX6EYhUbT154+3vN7qtSeTEe2DubpX/8amSxLpoHEQY6It/mp89RUsSG9Rzx9JFp
	w28sCgBgZTS+Hs3c+GsgbE6Lct0T8UNSUYLdE1YRZSt2VbtPOeXminYUhOi52/AJWB/7xHe32As
	bQWgN6yVagiHyPpOV9UyK8kBLybYGgyCtCXHZ9PUABx5hALpE74eSi2qUdWOHpO0gzk3tap/aXP
	gFhVdcBeO/X5WZm9NtsQE62SetqsJZgMW85qHkXIUqFaImC3LT3tr+dc3tOp/epLZGDgwHBQK3m
	GzeohSTCDKby3fcb9DLnSrCK8m7o=
X-Received: by 2002:a05:600c:1489:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdccf54b92mr224949295e9.7.1798321564675;
        Sat, 26 Dec 2026 13:46:04 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm25233775f8f.36.2026.12.26.13.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:46:04 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 01/13] wifi: rtw88: match RTW_PWR_CUT_ALL_MSK in rtw_sub_pwr_seq_parser
Date: Sat, 26 Dec 2026 22:45:52 +0100
Message-ID: <20261226214603.244693-1-alx.linux.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226214549.244656-1-alx.linux.dev@gmail.com>
References: <20261226214549.244656-1-alx.linux.dev@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Chips with cut_version >= 7 shift cut_version_to_mask() past u8 and yield
cut_mask == 0, causing !(cur_cmd->cut_mask & cut_mask) to skip all
power-sequence entries including RTW_PWR_CUT_ALL_MSK (0xff).

Match RTW_PWR_CUT_ALL_MSK explicitly so power sequences run cleanly on
chips with higher cut versions.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/mac.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/mac.c b/drivers/net/wireless/realtek/rtw88/mac.c
index eaa928bab240..13814a53fc3b 100644
--- a/drivers/net/wireless/realtek/rtw88/mac.c
+++ b/drivers/net/wireless/realtek/rtw88/mac.c
@@ -192,7 +192,8 @@ static int rtw_sub_pwr_seq_parser(struct rtw_dev *rtwdev, u8 intf_mask,
 
 	for (cur_cmd = cmd; cur_cmd->cmd != RTW_PWR_CMD_END; cur_cmd++) {
 		if (!(cur_cmd->intf_mask & intf_mask) ||
-		    !(cur_cmd->cut_mask & cut_mask))
+		    (cur_cmd->cut_mask != RTW_PWR_CUT_ALL_MSK &&
+		     !(cur_cmd->cut_mask & cut_mask)))
 			continue;
 
 		switch (cur_cmd->cmd) {
-- 
2.56.1

