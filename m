Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739692;
	b=ZeD3HKj6iV5g6ruyrwzSE8+TaxpjTIxSu5DgmhcRX9TCHCUrTK2RfTQsl/XE7ErDYc1T
	 hUwRcguctXoxBpU9of52EiffRjo/OCzJusyIS3/N7W+Zpr0t9Nsb5vFdUjwhPFLJ96IBL
	 bQkH6Ii4r+JHYtsbD7rAzHrjBxs/ZnkMt8vzhITikLIdx+up9lUWLCxhkFomy5vMFWAx5
	 aQEkTVLqE7LSY1XZWdKyChQs8Eu9g03tnXi8Jlk6ybNyjqI6lC/BOaSPbRbtAepp/0xQh
	 8i/3LjwKMnw1ykZ2dV1y+6vCmUEpJICftex2xROuebSCM0xArrX/81UwvQIwT9W71MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=reAP/YWRn3+0xrD/pbtKWS4wi3IGQEmwmwO8dtRR34A=;
	b=PrX5FU4TOyQQCCJhxxM1Y3edQ1JFpDmCcuO1FK9xe5MGPkKB6F8ZuE1dtOzC8VBez447
	 hWZHsQQsAF3K22sGhf41GsDbMgaYgr+LGwOJ7j2YgGMpmE8C4FhL0yeBk4XbMBTA048HM
	 bRzdtKBe9C1CWL05nacxFNooR35Lexxbi/+Q6EyrAAW7kKGD4/aC5f7oENjqRwg1+Xt4x
	 FXfBiwzJqoaShWoQyCBpJKMJm7GsBOpGAR+fWWMk0Y8QkM7MkzvMNlizyonwk6gKh4T2c
	 XpAc6Z1StMiaUKv7qejUgtUSgblg7hAHPmNXFPWuwOPYZkI0ILxVd/4BHw0GW5nc33w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zukJIWyk;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729D8606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 17:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729D8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zukJIWyk
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3842806f8f.3
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739691; x=1799344491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reAP/YWRn3+0xrD/pbtKWS4wi3IGQEmwmwO8dtRR34A=;
        b=zukJIWyktLYIBim4iTvGBdc0VlJZl2KwEjl4ICR8VzzZay4xyFrpDv4S7O8/aPCWyy
         mMnUmmy3mNtoUKabMF8UNHNAxDYYldsXobEsBvwwZ9yvxHe9QGoM7K1/nVVED3VuBfxu
         furLEucchoBB7HfpC4e9je5mBMxLFaE49HH2Rhxwc1ROqMvpr34UydCHFHLMx0aBsYNB
         9AMyOWOPSAEkuBI5P6ot6w8oiRHlSk21bDQPgyJVmLZd+Jy8LYfxdaMBZhyTuXE7U2B/
         2+x7vmUVdLVqgzcgNTXc/nAwSYEEVzKapInlPtfLOQ0+xbtwE9FnNq4GC/9iUhYEhLWD
         +oWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739691; x=1799344491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=reAP/YWRn3+0xrD/pbtKWS4wi3IGQEmwmwO8dtRR34A=;
        b=KVq4nMOwp/DpxDA4N3hHL5inQIOTNkCGSKz7Oguq4KW/eLT3yOgBslz4CRu39Bjqnv
         4qqplR5Pe5C8D9IlBuzmIyVVJcAhvCtFZewcvYGBPu2CatC23iH/17rCjj/dP72luB5P
         4Mr5h0U/Zo7Aj6xHwcXfAI6vdG5U7wzdJGu/k3YPXXrfeNunyLz9PsUrMNn7XAIHLNcW
         E/3ITlIb7gLPNa0ctQAn9O6/fJGOh0Nn+ZPR/NmDSW9A3rQp/SRhm7V9iPCfz4dCEoOC
         dlH9ZKgF+CJ8Pf5P5/eqDJlggxYYRc9RUW6lQV2w9xt1YgorMm+f4lHdxJxo3qiwFCCa
         fNxg==
X-Forwarded-Encrypted: i=1; AL+hErFxnMOu2GRdS3MRKwiw4nKjZTTW9IDJXcuNdLBIL7LUqnwvMtnOxsvCiOWS3Hns84vBJHcoYK64faAAiieTGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUQH64f0UeCYNeFtWcHWImiNi+XQUMfNm3pRXX1fdPcyUYp4li
	B+aAxWzwrZDLziQpK8IdV8YakSQiXjQBfvnlMhvwz5jgkcVU1wJjY6k+HQwujhka
X-Gm-Gg: AZFdTZcQWPTAdJb2t8xhLgp1i68aNNOSAkyu1/lBMNW2pfyW6X4N7Ez2+/+VcTmh7yF
	1z2T4xIVFpgl7d8yOr4MRpDYTuewqPdoXw2WZdHFUIp4tW5HRKkfR2+VlraQrrAqeo2WzZD5tPJ
	GwAdwtd9hhR1i6+izuezBgQXz3OAeaWYUaCSP/vbXxK7UABQuXlhrc2uMbaFo9sAMyhLE0qsMMU
	qbLkm/NlP9eUZiHjztXO8R9X3RP5EKOL819GzjQQJn5O+KC8FBrzFy4pkKl8Drfp3T9E3pP0pfx
	fBkaI8wqk4OfwyboMraNyLYZIvi9ZDWWSxo7ltTCYuOSWWP1CE6HpQt7vP5h3NqaocvIj6Q1AWx
	B7Ubx/prC0GtbWDkmj2xjBsD8ApvvDJRCcL/TRXOY2NeeOtr8XB2yZF1oCP6+e5ArjGLk6i0BIY
	oheJXZ0vjAaBKwdV19wefzq9/98LzbBgfuyqZlf+A39e0jTFPBMjRMMq0VM2/9KBrt+nu4RVRLs
	tS11nQjgbukRlVt52JfLFlSd19UBr3/mhx1G8DkMPCGk7aY8hP7gtSHlf3yDHAgGyeNUnQwoqgm
	p5h/Gbp7JVfQb52d/mCS1wrmpdO85Xemb6mjJ7jU9nWkqWCKAdVv5zUWkQ==
X-Received: by 2002:a05:6000:1883:b0:4ef:f89e:1d2a with SMTP id ffacd0b85a97d-4effb7b5f1fmr45795881f8f.7.1798739690676;
        Thu, 31 Dec 2026 09:54:50 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70246714f8f.6.2026.12.31.09.54.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:54:49 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v3 1/2] wifi: rtw88: raise the TBTT hold time while beaconing
Date: Thu, 31 Dec 2026 18:54:49 +0100
Message-ID: <20261231175449.4090032-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231142308.94115-1-luka.gejak@linux.dev>
References: <20261230144342.3746453-1-mehmet.fide@gmail.com> <20261230144342.3746453-2-mehmet.fide@gmail.com> <20261231142308.94115-1-luka.gejak@linux.dev>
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

Hi Luka,

> Maybe skip this second call if we already set the hold above?

Yes, both flags come in one call from ieee80211_start_ap(). v4 will
set the hold once.

Thanks,
Mehmet
