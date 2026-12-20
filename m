Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778553;
	b=RH2ZOZsb+gc58PEgWdosOlurVS6eQNi8OWqvs2ZLcAgmLHUxZXYTR+6pV1iwV5M7aM+5
	 S6kNBnw82Bk7UIutsc9ACkdlTQMd2kcCehfXAxnYvh0IPdvrpycwlkjEBvWKIqaKnQPSV
	 kg3QW4gG3Q3mlijf8hA8IVIgHnbnOSVc3dPxWpYruB/eNJNj1V+6T2fvmx5hnlBPYOJIV
	 0OyDIG3zTVdfVHgErmQiRrYbQVPP7Kez+gtCXGVBCOR6ibOYjzaGmqaVswAq0t3v5ZDMr
	 UwAYa1UTuIjOZsULeV++xAYY3SpHt/manIFf+v/h2M440JlWnuM834fEA8fsULSrcXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MMZTz/Xlzc2zcDYOCvSp/pxvNi0LxFbcY3mlAS5qRRw=;
	b=PlZu1+zdKJ3qdfOo9wPyUWI0KtHNP0FUfQmX+fZK8YyZiH8kRUlVgcPD/TEKaG5TIjoN
	 RZFjGfJaBUkGRKWfp68m291px4kr68Br0LJI8PVKk6PrCIr0S/J0ZgYyudtMyGelGSfZv
	 fFviRedlMD6YwPjeJnFo343J7QK+OmnMXk8+ygUMqYeO9bK03znHz1fPOg3cmSkCegvsk
	 s7mKxD75h16xAuMzyuUay76wGhkEUCVyVkC9PCdEd/8nuS30Hh3nC7veoWV9Lu+0J7pVk
	 5JLkQAYJHV+4LHIR/+ZPPH/JsdQ3flv9uqmrejCPTqEsfQQ731kwA2A7mukQAB96Tdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvWUKA9t;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91848606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 14:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91848606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvWUKA9t
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f22cb83019so917592b3a.0
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 06:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778552; x=1798383352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MMZTz/Xlzc2zcDYOCvSp/pxvNi0LxFbcY3mlAS5qRRw=;
        b=JvWUKA9tlUd7wNK3IADSw1FC+Blq8dgP1bRgT9jhi+jW2x8AJHECXi0uia6j9heLhd
         8NNvda6Ccvm2whrJfWUNYbqKg4bYEvljhzhVjCJ3N1MAsn2liHLq32hGaFabhXsRSehV
         tHR5oqWieT4BgHDL6iWBOsTqXZjWa8ITBD7SxZrElL0GkL+xNbakagtlY8zEi8dg4BWw
         DMqm2h1VOabGNUH5YpXcYYcRawj1VbSaHy5PaAGtaxytXIu9JlEMyHr80wsqSUZeNL8D
         Vwa7RC7d+9bArvkcIZupi/itMx11Xyox9AtGU8Xy2ja9rEdJ5zPzci/BlirqcwHLiMcc
         ohGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778552; x=1798383352;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MMZTz/Xlzc2zcDYOCvSp/pxvNi0LxFbcY3mlAS5qRRw=;
        b=GUVz4vYo/WqvJDJxzMOZlhU7bd2JjxGfvE9FDLiTAPISxp8PnQJ0+S1XFBg+0RyJac
         tzumexmC7d1isd4X8YyIeT2SBfDklL9Wmfkx/CRvsbviryI8x8Grkmh3bK1TVkC3wB91
         vYMgZoVby/H5H6dwD3tMyrVakKW8ROTCNDcsLynjmV0H/0adovKDk+YDJty10pSuMcRs
         ckFV51OcOPEz/ItEVJ7kk0GaXNkbzfI+XjVP/41bCZEKYOpyUylmc4AW8pyLRud00W7c
         7d8EA7Liyb5j5prJNxvpv6PUtG+uqbL54oE5BRzQjJmHNCNwX5AC6cWnZtk6qlQWTdvZ
         obtg==
X-Forwarded-Encrypted: i=1; AL+hErHLJhLVsen+d6+oGOeJMQkq1EZ+9F4CbnPOik3qiILokvMAHct/hRsdExGO2J/TnSAPEdQXk0VheqVk0T5jIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHVrMXZ2N73E3Y4EI/OwX9KG5YgnMRNXre+mk3YBuFFyfLEqonz
	1PusRVKmJWWpduyanmox6TxDPvc/ScLRXcflsSFCPEos7rrknJr/4Ldey9wPHw==
X-Gm-Gg: AZFdTZeEk3MNz6Uyre0c8FFE8GvmH++AVqxiLehB4dliopkcrsEKAoE5FfvUfpz3U3c
	5Bz1KLu4DEsSkianoF8nvOFH+Eyr8cSUBEqxmOMiZVJVb/aTkEYZ7aj+CjveV0b1YLW+dYgCG9/
	ra/MR1AURBD87Bp6hCR2J3zgVT8ii+7ggK6wAsjh+QKl6OpNdu62MkjdzpFkailDdHuu7AakWo8
	Opk1MzXbsp3MGPBCcWfrISmNMGhF6wI1uX6PllUuCii1DFsHs9cZbKuT7Gu1gp4sttAXoL/NkjJ
	ZnNlYdDIj8LB645sCgzo2EEoy5E68nsdhdF6SCQKfDsHxpBahnR0+md5/Sls+JDNzcb6FHV+IsC
	90QEJNOoh4npfrEe2pNoySBtixqWxeCAsGvu+3Qv4De+0u84c88VZsGrYwT8zo01IhAG+9ZGi7H
	Xo8LW1im3AVa9WpoZa2jVnejAivC/VPGXOm0FUmzrSdDuL+eqZN6vibJ5TGdaOfkn66d0VrwDSp
	g0kucBNsxrGEvitA13LcAu4ux9qdp/ag/9IWgVI7S4u1yGxa19Lw4YzouVNSZFfiugZTdQEpFWa
	c76V1rz8qU4CSXz89TYDTTZorB9IgHQHsMQYR0bdxRvZ
X-Received: by 2002:a17:90b:4a81:b0:3bb:7761:f250 with SMTP id 98e67ed59e1d1-3bb7761f42amr878925a91.28.1797778551675;
        Sun, 20 Dec 2026 06:55:51 -0800 (PST)
Received: from localhost ([112.215.151.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm1752030a91.2.2026.12.20.06.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:55:51 -0800 (PST)
Date: Sun, 20 Dec 2026 21:55:47 +0700
From: Ydnerr <furutu54@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: wcn36xx@lists.infradead.org, linux-wireless@vger.kernel.org,
 Kerigan Creighton <kerigancreighton@gmail.com>
Subject: [PATCH] wifi: wcn36xx: fix packet loss on WCN3620
Message-ID: <20261220-wcn36xx-wcn3620-v1-1-392fc347@gmail.com>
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

On the Xiaomi Redmi 4A (MSM8917, WCN3620, WCNSS firmware
CNSS-PR-4-0-412-128484-1) the station associates and gets an address,
but most received unicast frames are lost: 60-100% ping loss through a
phone hotspot and 5-60% through a router, and "wcn36xx: ERROR SMD_EVENT
(312) not supported" is printed repeatedly while connected.

The WCN3610 shows the same loss and is fixed by the same two settings
[1]: ENABLE_DYNAMIC_RA_START_RATE 0 instead of 133, as the downstream
prima driver uses, and BTC_EXECUTION_MODE 2, PTA-only Bluetooth
coexistence.

Send these two values when the RF chip is a WCN3620. The other chips
keep their configuration.

Tested on the Redmi 4A with a 7.1.3 kernel: no loss in 50 pings each
to two hosts. A few percent are still lost while Bluetooth is in use,
as both radios share the antenna.

The change was written with an AI coding assistant (Claude,
claude-opus-5-5) from the WCN3610 change, then reviewed and tested on
the phone by the submitter.

Link: https://lore.kernel.org/all/20260306004344.10968-1-kerigancreighton@gmail.com/ [1]
Link: https://gitlab.nura.eco/nura/pmaports/-/work_items/5127
Signed-off-by: Ydnerr <furutu54@gmail.com>
---
Bartłomiej Litwin reports in the pmaports issue above that the same
change fixes the packet loss on motorola-hannah, also a WCN3620. Not
tested on MSM8916 phones with a WCN3620 and their older firmware.

The code is the one built and tested on 7.1.3; it applies unchanged to
v7.4-rc8.

 drivers/net/wireless/ath/wcn36xx/smd.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/smd.c b/drivers/net/wireless/ath/wcn36xx/smd.c
index c0b4773..503a81a 100644
--- a/drivers/net/wireless/ath/wcn36xx/smd.c
+++ b/drivers/net/wireless/ath/wcn36xx/smd.c
@@ -638,8 +638,23 @@ int wcn36xx_smd_start(struct wcn36xx *wcn)
 	}
 
 	for (i = 0; i < cfg_elements; i++) {
-		ret = put_cfg_tlv_u32(wcn, &len, cfg_vals[i].cfg_id,
-				      cfg_vals[i].value);
+		u32 value = cfg_vals[i].value;
+
+		/*
+		 * WCN3620 loses most incoming packets with the dynamic RA start
+		 * rate on and without PTA-only coexistence (as the WCN3610)
+		 */
+		if (wcn->rf_id == RF_IRIS_WCN3620 &&
+		    cfg_vals[i].cfg_id == WCN36XX_HAL_CFG_ENABLE_DYNAMIC_RA_START_RATE)
+			value = 0;
+
+		ret = put_cfg_tlv_u32(wcn, &len, cfg_vals[i].cfg_id, value);
+		if (ret)
+			goto out;
+	}
+	if (wcn->rf_id == RF_IRIS_WCN3620) {
+		ret = put_cfg_tlv_u32(wcn, &len,
+				      WCN36XX_HAL_CFG_BTC_EXECUTION_MODE, 2);
 		if (ret)
 			goto out;
 	}

base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41
-- 
2.43.0

