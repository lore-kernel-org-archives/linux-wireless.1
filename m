Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289313;
	b=TW75PSuJ9ITtmBDb9vc10sCTN9K7IlPa3HIzEi44+l4jvEfbiwCw7p948Qfvfpcg4BhC
	 v3VERcgMna5YFJX53R9M7+AkLmRoTuYWVIz/sal54WQDUI9a8a/N2CWsyYlWWEIlLpYvV
	 7kY3OX7pigcw0HeKGVg3qUiAASYz7YW80/wj9CYIyz/Le4gm3FZkwNpdufITD/gi+ne4f
	 iNnAyOjvZz8ifCF40YhqD1sIq4pkOvSL/kKL+oz2PAic8hGBRyf3pdw58sxQp21o+sDWi
	 l4DkbrWXQFBF0X1imR3K6dQuCvuijgulDUXxSFBYMp0jpbvJOR24DKi7yQHNw5qqysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289313;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=IUWLCHBJ1gfLyywc8ErYH3PgHIJL78i4PQXb33ynV/s=;
	b=CVCAJX5PN9TvHGF0yd0CtoMrC5RYe+J8/8SHFzgj54HWzxTfzTC5Ke/RP1jFsO5CZb8O
	 SUqDPQcv+wYNxYR9kM3qF5T3eMhK67PEmTwyNtk03Yi9y7mLWowMWKM6gdfj3kGSsMl/N
	 kTnkHdd6DAoxQAnyB2zFQMiwScBcQon5oblw6ESMo8v7W4YsJ6cOttSQm9YQWyVB4SR0f
	 /T/klrLTQ+jG/qwNCkgzOK2ivhZxpYxIsNjlOybnSPpKmqtUHxkJPLZ/9aR97kBXxQS5y
	 ultHQYPP8EImKqgAV8numIG+RuJKVbjzpxgubdO/oVR0QiaeDVK5hxFQCrqgJjX3MXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cRBaOyAP;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E6660A6F7F
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E6660A6F7F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cRBaOyAP
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cde1479f76fso7532308a12.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289312; x=1796894112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IUWLCHBJ1gfLyywc8ErYH3PgHIJL78i4PQXb33ynV/s=;
        b=YOPFJEPuNDyjFGQLnwgxkdbWoyALQfJaGboIruH1fQSjq9lqaXqwBFBjI2GGzDjPME
         G5RYz0RHZkTB23h1ZFmLIl904kbqHd8nos+axYd6sTET+2TVsIQmQPBKO8ZuDUymuHnS
         bTb6H6ZEi7QYVDUawZr51CU/CsvOIafzJRCO4mMqtEhJSfFEIyPa8+/9FA8Fft71zPGb
         2AMX27dU165qzWRD4bE1WuAk3fhiFneW7w510/jxF1A/IwrN8rBCxzT4+Q+oOxt2s0+B
         f04xOoi1qhX2awZIp05YOyqcKU8fixom3Szja2g6msDyNseKOlw9zeeEEvYVnIz1NmNH
         ts5Q==
X-Gm-Message-State: APuU4Z/fQo0Y/UdsYC6OnDvwppq3DVTepkU8L4OeY0eqyvuYocFQpOaX
	DrLg7D03W9Y/QaXhwA5tDOiyPyLoQNBSyAt4Oz/cyRZnhSAJwV4ROlFUJeszF/Df5pXexl+jAGL
	edA2PBBeDJjIGDwZ4LimqTg8pAFohLTKykwZW9KLRCeJUbiu/6ueAheS0t0Ufb3YY7mYyBWxelr
	2uRBlBEvzgNd4SZwky56B0HpUQFNKuvQC2x8fSvDOvhsHi4c9/cXzm8Ay2UC8CfI6jJ+bhjIojs
	HpbssWoL6higbNKMi67FM37PULZ
X-Gm-Gg: AZFdTZcKLDbUTZ1a6QrnUKhzy2akvbxobrdHQJcD21qK2u92J5y7A1UsgoYCN0MMy9W
	zcMCfWTYvKxfAvl9MveOdJfg4W+4Duc2w2VcPli1AUAg9OyzAW4wSWauVAkagvzorGq7hv6GhJj
	U8yuiNnSHCJURhojJLOWSv/hTSxERslod/uvdLRC10zpyHnK9lKi1GuKoRaVzIM5oZyJq+k7zqt
	8TmL7H5F/HagEYPSpNWCQkPfB7qtYfE1tZl5nQ/C3VLxnBhg+Cov0hSoQczHSWwG6JQKzh2oKnv
	9ifUm7yS9GFn06IZlk1iRBPtJCHZr4pBNKtoX98b04+F7RLG2ItbBEBSlyICgBBzv3GYW7/tCDP
	dEFI4TqNV9W3BanakKx82rIVSfJqKUX2ffp1UcRXudGxoZ/P07V8qaY53v+LXclN/2Exdo/s6Ch
	x2/CNkZbbQPFasC6XeScchAe+9CCbgXZV6k+nctpqj7w==
X-Received: by 2002:a17:90b:4ccb:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b41c8d95e5mr43238213a91.18.1796289311460;
        Thu, 03 Dec 2026 01:15:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41cfc74bcsm11863650a91.0.2026.12.03.01.15.09
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-544019b1831so260830121cf.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289309; x=1796894109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IUWLCHBJ1gfLyywc8ErYH3PgHIJL78i4PQXb33ynV/s=;
        b=cRBaOyAPd1SQW23/Bgxve9W8iqGjdn6cffGMUFsdf+qlenmA0+LWpO9voMxZvX0vN3
         9n77/3JptLCxL3n0RYfnG4heAYtzTVmyGwvh3VOkTCDwyHKSRVK1RgasfCLEOAaKSOTE
         rMJt565/pZ/Y5XGRODiptk8gKgrT71vdG5wZA=
X-Received: by 2002:a05:622a:4d93:b0:55d:2e93:ffad with SMTP id d75a77b69052e-55d76ac5898mr830632511cf.37.1796289308828;
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:55d:2e93:ffad with SMTP id d75a77b69052e-55d76ac5898mr830632221cf.37.1796289308397;
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:07 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 08/11] wifi: brcmsmac: move the RTS rate selection to rate.c
Date: Thu,  3 Dec 2026 10:14:43 +0100
Message-ID: <20261203091446.3360602-9-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-9-ragulbaby@gmail.com>
References: <20261127061147.506129-9-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:38 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the RTS and CTS ratespec selection of
> brcms_c_rspec_to_rts_rspec() to rate.c as brcmu_rspec_to_rts_rspec(),
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/main.c        | 62 +++----------------
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 49 +++++++++++++++
>  .../broadcom/brcm80211/brcmsmac/rate.h        | 10 +++
>  3 files changed, 68 insertions(+), 53 deletions(-)

The commit message ends with a comma and appears incomplete. Please finish
the sentence and mention that BRCMS_PHY_11N_CAP() becomes an explicit
PHY_TYPE_N/LCN/SSN test and that brcmu_frametype() moves to the header.

Regards,
Arend
