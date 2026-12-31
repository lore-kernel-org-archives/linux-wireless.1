Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739714;
	b=i3g8g0IHxoEzDZ9NJYHh5NEL3e72AtKuePDGr394kdMIeY2MwC/+ZPFcio0Q+6LVU5m+
	 VF+9gwzTThir9z0GbDkBWDWmTVS8gdAGS5NM9sgjjWRwulLqUHvJlqKV/5whcYyi+kVWe
	 Bgz+F3tGxDeX/rADPQNJOQx7Y+s/jSmF1Z4xn4OSvbLaEFvMvfQrUXI6tTmRLu37Th0Tx
	 mL15xFuMrvWnRPGSUbxwdbrgfM9JkpFlvEdaplD02avBcAFaYIuOzR0mSHLP7HZo/b2p1
	 5V5NpIEK+4BkOaW5pl4+EhLp8VQCuqc7E8uk/r1LpJkc5Iw9wSxNMvnUoOy9zGaUTBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zNI2l664f930zDpxElv7TwGRMw4mtNAoh6C5O/07SmY=;
	b=uqonHzq338WiEBaDeyJ5b9uvPdx5GfTzLvGzGhr/FtDtec5jAs39UkcVfjgkRigElRmR
	 ksRFYGRlljLFFKetD18+WNWH+h/rrJh+YP/k4fEAqmmi4FhAYlD27c0Jlh3P0/Y97B1//
	 Ko5fL1pS2B0a6KDRYNVfm97RXhFE3xWO1UKNg7KiCfsAsnjtLzhSxdZp/VL70PTao195s
	 ktyiPj3fO1FASNeXG3OP6jZRRuNQyXv/XWaDTKeu1OkeKwLN6aJxSUNP9A8oKI5Pc9RaB
	 x0HJJhZZCd6wt4/i2VvgDKX/5RiEUkTpj53Jl8Y7wLYT3mFzdOYW8YLUhrVBnLwkiDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFwp61JH;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0852E606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 17:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0852E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFwp61JH
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so3958477f8f.2
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739712; x=1799344512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNI2l664f930zDpxElv7TwGRMw4mtNAoh6C5O/07SmY=;
        b=oFwp61JHUZCuEhAyUD5Ac3BnguHI7t6gWVJGmbhegy9GIYHx3zd2KNmdA68XwWYenS
         vGEfQQK2x9GYKkYWDIkW4GC0qZ+oQEVOhKx6yT7wuZ21gM3jtP3V4ZjweE3XTLocIyjr
         K16GpTNkqItNegimpi2llYc/9Vg2eH8RtuzxCWyyq+f3eithFVrz5aiaWbA2q+1qF663
         daZaJDdTQnu9U+4JL2XJGATu7Q/rPmo0GMOqdYkz3zwa+ZcfpEBHWxJ1uzK16vF2zsPZ
         NCksbSlwbwbu15Ww1WiNxJ/Eo+/I/qWIEqK58hQlspNEQVcdPSmNeVMdmHyU40TVQrzT
         dxmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739712; x=1799344512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zNI2l664f930zDpxElv7TwGRMw4mtNAoh6C5O/07SmY=;
        b=uU42wpBR8hiFPNKD6vXRem3syJxEAdNc1Kkl3oXcOUWqEMGu3dJyQ022lI+hbuC2b/
         MGyy1bXAIUrFCBzDkVm6NEiqnEwh9cYKM6hOkmLI/MHYa1pt74xLkurZ2pLmqX17pav4
         3/iqP144ZqQfOeQFdpu/0eXni/dSgY61pppgVr0XAUVhyt+O/IG+05rwI13neEzlO1nK
         0UO/RW259BmsKazNuGrhhAcjNJTn16EpyuF7A57+RvjE6il/6fI8OJshjWliMvihPlmd
         rqj9ZxoLiWUmuQCMyx1f1jV4FdyTGs3/ByNpb3/iqBm7dP/1Q83A2lBcGySIHnxzddHp
         KaEg==
X-Forwarded-Encrypted: i=1; AL+hErFW3xH/ZplCI9NVL9CgQnRhHRchKKVUyLqVrs8fufGb4eU0S2/0sjF23Fj8V0v9RgtQb8U+QHXMG54aSPchqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/OgzFPYdNZhwbXFJLZGblmkgy2TuCg79xDIxZLFoEpOSN4Gag
	mRPiBW7gRAvql/Z/0fFslfYk5ePy1E9yLzMr6hI5byj+kI/RJfpRhvpc
X-Gm-Gg: AZFdTZedW0V0QUXawpyVFGUMIjvmmTSGEUtDxXuxH9L+R4JPYDb/SQxGZaZVgS5Uri6
	7K+URaa3FFmAbP5lIf2eCVI8PXwF19vHn21UMfTerT9toB5B+8781gHfjemtHDHqCTAP2KdNW3E
	C7ld0MvdKCZDYLmM39K846L8RUAicMyRzN6Z1RzOgOzz6etLEl19DdgGzho7Tz34938Lh5YWt8E
	qM4vBSpexxWnkXYJfkx15BoGq2CXLX7Cp14wQ7yE4KcAi+Jav72VMbApbtP3rF8fZ8uPaMQeCH4
	vORPYU9mjXdWWRZsvyDOh4l2n4h+ZGvst0GaMB54zbn0j7YzMZlHJk0whORDYhuQ0rZpXCKxzc5
	wyqbmI0ETFDUXpcVKV9BfO0tvQ6LjdkYtJyiMMO8Cem6CgmP/x/a/NmyGFdUAuQR98OcJ4wk+q+
	Nr4Rf9gA2iD/2CH+8hqK4n9z65z2KK2uhaG3FxyNQlTJDTHroYQZs5epJEzNaYICae2Xx4XJBvg
	CxuLk9LW/QA+U5w0UoXj7XicWHb5YnOhvEYaXx4hoTIRdZLJID5TSEtUIe4IIRb1SCos33mGSq3
	uktMLUAjldRwKEMsXBRPJyEthBAxG3cBKXFY75WQWFG7nZa3lhc5dzYy
X-Received: by 2002:a05:6000:41c2:b0:4f1:4e68:a372 with SMTP id ffacd0b85a97d-4f14e68a5b1mr37389759f8f.13.1798739712408;
        Thu, 31 Dec 2026 09:55:12 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1863ca23asm2958868f8f.34.2026.12.31.09.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:55:10 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v3 2/2] wifi: rtw88: keep the TIM download clear of the TBTT
Date: Thu, 31 Dec 2026 18:55:10 +0100
Message-ID: <20261231175510.4090431-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231142308.94115-2-luka.gejak@linux.dev>
References: <20261230144342.3746453-1-mehmet.fide@gmail.com> <20261230144342.3746453-3-mehmet.fide@gmail.com> <20261231142308.94115-2-luka.gejak@linux.dev>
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

> could we save it there and use it here and in
> rtw_core_set_tbtt_hold()?

Yes, v4 will keep the interval in rtwdev and use it in both places.

Thanks,
Mehmet
