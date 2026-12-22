Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941000;
	b=koS34YVDudtVGEQBV38/TnAY+th+TQ6XcORoT+4+zWPPWpNw+ylXIKHE99KIllW4P8Ul
	 MS8B8xlR1OaJQc9uEQeEEilbxPf6AlDsz6WSvhq/Gr0G8fYSoN4UUcjlVZP+q15TKRgQK
	 +vyRO2D2O1MTTdoa27iCi9DWV02td+jHGkr7hH6NdaLkpFCmBopSSOHG0m65r3LPokDXd
	 HDD6TllZkM4OlZssnWqYmWzafDq/dAigR5s/gPfdnsQ8GR9ZwU/E9q5VK+wQQ7S5KBJYa
	 0ZxLBVe4ZFiC5t4YwddP7/LaHwLaGcjmiZZtdUgexPC7pMo/+cbThWwRMp0SjDOB1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941000;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UplvzgZVMHT+5M7uIWgUveH457Rh8A1H8446YO5emgk=;
	b=MhrqANOibAMwZ6e+W2KVtCyW5BQn8MLnh7klx91YiojueAKy6Y9erctk4mXHD9UCjdbg
	 6RFM9CoAtqtM/9DVPXooxaERvQwqvGsLXUeaysjKFyRUCXNASooFkYghWQuwhD80MYs/A
	 rgawiBjqNZ7DYejdjP2quyJoP18qp5RPXOtxpa7AQDp7A39jE2MsQBrsyOU3AqkAYErkK
	 jzVG1JG9PV25h8dZsJzdyw1vryvNdAIfRkuJAhl3a1yjfEjgxUwhJJpCl+iPhBC5Ctk1C
	 1ToHPoO+3OhI/WxUERwJGk0ZMAFdAbLDw6PCVNxvNpnZFdONsf3G5mA5cNJspEkde+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JeSgVvmL;
	arc=none smtp.remote-ip=91.218.175.199
Received: from mta0.migadu.com (out-199.mta0.migadu.com [91.218.175.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B13606A334
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B13606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JeSgVvmL
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tJhNMIkyns8JM9cAagV3e28aQPckTqSVtxLnsQ/dziE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797940997; v=1; x=1798545797;
 b=JeSgVvmLaJLQyyWGblkh/1Pfr9eCHTKmwJFqp9YKWqivePvwej7wdfwguOTqBHTfmqqe2b/B
 TXczI08cYSM34feXlLJx7N1kkZcdTURto9GAuXToMVcV6sFeAfrXQ0oZCd/I+3bpcOTYGF1pXkP
 9SQCLNpawC93qsh/+3UYxmok=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2626be19894a1efe;
	Tue, 22 Dec 2026 12:03:17 +0000
X-Mizu-Trace-ID: 2626be19894a1efe
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Martin <martin@rfdeck.de>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	noliox <noliox@proton.me>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Hans Ulli Kroll <linux@ulli-kroll.de>,
	neo_jou <neo_jou@realtek.com>,
	Kalle Valo <kvalo@kernel.org>
Subject: Re: [PATCH rtw-next] wifi: rtw88: usb: do not return stale data from a failed register read
Date: Tue, 22 Dec 2026 13:03:07 +0100
Message-ID: <20261222120307.70290-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221212500.297849-1-martin@rfdeck.de>
References: <20261221212500.297849-1-martin@rfdeck.de>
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

Hi Martin,

Thanks for looking into this. Two comments below.

On December 21, 2026 22:25:00 +0100, Martin <martin@rfdeck.de> wrote:

[ ... ]

> diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
> index caf0a303f54e..d08247c43cd0 100644
> --- a/drivers/net/wireless/realtek/rtw88/usb.c
> +++ b/drivers/net/wireless/realtek/rtw88/usb.c
> @@ -87,11 +87,13 @@ static u32 rtw_usb_read(struct rtw_dev *rtwdev, u32 addr, u16 len)
>  	spin_unlock_irqrestore(&rtwusb->usb_lock, flags);
>
>  	data = &rtwusb->usb_data[idx];
> +	/* A failed or short read must not return what the slot held before */
> +	*data = 0;

On RTL8822CU, a failed read of REG_STAT_RPT can now leave
rtw8822c_dpk_cal_gs() storing a zero gain. A bit further down,
rtw8822c_dpk_cal_coef1() divides by it.

	i_scaling = 0x16c00 / dpk_info->dpk_gs[path];

This can happen when connecting to an AP. I think DPK needs to handle
a zero gain first, since this was already possible before the patch.
I can send a fix for it, or you can if you prefer.

>
>  	ret = usb_control_msg(udev, usb_rcvctrlpipe(udev, 0),
>  			      RTW_USB_CMD_REQ, RTW_USB_CMD_READ, addr,
>  			      RTW_USB_VENQT_CMD_IDX, data, len, 1000);
> -	if (ret < 0 && ret != -ENODEV &&
> +	if (ret != len && ret != -ENODEV &&
>  	    !test_bit(RTW_FLAG_SWITCHING_USB_MODE, rtwdev->flags) &&
>  	    count++ < 4)
>  		rtw_err(rtwdev, "read register 0x%x failed with %d\n",

If a failed read of REG_LED_CFG returns zero, rtw8822b_led_set() will
still try to write 0 or BIT_LED2_SV. A successful write would also clear
the LED1 mode and BIT_DPDT_WL_SEL. A short read can still leave the
caller with incomplete data.

I think your suggestion in the earlier thread to let the caller skip
the write on a failed read makes sense here.

https://lore.kernel.org/linux-wireless/20261215192515.Horde.Bhikivmhl86LIbo7zkHaOYB@mail.your-server.de/

Best regards,
Luka Gejak
