Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289312;
	b=01I3pTTmVSsyrgpHjbBb9vIceOfSI7AhmkGZWVBLadCKdyLYRumRzsRLnFq87Qqg4P0P
	 dN1qo/lwW3+eqM6E83PkU7/SijSZUn4y+fwY8azymc8VKVytw4j16Q42/7TcA1Q/JaDB1
	 hyaKb0D1Jb2GNBsTZmF6SM/e7qD0k1BK4UmBKufnAcX7dz3baX2E5zVR9c3U1VXRiS3wm
	 INd2XglRdGKa83pT0l5mIZIWwzNq4roO1NoU2BQwT7sauq/jLYo8X/ChzBdHHe7+mqUT2
	 7dThgrtzP3HsNeMNIzGrfV3zkN+auWfEQvL4wPUYymMFb7LYdfwcHhoXO+njrO8gUQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289312;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=f9CcjgLG2m7a3XkZb6+Nk56q0parTaNCEntKrlUxvhg=;
	b=e5Fg6JSE19Ohbnxx4zdTMeSHtROBuowhT6ARV35L/MraHSiI4+3fa/wI/EbDj0rxSVIq
	 53yFVt2BminoGqgS//kGRVTzDulf4QoP1C1lZXeGpbIlkHx7tSpSpcSVb6jFZ9GexUf98
	 pElDp1dhfNbf4RY5MXwbNcIaFiIHubG+THNWqGv/lpBiTcNdNSGkB17QOh1x7oxDxA/oW
	 Aeh9FMXCejacpXjNCxPanaOYbJqQrkis2v82ejBFeQHd49LN3T0Ut2k3N5+Fb9LzuoZX8
	 sPU5AiLyHMJhA/NYw4EVPwrDLnCeE7B1LbXcz/3L82aLOu/DlQWhGZlqiH15J2iMPXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XFNqnsYf;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D0560A6F44
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D0560A6F44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XFNqnsYf
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so4206164a91.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289309; x=1796894109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9CcjgLG2m7a3XkZb6+Nk56q0parTaNCEntKrlUxvhg=;
        b=AR5rDNMlGbtWh/yMwJP2tH5BosWwy3U9Z5HnF9Gh44bjP/x28IJmrNdyLNuj2JhibS
         67j6btTXQQMV4UiofwCQB+fsqZtEQJem4ZRaG8Dx5g6ELZhH1b1b4A+LcerGdWcvGF2w
         67qSa2gnFGPlbEnAW2abRUNsOa4brbBD7bVeULYznRTwt+3PgSG47vLPzGG3afUg79WW
         sDo4Nnmi4sT0Qz7KtEStqrH9g+YEDECI3pb8pOtdPNPxIr2K3x58CxwyopLNQ/UtbEoz
         2MIcDoEy/TVd/zuiVul9fqCyk8Q3EZDUEkbBl4mY9pOwc5l4a7gGmbiVxo//6ugFscB0
         2r1A==
X-Gm-Message-State: APuU4Z+PtzI9uc2awnhoor7sbyeNZ90QeDzsrI6g8aAneMnyw2MH4Ez2
	GCAhfL1MoDPx4vfKdQbpftVQKXfcOsa+XzwYa+uMncCKRetdGf/r3uDBs1KvKvSkaNRf5pTtUtw
	Ygm260bNiWsSt1b0z4trxMR25J8H3HzjofalTxHV0LZvmZCq1zYz4fC7ZA8+VawbZwNQKp2AKhV
	kJaQ/dgBPNLKjPfebs4eRn5PTz2VcLehk1ZBenjT7zj+ZcdFANkHPLHFgHD2am+7b4g2utEnssi
	ustZ1YHk9IgQcte9MDrkCtUuklo
X-Gm-Gg: AZFdTZf2Kq4haDkTAYemV5NExvbQgunah4Mhg2teHcxY/sBpcp5dGazl9mQqSWEKNJJ
	uLDjdn8ixMqjBoDhFz0IRwSpYMBaWU4t1xGioJLNlz/lbs/2aGbzUThEl/8fvX0UlAStXOhunbZ
	UzvX608cGAKpDsU2r7kEyk/Cog7guDa3+AdBtooxxlRuSAxgV3WKxfZewIB8hAzwbZ5KqiP6nXf
	gzMSFs0jgsuAmPp4vt6+wimOtzs6bXYMsFrnb/ju5wUdkLt2F3f+ZS7FMCjQlOt2lBYSwXIz1Q3
	ThKmecLStfU7pZoA3y0eJSP6NZMEs8x1sdjMD7J89MZRVXyg76a8yxt3SxNPn4oF4aeH5YPLJm/
	mXQE3HegJziEn7ADkKwzZwyjks1DjD+YUIb9gwThZ4kEwUazbv5LDpVINEaMsQoyGV2NmwhTsm3
	jR5TI39XsWuUW1xSGQChZQEQkAJ3mbwZbnxNZRjjg=
X-Received: by 2002:a17:90b:35c3:b0:3a8:c0cd:57fb with SMTP id 98e67ed59e1d1-3b41c959689mr44314846a91.42.1796289308547;
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ff6612esm9450505a91.2.2026.12.03.01.15.07
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55cc3c32e15so173129681cf.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289307; x=1796894107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9CcjgLG2m7a3XkZb6+Nk56q0parTaNCEntKrlUxvhg=;
        b=XFNqnsYf/jxCiFZGU2CVhV/7HrI/JSOWmgBjWQaI3Wdb8TrxzQRoT3QqFjoxnt6H6G
         1Bm+B66YJOQN7TtNjQgXRtbnjjiVOueDGTwj7LW3/saXa29QOL0Chume/TU+/038j5dG
         sADC8Xvj2MviLd6IfLudIERI4d4Ym1im8OVFg=
X-Received: by 2002:a05:622a:248c:b0:55d:3350:d270 with SMTP id d75a77b69052e-55d769f5705mr875825861cf.35.1796289307012;
        Thu, 03 Dec 2026 01:15:07 -0800 (PST)
X-Received: by 2002:a05:622a:248c:b0:55d:3350:d270 with SMTP id d75a77b69052e-55d769f5705mr875825331cf.35.1796289306427;
        Thu, 03 Dec 2026 01:15:06 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:05 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 07/11] wifi: brcmsmac: move the PLCP and frame timing helpers to rate.c
Date: Thu,  3 Dec 2026 10:14:42 +0100
Message-ID: <20261203091446.3360602-8-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-8-ragulbaby@gmail.com>
References: <20261127061147.506129-8-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:37 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the functions computing PLCP headers, frame and response times,
> RTS/CTS durations, L-SIG lengths and PHY control words, with the basic
> rate lookup they use, from main.c to rate.c, so that they move to
> brcmutil with the rate helpers. brcmu_rate_legacy_phyctl() is then only
> used in rate.c and becomes static.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/main.c        | 487 ------------------
>  .../broadcom/brcm80211/brcmsmac/main.h        |  13 -
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 471 ++++++++++++++++-
>  .../broadcom/brcm80211/brcmsmac/rate.h        |  50 +-
>  4 files changed, 518 insertions(+), 503 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
