Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050538;
	b=xm40lXTQQg4LN811QDiyX5lGFH4T3gV2iVUKnagOex24JNBb3CuWzudW98Vh3uUCsG2f
	 JmBCQkJGFsLBcqyAA7TrR7BIoFY9SiyeP9v9fEppFxSYmyKUXcnIKYxOJkPH5f2rn/xbn
	 wQf3k4DxCQZZ5r8baP30BI38dgsl3BYyUGqj/27EAesjaMDrnmN0IEImGCQop1hi7fmMv
	 4mFWmIPz7HmwcuA8IJBSMtDma53Z7V+mWI5Svr8WVNKUsjWJtMGa7JJCIEWHp2xH3Nbp8
	 Vy+TCNAz0GokhjN+28eRd5nzjqKzHLhF6MC/uiecFn3p9P8KfW5r3rsGQ1FH31e7SIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=b0CaCt65DGVvIwDn/0IqJqCPdcGBzdRr5AjzUi/j3SM=;
	b=rxwyklHSphkoOAXJKudzUcUq9b+TfYUy2FpRRN6MhWpOUI506zAW/DZAodYMNrJAmRvo
	 sLpRv6Q2PK8DSdwP9Ajee7VRPdGv/Pc0Ga+5SvlaXgQdAPXqAb/3bjePyMtD/cCO6PIqx
	 8rGNYtVRZ5a1ssfMHTTNPsWZPIXkRz3OYrdEfIwDEoRGFkcc7qReVdUO0aG8o/cQG3JF1
	 icR32Vms2CMLWXHCK5P5sU+MPYiPeKT53gZ4hvCvSY0ApyX9MS9MPzPRDKI15czmC1bTW
	 h0dm2Fh557nQmHi+1V3SvZkFINu9wUx5F5z5RwPWh3XPPiQfMTcBDvQ4JbENzbjF/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nl1mM9/K";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1F6606A332
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 14:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1F6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl1mM9/K
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491846221ffso9333685f8f.3
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 06:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050537; x=1796655337; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0CaCt65DGVvIwDn/0IqJqCPdcGBzdRr5AjzUi/j3SM=;
        b=nl1mM9/KpaGbC6p5oDXl6gqgLIMBfNMFPRmQ611/MODkKChqiYxJ0mn3whEM3a8ImU
         x0SFKKsK4ZuPypMiHO3A2PCU4wgYBHri8/13fZWCyJn8/ioQ9VqGnvAViELbrn0eKvkT
         OPlsUC88G4YtROJDk7RAxg5BPmxj7SZC9wsKnA31CQqzLDINem16tzeLCla9wwmV5m3E
         xqpJtykiPbIJxxmo0pI+6rvvde1aLkEdHQRcBDViq00DG6OWv0y+U5EVfkMbrwViR6GO
         XFkWAN+SrLRNL0siEBHqR6lguI+3hzVH5MRczXbS0wtsYdX9pikzgVu/elVmxs1olqJt
         8mKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050537; x=1796655337;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b0CaCt65DGVvIwDn/0IqJqCPdcGBzdRr5AjzUi/j3SM=;
        b=GQtse5XLTazwXNYoKwwGDkyXv60VZR7KGji8jqkAZJg18jPr+iHe+Q21gUfP/jbLyL
         s3AAkWIUoBbjiDP58e+kCBCznDtdOf2Zx2BJAra9kw1PRM+dKy9VKnYDMCKxdj4J9NsY
         qRP4jPGVY606wTMvR7xoiPxuPxdXcP9WuQ8zx+66rGx3e/YrmXtF3PwJMkFmFrTBeYjo
         PHalU3ax+BAUtAFq3FTYvvUj/LFmZQhjJVY3mrTNwRPuj+UhkQaIDY9AXlP0EsETZ61R
         PN6496I5Qcia/Is2fn8ttS77kxJhJFlHZ5xgymtLPfH8170pyMtqfR4D3lQRFRdDbX6F
         sI1Q==
X-Gm-Message-State: APuU4Z9EHffjBU+R076mssz31gIU3vXTAmomIalaZ/m451dU2SMzZ2gC
	cXgWDbpfGrTtfIlkJbQdC4kT+CWp25w4uU+Nnpj9iko05nl4xS1GeoMKI4TGag==
X-Gm-Gg: AZFdTZftCj6yV4iEGv9+bHcz2+9iJ08z16gNnWOf+6yWhVNlxoj+HyP+EdBJItkSJFp
	MW5SGADRAuSTNSZxoUYYYf2rH2o+Hfej5qWZeYAanhP2iJ3z7I7A1Ny2+pglEi+rK3OyNj6jaLD
	mHGHucAQM4k3c3IxNZRPjd7fA82Uf7oQy9aSjb+Gs6olae63urGR3ZcBcDZjuu2WqOMiNn0gPcI
	O/Ga3XVfZvsQCJTB5tkYY+5LMhx7fx07iI2XuEw4+Rluzy96SXoEuUpfzq1LKe2rojNLdwE/3kD
	rPGG0MxdlBOFUO9tcA6Pq5zeru5ivQ7zR1BW8+Ec2rs7zldm2QWDltMPTyhdHJKk5ys4a4OQePM
	aZh9Si1F6l6QOZzobusF/xMkcuqmYRkPSSkb+6JTaBIUBf9yuXIjji7L8wMgdXlRzn7Igg17HvV
	cYZTBkp9AUDmpRAxUQdKZIagtxHwyWHxnpYr+K18/n81JdhL9ESduG30peVjZyS8SQ8lIB26ec7
	iJ78Lfs26emQR5XxjZgAag9Ym3CelQRKJG2RpgiBegvw3mwkBLUDG7DUGP0GqTGnVJsvu6BtOwY
	b2GdmhyS+ZsVsm5bWWIP2IYxSyr9aVzNaIoUDDUWST6c6TDtKNHTIBa4SoHye+XHYbrf47pr+ib
	S5CAnFg7svTiXTn9CmdSp6i6XwjyNF4cEbdybaqBwMFTglN/oCg==
X-Received: by 2002:a05:6000:290b:b0:4b7:8363:682 with SMTP id ffacd0b85a97d-4b7836306d3mr43036715f8f.16.1796050536474;
        Mon, 30 Nov 2026 06:55:36 -0800 (PST)
Received: from [127.0.1.1] (freebox.vlq16.iliad.fr. [213.36.7.13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm65091355f8f.42.2026.11.30.06.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:55:36 -0800 (PST)
From: Nicolas Escande <nico.escande@gmail.com>
Date: Mon, 30 Nov 2026 15:55:05 +0100
Subject: [PATCH ath-next 2/2] wifi: ath10k: lower temperature read timeout
 value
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
Message-Id: <20261130-ath10k-thermal-v1-2-e6c41c772b6c@gmail.com>
References: <20261130-ath10k-thermal-v1-0-e6c41c772b6c@gmail.com>
In-Reply-To: <20261130-ath10k-thermal-v1-0-e6c41c772b6c@gmail.com>
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, effeffe99@gmail.com
X-Mailer: b4 0.15.2

ATH10K_THERMAL_SYNC_TIMEOUT_HZ is currently 5s. That is an awfully long
time to hold a lock. Some firmware never responds, and some only fails
sporadically. Tests showed an average read time of 90us to 200us on
QCA9984, QCA9888 and QCA9886. Set the timeout to 100ms. This is still
far above any nominal read time.

Tested-on: QCA9984 hw1.0 PCI 10.4-3.10-00047
Tested-on: QCA9888 hw2.0 PCI 10.4-3.10-00076

Signed-off-by: Nicolas Escande <nico.escande@gmail.com>
---
 drivers/net/wireless/ath/ath10k/thermal.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/thermal.h b/drivers/net/wireless/ath/ath10k/thermal.h
index c25795307363..d80f1a77dd52 100644
--- a/drivers/net/wireless/ath/ath10k/thermal.h
+++ b/drivers/net/wireless/ath/ath10k/thermal.h
@@ -9,7 +9,7 @@
 #define ATH10K_QUIET_PERIOD_MIN         25
 #define ATH10K_QUIET_START_OFFSET       10
 #define ATH10K_HWMON_NAME_LEN           15
-#define ATH10K_THERMAL_SYNC_TIMEOUT_HZ (5 * HZ)
+#define ATH10K_THERMAL_SYNC_TIMEOUT_HZ msecs_to_jiffies(100)
 #define ATH10K_THERMAL_MAX_TIMEOUTS     3
 #define ATH10K_THERMAL_THROTTLE_MAX     100
 

-- 
2.56.1

