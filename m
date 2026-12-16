Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418752;
	b=pRUn6rEGcns41h69iP8Q7xCdriLGLPBTO34858V+Zsb1oVfBWPwthU4c30G+wvN9Vgbb
	 MYVDLPsh9gWE6r8ty7XqidK4cxypz98K0Ku3piV5lHmCqaJ3qQ49Af5P3sFpBD5mlEYvP
	 fuQi8WY8at/sfuookrPSlC9rcij+/Ds61ScDHdN5wSS05Yv2O9bnPDHXdcyrFt6QeetIn
	 OfpNrcvRB2FGHK2vW2PRPqCDBR+ebo85Y9Y4frRP6ly4F+AryqnNZsve8UzSMX0Et0Cs5
	 PWnCMq+xm4S8kv+srY1AtWBsFhhPc8dQJbEpt9lnWnFulpO0u60qFTaMBoaw/BURoWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418752;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=bO329ep0TzBA3oFxLyTMWwAFFTaCfFqToQDtUzVltrE=;
	b=T2Ptajji4Gb5v+KBEMHq10q0EX11YkQy0mQVXA2Titzmz6RxA3r6UmeY9CYn1S4nTQcu
	 X/LgM6NMmS3SEfhCGafVo5+mHXmg+IjWIP4juceLQP5FLYDkX0MQ6xx521nNhtZKhjFii
	 dIKARP7cciVjfo+ajNsHCJ3YMmr093yhdbuvrov1JgAv2iFKCL4vT7bonfdgOCUBheaRJ
	 EFL+wBtdkVzXJENucZj9TLTJ2dH4Obi/NeVjxxGlzTGn6pEbwXVjKp3JIOkN6iXQmWqWC
	 7xRZhIorqXKMJ2QdG3vUAhzuN4EOoJbvzgTB+mX+6AZIMRqbY+S9PHdYw0l0oGer/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QUGn5AlC;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285FA606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QUGn5AlC
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b95681ea37so122565a91.2
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:59:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418751; x=1798023551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bO329ep0TzBA3oFxLyTMWwAFFTaCfFqToQDtUzVltrE=;
        b=ZeeyqNwRzWRLusVyARPvwiImwaAGetJE/W8JJI2uR9nOs5u8Gfgz5KSRa7mTR/zYna
         TAUudT+CxHh9p7G3PT4qWTrhGmT0DEia+SRqN4aPkAGvU/ZMZ999tfzt1GnNw92eqUrM
         OqNA2h51VMXJlfyEVqcjA8iHdhZGRwGOFga1JSPyQOqmgQ3oJ6nUl15uq+LhFMGf9gyB
         OYUE+3AAPpcnsC93J+NCk7hc4TKBg+AaTra3LkphX9dSj3nF0/Xm/RDaiEVrYXn+aO0K
         kd1dPptFJ2Uj8Af4Roli5PZy9y2TMm6Uyo6kzY+ZXcpAjj3UQ3RSzFPdfqilpbgaJTUJ
         2Wvw==
X-Forwarded-Encrypted: i=1; AL+hErFVfv+GrdRknIRRhxnGP/8xMJE0TsBHhwGfqY+HUpt/SlvNL4yrCIZDsKZ0PuxQmWStNYmE/hyfvXVkhJaPTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGG3a7hwYHQ07+cp6Txh8P9DbyyklD1rV2VPEiz6Rd4punVUtdo
	ugzEQAWk+8tDju03jzdFY7XdhgrD2bmZQ9a6xlhBhMicY6SetF59m60QchtShh6Ud7pigwA8c7z
	bthITbV1IKMhj/StUx6CiNw4TWW0OMmLdIJ93CXMZ2jImvVEsIQRYCwltLq6ejLYvrh7HLfbkh2
	S4I2+/ZnkoptzxNPpdhVraUL1jNs9pzlwU+Qpwt7uV2zwwAw7w/HuIYZJHQ+ijXu+XSuYsY36tv
	DA8W24aRLOj2pbJdDvOYuNz6A==
X-Gm-Gg: AZFdTZcY1kMx9b6xxPqRjfhftMH8bV3Jsu75i5maMS0WPq9oQXFHE54r3Kn48+ShJYG
	t6uhobjWyZCPUUzZOqbbWusmLDqy5qm5H/Cw7eTOkSoQ61wQaKxEDnN6pCATV5DQszfNKytGV4x
	vgg7nxtV/Zz7QTTAP1Sdq3/9ljmdMzYe2hBLyn+qP1knaPlksi2rOMRrHY835XX4d6b/3COlWDD
	MmA6L3y9bBM872IlSwlSWQahRXT1Qwnvh/YrYYdEZ5bumFtV5m0J4/NWkVjQ8pIJDSm/3Tbq5AR
	vVSgTCQqK/hQmE04ATEAaFnBl5clEo9qW+rRo/hu7LoSTHWNa6ftvpm3d6UO5t1FGZmPWg6oLUa
	D6hNKPsVJmpQHDumELseDXs8eSjte5h++zE0ImHkWKiQ8fEdnayhD3VEblFCtJtUQeoGjRU3ikE
	m4UfM0JmQ1BuLApvYEtnuYcXTl4B2zpdlr3WTvX3OPNgkIN6LJ0A==
X-Received: by 2002:a17:90b:3841:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b94ca22df1mr1360621a91.67.1797418751326;
        Wed, 16 Dec 2026 02:59:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934b93434sm1962012a91.3.2026.12.16.02.59.10
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:59:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921e4a71d6cso27058056d6.2
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797418750; x=1798023550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bO329ep0TzBA3oFxLyTMWwAFFTaCfFqToQDtUzVltrE=;
        b=QUGn5AlCF7CWBst0d1wlbqRpceyfZY157pMj3heZlvuGOz/mP1JkN0rcBpxlFRrIft
         iLrVCzgMbWCqGnPFTmRXkVvufmYNCgNltj2rUa06x1oLaHDA2dfAZTsnbV6XOA54N8O2
         FXH/08/BdbLtVGFU90kJcDzq7jjUO6JrLKDZg=
X-Forwarded-Encrypted: i=1; AL+hErF1KRTjNx4s8dBkYhCRRCg4thCIiLTn0ZgPTtP7fkGC8ayXRBs23ChF3qQCDpi1xiBaF2e3wqCfuEOgxjAmmg==@vger.kernel.org
X-Received: by 2002:a05:6214:5b03:b0:91e:9437:95a6 with SMTP id 6a1803df08f44-9243681d51dmr26857256d6.47.1797418749931;
        Wed, 16 Dec 2026 02:59:09 -0800 (PST)
X-Received: by 2002:a05:6214:5b03:b0:91e:9437:95a6 with SMTP id 6a1803df08f44-9243681d51dmr26857106d6.47.1797418749514;
        Wed, 16 Dec 2026 02:59:09 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be14csm16159876d6.3.2026.12.16.02.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:59:09 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Jason Huang <Jason.Huang2@infineon.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	wlan-kernel-dev-list@infineon.com
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: add CYW54591 SDIO support
Date: Wed, 16 Dec 2026 11:59:06 +0100
Message-ID: <20261216105906.1855007-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209071033.3750004-1-Jason.Huang2@infineon.com>
References: <20261209071033.3750004-1-Jason.Huang2@infineon.com>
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

On Wed, 09 Dec 2026 15:10:33 +0800, Jason Huang wrote:
> The SDIO device table does not match the Cypress vendor IDs for
> CYW54590, CYW54591 and CYW54594, and the firmware table has no mapping
> for their 0x4355 chip ID.
>
> Add the device IDs and bind them to the CYW firmware interface. Map
> chip ID 0x4355 to the brcmfmac54591-sdio firmware basename using the
> existing BRCM_CC_4355_CHIP_ID definition.

The change renames the existing 89359 identifier to 89459; please
explain that correction in the commit message.

Checkpatch also reports that Ting-Ying Li's in-body From address uses
cypress.com while the Signed-off-by uses infineon.com. Please make those
consistent on a resend.

Regards,
Arend
