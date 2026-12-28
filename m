Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479666;
	b=ozSKs/R3mrVISrp9/Xoej0R2j+SxROjr+h5sGjPEVBsLu6TPOs6et8hLRGSD5uEdW5zd
	 liYm+GkpIdCIrUmuBKvfm3a+05X8K9v3PmOHX7kMarLdnNm12kP+PU3AzJ1lfw773Fqnd
	 I/2a1h4R5Jw58hA6s4JOPaxtPVnZxz4Vo5eervk9DkcIrZMEw+eDfoZFNUovF2oMwvJ4W
	 KFcqFhLpP2tNlXLtNDf+vJKfYs9hnhsXdM30h6zKljqgkfnK69L0gvIDjVjgdvWhdte2A
	 At4l9AxBma/KsoyWJoALR1VOkele/DPLBYgFtwYGjCrNRM3Y5aTPAx/rl2RvtQeD5PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NXxeHcdhqH1K4jo6wmhtfP4mvJ+8PTRchE8UM9X2kDs=;
	b=pQcIaTCEgO1vi2iC1TvWxuBGK+KmHpJP5YLrBhlQmokWtm6gsz17v9JOQs2mmbPUBKzr
	 hPCRWHzchcrYn07PW2vgB2DKN+PXOllf3jhsNa1v1LROsu+xsDuS9JQm6DwZE4Ng2GChE
	 84V04QsginrsRms16rv05nrKnehplRa7G1CAd2eKrhj8eJqL9N5YpDQSTYLwKOkgyW1Vb
	 sE3wiBCUomnk18q1pDkcfd/Bo+HDio/+HUoxDzfYjDRIu0YLV34jWh8pG1OqMNCfUJyhY
	 Q2KazlOt/Rg2rXG/AreKRJG4piWs3Xz6PeP+DW406WzGMlRXM9N+PRjjJxhOyuxTegg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXA5Vixe;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB347606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB347606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXA5Vixe
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so6652837eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 09:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479665; x=1799084465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXxeHcdhqH1K4jo6wmhtfP4mvJ+8PTRchE8UM9X2kDs=;
        b=oXA5VixeQbUpe1vC79yZU0yRlJIDa1B+F7uPbOT7+8pRNE27q2hoLYS35UqXAAEi+8
         nLnU7hEUyZ5pnLboYAXL626hhOhhDqLZs37IAoRrOBXitQEdOe4RFOsALd9nEHzHK0sJ
         4bSl5oxj04ZgaOcLs+RYRV0Oj/Ral57Xx8bDeD3vHA9RoclvUK7Z2f3LDVEaf1dxbAFD
         YjV6kkR/rTMYoiexv/1SY4fTy4LA7vHF11nlXQ5RgyWqNY/wRXqa135vEJWaCgwcoP1L
         C39Vq6rxcIdP7IRcYTBEtHYnhrPlbZbGJK2uEnEgxa3hJgVY3Dknc8+2YeKaBbLKEkpk
         3//g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479665; x=1799084465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXxeHcdhqH1K4jo6wmhtfP4mvJ+8PTRchE8UM9X2kDs=;
        b=pWsRwVgLq0QE0nS0J5ay6ZIa7g0asLL7hgJqCqBhqtsBaIVuhWhrerRt0+6oMecS4x
         vYrIsNs+V/1CTwdnTvB6ZJlzgiggvPDRloL8FtYoe754sC7JIyjt4TltfkoE5aoP6xFc
         ReSeFX4rmxpgNKk412H46xR8I1p1wfT9GDjR4XEvR1sRyqI88dz3i4ubIWGxcYV9AQ+K
         E8OzEC4Dg1a2JQzfYWkX2VPlhHIuKP/FTyXxIM2qtC2NIkyYs6NmaA+2hk02+jldSkx9
         DhXsuyg6J6jaNBLxQiq0eo4S3nv/5kFmY7bQhZB62Tm/7E44prvkfxH5CHtKeDIhdbya
         CRvw==
X-Gm-Message-State: AB4q+uHAON40u3t8LOHXV27fZ24XuzKuLjVX7BAw+w56eHSByVuR1sse
	DHbIKDvJolhisZovuF+pGGIhYDz0p2JWjQjkpvAb77gnpsCPF1FABzHUjwbRwOnYGw==
X-Gm-Gg: AZFdTZcq4EIw76atrz57Y71b8mzzW/SYvotPwvH1c4D3Z5bX+2YdU74aVmbUgpQxoJe
	0oqJcRaF6z0rEt6vjfB6ECYnUfqNJcY4tlYC1T2cVoqhjLdtPadtA1VKvtkIve/veFRmTCtQNuw
	Ut8gVdUd6Ozlcdmk5CSM9GlsPAwmV1lnGxDPPppXhrQaOcRuQ++9sC6nhzNWHuqBEZzDE2OC8JW
	/XI5v4QlGswB0yyTrjjXuKsm9fOoRkSa8vYmlJqBSsIodrGBgQBrYFd3srnb0HP3iMJDUHmVv5G
	D7fSKXAGzrJ2L50oRz7yKOaR8m5MDVE7EeqGpMbUy6E8Vbt9vZt/kP/8uPXuj1rsygBPW9kFI1d
	Hmzxlg7ayn3x0V2lq6xpG1MwBLe/cybkQhVmto7DtLOU1XB1P6lHYcecvxBXTZl/NmI0+1poz/L
	nR9zn7Lvgn4fSqc0TKBWxt0kyD8ijo8dYalmnj4V8kntvopNN8aQRykrHcBsP+q6xVXjVmcQy3u
	mzzUe46FBa24+3Q3hccsNh2r3KaBAHGIAdNENJNa39HJnYmqFRiMLEvbZ4pxbK/2tSSxv+cBP/w
	r2cH4IrH8jEE9XeRZ3TrA26zvsnmaTyqkCAVT+oM67ClurqutVqPJDK6uCd5XjA2sJA37johfA=
	=
X-Received: by 2002:a05:7300:2302:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38b145b529amr28051274eec.0.1798479664664;
        Mon, 28 Dec 2026 09:41:04 -0800 (PST)
Received: from main-desktop ([101.12.93.193])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm46064867eec.27.2026.12.28.09.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:41:04 -0800 (PST)
From: Jhong-Ken Chen <kenny.kuo.fs@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jhong-Ken Chen <kenny.kuo.fs@gmail.com>
Subject: Re: [PATCH wireless] wifi: mac80211: don't build A-MSDUs on slow-path frames
Date: Tue, 29 Dec 2026 01:40:03 +0800
Message-ID: <20261228174003.382559-1-kenny.kuo.fs@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <24f5c3762d49ba71b43e6ee45498f72b7228dabf.camel@sipsolutions.net>
References: <20261225082144.553604-1-kenny.kuo.fs@gmail.com> <24f5c3762d49ba71b43e6ee45498f72b7228dabf.camel@sipsolutions.net>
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

On Mon, 2026-12-28 at 17:31 +0100, Johannes Berg wrote:
> My whole TXQ rework fixes this bug and I'm not going to take such a
> long-standing issue through the wireless/stable channels myself. If you
> want it in stable eventually, you'll have to organise that yourself.

Thanks, understood. As far as I can tell from v3, building the A-MSDUs at
dequeue does fix it.

Once that is in mainline, I plan to send this small fix to stable, as the
equivalent of your change for the older kernels.

Jhong-Ken
