Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142966;
	b=GMtFhue/YpQRelG6nl14gqw0jofXUcZgzEu+30g2TxXLsys+mhEowAnmFBXCGetebsyF
	 xETEbPIKadSjW2oyTgUj+8E9ugJUYbVyCp7Ws57bcAxmE/HkQC82K4iDT14H+YjOZb3Nn
	 MUahvE8CoGQ0J4c4aa3qCp0X9b1G0Ga9iNeroDMkJumkR+0E/6UmFjY+Oh7kLyDFltJ7z
	 r1fzauXkhObLobS65kcGyMCTGsu//q3nD4hxTNtUfl9HiJfpe9dMrllQv7uGQtNBE3puQ
	 QDP+QDqH2mwYQaoZqBzzlgOSVQ3PrluZ6kD7kgMLdBjwmvTPbEbRB4TU2VuyhBUp0yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WqEwzTj/bAE5IwbTfbJLEibd0MIl8UYHl/Fk+mgC4vg=;
	b=xsvi7GFRCTrxEWKZGF+wQ8WXmRoiXsIZ1O9hSCU1RR4h9ZjJ9z1JJKAgLGaLp0DvUJsR
	 6suhqf0a9tMIWHMalcGZBPOKJbY8p4eb+5Dfzjq/TwG47B99jAeEkpb/gPL1gRKzlBYnK
	 J4F41L+lq0TaS18qVVt0Z2gbcH5iygt//u0Ah5PX+8ez2J5r2bvj14t2aGYnqGTYJVQAs
	 O127mwdqivoqCr16DRaWpEOcJWR6B2UlWLhfAi/wM4SfeKIqAqNp41B6tOoRZbWhhM/M9
	 gar0Yv3qa/b95DMnzRgEudJDNI3Pumnlf6mgQBNgIt/mt5YL946IPk84yh13YlCbfCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mtu.edu;
	spf=pass smtp.mailfrom=mtu.edu;
	dkim=pass header.d=mtu.edu header.i=@mtu.edu header.a=rsa-sha256 header.s=google header.b=M59IE3L5;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2D9606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 16:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mtu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mtu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mtu.edu header.i=@mtu.edu header.a=rsa-sha256 header.s=google header.b=M59IE3L5
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ab5e64742so7238552eaf.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 08:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mtu.edu; s=google; t=1796142964; x=1796747764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WqEwzTj/bAE5IwbTfbJLEibd0MIl8UYHl/Fk+mgC4vg=;
        b=M59IE3L5It78jla+RRgDjAsdVu+9aq/a5Zd1ZE+JnPR8FnusOf4xbsmSKNWvJ6QF/A
         8W06SSaTPSAmrjtcmN9flqsFmsRI/ReHGy0DAAjvnrC/VjZifsWMEeZoBOimSNUtj3Nh
         LZxHG7F9FQoynS4lzXeKgtZIqqi5tH6+TRSh7H5FgA+plLXj6s29NUOgV85+1goExpwJ
         nJaFr7mEcqZx4zSQdcVOqqUz33T6WpCVLVRunlHNBUsfKbOLxC70OnwIBZdV35FX+vxb
         r/ctbu0tcfHQhhVzKkRneVV6GVp07gv/wDnF4Ke7tpyMRzFgiQ/8S4WF+6yeSp0VI33e
         RLtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142964; x=1796747764;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WqEwzTj/bAE5IwbTfbJLEibd0MIl8UYHl/Fk+mgC4vg=;
        b=SrOnXFwYslcA1BiuqOsxreppbUmxhuxOOFK0stnoKj+4eq9qG5phd0KqooR1E6Z0O7
         zbNJFDB22J5CvAArlwf/lYCq3IB7ZQXSQYbTbO6Q2D1E99lWgjyQBEZ2GhWA2kJ242Mf
         nma2TQy32KMjQYX6U5rR1mKCIW67T5QXUTRZStMGt4lfyz2WMQ7KhcHQYWiqnigR6MyI
         CT46AXM1d5qtnydq/BYeSjc6MeHmuMPI+IED55aqvi7ag3nNvn5JwkjrmdkUh8zBf57q
         ve/lr1a+5GMkpRMW3us28T1/LicsFQTHny5okIwKfHKhUnOrbQ2ZHrvUpFI+7NIbiWjs
         GfDA==
X-Forwarded-Encrypted: i=1; AL+hErH5RJSkYbP69qZgWDp4rPzrYNtkcRQA7t1VEG1qMsKyPaTa/2lUzxZgfDHdPgUm63VxmBf+P0JAClnPeYE7+g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9OqqYD2zGWqEH5rqy66gxEQbrsTXZGFr75RFe/H18Cz1TMoDt9
	hzHiXMP1VmAH+om+2ziPeFJ9gL2xvBl3iQ+Reyfn81bCQ4WDMXk2v260ZM5mxgjBEg==
X-Gm-Gg: AZFdTZda1iiyzaiWZhcz8lrNA5tzsxFLQhiqS6XdvcJmFBq7YN2g67i7WgQJUIsTtH0
	7+fABT4YGyRqkiBRAhQ57r0wCKZgzJiUb+rOFJbF4Rd6zKzZPMqgRYvVCkAiQhgmjSKBk5CCJhI
	qis9KeGRR3/Ih/0+I1gpHhTyCVV5HeHjmBLo5ZyOr/t7iXx+RiFPBb3Jw4cIMD25YbzKD5vMRAe
	X1aKjnKDFJU6HX9sZ110om+9xT51rdMYKVw4ZZDbBBrYoeS7IbAZeM3hGN+YdmemFd3UvWD+oqL
	Q6Nq8EkZZa78oLXl0TrQ/HY1l99ftmXkccffnf4UEBRJiElIG/7Xk1lLlqH1aSkYl+oS6ARhrYw
	fdauy54ms4j9sy9As6iTR2EaDLMr4N6G+VItCJYXzVEadTBOWGy1+bsRUj8Cy7jrz4hOuj60+Cw
	SEzf9IwMcVd3lKHwnrN1bj2+CwmMGVJlmp2ykNdnEvcbxvw7Ec6Bttibo/u7+s93dXiUAHhZaJr
	cgrS4oYeKsUKxbFy2anQhGj5frutG30vT8pVAjdu2FCuD101QRmkT7yw4SfrHblFkNf1xlBakRS
	IcEExv7JWntAfuBJ2m3oZjz1fCpJbw0EaZUdbUOjCCuK+p9bPQJli49SIZbgicass1h+8zekBFU
	=
X-Received: by 2002:a05:6820:1c85:b0:71a:eeee:a49c with SMTP id 006d021491bc7-71b47e16d7dmr27947849eaf.88.1796142964439;
        Tue, 01 Dec 2026 08:36:04 -0800 (PST)
Received: from ?IPV6:2600:6c47:a200:6200:afa0:6442:e8ab:2fa2? ([2600:6c47:a200:6200:afa0:6442:e8ab:2fa2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc55895b9csm30098205fac.0.2026.12.01.08.36.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:36:03 -0800 (PST)
Message-ID: <af26206e-5d76-4063-8ebf-c826ccf853bd@mtu.edu>
Date: Tue, 1 Dec 2026 11:36:02 -0500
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
Subject: Re: [PATCH v2] wifi: mt76: connac: honour injected HT/VHT rate and
 bandwidth
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, Sean Wang
 <sean.wang@mediatek.com>, Devin <lucid_duck@justthetip.ca>,
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
References: <20261104142737.186484-1-albecken@mtu.edu>
Content-Language: en-US
From: Aaron Beckendorf <albecken@mtu.edu>
In-Reply-To: <20261104142737.186484-1-albecken@mtu.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Devin,

Thanks for putting together this follow-up series on top of v2, and
thanks to both you and Martin for the thorough testing on MT7921AU and
MT7922.

The split across the four patches looks clean and addresses the
remaining radiotap injection gaps on connac2 without changing the normal
managed TX path. From my side, v2 needs no further changes and is ready
to serve as the base for this series in mt76-next.

Acked-by: Aaron Beckendorf albecken@mtu.edu

Thanks,
Aaron

On 11/4/26 09:26, Aaron Beckendorf wrote:
> On connac2 parts the fixed-rate TXD path uses the basic rate from
> mt76_connac2_mac_tx_rate_val() and ignores the rate carried in an
> injected frame's radiotap header, so monitor-mode injection always goes
> out at a legacy 20 MHz rate and cannot choose the modulation or channel
> width.
> 
> When info->control.rates[0] contains an HT or VHT MCS, set the TXD6 rate
> from it instead: mode (HT/VHT), MCS, NSS, and the channel width from the
> rate flags; for HT the whole MCS index is used, as mt7615 does. Legacy
> injection and the normal (non-fixed-rate) data path are unchanged.
> 
> This makes 20/40/80 MHz HT/VHT injection work on mt7921u. mt7925 and
> mt7996 build their own TX descriptor and are not affected.
> 
> Signed-off-by: Aaron Beckendorf <albecken@mtu.edu>
> ---
> v2:
>  - HT: use the whole MCS index in the rate index field; the v1 mask
>    (tr->idx & 0x7) dropped the second spatial stream, so HT MCS 8-15
>    went out as 0-7.  Caught in review by Devin <lucid_duck@justthetip.ca>.
>  - Also set the 160 MHz width; the shared mt76_connac2_mac_write_txwi()
>    is used by the 160-capable mt7915 family and mt7922, matching mt7615.
>  - Drop the mt7925u claim; mt7925 has its own mt7925_mac_write_txwi()
>    and never reaches this path.
> 
>  .../wireless/mediatek/mt76/mt76_connac_mac.c  | 37 +++++++++++++++++++
>  1 file changed, 37 insertions(+)
> 
> diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
> index 8481eac8d783..e62d39cb1ba5 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
> @@ -602,6 +602,43 @@ void mt76_connac2_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
>  		u32 val = MT_TXD6_FIXED_BW;
>  		u8 spe_idx = mt76_connac_spe_idx(mphy->antenna_mask);
>  
> +		/* Honour an injected HT/VHT rate and bandwidth from radiotap:
> +		 * connac otherwise transmits at the basic rate picked by
> +		 * mt76_connac2_mac_tx_rate_val(), so monitor injection cannot
> +		 * select the modulation or channel width.
> +		 */
> +		if (info->control.rates[0].idx >= 0 &&
> +		    (info->control.rates[0].flags &
> +		     (IEEE80211_TX_RC_MCS | IEEE80211_TX_RC_VHT_MCS))) {
> +			struct ieee80211_tx_rate *tr = &info->control.rates[0];
> +			u8 mode, mcs, nss = 0, bw = 0;
> +
> +			if (tr->flags & IEEE80211_TX_RC_VHT_MCS) {
> +				mode = MT_PHY_TYPE_VHT;
> +				mcs = ieee80211_rate_get_vht_mcs(tr);
> +				nss = ieee80211_rate_get_vht_nss(tr) - 1;
> +			} else {
> +				mode = MT_PHY_TYPE_HT;
> +				/* the HT rate index encodes NSS in its upper
> +				 * bits, so pass it whole, as mt7615 does
> +				 */
> +				mcs = tr->idx;
> +				nss = tr->idx >> 3;
> +			}
> +
> +			if (tr->flags & IEEE80211_TX_RC_80_MHZ_WIDTH)
> +				bw = 2;
> +			else if (tr->flags & IEEE80211_TX_RC_40_MHZ_WIDTH)
> +				bw = 1;
> +			else if (tr->flags & IEEE80211_TX_RC_160_MHZ_WIDTH)
> +				bw = 3;
> +
> +			rate = FIELD_PREP(MT_TX_RATE_MODE, mode) |
> +			       FIELD_PREP(MT_TX_RATE_IDX, mcs) |
> +			       FIELD_PREP(MT_TX_RATE_NSS, nss);
> +			val = MT_TXD6_FIXED_BW | FIELD_PREP(MT_TXD6_BW, bw);
> +		}
> +
>  		/* hardware won't add HTC for mgmt/ctrl frame */
>  		txwi[2] |= cpu_to_le32(MT_TXD2_HTC_VLD);
>  
> 
> base-commit: 991a73f4909f1348ffb4b38765cdb522a775e4c2



