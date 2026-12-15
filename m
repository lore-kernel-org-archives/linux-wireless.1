Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312247;
	b=UkWTzEVbsv4p4heu3ML8fbMT09fjw321mZSHv8sjrevCOTjVOWUStwleuMwqaQD2NK2T
	 8AnDInZK5xB6B70uKC5P9iqnJomyyCwZ5wpfyfea3zCJ1yhjgV21nx0BQn99yHtIIBzo9
	 3ESSIohNN+zqGiRgF3Zr5tf3qKxmWEwDiIbZbzGmDrHFsA+4i9XVhkWbUQvtILXeurTsW
	 zwVhlBgk9W3iDt+W3ATHCd9de3ouP5Efz0jg5aTZkVefNO/IlzmZ+cqfuPCwK/MwreIJR
	 bZvcr93w9OT4td/2D+Fimi88VRAb2l9PQElHYTb07HVdoyAD1I1R85fvlyM/sOcAfFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AaSxAxprkYTPDkctjbPOl5fe7NHAo5BWh7qYaJeVers=;
	b=WQFy6oi+S5YC0fvpYeONCbVyKb0qusEriuMVFhnpSj6OQcCxJ4NmxxMCRHRa8y3dV/H3
	 6c/DxjR2SIkjThPYBMQE67VzC2/LDbG+ussoMXEXq08Fb0RiVN11GT+uJ6Y7+NRIY0NkG
	 4zue8L6KUbgrKnBywDigke8Dppu9Lhuzg+w8lqdGa93O83oVtrBfzpODievQiCPHQjQHD
	 /0bwsLv/PWxFmIr3Lgkze8Ox518ZZWjWhkPriQDjMnzcfMWipVTi+o104UfgGO82cuInk
	 2EDBJbOfowduGc7Mx2seeWUW5Hpv0bSBDEfN34cKyHOYDakj29ebGSxGr6bsyYKrWDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQCQ2iRw;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E67E606A322
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E67E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQCQ2iRw
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso2936405e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 21:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797312245; x=1797917045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AaSxAxprkYTPDkctjbPOl5fe7NHAo5BWh7qYaJeVers=;
        b=HQCQ2iRw05LX8cgr4B73ZYUEhyEVj6uIAP0ls4dKC1xUIu8H5QRDpG/3F3jncbHyGZ
         Dag/xfPcz9Rz57a7lN/y23MtO4nCjQamI9mAEGf3BdsXco4jzNLf8DN++/+Q3t3v7l1W
         4DcdBeSMKbQcJmYtlKdNmXF1Trn+FvZrH7kWOwgamdLoLdMBlKgCIBMr9eRojWAa5rxB
         gvWSg7FnDGyWSZ/J9aGWnrqIC8Cen/cdVdyMxgHGaaqYo/CRkfgdp6ZXjSYWMqfbe+ui
         pUkmHoNYjSZLVEJdj+RsGxHcNiJqfudoDMDsj0WsE5GBkn9k14i24lmitJPGmgoZajcY
         nCRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312245; x=1797917045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AaSxAxprkYTPDkctjbPOl5fe7NHAo5BWh7qYaJeVers=;
        b=p11Cmfa6yv+uE1t9G+yYkSx3/qJAutSjbI6m3KGb/UaMhY4+4Cj4NTfm+lX8xslXWC
         cwJafDXfrW7Z04ffBpIuIZtA7zrK4w/21fqNFBbzzDl6mEZNxK7/3YpCFcRayQNsuDYj
         ZjcGJCCyXk/3PBmf9TuWZMVC2akfksirMGIak4OUZF0STBk4hlEypaTLGTE4mkIuslbR
         KOKZN7MiOnTQghtuiZPUowc4PFYOg0pn5X4GY1UMM9u8brr6dmveXv6WGqqcHH9n8aKR
         2fMRhvAZTS5p/+tByr7X+p+cGEieZW3cKxq7LdcF2sbEUU9hmVnl6ZNOhMTR2Wu5ZKCH
         K7gw==
X-Forwarded-Encrypted: i=1; AL+hErEXpfLuVd8wGWD8NP0cULOEB7Fpj/XOLJNTFj6quPFRLTaQERTIcFkbNelKC5ctMtt1Pnki3Lu6RTpkphUuVw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/nKO7uGjNGk0GRmgXrMJo3qEyr9Gjw5gcFipUn8Kp6ZuydRGd7
	5Fx5jNfwS2Bfrdl/+AScfD8NCVYawQ5917lCqGwPL8jJE5KIgU9z+XKh4OMLYyz4B/I=
X-Gm-Gg: AZFdTZcANru4UDII99NjMzarmjtjnBtwPp9161CuIGQTewE7l33E86iHPJnOp63N2hk
	AeEtmRrM0uf0nkP4wpO8tBpZanzW/ZbPzzDDZ7yKAOHaCzc7fz1QDCm3joFdetiInF0O99KTEu3
	xkp1KTd2KrDbC9MYRyHKNSEXF0OOuh/LeEddkYdeVpUJFUL+SCHkgODOF0sWUylBMCbH4Vt/JEW
	o5HWe0DYqGNme9zq00BotoynsZ83V7On+LjHXx3UJeWYlGOdstS+iRTCAENzIBwpQP/9godh342
	ASIR/pR1umeCb2YNCQkYbqEzcK2tiELBjF9CXvT9YJxaeYWoL62YbA3z710Y3IHpSMh66gvhwJv
	uj3ZkrRUw2JH9K6IsoGBLFA8e9fjIsl4yVpNQHBWhvssHjKLLZlg39KEyOp0Q4VTHShZW7QZYHa
	zJqAteq8Z7iPeJaJ6qzEwjqF9ANHRo5SQjmN9EW6JbDcvW1PT9acKVaxcB6VWEcn19bnquc9TkJ
	CAmMPiiTTW58A2XVxQ4E4mr4Rzes+mu7ti4EFNKYkr0h9SE2ys4qFRJtbd5LaUUXtpFg86J53Bj
	rmhV8nnvLGsSgRXjJspz3vA1FCy9Dwh6jgc=
X-Received: by 2002:a05:600c:3f08:b0:4bd:83a7:2fec with SMTP id 5b1f17b1804b1-4bd8c4ec3bemr12210725e9.25.1797312245249;
        Mon, 14 Dec 2026 21:24:05 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm23999815e9.11.2026.12.14.21.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:24:04 -0800 (PST)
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
Subject: Re: [PATCH rtw-next v5 9/9] wifi: rtl8xxxu: Enable AP mode for RTL8188EU
Date: Tue, 15 Dec 2026 06:23:58 +0100
Message-ID: <20261215052358.2587095-7-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <a6847e13fdaa45e9a174cf9b61ddd11e@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com> <20261210161214.3325378-10-mehmet.fide@gmail.com> <a6847e13fdaa45e9a174cf9b61ddd11e@realtek.com>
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

> > [mehmet: commit message: AP mode needs the patches before this one,
> >  known limits]
>
> It means that we need to wait for the patches, right?

No. AP mode works without a DIG and without DTIM and TIM handling;
patches 1 to 8 of this series are all it needs. Clients connect and
pass traffic. The two known limits cost throughput and broadcasts to
sleeping clients:

- Without DIG a single client got 4 to 11 Mbit/s down and 0.2 to 11
  Mbit/s up, where a DIG prototype gave 17 to 33 and 3 to 40 Mbit/s.
  Station mode has the same limit today; no rtl8xxxu chip has DIG.
- A client in power save got 0 to 19 of 20 broadcasts, mostly 6 or
  fewer, so it misses many ARP requests and mDNS queries. This comes
  from the AP code that the six other AP capable chips share.

The 8188e DIG follows as a separate patch, and v6 states these
consequences in the known limits.

Mehmet
