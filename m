Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653797;
	b=dRPC8xQUWaUlZMqyvxWVc7L/qSDgV5qqohTGvOW0A93fEyWHtqwVYUXvmNYDWtIzm1OD
	 zsIcBWPRriWOusEtOVfgOoYcRr5LHyCf0/FtLIw9OxDoTJt6gvn0uEmvbeqvBSpf2fc9l
	 klaiErF5xjUcgEViG+KnENnvjEkuLeBToOeSNl5Jg1810bnLeEKT5w0iruOnkSLM0lR8n
	 Kp49D1JyYduVVHWXYKqbUHF+pGJ8yqWlb8Vd181IfAF5LA3sgqZ4nXc9lCLE4Is6+YbRg
	 kgQ2YqSfr+F8GBMxu5DNHXpJKVHtOX9m4dH1GOtCc9DjxZ8YTk9z0KbdxpCZ798wa+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LPFBTEJ945nD06AVt/DOJYzvEMi8Nz3oOR71jp61uPQ=;
	b=V+Z/ezqcZJ9b7o4GKomT4VEmU5lmtW5P4ZBAnYvBkEpS58+VhDLbRQZCoHQVyer0sx0r
	 66o222/Zl12JDBmV5AlG95wNL/dR28BXmqBKPW2y6oqs7UAdQr7DlI3d4hT+ibw0W/wjR
	 LOkI4U7ikRWFaDciE1GtrE+prpmdNYStyCxL8JCIPLXybwu4xoGIku4wwyqbcrGKHgkRa
	 BzkWXYf3mFsi1/daVZbOnuPhc1Mf9Iekg/5haRT8flRkf6z+G+DmNEko/LrZm3p4YwEtQ
	 lSQh8eOR5D2zFOaROCv9GtYinAHwIDFFDx+1Bk5Xg/eGVNAUucW5SVHLE1Rc7NOLskQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bv7pe/xc";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5BF606A31F
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 14:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bv7pe/xc
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so23174215e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 06:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653796; x=1797258596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LPFBTEJ945nD06AVt/DOJYzvEMi8Nz3oOR71jp61uPQ=;
        b=bv7pe/xcjXGjPhdWcDo0yR2Ow0ADScwiiw6KRbPI7J11J9LUt+TY/AKPXX3tI2usMg
         hU87uHbCdkLFa8Myt2BfTgoqjl/aHO+lEPcmlIsbJ4Ie8jwN+R8dajpx5blMnI8LPMwv
         6T9bBPkIk4rZsRYjtyIXjYg7fKqSiyp2o9A73Ay3J3gKUhUQPSlqGKWEXiYMxjpwNN3C
         2PFOFVhd4fKf2p8LQ9khSF9eiuzOAq6rVzyw1A/kW8iJOp20Es+fCQEI97AVFsjDyYCO
         xt5BBTpiBcyBgrVpFLeGU2nPSENSMQabVR4z2FefDFbUtcEpIFE/2m/uaEtSJzlPWLKZ
         dHgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653796; x=1797258596;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LPFBTEJ945nD06AVt/DOJYzvEMi8Nz3oOR71jp61uPQ=;
        b=CNea3I+doRou7BsyS/Cpw75Gz1he023tAk7iynNkBVfE2mFnfX6JHr7AcvFCTps0Ro
         Wp1ijDi+i6Hfa8+VCYT6IvZ/QegPUKOyr5hyFFy/AQKLDRYjsmCeUtCHJqmrtq4wL0bq
         Pe+rruI36750RQ79FZ+cXReB/ZFuxzPoZMURNw4u1RjVzMsQ4SkO6BiCfdd0pnPHMXwT
         ZQOl53IM4Ry8ZOSw/Y9DrHU3z/SvzENv4FGkPwd+Nhgw6RCa0foJbZAdpM2s3C6IpGDm
         brwzyeubkxY7qPzZo8cnTleVZsFh9TjDahL2tGmJiv8Lpicfo7lrKIvXYFszyeHaODho
         1XQg==
X-Forwarded-Encrypted: i=1; AL+hErFH+Z1n0cE99sVBoJbRiRXTc+p0He2JeRB8x31t9ZYtQa6e4yvZOFcebXmuRdqyBRGW8o12tdj0o9Me+sF1bw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ppnNAQppc6vwD/HNcAjTelabCp8LlM281ieT/qlQbsPjS2UIs
	xvasS4S0xeSoFLfwaHUDb3X/KPZl6IfwZnpat5d8ozfJNZYjS1Qfy5Vy
X-Gm-Gg: AZFdTZffpQ6O4AhpAjGnHP/H13DnjEo+Qgc39MM6bvFohxnk1WstIb5KIbSCL4Lv5Ob
	tC9P3nBSaEjNCpgNHONapCtLUIVP0mqNsK8JCNKQgBODKCmq7Y303hImbb+SzLcmIo8x3Lz8IAU
	x6CUOT9A2kOgWXbB55XRDSAYdNHXulKwT0hwG0mwQyC1Nes0Ui4obC4N2BHTvJ/i+xHku3xQd7t
	eHdwuEn9+uXtDSIfUAYLPe0Y2X1LhXKEYlxwNfygqN5TIPw09rOJAZK4F3GAwjSrivSbvZTw73q
	bqvyDxkWa9OkfdKcdiUYK14nOiUPFvgAfjiaqp08qk8btB4avTi8nYUOg4yWRHY7CEcW6QpbU6f
	/pw+EO+nbS5KU+ljveRjtGSqyAy4fHFLFYW8AiUVIHz1vmSOlLvf2ppFEKUVollPr7YSuXSwLjd
	yOE1onDYxQ6UHpqeMbN0BUL/dgPIbWjhD/80XOz8dPF7oqjmmP+wfNLCCf/9VEjx1An38QrZUOx
	/yDwsQ5U4JJ2K1LSHZLpH71bLmEzhl3tbZik3kPL5Ryg4lYd9eS02BqaQ/3PmBOOUOCYcNf+Wti
	DnYJ7qWGUK9uoNO13PfpYHTreinsgAyfwY4=
X-Received: by 2002:a05:600c:8b10:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bbeb8bd9famr223219785e9.8.1796653795673;
        Mon, 07 Dec 2026 06:29:55 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm428537995e9.13.2026.12.07.06.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:29:55 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Dmitry Antipov <dmantipov@yandex.ru>,
	Kalle Valo <kvalo@kernel.org>,
	Navid Emamdoost <navid.emamdoost@gmail.com>,
	Qiujun Huang <hqjagain@gmail.com>,
	linux-wireless@vger.kernel.org,
	lvc-project@linuxtesting.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
Date: Mon,  7 Dec 2026 15:29:54 +0100
Message-ID: <20261207142954.3575931-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <871p7tuqc9.fsf@toke.dk>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Toke Høiland-Jørgensen <toke@toke.dk> writes:

> So this was the second patch, right? In which case, please resend as a
> proper patch.

Yes, the ATH9K_HTC_NONE check from Dmitry's reply, not the first one.
So a new proper patch is required.

Mehmet
