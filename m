Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374398;
	b=kTJUF9Xe/SnkT4EcMqb0OeiMrMeB0Q+QIcCfINj4vkD0DmMJdZuuDJbZGL4Iev9p2qIy
	 s9Ryrm6VDDAIkK/1Cwoe9CVgiZGuTFcDwcTFQ8+JDXaHZWBPGBRQVx4jnmOGbHc/iW7Pb
	 GzkQcjaH/Y1/FBzSmDPP5Vk0+SOa9+3Fww2rbOkussemg/gUjE8D49fDM1ef0d6aHqKnC
	 R5RU1bvaQ25A+fVyAnWXN96lNXbCzqCF5fM9e4Romsdz/zN1WfrCYq1hVRaSK7SZRpjp6
	 2flq/+ZupH2pwaOpA9+U/9+iHhvEeeFOIKyMEZHEfrjUQg9i1vj3/LEfaW08g3WcyFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=euxGvtSDh6PIPTQ3XXn9qWOVHPNfIhPcVmc2dqOOl8w=;
	b=K7ac45ZkNZIZsKFso4Hq5bRACtKjeTaEP1DkrI/OIxnsLGF2PDpo5fN7Xv40EWaR7n+q
	 pswlEP23detSp4M/urWk4KICRBF+pvi7H/msZl1ZsbIv+PQXqxpSZU0D4KGT9xnecTnP3
	 aXLPQ0jx7ZMSNBB4AEdWHcqSsEoIz99//vUwk7/IQIIKvcheo8tEJatnq2z+Cm9+N8pQl
	 Ucveb2quhGAztD9cZMB2tCwVrYAwcTdfkxK0WfSuGcgpFb8yU36WYSi/ar4b4tif2TxlO
	 iwetYGwIOhWbe6Bz6tT0bonBijFu1DZlON1kMSUOX6l5O1tGsUXCS05UmL5G0vIlZpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyYffkrY;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB0F606A321
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB0F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyYffkrY
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so11377865e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374396; x=1797979196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=euxGvtSDh6PIPTQ3XXn9qWOVHPNfIhPcVmc2dqOOl8w=;
        b=EyYffkrY/H2J3ulT4nxVyhYfKGa8fpE27MI8+i7RBXyhjtCqk9xgg2G8rkTWVbr2uq
         P0p9HQd4TE1lj3TqLemITvgI0PLflu3uDKgEwTBIYvNxcq8YTG9eCZlAKk7VS616jDAn
         2K3DAajP1ey4K4dI/proYGuWPQD9gtYazR8lKChm4V6gd5y5+7AQWtSXfJEBO9kmbivj
         9gDNegPHXGsMkk7LkF2u/l5snRgts1jho2DQw/COqFfEEaRPbEGukByvtTX9HEh0EgLJ
         VmdWqy05Mdf+0wH4/PEmDrhd0KxKGHksOk6xixiIXXbA5u4G7SwExtJP26UHjZa/aFqX
         GiLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374396; x=1797979196;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=euxGvtSDh6PIPTQ3XXn9qWOVHPNfIhPcVmc2dqOOl8w=;
        b=RlNlLFmMLPesbE60Q/IpA2XeRyFESQ1uRC0Ze9X5m5jLCWM11DmfXw2F1AGJEqj2E2
         ojMMlW87wOAyjVq04bqqfW52cSk6ornWJ9uqVt8r1hchBapgiOb2V5hJjEZyzn7wFzeO
         CBPSBwt8D0sMmPdXfJ/H6JyeYBmximI0cXvUR9GOSKtB0q2+a6/rmxqpUQ/OBs5iYmMg
         Ad/5uWnPWUOJFqRSSkYoGL1cAxnjTdQyCEpcmGJ97cEHZ0BbNy14cfjgXgquf7O47QmN
         TmYaiky6+tzLUU8UXoXLAcX6bZw62ptHkvmDskuUiRXAB4zzFwfPXIeVVhcETWesl84h
         rPzg==
X-Gm-Message-State: AB4q+uGqqgrqcDDelAPA3U2dvtR5gE3CM/xtuwwMy0QVSes4PxdM9lZs
	UesQK3LLM/qJEUWhW3lX2GKBNy2JZYxhpc4S9N/px7lqogPw3TBZi8yEa1a0S5l9
X-Gm-Gg: AZFdTZd0BUn9Irz1LjXyRAYTeO3giJDFAr5ew89UWaegSoHuns+VE4mt0qqWwR2TyuY
	PblV0cCFzRk2bJfPIcM+HqnKNWGTf5lOCCxwGk57vhcYaDsQ+0BJlPh5Yn9lHtxuf+L25HnPU4m
	tQ0Gj602LBpYWrLyI/xKXXnWbYdF2TJp6ylLAdWghEG3f9QlCYOOR9M+Usr4qrSd+qRE7YQiFOy
	J+71n31QvWPYTXq9XgxB0bZBWqWFtiJLMXDB1WUBg8kv5TUxeNWzJPWvMwhTzWv82doYJmZ90H1
	x5B1H4fjpxYdtq7UyEo7LhMGxusu57Oxfrh/QbuDO3iYJ4jFC4WeXJ8ARwF3fC11MX1BsnMQ/8R
	zwytjsDtVfWvDEY6de0MBpDKrAGqPmOHclMMkZ4oZLQ6Toluro7VOirtTGeKGIGpwoVWOOoc710
	lW1DSBV9TYT6qTGO5/OEKQ2YZmkbffMzZllc82BSYd7oD1RmkjHT85EYbL7j0gSULr20LDuXlCI
	G8g3fjH6T9Zf20P8FjYt3DO+iaBnjA2VzPEveVd3oZCBTfC9aFECTmkDrsGjkLdSxyX9XlBKZhA
	ZN5hl15cKoppsMsFBTsD6VnKVj4=
X-Received: by 2002:a05:600c:3f1a:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bd936b548cmr7571375e9.5.1797374396529;
        Tue, 15 Dec 2026 14:39:56 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm98482305e9.14.2026.12.15.14.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:55 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 09/25] bcma: scan: Skip cores with slave port at address 0
Date: Tue, 15 Dec 2026 23:39:55 +0100
Message-ID: <20261215223955.182115-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266734@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-10-wafgo01@gmail.com> <sashiko-outbox-266734@kernel.org>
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

- A slave port at address 0 skips the component right away. The next
  descriptor is not probed as a bridge any more.

Wadim
