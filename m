Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798714563;
	b=VvQuCMLGiG0PmI6aoos/PzWck32tzsv5WNyc8qprxC7QlHbRyu8RXQE7HEUyXhDTGW13
	 eWNfzLGwql3Iom2caSwC/CEnVQx0nQI2mnK1RSz97QUg/rYZt5FUV8nDBtTSVbZcYv7Wj
	 cZ2sSca1JMP9SQ7bGOm9PTdQlWi6Bimcc8AIGKnSEHt0DboDeij3J4A4WLFRmsHDcf+k/
	 tJEY7cFTfBSG+G93O2mfQmKgc1sWPX6g09tgnqF6D81SHquvdOwbN0bBZS3oYavkQas0R
	 nZ3FmpOv/AuypACwRaG363TSCizTxxY+K2W0ngrdzFkVSHutOchkfzSquwRNVELGkmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YYis1tA+q6zEkvoJu9tZ5N0BDwC3MP1e/Q90p+jYZgk=;
	b=K40jJnMk9EaymvFPC1a102bq2gNYB0tlwFIPAvoP+FDDZg3MxPYjJ3mAPRhuNShCQnBf
	 shgS142mBW6LXVlDdlieGayTHvJ99vbNFsiOXP1tytj6CErC4O4VZlDmm+cVPCUJBTDVo
	 Xx3X2P84Abvp9MXB/MCyTy1CFmYkqqP2bLQllbo2UI20G9En9i48tffm2aLy667EltA4+
	 PrA5y5cVymIssA6q2gk5nH4OJIozY+CgJR70NWbnnmqae16NIuofst0N5c++IXl12Yx7Z
	 zqYkJStmLwnRhVaftsQfN/LIeahiTVowNZVfhQjAHFqvvdLom/NV3PnRXGILgdV7UPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hg9U0d+X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C75606A685
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 10:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C75606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hg9U0d+X
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efb90d8790so5105745f8f.0
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 02:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798714561; cv=none;
        d=google.com; s=arc-20260327;
        b=dxVOAiB4W33z/cD/1N8gpTwVlgWQxgZDAu6OTheuNzNZQLg70X6hbGjUo22e2XeNW2
         JBuCK+KGimSZxR8+dOo55HTU94WkxHGgyKeuX5Fhxd9sU3Ch36HGNBRmyLx5vSMxwPVK
         Yf8jQT9iYwvVGGvoyNYeLuLC9yp95qkULPMATzFxMvYj4/jS5SDBAn3wmQ8GCR5R96vx
         NwinztCoN1lJJmCCoH4eI47EPTFUXNNy7jPeBPBv7/7evw8ewvhNBuo99mk0z7TlBupX
         OAteFdBF1ZYcCm+087XEQK/x0b4qPsdCQR2OZRyr10X4PbWBcF6L/nNBIpzE2871ZnWE
         128w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YYis1tA+q6zEkvoJu9tZ5N0BDwC3MP1e/Q90p+jYZgk=;
        fh=bU2PwkcdkZaWcvp9S7v/0HsGTj7R0SpOSX2dXxQFrGI=;
        b=OWUEyTpYJnKaeLHXEftwvqKBZXUqw/WtWtupnHWkhMI9iAX94einbwIwxHUat9OCV4
         rhtjk82+jhomRXER6k4DPBRNRoCDJbs5wjtnYfqr+V+e07bPLjpzP4VXvif5els+t0fb
         99vkQcHMrhnPFaRbXUvxVPCmoPZgBwEP1gsTz83QFBD7jbbxu5REss3AAprGWjUBl0gA
         EfKny6VJ4X5ieLqmZJVpT+VaKrDIWuFIydyZmVE8518YKCM9po2f71xO3C+o+SNniKx7
         PluqMzjpDOWONFEQBZQTbVo9iVigrwU2DdqcPu63ym4RgSw6soMHYVnVgwovube5gQii
         nI5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714561; x=1799319361; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYis1tA+q6zEkvoJu9tZ5N0BDwC3MP1e/Q90p+jYZgk=;
        b=Hg9U0d+XArwEfGZ4CwNeJkZG5ePozMPl/UU5hc8Jbr5DgNG/uEXSk/dWXC3bX9H2CM
         cbJng/IDofjf4S+MWzSSy/A13gYmX/p68hO175AhQE8FRSbIb2MlZA43UrSd6cRymSuP
         OpbadqWh5a3CqeJsOtppSJSO3ktKIDo6jjwLiVSacNs/ALunT6AQWAGCxFaWOWMoZjET
         OmwRx6ow2DkivsCdystqpdvpgftQmqarF0MG95D0KR2iM2n2iCS18MoGyzuMDVN72FVY
         kNFfY+aIwuK7EI8DkWc0K0hbd3RX7OClay9O5tPkV+LTE7h7QGclNNvMJMKYJaS+JnPk
         4WyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714561; x=1799319361;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YYis1tA+q6zEkvoJu9tZ5N0BDwC3MP1e/Q90p+jYZgk=;
        b=MFfgjVjc2eBVLQfAAvXqvPzq3Wu6ddVkgsTkKPEv5Tb7pCnwyZPrxsNxF/pnK7VrNp
         ZR1O591D54ViZP5Q1fzoyw70NvJuX7d9y0qyf7MIMDn5wVwBrGjEIr7UPcLiU9V/rwu0
         RDmXq75Ix3G2Ye04il0mRPaRjf63lj+R7QEMLJlSGBvy7+un3WUbEgiOGH5y75S3BbmE
         V1WlBH1rkOBep00KImGVyJOBHf63m1V3xoITEibmQI9Q7rxwgarlEDmF5NGPG4d08tiQ
         ESsOVOxuMycUUNlv5xQPebRO3wH5Of3LL1CAQwRz8hvF4ItuTwZESpak8vmmEHCFN3xC
         tNyQ==
X-Forwarded-Encrypted: i=1; AL+hErHgFxRIrd02UcmAIOrh6SLJLX8ONswyY7qcHpiiwsFkmgRDx9zR/SFF5GOOUtnoeJitTJK6WEekSWsb1Hc6bw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnQvwBoI18qWVRuIwOY+DXQFbRcdui0o1K0fl4dn1OORgyU36C
	a7fW6Qaryj4xBIYNlFxPSu5/kH+JFHTSsSWnhvABGHHn79vhF1k9YV0Dhr49dBciYJNGZ7i+f5E
	YIXGdUUA2wdxE2zxZE9C9H6DfPu2ujPUK/hQ3kCo=
X-Gm-Gg: AZFdTZdw9NuV/hwvei/L+zFhPtQnA1RGzyZIlxCjxOZQS/9lt/LCrje5xSlIukCgJur
	9138SsOKeSG2crSXDMO11j4rqXi9lsLOeslILNVaexnxiMxDY3GFF9iB8KFbymmaHgW6heNZGBb
	AprrftOQC5RLMhSzMHj+st1KvOiW02pOrHcs7O/eqAt/95Y2nEMkyGlkD+Cc2clDH3mxlKfrLOg
	TSx3ImiD168W03RScnekahFLss31YKvfK/CBPkax7iN4SLt0ne27GaWhM9vWG8RTlWuwH3ZHAxn
	L90JzE0P+oG2MhtnjjTpdRALxcmToy/U7pJb/hFBVv5m4ic9lD0BkVJfCxQJpe3jg0q8pcdd8Uc
	ilGA0yu/qoYoZSZowChvCKG8VLMOjF4DLyCQA2RLHsCyWpaVbs+6Wkq/5Gz4kfh9WAlPeOPDYfT
	n15uWXVURNCvn7JaM=
X-Received: by 2002:a05:6000:188e:b0:4f1:5768:1422 with SMTP id
 ffacd0b85a97d-4f157681706mr31930092f8f.39.1798714561586; Thu, 31 Dec 2026
 02:56:01 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-mt7915-beacon-restart-v1-1-5c85381a8873@gmail.com>
In-Reply-To: <20261230-mt7915-beacon-restart-v1-1-5c85381a8873@gmail.com>
From: Christoph Krapp <achterin@gmail.com>
Date: Thu, 31 Dec 2026 11:55:49 +0100
X-Gm-Features: Aa3M54p4MLqDV7VRZLhGPjPnmX6x9NpWmq-pKD8x6HFPYON_odimH1DCjKgjohs
Message-ID: <CAEQ_Pow_Xs4yat-3UpnxZ_bzqDV8itDBg5=DpsAg8xpg8VtEdQ@mail.gmail.com>
Subject: Re: [PATCH mt76] wifi: mt76: mt7915: do not upload beacons before the
 BSS is set up again
To: achterin@gmail.com
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

This patch also fixes another problem that the commit message does not
mention: after some full resets, the 5 GHz band stops sending beacons,
without any channel switch or color change.

In the failing resets I recorded, mac80211 passed a BSS_CHANGED_BEACON
update for the 5 GHz interface to the driver after the firmware was
reloaded, but before the interface was added again. The driver uploaded
the beacon at that point. The second upload, after the interface was
added, did not bring the beacons back. hostapd still reports the AP as
enabled and there is no error in the kernel log. Turning the AP off and
on helps.

A phone still finds the network in this state and can connect, but the
connection drops after a few seconds. With the patch, it connects and
stays connected after 20 full resets.

Full resets after which 5 GHz sent no beacons, on the same D-Link
DIR-X1550 A1 with the driver from this tree and no client connected:

without the patch   7 of 36
with the patch      0 of 25

It depends on the timing. With kernel messages on the serial console
turned off, it did not happen in 36 resets without the patch.

If you want this in the commit message, I can send a v2.

Best regards,
Christoph
