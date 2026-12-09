Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797443;
	b=2Gh4OMEFalRGWA3qw3wVDxMMsg32yssKRt67zf3LF0t69DUQHXy4uBPIJOgt47vEuNBO
	 XQLDEmsGdAJlP71nPg8lF6Tnp9goyG+m1B9lNAJtbulOulVxH8S0+3JWMmgc1a5/fZjRi
	 Boz+UGynhiONOHAMDgy4YHvDZGCP3aUd4Igve05Hg9wbs5+HhfwiR5VVcRdeY5EOL/B/V
	 Lxjmnk5BLOpNQ5/45v/t3ddWljWgjrY4xdvw//RD9iQw28u5w+lofgL+gQ130tgyB7Waw
	 iy/U39JtqFJe8cBnA8RXVNRezrkp5SKGJ/c+VYhkWB7bISFQRBe36sCddDFs+bG0UTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pHDjfQpkOyJarjn7MaT55qpYtUXCiFG1hLn7xSUrDt0=;
	b=1MLjimWb3xwE7FcJZ1isRyMTO8NIEBfya4mH+9eDj11JMm0uKFRAZb0Z2gevbuvRZv68
	 VGyibjkF1eV4exysyEK9e9sbGAzDmUKHbnPF//4iwjcSJDeUwe/W60KihHKztzBsGT4mJ
	 PAOzIOvrRStnOQgNyS+ed1cZ4RGi8cPQNcSKo2kb8H9N5PGyHB0y8IbsvFFMKBy5oUSY0
	 MSActiae026Fcm/MAaYY3IJURBg4WOLY/Qez8woorrEszyfYBdyvR+xFbQ050eb7VbsNG
	 F1iB/deOfSePLvvjM2M+aSoqgbDkcW9DYJsqJ1B/2w4cTvf6ylMe5jh27Kspy8scMYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q46659yt;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA5F606A336
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 06:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA5F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q46659yt
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so281529b3a.0
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 22:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796797442; x=1797402242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pHDjfQpkOyJarjn7MaT55qpYtUXCiFG1hLn7xSUrDt0=;
        b=q46659ytkKwLeJg+8njGdI+uLAHaDZoCKab7c1mMOrZEvhxSOUwfy11RExtG/ENNho
         6CiKvWup6NOX73EpaDj2fuhQbvf+QDCbMhueiE39/CrPBsurnFYc//xIXEPcXeuz2gSb
         QQ8EqaAmV5+t86shhc8mWsAbWh3/W2lfZ5aa3JqPlPV+HiMvm337Q4Gu+/Bgx5e35Pc6
         f8cyvsnEsargE2qhveskUkjftbqjI4rVptjVWyPZs0qgNDfORz8X9QkYCds2/clKBiWB
         A7n2a1VD7V8plJeHhnmIhjVgTZ31QG4grdmMvrZnZ28lTAEIEG1/UTpP7SzzOaPOMQFg
         uC0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797442; x=1797402242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pHDjfQpkOyJarjn7MaT55qpYtUXCiFG1hLn7xSUrDt0=;
        b=YTi7ZzkA3GG706xDKV+sd/FxDidfxqRo6ONsOzDOlkFnHtjDzfBIeMeIillM9JBSsG
         JmkaK6g+1j1QVUhsnUROKghXxhx/Z7nC+d1ZZK91WW1DROpIL+VmpXAAYMzuEtQ1bsCM
         LihsCpoleVToStddhAGUZW7ADxMtBq3A2eksYfOgag2fkFiplOedEurpdwjxANFvsLZc
         yKNXoqqPpULaj1YQSOf21Q+AH1A4H/8fzoZ5HzOd/usKvlCbdGSaSxrpfT9t6v2lJ1/t
         hmqqGUwTHj98MthEEPYyTNqKV8UhHd2MuLxqHzuWgxGec0dDZwOsu2okY5Q8qs0zD7Xw
         1UKw==
X-Gm-Message-State: AB4q+uFcdMIQSBKHZC6gtcH+005lcJ/EdNuDCj82tI/FALkJlNUzXRYx
	9T2TP51LtRe9pRZ5r7SR2F3LjeWy21Ex0jNrWUO1zeBO/TmgUciVXJxT
X-Gm-Gg: AZFdTZfq9YSZwg6JqikASKVkpQFDQWENopLv+z5Omj1VA4iXznRxCikFkf3i13aBfOa
	iDGf9gWCo4dDkX1adQn02t/NtSXpjBPZhEW8obhn69Mlk3wqouVxbJmQrvquBiYEiIWGYVml+kv
	WXfC0JKzReUY2DPTAJlYeBVuNrTRowXtNvIjpp88f2mmTxJ3NhmZ0W2caWbq9VImTLZTf374g2c
	AspBX/BAnFV6us8HJSSDsUlYOKl7TwVba00YbjGLSv/b+NvXwduLek/QUKSF37ChEFRqHVnwXfY
	yYvkU5bUAoHj5urX1Ss3RxCilkjsMuVUWUoAW8zJlTNFFWSJTJgpykSfosOKz9ohzrT4kDleaqW
	8e2wvEj3idjIlXm4RX2Kt4zLtaFAtFs5pD17h6vHjIwyDvj1H9R0yEsqOW9B7NIY/k3rLtyTeb3
	gDCJXh2J4RC+mbwLSTDrJe+PxZJfPZilQFpmU26i1QGKUEEUgbUwErM6klcGYQgvws5vzX+B4QO
	5xeCH2C3AcH3YTdU9ohrDRzR/ujfV1Jt038N7PXMtUqDyB6JX4mZ1mh1jK8GkE7ZVln+xp/DcK3
	p2r8sydPWyR2PG6Fkk/kdyNB3vBYiO5UxRNjdvFSGNCBFRU=
X-Received: by 2002:a05:6a00:8d0:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e4ff5e0759mr2218730b3a.33.1796797442046;
        Tue, 08 Dec 2026 22:24:02 -0800 (PST)
Received: from QTK5 ([2408:823d:e17:59e2:59c7:8b02:a0ac:c39a])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm988305b3a.0.2026.12.08.22.23.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:24:01 -0800 (PST)
From: =?utf-8?b?5L2V5pys5Y2O?= <a2321117678@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: Re: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line corruption on ARMv7
Date: Wed,  9 Dec 2026 14:23:48 +0800
Message-ID: <20261209062348.190322-1-a2321117678@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <409a05d19f00469ebf8cbedc644345eb@realtek.com>
References: <409a05d19f00469ebf8cbedc644345eb@realtek.com>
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

Hi Ping-Ke,

Agreed, I have removed the comment. The updated complete diff against
v6.12.28 is included below. There are no functional changes from the
version I sent earlier.

Thank you.

---
--- a/drivers/net/wireless/realtek/rtlwifi/usb.c
+++ b/drivers/net/wireless/realtek/rtlwifi/usb.c
@@ -68,7 +68,7 @@
 	spin_lock_irqsave(&rtlpriv->locks.usb_lock, flags);
 	if (++rtlpriv->usb_data_index >= RTL_USB_MAX_RX_COUNT)
 		rtlpriv->usb_data_index = 0;
-	data = &rtlpriv->usb_data[rtlpriv->usb_data_index];
+	data = &rtlpriv->usb_data[rtlpriv->usb_data_index].data;
 	spin_unlock_irqrestore(&rtlpriv->locks.usb_lock, flags);
 
 	wvalue = (u16)addr;
@@ -88,7 +88,7 @@
 	spin_lock_irqsave(&rtlpriv->locks.usb_lock, flags);
 	if (++rtlpriv->usb_data_index >= RTL_USB_MAX_RX_COUNT)
 		rtlpriv->usb_data_index = 0;
-	data = &rtlpriv->usb_data[rtlpriv->usb_data_index];
+	data = &rtlpriv->usb_data[rtlpriv->usb_data_index].data;
 	spin_unlock_irqrestore(&rtlpriv->locks.usb_lock, flags);
 
 	wvalue = (u16)(addr & 0x0000ffff);
@@ -966,7 +966,7 @@
 	}
 	rtlpriv = hw->priv;
 	rtlpriv->hw = hw;
-	rtlpriv->usb_data = kcalloc(RTL_USB_MAX_RX_COUNT, sizeof(u32),
+	rtlpriv->usb_data = kcalloc(RTL_USB_MAX_RX_COUNT, sizeof(*rtlpriv->usb_data),
 				    GFP_KERNEL);
 	if (!rtlpriv->usb_data) {
 		ieee80211_free_hw(hw);
--- a/drivers/net/wireless/realtek/rtlwifi/wifi.h
+++ b/drivers/net/wireless/realtek/rtlwifi/wifi.h
@@ -6,6 +6,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/cache.h>
 #include <linux/sched.h>
 #include <linux/firmware.h>
 #include <linux/etherdevice.h>
@@ -2654,6 +2655,10 @@
 	struct list_head list;	/* sort by age */
 };
 
+struct rtl_usb_ctrl_data {
+	__le32 data;
+} __aligned(ARCH_DMA_MINALIGN);
+
 struct rtl_priv {
 	struct ieee80211_hw *hw;
 	struct completion firmware_loading_complete;
@@ -2714,7 +2719,7 @@
 	u32 reg_a74;
 	bool reg_init;	/* true if regs saved */
 	bool bt_operation_on;
-	__le32 *usb_data;
+	struct rtl_usb_ctrl_data *usb_data;
 	int usb_data_index;
 	bool initialized;
 	bool enter_ps;	/* true when entering PS */
