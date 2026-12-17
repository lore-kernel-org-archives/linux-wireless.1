Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535313;
	b=FwDlo6F2aSp9pNGGo0n+I1VjWBy4HUYWSGp6yrh9QMe5+keGZTI9o8+uknE5bfjJl1X3
	 KeIsEGevCvhz5reiUmpd57jMnjxb7vEgbHiD2vJW9ivp8WgQrHJIxTR9p5rEtrEMcISH/
	 dWozYjXKM6taD469w2PyAp5l4Cv5S+b4Ds8CneY4Hnpbok0IF4yrR3JPKsD73Qh9OluwZ
	 8pD9LTvAv+T8+NtXnCaDm37x+YTpvi5dzSx/R/Kr1j4ySeES2sq4CNe297/rvSkS3rS4P
	 gfsnE3AkL9DuKMRH6jX3cLdGyrmJlWoUJtRxCCmIG3063NhSlwwwIZEqhQn98T0tLig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lDURgFpWgwfkcW5lqf4AZrvZ1rZ7SvXX9SbnL6pEKLg=;
	b=SEci9OK/CVr9WPKRxKAKvlOZHt5pNr3rKQ0r0IpGq0fiaTMXzYsBrdhXLMnjSBJkWB/R
	 YD51cOaOvQXi8eHJY+mq+3yeU6/UHT+fT0aBvifjP8AnvC/P2j9MFdB2r3ZfjRNNETfW8
	 5g0aiV4d58YXkSH4bGMhkMgj9ieNhRE5cTxj9uK9lTFAWjWgfIZsnSw6Gt8z7nLWqCO3R
	 nAGGjs4Wp1pFIfd1IN/gkzsr60LtgvchSwcCDHa57l8EH4Wd/y+gRzHMOC3bPZTlsA43X
	 V7/IytF9rqtW9dqwszji3ROkD0pKXoqyFNLNokMKLt/JtOzVLd+PRRUI+V0hvYaRYyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mAP9Oo/q";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0491E606A33B
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 19:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0491E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAP9Oo/q
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso992957f8f.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 11:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535311; x=1798140111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lDURgFpWgwfkcW5lqf4AZrvZ1rZ7SvXX9SbnL6pEKLg=;
        b=mAP9Oo/qPPTBDPxPBI8ZFhBc6aw1EaJp91Tgl2OYGSkgWr5MhK8670MaFQMUYl6vAG
         VCg8grautrA+8/p7WT1xRXPD32ObhGCY6tUshZRtzYQ0LHwpcyszIZaFEUoW/ui2wIcs
         IecoCOceT2WLSE6m5bOIrTijnSR3l32qPhlOTGjgnrcRiU97DcMEmZhf5ijSDi+euGZ7
         XnqSt3nbbw8kLSkBp5Cn6xSHcutnmjU303MFtheMdz8+ZIV6Tb9eYx+jVUJAdQ8QcK6k
         whoKRL6SuUM0//tTrYw5I6Cy1eFm7Rj779JhhuWSsXO/mVUFc5i2ZEj9sSLusWdiw97I
         VfZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535311; x=1798140111;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lDURgFpWgwfkcW5lqf4AZrvZ1rZ7SvXX9SbnL6pEKLg=;
        b=2hsWnjXnk2RZs/Imri5SDgNunpi1vXFsLwrkE49cMAsE8h/ba/SP5HE6RLxp5Awv7W
         GEGkYCV+e+Q2cBUNVma1UUGzOfHgcDxYHN8wzCfrNg/NU6HekQ5gatCupkNt6TVICQzy
         54IOIuA9P2L99fdmGEhIlPOwCPnHPTdSXUvdhStI+R/QebVtLnX1IN9NPzQPrslV7NQy
         2KvThbgHRuKInL108XEd4BYYtp3dovVwj8ApbyGUsFztTM+GL0PmtsKFYuSSDbdceiEH
         KT5vnmwkC7yPd7Pf4DzPXK1WfIYvreOIuN8CJeVp0dxF7OROK9w9R2m/w8C5HT+/18Oz
         lDXQ==
X-Forwarded-Encrypted: i=1; AL+hErFfYkm71aw2yWBOhjVqZbP87njbyJPWGqbVszjCwLA/4FkMLJ8g2adJtKvXRrLbp129VahstKrd+xeUSLQm+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkKpwAnogO70Fm7iAIppDSnU20sSylDEldpDwVP8fF/oBRvUj3
	WX1Wc9eISNO/8Q07jsZr5uZQSofdzmq3VVcrP2jj+DAPNfzdvCLHdQO/
X-Gm-Gg: AZFdTZdFSz/C/9d1LIL4pv6Vlkkyj8Jpv1gZR1hSbf2VcUKEw5U+Iy6ZXMeVYf49j+4
	S6Ynf0aVh5cSbeeiPUyAGapFwVNQUnFV5SeuxvOYAnTfobT1V5TL+3q2l4fspyNVA88x0Ko/Xad
	rvhr9rFG3iMcpV4hoIjk3AiL+VzJfdO+XaUEtV4oFWwJKJvJAdXp6jSIlr8uiYBJO+9pxYyxiFa
	C8fTNmMd3u1BvlBN3a1GBDftPB2SORHgsz0Rp5l49NmLP+prMrp6vKh7up1z2SMNhc0lJRTfhwh
	xmxKk2tkixzSqA2DWk6SgDFPOTMnhgZqKG7WDqBAbA69sn+CTELzx881RS8zvcTaLILzC32FUfR
	4RaMdODWpzhXwc/0shTH2HgPJBg3xaCoDI3L4XdUpjLei86ui82T85KIcAiXmBkL+27h+jv2/Ae
	M2TBn8F1fcLUPNqyyoZf3Ga/zoQA45bC73OlBlT0JywTjqzYOqAuq1aswGlh30qU8N9Gj8XVPK+
	TZy2v16aah6rubz6bukzB8HbTTHH7Jo2nhwlzCWCbrYscEVcMx3Rsoom4kZRYhIN1LclLFKXNVF
	vuuOtel9cwLBuYdbotR6IP6xd8b0NNAScYUwyakJOiQ8D6dgdTnJspTsUG1b3q/+zMjQQmIHMxW
	D7gA=
X-Received: by 2002:a05:6000:4b0a:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4eb84ef7167mr8797949f8f.22.1797535311190;
        Thu, 17 Dec 2026 11:21:51 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm14785654f8f.58.2026.12.17.11.21.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:21:50 -0800 (PST)
Message-ID: <dc5695fc-5222-4324-983a-355bcce85f26@gmail.com>
Date: Thu, 17 Dec 2026 21:21:48 +0200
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
Subject: Re: [PATCH rtw-next v6 9/9] wifi: rtl8xxxu: Enable AP mode for
 RTL8188EU
To: Mehmet Fide <mehmet.fide@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
 Martin Kaistra <martin.kaistra@linutronix.de>, Kalle Valo
 <kvalo@kernel.org>, Taehee Yoo <ap420073@gmail.com>,
 Andrea Merello <andrea.merello@gmail.com>,
 =?UTF-8?Q?Georg_M=C3=BCller?= <georgmueller@gmx.net>,
 Shreyansh Khajanchi <hi@shreyan.sh>, linux-wireless@vger.kernel.org,
 mehmet.fide@screeningeagle.com
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-10-mehmet.fide@gmail.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <20261215125548.2635981-10-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15/12/2026 14:55, Mehmet Fide wrote:
> From: Shreyansh Khajanchi <hi@shreyan.sh>
> 
> With the per station rate control and the beacon fixes before this
> patch, the RTL8188EU can use the AP mode implementation in core.c that
> the other chips supported by this driver share. Advertise
> NL80211_IFTYPE_AP.
> 
> Set max_macid_num to 32 as well, so that max_ap_assoc_sta is

What happened to 64?

> initialised. The vendor driver defines NUM_STA as 32, and starts
> station MAC IDs at 2 because 0 and 1 are reserved for
> broadcast/multicast. This matches RTL8192CU, which also sets
> max_macid_num to 32.
> 
> Known limits:
> - rtl8xxxu has no DIG, so a client gets only 4 to 11 Mbit/s down and
>   0.2 to 11 Mbit/s up. Station mode has the same limit.
> - The DTIM count does not change and the TIM multicast bit is never
>   set, so a client in power save misses many ARP and mDNS frames.
> 
> Tested with an RTL8188EUS (0bda:8179) on a Raspberry Pi Zero running
> 6.12 (armv6): hostapd serves a 2.4 GHz WPA2 network, clients associate
> and pass traffic.
> 
> Signed-off-by: Shreyansh Khajanchi <hi@shreyan.sh>
> Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---
> 
> Notes:
>     v6: the known limits state what they cost (Ping-Ke); my change to
>     Shreyansh's patch is the commit message only
>     
>     v5: Shreyansh's patch instead of Georg's 4/5, with the known limits in
>     the commit message
> 
>  drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
> index 687bcdebf55d..226bf745eb92 100644
> --- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
> +++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
> @@ -1908,6 +1908,8 @@ struct rtl8xxxu_fileops rtl8188eu_fops = {
>  	.init_reg_pkt_life_time = 1,
>  	.gen2_thermal_meter = 1,
>  	.hw_feature_report = 0,
> +	.supports_ap = 1,
> +	.max_macid_num = 32,
>  	.max_sec_cam_num = 32,
>  	.adda_1t_init = 0x0b1b25a0,
>  	.adda_1t_path_on = 0x0bdb25a0,

