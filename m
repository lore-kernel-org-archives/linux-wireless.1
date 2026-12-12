Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052366;
	b=XUrBXKU/VLPv8DrDPG0AgyUshr1F+U862931bWpxB2VgBGrAc+vBQzasRR5rDnViV/ow
	 KBzSZN1FlZ0Zz9bNeWBLyvnMnp2ttMr+Jpxolp2I4IBzLHYNzHGhS9z5SbOwQ/QFGuOJu
	 yVVXSBpPVrXB7Kz+5JQP5Br9LDOugJp3ofpbG/l29xSJG6Dwf1Rn08O5eSAV6Ul3fynbD
	 fxWgeVosav+nvj4QHJsuqmgpWxxnmIFmC05fA26KKlsYJvmnGWdUnIeAwOKE77T3Ptf3o
	 cOp4JTvAIjcgXjNpOYCiYbbeDWf2ivwmgHTJkLiegZM9hnHKnFydx6PDjsAcGYF7Ncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/TvcucorhRZRZ4z/ErLXbVkTshJ4EPsgKKrgqNtiqv0=;
	b=jc3Ne2gMPIj+Bwj9qf2D+w4yqOUmhSEidOt9r1j7JyfwacOGUTmLDhx0MaVGSkF7Gmtw
	 7ttl1MzBzC71MWJQ/hjGkPXa98PmR6/axNRWK+Kx2rA3OYmX4mGgrF1BAS2iVUbN/DmUo
	 Hpb694Aplz43FtxNrZOYbKRzg88jHGZbPzi0mI8juSv3H3XctMeO7BYmb8PqRrkxpwB7X
	 7PFaxXwkgQaJ82bzqbOwdfLo2cVJy5p6EOB5HclVYQB5aq5LaqwUPNMf3cP5DE7+Sim+b
	 utnXOjRKRoVdQzy0VXQftAo3yKkO9CKZnTCfWoCvWhBZDvypwRk5lf+sALE1hYSYTWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLxuauEp;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D004606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 05:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D004606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLxuauEp
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e8f515955eso629962b3a.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 21:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797052365; x=1797657165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/TvcucorhRZRZ4z/ErLXbVkTshJ4EPsgKKrgqNtiqv0=;
        b=CLxuauEpC10DFBVj2BVFt+hef3XrdjRsZ/xqjrql5uqkaMf6ue1JWqyKZyxZls0b8y
         eSMHIW27/X+WjTyX/5MUhAcnst6cx7imoEVXciT7KfrMWF+ib8ZuKS0MhT5kaEGHL5aI
         ClyZPAgZlMt4TfxPztuQHwaXUvEVLpbxcYky4nRNWjSHC8bWKI5WSXlQDaCiwaQZiN+l
         HwmAQ31bK69lpVEAH3imrsskWj2AnD7f+awQmI8Y0lzp846saIoWGq7VLo5K2pgf34yq
         +Kx6WUyZQvoEcpRWwoDDv60D+nQhhzeqvIsM8PqMoS3m84VYR2Jf0Bl7YbvRNGZJkMVm
         3mpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797052365; x=1797657165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TvcucorhRZRZ4z/ErLXbVkTshJ4EPsgKKrgqNtiqv0=;
        b=LCvflmH1sH4lxbsZvh3zy9rq0dVYEcYnMEWi0+AJEw0KVeo5Vd1NkwONQP8KLAIRfL
         MAkig+wdVyEQACYBnjtRDmrJJw0oxVm9iPUJKdEYdtqGa9cw/56whE8+HAYZ8xjXJoJP
         IibTMtlV/hE+369uM2I9q+YaJbcCgwyzpHqC9l68Tj4vreHVUvLttT/ay20UPSeFIurP
         hBvjXj/ge049A+0f8zfoyyZ0yY8bWwVdPLJLoPbXAzGXcUUc1R7XWAI9kWF7AJippxTe
         oJM6Ynrr+P7hvWaf4UN3HhvNpRP/4/Uz0foh67srtCUdwPn42PNXyFv7AAcGupzbo4K6
         Z89w==
X-Gm-Message-State: AB4q+uFqVpUuKfTR+iSfj3+vHF+KBe8I0uEe31Swev3PlYjYOVLdKUVR
	tSL3s4svbrPjHTK2KCaC7yPdAd46lZAxCJ21xW3kQmLU4MKMDhNEyBRm6T6P6g==
X-Gm-Gg: AZFdTZetHLsKN2Z0Zok+5iukdtTMEkY7hZO9C6OUVGpXBaTaRZki3H+2IdhIbYeWaHc
	kijX/W1u4nG0caGEM/Q7Az13qAnlyui/mlteQMyJRwMZZJbOWcCmCvSQ0qAgQHQ899jIxwpbIIF
	QL5Gcqcrl+/HKVIxYy/04o4NlLme8BjYqWbWMw3CK+Qm7a07tOjl+I3JokcodtpFCVONIq3hs3Y
	ifkhWMPaR4FbYlQ9lKxDITIn83sNsP7jqi+3GMsMY0KXxT35029FgGWAZ1kWGgy1Ed8TK7I/C7o
	/VzY/p/Qxb7YH3ZQsNr5AnU8WYItzRYwo0NlG7g8y+19Y0Ichk8LBK/E6a9bqkrzm5Nk98TSffw
	jwYSQc0jsOwFH7beG1iF/n7WNlL1YPc+ak7BjdU6On2IgPFvyrQcX5TMwcei5aLRtbAsxTKDBNd
	5zyViqIq3/Y5u3n4PIfbe4XdNWc+RkZhh5Xh2Vq2gEk8hg6RfPIRFsC++CrKh7iP/bGHSUELEkH
	o0K1k+Kjb5DXj5lgx8joCkHWMhNeTsARAsPDq0MuBlaKoy1x6PiW32oZHCEq72kL13zJU2IzrAf
	hSB3eluvWv12PqGCnWfSpm4ye1wM7jw/PGte17P3g4hTFOELMTpCZ6uAoJQCxQ4=
X-Received: by 2002:a05:6a00:9090:b0:8e3:d19b:c857 with SMTP id d2e1a72fcca58-8e9861419e9mr668584b3a.58.1797052364526;
        Fri, 11 Dec 2026 21:12:44 -0800 (PST)
Received: from sptrodon1.localdomain ([45.44.110.208])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a2347sm3125594b3a.15.2026.12.11.21.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:12:44 -0800 (PST)
From: Quang Vinh Dang <dqvinh101@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: nl80211: allow one or no RSSI threshold on range-only drivers
Date: Fri, 11 Dec 2026 22:12:40 -0700
Message-ID: <20261212051240.159129-1-dqvinh101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In nl80211_set_cqm_rssi(), the else branch (n_thresholds <= 1) returns
-EOPNOTSUPP unless the driver implements set_cqm_rssi_config.

However, we also expect a single threshold to fall back to range later
in the code. This change allows a driver that implements range but not
single threshold to reach that later code.

Fixes: 7e7efdda6adb ("wifi: cfg80211: fix CQM for non-range use")

Signed-off-by: Quang Vinh Dang <dqvinh101@gmail.com>
---
 net/wireless/nl80211.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 1059c4aa539f..af9e444d1de6 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -15694,7 +15694,8 @@ static int nl80211_set_cqm_rssi(struct genl_info *info,
 		    !rdev->ops->set_cqm_rssi_range_config)
 			return -EOPNOTSUPP;
 	} else {
-		if (!rdev->ops->set_cqm_rssi_config)
+		if (!rdev->ops->set_cqm_rssi_config &&
+		    !rdev->ops->set_cqm_rssi_range_config)
 			return -EOPNOTSUPP;
 	}
 
-- 
2.56.1

