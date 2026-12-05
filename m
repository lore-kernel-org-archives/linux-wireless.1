Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485564;
	b=lDqBCaUgrR8J3ifZMeOGIdqZh0O9GI9YXAGxaKZvYAE7DWleyDLkmduZa7JuUUVo1pbB
	 53d9xYFfNZAP+nzi6DDxUQrEfPJiDHBeDNKIixpJEEooarF3wwcS3aFhm2yCeoR9I4EZR
	 CX/fO78IslImAzk4Uxeorbnb0OomkFJhrypJIpEeuwCKnuzwudDVady1cWRmnvUcUS6hu
	 lnhW13UmJKACpxol5SnSo2xKPm/hrigsjr7RTHTICJMB4J+sXEzlpLkwXI+UPBeq11Jwr
	 dOUpQWL6p2MrLQi3VTjbK8FoH8yEE5MO36gNqFkYTAOm7Us6TeepajDz4XHh3WnXimg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485564;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=Tp5eBmgwkRStPsmB5maKbxaQine6uK/XgVkg0BCRSLU=;
	b=Ping+w3zc2bfPsC/S6dNV7dyQuLcQEFA9KTqr6UGVqGidLFbGnZRDa1lca5n5del6s3t
	 4ZSJrDtOKBtmtd/BVJBizQXmMFpA7N9mDdfFIy2iyzsBlDteHmL1uMALNNOncZ4S1+NkE
	 rfpus8GGbTNnLSVT1m/AYz2TwNmT46YtgUdgodT7axyGjnrHakB4kfxyNOyPp3v5X36zt
	 M0q75xTOzVnbubk5saHX3haPqHwLsDxjeTyPapZgURNrvOsMKtL64QGNlshIDiss1aeDC
	 VKJlvgV7jRwOtRoromSA9LLBW6NFT4ToNOkPi6yss+MKROFMtsRLdiMKi1SaO7GVFWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="tEaw/aMy";
	arc=none smtp.remote-ip=91.218.175.96
Received: from mta0.migadu.com (out-96.mta0.migadu.com [91.218.175.96])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDEF606A322
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 15:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDEF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tEaw/aMy
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0xaUOkW+A3XkTrQ/rH/9+c1MAhmWkX7I7jWK2IHxhO4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796485561; v=1; x=1797090361;
 b=tEaw/aMymRM0YPXBDzZLM4sosjxjWDbHpE3mWdMeGuxmX6N51ThZv+MJwaf6wJhrXoGRwaER
 RBjqHHw2N531gFxRHVjigcDNv4OKhl+J+91NAadsnkdnE+PoQSQIm8F3wBDh9grxRlWwyMtPIXt
 4jbEaVUC2swnSscN2h9L0KMo=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 10cc0d6c33811606;
	Sat, 05 Dec 2026 15:46:01 +0000
X-Mizu-Trace-ID: 10cc0d6c33811606
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 15:46:01 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <2d12a26a69b186025943085e77be098497797de4@linux.dev>
TLS-Required: No
Subject: Re: [PATCH rtw-next] wifi: rtw88: Print the logical efuse map for
 all chips
To: "Bitterblue Smith" <rtl8821cerfe2@gmail.com>,
 linux-wireless@vger.kernel.org
Cc: "Ping-Ke Shih" <pkshih@realtek.com>
In-Reply-To: <f7775613-a4cf-49cf-9395-5c548d93d9c4@gmail.com>
References: <f7775613-a4cf-49cf-9395-5c548d93d9c4@gmail.com>

Hi Bitterblue,

Thanks for moving this into the common code. One comment below.

On December 4, 2026 11:58:49 PM GMT+02:00, Bitterblue Smith
<rtl8821cerfe2@gmail.com> wrote:

[ ... ]

> diff --git a/drivers/net/wireless/realtek/rtw88/efuse.c b/drivers/net/w=
ireless/realtek/rtw88/efuse.c
> index 15c57203545b..82ed72e10fe6 100644
> --- a/drivers/net/wireless/realtek/rtw88/efuse.c
> +++ b/drivers/net/wireless/realtek/rtw88/efuse.c
> @@ -81,6 +81,13 @@ static int rtw_dump_logical_efuse_map(struct rtw_dev=
 *rtwdev, u8 *phy_map,
> +	if (rtw_dbg_is_enabled(rtwdev, RTW_DBG_EFUSE)) {
> +		rtw_dbg(rtwdev, RTW_DBG_EFUSE, "EFUSE raw logical map:\n");
> +		print_hex_dump(KERN_INFO, "", DUMP_PREFIX_OFFSET, 16, 1,
> +			       log_map, logical_size, true);
> +	}

As far as I can see, rtw_dbg() prints the heading at KERN_DEBUG. With
console loglevel 7, the hex rows show up without that heading. The hex
rows used to be at KERN_DEBUG too on the chips using the 8723x parser,
so they also disappear from logs filtered to debug messages.

Could you keep the hex rows at KERN_DEBUG?

[ ... ]

Best regards,
Luka Gejak
