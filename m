Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523698;
	b=Y/n0vzemoj5AftCSDi9qRPyvCQgd58mujriJ7OQrfUgRqO6ODN3HNb3HQ1TyrCrHPmt0
	 PhgRtgv60i9FiGREz+fo+64MKpjzyk7ZNqqV6RW5Aej0UYA7DQSjUdFGJSx0Az6a6Go90
	 gZ/gTkYEfs54GuH2U82z1wyCvg2MC3ufS+4bvUYBPzev2ESTAmAPTjfkUbsVUjsSnQDjH
	 Q+nAyH3aMOTuc1ADGi7CJJHI8m82GJPEms5bTe3uge10V75vC5CJh8XXR5XOaHfRqBA8i
	 +lCZUL9CjXjr04+h//rYhR1dFAbEte00RZKZwHsyMak29YT8q/drHvpNxknANXB7NRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8LH5xK7x/Wzbsg34WXgDgSH1zKMLu+kkJDorIq1OtrY=;
	b=de0Yfejztf8ix1hbQdXJ4T0ROP4uNwbxzJc5++G3rM8YnfsJ1LV99P5Erd4/oOpwrfMw
	 /61XCyArzJ91NwtqARXSFfx5+ZGb8bbGR1XV8nTZ55gOUiADU7PioZVluhNwdX8aKaRmt
	 AWZ4dMzLHKlR4t1lY4lMwVP6P4ZfKiA4niB1j0KZRqFcQD0CE2q4xq2oO0Kmtw4Y955dI
	 LvnbvTSZ1il4bo6Jc9pa2P/uCxlZCJrQlUyQQaQU8Gaju5JoopLcUqLSiqzSKDMV8NFt+
	 vFqCA0LIw8bRKtbssnMVhPBlS7jI72XNZD7omF/EChJ72ylthEEkrEhLaJjkFMqs6Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vbo26PvP;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D84B606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D84B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vbo26PvP
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so3703672f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523697; x=1799128497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LH5xK7x/Wzbsg34WXgDgSH1zKMLu+kkJDorIq1OtrY=;
        b=Vbo26PvP683E0nWCt9EoA1K0SczeS1qTwvPdtP1gnmCGr0QTFIONLmtB1rdbf2XNBL
         0rUL6zxobGaRM+h+femwEIruUPSd3vAL92HhQFTiCIHVqz5SHyrMV/9wP4gbTkiq6Yj+
         UYsoRHy7Ibbn3051Z3jDnLJJzW9zTSvSF5wytbr8rM5vihAzfGLZdNu4suNspJGZPQbE
         I+L+nNoEeXITszMugZ4Be3A7PPgFFn0OMe1CngYO8aNqIgJnKmJBc0ERtY8ur4x2synG
         soOXiCiiQ7857JZJKX0r/qCRnW5/+VCHjSGFU+hJxw1iut+jrutGfqkXFX4P/c+bCWkn
         d4nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523697; x=1799128497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LH5xK7x/Wzbsg34WXgDgSH1zKMLu+kkJDorIq1OtrY=;
        b=VRum0x9cWoh1uVGlTDBWygeP7UltWQ5aYCKnKFWD2+LEaQdEWfp4uxUcUeDf7anPJ3
         fbChCw8ElcUeK+DoKrmXnxaXc/eh/6TpDfCugeIrMWGWQvYMJSHYj+4epQIF58FDpzuv
         BxQQwWG86IDBGhqp6VuSDp5i+Msr6Ndjq0JyvjkrgV5LCU84iriyJd/x0SOTE0furWjl
         +5b9kC9xfeaK3iir8cvWxUFRlXkDzTjAnjL3KjjGEW/WmZlJsVtWC+hN52uiXaF/TSlV
         leUTGFIylD0HFP4py/jLuA4bDzsJ3Hownet/+iKkVOEGG2lk6fcV+Y8aFIorNnsLSA1f
         kS5A==
X-Forwarded-Encrypted: i=1; AL+hErFrgxiWQZTuK0Q31N76FO7vu5td80ekUlZ1sBU2AEFx7OiatZn2JL9Pw5+Y2hIk+z7I7YyMcBkosjhPqnLj+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFJyepV7TlATQfI8GciCOVQcycgxUW312NVOs2ZtiZetKtgZZWW
	8+KCqzsVqP9xFQ/DfKA7x6C34Y5SfLMyX7jeo4kfBXyeqf018oSA5Uqc
X-Gm-Gg: AZFdTZfwLvQWVrSOPpkj5jQl8DrNE5JZWlbvNFYhtmz7BJamn6f/cWPFAJyHHLNveQQ
	ojG027Cl7KsHbBzYNMXbWigCT61zGajMzjessp8ksTcXy03HV74akIZkNxZiyTbcmcdU4gQJ7+R
	Rst8bE8WyYu7hWfvRswBFTrgqS15xrQOwF91CoU9Fu6eNPDtInGkzGNwVV/47M8qsTR5KhCt/mn
	gP2xQAYZaCm3Azw5ldAZxCT8vEwW+C49owyqNge7Ft+JrUjvjj3Zy0inRfNs+AKU/d+DlJ9Ppcg
	IuZ/7MmoEyhr+h7zYm0H0iwSrq9wzoGDxmE22MIcP5yXHJd/g6s0Njl2S1cn4jviDHn5fjgVRf4
	x4QTPgJwdgEt4J8L+nKmKGFxa8QQuVTW5ezJxXsmqPtwvCrqjUIH8bC1uFhaFJxNAMEarNNnxwp
	K/jGwViHTMOO3sjo08mBna8tQ+5gw+NQ4Bw2SOPmuAc52Q2L0vnDEpZD0tmkTIJu69tGtpLtlmb
	WwHzZadePIUVoH69feiiNzXbhnOojjSmWDpWqUTlVQ/wdGd5TVz4bXg2m4GeSXwmwu274YgblMi
	4uQSKyR2Q/euJzWl/cQ/fbrEwrOemaMsUvnVpRrfJ4a81GlGdCY/Gj8S
X-Received: by 2002:a05:6000:4549:b0:4f1:4d43:28fa with SMTP id ffacd0b85a97d-4f14d432a7fmr14800896f8f.16.1798523696589;
        Mon, 28 Dec 2026 21:54:56 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm42191172f8f.51.2026.12.28.21.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:54:55 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v6 3/9] wifi: rtl8xxxu: handle rate control per station for 8188e
Date: Tue, 29 Dec 2026 06:54:48 +0100
Message-ID: <20261229055453.3496407-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <1fa2210697c246a4ac1ee0f16b235b18@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com> <20261215125548.2635981-4-mehmet.fide@gmail.com> <1fa2210697c246a4ac1ee0f16b235b18@realtek.com>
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

Hi Ping-Ke,

> _rx_desc[4] and _rx_desc [5] should be __le32, not u32.

rtl8xxxu_parse_rxdesc16() converts the words of the RX descriptor to
CPU order in place before it queues the report, so they are u32 here.
The expression is the existing one.

Mehmet
