Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418192;
	b=4DFn0Qjp5vrz0mMts2zabbPI7vkHguAcFVyWIP8hMUnVjGHwHVgL1zdLMvrKAnKvPHuq
	 Z1thfFZURS9c3J/ebeT5JKQVQ8Dj/EWsxJGNIdWcr//24eG2GmE4xCSTKdXmTS7O3f2i5
	 Gr/8+Tge/eRz2B5oyzZuSBH0VRx2o6m4mOQjEYOx17oQ6HR1WptMHjKDnYXC8D/yeaTV3
	 NPl53abfMG4mt3HhYmOTgiOgCGhX3MakpjQaG8gSTjMnWOozfwiqgLtcPPZStN4AilNnm
	 manQ3a+7z2HOfddy2Xu/yvP7cLy/Y6Jep6NwCHCAGvn0Wfx95+6g1ottTqP91K4O1bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418192;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=mdg1+nYqpC5z7MQE+HPl7Y/gsFhoYslYFQZ+UjJuOpE=;
	b=g3dNlTLabLeMfVoEOYgwIKWc9ztK43vjeDvWcpWZhYmQkZ/fnzghuFMynB+Hk4B5UM8/
	 KFpXCTq2WDsWDh+VKRrrQb38o+hZaqxQvAdDcnIbzKy02DkK3a79bPqX0rGJx/bRoiSaK
	 qZ78QykOcG0DAYKz9xD2mRW8xMAu+XXx59g44Wkq7YbCpHfr97rWsw0OBsGaf/rjHAkjW
	 8ms0GqaQoBPGaikC0UzzyxhYQ5Gdf7uhkGkPsX73WscfxjNtlHSKuO4BS76FLb+zUttC+
	 KqtzsUrc7y8vdOCiaPQBSBXzF6hHb8CJKSdctVd2AzmP55cAK2ljunn2NnZnuZ4gvdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=G0Q+84uW;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3C3606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B3C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=G0Q+84uW
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so947446a91.2
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:49:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418191; x=1798022991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mdg1+nYqpC5z7MQE+HPl7Y/gsFhoYslYFQZ+UjJuOpE=;
        b=wZuyHIYLvfzig5FMXN194/S8oh4CKawE+CtxniZYiFTtdmN+j95GYYVa7+Rq7PI+5f
         rEIqMr1XAoAc9E7SaVVs5IN1T5EkbAeIyq2jfksZJ6KjXA/BV59RJMc7aygMgDpLC7OF
         yNkxCuRi6YwzEv2cNwHAsWCDDwRHtY7yDeWxLTEgY8J7ib5lQNGP0DTaOV7FnneE5G9U
         9wG2UKndkpLPa2WU0PMC3s3n+25hx5+oGu4rkMrHnyferOGbz5lsNsce2LhI3EuN4WEQ
         zCHJwKoEmnm8rKvb3d+lL60P6kuWhkk3D5e9lHxEQq2EYLHGOENJtCPIuvjL6P8IQcHv
         Xyxw==
X-Forwarded-Encrypted: i=1; AL+hErHLXFeWVS5bzjUKl92CZAC4l/aM900uCFqu4gKZrCYq+XaiEZV+x7jydn7QahLJ+kdVip3rTS7IXmzy7TnXGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHg/4e0BnSqGBvtWj3x9W03gb0/Ov0jq2ECNXPE4RJxpBQK4wNb
	off4qIFTPC1nC/w0aw9MUVZBalIRNd7nig2GCc47ImujN0dAGtBM7DbB5p8gN/Wu6BtshKSQGkm
	WrJCWCbIDmXBnuImoN/OMyy7GQWvsJxqvAqKfvZURwLcKUpuI0B1v1bTbBkdut7nQYA/2N1eAod
	4lk93t/D1JGlMVKzRdLy6hcbFr9K6sRjQYcbHLDtIr98kGGrvdeOxPuAqBjNa/jNCXGev3Ljuia
	JI+Mz1+g2IpFNvhGHyCQ3BlEriZ
X-Gm-Gg: AZFdTZd0denr2UH2N0p/myAbFS2Wsm33gLNqoyEUolMBRWuWrA15IaeTbg1b8ge9P4b
	DzgEkMDy/dEGlfIQZeAunDHDoaw37okibxDEjBwNAirQTb0pwqyNzrLVtKWOkoKf/g5yvaWIH0T
	Y5kKegzeQf6fSLPCqptipbxVHROoAmBLfIecPkcxeT9paiXsy9/HYxLSUphE+6OAbhOnutsZGGO
	DgeHouPxslJBLKjTYtANFC+NhFHAiR/8kBirHEqCa0jZyU//i0Z+8JJCzvB2DwHyskhJ3dwoDTt
	/rSH1/pe8q6OfQ4w87dXy889waT5V432nlxs1TK8FWxrqD88/gHFmxPVAJN9ZudiPwbAAJjwOm1
	C9iW4DzgHkuYTE3fZ6o9HNqd51ZxHAL2KIk/lUEMCQ2etLOxjcEK7GBhwBpvcp5zmdt47CVe3Wm
	DVS+COdVxr51BkDero0cjrKJYrDqAIGy/+181xju8qcbpHRyA=
X-Received: by 2002:a17:90b:5106:b0:3b9:56bd:a63c with SMTP id 98e67ed59e1d1-3b956bdaa8emr467383a91.42.1797418191166;
        Wed, 16 Dec 2026 02:49:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b945e3c2dbsm544671a91.1.2026.12.16.02.49.50
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:49:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9212d968d19so32920196d6.3
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797418190; x=1798022990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdg1+nYqpC5z7MQE+HPl7Y/gsFhoYslYFQZ+UjJuOpE=;
        b=G0Q+84uWOWegEYl8Hzdf9d3E7+8ywIHkXPgadJxT834vtoLgnVk8HRy7wtEIqVW8t5
         vNChl1ZEVxbBCNz7qws+81hRbW5t2HSYVJpX4GRxjipah1q8M6r+dynZ5AUOAETRLyT+
         cScchNkvBRfSS/I50jRTo44PJps5JXHmpLzOY=
X-Forwarded-Encrypted: i=1; AL+hErGYQmrs5Vl2oSW+BWNO9r6/kk5F1bTkimUm/xOh1wWWJr8N30KPzNaMjod5t9eADi6fjXb2Futb33vGABQnyA==@vger.kernel.org
X-Received: by 2002:a05:6214:3a86:b0:923:e160:7d8a with SMTP id 6a1803df08f44-924364a2e3amr31273216d6.2.1797418189905;
        Wed, 16 Dec 2026 02:49:49 -0800 (PST)
X-Received: by 2002:a05:6214:3a86:b0:923:e160:7d8a with SMTP id 6a1803df08f44-924364a2e3amr31272106d6.2.1797418187543;
        Wed, 16 Dec 2026 02:49:47 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d172asm16130196d6.7.2026.12.16.02.49.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:49:47 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Jason Huang <Jason.Huang2@infineon.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	wlan-kernel-dev-list@infineon.com
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: support external authentication v2 requests
Date: Wed, 16 Dec 2026 11:49:44 +0100
Message-ID: <20261216104944.1810811-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208070347.3731555-1-Jason.Huang2@infineon.com>
References: <20261208070347.3731555-1-Jason.Huang2@infineon.com>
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

On Tue, 08 Dec 2026 15:03:47 +0800, Jason Huang wrote:
> Firmware-initiated roaming can select an AP that is missing from the
> supplicant's scan results. Without the target AP's information, the
> supplicant may select SAE hunting-and-pecking even when the AP requires
> hash-to-element, causing authentication to fail.
>
> Handle version 2 external authentication requests, which can include
> the target BSS information. Add that information to the cfg80211 BSS
> cache before requesting external authentication so the supplicant can
> retrieve the target AP's capabilities.
>
> Signed-off-by: Carter Chen <carter.chen@infineon.com>
> Signed-off-by: Owen Huang <Owen.Huang@infineon.com>
> Signed-off-by: Jason Huang <jason.huang2@infineon.com>
> Assisted-by: GitHub-Copilot-CLI:gpt-6.1-sol

The Assisted-by tag is no longer part of the kernel submission process. It is,
however, appreciated if the cover letter or commit message explains which
tool was used and how the result was tested.

> ---
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |  7 ++
>  .../broadcom/brcm80211/brcmfmac/cfg80211.h    |  2 +
>  .../broadcom/brcm80211/brcmfmac/cyw/core.c    | 67 ++++++++++++++++---
>  .../brcm80211/brcmfmac/cyw/fwil_types.h       | 13 ++++
>  4 files changed, 78 insertions(+), 11 deletions(-)

[...]

> @@ -245,23 +245,68 @@ brcmf_cyw_notify_ext_auth_req(struct brcmf_if *ifp,
>  	struct brcmf_auth_req_status_le *auth_req =
>  		(struct brcmf_auth_req_status_le *)data;
>  	s32 err = 0;
> +	struct brcmf_auth_req_status_info_le_v2 *auth_req_v2 = NULL;
> +	struct brcmf_bss_info_le *bi = NULL;
> +	struct brcmf_cfg80211_info *cfg = drvr->config;

[...]

> +		if (e->datalen > sizeof(*auth_req_v2)) {
> +			bi = (struct brcmf_bss_info_le *)&auth_req_v2->bss_info_le;
> +			if (e->datalen - sizeof(*auth_req_v2) < sizeof(*bi) ||
> +			    e->datalen - sizeof(*auth_req_v2) < le32_to_cpu(bi->length)) {
> +				bphy_err(drvr, "Ext auth req bss info truncated. Ignoring event\n");
> +				return -EINVAL;
> +			}
> +			if (bi) {
> +				err = brcmf_cfg80211_inform_single_bss(cfg, bi);
> +				if (err) {
> +					bphy_err(drvr, "failed to update bss info, err=%d\n", err);
> +					return err;
> +				}
> +			} else {
> +				bphy_err(drvr, "External Auth request bss info is null\n");
> +				return -EINVAL;
> +			}
> +		}

`bi` was assigned from `auth_req_v2` immediately above and cannot be NULL.
Please remove the always-true test and its unreachable `else` branch.

[...]

> +		memset(&params, 0, sizeof(params));
> +		params.action = NL80211_EXTERNAL_AUTH_START;
> +		params.key_mgmt_suite = ntohl(WLAN_AKM_SUITE_SAE);
> +		params.status = WLAN_STATUS_SUCCESS;
> +		params.ssid.ssid_len = min_t(u32, 32, le32_to_cpu(auth_req->ssid_len));
> +		memcpy(params.ssid.ssid, auth_req->ssid, params.ssid.ssid_len);
> +		memcpy(params.bssid, auth_req->peer_mac, ETH_ALEN);
>  	}
>
> -	memset(&params, 0, sizeof(params));
> -	params.action = NL80211_EXTERNAL_AUTH_START;
> -	params.key_mgmt_suite = WLAN_AKM_SUITE_SAE;
> -	params.status = WLAN_STATUS_SUCCESS;

For both branches the params.key_mgmt_suite assignment was changed using ntohl().
However, `WLAN_AKM_SUITE_SAE` is obviously a host integer already so using ntohl()
here seems wrong. Both the v1 and v2 paths should retain the direct assignment.

[...]

Regards,
Arend
