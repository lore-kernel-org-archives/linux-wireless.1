Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116344;
	b=OHseV0nCtwa6E9uWi4HXKsL2toQrJ3fDrKWuLXEADRT/z5rYATYwgaIeytWZBqXjAy3R
	 uDA6nKv9O7OcvHaUJfeKHrbLVu+9X+1iu3gCmGNMXMqN9HKs3VmwsRvDvsaJVOpdY1SkW
	 AYNQPR/LfGbnZ6oZx8ITGO1ywCNBX2LJudI3bfdvTBPzZapVlQ0cAw93a3Fr8QdDvIEXV
	 0g/1/HisOhIsVMn2eYFh9b7zcAXL84Ol793/3Wjsacpt81mTHTMwhJkfjEg8cjv69m9BF
	 yySxeqyuIKc5IaehNXipNdQjgIfsjQ3SvtZUM1FHmpR2hUJk+myZWnP904ip+nku+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PY+CUnIPms1vJrHQ4yBEQUONfwaTel5OQjLZ2zb4sU0=;
	b=2W7rRc5nrKTnyd0GOrN8/IjfCOAb5XVUyniAetWPXjguN/xxpticsi00bX2bAAER2Gcp
	 NWOoY5lilrvhrjVbamOb9/ncsUVtWHQvfUyKFjuoqF+Aw3seW/PDVJJc98oYoX65HxXC5
	 xQx9E/B88VdF1J/gUYI0BRRsdq4N7IHQnB+kcCjRZxiosqYLnIyRJNfZxMXjsovCUNM0g
	 8IREYnF+d8cXbjmjsmstECOkJGZPAyY7dZbKjixpKglmPStBA0SbRepFa8pWo+8ebe6/8
	 KhB+nMmtGUyptgEq9WdMbYIRbF+PpeaDs93JAs7xBmZPp721QdC/w4ezCWfohmQVs8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RD8/p/v8";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC35606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC35606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RD8/p/v8
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c71feeeaso8805730eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116343; x=1796721143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PY+CUnIPms1vJrHQ4yBEQUONfwaTel5OQjLZ2zb4sU0=;
        b=RD8/p/v84HtAxGxFFHhy3LJPrtM+gYQsqj2QkIkZ5pL/H0H/HmV4IMmOrf/O8Xc446
         Ge0m0uC457dJRI9i9i7Nr/E7Y6l5ZWdq9qT80+xIub+K50wCo18WuCJm/6EPjF+Z3Dd3
         d+HyMbOkAjgGU3YwB+UYn+cE12h6NqdgAWYGJj61/+pVtjlhb0/nSlCDWm5ErgsaIuP7
         cGO6g4SAUog1zu8DSVdyAqOfiGrG8DcZpeU+6akPCG101A2h3XleeHL+KS04GMDwv1xN
         I2pMR3/55OEm+HzIDLFvzSog+WytehLmRZZwiFkrY15TTHF6zstFStWEEKWF5GyvP0SP
         zjBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116343; x=1796721143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PY+CUnIPms1vJrHQ4yBEQUONfwaTel5OQjLZ2zb4sU0=;
        b=0LiuFw063S7vWUdIWPQ5dRtgws9f5xmj70Q5Sumy4bHxYSiKqwY9FPNW2xrsBfP2K6
         cWQ+WVmSiHVthH26ktMX5zsPNAhVrKXR+zYY7Kkbbe1ddLnhX93wqlxDg8xxtT1gSs2R
         EN+ciiPqHkQU1rZHOMFt2y+EB3dO+Vzx49NfXoB7XHbVBenvxKtzCEDgKowdInKgHSU0
         VAkt1uQDTTmwJCBeM7whCs1bpbbv1t0gUPBV0AvHVU5gaXISWaOCRlKii1xMbzpTM5Ti
         W3eji8CyA1AHx6IwGOJY9WrC1p3qUqxi2OmVKbOYLz+seAZIeMj5/5fKCEquAM5MSLyC
         9eJw==
X-Gm-Message-State: APuU4Z9/mu1JxZgEFraJSz3LcEl06iyKQg5tvy3DcEMas+GWFCgH4Bk3
	/iHBiXa7ghsn4ALA3+cf839NBbwh127OzgGnXwik2VrW0J2LvgjgkD1o
X-Gm-Gg: AZFdTZcTorpoagLwjXCGvigPyfkU1V0LhX0e7QpTs0IetN9gkmA2PDlvft03KFjBmhZ
	Du7qvUPO7g4bFcJE97In5tgnqvRfHn2WsfV3ZB1Gsu27/h2MN6Q6QsWQjRywY07v7Uki82Kr632
	OoPvc+qtJKURyqCfV02m3wBL42cUmbvlTfzh5Hn+GEq/SCB+nrm6icitgDYOyxrvkrym7jWV5wV
	NOxuD0NGDdrcGIM2aud2aZaZRW7VIu6C97yWf/thetT303Rk0/EAAfJ+Fs2RQrhOT14ny+IDZVK
	ZoObYPWnWsNy6QmfJSuth0cG6cuP+pMAN07x6DYC0L24ve5ZbIn5GY19Pjgp3z7WjA1gng+aB13
	IXd7qZfIvSfXR8fH6uSh2Uf1XQSFfMLVy53lSxJgU9rw0QIX+ZQV7LHN5/J1tnYFYMZDuudEBGq
	4SVd98rq2HF6bdwxforjwZ2lqX5l7IdVymq6sijsAgKe9sU7aMuWHV3uxtylvZu0vlLf5mbQklp
	gfBXQ5R2oHUZ0blHVYkGlFAQkDtEr5CNmB1jhoZjj/L7nFHJJHFexxu2MxJw1IVFHpJaO29c4Gv
	vpqsh79mjk0BZknWSdy8Nc/By7QQJNiBFk3QECy19/W3ZndvsNkEjw==
X-Received: by 2002:a05:7301:7110:b0:383:b90a:3535 with SMTP id 5a478bee46e88-386a0ab67c8mr29779129eec.24.1796116343310;
        Tue, 01 Dec 2026 01:12:23 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm107323886eec.28.2026.12.01.01.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:12:22 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: [PATCH wireless 2/2] wifi: brcmfmac: msgbuf: reject an out-of-range D2H ring write index
Date: Tue,  1 Dec 2026 17:12:15 +0800
Message-Id: <20261201091215.3661018-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
References: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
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

brcmf_commonring_get_read_ptr() takes the write index of a D2H ring from
the device without a check against the ring depth. A larger index makes
brcmf_msgbuf_process_rx() parse items past the end of the ring buffer.
An index equal to the depth makes it walk the ring again and again.

Reject an index at or above the depth and report no new items.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 .../net/wireless/broadcom/brcm80211/brcmfmac/commonring.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
index e44236cb210e..aec2ba2f7c52 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
@@ -10,6 +10,7 @@
 #include <brcmu_wifi.h>
 
 #include "core.h"
+#include "debug.h"
 #include "commonring.h"
 
 void brcmf_commonring_register_cb(struct brcmf_commonring *commonring,
@@ -210,6 +211,13 @@ void *brcmf_commonring_get_read_ptr(struct brcmf_commonring *commonring,
 	if (commonring->cr_update_wptr)
 		commonring->cr_update_wptr(commonring->cr_ctx);
 
+	if (commonring->w_ptr >= commonring->depth) {
+		brcmf_err("invalid w_ptr %u (depth %u)\n", commonring->w_ptr,
+			  commonring->depth);
+		*n_items = 0;
+		return NULL;
+	}
+
 	*n_items = (commonring->w_ptr >= commonring->r_ptr) ?
 				(commonring->w_ptr - commonring->r_ptr) :
 				(commonring->depth - commonring->r_ptr);
-- 
2.34.1

