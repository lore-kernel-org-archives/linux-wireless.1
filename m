Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911621;
	b=zmWu12Kn+hdI3J3mqE0UqkOq3uxAfqTpMqn+Vo9dOlzc188g59W7+4IMj6Wvn6R0BcIw
	 yIRPQx/PuFi57OFuFCOlpt43QZqCn0iPLaE030/pQzWBiAAJ9wvJVMfin+7f46X6EPW82
	 V/W5FpOkyeriigvOQacMjH3VkRQHWH1PknL4JIZwovkyUXkCw3SQdZ3DpkRxB3KRQCj+V
	 OGbx3ki6EFl/QCnjfJoxgLHp7MLRZxY6PfEIuVa4+dcBTQMlArAzJsAEtYQGvn3zVRlt0
	 LhQn2820gQaFv6S31iBpxA+BDfqkUsFNJYGx5TgukhrvEO/3gnHFtkfOSEbysxDdX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QYtw3UNdDRllRpZQLUZmM8XYqB1557i/KA2yJ9uF+tQ=;
	b=QCl663tqLd3aXE5bc9NmhtxZJzto9RARm7gxlkJIf3/13WRvY9/JzhOy7oC5ZWfkstFx
	 gDTdw7uXkRnKqTuusG29Xcb/lb4urAQlGM4etkfFbDiF3RjBfbvo4uAANANd/ekWI1I0d
	 gz1gQqpWCcfgVyScuoWRQ+OdyUE5jUtHvRRL6yxHD9NudZJ0EoUVIQS8g/4ItU5zl+Sfj
	 KA7tHbiJZaQZx+UXeu4YZff3tzwQELemrgBxzkeRYzQbj3J+/aIAONt+VkeepYeR8iGzn
	 yYrIRh7wFVt8DzeOcMrDqED+cspnxQxGaxjfKOuSHSrIPFVrf81UW0wpRfgqZtn/m5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqL1u6JK;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B786F606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 17:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B786F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqL1u6JK
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so63780955e9.0
        for <linux-wireless@vger.kernel.org>; Sat, 02 Jan 2027 09:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798911619; x=1799516419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QYtw3UNdDRllRpZQLUZmM8XYqB1557i/KA2yJ9uF+tQ=;
        b=XqL1u6JKJUPoIk3r1x3+R4mWEAeTAiTRiK9kPBoQjOAQuV/kqWiYxHhclROmimuUeV
         f5kMSOvm6sy5dXXPfGKJt4xMlYyHa9dJXaj/kCn3A5uqaUbl7mzN+u9/aEo/0vWudhly
         PEp0UmwmVeTH+LG8aVpohjx0NyE19UcYRj1A/3ymysXOo7DTtPaJKIaFuWMF1IiaSgDP
         Q4WonidsMr8xa88PH33/W8CzuJQyF4nTeyu66RrsrGBu5BONk1A/slABGXD3c5KE1eZS
         u7OOgWCYOGsraUE+tOQPYy0L+9N9f2RCVS+1mLWoZO1tDjVlFv5//+NPYByS1XFjqHhv
         kuhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798911619; x=1799516419;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QYtw3UNdDRllRpZQLUZmM8XYqB1557i/KA2yJ9uF+tQ=;
        b=zS4bb1gkfHEClCTuzPoCI7iZFqTR4bUdjEWmnW4EOr+gsl7GOE7gDEAV5ggpgWwCw+
         OjxCYqC+UqOp87hd41wyzvgKfwlqxgmUjwiEo8N14oLj4HGZ7eUbQnPye5ErrbGaFJpa
         OZlx67eKE6xXoAAzw2c7u5+SJhRO3ULXCMgT1WZ6eAXaIjQ0XnJ6y0ZUBtYRNcHuHQkV
         GNkwk2Q+DoQ0uklNu2T2y/rkdyyGYHZeyZq2x/1dNONkSJBG2TVv5j9cJZTP9puZb4xo
         0LHxFhNguHi61aktXNSHtEGReY0C/Ps9/dR/yLlmVf/AWfmPEVCpxaM0qP4XhjL9OfN0
         x9vg==
X-Gm-Message-State: AB4q+uEWXI/34am59JpkFiMpEnPgJlJ+SiYdLlyilg3eQQZJ2ezN0ar3
	UDOE2OJMGvc26NtXx/6fv7r2aewzOfH24aPKWsvpzrXdXUhy33pi9UpL
X-Gm-Gg: AZFdTZfPE28EFkIzcQD5pldDjJLHgflUFlNaYDxh8+XSeM08rtmEmanRqnJmVV5sbym
	fmxa0zYXeVFCodZpcpb77Hzn0HfRUdUQb8caNJhmC0VqWZU2di8g5HXalW2WVQYPZGCgML33Wb9
	pUfTx7NmpDlFGLyTgc2Zf+1tZn2i+/Zj5Wg3ha/mR53SZ6BUWw8Z3AhJvH5xfteH6c4R7/BZiAn
	0r28xaxVTx0MivnXbHHGoL5eA109URwWQI7wPkBZ8sUz2T/9KxJqFvVbaXM08IN3DS6GGmfgOZY
	gv0RMBuy8v8I3GBYOYZyCETSlqTQbOxL4lKX7y2ZhEtgmeGaVHNrybuapRlrgBmKv7bssbPIA5N
	UFverrKuULfUpnPZbgzfdDwgMNIFH6f+cn3sFWr3LaVriGKCdjcZ5JNFVxj/lErJdH+jDenXm3Y
	V7neHe+aIL0uxwUQXYkSXBKO+VX3hpJ500FYl5iup89i1gCksFlKRSNd3D+T4+pI67kO0CKLyq/
	IUHRROypAaIWr+SE3eqmnSn1s3htbvutof/6J/Pnzx9MIs5qofxiwkFC1kbhA7Bp8voSK9C8Jgl
	NyYda6uHuqOs4Sn6W8fayJM4OREU5nqbWIiIS0ryZ0L/PpZEsYYy3l2Ntq1t
X-Received: by 2002:a05:600c:46c8:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdcf8b8a63mr563883405e9.26.1798911619167;
        Sat, 02 Jan 2027 09:40:19 -0800 (PST)
Received: from [192.168.1.50] ([79.119.240.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm1078810655e9.3.2027.01.02.09.40.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 09:40:18 -0800 (PST)
Message-ID: <0a9c3808-ecb9-4c76-b923-da0bb37e0eb7@gmail.com>
Date: Sat, 2 Jan 2027 19:40:16 +0200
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
Subject: Re: [PATCH rtw-next 1/4] wifi: rtw88: Report short GI, LDPC and STBC
 of the received frames
To: Ho Jie Feng <hjf3108@gmail.com>, pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
References: <20261229124921.699650-1-hjf3108@gmail.com>
 <20261229124921.699650-2-hjf3108@gmail.com>
Content-Language: en-US
In-Reply-To: <20261229124921.699650-2-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/12/2026 14:49, Ho Jie Feng wrote:
> The chips support reporting these details.
> 
> Add them to struct rtw_rx_pkt_stat and pass them to mac80211.
> 
> Some chips have LDPC and STBC only in the PHY status, which only the
> first frame of an A-MPDU has. Remember them for the other frames, which
> have the same TSF.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  drivers/net/wireless/realtek/rtw88/main.c |  6 ++++++
>  drivers/net/wireless/realtek/rtw88/main.h | 11 ++++++++++
>  drivers/net/wireless/realtek/rtw88/rx.c   | 25 +++++++++++++++++++++++
>  3 files changed, 42 insertions(+)
> 
> diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
> index e0aee595e470..3a9e89d3572d 100644
> --- a/drivers/net/wireless/realtek/rtw88/main.c
> +++ b/drivers/net/wireless/realtek/rtw88/main.c
> @@ -2305,6 +2305,12 @@ int rtw_register_hw(struct rtw_dev *rtwdev, struct ieee80211_hw *hw)
>  	ieee80211_hw_set(hw, TX_AMSDU);
>  	ieee80211_hw_set(hw, SINGLE_SCAN_ON_ALL_BANDS);
>  
> +	if (rtwdev->chip->rx_enc_flags) {
> +		hw->radiotap_mcs_details |= IEEE80211_RADIOTAP_MCS_HAVE_FEC |
> +					    IEEE80211_RADIOTAP_MCS_HAVE_STBC;
> +		hw->radiotap_vht_details |= IEEE80211_RADIOTAP_VHT_KNOWN_STBC;
> +	}

What is this for? The patch summary doesn't mention radiotap. This is
the first time "radiotap" appears in rtw88 source code.

> +
>  	hw->wiphy->interface_modes = BIT(NL80211_IFTYPE_STATION) |
>  				     BIT(NL80211_IFTYPE_AP) |
>  				     BIT(NL80211_IFTYPE_ADHOC);
> diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
> index f10733ddfd76..c8d089ade767 100644
> --- a/drivers/net/wireless/realtek/rtw88/main.h
> +++ b/drivers/net/wireless/realtek/rtw88/main.h
> @@ -646,6 +646,9 @@ struct rtw_rx_pkt_stat {
>  	bool decrypted;
>  	bool is_c2h;
>  	bool channel_invalid;
> +	bool sgi;
> +	bool ldpc;
> +	bool stbc;
>  
>  	s32 signal_power;
>  	u16 pkt_len;
> @@ -1245,6 +1248,7 @@ struct rtw_chip_info {
>  	bool hw_feature_report;
>  	u8 c2h_ra_report_size;
>  	bool old_datarate_fb_limit;
> +	bool rx_enc_flags;
>  
>  	u8 default_1ss_tx_path;
>  
> @@ -2125,6 +2129,13 @@ struct rtw_dev {
>  		u32 seq;
>  	} h2c;
>  
> +	/* from the last phy status */
> +	struct {
> +		u32 tsf_low;
> +		bool ldpc;
> +		bool stbc;
> +	} rx_enc;
> +
>  	/* lps power state & handler work */
>  	struct rtw_lps_conf lps_conf;
>  	bool ps_enabled;
> diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
> index fde21c840ac0..793e62a68c3c 100644
> --- a/drivers/net/wireless/realtek/rtw88/rx.c
> +++ b/drivers/net/wireless/realtek/rtw88/rx.c
> @@ -218,6 +218,15 @@ static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
>  	else if (pkt_stat->rate >= DESC_RATEMCS0)
>  		rx_status->encoding = RX_ENC_HT;
>  
> +	if (pkt_stat->rate >= DESC_RATEMCS0) {
> +		if (pkt_stat->sgi)
> +			rx_status->enc_flags |= RX_ENC_FLAG_SHORT_GI;
> +		if (pkt_stat->ldpc)
> +			rx_status->enc_flags |= RX_ENC_FLAG_LDPC;
> +		if (pkt_stat->stbc)
> +			rx_status->enc_flags |= u8_encode_bits(1, RX_ENC_FLAG_STBC_MASK);
> +	}
> +
>  	if (rx_status->band == NL80211_BAND_5GHZ &&
>  	    pkt_stat->rate >= DESC_RATE6M &&
>  	    pkt_stat->rate <= DESC_RATE54M) {
> @@ -264,6 +273,20 @@ static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
>  	}
>  }
>  
> +static void rtw_rx_remember_enc(struct rtw_dev *rtwdev,
> +				struct rtw_rx_pkt_stat *pkt_stat)
> +{
> +	/* only the first frame of an a-mpdu has the phy status */
> +	if (pkt_stat->phy_status) {
> +		rtwdev->rx_enc.tsf_low = pkt_stat->tsf_low;
> +		rtwdev->rx_enc.ldpc = pkt_stat->ldpc;
> +		rtwdev->rx_enc.stbc = pkt_stat->stbc;
> +	} else if (pkt_stat->tsf_low == rtwdev->rx_enc.tsf_low) {
> +		pkt_stat->ldpc = rtwdev->rx_enc.ldpc;
> +		pkt_stat->stbc = rtwdev->rx_enc.stbc;
> +	}
> +}
> +
>  int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
>  			 struct rtw_rx_pkt_stat *pkt_stat,
>  			 struct ieee80211_rx_status *rx_status)
> @@ -328,6 +351,8 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
>  	if (pkt_stat->phy_status)
>  		rtwdev->chip->ops->query_phy_status(rtwdev, phy_status, pkt_stat);
>  
> +	rtw_rx_remember_enc(rtwdev, pkt_stat);
> +
>  	rtw_rx_fill_rx_status(rtwdev, pkt_stat, hdr, rx_status);
>  
>  	return 0;

