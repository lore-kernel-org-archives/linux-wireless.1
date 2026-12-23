Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028483;
	b=mIC2Q79wMxfhO/NYJq0zJFed0eeWG9DADfA0s8qVPKIjSWIk0hKIOWrU7BmVkTx2LUFU
	 mz+JRovIvw/wVNZRNxhY2cZriKXr7MM6cbk5MX54lU9t1LH37eBqneUdpUBv7HkP7Gs33
	 rRzPLOzL64DllDk4lP8Q5oMiXZsdwIQQRhAZjCCSK3Gzm9yM+s3ugdFEI19mC8If20Em0
	 q0CbnB//C2AwSUmXxmCB0F1gNLdMsEJuuArmXo7EisBSvaEQrQxP+vumE+lmIZkm+2SRu
	 F3HALj4UpmKpfqWfsFJqmUr1mG29G03IhQAjceuO1nZbW2JTb4w5uytFcrlYxxDT09g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
	b=OMAIZLtN/YQTqk0mLEA0jGMQDkcjL0230cTypj//EHvex1muMQqpJU/gJrmAw94+8xJb
	 ZZOC/raTm6Qd9SU2woZvTX80aQocwM+4bFPV8pBrjHIbAfqokyyymwPuCyMSHSxHvce7D
	 HNOkjp/qjF1DLcfPyx+A32UgDufdie2ivU3RZrzMq8GRNcQwbRjCV0rzUAr48DhrqhhHy
	 8mc6ar/K5CyBSYIKl/NexzJSBgC8OYpnlQUgsBbIr9cqQPHw7EJuYYK5pbbWT/up8/aVG
	 YIqbwulkZbscsL3v7L3zj6ENntV+hPFQ2z8WDZyZTFbIsKMU2bl59tbzZH5s2lltPyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qympcsgx;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F258606A685
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F258606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qympcsgx
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c566cf8359cso297008866b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028481; x=1798633281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
        b=Qympcsgxhzjfn9hWngVZTSol77eEdrg7G+C6Gj+zLEDQA/74AmvdJ/eTsWBw4gS42R
         Qlc1P0gCw0aNWcnbLItKHf7f2O47FaQQEb0qky5HqzGa2RH8lxxFz1dc+OMQuXPXPyds
         637Jt+g3P0eyNT1tas5sytXU9FzkuPDBOmeQxWCcNQmtTA6Wl+5BE+FCDib3RptHx7vG
         RLnAV1BgCTfel9fbHcewr6bMTv7l0mKZnmrERy95GGgb712HuCMko4Q+8EhUbtMP7QNq
         sORiNCIiNjIEknxApPo/HCt5w1c58tEFLTZyojRi48jlDA2dNI3fP7WaVHu1eJYDQDGb
         2n6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028481; x=1798633281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
        b=Mx0RVWtxbZv4uqTwbI8RJSc9Z9odIpZTkkiu7MqSKnyIz+QwgRqZiSIlynRNAavtTI
         IVtJZpWI2rFXhJ3Zs2gawN7LJ473w8DWjE/8YWrhFkF1svQMKi06edWn8sLv1PGicZ10
         lxtwmVZWLUlzjfjg/7x+AXL3ZlOJd/p/dwK9dV9c8qkGpo0igdBa3H9QA3s9HiU7Z13d
         Ywq6dxJN+489ylogU6xje/bCgDgfs8WJfck1Z/SxbmiKseq4f6dSpx/6hxtSJRESofiK
         nCrKbdX8ox448In54HGsdhkN6MvOqzAThaxEca/faa+jiMb3BOlCe3JhRYCTm+5aI/7p
         pHAQ==
X-Gm-Message-State: AB4q+uF/TCfjzXOy3v3BIZA2yc/pCpMVD/zdP1tQGEZmMSG5FrhrkScV
	ZRAQgUv3zt/4yt8+vzb5YyWeZ2QXYPBSBf6xzKHRUA6ekYGcT9d7IVhpt7/q2kKnIg==
X-Gm-Gg: AZFdTZc/9Belf6fnTTiHppyLbcJjMyDObGrjXVABIXI4FwdFFXsmsEH457rKAljcTbf
	sZe83HLdT75nVppsFZxUmvSSLZZ6plGUWqaVJB0kAmbaauOKrpgoqDh1oM1pZjjPsTvjVqGFrrw
	IOAc3K7rIP/WIycOf1A9qkgWaOiiopHxfh0g5OVOeddfQgr/9O2VeH1F0W/oDgSeEgZ9BqiwxI+
	xRKllXGuQrK/2k3FCg+5jTHDtZdxIWnu02puUv8/izDtEHc+pDhZ2ZS4ZztG6FBEEi5Lq94xN4V
	WU/oeOmKQ/FzLaGQYIHpq2aWmN1oHeI307QDhtcxTYypi094SMthr0C0xjHS0kmgFbKsR2nA6U+
	eL2jP4gCm6yMJ6dEZUtE/3NKdUC8o8y/8SOAln/v2iuBOS243VgRW+AtmuQHPdQhTBOwqBfmUTX
	FrOh/wFE/4QMkADi2hQW8S/qiycTAnn+8vHSAEIM1VATk4CEPS6XV4PHtN6q9TcarIvjAzCPKh3
	6XaybUWC3NCaAO3bGqSu+dytw7jVq++sJ1/PKWTKTdZC3s/sDWJMRCPEiJWAyPSk/iHXAgWvYvJ
	XZHrHADUdNusApuX+Yo/YP7pXOO9XPLKcFUq6vBkhJrucamcVNW4UTOVr4121Gpe4O7wio82TIk
	fQP/nVcle5EFKlq7UilrM2sfxf9mZhKYUuz+G5/N+BL0YJ6wNETAghKcQHlSpVtSCAfEutWCHn9
	ab7S0AxGIJtlkUSd5D1GEmeuaMnViyF6OICddE0rq7N2kFmLoPsOfBGv+6FM5YPK9WTTKs+Phfz
	IBbB3jTk+j+VZlXMLN/XB+xiLhf94wGYmyHc0B+KL1lF+TnMcIVlvyUU1UdMv5FTaFquTtf4450
	pI8IwZB0K87yrxxH/nCW9DOXw2zs2o3IbA==
X-Received: by 2002:a17:907:a287:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c59ea7bfd12mr369532966b.14.1798028480894;
        Wed, 23 Dec 2026 04:21:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 3/7] wifi: ath11k: register the cooling device of every radio without hwmon
Date: Wed, 23 Dec 2026 13:21:11 +0100
Message-ID: <b788164bc31585c072b66ceb17205a37a09c856e.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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

ath11k_thermal_register() returns from the loop over the radios when the
hwmon core is not reachable, for example with a built-in ath11k and hwmon
as a module. Only the first radio then gets its cooling device. The others
cannot be throttled by the thermal framework.

Skip only the hwmon sensor of the radio and go on with the next one.

Fixes: a41d10348b01 ("ath11k: add thermal sensor device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/thermal.c b/drivers/net/wireless/ath/ath11k/thermal.c
index 67246b5ca5bf1..ad3b53d992eaf 100644
--- a/drivers/net/wireless/ath/ath11k/thermal.c
+++ b/drivers/net/wireless/ath/ath11k/thermal.c
@@ -192,7 +192,7 @@ int ath11k_thermal_register(struct ath11k_base *ab)
 		}
 
 		if (!IS_REACHABLE(CONFIG_HWMON))
-			return 0;
+			continue;
 
 		hwmon_dev = devm_hwmon_device_register_with_groups(&ar->hw->wiphy->dev,
 								   "ath11k_hwmon", ar,
-- 
2.53.0

