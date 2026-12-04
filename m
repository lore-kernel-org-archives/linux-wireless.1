Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366303;
	b=2Y8VzI5arS0PhbXlOoviovQhhxpATZh2b25jrd3cd6cY5uupqS6PxNSVh1RM/0wlvpBj
	 0NOHVadVqBknuSQi43D2r+ga1qIgzA1eCfNwmhVN0kLRnsN7t39M9vtxSIkrlGdpMyTkw
	 eOd0owSKr+dM9j9qpsZn1YPFkfc7qbSVJqQV4xNzXdIZ/rnoOTEsT7HPhjycRA+reFvVk
	 d0kjkX4u9hgW1KydTAfj4XeguC8aLvSScO3sVaZIwXVDPUqkB3XCxZ6ilfSICWtFb4IaB
	 nL0Nw/6dbWeCcYPzL+P9xQXKf2bB5i8wyngJZkViggxLSJay161hypiv6uzY19wniFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=htIqN8IeARquuGE/ZSuwPEbvuL31ZeLfWdSyn4YSaQo=;
	b=FL0qdhTSfyVdJ4tSkCWwcG/WNOui+8NsdNPEwnPZbuUmSnYmzIDysdNTXyLA0ya53Uwo
	 LLwfMIqPUvNUQTLIQQpsEziSKBMorc9EGuUNlZm0c1RzX4HVne9dxARz9gO7xlusGu3M5
	 1YLpCruUYW+63H2HTC39RoXg4N9ayUf6TSpQp4TOXDXT7egRDsAMp92p/KqbvqSJGCPo8
	 /XHZcR9zI3/ZWTmiOggjs3cMm0U85EKlQxgQdeI15dP2zD7yl3JQHisEu1jY5kGnE77JC
	 1AU/4By9IuOlAi+Lzw/A+e/y1Dhj3unyYxdyMGIf8sbftBvvgNhLtmOrvm3BW+8sRYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kI/l+Ftk";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9EA606A32D
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 06:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kI/l+Ftk
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b467581b98so3827985e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 22:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366302; x=1796971102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htIqN8IeARquuGE/ZSuwPEbvuL31ZeLfWdSyn4YSaQo=;
        b=kI/l+FtkkkPJuGKRneApZ62g//Lle2oEjkSey14qnbBVVN+8i081J92ua6HlcyP9Vm
         dMHNbzkUdPWxWTeLjIumZS79CldBDZvd+h6FSo+5VejMJ/rdkQlFBxujixJIak2cQTqN
         SnAACtKCKBnyexVKdmK9ZufEC6zaX6YGPAtFRsjvIF7IzcteB0s8TwDXKe+Xv8w1R4aS
         B9kONjc9ekbG/DY74+PiDXeQXuDO5sTeQ1D9qnaA8JFO2Dz3d8WVS/sa6y1ybF6yeONk
         Dwg1VHeWOkWGlhR+HUtzSgnzir9agfW7dYXKpdWDXhP0qqZEJ+35JFKrZLkWKWnFtO+X
         2N+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366302; x=1796971102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=htIqN8IeARquuGE/ZSuwPEbvuL31ZeLfWdSyn4YSaQo=;
        b=OR/aI18aSxWluzgdy3tJCnM0yFymsqHZXDx+RuFBGj4tcf2bUi9m2FSLn3WHXpBcfZ
         fH3jZpEmoUovRUnmvEE3HkluFtRfGSKKHcuIgdT8roqTQmlej3k5WYRIMIInjfAgmLuV
         Tbn13IEiFCB16wCsUvEcVdlmrGj4D2yR2enACCpSOe+W40uWqW4YGt+bX9g4XkxaR3yb
         A/thTvlqCquUXprxqLOD2UAtsES/KHLQfP8jLqIR3dr3ONxyVhNl+zutXgCVxD4zB8JA
         DeAoAsV53B3jyQk2eFP4+ZdkG5aAy80xBdYBTmc2lxumOP/FCwzAe3SQqmVulXx1NCKe
         JTzw==
X-Forwarded-Encrypted: i=1; AL+hErEAQNQjJKLioTxR2Z8cfIUB1LwSM63aNKoM6qakwX4Qp5wXFDvMPyZwIKIBIauA9Pg3Neh3M1hCPb+658fojg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZkQH7dklDU9ps1TMpRiz9MZvUG4URSSPGJuBonbXUTIbWGo+G
	GdQl7ix803mRcET4OpnGgQE0aBps4czg7ghCmDZNTfOBtQcGs479SvQB
X-Gm-Gg: AZFdTZeW5tSY8oz0OyvWmw41CKoYR3NmSp23u+6Kcp35CBedjz0H9rlxxlz/pJ3UcUs
	JzbM++aen+yMNZra5jy7FIKI5AuQJ7+LayTjcrLcHnLRX6xY1QufiU6d0k1QksDdiYe3L29rwzb
	RPmDc3P6YBMUhfDUxC5wZQDT70qL3pXpVHjbwRjihwQJlEadDgLGPYKwukxEGrJbId0iHf+8pC0
	ynSZBF9qmojun0a0nszi+KBD87ElKCvkkMwUaz1JqK/Ec7XrcM1SPY4U5w134uFWpODXGNukePm
	yk29suziu/lkfZ/6Lh51ScGMrPZ93S3GAhdHd0cB35asXhYqZPhEWjSN3rAIiS1kfYFdzRFnjoR
	lU+zEmW7+k228eVp8n+5hx4hZUMBLmFlSf6w9BTHHH2MrsvGXE63ZQ6hTL8XLXdXyYXyMXF75ed
	fp3gCXqvHFj6Zu42d/TzYT3fPBrFqn9nYc0/Tb8VCskYwm5/+nB8kA9SgAqTsRa/Uic7UE5ahPY
	tgBvgvb+VdS02IOuTMlaNovOtWhyGcC3bpaMDt0JjKDInzMIT0cj4RL9O5jIQtxAqbvqXPrIPWR
	VBjMgxpwRO+BqJsHuYXuqx40ZCLVMN4JJqU=
X-Received: by 2002:a05:600c:500f:b0:4ba:59fa:510e with SMTP id 5b1f17b1804b1-4bbeb8edbd7mr14740335e9.23.1796366301884;
        Thu, 03 Dec 2026 22:38:21 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm126296045e9.1.2026.12.03.22.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:38:21 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v17 2/3] wifi: rtw88: support channel switch in AP mode
Date: Fri,  4 Dec 2026 07:38:20 +0100
Message-ID: <20261204063820.3896551-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <a43675cf3d7241948fd04e9ec1259d8f@realtek.com>
References: 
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

> Prefer positive list.
>
> vif->type == NL80211_IFTYPE_AP?

Will do in v18.

> As Luka's comment, please conder shrinking your commit message.
> (you can make a decision yourself)

Will shorten it in v18.

Mehmet
