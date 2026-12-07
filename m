Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652599;
	b=un0Rk0RIvIhNieNIlLBlGTyHQvdILN/gZP5R9hSdZc3H0zEuhvVxyNI9nchjNg5fG3EA
	 LIK3uSAV3SVNP6HrwBcP5zAHqPSTjHqTAtgpIh/Mm9beme9uaT57znkNSxuCJjUjW16Yj
	 66NH3Z4Xn8AdGwKjOrafYx0ZHxL+EjdpCQvDk8iSznj7spyDSp1b6Sl+E8fP+MzaquyNB
	 S9OpS2QtQdWkwnHeTxiNF73Ly9o/82ySucgq38wDbNfjJEPUiatO+EJyUOR1g7VoqycPb
	 3JNPbrnTPiz2qZNzLV43m9pUdFkaZbgoEfIw78P9Fg4Co6m9VYxN4tyWkqKUluDMUMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1pDwZjyVxlzFzv0Kb27SbNXIh8RIYNu9ucjoi7pQtbc=;
	b=RbiN1VM5loF/epno8F4Qt6MxxOSWzYdK3NydPEzQ1VRPg4ujOtlNxlxvLDYQu3N+Xw21
	 2Hwo3766HHh6A0bsxLFf9apzU1LUoFEjTREiOh5Fr+lRAA3dPXRqOo00LitKM2bTUfqX7
	 UCoHKr7cc57pNhuhUzSeNLzAPTzWjFTw4CYunCcQSC9ORZDr8lriGh6lDE7FdABbvYiVS
	 R/8o+XDf/+FYmqK/Di1g+l+9DsbZxo07Xl0XcQFtrKv9fWvhZ+/5aqvT4CmMBpAaUmLGH
	 mo86Ee3M/P5Uw0vLZoTl8Mx5Tw1NNe5VouuLjALB0CkwjKlPVrvtX+LK3GSp9hwuh6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaHexnVH;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAF9606A681
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 14:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEAF9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaHexnVH
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so2112977f8f.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 06:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652597; x=1797257397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pDwZjyVxlzFzv0Kb27SbNXIh8RIYNu9ucjoi7pQtbc=;
        b=EaHexnVHu+33A8xkO0ULA9H0GiwCVFZNPH+eZud70MHbEsWqhbuI/RW0DABIUcqZo/
         am2rMlF+CU2d2M4EuoH5RvmW+gFKB0kVRmHgeqSMkc5nIQNJZLfCDbcptSH4Gowr7I4U
         HVKP5k/xtDESO0WgOerdnaTYhYRfrLazzi95W14ETmrubY0ys7N1H6giT6Uk3WTvTqeR
         26VpkT5iluE4PLWgnaKkc3SueLumayiDKxBVCC2EYs2QMvIFsNnIy5s55U/Io5WxowsQ
         SfmD1Cinep1EOMS/Cev4ZjuUcFnJ80M3RRSHvSGsDyvGJ1NbH0h5zfP0BuzhTnWStFON
         +IFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652597; x=1797257397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1pDwZjyVxlzFzv0Kb27SbNXIh8RIYNu9ucjoi7pQtbc=;
        b=Edk2Y3rTtpHJ8v1FgIAK3BPSjTnfe4tOBK9I33Cpkyc8fhM/Q0TslA+MIxM2aPpp/X
         5HkakXIxVyVJB8lcTcpKlv7xJ6RgWpuPhXY1lR7UAU0nA+LLHu8GciO9Px7gR6YkTt5r
         N6UYUTt8kXzdf19NhIQHxSHb01I1sGkcHPW3pm70gJLDJqEnJZHwKt050XoZIF+pxOqL
         A7SNRaWUtD8F3WHSRryoRf4hR3KcpPn3KQTUyu8474Q+K/zA5pFkEF+vBuIm2sirKjch
         I0EehwcPy2mUcG28CXfcffZsKVhyN9z+sQkZCN4RPnjGBAyPhPwRm6sJfGqAyJMNqDvk
         jPvw==
X-Forwarded-Encrypted: i=1; AL+hErEfB/L+jm8gR79aH4c/54botFga11ZKueupRoGP3tQhnDyP9H6f5oSgIEqTSolVnOFzqm925GQWtusZvmLJQw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0sb630x+i58vcNYGUdPiBJNJaWTTPYifhrWUhI8CIGy3FCmuj
	XHZpYIjWZZ/NYuaJtbOzXcnX5gd8GZNVH25FyEbz3a3LHEVJqPcuMB19
X-Gm-Gg: AZFdTZel8tIevWE6K18GmeB6+J0rqDDWH7Sxk5EgpcskoFCy5nEdb9P6YxVcwuq6BWT
	i8g04u36BV46HfnCiDDp3NujN5xhwBbJCwCNxQVZ/mzxQG6pDcVT5XsqeLojBjai4nWMTULaOAt
	S1i/4u/UMCAbCzkloCmewipWsII348Gu9iW+eHmQzhAXug8C3xEEWp68R5bkCfexeC9V629mmwK
	ASp1cDBm1C7SilkRyFOMro8bKY13iB7YLmouxI44bMNGDaOWHO/lSke3ogNAH1ndpG5ot839AK+
	IJCAyirw50qBQhJeBBSlCNsRpJPUl/bfiWxl64+65CWY53/q3r/QgUEu2iBeEccV2YKj4eJxlff
	g/GSwSXKX15fE5VZr0L2XwkjPT0UGxrF3SXrM2aA65gt0RnFSdK+2CpjWrVtNWz2jvtEbwGfid/
	Knbg0vMO6iWrmxMuLT6In7nzaf/iOLGfDFVrLhOwvckEkUl3MsWLDv5bTrR32MeYH0obsEtq7Jf
	ph0gAMzBH7u9va1vF5xBjnPPKJjkJxOUWBptCNr5ikL7q3Wc22mQ2vye8GAEiZCD1dcQdfMPZ9y
	2hjcIeiWcgHup1JrBn+xArQkqb5L1sBfSuY=
X-Received: by 2002:a05:6000:29c6:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4d1e9c15164mr16099356f8f.36.1796652597108;
        Mon, 07 Dec 2026 06:09:57 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm26865163f8f.57.2026.12.07.06.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:09:56 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Kalle Valo <kvalo@kernel.org>,
	Navid Emamdoost <navid.emamdoost@gmail.com>,
	Qiujun Huang <hqjagain@gmail.com>,
	linux-wireless@vger.kernel.org,
	lvc-project@linuxtesting.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
Date: Mon,  7 Dec 2026 15:09:55 +0100
Message-ID: <20261207140955.3570885-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <db330161-a4cc-49a6-8bac-9ffbb2203219@yandex.ru>
References: 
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

Tested on an AR9271 with WMI commands sent to the bulk TX pipe, as a
device can request in its connect response: hif_usb_send_tx() drops
them without sending or freeing, and kmemleak reports the skbs from
ath9k_wmi_cmd(). With your change both are gone, and the real device
(AP, station, power save, CSA, scan, unbind) behaves as before.

Tested-by: Mehmet Fide <mehmet.fide@gmail.com>

Mehmet
