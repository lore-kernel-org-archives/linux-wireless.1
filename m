Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774091;
	b=SoitNrMdksICZhjr18HcRJpJiJNs6JrAS0bzGPurKgBgp5vwf7wQpdZy+tn+7x7QelHE
	 ++6K8W150GefYoZCyhf9L+B/RMW/EtcLVROvqBqEEck9STRsbY/YUFM4fsOkfx3ySHIF/
	 2HwDFDWBT1LmqOfPAmziwsaHAAC/CEDL/pQ1S83/l0HwtrMlmUqcHLRy/TOCoekA7iWdr
	 FXjfkHx7HlChkps362kZsroKNqQG+xBSKlDNFX0d+nhTzRQnZzbk6RmtfLnQMnoKxZYde
	 6brvCvBb7zmVgCzVqprZNfqOJIw+u8Q9DXfzhDkUTAay7UDMx5l4k7rNIGbme8Zjkww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774091;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
	b=KZ+BvWVNFvAt7D6pm9xblwgcK0yTBWghy2W7/tddsEow/X1yRfDnCK6gMX0oII++dvIw
	 Q1nPT2JQ1IsVxO9DJECemMGd5UPSj6WPhUmg1QLyXJTIb+yBC5kob9q6MinHVYbAO8OV2
	 Ust7sz4H1KgLHhB50m6pzil8fCU1mSaF9O+nKEv7PY9Wq/yMNh7juhBCTPzD0oQ7SpclG
	 fM3sMAD+zNxPvHb0n0s8TmzMVfOHHINYpMJPtHVsLrxWLZWRRqjRf62DbYOfFm/0ZXO/y
	 vWi36pIomBPyY/voZQVUm9ztVUD/fOSQj8L716bX5x8hzzQ6OvUA9qnwVLyRlWiFHEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="ai/8AzMc";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36016606A334
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 13:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36016606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ai/8AzMc
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so2086799a91.3
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 05:41:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774091; x=1798378891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
        b=gqlXnu1WVKSecOgRWkI3tSq4o+e8SMR8QrQD0G3sfFxqUplOMrMzsn8k2/oCnLvwzD
         jMxI7/6ceE8VqGwNzx021sMWKaGBdvFqekluuE/IQ8UPqjqHs0OFQWjmfSoPOuzXr6EH
         xfd4ierfZ4wt16GF6nHqA8pyVCFfQoE95FUuf6CQEJiIqUU8NxardE+7OdcDujmh+p2H
         QvNdhojiBjRaMh1W2peePiBHddeAkHlVE3MWZmiY09KJ6Srlv2rWqQ0VtwFInXhn03Hw
         ZFnhrNGNGmH1feyqGfqp5oPVAEqgKG+X56OK+tqFL+o/PhNKrIJfpeAGPksXJllXhCfJ
         bLaA==
X-Forwarded-Encrypted: i=1; AL+hErG3CpC/hgotZw4XDY+V2dwjIuAxKyDuLenGoh9qfI1pHVf/h9y7RdHHrbN4bisVpu1/ops/eJtlIsQwIgisEw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjegb4zcjNJXGUd2xFwquSBvJF+pzxHW0eTFbyUkP5bau95Jw2
	P4KD+/tjWdfLNFGM3lzwUu3k/tOuA90tpTf66lhVhDYo4kbyHgtBdu9URDYVyomhUaRmNVG8x7b
	ZUS7+jwuqN1vsy+SBjUTk+97RGD9b1JiCpVtepQbGgPoI63VP3zbeM0EkOyzi6usiDsqUE53jdb
	zYyQnOUWPSmBnC+i/UMePmJcE0hmJ1hY6oskdHfF4sS/G+B1UjX3SKUCdyd+2sq3XPgwJKOpdeR
	jcLghCIp4WtGVIs3DeoATqL3tDq
X-Gm-Gg: AZFdTZdlPt2e4WPH9AmDtd/4id8+g/9o3Nxw+4N8c82SpoPoPI7Vxnjf8+65UB7bQGa
	j5DHq8ULWVG5Iwo+VMrhr8DBG0bT7/DyyKnPAJuxTASfmrqyjnaYyQVOFfb8c7oCV2qdLCFTloh
	YHMUuFq7vMDy7A5EtInx7jvyjzwn+VKFq3Qtv5wV6OB32lrfXiOdvgwJLOSdNYNBB77i92zwcD2
	0SQ4h5o6JmToTHipTIhH5nlJR6Fx8wYc3HUtxJo5/yh8hVq9NEyINp9n8K92Y6opblHZpITqDlA
	yEGI5Ic2+xOtYPzvhtYsqRFy3UcRdU2oZ2WE/V/3e7kJ7Nw8KXjqBGbQMYq7EM5PdJP5ajXjR2A
	YukUD5FyXZskXpNiJ5LHOt/L8aGSCRLs3uQtvWPBbrYNUgxp04tu1KTGn5sMq1gk5hqRKU+VKyd
	JEvpfFmz0nBXFfUGlMbTdApcjb7fDoFSORxNi/u0BFhstsx0/6S0hv
X-Received: by 2002:a17:90b:4c10:b0:3b9:b405:aae9 with SMTP id 98e67ed59e1d1-3b9b6960626mr3311574a91.62.1797774090508;
        Sun, 20 Dec 2026 05:41:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c53f49dsm2187060a91.3.2026.12.20.05.41.30
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so6438683eec.1
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 05:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774089; x=1798378889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
        b=ai/8AzMcfegBZSMDe3K6RZI7WZVWpl1nv4a7jX9xfQhsbhwasxsqy7bAf/KrciU3pw
         p6Tgy+EryzcaHeu0ZJI1lMYOQaHIEkxs0yy6asZBQkAbTMkISWuYfAbYYxzyu1tWByb1
         aWQ64CAgWHkwxt6XunLEfIOLk8fVm4bx2PfX0=
X-Forwarded-Encrypted: i=1; AL+hErEGpPOPQMaZsDSxF6Q4mxZU7PVlUDJWHAlJFFGvm0wyHDgjcJUZCM7uyMddbchcvj1jqFQ3AJI4k5XvROqg6A==@vger.kernel.org
X-Received: by 2002:a05:7300:6d08:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38ab962e7f3mr1059436eec.3.1797774088339;
        Sun, 20 Dec 2026 05:41:28 -0800 (PST)
X-Received: by 2002:a05:7300:6d08:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38ab962e7f3mr1059390eec.3.1797774087533;
        Sun, 20 Dec 2026 05:41:27 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:27 -0800 (PST)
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
Subject: Re: [PATCH wireless-next v2 2/4] wifi: brcmfmac: Advertise HE capabilities
Date: Sun, 20 Dec 2026 14:41:12 +0100
Message-ID: <20261220134112.1913270-4-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-2-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-2-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:18 +0000, Michael Reeves wrote:
> Advertise HE capabilities for the station interface type when firmware
> indicates HE support, deriving bandwidth and MCS capabilities from the
> firmware limits and spatial chain count.

[...]

> @@ -7508,14 +7508,128 @@ static void brcmf_update_vht_cap(struct ieee80211_supported_band *band,

[...]

> +static void brcmf_update_he_cap(struct ieee80211_supported_band *band,
> +				struct ieee80211_sband_iftype_data *data,
> +				u32 bw_cap[], u32 nchain)
> +{
> +	struct ieee80211_sta_he_cap *he_cap = &data->he_cap;
> +	struct ieee80211_he_cap_elem *elem = &he_cap->he_cap_elem;
> +	struct ieee80211_he_mcs_nss_supp *mcs = &he_cap->he_mcs_nss_supp;
> +	__le16 mcs_map = brcmf_get_mcs_map(nchain,
> +					   IEEE80211_HE_MCS_SUPPORT_0_11);
> +	bool bw160 = bw_cap[band->band] & WLC_BW_160MHZ_BIT;
> +
> +	memset(data, 0, sizeof(*data));
> +	data->types_mask = BIT(NL80211_IFTYPE_STATION);
> +	he_cap->has_he = true;
> +
> +	elem->mac_cap_info[0] = IEEE80211_HE_MAC_CAP0_HTC_HE |
> +				IEEE80211_HE_MAC_CAP0_TWT_REQ |
> +				IEEE80211_HE_MAC_CAP0_TWT_RES;
> +	elem->mac_cap_info[1] = IEEE80211_HE_MAC_CAP1_TF_MAC_PAD_DUR_16US;
> +	elem->mac_cap_info[2] = IEEE80211_HE_MAC_CAP2_BSR |
> +				IEEE80211_HE_MAC_CAP2_BCAST_TWT;
> +	elem->mac_cap_info[3] = IEEE80211_HE_MAC_CAP3_OMI_CONTROL |
> +				IEEE80211_HE_MAC_CAP3_MAX_AMPDU_LEN_EXP_EXT_1 |
> +				IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
> +	elem->mac_cap_info[4] = IEEE80211_HE_MAC_CAP4_AMSDU_IN_AMPDU;
> +
> +	elem->phy_cap_info[0] |= brcmf_he_phy_cap0(band, bw_cap);
> +	if (band->band == NL80211_BAND_2GHZ) {
> +		elem->phy_cap_info[8] |=
> +			IEEE80211_HE_PHY_CAP8_20MHZ_IN_40MHZ_HE_PPDU_IN_2G;
> +	} else if (bw160) {
> +		elem->phy_cap_info[8] |=
> +			IEEE80211_HE_PHY_CAP8_20MHZ_IN_160MHZ_HE_PPDU |
> +			IEEE80211_HE_PHY_CAP8_80MHZ_IN_160MHZ_HE_PPDU;
> +	}
> +	elem->phy_cap_info[1] = IEEE80211_HE_PHY_CAP1_LDPC_CODING_IN_PAYLOAD;
> +	elem->phy_cap_info[2] = IEEE80211_HE_PHY_CAP2_NDP_4x_LTF_AND_3_2US |
> +				IEEE80211_HE_PHY_CAP2_UL_MU_FULL_MU_MIMO |
> +				IEEE80211_HE_PHY_CAP2_UL_MU_PARTIAL_MU_MIMO;
> +	elem->phy_cap_info[3] = IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_TX_QPSK |
> +				IEEE80211_HE_PHY_CAP3_DCM_MAX_TX_NSS_2 |
> +				IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_RX_16_QAM |
> +				IEEE80211_HE_PHY_CAP3_SU_BEAMFORMER;
> +	elem->phy_cap_info[4] =
> +		IEEE80211_HE_PHY_CAP4_SU_BEAMFORMEE |
> +		IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_ABOVE_80MHZ_4 |
> +		IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_UNDER_80MHZ_8;
> +	elem->phy_cap_info[5] =
> +		IEEE80211_HE_PHY_CAP5_NG16_SU_FEEDBACK |
> +		IEEE80211_HE_PHY_CAP5_NG16_MU_FEEDBACK |
> +		IEEE80211_HE_PHY_CAP5_BEAMFORMEE_NUM_SND_DIM_UNDER_80MHZ_2;
> +	elem->phy_cap_info[6] =
> +		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_42_SU |
> +		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_75_MU |
> +		IEEE80211_HE_PHY_CAP6_TRIG_SU_BEAMFORMING_FB |
> +		IEEE80211_HE_PHY_CAP6_TRIG_MU_BEAMFORMING_PARTIAL_BW_FB |
> +		IEEE80211_HE_PHY_CAP6_TRIG_CQI_FB |
> +		IEEE80211_HE_PHY_CAP6_PARTIAL_BW_EXT_RANGE;
> +	elem->phy_cap_info[7] =
> +		IEEE80211_HE_PHY_CAP7_HE_SU_MU_PPDU_4XLTF_AND_08_US_GI |
> +		IEEE80211_HE_PHY_CAP7_MAX_NC_1;
> +	elem->phy_cap_info[8] |=
> +		IEEE80211_HE_PHY_CAP8_HE_ER_SU_PPDU_4XLTF_AND_08_US_GI;
> +	elem->phy_cap_info[9] =
> +		IEEE80211_HE_PHY_CAP9_TX_1024_QAM_LESS_THAN_242_TONE_RU |
> +		IEEE80211_HE_PHY_CAP9_RX_1024_QAM_LESS_THAN_242_TONE_RU |
> +		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_COMP_SIGB |
> +		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_NON_COMP_SIGB;

Bandwidth and MCS are derived, but most of the advertised HE MAC/PHY feature
bits are hard-coded, including TWT, beamforming, UL MU-MIMO, DCM and feedback
capabilities. The `he` enable result alone does not establish that every
HE-capable brcmfmac firmware implements that feature set. Please derive these
bits from firmware information or restrict the table to hardware/firmware for
which the capabilities are known.

[...]

> @@ -7575,6 +7685,28 @@ static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)

[...]

> +		if (he_enable)
> +			brcmf_update_he_cap(band, &cfg->he_iftype_data[i],
> +					    bw_cap, nchain);
> +	}
> +
> +	return 0;
> +}
> +
> +static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)
> +{
> +	struct brcmf_pub *drvr = cfg->pub;
> +	u32 bw_cap[2] = { WLC_BW_20MHZ_BIT, WLC_BW_20MHZ_BIT };
> +	int err;
> +
> +	err = brcmf_setup_wiphy_caps(cfg, bw_cap);
> +	if (err)
> +		return err;
> +
> +	err = brcmf_construct_chaninfo(cfg, bw_cap);
> +	if (err) {
> +		bphy_err(drvr, "brcmf_construct_chaninfo failed (%d)\n", err);
> +		return err;
>  	}
>  
>  	return 0;

The regulatory notifier calls brcmf_setup_wiphybands(), so this reruns
brcmf_setup_wiphy_caps() and clears/repopulates the registered iftype data.
Wiphy capabilities should remain stable after registration; only the channel
state should be refreshed there.

Regards,
Arend
