Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460238;
	b=N6++LOJ1FuLmd/DmbTmkO5aqL91Qb59wl39ZNQTKrsW9EkOgnXx3GBWBt0D8IUaszM70
	 MgIgRHHLcRSO9gPyIrEzvrNau7PdBmSJYA9vHIZvv0I4C4zRvBb4Kd1va+TT7H7LWdHGU
	 3wQlEBNpUc8BOUT/+irakoKJXIspJ6lPAiqD0YTzzGbd6VRYeb8MEmr/qZdSocwA2tB3O
	 yHYrM13ugdOrUy8EAaDlD9VI7+QidMcgVeICVo2P4rOU60/92tVu3q6ZPkWB9OtMfIm+k
	 MfFxAiMPIAEILqbjGFhvaBxlrEwOT1NrvU7vMVkYKFgKvU3LFPrRp7aMqFPMvHin4GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1rVKD55MccG3QTiKPXX5UgqPyeaoP7shJN73NKWKsLQ=;
	b=de9twzw8LOXUn8IZJIhZya3Unnl3vo12irlNGAFAnC1JoFMsEf2CAOGmIS1fiSIiPG4J
	 ltZaBnb9ETZYmvULuc6QFztPvgT33KhoTtKjrCtXcovVtipeNqyUA1y138K2Md+4Zdqjr
	 Qttpf1mjK8YXKFqo5eedIoTEqsKlFu8zY/U/TCDXXXH1pafyrOGP10AHk/MZSMVFncRdm
	 k4KVOzd0xXwFbNgLHq7ZcSxSdLBXnhgulTsP4VvGK4k+y7o52mfkCDCeG4u8d6noihzGM
	 IDuGl8sGz8LJEYTPBxy/oIXfdflL+KFnSAig96UIQbPNzbL8g6WFeCiCqz1LHBr9gug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXeFkc2M;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AF6606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 12:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXeFkc2M
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3110398f8f.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 04:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460237; x=1799065037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rVKD55MccG3QTiKPXX5UgqPyeaoP7shJN73NKWKsLQ=;
        b=FXeFkc2MJJpeYQN8kUUIjA073LwhX7mrtbUw4hwXO95vkSSptW+5TUNH9INpUnW1HN
         o83OzGEy6irM9CF6Dy3LyDpHiMjddzMbLjo6BrL94DugH+82iolzPWMsQgNnqXNjr/gB
         HTaY9fol2UQxX8GkB2sZj6ohZFlViyTcNqnNbH/94Q0LaoTONclF6SKHON5HuK/Ce4cO
         AnjIsNnuCdK0ErZEHYDUu5tfneodLUsAqE9QpGL8AYDcoE6TEZYWKLhlX/28gksZmTMM
         ji0NLxfQjdXnLwI70wIyY0fMkhBHsA6gewVzYrZCBcyVbG7XKvn2ZfVR60//vHhzg9ad
         N3xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460237; x=1799065037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1rVKD55MccG3QTiKPXX5UgqPyeaoP7shJN73NKWKsLQ=;
        b=fjMN50ERjfbg7CCqY/Oxpolht2uc8XX7NcE90L63FPeKFkHiMJ+9oC2Q5lWjdB+mJN
         UYqea9/tRSSqiIgtiiZ7F2WD10LXDR/xyIUDprU7vRFWpb543AoGOMiAJHqiusd1IXW4
         HIkxBBFR+a4RCQd0yuEQFUFq/QrpZCytG1D5fysYmUmBdj826Ta0kmN35G9gbNNiqPKY
         IG5BLsVR+gF6FDZ+Tk2/+6Fh1JDjgwxtAsDtyQzbCv1fG6uH/rIniaM4nbA9hy5wYZy3
         8P5tveN+LKp739VLQQLJY0u7TtA+i3m59d3gZsHK53cICQyjSMSjXIRJs4uVCPu+a08x
         1JLA==
X-Gm-Message-State: AB4q+uG1TscndWJLh0CS14IYAl4QsH/mCawI1vwk2ysoF+ZtQwe0q0+H
	Xj4aXJlEwcy3o9Cb0nCHkYd70awDc5uMLHsH0cp/V7EwwQ2IWrcoOG87K0YoBbpU
X-Gm-Gg: AZFdTZc3eGnxrttikYN/DxwrIn1FUjW2xE5czCuKJdAgXtFMPqx5//2rDkSIuiFj2RA
	cXwC7irOxP6KSrBwDt8EjaTz+0iJ+fuZH2nPLzikZKRP2Sc2md01YCAS9zizvxPEO8o/e86XZ0i
	MrrkCcSP8fiHYVr57VZYob4rG2ucojdD9Jq0MpoKjVnAvWyq6NT/S6h38x2wGPU6EOVl1GQgoSU
	g8bRQRRcMJQcYJUC3gIHPyp6StrP1Hpvj3rLLtUk6ZUOt9pTbbFNcB9q8AKbGpVLJBbHUJHp301
	URSrOpBhRPxSqOrv6fWQxzdIt0yG9MUS4dUmqL5kPsm4TB2NX6EBdmvxbFj6DLB7xEI7wbDRQV/
	15E/4mW9y7QgQmFxnXGMIo36manDkcOVpLt9/T+hGmctkU+dv+0yZxVa9s1ZdLffEMBFkZ5QmaZ
	wxiBcYa+VLVxkD66ooB2nAApzZwvHU+OHGmXyucqYeh6h6IcHzERPddgmzK3a51HQ+pnljEg0+n
	e/Iu/BTkF2LDP+zebLIAL6gF6DV8k+YXlcO5ZiAV03ILdCblPL8e0aGUuL+Sr4Sth14OF+95ENH
	e4tFoPiuxOG1hTi4ZZHH1ronqZJQBtl25SjymsaZwiMXQEa8gdw=
X-Received: by 2002:a5d:62d0:0:b0:4ec:5562:2022 with SMTP id ffacd0b85a97d-4f00e1e2ccdmr25310355f8f.52.1798460236414;
        Mon, 28 Dec 2026 04:17:16 -0800 (PST)
Received: from Omama.local ([87.70.5.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm42905431f8f.48.2026.12.28.04.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:17:15 -0800 (PST)
From: Jeremy Fareau <jeremy.fareau@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	stable@vger.kernel.org
Subject: Re: [PATCH rtw-next v3] wifi: rtw88: restore the control frame filter after restart in monitor mode
Date: Mon, 28 Dec 2026 14:17:11 +0200
Message-ID: <20261228121711.107472-1-jeremy.fareau@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6b5947ac36454a88aded01816805f23f@realtek.com>
References: <6b5947ac36454a88aded01816805f23f@realtek.com>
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

On Thu, 24 Dec 2026 09:22, Ping-Ke Shih <pkshih@realtek.com> wrote:
> First line of block comment should be blank, but is this comment necessary?

No, the commit message already explains it. I will drop it in v4.

> The RTW_FLAG_POWERON is hard requirement?

No. config() can be called with the chip powered off: if a station is up
but idle, removing the last monitor makes the chip enter IPS, and
mac80211 calls config() with IEEE80211_CONF_CHANGE_MONITOR after that.

But configure_filter() is called just before, and it already writes
REG_RXFLTMAP1 and REG_RCR without any check. Losing this write is not a
problem either: it is the normal value, and the chip init writes it again
at the next power on. When a monitor is added, the chip leaves IPS before
this config() call.

I tested this case without the check on RTL8814AU and RTL8812AU: no
register access error, so I will drop the check in v4.

> I think no need comment.

I will drop this one too.

Best regards,
Jeremy
