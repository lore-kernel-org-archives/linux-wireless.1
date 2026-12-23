Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028490;
	b=nGJsir3FHGX7gy298CMa6wjy4us8V+ZzXE/rR4KyqbXK3zti4oGtqcevY9A3iIOfjjs3
	 1hVD7FalKUdnAXUqf1NBHPFbkQaMih87+5thvItHKfHXUasFaxS+klQv2swp6+lj+PzTh
	 Ldkwe+RqIv1MW+kUCSnF5kgMxFYugLxHlQRObYp5R6ODMUD8EkkToVX9vDVmKg1w1T5nz
	 8HbIYjunodPmQ3Rlhtjh/Ou8cuL3n4U8EbGv2/DXplbMO2lpOaBz+1YDHRuySsMM9YGYF
	 J5yoUmaK4ax89lsZn62szLkvpaOzmb3kYhPezqg1XKQwGgej56sGmgFbTObFpjl6KEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=;
	b=HGBucMSniwjsjTHTKqZUE4lbtJQ21csjsuO8bH96YlyCRbwDsrEigjymWv7VKIHAD2lS
	 /Y91LkOyE4SX+LsG2tRUhNWft00W9wnR2AF1xAeSzo/6axJd3sS+K46eKtEr8Cd3S0Ez8
	 yNSsuScWZWeYE3YKt8cKeg2VQdS4y5PnozX6PLCdryytQHhPxk9N8/25uFRNB3w5XItaY
	 MDj+RXmyjw3asv2rEqEP5lVxCELTkmzSCGxQt315k4uX2/cxufKMok2app0HrYWn5rcrf
	 eTbdJZTz1URhpNIcAAEyiAWdYl8pR/bSI3zEXwkG+edidwQBklQqldzTffbPAmyF/nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AwoHXJZw;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B1C606A6B9
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B1C606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AwoHXJZw
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2908050a12.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028489; x=1798633289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=;
        b=AwoHXJZwZPSZCkAox5JujKnQkwtdVIzq8KaOFTuKcHJ8KqSOFUR9x8iMjKAP1y2Nvc
         EuIoRHblrrIyye+XYGa2ylNk3v4dnvq1erAwGDvGriQdcKq7cBXQu5w6N+0PvieMK2Pz
         kTgiSPFrPot6HjDfojELDGq4bWXr7Te7rUdLmr22w7WpoMEqJmdL0uRXKJT+wY+z1hap
         ras2dwf1dDRolAi9NQEbBreAYr4smCBNcyQnsw5NEq5gXxf5/QGR8Fi9/LMW8N7ua3fh
         JHc0Y8Sf+zLV9zLqh4wVayPFBTrd4bSHOWrg0oPflkczBFX1XpHstS9bwnxly/aZOHB8
         PWNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028489; x=1798633289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=;
        b=ufwkUeZDzhuKuZMk8BTsJbuqgBRi4RCzU6UC8jppbeZSROUt7gI4DlKL9tIBj6m56F
         WuukSIDtMbx7BOiTSZZbgtzolkLPjop6Gs71LApU4q4A2p+iEEQjlmqHEKs4P5rc7hCV
         1h6uKQucfOYpe5qQAQ+deK3aaPvYGxMa63aiHhBerTUry1AiGFxh2LPWIDd3vSoki43V
         Eq87Iyqw26haBahGDMSu29QAlxHCaSmVcwBxABdnsaFyC0LGA/mVmSZt++oX84EImAtK
         Zz5nMDAxrALqUod44cMHZU3lNdOXsWdhtZevT5az3CBvdJUJu1Px2UhXvwMr7BH5/F0c
         x0Bg==
X-Gm-Message-State: AB4q+uH4aQ5lYr/0rmWP3PqLb/FIkbl5WlA2efHC1BI5YA/5GCobOnVF
	jwtrRVgdYTEITmSLNK3Qu/cpo7UZTwa3vaePcQiGZo2cIfo2cw42Fw28WQMgEHRweMZ2eubA4Do
	Cf56RvbWC
X-Gm-Gg: AZFdTZfgrOo+f9iO6UOEd9eRI1maBCXw7AufENrLF3GSxAI8cWg20dDgJbLt8NoSQqI
	vTQQR9PU2OPRbLrQ93pbsVXnzickHC/E1ugxHFCH6KFta70MQTMG6lxTr1aqBM7RDPANloOGbq4
	1YErTwsBWAimGsZ9d+NIde7tgfzexFbVfjV1E8vChfQCvFsDAnpaAaazDOjMO1d0skHOvmlxiTB
	pzAmyavBINNEv7Er1k0NBkbjvGY9efFlfpr7Sk6vj6eLeomDwVOoHIjqErmOKAJClPr8Fs7hOmg
	/kDzifTXqXmSARq9nqBwYJ1PRGLoZDxdJZdUrzauWcYI/UpQTDApqEZZGy+kkjBYB97NGhbkChD
	ritsVhamiVx0SVq9YWjScqJikxwe7j49X1kz75ylmr+WFddpOGlm8aEZsePThyyFXbvGwsyJ8U9
	A10p40D80ZyDp1o6AovB54ATadpW6VP+lHSu+Cqye7t8xMqUyAKr8Ii4b4iBy7IqrwmX7hgd04U
	nTSEzJZfjnJ32t+FFf98xkmFlCPvKNMIBgCSZ4++3+eBQFUXmx2Qan0+5WWcAfQ3qLNHSCELcT7
	IG7al4YxEX4H6mupTiAsYyetuDmz7rpdrPA8Ye/nynvvVXOPod/B2L8uCr/6VulfyFULsoBaJk8
	RzaDdQ7I3uRe0+FHbGke1JGrsMO/BdTpXE1BWdCSGD9zPu26EyPI8MxfsaymRR+k50EVE05zYLN
	/npmRBvjPHoUdhoW8dbvSXbsP1IYsAoiWowCJMY0xm3jJpKYxj81jVwYsVLq1FsXTvq4LW9ewf7
	sGFVWMVUAfkrbj1wbQhsrhB21CuaO9dkWbHS0t2eoIOLjrBXRjm6kGuT2D0uh4xGHHKdkOaKVWm
	fYtb4kdEacVa6Su5tr0qYzCFhZPhibLACg==
X-Received: by 2002:a17:907:9d11:b0:c59:ec12:fd8f with SMTP id a640c23a62f3a-c59ec12fef0mr356794166b.26.1798028488644;
        Wed, 23 Dec 2026 04:21:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 01/11] wifi: ath11k: do not warn about a vdev without an interface
Date: Wed, 23 Dec 2026 13:21:16 +0100
Message-ID: <fa8d4db633df2f5d36c528423cda21f6a9472be5.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

ath11k_wmi_vdev_up() looks up the interface of the vdev, to find a station
that uses a non-transmitted BSSID. The monitor vdev that the driver starts
next to other interfaces has none, and every start of it logs

  No VIF found for vdev 3

The lookups for the vdev statistics allow for this as well, and all other
callers of ath11k_mac_get_arvif() print a warning of their own. Drop the
one inside.

Fixes: 7d992bd4615c ("wifi: ath11k: Add support to connect to non-transmit MBSSID profiles")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..7ce85b0198824 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -583,10 +583,6 @@ struct ath11k_vif *ath11k_mac_get_arvif(struct ath11k *ar, u32 vdev_id)
 						   flags,
 						   ath11k_get_arvif_iter,
 						   &arvif_iter);
-	if (!arvif_iter.arvif) {
-		ath11k_warn(ar->ab, "No VIF found for vdev %d\n", vdev_id);
-		return NULL;
-	}
 
 	return arvif_iter.arvif;
 }
-- 
2.53.0

