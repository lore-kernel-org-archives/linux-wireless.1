Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032416;
	b=4CwdF59sFcbIW80hRi7tEtTssRfqpTPLMY/ywHMWQieJ0/3GEDoQzLEqQQj3XIM68Djl
	 7v2vKy3jYK2ccFgaUHw5TA+xMw6RmYRcPp3Rk7qqe7HcR1QzdF83k6O/Ruq6o0gF59tpT
	 eWbRQRD31gQnb1ydFhNJf5XkCYcggs58gvAv+Es+Nc/q0UO9BMO3FgHxqjcSe3JdI4deP
	 vIU7DAvZMH8cQp0Sgv69UwuABIyzyqNnImhO0tW/2n2eNOeOUDY+WWizvrDdUG3C5rmAP
	 +oyldIoMlIhpgX/NiUDHvQj8TLiN8bNBIWXE9WmgcSG4TpWCdU4HMon88+SSU2dkDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=;
	b=PGfeVuDz+zHgOskPb4idBGiIvYKq57iHRVLPem8N1y8nxDd1M/H6V3t14kfUEQE6sQqw
	 k4CTBFoL2m9voVNfH1oiGuPFl3yq5InzPI0JC970f+GSJA/K+YbnSqulZprj5ml+9aFOJ
	 o6E2topFRniy6O178/p44Hvvnqkg7VecowarCQbNp4RmsNHyXNVVernjExyHYvD66LRCk
	 g374TjmxbwbwzoFxr/tUBX4CPFts19VGp69yUEvYLSgnTw6KiZMNqgzGbEKuvgngx46gc
	 YBuMhGX7s8TysSekMFdC15p6YlsOyL50by057uJDAGklvEg+Zner0gehVKx8jV4eLGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HIxVFGJ8;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC3C60A6F47
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC3C60A6F47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HIxVFGJ8
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5690bc00e9so311123866b.3
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032414; x=1798637214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=;
        b=HIxVFGJ8itN/eLouuQJOyx50nSN2ZijN6FfGxjF0o6SiK55cf0WthHhshH5+LlY/Q+
         bUKn7TSTtpBC2uLhqUBlwNiIkqb3t9X4SHSb4829ta0ffNaomPgPglbySDXadQ2rZZeF
         nZyK0ibPT/Da2djwOYpAtH/lhwevKcOJ9bwGn8SgKWXYVKRf/6gGhMrmdfBKt9sDEGt5
         tiGLwP9KfnfiKlm8tB241eKFVFewMGeZeJ/zeJZfRVv2e2CHPX0VtWpWBmBIq7UG6mls
         XzfVAhqN3OMcu/mJgdgZmW2L93k4oXi0ix/yWf2MmnfxOY2Ai4Zp/f5pmxSqvgfICDRY
         QR8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032414; x=1798637214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=;
        b=kjDJrASf2lQrN1K3i+zCyMyTxUkvdz5/fEoQ1T5XgxZUvMaPesKYjTvcH3wthdPTx/
         z9rZTmo6nVfFVWiU78AHfNlPejkT3W2v+ZLcTB+/803tKQnQqNviiYQBtq1AODtgQThh
         qKtnGKT4IrEdCbZHM8JhJdmv17xGav3d7ax/XWI8LyYR5NsrHQwD1t1kYZSPcq/Zk1QY
         0lCQuBd8r2d532I5Raup6z3cYb2cwZjX95fY9gGcJa8p+NvDay3UzFwDTD5StZdRNSSl
         ru3gvDCSPTLB/O8unQhGpyfnDf6pJPHyQCyt5bm061EEISJNg12jN/ePpF/I2QAa/KWb
         jhGw==
X-Gm-Message-State: AB4q+uFcGOkxVW3yDSGylM0qAlPsSRVQv/NoPQlOIP7vMzucebBpt2kg
	Bd5gxpP7XgNhAI2QuZXqIOrTR0SMnmauglwLYJqVCR//g1CHgTctQpkvE+hnapcPrA==
X-Gm-Gg: AZFdTZe448cBjIrYh11GURubA75SaL5BAaUTb7x/YS4IqTW6mKsZ++AMlH15ek3FRkN
	9nHGz1wasm6qaDbP8y4uhicLd5HpT94dT59MfghWpJPAElQOpsgLSxkRdTy3fe0N69HKg1OCrQI
	rDMe2AYIIbJsYEY7B+tUG6tk5cPoM5DVgWzioXIL8QepassvD54yRjfQsNR3AnULn5TFMkRETbP
	ePh58o59q66QN+iVe68OwaxnhT9l0Etwq+g85ziG2jvevprb2FdZOVqqkL5wLpxvijPMIu94MFw
	7yDkxuodCevUFd5rJlNDwuuyyNpqhwMaRQ9smareW2ASeufR+JJww1+y/wJaYuSAXbaRyMcCpJG
	hsR4bbOOMwFfljj8FdnxaSEkVoQYZ9f/cLpNSs91wcgI7TLd9qaL9RzfV12LhMxYTCOsaKpH01D
	pNan2VQMyetznSKKpeCL3auvlSlbL/lZNxpDSdqoy4Sl/HAdh/DEfffsEX4CZ/T1bUHYiRKD8Uj
	mIn8COyI/HFl39MyHYiUVzlRWh3v+5WQQvFGu2pC8MnyxWgOFzQbU/vSn2a5fxEhWqLs2pvzfWo
	4fiuOWTHQht3GcLkLiS80tTk8EMVznCl2z66rp+D4aY7o/nVVfJjyt5W+0XVnpjDSKmwNsjLwht
	T2C6HWJ8lUYcMj9ZXSGuGP4E6dp9q7vk7keY3F8Kv/YMMEJWSw7R2YQCpSh99EdXjrjYk1uYsfJ
	lAO4M2fWMoqrHNCQW88zbO7yu6rwZIHDCiQhBo2mqdIQ2+VlXeeBP9XxcOdUErSh7SicWafsS8s
	znpvuS7Lb6K3g9WJhxLtyLQ5VA5Y2G1MoVFULCf47rhSOzFRXQdNk0uY4trakXEKf5EklYdeMAA
	oF/uWe4vmmvfttAdPDh2rBR7WQYBFjGNBYU=
X-Received: by 2002:a17:907:1805:b0:c55:8652:d131 with SMTP id a640c23a62f3a-c59ea7bfd06mr399704866b.10.1798032414282;
        Wed, 23 Dec 2026 05:26:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:53 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 14/14] wifi: ath12k: send the queued management frames of a removed interface
Date: Wed, 23 Dec 2026 14:26:33 +0100
Message-ID: <308ac0e6f489868bc754f4724af9e1ca8e2ac6a8.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

The frames of a vif stay on wmi_mgmt_tx_queue when the interface is
removed. When the work runs, the link is gone and it drops them, such as
the deauthentication of an AP that is taken down. To find that out it
reads the ahvif, which is freed with the interface.

mac80211 no longer transmits on the vif at this point. Flush the work
while the vdev still exists.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..d04cf2ab2a8f6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4420,6 +4420,7 @@ static void ath12k_mac_remove_link_interface(struct ieee80211_hw *hw,
 
 	cancel_delayed_work_sync(&arvif->connection_loss_work);
 	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &arvif->bcn_tx_work);
+	wiphy_work_flush(ath12k_ar_to_hw(ar)->wiphy, &ar->wmi_mgmt_tx_work);
 
 	ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "mac remove link interface (vdev %d link id %d)",
 		   arvif->vdev_id, arvif->link_id);
-- 
2.53.0

