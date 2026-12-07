Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647861;
	b=1x6x2qQaSTXcSCNelODvhY9XfgDLUZiUvfpQYKf98t7rf+XEnIcB3ajJcRERY2HWkNs/
	 3bzTT1sWKt3jXg+byD/Ncdjaiv15n7U+RnoNr5ubEvSuj0nLNzcx+5NtYiHhpXmzzSMJ3
	 KqSGlnDGSPEXivry0Te9y3NZp4HlS2zLLV4CvSRZJQriMfUBrI1xf93H0g3/gjmGCUssD
	 cLQCJMkieCMj0Qu4iz5yIJD7UAIbBknkTaFmlTRwU3LxJRBp5HIrsA85D8QY3PprRNkku
	 hZj6PvtFc9UorvBpNCbtnK6lSXBYdNYKFiH/sK9uxxcBsWIZWE/I1aksVUZU7SqVPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/3LpeF+8lUQ/W9CJ7wLkr5XlRSGW5/haval7NXNg84c=;
	b=wvd/SwA5caiGXrlK3BQUdTPq0tA8wKo+GVd0LGNIYz4ngrJxYrorRJDdkENQmatwoTJD
	 u8W+RCDenQt6ReWcA+L5yazLmFK9RuvTWwWVo8Vz/MWLfs4qXWP86n4aZ/7FjZnhI5snq
	 CWIbJFEoBIMFp4Fj6zJxTMkshDkQUzRHcuXn4x7YSkQ87u8dP9k9t3TngOnybFqixNzgW
	 M5ipm7BCjuWhVuB1R2Z6nn5Jqc3xFvLG0mjdq/gM9pugq+dQENXt/6djVKGzZVtWS4mRf
	 fsZSyAc2unVPA0Y7EZEbp7AHDJCJvf6cN/oaqvv61nklPD17+q/2sX3+mX/Yduqyurg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3Z1CiJv;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D256606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 12:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D256606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3Z1CiJv
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0621eec70so26179865ad.2
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 04:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647860; x=1797252660; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/3LpeF+8lUQ/W9CJ7wLkr5XlRSGW5/haval7NXNg84c=;
        b=P3Z1CiJvYMRT0iJdVD1Vr1zkb6oLXHUatAJWEwQa2tevT62+rJ5K2TXysGiH/7SXiX
         qjsVbl6sGJ2iQ7uALstncoNd81CbAex31FyIRgYcLqn6RGUHsFP7JeLWVnMtb09deDKK
         cY1WGqYhL4fS37i0DQRva40UeIZ4+NgXqMDNbF+z6p1KYg7qVrtL5C+nDa0qLuTpjuEw
         Jqtrf21pHxu2vlcGItkEUhiEOczxa+OHL7wIiI+ixNqHyk/BNVFO7POb3r4nyTu7RamX
         UMyNulo7qxjifRiQs2SnzF+yJ04xAUwlVzGBq/NcTKHmCzoGaSFf5FHuI4gdm+bxKxlA
         7ipQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647860; x=1797252660;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/3LpeF+8lUQ/W9CJ7wLkr5XlRSGW5/haval7NXNg84c=;
        b=16xAN6EjgBc0biHYg3XWNVrDSTtVdVnpGSnamxLJkam9fRyWwimjYgvSwdOpqoUJZG
         reQy0j998mrUlh8ba0Ye0UfECSiK8FjKkrRCgSyVvqEVoGFIQMG4YQ8zCuuayiTETZA7
         8REg80Plt7lLHItBxddar6W99bVsfmuthqGtkYd5iyBJnT7szGuNz53gxcCglUnLBh9s
         zhMUM27y+VTX5ynlRY36sawZ6fRkvrZHDeptfqGBhGEP7St5Ml5XL6ECx+lWqlO3/mva
         Ar3yMNkWyViQEhpnzJGFwhMe+Lromznn34S6o5EyRhVdzaqPi1nVMsmkr8/U6Cf0rgLk
         fMXQ==
X-Forwarded-Encrypted: i=1; AL+hErGrU0TlkWhaFv6LgyqUmYq/6aWbZTceoO91jUXWvdKv8pZ4R+a5QFii3/fSFur9jfMryMr/AMCCE+nNTH+Wpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+fPhgnriWhqmh1GeU8oWt2ynngG+FgnPq2+6Kb7JMqFiLatyv
	izZNkPDBidjuTEyMgHCGoMJi8GznikOpG/91lX+15XpJESf8WOtRXGbr
X-Gm-Gg: AZFdTZfYZLm+nG6bBK66xkVT2ZkL92cu4Gip2cDZQ0sQavUsL2xCowI4KQAAbYIFH/b
	mq0ZDymCZFDyNp1G3IvrCvTcQRNOuktKQ26zgsBFKlQMlybRe1INU/k/auym60clsMYJT/HkQZS
	hXdzefy63jTnDNoR0aszMv4ECgzKpNMXbvszMqKJ3X41239+bVFP/Q0vj32MrD1B2k/YTZjsxWO
	ZksG8XkUsvyUMtfHbbZxWJRmfpHMzKWtKjBhCPZ25sgebER5Yy6h1HmJzZLYOI+0qwyS63zP2Y0
	Pg3sEnivfBcRtlCqOYP2UlBfNWFy3F8J4SxH6Me8+1QCwjKAu8TVp0gEMKycyMhaookeR4kE4SH
	SCxfDtuUgWD84yNQE72d64F0V85oQ3D6EWu1FwDtj8B3iez0+guNciotJHpC1q6+ZON1TWRSf2+
	VwhXkpQTm+p2yxp8rJeaxb3UuV4fYcNqBvcKO6VO5nwuZP2WSJOLhLUeSFOsPfDALDQ2dhqSXY8
	n9R2sg4IJZL4l6vwIaa73d+tazX5LF26pbm1xSdeLxvUr0FQ2frydj2QFvZgz5hecFCfPzMLYQM
	ocNCl9bQptP7p3j7mhb64bACfeJo0p9Xj9E1nkOZMBkQ3rmHiMDPCsaJZ+lN0LEIAh0TdzEdK1Y
	sB5MPVQdUYp8=
X-Received: by 2002:a17:902:dac5:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f1ba1a20e7mr106067975ad.41.1796647860446;
        Mon, 07 Dec 2026 04:51:00 -0800 (PST)
Received: from [192.168.67.146] (59-127-145-64.hinet-ip.hinet.net. [59.127.145.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm49748345ad.7.2026.12.07.04.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:51:00 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/2] wifi: mt76: add some npu missing fixes
From: Zhi-Jun You <hujy652@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
In-Reply-To: <20261122-mt76-npu-fixes-v1-0-8d8876b91970@kernel.org>
References: <20261122-mt76-npu-fixes-v1-0-8d8876b91970@kernel.org>
Date: Mon, 07 Dec 2026 20:50:51 +0800
Message-Id: <179664785155.6852.589775800157553339.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647859; l=557;
 i=hujy652@gmail.com; s=20261123; h=from:subject:message-id;
 bh=A/DcHeO5ULDpPSea5WFu9yWUWuEAn3idBeyLfmaU3QQ=;
 b=3xLEkJPZhmRHbzF/smB1O43YFKpscJeyUf/lHkiVP6WdkEL7ZTfBiuTdnMSE6ulBnCrIMCrwu
 GVucB0rmVLaDVKxwIK7BA7viceY2oOSHbtaCH0PLaYNiabTIWweuhc6
X-Developer-Key: i=hujy652@gmail.com; a=ed25519;
 pk=MXiVj6rTyQLjK+RN0A0WiriSkqHj/WJPKnbDVaSWdgU=

> Hold queue spinlock during mt76 npu napi callback.
> Do not run mt76_npu_queue_cleanup() for not allocated queues.
> 
> ---
> Lorenzo Bianconi (2):
>       wifi: mt76: npu: acquire queue lock running npu napi
>       wifi: mt76: npu: do not run mt76_npu_queue_cleanup() for not allocated queues
> 
>  drivers/net/wireless/mediatek/mt76/npu.c | 45 ++++++++++++++++++++++++--------
>  1 file changed, 34 insertions(+), 11 deletions(-)
> ---

For the series:

Tested-by: Zhi-Jun You <hujy652@gmail.com>

-- 
Zhi-Jun You <hujy652@gmail.com>
