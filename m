Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289302;
	b=kbdIX8Jw3TUlRqYqXKbdvC/ZCCTE55skrwOGXD5JEqidUT7ipnPQ5NcyTKlU9zQWKrNL
	 KfSTlQPJHB0uV7VJJn1Q3iNsRM/HwKMnkema3/jEV1JayrYc/unxLnKMFAC+46u82DOoE
	 V5zBq4e6LsKCE/71aAfgqpNLA+vlOd3aURuoi4o4tKFBvxhEGz4w3ePvJZoYkWOg2SiK+
	 baZLcqPBMvFQ7lho8WDNbHcB5SCLgzYutrIeSr7+3LLDSR/rRYRtvoc0R9P/EGIJXSf+l
	 eqNCouXzvmBUtuavqjT3hWvhHMVFQHBf7zSJMXRJ/65aWK2EMihezF6q3oJ4CfAHtPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289302;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=v3QKjhrteBbUdRME9A2a988y90PDm7uCf0BeyqKmMUI=;
	b=m4BCuvivjPUk1etrP21QcqaToLEAzr7kujzu4zCaNbV2Sl6eP1Gdu8J1TyOize3sLiIK
	 Fm/6Fn2nQ7l8eE8SkzxQVITdq6KgzkLTJSCLKDoY5X2YD6RwEY7NaQYPRFa9chHmMdSyw
	 RN2g15sa3M6UAK30eSCQXgxz1eM3ZZTfwfBjsctci2hrDh+EFJS4qEs+OUJ+W9k6gYulI
	 5D8eT1XyPZSpXCwB+8/YLOgMl5E5xPBS/4SYg0zBzPaUbcHKP3jwTnxFIyh68XRaX1JRd
	 g6umjADTmsfLoUheU3ls6JZS1oGzgWwQdmchDqhCyHL70G23sZC9oZfgvBI2yuRPF7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TCJtFay5;
	arc=none smtp.remote-ip=209.85.222.99
Received: from mail-ua1-f99.google.com (mail-ua1-f99.google.com [209.85.222.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08273606A32F
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08273606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TCJtFay5
Received: by mail-ua1-f99.google.com with SMTP id a1e0cc1a2514c-992f6d8cb51so3276471241.3
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289301; x=1796894101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v3QKjhrteBbUdRME9A2a988y90PDm7uCf0BeyqKmMUI=;
        b=YUAdi/kmzohAbZUgEgx0mkhcMvBnQSAF3bCQgNEWqfmioQdvmn51I7u98sViUnIRfu
         dCoa8sk9t7FxO6O3NbLOLL8RDngEprN+aADwDYxqQjedUj/BVZTbBBcH6RGfJ2mQH5FA
         gCUy4tya1vX+fJyafFJ5pL3+I7r0VCIHZkD/2XGcAQ402/tJTkQUXqKmkGyJk3pXjawx
         Kod3SJzyncECxZxb4F2U56ZSPiTE9j+5GtaDEz2EXlLccjmobhKjtwPDLQ1HCeysYr0w
         0/D45WXsjKdsvFY+my2GOEAftRlLQ0CsQqXTv866HUGEuoanJVMUkcRVqTMMsQY/ND9e
         1dVA==
X-Gm-Message-State: APuU4Z+GEkgsjVZeFSDbPneGEYSoh5KHkIiU3kV2f1wrkSdKXwKbQc9W
	91uMQlaoix9a5l6NBOXNEsfCbzqtQhPmApStC/qH8aT3u0tfQ6+mZgC1pLbZFcfWi+M03hXUBLK
	9MBvbrUFWHxijlGqVSV7DC7pmQl9KmqGQwz58iCB3BZn9KHheN3wyAcvzYdAQI4N8SwHHlZCYCs
	UY34evkuxLieJu4hdo9Ywbvza282EJbN8IHTCtXQxiCTYFrevbVobd0DBHIxU0DDa5MyVWAtxjp
	2j8iniFgT1O2ghvE1NrgBKs3DqG
X-Gm-Gg: AZFdTZcfVwSEyzrGEzdMME7UYAscVRFlNEe/FET7/Qos1Tcyrntc+gwfvivquGTIq36
	f4KQEnPBi3670fktHVQEJP/0IJWAbKNcOuQBDMWobeMhLhFeThWZaUvpN+dk3CbiPg5lOIu/5+B
	S6nP1O8mafBoKs2vQPjju6QLFCOp3fpb0Qm/9WAU0ab1g8iD9zhPSWgX/ecdSp/a7eXS/uObEU+
	y2wcX+cWOB2EKNiLxPwkYaAx6/h1TjpyoyZefZ00KxgtmiA+MGEgZGEOmxoeyzY1Be+N4syKBvb
	zFSDKX2n5PkR/hEQjrjTo4krgduREj4sXjxUqtSFw3y0o9HoTspjUKJOQ9/M1M/LvMg9IBuqV4u
	o3tMdB2daJpvw9OEIF7DacHvsuVKS8tIe2GTZw4BrbNcg6+fX55w90dAwtREd4YTHBC3xiUeYwX
	xsscrx3SO3siTeh/DAmlm0aq3GZGdo3V9Ya3nyVvQlgQ==
X-Received: by 2002:a67:e00c:0:10b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7d936c737bfmr5234380137.23.1796289300738;
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e0faa1fsm3009871241.5.2026.12.03.01.14.59
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d62b80650so331824371cf.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289299; x=1796894099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3QKjhrteBbUdRME9A2a988y90PDm7uCf0BeyqKmMUI=;
        b=TCJtFay5MB2Ob/46uk28Iw05Gn36jWMFJ24ZIDbeoeEHZowx5Isav8NseL3QVq4qtZ
         Gc8t1EduZNbL6SfMPoeHbx2K9g+xpZ4oF8znlZxq+gq18Fj9R/xwVFTUom53HuVt5FE2
         WVSO/eS4g81fxXqkKo0BDTFHzbYH4Zh0SY76Y=
X-Received: by 2002:ac8:5c95:0:b0:55c:8dc9:401c with SMTP id d75a77b69052e-55d76ade97dmr896934671cf.70.1796289298981;
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
X-Received: by 2002:ac8:5c95:0:b0:55c:8dc9:401c with SMTP id d75a77b69052e-55d76ade97dmr896934411cf.70.1796289298614;
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:57 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 03/11] wifi: brcmsmac: look up OFDM rates in rate.c
Date: Thu,  3 Dec 2026 10:14:38 +0100
Message-ID: <20261203091446.3360602-4-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-4-ragulbaby@gmail.com>
References: <20261127061147.506129-4-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:33 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the OFDM rate table next to its only user, ofdm_phy2mac_rate(),
> which leaves rate.c independent of the PHY code. No functional change.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/phy/phy_cmn.c | 17 -----------------
>  .../broadcom/brcm80211/brcmsmac/phy/phy_hal.h |  2 --
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 19 +++++++++++++++++++
>  .../broadcom/brcm80211/brcmsmac/rate.h        |  7 -------
>  4 files changed, 19 insertions(+), 26 deletions(-)

[...]

> @@ -266,6 +266,25 @@ const struct brcms_c_rateset cck_rates = {
>  	  0x00, 0x00, 0x00, 0x00, 0x00}
>  };
>  
> +static const u8 ofdm_rate_lookup[] = {
> +
> +	BRCM_RATE_48M,
> +	BRCM_RATE_24M,
> +	BRCM_RATE_12M,
> +	BRCM_RATE_6M,
> +	BRCM_RATE_54M,
> +	BRCM_RATE_36M,
> +	BRCM_RATE_18M,
> +	BRCM_RATE_9M
> +};
> +
> +/* Convert encoded rate value in plcp header to numerical rates in 500 KHz
> + * increments */
> +static inline u8 ofdm_phy2mac_rate(u8 rlpt)
> +{
> +	return ofdm_rate_lookup[rlpt & 0x7];
> +}
> +
>  /* check if rateset is valid.
>   * if check_brate is true, rateset without a basic rate is considered NOT valid.
>   */

Now that this helper lives in a C file, please drop the explicit
inline and let the compiler decide. This resolves the reported
wifibot source_inline failure.

When fixed you may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
