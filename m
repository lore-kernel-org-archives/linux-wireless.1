Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420233;
	b=YTolcHibBmEGuvufEAcxoLqkGt5TmnsSo+HU04L2NXZlOWIKFkHT91FMJlJ0SAKSsu5Y
	 T50Cznt4YS0u+SmhrETSBwHbE+RqTas7QFnYca1csXMDVrm0xpI9QCTXPRp8zVZwuIwCb
	 IzGy6XELlV/NNmQvP5npEkI9mi0EBLeL/KiQN8kYFUv9o31ZERdnJPj61gAXLNUGuX/h6
	 AwRmFDhTdWaEGaw7rUJ0DACDj/mUgbXkwi/bSajVDlnjB3yrtfNUatdWr3qrxJINHW2Tt
	 aLgxXyJ9TLmAbz4CN9KGbQVB33XXm9hjLQAu46iIxVDtAkYHDcpWfTlgdLvy7ceKxUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420233;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Sir25CRZOuwAyrzy+jRABua4EVtoz0uc2FBfGN1vlhM=;
	b=UN1pPNtg8suCcTIOXGXmGesimV9p0YRb3fQdEvRRJWrW094q4XJlYEq1NmLtbZQo0PMv
	 gLaLR7yRMAost9U+rRZPYOZQ51+4LIAsHSwSLmIzI7/eEWF2Ee82XJvcRjxQEgai7KhLo
	 dQlsfdf6W1K4VuD175wHdnblhBuo6DZie5kN9Kg9KVW9Zg5EE+wQ87u3Pvt+TJddl5Lg4
	 A+8T7Qm0uV8Bg9ofcP98fj1h0kNhnDEHT/KuP6CkBGWCAjrWbpDGIasSrk8wwxzgV8G11
	 ice8oZs108SRf7vgmMykVpT+o5DyO8NTq6XwEMp8bghNSv+XJLsu8Xow2IkTgo5BGRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=E4Ug4KBe;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2370606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 11:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2370606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=E4Ug4KBe
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1083485b3a.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 03:23:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420232; x=1798025032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sir25CRZOuwAyrzy+jRABua4EVtoz0uc2FBfGN1vlhM=;
        b=jUJjjR41kf2tBZkC0cQSKezTmefLkH1KiSqcAP4rj5ACDbLZJYZ6ONiZmOPjKFmh5o
         I3PPD/STgq1SAsp+uCjivk9J83wIZCjUUCA6ewerelwsXxvGS77G5/hG0c6ywQjJagGf
         X4MbGviInQGYMc1jluihia433Ofxi5ZYCOpW/Ud1RQSisIeo3ggvDAIIoAicQD60oEmn
         +QVq64Tu3pZ47kjShsHMko+EP1iGRa/ox+F7hJ2iS7kyGtF903EbuOLb6DU65nZqv+2C
         DoaMNf7gztgPzOoXZS42bbhN0zeJv6lpWK9xKsDvaQZN+/6V5FIkMBbgAlizLPs8RL+T
         V/2g==
X-Forwarded-Encrypted: i=1; AL+hErHfoUBNFB1rwyOcD2mmZUkEiBaBt4vxQXH8b2++4V629U6KkFnfjGptMEbT684YPnWqG4mQREfJH3lI48mi/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPlgw/FCQDRhqm6Cd6B6RZlbU0yYq67k1Dvcxd9vKUdL0/cev8
	vXeev5Rp3sq0j/HgUQIH/NiIzAhwLLmAnE6x0h9LesDKLznF19JfrKCHOS6HTqYc7h//U4LI2XS
	DvVMnEATsyeqkpBC3ys2As4sDqXVE+XlLKhwKOLkwqKbYXMmDdRS35EMW2v6SQkfBiq7RhKsekX
	msW0RzJoELSNwP8YribPWUKAo6ARxthPJIy0TT3VdaAd+utpZzXPMjyuuSvjce7jQAvllUtI89H
	vx4V6vT42rQ8/+8c8sg4oheWHzB
X-Gm-Gg: AZFdTZdjQZLb2f378At9sRApnFod8I8AV4KqpnKmEGXQoCiyj1h41dAREPELfJFx4mi
	BV+yb1/Jurcuw+A54YfnRdTwUEi/psN9E50WafI3kbsRWzCGHJ+iQR/4L5NbXV6N/gaRar5ZhqK
	8dQSfRMg9EIFdOmsQYgvs0eVdBsu8tEgqSenqquX0c3t6hzYTJ0SaFLEbuJeVwBhabd0vgTjctg
	CDma7RVZJlUPn8h6fy4dVj/L/IbIM9nP/gHQwJdWWVKbZH4+/eCCvZRnn4+Hs0sMgebn8Vsrj/h
	m17RqAj5hUYvIVLiSIoT22tdIJOTIiM5r00yrrEFBgYzzYajDgBTFM7EloiVNtI6TdqWD+O9+xR
	NOxZfH7FrNDCAV68lLM249angR+kH/b733MMgS9qNokLubtLBesCvT5SQO2WTWlcQz4Txwtzg9T
	3soaIHzBGrIdsdBTXJHMQB8w5qTBdhFSTUBPC17C0vWGW8ydg=
X-Received: by 2002:a17:90b:268c:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b94c9eaa8dmr1392194a91.61.1797420232253;
        Wed, 16 Dec 2026 03:23:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934a64636sm2111904a91.0.2026.12.16.03.23.51
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:23:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a489564e1so1478436eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 03:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797420231; x=1798025031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sir25CRZOuwAyrzy+jRABua4EVtoz0uc2FBfGN1vlhM=;
        b=E4Ug4KBewOaO0OIqArfXh7gb98MBmx1xGSL45pJiCAOWBXJU2tUlNKTmbrr0qLkVxu
         eEjXylzx2N8gN23KJTb4EmC44Kob4j1T4IRYnJ24e84YOB6tD2HDNYnIMbNEawGJ53+c
         X1lsRk5K+/LsDTamqGSaDC+qTXehbhtyo2ebI=
X-Forwarded-Encrypted: i=1; AL+hErFYropYzfTjA5WDH5yjCTXQA4sLnFn/RkS5usAWhGYGNZ0Iaynmb/sbXTW55fp6PvJfwmLHzR/rXz3r5+BvZw==@vger.kernel.org
X-Received: by 2002:a05:693c:228a:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38a577dc502mr2142350eec.25.1797420230474;
        Wed, 16 Dec 2026 03:23:50 -0800 (PST)
X-Received: by 2002:a05:693c:228a:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38a577dc502mr2142316eec.25.1797420229805;
        Wed, 16 Dec 2026 03:23:49 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm858890eec.2.2026.12.16.03.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:23:49 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tanuj Sharma <ertanuj96@gmail.com>
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH] wifi: brcmfmac: clamp SSID_len to IEEE80211_MAX_SSID_LEN in BSS comparison
Date: Wed, 16 Dec 2026 12:23:44 +0100
Message-ID: <20261216112344.1996677-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130212446.85622-1-ertanuj96@gmail.com>
References: <20261130212446.85622-1-ertanuj96@gmail.com>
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

On Tue, 01 Dec 2026 02:54:46 +0530, Tanuj Sharma wrote:
> Add a check rejecting BSS entries where either SSID_len exceeds
> IEEE80211_MAX_SSID_LEN.
>
> Fixes: 89286dc94520 ("brcmfmac: Update connect setup/handling routines for multiple bss.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 4 ++++
>  1 file changed, 4 insertions(+)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
