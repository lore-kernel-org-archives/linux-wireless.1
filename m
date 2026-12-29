Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523702;
	b=1tEGXq9W0uwlyEDX5S+iVi3CFsbXf5qa9b6MVYlJu4MT3MYz0/XgpzP2azC8ZEdP2o2X
	 yv+8kYyHIut3hqgLFM44SYCSaFnBPyxpF6sMix2i6t3BfWluzu1K70UAJRJYDrOH56VXS
	 kdivCuh6OfEHsJHug0kDKScvQw/OG5wGb+bj8A/w4OQDOM5IBsTcGeJIUNiaocNjs+X+4
	 N07bWtR7LJQ1ql6yLFSEdBvV/IlY2qZfNquQIu8b2S/Mv/nqRu2PIwBP6wMhwWZbwLUQl
	 7fXWdn/dzCOoydgAMi90OLWs2vXVtg/vRF8Y3pMVvugpx+H3cFk6Ah7cUUbFTQrxNjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BPmXjqOnWFYY1S0Q7j8HwpXuaUbte62lUzWdgyKDvc4=;
	b=TkAM9wCnlrvvwx+Fdu9c7IA/p4M1R82qFFt0i0LSZWILN8252xhi5FgvaDN4xRUOHF88
	 2nEqPVeCtCdXrZzm27yh2/F+9TdzVKahMyg9yr89KeZ6dyEVApmRIniPE4MhJFAsYLXKX
	 MVf1dkUFSsOPc1EXMB5S2Bzc/kfnFH6AG3PuS+SbEe79HeiK2hhkb+hMYqv52AoR8+BWw
	 9/JGh6q3HWEpzL3hPB65vxIIXw4I0Qrd0ie01UfenwwBPGKAgSyQvEevMJ/GswHayqjg/
	 JEghuIvVnlHmpsOAMKWrcsHu4hBsD/C2XxpJbvqaUx5U2TcvxrY6Alj5KjAwE/crYcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDu1+Cdz;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92266606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92266606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDu1+Cdz
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1523685f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523701; x=1799128501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPmXjqOnWFYY1S0Q7j8HwpXuaUbte62lUzWdgyKDvc4=;
        b=cDu1+Cdz4YgtH8s2csqtBfXAd9Dj78ElmPEhijhnoudPVtb0n9KQaxWS/FA5m9GVuq
         aymA+xtXKTYSsqB6L984xwUIDpyEmyi+sOvl5BqqA/mj5lnBfxxi8/4cR6aGJmLr7EQf
         8Amgii2jXO0D0UmTUaoldMt44ZOWOHGlCpM2NIhG1ALKnE1t8fmXvEMZvPJxf1Ca+Fkn
         5TR1I9OXEfLfy0ZpQ0I/qNYF7p9ZyECY/fROFXcFhQmE4rmXqo/MR7vwMHqqfJkJUBdc
         SmPq1xrpmQgOLuV9wCve7kpD8gjFGT1SFVHfSejx1K+0dpcyJrciMRmIiGfkn6HqH8dI
         LQQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523701; x=1799128501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BPmXjqOnWFYY1S0Q7j8HwpXuaUbte62lUzWdgyKDvc4=;
        b=2a/TnIUa8KsTyMHrIQy/a0lZqbh4cCKfEhjMasTIxFHxPdI940ixh8MKkgIxLg6SWz
         SbekWZyZPNNj83+uHZRMJ9qQLaxEK973WP/kGwfO2+XXye6DpIc8q8qb4zVOUvJsJL1f
         QtVB91/YN3GIkKLRlLw4juehxwAW1IwK6UBiW9fs8Qdrnr+w0qqu8f7nOI4N9v2UQ4/+
         aadw6qvuuHpqIQg13b7kbV3OIIwPxIh/sgQ/gkzXYm6ZORPVTfdtOv5vEpBsSDjkWVlp
         FG5DRgA7PnoRyrytn7AWajMHLTA+rXloh+vtFi3j73/0EmFyewKEeTCtScCi7FI5HJcO
         0OKQ==
X-Forwarded-Encrypted: i=1; AL+hErF8s7YlV/iAEBcafoZy0izO9T0CFNX9HJYEjt4l4BMH9vdQ0+p/E0Rm9tDyTlzyIU7AmPMzptvlblx0eW2PNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFz2oz6Pm0QsNvZ+/oL5t5lWmj2xZtCdcTO5qwkx0Lq4zULerBy
	fmkAEXhsBWwTDydfhLEa2xGIbgf6DyOJEWPaRcXridbfLEMBPxxflbzV
X-Gm-Gg: AZFdTZdz7o3nkIf+9dvrpBA9x5klNLMTjJ7919AqyFbOrob65JC9XJqu0nn1sqkZ1yf
	i7byj75BoeY0bDEsMQSug+CJJCAcKtkrpl97eZ+JN9Rtyt9G42KhnU/270dpRxCmo00Pfd8Z4EE
	auKTtKFTTusEYy2WhhZ6aUzoLIZ5UMhKecQaqzkXfx0V1kNux7g1DFdMclo0WVLAnKndTwGaIx5
	g5tuczZJ2eaghVy9D7He4dqodeaCoDwMg2IzP7OuhvmLgHYVSLtMS1RaAoRV38y9RS3XTdVtPmN
	18LHr+0MiVuCrn9/i/17pNXqCQDdits/mU4f3iKPAI78CUNrmhbGGdIabd535K90HbYTGXP432+
	kAx2T9F4n5tlqvEoYZf4P0jsZPDBfrn8dgo4+gdjjvKWjv50KIbCcKjpFP3KTYG1lillLcFlwzR
	JEAF9mkZVdXAxQ7s4Q7V6KNqQWN5hhe/J048M0sQV/WousoClSje9PEeKl68+mSQqEmFZ+fRelc
	IhIlSrFGDAs9l/0QhsDJ1vh/jkSvsOufRgWmvW1YtYEZH0IOYCE7wfSAdrhNeNGouzK+fRBYWlL
	AbfHS6I3i5p0Mv3IhD5XrvPv/WtKJKGj+2qbPBsXnIrK5oviKn73geNH
X-Received: by 2002:a05:6000:260b:b0:4f1:44a9:19b with SMTP id ffacd0b85a97d-4f144a90af0mr26806356f8f.9.1798523700942;
        Mon, 28 Dec 2026 21:55:00 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm42191172f8f.51.2026.12.28.21.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:54:59 -0800 (PST)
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
Subject: Re: [PATCH rtw-next v6 7/9] wifi: rtl8xxxu: keep the 8188e beacon in the queue
Date: Tue, 29 Dec 2026 06:54:50 +0100
Message-ID: <20261229055453.3496407-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <6bf10c2afede4c30b6647a1f569cabc2@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com> <20261215125548.2635981-8-mehmet.fide@gmail.com> <6bf10c2afede4c30b6647a1f569cabc2@realtek.com>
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

> rtl8xxxu_write8_set(priv, REG_MBID_NUM, KEEP_BCNQ_PORT0 | KEEP_BCNQ_PORT1);

Will do in v7.

Mehmet
