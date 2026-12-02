Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214807;
	b=pz4Lzym/fjp4igXE0Zfl7AMhaGTKixG7ekRNdTIFDFu3SQgxwuRcEP2lAQ9pE/clH2hO
	 uFpAgx9MGgjH2Jp47x68g9X+3S/aJk1msr1xxzIm4zMu0lfNMNRY6oszK7y2megV4l1Vt
	 4+Ovte5dCB811dSlh49WDCsxsMajiXsJMTiHBBOWC6KPiimpnXYtE7Z+eQZbmpJZM+bje
	 48hRt3Vs88+2T1UCNIwFLmV/dZ9qVBqLtYNuLfkirDyDzusmk5tVt6tvy3+EUYD+Yy0Hh
	 fSf1C/SErkLl5Ua2IGYj6nZTX06geFThBIbTjOlNVP2WBKfNdTpGF48n4ODq9N1tiMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
	b=MFLZsv2PDqFS10OU0K0rqI+wJ8DPEX8wl8nTNq88UH8xN9DKQfcu481OC9iOQJny+Z3+
	 RXAZ36ma18pENCx6bvXzVw2vJm2NEHNc8hhta7poNIISU5hHVtubjNoS2X2+9k/BcjjPF
	 So753RrCYecwYAzZ/sCgX9v3av18PI8YpMgDkVPemaz7Q71TJkiy0vzW3k2rwnMRSndt9
	 i//82PdKQBH89e8v/qWbO0HYrEK/aYKZddFOazA/C4DU+8KYcUz0FXtZcYj+55ocJ193o
	 saMuTS+ZyZweTRolEZn6sGL+Kcs9OnSJUP2P0I+9zaxLh1kHwo4GhsPFwzxDhcYrUVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w24pHAlk;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35939606A329
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 12:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35939606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w24pHAlk
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b59e19b33bso1679286c88.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 04:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214806; x=1796819606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
        b=w24pHAlk4uma0gqxWDW2AGk+GRYn4zIGiER929cv4lJv7BSOJYkFxUJlqsI1r3FmOn
         COECHJ8wqaO1/8EtRYTrtjvjSaLAU0fNV3qaxJ4USGXLgczzs0Y6EWQWUQeBh21n8YP3
         WIp9snIq4eKCVH3KlDeY9KAEx9F2QkSqeiZsYZ8eArXEUUxtPKVxzaRSHth2/RGMhW8K
         6+Krlat9gCOYktChNOYaNZ1XohnR1LCViNTJ1C3beja/molvinPRKrO9YdBJ/MY3UY0U
         PW7i4WZThaN1JuE3QWUGc+mFBP2k7+w5x5FdS9bGaZl+2qkTXqy1vNq12uR99THXPB6D
         pJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214806; x=1796819606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
        b=TSLWC170Xeuz+kZjsPV1tUki7pcIshhdi6Hj4G3qPUxEwz5zekAzoBCA0eSW5Ntk1f
         NMwuTiS0XRBNeZAxOgpPB0ddJNpa8Ctzksnqp2iH5O4VbIsxBndTvqKrqRE4qJLbCVcD
         GtYGbDrlQzVWqVhIa2ctztxjBBOkEYbDZ3OCa5ghthQEshoJ3biLBaUimYRSbkCT48ic
         ev2mt3RmyysI407tGvQmoNoWMSAuj9wwddabNF0ogrjPUFN0G5mLMfrdjmZpo6P+TqIT
         vlmtKc2ShSFYUZdnqBa3/PVAVeOquCuDmj8wDbeudDKYTF+9nqe0Qr8NVoIqM0JUrQoN
         CGhw==
X-Forwarded-Encrypted: i=1; AL+hErHNni+a5evL02sqFbQ1qYB82VwRkRzfHE9g4R8e9FEjLNPJ1G5YpPojWrV8aJevwmd5150dT9VgXLbKyCBykQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8eoMYTTo6j9pbxwwPEnWyyQdHNyvXiRUAMrgRrV5a//CBrtc/m
	uFPrJ/Tc5rXezar1F1LmNUVdjO3C7yiMIK9wg9twvRA4oRAuIqRz3AF3
X-Gm-Gg: AZFdTZcJGGtup2h2c5u4SXUVrVJDz4+tPUseOKguiTOKcmmz5/sQWbIipvnibbKXnl1
	uaAz5P3phQLaYvm0PfIdHP4YxAoJufEOyqa570XG1yLAlf05PUKlq79afuoIv1t3lpC5WckBSmh
	95FVAzECt/LH32Z2F8TuRGVweK7HNXkcSAUYN4z0ILmy7alTEg55W1OD2yBffzl/I9Xp4oaX6xD
	YyZrLKDBbH6HM3JvTJWltNamrpY3dMW+JIXEBfheLAHMpSpeOnZ2/Vs4g5ObY5ovbqfmNzppK9R
	KNJID/3WiulTmJZRrOF8AmmoT4mV1e3ee9nDfnwF7LTlmrHfsEYgaLuBytPfXosuhU9upfoBPu3
	NKZAXjXn9LHbpDxWwyvAoEc+HFrqcNUCq0F+HQNprbtnEamgjtJMAbB04B/jCFiYhtUDxi73OGQ
	gfHcViKXmUpjxV0Xswa7nraQc5rfhP+fqayH41dtakCRPWWb4FNfx0wgU591WLgOBuBeIHt/fHz
	Tgr1wVbW1O31qmKGF4SRBsXRZ1WQLRhSTijavX2bfQo2cOJfRXLPSnHdy5dJHpuIK8QMKZSLCzq
	Z/Sv/EMcfUR/QbUF1gA=
X-Received: by 2002:a05:7022:b058:10b0:1b5:330f:6209 with SMTP id a92af1059eb24-1b5568a32damr38491486c88.20.1796214806108;
        Wed, 02 Dec 2026 04:33:26 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:8953])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm86868873c88.0.2026.12.02.04.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:33:25 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
Date: Wed,  2 Dec 2026 12:32:25 +0000
Message-ID: <20261202123225.45487-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

On Wed, Dec 2, 2026 at 11:34 AM Arthur Heymans <arthur@aheymans.xyz> wrote:
> it reads bits 6-7 of the message ID as an
> interface number where cw1200 puts a link ID,

As I wrote on v2, cw1200 only uses non-zero link IDs in AP mode. In
station mode these bits are 0, so this does not stop the vendor
firmware from working.

The vendor firmware is what existing XR819 boards ship. My series
"[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
from Nov 2 runs it in station mode. Now that the open firmware has its
own file names, could cw1200 also support the vendor firmware?

Thanks,
Pablo
