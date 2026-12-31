Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709642;
	b=LpjJmUNoRwaclVKx2QJZDC1L1fp+21uW354anAifvgS0GBl4OqQJpazZrNhg+6zVa9BQ
	 /KOK78VxVXzyAfTru+xNAJixnCHehWuGG0i6dLVZSABrnEI7o4EMctXI1ACj2qtL2ypP+
	 tiHycNNJoJ/9Zyk0FSwMvtCSYGh4IxCRmU7PWi1mxMn4Kv14/m1id8tdAR7kNOF7m2nwd
	 IWkSyuO87Po5p1bQxiga1mVtzhkXTYzM95G9r8fh+TGTm+vynPplydlAo0OdK+bpy2iTo
	 kXSBuBbWZLrBnvLHrfIhtyJfxIdVKQQOoLM7Z1Ayvicda40NONK3HTmQecbwDacGD+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=GubOzdLrB9Phk0MczLdxvZw/uYKFXhdnZ6EpOimKXSM=;
	b=D5Y58E8SFJ+TLZludHIy2M9D2JTQd7Q26YpJHN1xbkRtVRZItdaQmKD+4Sxw1ApbNoWT
	 RhB5r73Ieuz6LR7r0aMQoOz7rCC/2Hbmwn+ckCJufpJBJ54f8UK9kXTTriCS1DDKGxpEt
	 vNSFcVKUBn92qN2o1DpQqLjlhc/uvlsvjsRVmMBKMcYX0IHaTuorUedJt5bibbQ6SeKw8
	 Me1zUCxFibN2o+WUIA1idop1/La97dR1CZnutIGYH9m7yTzowdQ8HJIKLLMxS1k4xDjg7
	 23PZ1NxWVI/d/vqDrflnUHlmOd4ZWnD9yi7h4wMSoxRXMc+Hxx5Y2yLigEhRJmRC7Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=B2LaSCaW;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E387606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E387606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=B2LaSCaW
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f1507310a7so3463808f8f.0
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798709641; x=1799314441; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GubOzdLrB9Phk0MczLdxvZw/uYKFXhdnZ6EpOimKXSM=;
        b=B2LaSCaWywurW0WH+UAPQX8a8sCCSO+MOVkNtyS7BHImHzbazOnAlI118L3BHRWmhk
         RIKuxMfqoyrFSn/xk/ztjiSq8jkXBjWG6Rb0Qq3pR9q3KzR8Zhcc2Rh3re7TA3SL4CJt
         XZZmhDW0r7BPsrzqVkB4c6LB9sk1ko1awMDtlP5/+do7jLqXDvDfCQabS0fcr6x2ULC2
         qYPjWYWzNzF/aciKVej+7Y6UW9MOUbLNK34Va+BpOIY4ZwPe6fvDup4mfYpRLdb9l+DC
         ELpugjE4qfSoDq88GFLjocuxaAJ2+1CAc2b1QX4zDoCrcR/e2+Blc4eknywRI4sYCOwP
         2hmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709641; x=1799314441;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GubOzdLrB9Phk0MczLdxvZw/uYKFXhdnZ6EpOimKXSM=;
        b=AHK1CePv8tgEcFOyy1CdXvWJui8T/4EyB46C7moKWEf9+ntxtVtUQWEVGc77bnrmvU
         QWU3wfl6DgwC618+4ibUnnIdBRnCV4f14Lqnb/DMUt+QzVRB6ZQ3PlezYYEbaZHPX7Ee
         Y4kpFbiQyPjZ3Smur6X9kql62sMzbBEoKxIdPMj5iQbycqWkK5tHu2wdkq0LOgfjDHkS
         BkElmX8eglgIJGSz9TWI4sYnmemYqn5uoYbnozLmnogYYN/MGf+Ywxi6iBHgskk2xjdL
         I8dIvxOvFThlNm9R47zCtOJCdKk7wO4trjpALpS6iVEMtnDpO2NbmgFxD7hpBS8zmjpc
         2y0g==
X-Forwarded-Encrypted: i=1; AL+hErEcwsyb/cohicsQDQghFOR16jZ9iKDLJsjKXqNENEv3Law5HsUGcWWW1kWZTBn4SOVNp0XIcgBo1lYjMiGQiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2F6lY39k+UEZS9jdT1HIEorWAoVXR4eYadhG3D5Jh6cl+H0ZH
	TLwJWv+wUecZ4E1xwccx65ciYlV6AA1ag4yIsDjac5y0P+La6OqumM9LGNCsjMh0LZU=
X-Gm-Gg: AZFdTZd3/U4KZm+zHlS3aq2reJaNmHIXB5z4uUSlKnvajoH0WfmqK5vOwcr4uMqYL4q
	1BXV54amoCDJsYgb1E/TvwjS7CHY4G0AYnQZSB4ey3REb6wstQH0Lsx9ja13SU4pTnkp2h9cxLX
	e2JAv6JeLPhUzgVkD5cqlOtgVv0CqsRPeSldpliK90NwhTbzxpX198XZi/arYF6pse57LBm+F4h
	7L/gd3c67RzurOS4tYsywfNuBCTZ225bZO3h0H6J0mlImLM3H0/msCezs96rtlFTY9E86VXUO9D
	/3LJMhbu2krLdFauwHpsqMTaAefup7bS2GaC+s7v/v8xA5a11Mn5W6Gu4fTDy54xqra9TNis9b2
	TGestyzjuBWgN0O7hBdssRRsnQXqsFiR+nxZwIMNnE0nAY2fckoY6VR9yVAnMbomnxU8hj+M+wj
	vZ2AR9//iq7XNJEN4FPjpMjKBc736pks1aZhQJfn76LcrPxJd/NNl/f7sSSgoaMVK9VT7Z1pWGe
	qCdIk9Q3stG6pmVFdJeVbXrVng2IJdjx9rZ68Zc8jMi4wAl9nhRbfpjEMtlATW82ByWhNawmOp2
	vo58wq2YG4gWCvYZouFlSKZ3yk9pH/nw9dWfmYvK
X-Received: by 2002:a05:6000:2887:b0:4f1:6708:8fe3 with SMTP id ffacd0b85a97d-4f16708907cmr25051466f8f.31.1798709640525;
        Thu, 31 Dec 2026 01:34:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm68887023f8f.25.2026.12.31.01.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:34:00 -0800 (PST)
Date: Thu, 31 Dec 2026 12:33:56 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Stanislav Yakovlev <stas.yakovlev@gmail.com>
Cc: Jeff Garzik <jgarzik@pobox.com>, linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: ipw2x00: fix use after free in libipw_xmit()
Message-ID: <azYhhKjWEOp3zfLb@stanley.mountain>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The ->hard_start_xmit() function takes ownership of txb.  On the drop
path in ipw_tx_skb() it frees txb and returns NETDEV_TX_OK, and on
success the TX completion can free it at any time.  Save the
payload_size before the call instead of reading it afterwards.

Fixes: b453872c35cf ("[NET] ieee80211 subsystem")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/net/wireless/intel/ipw2x00/libipw_tx.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/ipw2x00/libipw_tx.c b/drivers/net/wireless/intel/ipw2x00/libipw_tx.c
index 6e16060834b..ae0dcc931b4 100644
--- a/drivers/net/wireless/intel/ipw2x00/libipw_tx.c
+++ b/drivers/net/wireless/intel/ipw2x00/libipw_tx.c
@@ -495,10 +495,13 @@ netdev_tx_t libipw_xmit(struct sk_buff *skb, struct net_device *dev)
 	dev_kfree_skb_any(skb);
 
 	if (txb) {
-		netdev_tx_t ret = (*ieee->hard_start_xmit)(txb, dev, priority);
+		int payload_size = txb->payload_size;
+		netdev_tx_t ret;
+
+		ret = (*ieee->hard_start_xmit)(txb, dev, priority);
 		if (ret == NETDEV_TX_OK) {
 			dev->stats.tx_packets++;
-			dev->stats.tx_bytes += txb->payload_size;
+			dev->stats.tx_bytes += payload_size;
 			return NETDEV_TX_OK;
 		}
 
-- 
2.55.0

