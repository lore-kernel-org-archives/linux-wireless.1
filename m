Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911512;
	b=Nyy/YAUu6+oei6djwVvvq0R05eqgKoqmKMpZo2JRymybQbYz3g10PFbthYEbNhEUKRCb
	 iC+Xr4oxXhho9dK9rxv1i54cTTjknuj+O63AIbEKSNBiJILs51DiyLB1kjXxT0rHFAndm
	 x6fVBl4D3/5F1NS0cJBRdHwnUw/SfmEjk/Y+6zJWnga4yB+WFuCa0T8dJLSD4F5GgoLlp
	 nWZLwcGTwqCLGBj4EfDDlDKsiiG6JaHhOrGLzVLua3whr9OIDvcjsEk7s6sh8fR5KwQPv
	 1v8onhhdXSh9/JvTbvbg4QoSXJMR75lWBftQs4K3OWdksRNZxll6iRD+oZP9PRFRFZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=59o0OrAmlIzuR/7LIaTYWG6+8F9W8zK6SogHamhPoWU=;
	b=HEJZKsc/OOm8XaDqDTu2YmOGyXW8MPyJi/SaFbnRj6RSEJjY2TflfQXO6VWT+JN86ZSU
	 9o7S5WqKnyhC/RuFHLcT9WclDKS6nHhvGeTMVSNu5Cg7x1v+YieLpvLHI/MsWNgh6U3IE
	 jgRgrW4Xqj+BgQoMqHyi+ygOjQ7bTbB4VjCclGoAflDRg+XiZssdJzdP8IShR4qsOTqts
	 r4CzWEaLF50Y3vtahxOeGZrPgvieQWyIHQ+vKXYfqmRXZ3LdMcBqXtE3G+fBq4xYEwGSp
	 Avp2iLA/cd+FCzr7xBpsrjLbkhdngmQisHO8Un8/j7Ur3+bICBs2jbMBYdIgzwX3a6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zi+K+40/";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD46606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 17:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zi+K+40/
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce28383aso5898760f8f.1
        for <linux-wireless@vger.kernel.org>; Sat, 02 Jan 2027 09:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798911511; x=1799516311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=59o0OrAmlIzuR/7LIaTYWG6+8F9W8zK6SogHamhPoWU=;
        b=zi+K+40/JqyH5FnI8SJ+ZEI+VifcnzKMh1+eP61nGAozC1BwaEoU/MNZTC1fO5wMne
         X1jHykSu+4c/rErZ2i6uXK/u5KlLE0h7uDchBhejvJ4LPQUYKcmRsf+bzuGl1Pad/fI1
         WihcLcRb3Nes8Y1HNtj391LXP5XcH7tDnHkF7pcoiBPtYWiGsEvaKBwvTPce50skSBFX
         24oZ+gSfQUe877rvoRDR8S6oDRM0lPmE5e5ORIq+ypzz8OhbfENnDCAKKFOcXe8k5Quy
         ajxi69lRsRBD9jXEdYyx53Qen0s5zhOg1iZTO0OdVOhUGpP65c+74JWrxlvkDjQsOZtY
         LF4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798911511; x=1799516311;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=59o0OrAmlIzuR/7LIaTYWG6+8F9W8zK6SogHamhPoWU=;
        b=tmFgEusonKuOmVsyIjpOlrMUuM7kXa2gWFdrN/6VyIR/9tN1QBjnrZDRKM7RZDHfDp
         IYqmzX+xa92Kc6xhyPwo2qKx0wO6Kb5bLYeJ0gao05pZfq3Ph0OeoLW8qRnB5mFjiYnZ
         X+o8aeDRT+Faf4V1I5yse4f+PZsrHl4Z9Dvm6itGcPZSMvw+xuVCU9Y5QSGDDqG69J0b
         UJAV5N4ghCdYJb8JNR5xhsHJ/l53jz7EH0W5k7IC+d5iCjRC/XWAIgV6VjolW7tFWcFZ
         zkZ8lFj9zsAvAtnFDmX4lk5HirebFW2eX8wOvR2+O0TbUJbrgIRVPuZNb3MP3Bxlm5+w
         4QmA==
X-Gm-Message-State: AB4q+uH6G67PHzw5kKv4BoXHIf1U1qRJR8PqzLaqiSFrVXrsvQiflRl9
	L7V1fkFpNhewLGch7kbIAyNXms8o4AV0qTR2wme5HzUMBCTikfdJ/NciZX664A==
X-Gm-Gg: AZFdTZcYHG7Qg3ARqrvId+GZrnK/fNw+vMHKc/BDag5EpyafigyX2V6zyhuIGKYfIHM
	R7fj4w+mp2jyverpF3E+jcTZd1/JEk9OfXGCWpnKvwMRpi3BmaYUt4QaGU1iO5CNpz+bGtzHDqZ
	kmHRZcuSdlOjQyk7S4jxu4tcJW0p9qQq+K/nzPmqKCIaKlq6HqHvJKTMgiakBTDW07JtNLjvxeT
	MYgjPbloGKZA6dYpIqnaKF8+jygyjRtLZHlMOvYSfld44RslRIt86QfPYm5NFiVwlMB+k+kyy8G
	nHBXuNr/wvV0S5mgH+/rzihMeq2/OvuK7uN4xdf6Liziv1PNORdfrdOqlX5TT/q6k//SfI/R2Py
	qN7M57XcewJ1V/+cIMvQ3Rz90f37CM2ZjGhvUuPWGFlacyhts88Tc7IQMxiZFwVMowYu1zAUiZQ
	ytpVpCOT+wh4b5hztIGn/4ry3WBvIi/wh8lQwKR2x2t1A/Z8dx/+Nd+vvkH7GRbmScvvYnRzpMn
	WqKkSM/4saqRbW9k1yD8Z1rzL2tEaW3sGwDimf6r/SuN7Gbpd7U75n/IBY0uSZLfzQRPwBvoxLY
	cixB/8NLDllABhSTK8yHuKlpic8smOMA76GFpvjFdDHKtl5mk7lxsr7NwBg=
X-Received: by 2002:a05:6000:4382:b0:4ef:50eb:ef00 with SMTP id ffacd0b85a97d-4f00def258dmr60411256f8f.55.1798911510700;
        Sat, 02 Jan 2027 09:38:30 -0800 (PST)
Received: from [192.168.1.50] ([79.119.240.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm23982638f8f.57.2027.01.02.09.38.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 09:38:30 -0800 (PST)
Message-ID: <0ba3a7d0-ff13-4595-87cf-76fb606000ac@gmail.com>
Date: Sat, 2 Jan 2027 19:38:29 +0200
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
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH rtw-next 3/4] wifi: rtw88: 8723x: Report short GI, LDPC
 and STBC
To: Ho Jie Feng <hjf3108@gmail.com>, pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
References: <20261229124921.699650-1-hjf3108@gmail.com>
 <20261229124921.699650-4-hjf3108@gmail.com>
Content-Language: en-US
In-Reply-To: <20261229124921.699650-4-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/12/2026 14:49, Ho Jie Feng wrote:
> RTL8703B and RTL8723B also has the bits in the RX descriptor.
> Short GI not implemented because it is not known which bit they
> report them in.

The chips that use struct phy_status_8723x report it in the sgi_en
member. The others don't report it anywhere. I asked before.

> 
> Tested on RTL8723BS. RTL8703B and RTL8723D are compile tested only.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  drivers/net/wireless/realtek/rtw88/rtw8703b.c | 1 +
>  drivers/net/wireless/realtek/rtw88/rtw8723b.c | 1 +
>  drivers/net/wireless/realtek/rtw88/rtw8723d.c | 3 +++
>  drivers/net/wireless/realtek/rtw88/rtw8723d.h | 4 ++++
>  drivers/net/wireless/realtek/rtw88/rx.c       | 2 ++
>  5 files changed, 11 insertions(+)
> 
> diff --git a/drivers/net/wireless/realtek/rtw88/rtw8703b.c b/drivers/net/wireless/realtek/rtw88/rtw8703b.c
> index bf2dde05f3a0..f23172280ed2 100644
> --- a/drivers/net/wireless/realtek/rtw88/rtw8703b.c
> +++ b/drivers/net/wireless/realtek/rtw88/rtw8703b.c
> @@ -1941,6 +1941,7 @@ const struct rtw_chip_info rtw8703b_hw_spec = {
>  	.hw_feature_report = true,
>  	.c2h_ra_report_size = 7,
>  	.old_datarate_fb_limit = true,
> +	.rx_enc_flags = true,
>  
>  	.path_div_supported = false,
>  	.ht_supported = true,
> diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723b.c b/drivers/net/wireless/realtek/rtw88/rtw8723b.c
> index 19bb9fd7417b..c9a7028d088e 100644
> --- a/drivers/net/wireless/realtek/rtw88/rtw8723b.c
> +++ b/drivers/net/wireless/realtek/rtw88/rtw8723b.c
> @@ -2492,6 +2492,7 @@ const struct rtw_chip_info rtw8723b_hw_spec = {
>  	.hw_feature_report = false,
>  	.c2h_ra_report_size = 4,
>  	.old_datarate_fb_limit = true,
> +	.rx_enc_flags = true,
>  	.path_div_supported = false,
>  	.ht_supported = true,
>  	.vht_supported = false,
> diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723d.c b/drivers/net/wireless/realtek/rtw88/rtw8723d.c
> index a2b3e7a2ad99..6c582cfbca1b 100644
> --- a/drivers/net/wireless/realtek/rtw88/rtw8723d.c
> +++ b/drivers/net/wireless/realtek/rtw88/rtw8723d.c
> @@ -191,6 +191,8 @@ static void query_phy_status_page1(struct rtw_dev *rtwdev, u8 *phy_status,
>  	pkt_stat->rx_power[RF_PATH_A] = GET_PHY_STAT_P1_PWDB_A(phy_status) - 110;
>  	pkt_stat->rssi = rtw_phy_rf_power_2_rssi(pkt_stat->rx_power, 1);
>  	pkt_stat->bw = bw;
> +	pkt_stat->ldpc = GET_PHY_STAT_P1_LDPC(phy_status);
> +	pkt_stat->stbc = GET_PHY_STAT_P1_STBC(phy_status);
>  	pkt_stat->signal_power = max(pkt_stat->rx_power[RF_PATH_A],
>  				     min_rx_power);
>  	pkt_stat->rx_evm[RF_PATH_A] = GET_PHY_STAT_P1_RXEVM_A(phy_status);
> @@ -2144,6 +2146,7 @@ const struct rtw_chip_info rtw8723d_hw_spec = {
>  	.hw_feature_report = true,
>  	.c2h_ra_report_size = 7,
>  	.old_datarate_fb_limit = true,
> +	.rx_enc_flags = true,
>  	.ht_supported = true,
>  	.vht_supported = false,
>  	.lps_deep_mode_supported = 0,
> diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723d.h b/drivers/net/wireless/realtek/rtw88/rtw8723d.h
> index fba06c9f480e..fa2212e59f38 100644
> --- a/drivers/net/wireless/realtek/rtw88/rtw8723d.h
> +++ b/drivers/net/wireless/realtek/rtw88/rtw8723d.h
> @@ -24,6 +24,10 @@ extern const struct rtw_chip_info rtw8723d_hw_spec;
>  	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), GENMASK(11, 8))
>  #define GET_PHY_STAT_P1_HT_RXSC(phy_stat)                                      \
>  	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), GENMASK(15, 12))
> +#define GET_PHY_STAT_P1_LDPC(phy_stat)                                         \
> +	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(29))
> +#define GET_PHY_STAT_P1_STBC(phy_stat)                                         \
> +	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(30))
>  #define GET_PHY_STAT_P1_RXEVM_A(phy_stat)                                      \
>  	le32_get_bits(*((__le32 *)(phy_stat) + 0x04), GENMASK(7, 0))
>  #define GET_PHY_STAT_P1_CFO_TAIL_A(phy_stat)                                   \
> diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
> index e9e8feea20e8..8de1cd1bc85e 100644
> --- a/drivers/net/wireless/realtek/rtw88/rx.c
> +++ b/drivers/net/wireless/realtek/rtw88/rx.c
> @@ -320,6 +320,8 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
>  	pkt_stat->bw = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_BW);
>  
>  	switch (rtwdev->chip->id) {
> +	case RTW_CHIP_TYPE_8703B:
> +	case RTW_CHIP_TYPE_8723B:
>  	case RTW_CHIP_TYPE_8812A:
>  	case RTW_CHIP_TYPE_8821A:
>  		/* short preamble with the CCK rates */

