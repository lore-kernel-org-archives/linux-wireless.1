Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803125;
	b=bEydNvxrn6utj2gzHhjX+c8JJoooQ6Xa3/H0Alr/5iEttMUdppjoKxEFOHOaJdvI1Pp3
	 +RheuzEq7gtwG8/o/wVujLgNNVm2tCUM5/1Xald5DwxHxJ/GKYkQc7Cg3zd5Qq+CcJ/U7
	 bPkcJcC6CzsP5jMepOXyMelIBvDbQXxCg7vFk3H5hd7GuLzN4vx1vIPdGWhoPYdGicMS+
	 +nc5isd2vdgsQUIj0r6KXPMBsF/5GTMqT4gh+QuZIzfLmRVeWz1esCCpLgFofZZgK182+
	 sdXfbPqKtiyp5dhK7rlkPCcnk/Zd24hvwesrX3bEmu4m0xN8qon+cRSW4/E9qgEhWbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5O8Bb0xzp/EJPTnF8xL8nRBvvRXZrWgmiNctTXHFwOY=;
	b=2Rs8A1nKWEEwGDTkVJzvDlejmoFhp1kpo3Z3JJOs8VDVvIiFcK+Tli+r/KhdaHfbzEt/
	 q43wmUYOiHi1dwBQjzOE23GFTHYLHMCmfjVhb3HTmFjFbU7xKYI/Y/Fv7mr6gO9ie1Pzf
	 11DwhUjmdCtDMzYEILgCpMhFolTRYXYksXRl3Cd/LOlLo5/h1PPGDwysSSVQBQ1AZScOx
	 kgf1kAlVqRXGlunXa/QI5DSiWq3l+n2u2Z1aVGYoyFsaTQmYC+GNfLkORKCzvUVbUGHpL
	 gFYLiOjL+Yfdet6Ie+6NCr3Sz+E06WU+6ceKx6qkGqPdZ6IGD+TmwosWQOfPfRDDGgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkKgDEUR;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10440606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 07:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10440606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkKgDEUR
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f041f88577so4597505ad.1
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 23:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803124; x=1797407924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5O8Bb0xzp/EJPTnF8xL8nRBvvRXZrWgmiNctTXHFwOY=;
        b=hkKgDEURfs426PIUwaIo/MUB3xfdveNSAqtLDQ4w9p7JXI/rL07CNmiY4c5PjkizHW
         0nhsCtpIj9UCeBN96fXtKHtzk0/U3MudtJgrD6hGn8hIU0yQomCUOX6EbJgRbjpVLBMm
         l9H7+xcXwCU+y4p1vLvROXAWPxQylwIS0ypreElC3zNMQsrh9d6rMlpW9lJW4sZxGq+r
         0Vx2htOewfgTZPNTN5pSoMeWBADzUJ5HTB1COJeseE1TLbE9HDyrWRI3Knc+MX9Yx+ES
         f3ihQrNKES5EFzxYK7GD00iRSc17AJAyjpUFNVG3hrmY2oIFArtASV8TYgjeNApjVfpI
         E0nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803124; x=1797407924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5O8Bb0xzp/EJPTnF8xL8nRBvvRXZrWgmiNctTXHFwOY=;
        b=Oq1clN2AxV0GO+5eUwxQCfitrkcIr7iBPjh+dPWsSww9KP01mONDduZIdTEGyXEdtk
         Lurh3+xBDMDSt4h8BeKVUOKXbKpy25mj0TQkElxK6vRqudO802/eNkXjY22p8fHTWKOb
         KnABfz1ENVH4THnOo80jsS9tzurDdVR0K+opdLfeeRrtnBYDXXtYo3l8r0Y9th9rG2Th
         /zfFXKfLrkz/F0kxhMA2TFTaLej0tjK/Pw4X7d2SkS9YHgNjt4c2RjRV1HvxviMQq3er
         qrcmbJAm3NPa9XPFFrSK5s6vgYUWORi3FXRRiDD91iYdH8ylSMIQzbGrsNk2fOMEjpQr
         ohxA==
X-Gm-Message-State: AB4q+uG3xubfpifePiTIzpGeFcqmyVQP9swdyBRGL6vuNK+tQUuSY1wF
	SprfmD4nzD84DCLYGgvT3cugph+qCguPGoQyhLRnaKgEoOE2F2t1S8mf5Y0wQ2CX
X-Gm-Gg: AZFdTZep6wjesaRddDKzdfUjiySXoZ1ZLkNfE37fPu4pItY1Tj9mqsiq5QKxrvbFOXi
	3Bj67Hw3JveNmsQbdDW2A/ZZgIe9v91H3MKv+x5iB/ddc6wSBbL4FOUQvfrbr8CIbvFp2vB3nRJ
	q2Iz6pFrA5KfWsyTQvaZmQN/UrMw4+Ih/NIo0NVTW5d5xNHW0UojPXQQUBdWq1kona0jgmyQUJA
	bTMl7smckneruPWqA/gQaD3/vgI/A6B2x/f7ezd9ntno3WUbEpqb/8srh1Koqh2ENGxFMTxfcoy
	sT7Yy8U/dyFh2AhoMmYXlOqTlO7HBZ4PJiGaJLbUB+IWxZDE8yRpfXA+GwI46eb+xAGB+PAueDN
	LeplcuYjkQIAv8pgDqzsLf+ytC71hfNg39zMegHiNcNrembI8IhJP55amoCMBdGr5pOl94T+nZG
	klQvWSWYrvJEquvC27pzxDCno6P2NIbVippGXyoB/THN28rwRhmvFOY61tDulHdJ4KAD92ARW/o
	/MPdXs07bisgkUQd0Fwfglm3zAGC1NttujqNriDvTVeLsH8QZeE2IqY2/UB00WdZTUEZaORHHa8
	WjzFfB4KeA2UfFZOkvtmJ5z2VQ==
X-Received: by 2002:a17:90b:55d0:b0:3b3:c45e:c715 with SMTP id 98e67ed59e1d1-3b86f361d8fmr2303122a91.50.1796803124178;
        Tue, 08 Dec 2026 23:58:44 -0800 (PST)
Received: from QTK5 ([2408:823d:e17:59e2:59c7:8b02:a0ac:c39a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8845fa45bsm1024679a91.7.2026.12.08.23.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:58:43 -0800 (PST)
From: =?utf-8?b?5L2V5pys5Y2O?= <a2321117678@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: Re: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line corruption on ARMv7
Date: Wed,  9 Dec 2026 15:58:28 +0800
Message-ID: <20261209075828.204629-1-a2321117678@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <39c1a0099bad4bdf8c63e7d19b54edc4@realtek.com>
References: <39c1a0099bad4bdf8c63e7d19b54edc4@realtek.com>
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

Thank you. I rebased the complete experimental diff onto rtw-next at
d366bccd01cd ("wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx").
The code changes are unchanged from the previous version, including the
removal of the comment you pointed out.

I compile-tested the revised diff for the ARM target with W=1. The
following configuration was enabled: CONFIG_RTL8192CU=m,
CONFIG_RTLWIFI=m, and CONFIG_RTLWIFI_USB=m. The rtlwifi objects and
rtl8192cu objects built successfully with arm-linux-gnueabihf-gcc-14; no
compiler warnings or errors were reported. With DWARF layout information,
struct rtl_usb_ctrl_data is 64 bytes in size and 64-byte aligned on this
ARM build.

I did not load this build or run a hardware test on rtw-next. The hardware
results previously reported were from the 6.12.28 OneCloud test.

Thank you.

---
diff --git a/drivers/net/wireless/realtek/rtlwifi/usb.c b/drivers/net/wireless/realtek/rtlwifi/usb.c
index 0048591c2..6a6d53f92 100644
--- a/drivers/net/wireless/realtek/rtlwifi/usb.c
+++ b/drivers/net/wireless/realtek/rtlwifi/usb.c
@@ -68,7 +68,7 @@ static u32 _usb_read_sync(struct rtl_priv *rtlpriv, u32 addr, u16 len)
 	spin_lock_irqsave(&rtlpriv->locks.usb_lock, flags);
 	if (++rtlpriv->usb_data_index >= RTL_USB_MAX_RX_COUNT)
 		rtlpriv->usb_data_index = 0;
-	data = &rtlpriv->usb_data[rtlpriv->usb_data_index];
+	data = &rtlpriv->usb_data[rtlpriv->usb_data_index].data;
 	spin_unlock_irqrestore(&rtlpriv->locks.usb_lock, flags);
 
 	wvalue = (u16)addr;
@@ -88,7 +88,7 @@ static void _usb_write_sync(struct rtl_priv *rtlpriv, u32 addr, u32 val, u16 len
 	spin_lock_irqsave(&rtlpriv->locks.usb_lock, flags);
 	if (++rtlpriv->usb_data_index >= RTL_USB_MAX_RX_COUNT)
 		rtlpriv->usb_data_index = 0;
-	data = &rtlpriv->usb_data[rtlpriv->usb_data_index];
+	data = &rtlpriv->usb_data[rtlpriv->usb_data_index].data;
 	spin_unlock_irqrestore(&rtlpriv->locks.usb_lock, flags);
 
 	wvalue = (u16)(addr & 0x0000ffff);
@@ -918,7 +918,7 @@ int rtl_usb_probe(struct usb_interface *intf,
 	}
 	rtlpriv = hw->priv;
 	rtlpriv->hw = hw;
-	rtlpriv->usb_data = kcalloc(RTL_USB_MAX_RX_COUNT, sizeof(u32),
+	rtlpriv->usb_data = kcalloc(RTL_USB_MAX_RX_COUNT, sizeof(*rtlpriv->usb_data),
 				    GFP_KERNEL);
 	if (!rtlpriv->usb_data) {
 		ieee80211_free_hw(hw);
diff --git a/drivers/net/wireless/realtek/rtlwifi/wifi.h b/drivers/net/wireless/realtek/rtlwifi/wifi.h
index 23697704f..70072feae 100644
--- a/drivers/net/wireless/realtek/rtlwifi/wifi.h
+++ b/drivers/net/wireless/realtek/rtlwifi/wifi.h
@@ -6,6 +6,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/cache.h>
 #include <linux/sched.h>
 #include <linux/firmware.h>
 #include <linux/etherdevice.h>
@@ -2654,6 +2655,10 @@ struct rtl_scan_list {
 	struct list_head list;	/* sort by age */
 };
 
+struct rtl_usb_ctrl_data {
+	__le32 data;
+} __aligned(ARCH_DMA_MINALIGN);
+
 struct rtl_priv {
 	struct ieee80211_hw *hw;
 	struct completion firmware_loading_complete;
@@ -2714,7 +2719,7 @@ struct rtl_priv {
 	u32 reg_a74;
 	bool reg_init;	/* true if regs saved */
 	bool bt_operation_on;
-	__le32 *usb_data;
+	struct rtl_usb_ctrl_data *usb_data;
 	int usb_data_index;
 	bool initialized;
 	bool enter_ps;	/* true when entering PS */
