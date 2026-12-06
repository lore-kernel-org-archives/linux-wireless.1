Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517660;
	b=SA6tS7y0YoZxE8wxKuyo57DrpLtVgqNugivh8C2pCpDMlPggiO79Pfyi7MtJOWsqjOfo
	 tH+y8927o+UsWZHvNSW4O8/pAMiHpgWpQ9zVseg35gzBGjNCCv0TPlzBtunoFOsG5sRjK
	 jYcBO5ChWC/Jvp1IJhz9MaGoASxyjWp5UJ/PRkdGxfqI6vcscj6XgatQjC/2St4lMvmq7
	 yGqdPAf0anrgesBK3x2xt0m2h0R2JnQx8E3Gj2QMNEc7losiokz0cApgYcF9hlJ2JDEEN
	 5Pcb+XMBIWLnsifPgHky3JOCXNbzHJMmUVVc79PDjQTNHPZFJgQJN1KtZtXpnu6na9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=;
	b=dWTNKaFtW1ivnqu1A5zZlZME5ZzuoMF9JpbPBhn1O6QEmHzUBGkoSUicHTyK/+FpHtUJ
	 wXOH4m4RpBtJ2+0iGkPLK7b+qQ6eyn2fZjD8vLFdw7pwtLI1JYGXkbUhRYkDBdc3VhUpC
	 wa8RuoTDXr043Q6N3zyYCoC8knpRoaA+d7KEomLU6q+e53nP0ryVrLVJJBrDCJAKF9VuC
	 re/o39UfUbZkBB0z8BPGv0ASbjSSS6f0pIhaAh6+4BqzW/BHonQkWu1CEh1n9AFD8bgSt
	 +0g7uYkNEHTjVEk8n8hfG6amzB+TFru0XBnkXiXSLTyhRbzzdIVnDI//DnEtKk21qog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Oie5lrLI;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6019E606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 00:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6019E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Oie5lrLI
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5235be7be9so329009566b.2
        for <linux-wireless@vger.kernel.org>; Sat, 05 Dec 2026 16:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796517659; x=1797122459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=;
        b=Oie5lrLIcuXavGdjaaGpLwa6RJoMZetwsIUmviekjKbBMgCEEbCIe7S4TZU5Kw0Dpb
         RkbKU1TgF+DI3O6RcVd3C+TaRGCVvMm31jeDVi9lRg73YUeNnUhc8DYtoWyPvoKz7wxG
         5UsxldDnr11yq+rwERPKP+ZlotjhXu6KZlJOMyokpTD7adib1cnNRra3DDYywD+C48o6
         OoNSnH9LrAHkYbXzmA4WLZfRK6HPAZEnBQr6ZNj6ZfiYQD4l4BL8vDJTrP6nDB8kPMf4
         f8Yu1R5BXtkn9t+VLN4390TOcozqlirKBf8NzVLpyfeWG6XGKPClL+T+d8A+Q2Ssd28+
         wtqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517659; x=1797122459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=;
        b=uNWW7nbOh22KYyp2IVwB9i5H+pELznMv7mxws5gCdRITQYpyjldCa3CMyCQb6gmQA2
         2BFDUAkMBRhU4FRZcKPYJIWDVh183lVH5OQ4cXC13KPKTJBmNVoXT3P6G/VVG4NeC4bJ
         esT7KizCYnG92h4lzmDuC0N/pds/Zkxctu0RsHt2J7cniI9V0MFyBH6HdGDJfrWzSrij
         8haUCRsb+mHGpVogTim5foQDggyHly/KZ3l9J/0jkxJBp3C0j6/+f0vh3TaMLrjAhX1S
         17aKpt1e467EzPd+mVioAQV8A1ek+l3O9k3W8OiB5RNxFTnRZq1TT89ygIm4qORvYv1X
         KSdw==
X-Forwarded-Encrypted: i=1; AL+hErHGm94/d7JEWi8mDE7BSi/yzH+mVD9OlLe7rSfmqwykMHurO6Odu9jJ435tRrIHlfAi19iWeLDG94xSW48PzQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8BVTAtoMe4jwXKRjWTYw5tDnAMHW6wqFW4R4KU6QIbK3LbDOnT
	/D7DLHUHH2pckvrfk0vOadlgBT+dolPYD+Rj6xUWaaQNNyE2qKfQE7lBnsHh1gSWOw==
X-Gm-Gg: AZFdTZdjYGpxZ38PByQZq5/e8gtEKQMk35TlMtEm73B1C7JkSKGBdp0tHa1PSnECuNK
	VilGblrmhxM24GOWhdO8m+nl5aAj3nE6ZeXRTdPF2RH8jvXmQdP1iuloZyCV55VuuFTtr7C3aKj
	qrkzdfezPS9LgEPN604IO9zPXU9KJ9UUK6NIHEgvSzOLnd6BfOWgz2jLgo5T/qyKlwknBWEEiTw
	gv4zIdy/mrs0eknLJKVDlyekA/IhwQHMRC4Od/Ya8rlXRf8PAyAvs72Ge6uo+o92jAlkGQGS8zW
	Mv8BXzj3qlHLSls3Ytu8ofYUb0FO38lnOs6sJWy0OO5wmqjB3gVy8FUewylRlMFzP3Np9ziLw7q
	WBbyeB5IRO3MbHZDstye3Bjet9j+Xx7UfTqshuU26tsZIs83d17Fpb8EZWyoqueoXx8gQDGnJk5
	4ki+GKnxbQgsDmnyg4PgSv+W65YQGv59B32hhxx83sWyCK9Aita4IbA8WJmAOdGBkp8TzEOz8sn
	DmlYqgzvmYLMwhwYH1emFfKqcJTHuyQ4i++vAH6HhKCTv0TiQKd7MWOPpe2gkqRLGF8Zmidy/2a
	yWFfEULhZu6+cn9erUAi6xS+YysYXlunDTDvJCDA6ku2w3iJRcNagaiDh+rPS473q96bRDqpRTU
	Ar7OSyy2EDavqIfNe8/kJ4hSd09M7PtWNY0mS69F0l9lUVN2j+2vq3nw8rProWL3K3opdzen5pG
	4DTCJelKN3hMPCtpRPNzxi4F8laACukdi9BSoek2nU92xe6aM+oRCGPzq3LD2znZXm1UCOxDqQy
	eUkhEAeeOZ/o39Hlqo6JdVTTrc/+LufXflOdqxICoONhCpqnon3qt27XaNFAp3694bvQgfIGdoj
	Nm/mW+D9kYnpckMNhESnN2v+wYZ5SDs=
X-Received: by 2002:a17:907:1b21:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c52624b80b2mr452635866b.23.1796517658381;
        Sat, 05 Dec 2026 16:40:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.60.78])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381e91sm292371366b.18.2026.12.05.16.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:40:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath11k, ath12k: request firmware-2.bin directly
Date: Sun,  6 Dec 2026 01:40:52 +0100
Message-ID: <20261206004052.427431-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114222058.184034-1-julius@bairaktaris.de>
References: <20261114222058.184034-1-julius@bairaktaris.de>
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

On Sat, Nov 14, 2026, Julius Bairaktaris wrote:
> ath11k and ath12k request the optional firmware-2.bin with
> firmware_request_nowarn(), which silences the kernel's warning but still
> lets a missing file fall back to sysfs when
> CONFIG_FW_LOADER_USER_HELPER_FALLBACK=y.

Jeff, the series still applies to ath-next 68963d5cbe90. Is anything
missing before it can be taken?

Julius
