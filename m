Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849938;
	b=SIKgYKd4PLgxEotdH2k97w/VT6QLoXEagoExhPwpFJeX31+MUSR2sdjXIwwkNi47I6iC
	 SU5B3VpLkzF0W7w6TN/LswH6YlzSvthSF55OBrZyrAviAf4JGpzkROAOZ6uhjdPpTILYz
	 L1HrXhCXB+hkmq8PGWClzg9b3cM+sKikaBrAzS5kGiQIeALLvcfLf/EWbUp/2qZ5pKTdw
	 Pd0ijX5vT/4p9bQb54OOCQUppdldjoA4EfhXlsVpkJA8dtGitZYHzCCUUMKBwgc8Y6bj3
	 5MfAOqRqD+g+ph291lwJuJbXAOiueBhBzNsOuyJNJnpHhiKEn1/DPhyl42DYefX7p0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849938;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=XBVehXssUXiJ/5hsmNCOkc7PGj2ZLIFyGY2iNCCNL0g=;
	b=gHvtOMG1f47MM90o/qlaWrUv4Rg+1WZOyg0+5Go+JCBlvHTUA3IzxZ2rQRfD4fa5lIlf
	 Jtt7DWbJABFiv0Oc6/Qwxmc9tP84UmjsgTxkp/xpTmszVhcKL1FuP7luQZHi/wM8y/59b
	 Qs1apWzirf6+Xv6ZS8eIHnnmsdgkOOmTiNVKairdekjdtrFUj6J+v06LyM5o/XYkRELln
	 d6BzPagClsEzvcUvQdT1bVAr+YSuNgIwJKSC+KjR72gXzJ7W9X2WnCI9VUh0pqvBgNOpN
	 nChzv97Vq+WpbG2q1Y1iaOfOAEKUHxnEcNZvyJXPYaOnWKiAKepgPR22vpMeExiWnww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cLzeLLlc;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175D9606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 10:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 175D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cLzeLLlc
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso2211765a91.2
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 02:45:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849937; x=1798454737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBVehXssUXiJ/5hsmNCOkc7PGj2ZLIFyGY2iNCCNL0g=;
        b=gLeqvQo/AelxeItTR6BRWWFSfCZoZiohJAO3xcT2RV47ELF0HTO0HhTBpQa1erH/LE
         15Qpr4SX8Kjtt5ufog605kUViso9SZ9WRnSOogUQREY0mCnWfrnrv+fch7RYxhdox6ey
         w2ZBemrN0WiQtkpNmAXirAI9AeQR3oewEyGZXYDSBAPyiRtMyXCgPo3DQ7wQiJy43Afn
         5gtT3J3B82i3bkA0vsHXMf9LIGnq9GuoScnKkMol/jZff4ky40a8RI1seIIXMh4yWV2O
         x9mG8/3/zWF5RQ00oqrlvaKKscaiiPXUmtNxuNEdexMnxQqndQwKL4fSEI9gg/zmQYu0
         8ppQ==
X-Gm-Message-State: AB4q+uEfge1cNFMGQNMa6y8Qdj0Gz8dect7MhRErDZt9esPMIcE3x2OY
	5ZVQsG/pZ7u2RI5uuawGEpJpzZVax6WR26need4EjbWahdtopol/+SGWt0DhTI7YM7gnWiqMWKS
	XUaLiR2WoLitynx1ayHbs3SCoidg4n4hmLJ/Uz6E9kldeagPkR4Y4+HCqIhqORMAphwFBmMvTos
	8owWlagvTd3GAI/qDbYoQu1mdQYNSAbepFEjRxxrBnL1c3Cw3O690+t+86NUNWT16R/UvfoJlJi
	GJTmOMFdmuta5b43Jf13ZaqLZj+
X-Gm-Gg: AZFdTZcszQiPCvTSgBlMpLoaAGH21vBGQO28j/jHplaOqpUENHoq9iRYInuzRP2k+ht
	ZJG9tnuhzMS8D85ZKvNCGJEK486bsov/+RmyCh9VaX+io6Wg+cdnCzirxkwVVCTWG8d4KfaAOL6
	/1Mg6w5XKIiHPax+CFfBCFZdYsfZbsBA2tNSiaNSpRg6sXF4f7yEIMpOBbxd2YNM5ZayGU0VRud
	qmEpW/JEr/qWGZIY30r+6qpXH3ENRNBCaERialo2dSCVECYW1zQZXgtIb4s6NBNJnhxchSIcbmS
	3lDbb/Qx4B3HVCT2S9CpryvaL06hhCsPisBRpnaj7ICKkDUwCvqv0t/0aYDr71DxuuMAeGBGJve
	E+j7unYn4542G6PuMdk5LxXf4kRl2izg3q8fFiJxo9s88a9E9JCqW8Zjd1gumi2o0qlLqNuy0mS
	wmyyyyPOiF6CQCDs9LqvA6kcTiJHLmeRh8C93HMc6ZqPDlYl9FM4BA
X-Received: by 2002:a17:90b:1d49:b0:3bb:9904:9a5a with SMTP id 98e67ed59e1d1-3bb99049c70mr917079a91.4.1797849937180;
        Mon, 21 Dec 2026 02:45:37 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b989109cfbsm2934492a91.0.2026.12.21.02.45.36
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:45:37 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94d50bd21f9so880628685a.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 02:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797849936; x=1798454736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XBVehXssUXiJ/5hsmNCOkc7PGj2ZLIFyGY2iNCCNL0g=;
        b=cLzeLLlcyvisteZ6HntklZfzVHUmkdGtmWu9ZthxTDx2vcDOSojEfDdhAvGjMsq0PR
         UsiqXgVyRfeUKlDYzF/R6cumctoiWem+C/CxoBlQiWUOdOTQTcuM7QFL+242d1JCVfDI
         y0qQigBaKZaNXuoISNKXucDoQHRBKh27Tx3iQ=
X-Received: by 2002:a05:620a:410e:b0:94c:b358:f6c9 with SMTP id af79cd13be357-951dda9812fmr1226142785a.59.1797849935938;
        Mon, 21 Dec 2026 02:45:35 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:94c:b358:f6c9 with SMTP id af79cd13be357-951dda9812fmr1226140085a.59.1797849935534;
        Mon, 21 Dec 2026 02:45:35 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdaesm521643285a.1.2026.12.21.02.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:45:34 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Sergey Armodin <dolph-in@yandex.ru>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Angel Lindo <angellindo@gmail.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next 1/2] wifi: brcmfmac: pcie: clear the driver data when probe fails
Date: Mon, 21 Dec 2026 11:45:30 +0100
Message-ID: <20261221104531.1282034-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203163046.107857-2-dolph-in@yandex.ru>
References: <20261203163046.107857-2-dolph-in@yandex.ru>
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

On Thu, 03 Dec 2026 23:30:45 +0700, Sergey Armodin wrote:
> brcmf_pcie_probe() sets the driver data to the bus it allocates, and
> frees the bus again when a later step fails, without clearing the driver
> data.

You may add my acknowledgement in v2.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
