Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265653;
	b=P24Y1CGB/apdqEulSt5T2a0WUPTR8HVxE/odBMNklUdxiPHy9ck2EqIB1LKpEjB7Mr9s
	 6DFm5Jp5CdaMUgz8I7FnR32cEBclIw/w46CYnGBRFORlhNM8HDzrzEip5ymIt/nT0tJJr
	 cL7cAHaJRvoXyYQjZMUdUknArVzZ4tjgt5sSKLMkJrYbsyU32ok5Pxv3eq2jfhNKcK5mX
	 s1NBQPT3TgObpDBtZ3r1o4XbBRFRRBMon2xTfb7GVKhCjYbxULeo/7cyhKWnLvzEQXUTB
	 GvsD5aSl5JVtNV2+9zVuuv7f9l8EEVKwG28QhAQ7GcN9tpYWW9CE5r2XK4tIQ999utg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sXsedv9L0BVXh7mnWQTQtWEYhMK/Ftlr4M7d2klPfmw=;
	b=zfK3y+//m6neZH73DIm+3pvoo54MafG3sxFWIAnIAEoUSea2FGFs68o11T3fkJLUxkNU
	 5VPN5KjDj3ueQQild+uYwxFx6S6LKLSvnPx5vrhhzJ4pLNe+ozf2iC2+IJnkyiINcX17B
	 0te88GMR6t7M70qUrdFXYVsuDSxBvoIkgAr6OyL0t+d6U+iudUl3epm+hH+NXpumDwsY6
	 2MOkaDVS9QmicvkM+DOdOH52jPqHWvPnv2jaKbeg12lYyHgt+kEQH3HowMZdLKtQZphQD
	 ru5j3dd9kyU3gbPYptXBglfB2nu6BYTMzmqQ4MXr85TqO7rQigkeFHdDuqHg5Pg6bhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdoQFiV9;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307B9606A32E
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 16:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307B9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdoQFiV9
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4e8cea62795so5161f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 08:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265651; x=1797870451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sXsedv9L0BVXh7mnWQTQtWEYhMK/Ftlr4M7d2klPfmw=;
        b=hdoQFiV9HtMP0f69RramK0vMCAlL0uPZpC1DCVQpe2nU47eP+YkiVdADaetdZ/7I1j
         HkyqjBtrWidv2hXcB9byoYvdwiQKiYrPmB4oHwFmocWUjf4oTGv/T35jfJYo8Q7bwqXZ
         XTOENKSLZvoPKUDPnh5mJZjkDSmK+IB6pMHUFTcoxDAHdVEBJmgSTIeOwdILwoNYYh1t
         sWgxQzn09C0rFfj/SPTTMY5Ux1bmiK6VReZUx8CwiohapPtTSheablHHbmm15NtT3RcL
         K0P1VBMsyT8bLTV6YTYDMOa3Mjx9oIcVXF7yyc9FkcTUamoHTGK7HLWoo1yNOcn6ItGV
         0o3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265651; x=1797870451;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sXsedv9L0BVXh7mnWQTQtWEYhMK/Ftlr4M7d2klPfmw=;
        b=Y1PAGusDEIFo3yNk4TWYryS9pbJT//8jHBWwCqHLCHNBWK/jCfS+l73fin05hKn+05
         ejNo6sdHS8HG8mE5JKo26fXnIVT21m2IRDZXhY5lNg1YumSAFLk7MV3/8OnkQ+s6bid1
         NI3yLwdKStKY+UQcU4E2iHFpuTCU7LLVSTTFcj8syxwELxiAh60QOQGf2zhcWzzOgHzF
         Quam7KW5icmNvoI6e9hWqg6OhjKmAfn6HH8PPY2rif9k2fORowSEA0PZ8ZFyCwNKK4VG
         I5rQA6vFpPen/5eOD8coMZT/8RrMxwWQL5M+O1LONxbj+/La5Do81rfbv3nGjeTILfCp
         GnTQ==
X-Gm-Message-State: AB4q+uEKntuYDQlsJs/plV9s86v+LN7MeQhWsjtrCayiTFg/cQbCw0+o
	mLtqMnJL5hCWxrCjj6taoSwTqSIKmefFyf8+u+G/Uo8SDhNNDIOHwmjD
X-Gm-Gg: AZFdTZdiOaR0LD0WGmG8PBwEp9oFH+Zk7nLExOzb/gQK4Ya9Ia6+jfJz23VUJT0tfRT
	qq6sR4KdPOJ32/ar+HtwMnO5BRcrsDbLLqot+oKSBPZPNzsCWF9tny8ce3l2E2Ctkf3TB//6wDI
	ejMJeOfRHsUlYt3+sXAOUut9LTGcpT1/gwp9S3D9EG1HGG0yek43uEYe+mPLu31ZM0ougLe/N83
	A8aPalGHQqX2LULSU5cGs/58Kl4dmt009eEe4/+3lUrtr+1RjHoYBFjwjxP1sb1mhSpHh6F/BbF
	+V/s+JqpxZzcALP+x3AXUXqOdDPpxBvA4NcKiayPDud2DmLN9OmcxzcgnHxC1eG5aLPuXBN3YOb
	VqIGwXHWoXupR0+YNUcDH+d8RUH0M6I2RP1jjVNf/gX9ywd93I6d6/3Yt3qI+JHNMb1wiVhJW4C
	AZqwepqn+Qx+qCIY6/xXsRrdv2SB1+Y3bmu7v6mPgTdfJyjzWUDZbiRUMgvNeplRZFaKlzwYVgr
	1zVAdtz/vboQs+8ojzgx/BifmI4w54SoiD7p8tus8mETx5eky6Qw1e1oYsiHpb061xVYZgY0bHw
	lgcNQAs50tNuBD1vjJ2o8JuT6e6omOhC5rFx
X-Received: by 2002:a05:6000:2993:10b0:499:527f:ce55 with SMTP id ffacd0b85a97d-4e8a9388f06mr970757f8f.27.1797265651429;
        Mon, 14 Dec 2026 08:27:31 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbb9sm11578150f8f.38.2026.12.14.08.27.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:27:31 -0800 (PST)
Message-ID: <354bfe38-e2c4-4cfa-b521-bc988dd7ae98@gmail.com>
Date: Mon, 14 Dec 2026 18:27:29 +0200
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rtw-next 3/5] wifi: rtw88: wow: Support pattern matching
 with 8051 chips
To: Jie Feng <hjf3108@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Ping-Ke Shih <pkshih@realtek.com>
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
 <79fdfdc5-d97a-4d41-abe8-74cb85249ee1@gmail.com>
 <CABOQOSVOsGzHYQMdpAF22fyNhpFDi-W_dN-JAooB4C-PWGsJmQ@mail.gmail.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <CABOQOSVOsGzHYQMdpAF22fyNhpFDi-W_dN-JAooB4C-PWGsJmQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/12/2026 11:39, Jie Feng wrote:
> On Fri, 11 Dec 2026 at 01:27, Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
>>
>> 8051 chips need different code to write and clear the patterns.
>>
>> Tested with RTL8821AE, RTL8812AE, and RTL8811AU:
>>
>> iw phy0 wowlan enable magic-packet patterns
>> 88:21:AE:AD:DR:ES:-:-:-:-:-:-:08:00:45:-:-:-:-:-:-:-:-:01:-:-:-:-:-:-:c0:a8:01:32
>>
>> Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
>> ---
>>  drivers/net/wireless/realtek/rtw88/reg.h |   6 +
>>  drivers/net/wireless/realtek/rtw88/wow.c | 148 ++++++++++++++++++++++-
>>  2 files changed, 152 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
>> index d73216f31e43..554858085a4c 100644
>> --- a/drivers/net/wireless/realtek/rtw88/reg.h
>> +++ b/drivers/net/wireless/realtek/rtw88/reg.h
>> @@ -239,6 +239,9 @@
>>  #define PBP_256                        0x2
>>  #define PBP_512                        0x3
>>  #define PBP_1024               0x4
>> +#define REG_PKT_BUFF_ACCESS_CTRL       0x0106
>> +#define RXPKT_BUF_SELECT       0xA5
>> +#define DISABLE_TRXPKT_BUF_ACCESS      0x0
>>
>>  #define BIT_SHIFT_TXDMA_VOQ_MAP        4
>>  #define BIT_MASK_TXDMA_VOQ_MAP 0x3
>> @@ -296,6 +299,9 @@
>>  #define BIT_FS_H2CCMD_INT      BIT(4)
>>  #define BIT_FS_HRCV_INT                BIT(5)
>>  #define REG_PKTBUF_DBG_CTRL    0x0140
>> +#define REG_RXPKTBUF_CTRL      0x0142
>> +#define REG_PKTBUF_DBG_DATA_L  0x0144
>> +#define REG_PKTBUF_DBG_DATA_H  0x0148
>>  #define REG_C2HEVT             0x01A0
>>  #define REG_MCUTST_1           0x01C0
>>  #define REG_MCUTST_II          0x01C4
>> diff --git a/drivers/net/wireless/realtek/rtw88/wow.c b/drivers/net/wireless/realtek/rtw88/wow.c
>> index 5df94ce047f8..fc9240412d0e 100644
>> --- a/drivers/net/wireless/realtek/rtw88/wow.c
>> +++ b/drivers/net/wireless/realtek/rtw88/wow.c
>> @@ -108,6 +108,81 @@ static void rtw_wow_pattern_write_cam_ent(struct rtw_dev *rtwdev, u8 id,
>>         rtw_wow_pattern_write_cam(rtwdev, addr, wdata);
>>  }
>>
>> +#define MAX_WKFM_CAM_NUM       16
>> +#define WKFMCAM_ADDR_NUM       6
>> +#define WKFMCAM_SIZE           24
>> +#define RESV_FMWF              (WKFMCAM_SIZE * MAX_WKFM_CAM_NUM)
>> +
>> +static void
>> +rtw_wow_pattern_write_cam_ent_legacy(struct rtw_dev *rtwdev, u8 id,
>> +                                    struct rtw_wow_pattern *rtw_pattern)
>> +{
>> +       u32 data, rx_dma_buff_sz, page_sz;
>> +       u16 rx_buf_ptr, cam_start_offset;
>> +       u8 tmp;
>> +       int i;
>> +
>> +       if (id >= MAX_WKFM_CAM_NUM) {
>> +               rtw_err(rtwdev, "pattern index %d should be less than %d\n",
>> +                       id, MAX_WKFM_CAM_NUM);
>> +               return;
>> +       }
>> +
>> +       rx_dma_buff_sz = rtwdev->chip->rxff_size - REPORT_BUF - RESV_FMWF;
>> +       page_sz = 8;
>> +
>> +       cam_start_offset = round_up(rx_dma_buff_sz, page_sz);
>> +
>> +       rtw_write8(rtwdev, REG_PKT_BUFF_ACCESS_CTRL, RXPKT_BUF_SELECT);
>> +
>> +       for (i = 0; i < WKFMCAM_ADDR_NUM; i++) {
>> +               /*
>> +                * Set Rx packet buffer offset.
>> +                * RxBufer pointer increases 1, we can access 8 bytes in Rx packet buffer.
>> +                * CAM start offset (unit: 1 byte) =  Index*WKFMCAM_SIZE
>> +                * RxBufer pointer addr = (CAM start offset + per entry offset of a WKFMCAM)/8
>> +                * * Index: The index of the wake up frame mask
>> +                * * WKFMCAM_SIZE: the total size of one WKFM CAM
>> +                * * per entry offset of a WKFM CAM: Addr i * 4 bytes
>> +                */
>> +               rx_buf_ptr = (cam_start_offset + id * WKFMCAM_SIZE + i * 4) >> 3;
>> +               rtw_write16(rtwdev, REG_PKTBUF_DBG_CTRL, rx_buf_ptr);
>> +
>> +               if (i == 0) {
>> +                       data = rtw_pattern->crc;
>> +
>> +                       if (rtw_pattern->type == RTW_PATTERN_VALID)
>> +                               data |= BIT_WKFMCAM_VALID;
>> +                       else if (rtw_pattern->type == RTW_PATTERN_BROADCAST)
>> +                               data |= BIT_WKFMCAM_VALID | BIT_WKFMCAM_BC;
>> +                       else if (rtw_pattern->type == RTW_PATTERN_MULTICAST)
>> +                               data |= BIT_WKFMCAM_VALID | BIT_WKFMCAM_MC;
>> +                       else if (rtw_pattern->type == RTW_PATTERN_UNICAST)
>> +                               data |= BIT_WKFMCAM_VALID | BIT_WKFMCAM_UC;
> Looks to be the same as this:
> https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/net/wireless/realtek/rtw88/wow.c#L95
> 
> would a shared helper be better?

It's very similar but doesn't have the first branch.

>> +               } else if (i == 1) {
>> +                       data = 0;
>> +               } else {
>> +                       data = rtw_pattern->mask[(i - 2) * 4];
>> +                       data |= rtw_pattern->mask[(i - 2) * 4 + 1] << 8;
>> +                       data |= rtw_pattern->mask[(i - 2) * 4 + 2] << 16;
>> +                       data |= rtw_pattern->mask[(i - 2) * 4 + 3] << 24;
> Could be get_unaligned_le32, but rtw_wow_pattern_write_cam_ent does
> the same too so it's probably fine.

Yes, get_unaligned_le32 is good.

>> +               }
>> +
>> +               if (i % 2) {
>> +                       rtw_write32(rtwdev, REG_PKTBUF_DBG_DATA_H, data);
>> +                       rtw_write16(rtwdev, REG_RXPKTBUF_CTRL, 0xf001);
>> +               } else {
>> +                       rtw_write32(rtwdev, REG_PKTBUF_DBG_DATA_L, data);
>> +                       rtw_write16(rtwdev, REG_RXPKTBUF_CTRL, 0x0f01);
>> +               }
> not sure if structuring it like the non legacy function like adding
> rtw_wow_pattern_write_cam_legacy() would be cleaner.

I'd rather leave it how it is now.

>> +
>> +               read_poll_timeout(rtw_read8, tmp, !tmp, 2, 200,
>> +                                 false, rtwdev, REG_RXPKTBUF_CTRL);
>> +       }
>> +
>> +       rtw_write8(rtwdev, REG_PKT_BUFF_ACCESS_CTRL, DISABLE_TRXPKT_BUF_ACCESS);
>> +}
>> +
>>  /* RTK internal CRC16 for Pattern Cam */
>>  static u16 __rtw_cal_crc16(u8 data, u16 crc)
>>  {
>> @@ -238,7 +313,7 @@ static void rtw_wow_pattern_generate(struct rtw_dev *rtwdev,
>>         rtw_pattern->crc = rtw_calc_crc(content, count);
>>  }
>>
>> -static void rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
>> +static void __rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
>>  {
>>         bool ret;
>>
>> @@ -250,7 +325,54 @@ static void rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
>>                 rtw_err(rtwdev, "failed to clean pattern cam\n");
>>  }
>>
>> -static void rtw_wow_pattern_write(struct rtw_dev *rtwdev)
>> +static void rtw_wow_set_rxff_boundary(struct rtw_dev *rtwdev, bool wow_enable)
>> +{
>> +       u16 rx_dma_buff_sz;
>> +       u8 val8;
>> +
>> +       val8 = rtw_read8(rtwdev, REG_FIFOPAGE_CTRL_2 + 3);
>> +       if (val8)
>> +               rtw_warn(rtwdev, "some pkts in TXPKTBUF: %#x=%d\n",
>> +                        REG_FIFOPAGE_CTRL_2 + 3, val8);
>> +
>> +       rtw_write8_clr(rtwdev, REG_CR,
>> +                      BIT_HCI_RXDMA_EN | BIT_RXDMA_EN | BIT_MACRXEN);
>> +       rtw_write8_set(rtwdev, REG_CR,
>> +                      BIT_HCI_RXDMA_EN | BIT_RXDMA_EN | BIT_MACRXEN);
>> +
>> +       if (wow_enable)
>> +               rx_dma_buff_sz = rtwdev->chip->rxff_size - REPORT_BUF - RESV_FMWF;
>> +       else
>> +               rx_dma_buff_sz = rtwdev->chip->rxff_size - REPORT_BUF;
>> +
>> +       rtw_write16(rtwdev, REG_TRXFF_BNDY + 2, rx_dma_buff_sz - 1);
>> +}
>> +
>> +static void __rtw_wow_pattern_clear_cam_legacy(struct rtw_dev *rtwdev)
>> +{
>> +       struct rtw_wow_param *rtw_wow = &rtwdev->wow;
>> +       struct rtw_wow_pattern zero_pattern = {};
>> +       int i = 0;
>> +
>> +       zero_pattern.type = RTW_PATTERN_INVALID;
>> +
>> +       for (i = 0; i < rtw_wow->pattern_cnt; i++)
>> +               rtw_wow_pattern_write_cam_ent_legacy(rtwdev, i, &zero_pattern);
>> +
>> +       rtw_write8(rtwdev, REG_WKFMCAM_CMD, 0);
>> +
>> +       rtw_wow_set_rxff_boundary(rtwdev, false);
>> +}
>> +
>> +static void rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
>> +{
>> +       if (rtw_chip_wcpu_3081(rtwdev))
>> +               __rtw_wow_pattern_clear_cam(rtwdev);
>> +       else
>> +               __rtw_wow_pattern_clear_cam_legacy(rtwdev);
>> +}
>> +
>> +static void __rtw_wow_pattern_write(struct rtw_dev *rtwdev)
>>  {
>>         struct rtw_wow_param *rtw_wow = &rtwdev->wow;
>>         struct rtw_wow_pattern *rtw_pattern = rtw_wow->patterns;
>> @@ -260,6 +382,28 @@ static void rtw_wow_pattern_write(struct rtw_dev *rtwdev)
>>                 rtw_wow_pattern_write_cam_ent(rtwdev, i, rtw_pattern + i);
>>  }
>>
>> +static void __rtw_wow_pattern_write_legacy(struct rtw_dev *rtwdev)
>> +{
>> +       struct rtw_wow_param *rtw_wow = &rtwdev->wow;
>> +       struct rtw_wow_pattern *rtw_pattern = rtw_wow->patterns;
>> +       int i = 0;
>> +
>> +       rtw_wow_set_rxff_boundary(rtwdev, true);
>> +
>> +       for (i = 0; i < rtw_wow->pattern_cnt; i++)
>> +               rtw_wow_pattern_write_cam_ent_legacy(rtwdev, i, rtw_pattern + i);
>> +
>> +       rtw_write8(rtwdev, REG_WKFMCAM_CMD, rtw_wow->pattern_cnt);
> a _cnt is written into a _CMD register. REG_WKFMCAM_CNT_8051?

The vendor driver defines it like this:

#define REG_WKFMCAM_NUM				REG_WKFMCAM_CMD

Do we need another very similar name for this?

>> +}
>> +
>> +static void rtw_wow_pattern_write(struct rtw_dev *rtwdev)
>> +{
>> +       if (rtw_chip_wcpu_3081(rtwdev))
>> +               __rtw_wow_pattern_write(rtwdev);
>> +       else
>> +               __rtw_wow_pattern_write_legacy(rtwdev);
>> +}
>> +
>>  static void rtw_wow_pattern_clear(struct rtw_dev *rtwdev)
>>  {
>>         struct rtw_wow_param *rtw_wow = &rtwdev->wow;
>> --
>> 2.56.1
>>
>>

