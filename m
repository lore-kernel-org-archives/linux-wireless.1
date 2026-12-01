Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115707;
	b=vWJvrDGJcXlhdPcbcepd7j1OQXln+iADU0qaL2bfJ92/5cdw16f3e1ggW6rcq5TRyeLl
	 zbI+Ccfzh9M+j9yu4UeBgan7PK1ZbHrawz/XIhB/7Zx8Aiql+jbsxwkJFz0vK6UR3MfTE
	 WOCWk2GHmvRLB58Mf3Y2Q+5rHEu8rdNlTTBvf4WqlrDHcgCHUb93QfydDJ5Ug8bjJSbET
	 WByTXoROKCpW7oaHiUzOZXR5M6QGqmr7YX8uKOvhHOdcgjWZ6aYzXd9F6oj8VKOrkTNIn
	 FeF1bX4P3YZOTgpXC5Bs4FVgYejJnKGSNhbjCjTX5my4iYQ+HV0RN2OJQgMzyEbR+Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=10aHAurGN06rdiJQ7V00wNY18UA0D7p3HDVyzdnhNmY=;
	b=KDLCk54aKPjcZBbwVrHzcjvOS3BaOwNZv1KJU2t+B8efCn8Hgb3Mgq8xIez4Mc/1m3G2
	 Yk1dgeAO3ak8oOekv9pEn+F1xhDgwLR9E8aMVpoLaiVbUVQy8Gp2VuKzx572h8H5jAFCG
	 Sk+9aHO47WksdJ7CInRTgSRPgoaFxERMusTr/Z+tI1Dlv8QmJ94gqEA6TSxxQY6DZf0iH
	 d2dsnFlZjJ5ZVz6eQ+yGMO3Kub8fD6zAQtwHrsSLgheWKee9zAOPV6w7PTS3WA259QlAK
	 uMKxoXPQEXH4O9y0v06YtsHveOozMwAXFmKNBS0KMqgPvBOYRpkJmE6fabGwW3WQQqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfTcnYBS;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BDC606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81BDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfTcnYBS
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5685524eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115706; x=1796720506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=10aHAurGN06rdiJQ7V00wNY18UA0D7p3HDVyzdnhNmY=;
        b=rfTcnYBS+0BDBRp6IizFSRjflpqwvFfpQ0N0A94/Vgbh8l7lc9AqoML/BQebKAjjhY
         Avc0oLlDXhFsn3RBxIYow0JdJ1qsvBwzKo6uDKt5J42LICM2knmxV0HfoCk8Gld9SOg/
         uQ0HRY3mcot5kgXSamf00iDzwR8SdxgiG6w/2CY+/Nh2KdpeNE5zRzlqBsysY7OwByLG
         Mbu0PNW0AbTazvwdeaYRCiHu3+NatJh5fOz/3thtYoK9HUBAU1L2oEi66WeDc8YdLuVH
         BxeMm37htRbKq3KXnBvb6bq6rkiDD1MXz5ID7BWMAJVIRV+S6zMQSBB7tNfGKiEvNTmx
         af7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115706; x=1796720506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=10aHAurGN06rdiJQ7V00wNY18UA0D7p3HDVyzdnhNmY=;
        b=hjeFU2wt+nB0L6uCZA4ddo9Tn4tLa/a9xnMxAJ2QOEZjl/E0njZfYiL13UmeqN3yVs
         cmeK+Bx9y5vFSifd6jFHSXqw0WYGvJEfAuJnrmy5+kFeVqYacleLSKDl0DPcmfYIaLSz
         GgOSffFSF5oIXp48nUdwUOA4zdf/US+HacsvbwOPRCd74z6BLB+cuA8uhctNh+yq8iuW
         /eBTp8P/PL2Ryct8HGCOksHchVoeHobdiAkX8LFYouHJBigi4G94f6bF/ZxTLGdL/SvS
         tqxVn3RWLehuwp5MsWq7vrtI+JCCzx0OW4mvhqSxzzqMFNdpcyWpqKwqdBSDgLsyRbVc
         e3EA==
X-Gm-Message-State: APuU4Z+3y6gUajPwW+NxkgPV3f6CWmed4UG1Piw8Re4T8MkgoEte94lL
	rnBqxRB5RLn/L+G8/4qMnibRfhB6rgTtt5FCZ/rYYX6eKfdwrhy4n+kpj5+lvA==
X-Gm-Gg: AZFdTZc+3bR5dcVPopajeURmrXYjJG2InCQ4xotjdpNorbkEesUACQ+T88x/hVwd/yB
	VyuiDdHUd/IwQy0hPmj2lMAAuNyaYdNf1WMmpcCSRCyShRe86zj7d2XeeRlmrEoq68BQkbt2cCp
	ixK2H88neN9IZ9ufEvjLRFZ4GL8/4I209iAnEPfPR2V4XwtWnmHvfOA5RNX77/IxfVyQkFGboE1
	cIeoeOqx/UchZFBsZoOhbax/AdgCjPA3TSFnUcLkug0h9fRT+lWDZpXOasSo8IWWaw4eDHzXm3+
	CfuF/u8PSNd0OIzih4yUWGAjjZMSmbWe8KJaMKXgFnRIkV/sRCxPq1Z4P443HZVCZznz4IkR2QR
	vjxthjFpB3AIlx0kl2D6cMuVmRDgJry6ZCuvksRcZD1g7KU3HPqS7+kJols7vrb3hcYJSaTmDrl
	4y06R7269DrmGplL/TWkMOt7Qpu8GNjX7/DBcum3iG5/IaoCO9fPtujMF9iL4pi+llybnsb5eJS
	LKzIikbEZ4zJtuYGauNO3tB77PLBUyLZi6ETxzPqnf5sB1rg0GnZaJiN9O6ehpst/NFgGaZkvTn
	++T4I0MmRSD+dA28iQiM9gYpiXquPJ2Kj3btReJvF+ClkYODRdlBBeylEsleCxR8W8yDw4kScII
	=
X-Received: by 2002:a05:7300:8811:b0:386:d86d:d445 with SMTP id 5a478bee46e88-386d86dd49amr23384694eec.36.1796115706328;
        Tue, 01 Dec 2026 01:01:46 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm73973147eec.9.2026.12.01.01.01.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:01:45 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next 2/4] wifi: rtw89: pci: validate hardware index of BD ring
Date: Tue,  1 Dec 2026 17:01:36 +0800
Message-Id: <20261201090138.3652600-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201090138.3652600-1-maoyixie.tju@gmail.com>
References: <20261201090138.3652600-1-maoyixie.tju@gmail.com>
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

The hardware index of a BD ring has 12 bits, but a ring has 256
entries. With an index of 512 or more (4095 for a read of 0xffffffff),
a failed release can leave the RX write pointer outside the ring. On
chips without rx_ring_eq_is_full, the next poll reads rx_ring->buf[]
out of bounds.

Ignore an index outside the ring.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: e3ec7017f6a2 ("rtw89: add Realtek 802.11ax driver")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/realtek/rtw89/pci.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/pci.c b/drivers/net/wireless/realtek/rtw89/pci.c
index daa3a978bd31..d0cd73ea04b7 100644
--- a/drivers/net/wireless/realtek/rtw89/pci.c
+++ b/drivers/net/wireless/realtek/rtw89/pci.c
@@ -70,6 +70,12 @@ static u32 rtw89_pci_dma_recalc(struct rtw89_dev *rtwdev,
 	len = bd_ring->len;
 
 	cur_rp = FIELD_GET(TXBD_HW_IDX_MASK, cur_idx);
+	if (unlikely(cur_rp >= len)) {
+		rtw89_debug(rtwdev, RTW89_DBG_UNEXP,
+			    "invalid BD ring idx=0x%08x, len=%u\n", cur_idx, len);
+		return 0;
+	}
+
 	if (tx) {
 		cnt = cur_rp >= rp ? cur_rp - rp : len - (rp - cur_rp);
 	} else {
-- 
2.34.1

