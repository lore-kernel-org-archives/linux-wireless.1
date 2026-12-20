Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774088;
	b=kb2P467QOElQCEmNvWk+5oBIFkvGvL4aoav0DDoEVor3KrLBxgzvIhMnqJWR5/gNJpkb
	 gvcWF8iTsYFmAF6vbrqBGrsOhGEQWLHvHq+73FB+v5L5i4CJ+unmkBsLw5rCt+bfHiAyo
	 feWQIAkbMEwPJvT6AHL/opRgdyAcHq6NxvhD/z/cSjrn6TN83Bg6TNtcfSkp+L6PptaXl
	 nihLj30DFZ+TQMXCGstgXSG4BIqSOsw1IkK9mUm58gatwZ+kl1im1wr94TRDdR9c8njws
	 obDYeFTwUfD9BGiyZ6FWuXxgn7TgOFn+wb0N+fAB7d3SB3iKu51QTCxq5VAQxK+MB0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774088;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
	b=VeddjeLd3TVBHEsfw/KDPGuHfyKeXSn0wGVs1LfuRqUa1pTUEYQkz22LEhc94Uf//4tR
	 6eVHCUvHb3ekgy9+NdeMLyjeOpnWqVk5ylDIAUb/3+RUJ1ehLhK3C0lWmaviJi6KwvF7N
	 7DfZogU/HFlMA9a3xiHuRfSg7rDcXa+cFWW4ia2LBvuz8a1EHAg7v3gObpWu8IC7JH009
	 s5MllHcY9+uAI5EkDNRgYf21xwQNSXzVYTt7n1SGzHYEbqOtav/1NEmWmpRQqVxpKYRXe
	 tpPvjJYmCoz6cvxc0sgz28v0X8X5IpOEc2Cjfmw28tEW9GMg+3cm8AYlKkOoZ4su25A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X4VvD+bA;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6FE606A33F
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 13:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6FE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X4VvD+bA
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so41638a91.2
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 05:41:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774087; x=1798378887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
        b=wZrgEE/QYh2jNGDgHeeOLp61sK9Re/IbQ1xDTj/3HE+dsveoRrckIlKyfUTY8FwqUP
         U0xltjt6XhxIvNbQbhcuYjpPNk0aHBLXqycVxr2xUMIZxSpTSbbYerQE8l7/jBniNAVn
         g2to6h8rjiIpivj21LCsyfywrpwLBuW17eOZgAS9RrXv+eXcmldPdhQ078dPzfwbzZCC
         x3Dux364038rXMJbO3AAyeCCDUECyQp+ctsabRo4UgkxDBLrCH07rdHHUHKlips2I6J9
         q+j0/q9F/i1O0nwtkCp8E4t1AsKeT7c2TAvOsCSq07XTD4Hi8ryGgUwx//qrqcQYUmFT
         PA7A==
X-Forwarded-Encrypted: i=1; AL+hErEQ7dqO9t2tZ6oDX3YYxDYLAdF5Li8K8KD9aAKNg2OYG+bh4rYlexxjRACpEDjnV/lEx7RM8HH40fCGXRILIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVbr2XhAEqY0O72OJlHO/KtV7lfuAnv/QByDX98zShd01fUmSI
	U6gfU+mVH6mNa+i8WtVwAL6qxK7wK2QLrQWAePfIzxJXN4dzBHa9AcqHyA/yjLqFjyxDJVDXsgk
	/8VOOLrAjzMMr3vAgePUGWZQB/yaetoMvmTXOcigCFzarnJsm+rqEj+1STO4AtbWVAfmXl/OBja
	meBp/AY6V8f/vVPY8pF49eJl7tJZx60Wc5Wxt8FWz1SF7G1cSdm46oLKluO7Av+E2dv/gVPaAT/
	TIfOonaX1fKR89XtyTUK7x5jSPt
X-Gm-Gg: AZFdTZeo7MrWKXd8pcTyfxSchhzBtjT3H+NFq1eFpf4XBclS46tIGKdfIICNElrim6K
	pyfoUl1on2VqYYlNdGitmhIsQzm2P1utEWO54UM33XN1ROGqLxxDZvjwgF1SUekifyd2pNVnKKP
	pIknaDS9MXoVRnD2Q/eUA2qfglbfbFH44KZWpCm0yaEtFfjrZe9XoX+WWmBj5umjsCb7DY7hDk3
	xeKa9mx4qc4UMStvuBkMtzdTiWehNsUiiKuobr9UUCgh2NgaWeqDVAMb3yAdSnXSNuwdwRLzs5M
	jahrA+PEAA2ve9JR9qv0Oa7x9PJpzfrOo+kT6VnT9Um4EEvEfSZzWQo9mcXT1XrdAurHRxS7je1
	oV5oTxLVSV6LZLb2yWwUr0w10mfFUOPY3D7/88/QQyQQ0BDa200UD6ZN+uAvsJt1lcH4Xd5UqaU
	mo1u9Y621VCst/DXmO7rNd9fK7RUihb3mjK3p9t5wiMTcf/JU=
X-Received: by 2002:a17:90b:5650:b0:3b9:48d8:46d5 with SMTP id 98e67ed59e1d1-3b9b69413damr3342699a91.42.1797774086995;
        Sun, 20 Dec 2026 05:41:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b6ffc46fsm3004690a91.1.2026.12.20.05.41.26
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3639719eec.1
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 05:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774085; x=1798378885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
        b=X4VvD+bAN2W7ZXiie5Ur0LO6TCNCj3viQhPUDnukaRzxjNssftwy2VCSQq+eswLeD5
         0bF10kxcfRtAQ8jpYXahfX88a260I9BvMhj19NmxDL2R/hRjq1GhuSIKivtYsf0CKsFp
         +Vvv0x8PwkuJJhMAe3JFX1RsS+/k4RCxxeRl0=
X-Forwarded-Encrypted: i=1; AL+hErGn5PCdAZzkfpwU+LWhugAJd/wbfE/1EYt5ZSMdmapPcZmkdgNtVPmj2IxV5GWklNgZF8rMkr4Cx+kEuo27zg==@vger.kernel.org
X-Received: by 2002:a05:7300:6da0:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38a9cfa3699mr5858075eec.19.1797774085171;
        Sun, 20 Dec 2026 05:41:25 -0800 (PST)
X-Received: by 2002:a05:7300:6da0:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38a9cfa3699mr5858049eec.19.1797774084581;
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Daniel Berlin <dberlin@dberlin.org>,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Neal Gompa <neal@gompa.dev>
Subject: Re: [PATCH wireless-next v2 3/4] wifi: brcmfmac: Add support for the 6 GHz band
Date: Sun, 20 Dec 2026 14:41:11 +0100
Message-ID: <20261220134112.1913270-3-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-3-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-3-0b38e2811716@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 08 Dec 2026 11:05:19 +0000, Michael Reeves wrote:
> Enable 6 GHz band support when reported by the firmware and HE is
> enabled. This includes registering 6 GHz channels, populating band
> bandwidth capabilities, adding regulatory rules, and parsing 6 GHz
> chanspecs in channel lists and scan results.

[...]

> @@ -234,7 +272,9 @@ static const struct ieee80211_regdomain brcmf_regdom = {
>  		/* IEEE 802.11a, channel 36..64 */
>  		REG_RULE(5150-10, 5350+10, 160, 6, 20, 0),
>  		/* IEEE 802.11a, channel 100..165 */
> -		REG_RULE(5470-10, 5850+10, 160, 6, 20, 0), }
> +		REG_RULE(5470 - 10, 5850 + 10, 160, 6, 20, 0),
> +		/* IEEE 802.11ax, 6 GHz */
> +		REG_RULE(5935 - 10, 7115 + 10, 160, 6, 20, 0), }
>  };

5935 MHz is 6 GHz channel 2. It is a 20 MHz-only channel and cannot be part of
a 160 MHz channel. Please give channel 2 its own rule with a 20 MHz maximum,
and start the rule allowing widths up to 160 MHz at 5955 MHz.

[...]

> @@ -7608,6 +7658,18 @@ static void brcmf_update_he_cap(struct ieee80211_supported_band *band,
>  		mcs->tx_mcs_160 = cpu_to_le16(0xffff);
>  	}
>  
> +	if (band->band == NL80211_BAND_6GHZ) {
> +		u16 capa;
> +
> +		capa = FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MIN_MPDU_START,
> +				  IEEE80211_HT_MPDU_DENSITY_8) |
> +		       FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MAX_AMPDU_LEN_EXP,
> +				  IEEE80211_VHT_MAX_AMPDU_1024K) |
> +		       FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MAX_MPDU_LEN,
> +				  IEEE80211_VHT_CAP_MAX_MPDU_LENGTH_11454);
> +		data->he_6ghz_capa.capa = cpu_to_le16(capa);
> +	}
> +
>  	_ieee80211_set_sband_iftype_data(band, data, 1);
>  }

The SM power-save field is left at zero here, which advertises static SMPS.
Please set IEEE80211_HE_6GHZ_CAP_SM_PS from the firmware capability, or use
WLAN_HT_CAP_SM_PS_DISABLED if SMPS is not supported.

Regards,
Arend
