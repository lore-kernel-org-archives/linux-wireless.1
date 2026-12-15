Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374407;
	b=JG3Bh5/usSkJJOzragpAmQFHYLSPlMlJ1T2nRlvkyB/ItA5Dwo4lSS8l9LpwFfoF1y6Z
	 M6cIpr2wY3DftNbgRbBO2QWXd7QsdQNSEOiqLbx3wL6f1zg1RdZT1ykkSSM9JyYQrxdRn
	 68VPmhBg/NFlPaOyuhpZNxSPSeY1fx4uFkpLgduSzN7Xj2mMbDbRZgHTcRWsZt7V6oEyU
	 iBUGjmDZ2urN73vgJV9X5W3Fpu348FYgqpEQbvcnflswzlQZ5ycSa+BfFPTIrlbMsPdQM
	 FmC/Odz7iwmdr+jmaC+Wq887IVxYnI1gsqMNWwIxSc7RYvJpogRoSBc2qI/1KNIxTLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Gjb9zxoLSrAiE3YchhKxgo2sT90AwkYkxO5seW2XXuU=;
	b=J/xRoGSwMECxzr5oD0jpGuY5PU0U6psLLx20DZZA8tJfGogQS78uTek2d/DeLbcE/w6C
	 TQNf7Xi6Zp437n1fzkWVHAF6D8MMq3id3HH646UJOyjoYXjJm+Ue8iSa5d361y0vyyOk1
	 9hpNZuzYaRfs0IHYCDsaQtXOD6T2tdMlyPMWHeUQAvZ0aKNHj3+egwss+gRnkJucRIeht
	 5/xvOaT/GGleKJdFI12+I96E2wmTrSVvhObrvF+i2d31rOb8o610yX8Skhub62W8U0f6D
	 4bESOGpajmDTnRU0IDNWzbFq7qgfDeujfHJ57JjlsAOzeXvVifryw5XyntfLyOnOj0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ieCyo866;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A808606A324
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A808606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ieCyo866
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso11644225e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374406; x=1797979206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gjb9zxoLSrAiE3YchhKxgo2sT90AwkYkxO5seW2XXuU=;
        b=ieCyo866/ZL4kpHxF9sZimzKq6YvRKcxCR6pmyI8X6eWgEGZNwxx8sBg9fe8ZhKW7p
         nX9zUaqv+FREfb9mtcxevTPXpiH63UqyShsZnTJTRBSv8YLthGRNbiOdWWyn1OLoJRUd
         uuoik7kmXEvT98F5DxQpP92laEJ5icyg0gjIoBD1sERFVyhjo+UvzFMM/wfEpWEdgroC
         61TMba0oIsu2j4y0ZQs/Cnq93yvDfCmKZ9gCbU7pRqI6k08aIE//zzErRItJ5nH6lJpl
         Ziki6ag8+l0mN3SFOq6eTNj83OMucwCkPVacdAhnmeMo3igDbla8Do6k21xP/00rzFmH
         dUdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374406; x=1797979206;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gjb9zxoLSrAiE3YchhKxgo2sT90AwkYkxO5seW2XXuU=;
        b=DXxxkRTPsM/cVG5dYvn+3QErMEAY96i5bQ5nbG/P71EuZCeLGqO9ErPp7xazAm79EK
         8xprMO5RSHO1WafzHob7B40iY/xpGDeVVJSfeeFy51vLmxeXB8ZAsTAdFhkiYB9AhfJd
         WOC9j4SVrvEbT+P83kFcDghp7wmfdZTTqQAHRPK51clMQAtEVIyKjyNIrIReEhQYyBmT
         1XGEMa2ZwdhndUs5vXBAznkfTP4o+wOTDXpvCL90mmL18JvVJrjyQMezTLlX1P5a3Vo+
         ZWISN5ddKGgEv9CabetTEEwtmKb6bdUP2iVfYqryHpUr1s1Ag81whRr2AFNEL3gDw3Zt
         MmUQ==
X-Gm-Message-State: AB4q+uHMJQ7TtRI7ep7oo46qaOs5HpfEUzW1MX9qj6z1oVaYugF88bPE
	FF04vqbrYqGGaRpNZ3oR7IM3Gt1D/FRLegN+HS8h1mqHl0wR3Z++1Az3
X-Gm-Gg: AZFdTZcDvWv12XFVVMydPPfn5XgNu9fB1kiAdPsFRi4FtDU1tnS8seKB+bMBzj5yELx
	YkfJMZFsJGZl3V0W1ge5q4+49eGaXgg/DuOREIOKjQjQOGGMqrrpKyGXNeX8ypzmj2l7N2aFxqk
	axp3jLYaUipjv7BTupx3AHmgFkmmywz/Ex6pvN6sHItinCxdXFDecn9l6TthEabg5yhm3KmZJuk
	4r2tPfqu7K5plLXiiGpXUPKbro32wRRUMKPJ1ecJCDhNaz/OvC9X3P2WvHD6/6Wc9NR9Kn9d76A
	BAr3Q+lYKL1jDUCEz4r2vGQwmR58zKRm8urWAnt/S6VUWDZk715tB3LhTm6LqZdjdjhyMeVdSIe
	MdxmCkcmmi1bdUAzy0wi9l0AfaXiogsbD7235HMzsgc8F94b29LVBYISl1haGY/yDvUR42saIp2
	6f1FytWsN0mHziu6BhtKBL5YP1TtdjZ2xLgidgsYrqaTZNEY9Xo5u2GDkWGcURy4FyvH2s6EK6x
	S9c5odMStPndGmL52nL1+N/ELtAhDI36eMM94l+BhQwOPnPTArsab3i/PHMoztIZrtmKaZKyMrc
	Yw8aYRxqfqtM/l50cxQX2Gkc96wJCIjMv3QYnuZM6xieAnHY
X-Received: by 2002:a05:600c:414c:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bd92d3722amr9914705e9.26.1797374405934;
        Tue, 15 Dec 2026 14:40:05 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc2144sm73044455e9.8.2026.12.15.14.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:05 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 12/25] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Tue, 15 Dec 2026 23:40:04 +0100
Message-ID: <20261215224004.182228-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266729@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-13-wafgo01@gmail.com> <sashiko-outbox-266729@kernel.org>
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

Thanks, fixed in v2:

- IOCTL is read back after the FGC write, before the reset is released.

Wadim
