Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127125;
	b=nPQ+iumiAHrMTO4Q+ZhxcNxW4gR8LkTlJPUD+e9rmF8LGIQZ4bbCoUwG34d0CSPALWWT
	 K8MfAVOYPPINlj6QGdpDs73jR2qZXrnERHr7/akj/dLdzwsyN2ii3horlhHHMa41S+ZwQ
	 T/XZWMY8rYCzhLAm8EIP/hH4fKlVMeMqG0yCAJREwuYp6La0e4qCIw+ojnWYM2fzaLxKS
	 Zft1xcTQRVz+/BLE6w/tE1kg6RcVxInRcoxaXxX2ne2bL0PQ5PVnZEy+o35RLJTfvmVqt
	 u6cbLTpBxnt83yzirH7BxYABf54xmotqqHE1dF8BdrPQkdskW6M9wWdXZAFDCwFmSiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p0K0f2EmbJeAUUNH2IYSvr0dlT0+IO75MNcMhHHgAxU=;
	b=PitAHo+u54f0jbnKcKiBaNZRvvpx71pjDQMVOtPilPxfCp3R5EUQU8rbEu71QDkHMurH
	 iclXPi04FJbDB0CeHhNzCQKoFYT023DnIK78o/LbMedNOS6BGmPXdnjeDYwHLGJ4Kl8jq
	 Qq3f6n/j6QGqrh+9mS6cYt/4XcLF1vYMCum2EgqGM4N3ax8BcLWi6aEawnCxkuMCPNePP
	 5bVcJ1lfkG//pNcdPCRTMi7RTBXhEQOCYZO72hBgGbfwtnNOg19S7snmzNGstdHEziwbp
	 avbIZ7GdKu4R476bqS2fBb19n/fbIZyGcnHaA6psmp6ouPmpLyBo/94NevblyThpDpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Va7ROBGl;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9F1606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 12:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9F1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Va7ROBGl
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa5103so6973278f8f.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 04:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796127123; x=1796731923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0K0f2EmbJeAUUNH2IYSvr0dlT0+IO75MNcMhHHgAxU=;
        b=Va7ROBGlU7yMXcnlda4nhk3od8WiICHSpezbnnoCU7kpAo9KgxQDGEvLopxy6OIKij
         TACfvggdWD0EKbyQQDiNayyw4sfTvj9ZAKypCezRPMYp+rt0phTbsXke7c2X+Q1tjD7f
         a0femDUUM3E2EhA0RJ3bpQI0NOfIKdW4hTHCJL22/dJ3MMA3mnA1tlpgX+hrggb5fJXB
         BDS1cip1Aaem6MKaLRyixNw3Po2PGlcaSxX54MuNTx6ZTX79gs5iUX7pEH5bBMjTfuqd
         UZPbikcR4mqF52KrCVZ+3rvy29SngrD7esbnCvsLYW35E3mPFwj7/zYSGIQ1fyzUPYKH
         Rr7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127123; x=1796731923;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0K0f2EmbJeAUUNH2IYSvr0dlT0+IO75MNcMhHHgAxU=;
        b=RS7gEYKW74vfMMFij7vLow69uMvQByGrI57P1W5QQTn40T5hgowEiXmopOILRHsd+D
         evWQadqUiw3uMHbvNKqIoaY1keIE36WAfAjxYI+ekIPtkeWKYecTSD7X1kW5qxAK7ILV
         njvZ6Al9FoaNHj60ho3LG9Rir2MXkaJaJsALwtGbjuM8uNpjDq4yeMsiqfth82v/sXsQ
         SIqmP+DZ7UPB3JdEcrYatGtnDoA46XQk4PETFm+3d/OCCxYx/1jRpNjikmVF3A9HAK83
         N3ze0bIS87AucveCVRqkSYl7nApkgzQSSQgpwxHDcjTKkMaKsWmLUNeX/1LcoPxOpqkz
         q6QA==
X-Forwarded-Encrypted: i=1; AL+hErEqyjMHshp0Nsli0GAW9BTKkxi+a30lIPRwW5HZDNuSJbPlEX7g2dLTdl6CefLtF1gfuU0EfpAsV2akbotKhw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9MOomnF4l7Tk9XJYxPlucsQG8jjCSCVAi8AmdktrSkoxvtx1Je
	nHhGii5CMegSlcU+ibUvOZH7vkPBM36k8ZtjnniGCSLKJQi/PcMZBXc6
X-Gm-Gg: AZFdTZeBVFtNjRZvLyWd8DT1KtMzeurzgmaqiTQqu+iyrQABoAVatdhjkMALGDAKQ7A
	8DRi0SVV7XdU95OzDXYZXShztdZKBad7/DS9cytDgZP9HEzdySLrYYLaJAGMD+YW+o4ge2T5FgM
	83nUASgiVka/39rNQVsGfV9l0Jjk+s5AOyw5B/aoirysxyeYYPN+d2khgNWQ1GNf7fD/jmuirWM
	XGUJqI04VzP7vyaZsdEPgXt++lvmqPSYjPr9VDvzTvea+GSCXXWuslRvAKYQoiBOLd38jkNtVF2
	J1qxlqdCTCUVHjJoSqwZ31nENkC3mKXnRGQbqKPVvbYpWDEdlHVzrwW5pytb/NX/E9Dl1lg2gch
	HE6DNgM+6ZW7g98UtpA6YrN6ygYw9NajA9dcTgb4Sivdc2/L57q+hnr8nOcpmHKNaEcM4AqW8Hc
	nwGUXNAQkM7kx2EW8dc3nkI23kMBs8FWxrJTzQsCBEpTFCEYxxNin+q6LJZH/4hfAdj5sbCjuDu
	Wufo6lCp7IxCO+Uz8+DBWw80LDHsCNL/s/nwQ8GSrK7xXpncG7ny5VoYw05cynIvBGJSlKL3cl5
	Sp+AK41iji0HdYOy9gg0oFmT5ef3PC0cVxrN
X-Received: by 2002:a05:6000:4310:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4abb5eabd28mr70663495f8f.35.1796127123317;
        Tue, 01 Dec 2026 04:12:03 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm3122050f8f.32.2026.12.01.04.12.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:12:02 -0800 (PST)
Message-ID: <16b1d1b0-4e83-49c2-ac6a-9d52c07c81e0@gmail.com>
Date: Tue, 1 Dec 2026 14:12:00 +0200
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
Subject: Re: [PATCH rtw-next 2/2] wifi: rtl8xxxu: let the 8188e append the FCS
 to received frames
To: Mehmet Fide <mehmet.fide@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
 Martin Kaistra <martin.kaistra@linutronix.de>, Kalle Valo
 <kvalo@kernel.org>, Taehee Yoo <ap420073@gmail.com>,
 Andrea Merello <andrea.merello@gmail.com>,
 =?UTF-8?Q?Georg_M=C3=BCller?= <georgmueller@gmx.net>,
 Shreyansh Khajanchi <hi@shreyan.sh>, linux-wireless@vger.kernel.org,
 mehmet.fide@screeningeagle.com
References: <20261201093430.1771546-1-mehmet.fide@gmail.com>
 <20261201093430.1771546-3-mehmet.fide@gmail.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <20261201093430.1771546-3-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 01/12/2026 11:34, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> Without RCR_APPEND_FCS the 8188e reports some MPDUs of an A-MPDU
> 4 bytes short, while their retries have the right length. With CCMP
> such a frame loses the last 4 bytes of its payload when mac80211
> strips the MIC.

There is an old bug report about this:

https://lore.kernel.org/linux-wireless/bfe732f4-60dd-4d78-1259-5f9f6c11adbc@gmail.com/T/#u

> 
> An RTL8188EU station of an MT7921AU AP with WPA2 got the ARP reply of
> the AP 38 bytes long after 5 of 45 connections, and could not reach
> the AP. As an AP, with the AP mode patches for it applied, the
> RTL8188EU got the ARP requests of two MT7921AU stations short after
> 21 of 45 connections.
> 
> Let the 8188e append the FCS, as the vendor driver does, and remove it
> from the length of each received frame. No ARP frame arrived short
> then, in 45 connections as a station and 45 as an AP.
> 
> Fixes: 3dfb8e844fa3 ("wifi: rtl8xxxu: Support new chip RTL8188EU")
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---
>  drivers/net/wireless/realtek/rtl8xxxu/core.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
> index e578b0aba0ac..afdcb80adfa0 100644
> --- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
> +++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
> @@ -4180,6 +4180,8 @@ static int rtl8xxxu_init_device(struct ieee80211_hw *hw)
>  	val32 = RCR_ACCEPT_PHYS_MATCH | RCR_ACCEPT_MCAST | RCR_ACCEPT_BCAST |
>  		RCR_ACCEPT_MGMT_FRAME | RCR_HTC_LOC_CTRL |
>  		RCR_APPEND_PHYSTAT | RCR_APPEND_ICV | RCR_APPEND_MIC;
> +	if (priv->rtl_chip == RTL8188E)
> +		val32 |= RCR_APPEND_FCS;

I think you can add it for all the chips...

>  	rtl8xxxu_write32(priv, REG_RCR, val32);
>  	priv->regrcr = val32;
>  
> @@ -6577,6 +6579,8 @@ int rtl8xxxu_parse_rxdesc16(struct rtl8xxxu_priv *priv, struct sk_buff *skb)
>  
>  			skb_pull(skb, drvinfo_sz + desc_shift);
>  
> +			if (priv->regrcr & RCR_APPEND_FCS)
> +				pkt_len -= FCS_LEN;

... and set RX_INCLUDES_FCS instead of removing the FCS.

>  			skb_trim(skb, pkt_len);
>  
>  			hdr = (struct ieee80211_hdr *)skb->data;

