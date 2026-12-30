Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625993;
	b=AbsuYxo66zJM0ctOMtO7e+bIVm/oQsSZBGuFZ7CWTYML5rJLry1yz2zeVbuLWQFSz7fJ
	 ROnKhK3e7oYW+uSudsb5evZSiQiEqpNFqna4b3qu+nRBfCPkhKpU7tQNJsMTlFekrhzoc
	 p6yW/2Hgf7dditGw04l2Bw7ao53F50rcG42OWb03AubJCRPtuZE9NpHKS5jlOv3naEqgC
	 dpOlkY5BPVo7/OeX9YVqiTP4r9g7ZB18Fz9TkAcNMi4gL2zrsTz+pk6fH+nE/JJSo4MSC
	 zcViyf1hg1g/T1YVQUtGG1TyVlP/UwZEju0eX57jkuRSUut2nGVH+pasanqapycUAzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LmastRD93PXfCW73ZVUA6X4BPinP+ykwG+p0m/iNdgk=;
	b=jgVBQvsbyIgjhE8uEFU6NJ7m3WggarCfL6fM/HbKcLBa2fqm9Q0O1Bl+Ua8Jn7O1OFqi
	 njlrZG+ZfforeQXI7PzyyDRIWReLF/NKA1+bo6trEwnk7hi9fbdwxZJPf2evRv2s+7I2Q
	 scUItlIoTiBg+wPHJdFWzD9BprBslFTF3PmJGe55yEeI9ZE/lllKmGUXIxZIGuTsFComP
	 AN1OlFunaOXZiJC6xTvUPfjFVxq1uwJsuOPP/4RTR2zSZdRH2OynLkAbl8qpiN8/owQqk
	 fwwweFCXfzVJnevEsNxK+0PFoImDKPT2zoKIgZ3ZzP23tgU5qxF8isbzxukHFIqTkqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xJdkO/zD";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D882D606A691
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D882D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJdkO/zD
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so3418678a91.0
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 02:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625992; x=1799230792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LmastRD93PXfCW73ZVUA6X4BPinP+ykwG+p0m/iNdgk=;
        b=xJdkO/zDYij7BP9sRNI2JRuu9KlhBQL1fps6IIPbH5uVkKCD/2+l1wpU+EMtuQgjSH
         J2t2FzLz7t9RWskIfNNHVY9NAWO5nxZVlqghSNijWGMDbLpHZ9CuVeLqe+r9zbJ4lQGS
         +lbaRZe8dkGtoCyT3GBg7Kx/A3p6z5CrtQTjucAcltKSpKjjMv6HRAEgiyg31sXc3Q/k
         Z00FgKFeviaY6ycT73OluTVf17ynZ6lkb5Tx78sCRJZiBNLRVe4RhvCiX9w0ZKlcboU3
         V5Sc4kaL2gQY/9T7IzfphtuYSPybr0JzUVKjOKlxl4fDAU1vGNPB61e8aCxhTGTcrU8g
         qLhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625992; x=1799230792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LmastRD93PXfCW73ZVUA6X4BPinP+ykwG+p0m/iNdgk=;
        b=oiAuhz6hJXQYExITH1zuOy51MmLOG2Hx4d4yL+CWVZ24LPRTkxqHInmtvdfaZq4VDW
         FJ+Yt6i3ueid3ZVi0XNzyHHJPCA/A0jZBqXCP1AaDiN24V6udaOPR3rv8zvWSXhjUXiQ
         ARKlMrJZ+PZYRayE5jfc7o/tBe1OllHVSsPwhw7+fnH9xVza/FkCiYK9FoNMczYACTkh
         DypASfbGQ7KzvvQF5X0/+YvMYPVwYyNTCH2vKNSrnt5iE7XQOS1/mOZIlQ/ErpVWD5wT
         QJqMLGYnHdoelyu5uson3cMNYsK9aAwzxQtH6c9V2V16n6ITzyZR7E0I6BK+NKReMU2d
         NQng==
X-Forwarded-Encrypted: i=1; AL+hErGYgKTenOWxJLEooFwDUUzuc0f2LtWpAPMXQdd6niTHf5nY+Mfk+Q6KG8gK9aHBDEg2/vi1nk+L7mYB5XRMMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdLbYDLfnrBCxqOqZcSk1mKykxKR68K7xKs4SZlYwJaApxbVsR
	ETR7u+WjBSzey+D28yVpY/JeXRvVakRA+200jALPEkL6XEhp76+BerrO
X-Gm-Gg: AZFdTZdD+TN5J2zuL46ufg5TcGI6ncgCUsZS2LTW7deKFlO3jsegbr6Eb4q3BblIrQy
	0oFs3nVMtqGIaEI72urloWUxmIBBP5ml8dC6CnIcxHFCYPnpYndJuBWBSzOBDynzuSG8cnPsKzS
	t8Eq3H2Z4OgRe+7lF3OPd8yerJiKfBcetgso/99l7oSM1L33cDXMZURC0mRWL47LZi6Tx4e4rdO
	vUG5hCVV7amRnQ2kcAGjNrwnzQyZ8CZO8FOQOWFMi70G62DYeqz0m2N9xWNbmL8JqnqiVcyb08C
	5jkrkEhOPsfuE9rGKqi07WuyhiFBoGah0JOFzk7jwjte9N/XmujZqN5vsnTnP0+OYnacz2jgWLp
	hWLpdHuxm8cb0vQ0Qy9JpxNcQfpsxhCl+e2XvvaHNobu6BBjF6JlnhCFIUZQMFYIyF1ZRgW59K/
	WNVW+2iSBRVUBSXU3DxvvdNQy3YV1pm0cFOcJkJ1ebE4VGrYtvhnsZvRPsIREH/4XDF+SzV7OBT
	ZP16/z4KSxP62K3B5r0610C47BN2QtAsdQh/C+8I4QB/af+cMbTAPnsvsyv67bcO6KVpwAsqmcB
	Jv91jGPNapQMrDhMGq0yzD7nTZGEF/dMRLiIywyr+b8CZAGA0uyByGkN5pHvm2CDV8fu/nxq8FG
	VyXea8zZSDogAHjXzGgIdb8ycUFLwKhbp/9ijXFQuPialA8V/aM3sG1s4IEgadKvjZBI=
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr20035195a91.8.1798625992269;
        Wed, 30 Dec 2026 02:19:52 -0800 (PST)
Received: from CHARIZARD.lan ([103.77.239.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm54142080a91.13.2026.12.30.02.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:19:52 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: Re: [PATCH v2] wifi: ath11k: allocate RXDMA monitor buffers lazily
Date: Wed, 30 Dec 2026 10:19:39 +0000
Message-ID: <20261230101939.1150-1-sahilbakshi2001@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213161045.5595-1-sahilbakshi2001@gmail.com>
References: <20261213141136.5316-1-sahilbakshi2001@gmail.com> <20261213161045.5595-1-sahilbakshi2001@gmail.com>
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

Hi Jeff, Baochen, Rameshkumar,

Gentle ping on v2 of this patch (adding Baochen and Rameshkumar to Cc).

It defers populating rxdma_mon_buf_ring (4096 RX skbs per radio when
rxdma1_enable is set) until monitor mode is actually started in
ath11k_dp_tx_htt_monitor_mode_ring_config(). Buffers are reused across
stop/start cycles and freed at pdev teardown to avoid NAPI/DMA races.

Tested on IPQ9574 + QCN9074 (with full_monitor_mode): saves ~36.8 MB
idle MemAvailable when monitor mode is unused, and passed monitor
start -> stop -> restart capture cycles on both radios with 0 RXDMA
overflows and clean dmesg.

Happy to respin if you'd like any changes.

Thanks,
Sahil
