Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627765;
	b=ZNHSr8sDq6jDlzu1NOmVcg9ysOshhhmzHhaVgLfJclUWtdAD6NJL1Z17zQxgD97hESUX
	 fFo2/7sTBP0RuckTvch3sxGkl1k9YeJeqd2g+KjSXoes54bUiMUcTzrCkivXEXOKpkcY6
	 f9EuLdRI1Bto/w6bVPxWxUfMsYyEMXqYuPNQqVKZ491+HCgP4UaQJ2kI/iGBRQnrFhBKW
	 qdFEcgdFMMtbHKJFfD3Q+jd3g3361B9PRSwR+mgSUyjhZjl4aApYJ8roOEZv7wtMfBP4Q
	 ULYC9iNpvbIOcd2vHoZb72YweRgfjVj8H5+W6LLMnZgQ2VKEU91irj+9/dkkQCY7abw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627765;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ALjzZX6Z17f3OcQIPp3p4B5NXCESr0SvNlg15G9egII=;
	b=CuupY46ZnG742OhXtKcLlG4zt0AC6cRg961/SqlBNVtb/eBsvgTMQc+XrKML3hJ/3qL+
	 +6AQ7b/U6fjCDp4ObGjm8MUClestk+FVTdZL/o1X6XRZW4zwzqMuW1FknyMk8o75agQ9l
	 23Lrc3rZM0CoXI9qLY5l6SpucY9cNnp8OACJfrbyRVSCalPFEXR20suOg4XmITyN3TigR
	 H31Uxi1oCdwU2YZxl7nSJA2HrYTS8Bcsai66sp5V7wDztY9hFjQDxYoz+O236c3XPF0k1
	 qFteK1CsVmGXHXbIS6PLCKstx9VX7ecd5zKc12PvkbX8QpWqv0fHS/0qURJKnlnT7UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VhNF9wwy;
	arc=none smtp.remote-ip=91.218.175.249
Received: from out-249.mta0.migadu.com (out-249.mta0.migadu.com [91.218.175.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3DF606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E3DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VhNF9wwy
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CQsRK1k7cODOO51595V+bOHgKcYNI+vMPYJTRQ+cx2E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798627762; v=1; x=1799232562;
 b=VhNF9wwybgYGxNltPrHGkMTFttpQanFtnMv+tXrfsiikkBpaniisA3JxkdMG9WUlxa9eD/Ip
 Z5MKHGxu3KVSoxFpKd1bSv+MiR6l4UVCCTWsq0VdXRMSKTtgvcgQRYcSrolG0FoZBUpAk1KUH7M
 yKZNikbpszn37U47QVhjDaGg=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 739ad7fd1e0de4bf;
	Wed, 30 Dec 2026 10:49:22 +0000
X-Mizu-Trace-ID: 739ad7fd1e0de4bf
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:49:17 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: =?ISO-8859-1?Q?Eren_=D6zen?= <erenozen@protonmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_3/5=5D_wifi=3A_rtw88=3A_limit_h?=
 =?US-ASCII?Q?w=5Fscan_to_two_SSIDs_with_4-page_probe_requests?=
In-Reply-To: <20261229-rtw88-hw-scan-fixes-v1-3-d74a1b17213c@protonmail.com>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com> <20261229-rtw88-hw-scan-fixes-v1-3-d74a1b17213c@protonmail.com>
Message-ID: <C0DA72D8-EB92-4061-BDB1-72013CBE6032@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Eren,

Thanks for looking into this. Two small suggestions below.

On December 29, 2026 4:09:07 PM GMT+03:00, Eren Özen
<erenozen@protonmail.com> wrote:

[ ... ]

>       hw->wiphy->max_scan_ssids = RTW_SCAN_MAX_SSIDS;
> +     /* the reserved pages only fit 4-page probe requests for two SSIDs */
> +     if (rtw_fw_feature_check(&rtwdev->fw, FW_FEATURE_SCAN_OFFLOAD) &&
> +         !rtw_fw_feature_ext_check(&rtwdev->fw, FW_FEATURE_EXT_OLD_PAGE_NUM))
> +             hw->wiphy->max_scan_ssids = 2;
>       hw->wiphy->max_scan_ie_len = rtw_get_max_scan_ie_len(rtwdev);

rtw_get_max_scan_ie_len() already checks both firmware flags. Maybe turn
it into rtw_set_scan_limits() and set both limits there? That would keep
the SSID count and the space available per probe request together.

I think the comment would be clearer if it mentioned that we need one
probe request per band. With two bands, three SSIDs would already take
all 24 pages before we account for the dummy page and the channel list.

Best regards,
Luka Gejak
