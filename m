Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523700;
	b=fDNnqfCH2DKVaNAU154y5odzIaicGgJNr3i71ZE1odwfEDnipxsChbXjK2tqpx+f0jml
	 oNYzHZewRLcsnUYYxzO7JgH31MrwrBiUKKcBFMm79b1vmvrKRN2eiHjdiLmb/jHYjuK69
	 z01udkRiRTsJqGO6KGX6uQF2qC8evdJRrL4cZLjPwDxwh2VfZwhBQR6VRjSHzrZ+8LAtH
	 20GB+1yJ8ZsjXQZDKVqGEYLd5JB2p4T9K6wgWfNJQBhoL8KVGerK41ch/c3uOmWTQLPg9
	 HgSPsYvHEbW7pU8wggCvLr/Nsj7p21LMruamoANXVBbxNgE4EBJ5QEXZlPw9t5dUzVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zD62zZCgzjL1GfI5IZaMAheYmuOzOZV3DHVkFTwUxjM=;
	b=Bpn543l0f9r8KILZJPWpxqm2JlHeqsELFn8g2cDbKATKa7Qp6cefOnSYm9V26DHn/KnK
	 z9lkRHakzaj8dMy7N1UvL34smdPN+H9YusLDVaP1nBjmHGqjgpvnr7PXDpG7zEpiXk17Z
	 al0g1x5CtZkqbCYswuvICKZXzVD3cIrMfuqisLLARXhPxMrl48Xb+JaXUpPZhG3zOT/d/
	 oaupuygJQ7lIdPORWlQG9fQNVpLGHP1eJqqfU6hCG8fdTq6QieHWNDkD9cJ0bnOAvK92f
	 WgIzAiT7HDbVdc+g4/tOOjpTNUUOre9MJPWWTGFUV9jyQLukJOTCOSnvYU0HBrd6Z+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqAV6scb;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6DA606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqAV6scb
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so3309006f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523698; x=1799128498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zD62zZCgzjL1GfI5IZaMAheYmuOzOZV3DHVkFTwUxjM=;
        b=dqAV6scbrDyfLtvothMGd9UX3qAIczhB4AHCX1ge3MdUrt4AbgiLrMDahvGyBWk8Cy
         5DE3nAE6Y6ChWoE6WO6kVTwkezfDdMEsfihY/NAU3RZZn/zcGj/DLMeEGI8MMDLrcS9q
         EVNg8lEKlK8Opfcj5uRsCZEP2Pe9dUXBh7XV92vWciPldKkVt6EVagyRY8E/PNAZiXd7
         WlCYXPvg/gzvUvlki7FIooJ77oAjWawPNuGSg6KVRzBrXWrxPdsFGhUpSaEI6ikWbRYT
         dv7lYiNekNhLSfj4b2etTTuI6uzQtAy1aMyjKDTEQIgOgtzqBCW1k6k6PhVb6LpqDOr9
         vBvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523698; x=1799128498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zD62zZCgzjL1GfI5IZaMAheYmuOzOZV3DHVkFTwUxjM=;
        b=DYIs1x24Eci0IMrwr1nFd20ief/h1+BNJpIRS7WBUdg55vtyyBh8cmR/YE5yEyaIx0
         tG9DNmbE8l/WoAmqauinJDuckj6DXF30dEWHx1yF1TN7KOviRy7eg1wRWFPcBWeUnxSM
         HfN8n8fcgVLzhggJNK1asxakiKZ2AE7HKrCjJFnQiGnC+OHEOIAhCdvtypFYqIaZso8E
         XLvfImiXXG9lqnA/6k8b2YZBItFM68QS9MiXgoEG/4LnCPZDCUT/5tZgG25wN6RxF+pz
         PmvTgYwpnGIol/3X5mlHI9a6KSfjkjp8yS92Ngl8taXdtsBv4mBzKjwLdI8/rMsdUmRS
         a9LA==
X-Forwarded-Encrypted: i=1; AL+hErGSugv4kAH4HsCufnxvI3BTg/RmcEd8gUq+Tb4wCT96BVSZsyPF6f/0+VJENQHt+0EuNQ1QyylQIE1TK2woWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFa4IeGdi9LXtdHaD/3iDsygzFKPWKAHt0AGs5iENsoLsCHPcJ1
	LqhaeB0R9NU5zq07TV+ve2PQ0O2p4nqWSw2IEE2vbRswJZs+yd5Q29gI
X-Gm-Gg: AZFdTZfefEicUPkibEtWcyoeIFoPQGbLv1GtyMEeuVM2De+AeKaYfAXP7TaNoTC2O1V
	Oz8dbK/IinWVvEYi05JeuOKMvVnXYF+wHnRpA5I5/dZADcnfY+MD8ewwovvOG2qRoDUbkEaSt0n
	enm4u5+Fzw1cyNA8GKTG/7UGqxmR/JJuK82NpDKG1OiTag+Q/VlsSLC2bwv/c6T3JgH3W/XiLbr
	3NWDzuyDzy/M1JlUcRYFG2fULRS3+NH4B6cX7VyUFCSwZS9xm1k+jnesa9b2IbV2fFqrWsMwkMH
	sklmeYqD/jkcmOnCkyG8sfUD+JSMP5ETOYPUITnnNao1sPcMaczCsrGyTkUK3x3E1RviILB2s5P
	7XoaMa93RYJS3elmomDY+gRmRlK1S+KY8DIhRVbh7Fq8DGk/lSwwvog7JmkZskvA1PQwE+BJ0sn
	e7HO1AHfffx9VbwX95s9hSR/zumLvmseDDYepuER7KZUnkR+HtjggaOMiGBkP7UDrC2X9rpQw2z
	9ITm4bW31Z+W3A22fSXlFxOBd1uY2BnAqIeSI453K/AB4aPFovPDzuO8VkH+EppSWDXh8FEtj0o
	HVw9PDsAihJVuGu9zqq8XVSOcQ6elBw66KyELuBxu6vaQ9ZagmyxRPec
X-Received: by 2002:a05:6000:2c02:b0:4f1:5e21:f6a3 with SMTP id ffacd0b85a97d-4f15e21f6c2mr13350997f8f.56.1798523698335;
        Mon, 28 Dec 2026 21:54:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm42191172f8f.51.2026.12.28.21.54.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:54:57 -0800 (PST)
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
Subject: Re: [PATCH rtw-next v6 5/9] wifi: rtl8xxxu: set macid in TX descriptor for 8188e
Date: Tue, 29 Dec 2026 06:54:49 +0100
Message-ID: <20261229055453.3496407-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <a03e3cfed3f44308a5cc3daa059656e1@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com> <20261215125548.2635981-6-mehmet.fide@gmail.com> <a03e3cfed3f44308a5cc3daa059656e1@realtek.com>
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

> The (unused) TXDESC40_MACID_MASK is confusing me. Should it be 0x000f?

The vendor drivers have bits 0-6 there for the 40 byte descriptor and
bits 0-5 for the 8188e, which has the 32 byte one and should not use
the TXDESC40 name. v7 adds a mask for the 8188e and leaves the unused
one alone.

>     tx_desc->txdw1 |= le32_encode_bits(macid, TXDESC40_MACID_MASK);

Will do in v7, with the new mask.

Mehmet
