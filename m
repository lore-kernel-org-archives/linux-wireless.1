Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265707;
	b=ZBwrLqipxC7wCe/YrY/zkMWYLYoORn+UnDO8aKdrKveqER/Q8PotQ0m9QLZu/5PNlFYC
	 dRowkOJqurdMMDVOVFBSvZ7JPIEX89utz3rD2TIS/0zvskV0Y7f5Czmqxy31Iq29pFMTo
	 +XMdNkd4YO24H/qM+d5JeIPbRg+yeBm8tsbFpsdoB0bb+ISveDG4mF9gxAE+Ml0+VpXya
	 m4wAkqophkpEA3ZvkAcaEeyBJ50tMevUd2dmoncCoqv8HX2DJzWFaXX5wXKPLii6Lz4KT
	 FG8X5NZrJdNQ/SXhZK+l7CUyKwk3lQQcyrqaG1HoLG5qejNnhjRx370F5AarM4Z+16w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=H20gSb37j89qjC8zaLOaCRh2Oybruy9w81R5N0AgW1Y=;
	b=1kmV9vS4zi81ftNqa8hFls9+29KwT2GVuZ8a9vzxQw5aeemF1IgEE/PAmeRrjXflyB/e
	 nSzfJfEmqNBY/tD95OA3WTVM1BIl/wQgYH4mNdZBoMAh1X1FYLI+DvtGQlLHle/Vdj07K
	 SLHyfGDgJah4PRwpTILeU1KvNaBc0epE8zWOl5ML311v/oGAayTYgygZyugri9uXQPABc
	 AEYV2BsOq/gQwVe4i9Y4r8AbNe3DAti+ZAnV2LXaci6U3z6icMchNnBttvRZXxXOu3Znh
	 H8sYwxuhYjwubN7vwPYmvlz73xD7kE1LzEh47q7N+G5YY6N7jCEar+L+PLJQL4bugjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRZ2RuIZ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4077606A329
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 16:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4077606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRZ2RuIZ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2609652f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 08:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265705; x=1797870505; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H20gSb37j89qjC8zaLOaCRh2Oybruy9w81R5N0AgW1Y=;
        b=CRZ2RuIZlulJaaCcuwUwk4B8xhoJfTFVF4qdltMqWbi+R6a55Tm8dXqZoOBTpiyBaG
         MYrcEJkB1SSqyDfjH2pKsmjeR4aojll9un5o9H4FCMIIt/XSyMDPEI+iaEfhnM7Bfk2b
         pbXjRvk1y0pFVEBpZQln5kIQpBmIuguGNGoOG3oJoehWtVZuW6jpZgglGz+3qTU1xDyU
         +frxx4jsrdZ1mY7OEGHZURv73jwsBm4UqjhG68uEzZBXK+6IYa96ARQ7mE3B/jbIswJ3
         2hi9DcTGGHHdq6BTffK3EvIADh+YP+me2PJ381nlPCJ3se7frxvBVSNqcA7YHlFVw0bs
         WOwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265705; x=1797870505;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H20gSb37j89qjC8zaLOaCRh2Oybruy9w81R5N0AgW1Y=;
        b=CN6+sKEHcIfiFjxiW27Lh1IxDnBLIUUz1Vg+h9tjLZ9h5AOxsy8h0gffBW6rmZf+tU
         aBJhI9CMDG28+g1yiY1hoIw5cTqFelhcL0d6PsTKA0nPAj9XyN7sR1P5q/sgsL7XZZ2I
         kpm3qDhckVixJGX0Y+z54G/pGLrSbe91sdnVbg1kjAUOJTpNOwmHuaRiN72Sqw4CQQrq
         3CbsvQKyGEYbT507zHpgJ4ae54qigXfL/3xlKaODb60vLi8rNvd5jkHpDh+6mRyNrNu0
         HKmNA+wVOEIDAf1Rf5fJLb1g/zy7kAUa1u5AbshpHlb/yWms948uEXtZ8nOMbrgVR9nt
         V7BA==
X-Gm-Message-State: AB4q+uE4j6kooAiWb5XucgcKz67MDDzG3equoC7ukIwCX8llNpOw5RX/
	3+kDZtpAzC7o1ZT7VVb9fSGdGNbMGz5S9WsKXemv2g8L7MSxLMIIUjoQ
X-Gm-Gg: AZFdTZdEKOeEbFwQ/279pyw4yemhG6rA0YW4cnqt/OHaq+pJlZkY6aKOdPiv3hbTu0F
	zn/e0N+gd9OUDfn3SA99DDgWhYONZpDNGxseaUKKRW0ODehk6r0frQbQsrw4VkGbmllT3wPy/bU
	j5Cap+xxlih6/Y3xI+9ft8mYhhQMCy6bVIWkns4fJ4NC+oEPZ/g1ZIzUeHG7Y2I4OI+y2MwmnNw
	O56LWC8b3nAx9zCQf1VAcfr0eqEsDyA5aPlt50t5NvTqJzhiuMH6RMUepzumxCRP4sE1DVA96eX
	nw2mgHUC+01WMiV76fjOvgz10PMKajbG5cldingXNOHjsLiyqGUjggyGTwXANTrde1gA5UCi65Y
	DgLz/WyzhrVORGBgB/hsWThn8Mc1NXQM74ONADvOn4lL99Ovn07R/SMdEYd91XE/zxSuSP/kML+
	OMJ0RhdFy/GgkPrvJ8AHtUE3nF9U6W5P3cCXjDCnEcyeP9lSzLUrToJjUeadoweMheRcSeKDM0f
	dJuIe1h7z5TynihF7Pa5/5Uu/pB/ZDXTIS+Dg4o45hlF4oym6y8MxkNG6EJKA9JCjkgfQ4v+Bg3
	kuL18JladO7wL2cm7RJme0SzPp1Dtl0IHfGbfw==
X-Received: by 2002:a05:6000:2789:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e4e7053ef2mr8147011f8f.48.1797265705400;
        Mon, 14 Dec 2026 08:28:25 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cab3sm11175540f8f.36.2026.12.14.08.28.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:28:25 -0800 (PST)
Message-ID: <2b7cc5a1-9dd7-40f8-b5f3-d9992d48a554@gmail.com>
Date: Mon, 14 Dec 2026 18:28:23 +0200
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
Subject: Re: [PATCH rtw-next 2/5] wifi: rtw88: wow: Add firmware status check
 for 8051 chips
To: Jie Feng <hjf3108@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Ping-Ke Shih <pkshih@realtek.com>
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
 <eeb68de2-5136-4269-ae20-98c34f9e01ac@gmail.com>
 <CABOQOSVPkAzA1svP_FjMkH-W=ZZ26pwqHfVXanKb4KHTYck3yA@mail.gmail.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <CABOQOSVPkAzA1svP_FjMkH-W=ZZ26pwqHfVXanKb4KHTYck3yA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/12/2026 11:28, Jie Feng wrote:
> On Fri, 11 Dec 2026 at 01:27, Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
>>
>> This is necessary to support Wowlan with the 8051 chips. They use a
>> different register to check if Wowlan got enabled successfully.
>>
>> Tested with magic packet and disconnection with RTL8821AE, RTL8812AE,
>> and RTL8811AU.
>>
>> Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
>> ---
>>  drivers/net/wireless/realtek/rtw88/reg.h |  1 +
>>  drivers/net/wireless/realtek/rtw88/wow.c | 27 +++++++++++++++++++++++-
>>  2 files changed, 27 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
>> index fc717ff603e3..d73216f31e43 100644
>> --- a/drivers/net/wireless/realtek/rtw88/reg.h
>> +++ b/drivers/net/wireless/realtek/rtw88/reg.h
>> @@ -574,6 +574,7 @@
>>  #define BIT_RFMOD_80M          BIT(8)
>>  #define BIT_RFMOD_40M          BIT(7)
>>  #define REG_WMAC_TRXPTCL_CTL_H 0x066C
>> +#define REG_WOW_CTRL           0x0690
>>  #define REG_WKFMCAM_CMD                0x0698
>>  #define BIT_WKFCAM_POLLING_V1  BIT(31)
>>  #define BIT_WKFCAM_CLR_V1      BIT(30)
>> diff --git a/drivers/net/wireless/realtek/rtw88/wow.c b/drivers/net/wireless/realtek/rtw88/wow.c
>> index 9de9144e7e04..5df94ce047f8 100644
>> --- a/drivers/net/wireless/realtek/rtw88/wow.c
>> +++ b/drivers/net/wireless/realtek/rtw88/wow.c
>> @@ -309,7 +309,7 @@ static void rtw_wow_rx_dma_start(struct rtw_dev *rtwdev)
>>         rtw_write32_clr(rtwdev, REG_RXPKT_NUM, BIT_RW_RELEASE);
>>  }
>>
>> -static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
>> +static int __rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
>>  {
>>         int ret;
>>         u8 check;
>> @@ -342,6 +342,31 @@ static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
>>         return -EBUSY;
>>  }
>>
>> +static int __rtw_wow_check_fw_status_legacy(struct rtw_dev *rtwdev, bool wow_enable)
>> +{
>> +       u8 status;
>> +       int ret;
>> +
>> +       ret = read_poll_timeout(rtw_read8_mask, status, status == wow_enable,
>> +                               20000, 500000, false,
>> +                               rtwdev, REG_WOW_CTRL, BIT(1));
> Good to name BIT(1), BIT_WOW_ENABLED?

I guess that works.

>> +       if (ret) {
>> +               rtw_err(rtwdev, "failed to check wow status %s\n",
>> +                       wow_enable ? "enabled" : "disabled");
>> +               return -EBUSY;
>> +       }
>> +
>> +       return 0;
>> +}
>> +
>> +static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
>> +{
>> +       if (rtw_chip_wcpu_3081(rtwdev))
>> +               return __rtw_wow_check_fw_status(rtwdev, wow_enable);
>> +
>> +       return __rtw_wow_check_fw_status_legacy(rtwdev, wow_enable);
>> +}
>> +
>>  static void rtw_wow_fw_security_type_iter(struct ieee80211_hw *hw,
>>                                           struct ieee80211_vif *vif,
>>                                           struct ieee80211_sta *sta,
>> --
>> 2.56.1
>>
>>

