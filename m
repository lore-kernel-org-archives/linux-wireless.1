Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982007;
	b=f67ERzgIqSL6MmOkAz1fO523oNhT1IJBYbo14KiAwImhHM4GHbyH5O7yKD4IxgVDJw3z
	 mI2BOwIW7tjkBAzK/wAel3lrG9ZTq357ciNWMtW0bJI5N2QemWGT1zFIqSq45RMSSeG2/
	 7KTj7fZ03Yprp0I7jp0nIVIvDAxV83b/mAh2kAZS2NQdwAWY0FZa9LpFJoqfX6gF+kU/7
	 /CjBu+TLpA/DWoeX1XHAbtK+Q/jEO4cqkR1aR/Qd1gjWf4urYODVV8eIvlXUpyY8S5/Y8
	 8vBnylppCmGAmNaP3MwkdbLFWJnuLpug0H91WH1sP8MhXgtjfuGSHBigHADP6QVwqKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=GkPzOJ2fFvYikkWcUaqod5/CrgIoJrlxG8LuJWiO/zM=;
	b=J1BjTZBFJuFBCvlk1WAe4ZGkKGeuDaqYJVkma5sAwF2s8wZvkoVDvlpQEb2QpqsfYyV3
	 mLRwjfd3bzsDPSfORjZJZf2OERdJ+0YYDsj0esJQEyA7qZDHRitQux8iH2doRkXiXHor3
	 evVKJfHjVIf3KNnfPK+951ASfKvUAxc9TNH1F8ZMGBE9CYwH57kJhsLodrgBV4UEDM0J1
	 JTLGVflAk9yrFZGtkw9j7gIIsGUTxjUzEVLL6YDRlmU6yIwIUD68Rc5g2rvlxBqaomEqf
	 aQkRJH186zQIuynuoic/BKuH7EyQd9ylPXL3avnFM2fNLmsgsYjgqdKznFE9ofvko3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEku2zfo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CBB606A32F
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 09:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CBB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEku2zfo
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-70bf1671c21so270564eaf.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:40:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796982004; cv=none;
        d=google.com; s=arc-20260327;
        b=AZwVb/GhRcbc+MBaVNTTyujEnHsJBhn2Pp8LGjVFq9RSbpT681QGHP3JA8H7CDNHc8
         ITdu/BOXZPoUx+C0fUCSBl62D0dKfOc4H/PmMy6tDO+V/BoStcn6OIW+3q+RNItz6Ac3
         SlEpBhoMt6NeaqCozz3Wi9SxQQDB4UX3enwsVLlva4yLlRLZ1rSzmtplTDpFNgqQ2Rt0
         kpq/0kRMG9xi+9ttw1K3qIHd5s2KibyUqT9K2GNoRpRnz/oRUO34K1vZL8B7y4r6oYUI
         yUM+PbQlnwIzMnc8glmVjXok+RHu0lfRYqgrOyvwRgFRPLKF2aqzusnIOmtrCqoTmeJq
         upLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GkPzOJ2fFvYikkWcUaqod5/CrgIoJrlxG8LuJWiO/zM=;
        fh=BSOt9/g59z4YCndMXdHoCqYnaOCOftIop8Ul3+13f7I=;
        b=VB1EO+kdUcWL2YkbFIFcn0RvlEuxSK2/5iVVn2i4WIUCzPTs4B73rsGubOBFDTdEUG
         KdQ7B48V9k2bLhMUQGsKg4m2zii9j3hXM8S+yj0rIQkHoMPHQsknYJ8AuzpiQFu0S4/Q
         cFhWYxdtxMwGld4mU9z4Rl7+OTwAMZIT9UKSjr+4AweeO5WZXxr9nNruoaiZqwDHl5Bl
         qnfKY6vbmV0Mg9DGqWrAH5YGRiE7MotpeIXk5vcoCVjOn2MxqSQH2qAYqWE/E9pUgAUt
         66ZFueuYffbOp5Ml90sReMVa9nZ6qx6cSMRQB/7KfD2m4rOjE6GPCOIMTvJisfQP8d/R
         CK7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982004; x=1797586804; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkPzOJ2fFvYikkWcUaqod5/CrgIoJrlxG8LuJWiO/zM=;
        b=CEku2zfoJnU3OYFlWH2gmPaXgj7HOYQ86HhSLQ89RHqWlVg7Aulmizr9aNhXpiOPHs
         4wAlM2+3QFp0HHhHa2MsF4HEAx9uJ02V2sTlPhw9efztun+5s7EqFuj8sLtODkYGdFJm
         hvo4Qnz5VzHSniPEeWtpeh8K99INJDmBpT3wZ1mPNbnhu51eyaHb8JgaL0x04YjcQAGc
         IjWX04/UjAxZXWyCGIiPBz/mBjr/MZpXzanMi7aywjrZWFOfeze5PSnuDEChfRO3g+o9
         bumyuDyk4/uEebB22QEbXXzNAPyurLQaOtzpEhaYFjVDWNEco/l0fQK2y4OhVYyog2L2
         gnnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982004; x=1797586804;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GkPzOJ2fFvYikkWcUaqod5/CrgIoJrlxG8LuJWiO/zM=;
        b=AQPmwEPIhy+arP59sb6mQWDudq9k8lONtukhxy20smQzxdF4tD9sDWxEXq6BmNjj6J
         xgU18RmRjgu0uFVKwaqjoR4yLqVv8sgvPNuj/Jr1QqFJLf4HzZuj+d1Yrm9lq8WAaGhu
         Lkw+cBNdTWSE864ywpUIeBdg0hGcE52e3XfI0hriVNyuiZyQFDY16pd8AEY87CtMQEw1
         LW5//Bg0R1ZgjOW92VL+n3yqrNQ1Ht8uoSdTN2kROrLjpdxkGaV94cBglIJaUT4bzZNw
         c6N5J83i5MOsWvMSdW0Wqk1upXhNyHml2zwbNKEwkNP8CwjxamoDPjMV4BoSOg/3UTlv
         wYNg==
X-Gm-Message-State: APuU4Z8E5r7BjG076Om3y7Ukqt25N2hBUBKWCGBfC3grfQjrvK5Q2rHy
	re1b95MZlulRmxOoXqj2/ZnVCxhhtgxexeSZ60LAe0+l4aeX9AH2LGgTIs1VZYsvMhkfvXNUYwT
	+yEUh678Q/Jvi41tKb1mSiTAajIceg4PFe0RezPM=
X-Gm-Gg: AZFdTZd/CXm3/MtENZ5+SHrGn50vYApA4wFNbjnKs6TsEqyByBPwEl1VhfwmdsONbOJ
	SX/PbniKVFARiYkyYfGyIvVTR7J3v+X4RdEa/cqUOYBdFXN0AMwV628sovYmBkb5k6m29Axm3WY
	M3uALyMLejNCYYTHK5mYxjV+O3Nnh2K77rrpo0wTxXNn0XTYsP5egId4IAJnL+//JQpxvDxUqX7
	gUZteyl9i93ZdsgeQorGhJ/pCRKEmVzgIuOqMXSla6VZgCLvZC3GqXxG8UBFlBMDasVDTjtYLF1
	0ne0RAog2nTt2buvv0edOl+dad2Z9dUoMU/NQdnCd1yhMqZZrS0+vkxR7jgDW9lwnjD8XWnpICD
	vsGeEWCX1blFBO6iKwf+gI02B9tpMPnrmVzGLNBmdofgt+SSx/XQzX3RPHe1HNCaDtPpxomQYnC
	PygR4bixc1r128n+cjJTWzbbHyEmRSB1Rht8qjB/DchpAx9YQ=
X-Received: by 2002:a05:6820:610:b0:71a:ff0f:4ea7 with SMTP id
 006d021491bc7-71c4ceb390bmr1559835eaf.29.1796982004298; Fri, 11 Dec 2026
 01:40:04 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com> <79fdfdc5-d97a-4d41-abe8-74cb85249ee1@gmail.com>
In-Reply-To: <79fdfdc5-d97a-4d41-abe8-74cb85249ee1@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Fri, 11 Dec 2026 01:39:28 -0800
X-Gm-Features: Aa3M54ozo-zZNzPsEJzGr2O98HVFZFiss_tpJ8KABxdpAzEmAGMBUNrFG5sCtAk
Message-ID: <CABOQOSVOsGzHYQMdpAF22fyNhpFDi-W_dN-JAooB4C-PWGsJmQ@mail.gmail.com>
Subject: Re: [PATCH rtw-next 3/5] wifi: rtw88: wow: Support pattern matching
 with 8051 chips
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, Ping-Ke Shih <pkshih@realtek.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 01:27, Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
>
> 8051 chips need different code to write and clear the patterns.
>
> Tested with RTL8821AE, RTL8812AE, and RTL8811AU:
>
> iw phy0 wowlan enable magic-packet patterns
> 88:21:AE:AD:DR:ES:-:-:-:-:-:-:08:00:45:-:-:-:-:-:-:-:-:01:-:-:-:-:-:-:c0:a8:01:32
>
> Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
> ---
>  drivers/net/wireless/realtek/rtw88/reg.h |   6 +
>  drivers/net/wireless/realtek/rtw88/wow.c | 148 ++++++++++++++++++++++-
>  2 files changed, 152 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
> index d73216f31e43..554858085a4c 100644
> --- a/drivers/net/wireless/realtek/rtw88/reg.h
> +++ b/drivers/net/wireless/realtek/rtw88/reg.h
> @@ -239,6 +239,9 @@
>  #define PBP_256                        0x2
>  #define PBP_512                        0x3
>  #define PBP_1024               0x4
> +#define REG_PKT_BUFF_ACCESS_CTRL       0x0106
> +#define RXPKT_BUF_SELECT       0xA5
> +#define DISABLE_TRXPKT_BUF_ACCESS      0x0
>
>  #define BIT_SHIFT_TXDMA_VOQ_MAP        4
>  #define BIT_MASK_TXDMA_VOQ_MAP 0x3
> @@ -296,6 +299,9 @@
>  #define BIT_FS_H2CCMD_INT      BIT(4)
>  #define BIT_FS_HRCV_INT                BIT(5)
>  #define REG_PKTBUF_DBG_CTRL    0x0140
> +#define REG_RXPKTBUF_CTRL      0x0142
> +#define REG_PKTBUF_DBG_DATA_L  0x0144
> +#define REG_PKTBUF_DBG_DATA_H  0x0148
>  #define REG_C2HEVT             0x01A0
>  #define REG_MCUTST_1           0x01C0
>  #define REG_MCUTST_II          0x01C4
> diff --git a/drivers/net/wireless/realtek/rtw88/wow.c b/drivers/net/wireless/realtek/rtw88/wow.c
> index 5df94ce047f8..fc9240412d0e 100644
> --- a/drivers/net/wireless/realtek/rtw88/wow.c
> +++ b/drivers/net/wireless/realtek/rtw88/wow.c
> @@ -108,6 +108,81 @@ static void rtw_wow_pattern_write_cam_ent(struct rtw_dev *rtwdev, u8 id,
>         rtw_wow_pattern_write_cam(rtwdev, addr, wdata);
>  }
>
> +#define MAX_WKFM_CAM_NUM       16
> +#define WKFMCAM_ADDR_NUM       6
> +#define WKFMCAM_SIZE           24
> +#define RESV_FMWF              (WKFMCAM_SIZE * MAX_WKFM_CAM_NUM)
> +
> +static void
> +rtw_wow_pattern_write_cam_ent_legacy(struct rtw_dev *rtwdev, u8 id,
> +                                    struct rtw_wow_pattern *rtw_pattern)
> +{
> +       u32 data, rx_dma_buff_sz, page_sz;
> +       u16 rx_buf_ptr, cam_start_offset;
> +       u8 tmp;
> +       int i;
> +
> +       if (id >= MAX_WKFM_CAM_NUM) {
> +               rtw_err(rtwdev, "pattern index %d should be less than %d\n",
> +                       id, MAX_WKFM_CAM_NUM);
> +               return;
> +       }
> +
> +       rx_dma_buff_sz = rtwdev->chip->rxff_size - REPORT_BUF - RESV_FMWF;
> +       page_sz = 8;
> +
> +       cam_start_offset = round_up(rx_dma_buff_sz, page_sz);
> +
> +       rtw_write8(rtwdev, REG_PKT_BUFF_ACCESS_CTRL, RXPKT_BUF_SELECT);
> +
> +       for (i = 0; i < WKFMCAM_ADDR_NUM; i++) {
> +               /*
> +                * Set Rx packet buffer offset.
> +                * RxBufer pointer increases 1, we can access 8 bytes in Rx packet buffer.
> +                * CAM start offset (unit: 1 byte) =  Index*WKFMCAM_SIZE
> +                * RxBufer pointer addr = (CAM start offset + per entry offset of a WKFMCAM)/8
> +                * * Index: The index of the wake up frame mask
> +                * * WKFMCAM_SIZE: the total size of one WKFM CAM
> +                * * per entry offset of a WKFM CAM: Addr i * 4 bytes
> +                */
> +               rx_buf_ptr = (cam_start_offset + id * WKFMCAM_SIZE + i * 4) >> 3;
> +               rtw_write16(rtwdev, REG_PKTBUF_DBG_CTRL, rx_buf_ptr);
> +
> +               if (i == 0) {
> +                       data = rtw_pattern->crc;
> +
> +                       if (rtw_pattern->type == RTW_PATTERN_VALID)
> +                               data |= BIT_WKFMCAM_VALID;
> +                       else if (rtw_pattern->type == RTW_PATTERN_BROADCAST)
> +                               data |= BIT_WKFMCAM_VALID | BIT_WKFMCAM_BC;
> +                       else if (rtw_pattern->type == RTW_PATTERN_MULTICAST)
> +                               data |= BIT_WKFMCAM_VALID | BIT_WKFMCAM_MC;
> +                       else if (rtw_pattern->type == RTW_PATTERN_UNICAST)
> +                               data |= BIT_WKFMCAM_VALID | BIT_WKFMCAM_UC;
Looks to be the same as this:
https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/net/wireless/realtek/rtw88/wow.c#L95

would a shared helper be better?
> +               } else if (i == 1) {
> +                       data = 0;
> +               } else {
> +                       data = rtw_pattern->mask[(i - 2) * 4];
> +                       data |= rtw_pattern->mask[(i - 2) * 4 + 1] << 8;
> +                       data |= rtw_pattern->mask[(i - 2) * 4 + 2] << 16;
> +                       data |= rtw_pattern->mask[(i - 2) * 4 + 3] << 24;
Could be get_unaligned_le32, but rtw_wow_pattern_write_cam_ent does
the same too so it's probably fine.
> +               }
> +
> +               if (i % 2) {
> +                       rtw_write32(rtwdev, REG_PKTBUF_DBG_DATA_H, data);
> +                       rtw_write16(rtwdev, REG_RXPKTBUF_CTRL, 0xf001);
> +               } else {
> +                       rtw_write32(rtwdev, REG_PKTBUF_DBG_DATA_L, data);
> +                       rtw_write16(rtwdev, REG_RXPKTBUF_CTRL, 0x0f01);
> +               }
not sure if structuring it like the non legacy function like adding
rtw_wow_pattern_write_cam_legacy() would be cleaner.
> +
> +               read_poll_timeout(rtw_read8, tmp, !tmp, 2, 200,
> +                                 false, rtwdev, REG_RXPKTBUF_CTRL);
> +       }
> +
> +       rtw_write8(rtwdev, REG_PKT_BUFF_ACCESS_CTRL, DISABLE_TRXPKT_BUF_ACCESS);
> +}
> +
>  /* RTK internal CRC16 for Pattern Cam */
>  static u16 __rtw_cal_crc16(u8 data, u16 crc)
>  {
> @@ -238,7 +313,7 @@ static void rtw_wow_pattern_generate(struct rtw_dev *rtwdev,
>         rtw_pattern->crc = rtw_calc_crc(content, count);
>  }
>
> -static void rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
> +static void __rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
>  {
>         bool ret;
>
> @@ -250,7 +325,54 @@ static void rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
>                 rtw_err(rtwdev, "failed to clean pattern cam\n");
>  }
>
> -static void rtw_wow_pattern_write(struct rtw_dev *rtwdev)
> +static void rtw_wow_set_rxff_boundary(struct rtw_dev *rtwdev, bool wow_enable)
> +{
> +       u16 rx_dma_buff_sz;
> +       u8 val8;
> +
> +       val8 = rtw_read8(rtwdev, REG_FIFOPAGE_CTRL_2 + 3);
> +       if (val8)
> +               rtw_warn(rtwdev, "some pkts in TXPKTBUF: %#x=%d\n",
> +                        REG_FIFOPAGE_CTRL_2 + 3, val8);
> +
> +       rtw_write8_clr(rtwdev, REG_CR,
> +                      BIT_HCI_RXDMA_EN | BIT_RXDMA_EN | BIT_MACRXEN);
> +       rtw_write8_set(rtwdev, REG_CR,
> +                      BIT_HCI_RXDMA_EN | BIT_RXDMA_EN | BIT_MACRXEN);
> +
> +       if (wow_enable)
> +               rx_dma_buff_sz = rtwdev->chip->rxff_size - REPORT_BUF - RESV_FMWF;
> +       else
> +               rx_dma_buff_sz = rtwdev->chip->rxff_size - REPORT_BUF;
> +
> +       rtw_write16(rtwdev, REG_TRXFF_BNDY + 2, rx_dma_buff_sz - 1);
> +}
> +
> +static void __rtw_wow_pattern_clear_cam_legacy(struct rtw_dev *rtwdev)
> +{
> +       struct rtw_wow_param *rtw_wow = &rtwdev->wow;
> +       struct rtw_wow_pattern zero_pattern = {};
> +       int i = 0;
> +
> +       zero_pattern.type = RTW_PATTERN_INVALID;
> +
> +       for (i = 0; i < rtw_wow->pattern_cnt; i++)
> +               rtw_wow_pattern_write_cam_ent_legacy(rtwdev, i, &zero_pattern);
> +
> +       rtw_write8(rtwdev, REG_WKFMCAM_CMD, 0);
> +
> +       rtw_wow_set_rxff_boundary(rtwdev, false);
> +}
> +
> +static void rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
> +{
> +       if (rtw_chip_wcpu_3081(rtwdev))
> +               __rtw_wow_pattern_clear_cam(rtwdev);
> +       else
> +               __rtw_wow_pattern_clear_cam_legacy(rtwdev);
> +}
> +
> +static void __rtw_wow_pattern_write(struct rtw_dev *rtwdev)
>  {
>         struct rtw_wow_param *rtw_wow = &rtwdev->wow;
>         struct rtw_wow_pattern *rtw_pattern = rtw_wow->patterns;
> @@ -260,6 +382,28 @@ static void rtw_wow_pattern_write(struct rtw_dev *rtwdev)
>                 rtw_wow_pattern_write_cam_ent(rtwdev, i, rtw_pattern + i);
>  }
>
> +static void __rtw_wow_pattern_write_legacy(struct rtw_dev *rtwdev)
> +{
> +       struct rtw_wow_param *rtw_wow = &rtwdev->wow;
> +       struct rtw_wow_pattern *rtw_pattern = rtw_wow->patterns;
> +       int i = 0;
> +
> +       rtw_wow_set_rxff_boundary(rtwdev, true);
> +
> +       for (i = 0; i < rtw_wow->pattern_cnt; i++)
> +               rtw_wow_pattern_write_cam_ent_legacy(rtwdev, i, rtw_pattern + i);
> +
> +       rtw_write8(rtwdev, REG_WKFMCAM_CMD, rtw_wow->pattern_cnt);
a _cnt is written into a _CMD register. REG_WKFMCAM_CNT_8051?
> +}
> +
> +static void rtw_wow_pattern_write(struct rtw_dev *rtwdev)
> +{
> +       if (rtw_chip_wcpu_3081(rtwdev))
> +               __rtw_wow_pattern_write(rtwdev);
> +       else
> +               __rtw_wow_pattern_write_legacy(rtwdev);
> +}
> +
>  static void rtw_wow_pattern_clear(struct rtw_dev *rtwdev)
>  {
>         struct rtw_wow_param *rtw_wow = &rtwdev->wow;
> --
> 2.56.1
>
>
