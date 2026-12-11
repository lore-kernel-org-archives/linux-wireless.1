Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981354;
	b=WLmVCZw60FwHQZ+nqX++xljww8vOqRueo8036bsivXW9dSMVmDIHkTFtqVzzvrHkCjHe
	 ccTQ4FnM7KxkIYH4Cp+XYYhH50iILFtmjJ5GOzBFVqxqoCPl6LtbENKVOxzZomoYKVC0M
	 bqhGC7d0ov19nFeGZuzY9o/cnSsmClNFZ0nbwjvI0zPbgWR5cr//RP6mKl3ptCmF+iRDf
	 yOkdMqkaUre86mqK3dlCf6gvPjsb11cuIdxN1V8G9BEPxbVE8wcAAlbXa73srxKIXHJsS
	 wkbH6MchIAant6g513RJffB1lR2YXJWTiBkbMlKaByfdgmhj1zefeijrjDdCvPgBFiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lzZ6obM73TqwvrQmtQoyEGqcCLZ1PiV4WL4yJPuGCp8=;
	b=BPoj4dANbBk7lULmkoeBfKcYUzzHcO+mqKlPF2Gmx9hYw2dnm/e5q6MqDRgxbrp2DX2+
	 I1venXxteYctZZxrwtqNmwmvA66mwNP1VALdYtWS2dXrL9tOwdoffj6uMTDG+S712NMzv
	 sFf/MYk5LtOBNwddYncwzsRImDas3AX5bEtklzRmKXBw6uUP8OFLTc4p1kLMf6JbRcEJw
	 HwOK+9W0gGJetVkMI9lcNbW/lTGjR7bSwRVEPlc8hKLW4qK3xovn6ljt4f66M44/zT9Xs
	 cC0OII3usfkK6rVbSAkbW6qCm5UTNoeYrfYeJRUaHgY3Z+iu9XzyYSKts7Bmys6V6yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WXGGG/j+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F37460A2618
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 09:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F37460A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXGGG/j+
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso207971fac.2
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:29:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981352; cv=none;
        d=google.com; s=arc-20260327;
        b=Di4SE6wc+Xc6taG9s57gDuyqa0tjxe2iOzmcuONUmjOXE1muTAqwwinn+zbvp0Bypa
         8U03mcr0NNRK111OVF9fzfGuJdvjsG64Vu4UvUe/gv4BSJvhkcuDNiFq3MQK5e0C7oYW
         xsILnyUGNr9dfjqeWM7EXrxIWkAHvVCCGLXl56i2APbCZQLdRoLT4grRCnfOAxuxIl5d
         tshsc4yv0vYPq9+EUMgzvdBh4fy9jEPpCYdAWgdn7iUElXSSPn1XWZUfR7cNgmYpmWp8
         hzoQdbqX7X99DYU0Uo84wqhWECy0UQ9fWJSN2hu7YfmHkW9ryyZ+1ipSf/HJHFeBnp5F
         rPZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lzZ6obM73TqwvrQmtQoyEGqcCLZ1PiV4WL4yJPuGCp8=;
        fh=BSOt9/g59z4YCndMXdHoCqYnaOCOftIop8Ul3+13f7I=;
        b=se1N5MnCO1AMbq2YfZ0xPhvepZcD4KbASwnzBoVbl5Jxk9TyH5U6T1+eHSd+nYjYRh
         yx1kFPBEQuSsujqoMQ4F9/c/8T/TrgPMyC65ZLCRIkfl7uTDhLQ4yDFyHUTsfL61moV0
         hA28FF1EnSasGH6QtD9GK68weuNJ85bEP5vrciSVji0TZXu8Z0S+T5SSrs16iNDkElOJ
         eXbOH9tgO3TN6bPozOgVIrR5pzPnkf58nD8OwvkygBuJQYPbAuJWs5n0Y7icM6wbq2HW
         biuF96hd0mE+2808R1nBQqIP824VME8KTokwk8CzhYSq4dylkg/GyNmjxXYi3UtG+Fcm
         PYNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981352; x=1797586152; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lzZ6obM73TqwvrQmtQoyEGqcCLZ1PiV4WL4yJPuGCp8=;
        b=WXGGG/j+l3PdOBOv5JrbqGjRRs2H/7wUU7S6Gi8YPG/UO3JioL1/oFqNF7wcBjAjKD
         ZGtMXT8e7stmEx+1XHE5dpI7HGoV1vSaAydqqNZGHrOYWnYkei+scsGlKeFd/feaGC1G
         FxFMSjCexbT1pJtGWOjqc8cHO2MKqzI6gl0+gIYrVLmvbBBihgEOXl9ErDb6YSIQb1Af
         1dKRIlF9AD4gpqUE+DAWZ2siEwdt39trzlxLmhIw3qHaApUOpyl6/HYjxmWeD7RcBatY
         rX2JNRXuVLcfIkVke/NEaZ5EjtyxaHk2S4Ey+unm+fxYnXnwWmjtWQQKL0Fb/e8AlzAl
         9isw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981352; x=1797586152;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lzZ6obM73TqwvrQmtQoyEGqcCLZ1PiV4WL4yJPuGCp8=;
        b=ZnzajyyFHFpdkUuKJK03BXkIO+k+a3kNJno/7OBw332jsv9MDniUSM2S11vdMqSyK8
         wAvujJX5G/9kVG9YeBvHPoT5X2TjLuZ7TtxhnHCAS1C/aU/u7FJpfAzpZVInDV84AEnk
         /MJ5nE7gpKxByqRTGN8Bwv5QLHIFGm38Oa+YVNEEzZ8dsrpK+EfoLy1R8mRsGHDc401f
         Ax7OUv/4uBlGtm7ve8WKFuZo5APvS4kEz75touyuK3a103LN8PhNRK75FPWp92JI3ZZR
         c7fjYccZXrIYBwv65kSoXuz4um/dn8rBDnbOneRKLkU/pdC51PHJh8bAbIiuaQFGfveD
         ZCtA==
X-Gm-Message-State: AB4q+uH4szZRtADzR1ekSdGLzxxyKr8uphKZHb4MaU+7e3JpimkMYZH2
	5GdvpzyDf80gOouL4B2Bqi2ISCVrFB739jfpMEzOle3pqXXc4Au2jV45Pph02cS54nZF9vk8gF3
	nWwaEoLT9xhlUM3Nl449YRKkcM+he0S8=
X-Gm-Gg: AZFdTZePaBkjEAvVLb1arLdk4j3OyJBJgF7Cgr0KLfRvHSB7tYhMiFuSg4s6FYOGfvQ
	nRhfyG+xbEosNYTycM3Gy96ABnBU0UtJGBnK1tcaPOdye3yhrmPwLkPDPt+nMQ2ci2n5E2fQR5T
	2opkZTXSngmKcxhz6ryyC7GkQQ3kJVUzsxbHHjVRxvZqCPHiQ3NQM5p4RZWxI5gOV2bx9ZcLNL1
	7LFmAu2KswAwHXerXXguhHladG1ISgA9/SjM21/vVkRh4+z8FQ/MTE5My3GMH35A+vlPuMLGp7Z
	7zGZL8URhnhiXCZ+z5tQCaK0w3u/kdmuFSqrBFy4V5rzsbJIegzZPnnFqsHCyP7KbEggUi+qFai
	m+PKW5DNBYRg03UMpxNNeIeESOK5YNEwA6Qa3mEVqJ/EKhr7jIRxfSEFbIoisyxqWfeQL4N1qT7
	LSEvCvoAjCUzWGRsYV8IjsNBQbYTvz3M7KJZVbSb5EomfmLPE=
X-Received: by 2002:a05:6870:b0b:b0:47c:2737:edd0 with SMTP id
 586e51a60fabf-4fabd48370emr1746247fac.1.1796981352213; Fri, 11 Dec 2026
 01:29:12 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com> <eeb68de2-5136-4269-ae20-98c34f9e01ac@gmail.com>
In-Reply-To: <eeb68de2-5136-4269-ae20-98c34f9e01ac@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Fri, 11 Dec 2026 01:28:35 -0800
X-Gm-Features: Aa3M54qXDRXqxMVqFtqaea_CPy5Nyd90DZn6tepbt6ZmDMNXv0V0mE8OnPLAmPE
Message-ID: <CABOQOSVPkAzA1svP_FjMkH-W=ZZ26pwqHfVXanKb4KHTYck3yA@mail.gmail.com>
Subject: Re: [PATCH rtw-next 2/5] wifi: rtw88: wow: Add firmware status check
 for 8051 chips
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, Ping-Ke Shih <pkshih@realtek.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 01:27, Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
>
> This is necessary to support Wowlan with the 8051 chips. They use a
> different register to check if Wowlan got enabled successfully.
>
> Tested with magic packet and disconnection with RTL8821AE, RTL8812AE,
> and RTL8811AU.
>
> Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
> ---
>  drivers/net/wireless/realtek/rtw88/reg.h |  1 +
>  drivers/net/wireless/realtek/rtw88/wow.c | 27 +++++++++++++++++++++++-
>  2 files changed, 27 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
> index fc717ff603e3..d73216f31e43 100644
> --- a/drivers/net/wireless/realtek/rtw88/reg.h
> +++ b/drivers/net/wireless/realtek/rtw88/reg.h
> @@ -574,6 +574,7 @@
>  #define BIT_RFMOD_80M          BIT(8)
>  #define BIT_RFMOD_40M          BIT(7)
>  #define REG_WMAC_TRXPTCL_CTL_H 0x066C
> +#define REG_WOW_CTRL           0x0690
>  #define REG_WKFMCAM_CMD                0x0698
>  #define BIT_WKFCAM_POLLING_V1  BIT(31)
>  #define BIT_WKFCAM_CLR_V1      BIT(30)
> diff --git a/drivers/net/wireless/realtek/rtw88/wow.c b/drivers/net/wireless/realtek/rtw88/wow.c
> index 9de9144e7e04..5df94ce047f8 100644
> --- a/drivers/net/wireless/realtek/rtw88/wow.c
> +++ b/drivers/net/wireless/realtek/rtw88/wow.c
> @@ -309,7 +309,7 @@ static void rtw_wow_rx_dma_start(struct rtw_dev *rtwdev)
>         rtw_write32_clr(rtwdev, REG_RXPKT_NUM, BIT_RW_RELEASE);
>  }
>
> -static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
> +static int __rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
>  {
>         int ret;
>         u8 check;
> @@ -342,6 +342,31 @@ static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
>         return -EBUSY;
>  }
>
> +static int __rtw_wow_check_fw_status_legacy(struct rtw_dev *rtwdev, bool wow_enable)
> +{
> +       u8 status;
> +       int ret;
> +
> +       ret = read_poll_timeout(rtw_read8_mask, status, status == wow_enable,
> +                               20000, 500000, false,
> +                               rtwdev, REG_WOW_CTRL, BIT(1));
Good to name BIT(1), BIT_WOW_ENABLED?
> +       if (ret) {
> +               rtw_err(rtwdev, "failed to check wow status %s\n",
> +                       wow_enable ? "enabled" : "disabled");
> +               return -EBUSY;
> +       }
> +
> +       return 0;
> +}
> +
> +static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
> +{
> +       if (rtw_chip_wcpu_3081(rtwdev))
> +               return __rtw_wow_check_fw_status(rtwdev, wow_enable);
> +
> +       return __rtw_wow_check_fw_status_legacy(rtwdev, wow_enable);
> +}
> +
>  static void rtw_wow_fw_security_type_iter(struct ieee80211_hw *hw,
>                                           struct ieee80211_vif *vif,
>                                           struct ieee80211_sta *sta,
> --
> 2.56.1
>
>
