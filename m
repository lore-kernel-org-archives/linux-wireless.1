Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572111;
	b=zLY05NJFsVQl59pYu5MFznra+b8VF9Uwp0hM9bkdnZ2veWK9g+8uUmZvM/Kx03PrhXVR
	 pRujHfJ1Jn+hxgvKXIVI3UB41jlLWx3ZaWTe13NAD/88i1PC8P+WhfEpz0TIyuDUebbQn
	 i4TkTO4oJK6h34CuU7svR5einjfanElVzqXceKVlEkLEj0vQaDULUz4a+Ht0RrA2q8nf9
	 kPzLGXv+vzYmVvl+MLCOGIzQD9ZG7t1cJEH3q4HPRGM8OzfOhlzLpXtRcwk6C5ivnnLS+
	 WiO0XQ3dY4+dM3TZEn1yPIhnGXiCcPipbFnIf95JbnFsl8V55gZzAuAqV02nqCTHEsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gpTlLUNkEQCDbpvImNGjq/1m0CjEL1I3eFsCQxApZU=;
	b=q7VNG09Ea2bvziNCLgRZhkago1N6b59JSKtoSXEyXnAHvCwxjYRgdO3Tsd15Ny7s8Xti
	 WkENjl6ABeWTL1c/7HAJIpe087P90OQE9R0VDJRqV+vGP3zENbFW4EUfUVv2QpbIqRnPb
	 xpMPeqQcwQI4dYqZnbAXxZ4atXolDzPc8Za4ftjZo4tU+ytDN40x8x2/Mo24EceXBR+1s
	 bUiEhG74t1tTmdzQFQGGgRdTGt8uU/DMgNxAbxM9K6Y0tROsszbTIl4DOb0sFiXA8QxHe
	 Q9dKU2EWgoy/NQy5fLM87uMK76X7AUlcqT9JMdhrJrKCHTqBGIbG9L16VS20+sAeFDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgMnCOTs;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C85F606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C85F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgMnCOTs
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c521de65d01so877284466b.1
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572110; x=1799176910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gpTlLUNkEQCDbpvImNGjq/1m0CjEL1I3eFsCQxApZU=;
        b=qgMnCOTs99PVfGuCjMO+przo2Fw/w2a52X8RHHoBhfwoNrj/G5Z599UysxgMLKeX1z
         XrqIz3Uh+1uTOf0rQEKdvhVpTVBjybqtYnX/xCbqZ4BiPL/qy73iHSoJAVaeoCPC5lbq
         k3DbF5H9UpboUGeVQrldFaKrgPGzfsCBiaI35zRtTg2j3O70eHZs64SyTDhonlZS9/wj
         UxidP6bYXmT4TbtBgWOkdlxFt5ThJ8U7od58xEs0Okcon/rTrdMTLAWCqV7yHpP56uA1
         d3mP3OeT8i+m1JEmubjvKdzJBLNr7LE6SLe04KsYRLgV6dZl2FigtdzFGlF5cfWlTBqn
         8jDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572110; x=1799176910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gpTlLUNkEQCDbpvImNGjq/1m0CjEL1I3eFsCQxApZU=;
        b=dY617XUOu20nnlxoEniu99izEasAiOOtznDPguYibIgOr1QQ9UJkB/D6SJdztomvna
         SRYT445dry7qE57EBILr0uyDr2B3xzawYiKVRcw9fRN9ZY0KV59VKQF99qpCJHrbRnk7
         3dpLILeHTyr3FEdTni2yqh6fOyGFEZbYuagWo6q6JiuNleMVTpp7NHdcv048DLQtq3X2
         Ft+ux8GLplWvnPQC0UGVSMsgmCZ1bt7PjlC4U1bpRiWGMS64Hprd89GqeHjZL9c4v8qL
         0jhgt06nDUC6cb8Qym5YS9kQf8s/iv+5+ND8q8tKrUM/P6pT+sXqqpr4cF5R2+xYye2Y
         2ILw==
X-Forwarded-Encrypted: i=1; AL+hErE+AvPiHjSZ3i3Uz9Lf0NnL47PkqPm2H34YHp+ioru6ibIg7YuzjLjoh75N1wUpzGvJ1vmJCUtyA26ptAWhAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZEZV2aKBmEB5eXAiA30HHo1iUrC7D2t1W2tI9hoU/fWBeSm4U
	A4vHbbeCzftfT2gRK6cJN+LLhwzFhGPfYa1/j8p3x1cakUx92eIv7qw/jFhRn1zbK7g=
X-Gm-Gg: AZFdTZedLyZBeNMqAewf9EAzmpO13BSIW7Pocmyym5hD8QUCaAFxO3SkSK8wWV18YBA
	tvHBG+9PhKnL+ScD/THVyc21qSdleqKczm6V8TB4bbBP//AfohCQ9YxOvMgA8/oJYXOXPlll5Xa
	i337Ko+ggWMTkswmR1lASsMiB/gIjYgc8AXehgTaXGYHGr3lhlaDnHXD+lLAeXGFCyhJGaOAR5P
	pw63BdS//29MalITxXW4XGsVTduWwmu1f+5l1jmhg6MA9ZjguakA2ddbMrpFCQPfakF6Za6a2Iv
	CVrr46zm52GQ0zzeBelzHD5GJw4F2w/ozses2GRZ9NhRmv7mmG8VNt74r9i978dxQcVvNqwnU05
	+UEkpH71jktnOG8ey8VGCjJrw5MvlXLuZ7ZqIpJLpIsYs5jpD9C8qJbr213ok5lt9OwPEDcoJND
	pOv+4kj+bj8IUTnUSew+oVkxocBcsWt3/OHCuekSm/5DYFDQr5HPi8QQ/VSq7AblF1ZA0XZDN9L
	9XLkJIQuzZHUS48vPqiq0KiyaBZhcQ8YD8XEsxuHu4qqA936Hl9nYGtSELTK0XrkFOKdV+A23RI
	h1qbyUFs6EuCfGehsQCaR/LCpXXISjEvyXcqJqjmBSIOuYIzBJXOtc6C/sGxJTqlxCgcry+w34M
	D
X-Received: by 2002:a17:907:96aa:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c59ea5fea03mr1470292066b.4.1798572109540;
        Tue, 29 Dec 2026 11:21:49 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a59f87ed8sm235123866b.32.2026.12.29.11.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:21:49 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	trijalsaha2012@gmail.com,
	marcus@means.no,
	Hector Martin <marcan@marcan.st>,
	Michael Reeves <michael.reeves077@gmail.com>,
	Jason Huang <jason.huang2@infineon.com>,
	Carella Chen <carella.chen@infineon.com>,
	Darren Li <hsin-hung.li@cypress.com>,
	Girish Rudrappa <girishbukkasagara.rudrappa@infineon.com>,
	Daniel Berlin <dberlin@dberlin.org>
Subject: Re: [PATCH wireless-next 1/6] wifi: brcmfmac: clear the pointers of the wiphy when it is cleaned up
Date: Tue, 29 Dec 2026 20:21:46 +0100
Message-ID: <20261229192146.853299-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225051449.432140-2-luka.gejak@linux.dev>
References: <20261225051449.432140-2-luka.gejak@linux.dev>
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

> A reset of the firmware detaches the driver and attaches it again with
> the same wiphy. The bands are freed in between, but the wiphy still
> points to them.

I ran into the same bug on a BCM43684 last week. My fix would have
been nearly the same, so I tested yours instead.

Without the patch, the first reset through debugfs ends in a panic:

  WARNING: CPU: 2 PID: 378 at net/wireless/core.c:972 wiphy_register+0x510/0x8bc
  ieee80211 phy0: brcmf_cfg80211_attach: Could not register wiphy device (-22)
  Internal error: Oops: 0000000096000005 [#1]  SMP
  pc : kfree+0x38/0x23c
  lr : brcmf_free_wiphy+0x90/0xc8 [brcmfmac]

With it, six resets in a row worked, three on each of the two radios,
without a warning.

This was on a TP-Link Archer AX6000 v1 (arm64) with no network running.
The driver was the one from wireless-next with my RFC patches for the
BCM43684, built for the 6.18.67 kernel of OpenWrt.

Tested-by: Kordian Chmielewski <kudzo51@gmail.com>
