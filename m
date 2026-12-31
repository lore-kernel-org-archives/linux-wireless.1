Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748972;
	b=2sRKAGwoyQ8nj3W3HDyz4czI+AaaGDRoD6otFaJUFofk63V7VmYVF4zGl4SJuH+LKWUG
	 1iMQfsSwOHkaAnsBBmSoVfbZaKMIWJSgDB1h/bnnAWIfJMdE3jrNNH3oUn3al35H0wxGT
	 PIxoynmyxchl1ezvUUoRkHv8MEDNp0odnk+GbZC6zC+9eoXFSUfSn4gQ7FjXi9HRj7Wj5
	 GWnU33l95JStloZCbabdPmtxWTSRHknL5RG6M6ueGjj1t3DzaUQOq1ODFLdhBweaPIUAn
	 v5/mIYS0k2uuI4FN+7/UdUPPjTYrucJQSxzd0pcr02bsNdsZI7ADehF10/tBUAfk03w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nGtwzRDfy1A4zbMoA501HbKPMqUau0KlLWF0obyap+s=;
	b=ywpk9CYAY4mnxq7lj9o3zK7z1m4NNmCrX7AT/zxmUMgjGt80mlgjBjXno0H7is3ETL4Z
	 mIboOOxeFArTKpOL77vtMGJHuN0M6/0mgsXMxJL+HAYQHNG+nZoIhTnsXi3mTWnW1F6nW
	 6CCLlMYMmygJ0llcRBSVOHc5Wt0jh2yvNmRpLaKNaempC6FZhJPqfDX2to0sNba5RDNwt
	 rv0T5f9EZOwlgiFbrTxtPq0KYRzXzaqsc3AdABtVb6FAxuHLhTE4AS1ylgGybXnhNQ0mb
	 Y1ulGvW1BH2FehC5DaARuecvcsDmlT3Zgm64KsQcLe3Lc2zt+g0JBjwZN5PsdVW2r5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTnsxi9Q;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECE0606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 20:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ECE0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTnsxi9Q
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa699ce1cso14226138eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 12:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748971; x=1799353771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGtwzRDfy1A4zbMoA501HbKPMqUau0KlLWF0obyap+s=;
        b=PTnsxi9Q8hqgJe5F9sHnDXgn2Kgntnx5R2EHcNsVIDxVrToWT0S7JNlhVelCzy2NZ0
         wXJI03Cs+ySsxmmYDpKqcSJX8pSuM3NLFgzAQTupbIqjAWSSCV4MRWUhFu2NjUi0c5SZ
         zTUs8oyDcBnF7jbYq+GYYcVrDIGWam/mIEvrB6BYRI6bFjkPlQHwwlVaOVwOv+TG7Qqm
         AdQbP39E6/oncMY83FSqsDPsNsDUWqyYq2P30t5/MnaiahGLc9O1n5sqJWYhtEpRKfIr
         C/l4842mOeAIpkreqMbUoEfo1rPcaiQQteqI5CKPusERjke8O1Gqh4JFMb3zqAytBsCv
         sWHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748971; x=1799353771;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGtwzRDfy1A4zbMoA501HbKPMqUau0KlLWF0obyap+s=;
        b=dfNSF/TVvsMIPCGsLCkQY3t4x71ngSj/6jGERO2VzdFC3prp/9oP2WqEmVmDImjqBS
         BHu5OyLbj9/VomLrO8wuLR68kCQqP4pd90gog19jUEWN3DN/TaDtppapIpJJ3eSBw4nU
         S3cb60xnMRbqNHaR8zM92fkPlBImAf/nv/01Bep/Gq1DPXD1h5j9/5Xcb121aR1rn1/q
         hpU4Dgb5U72CAdWFrt6mbkjk4ilzpHlk0qSdHROuKrqeLpjtOV2tNESRfwfr0CQP5qhw
         6IHDQeQciRH32KPJbJX+ZhBanT4jAz8bK904UN1S0Y+dVXIdDcgiW6AIfE3d4AMUv+L/
         HwZg==
X-Gm-Message-State: AB4q+uHec6UJz+0XWccRoPl1pER4xgzzYyytpZjKFhPaFO7NkPwIxFAy
	zGwtWLGrryRqhXRAR35w5Kw+mUfYi28M8GzFrBxBBMGedQnKItBxRSp3
X-Gm-Gg: AZFdTZefiP3VSHFqlShH/Na048HaNFpb/RQeCh18NZBnVFoCMkz46t9059JZzAD9Sjd
	zHqNbrSJQwrAnemGknlBOt5mgGs//PGjEqhBPKp5ZEGkQQOPOggsu/7GjdikdUUHy8SRcVAgpdq
	yb9PI821Ti4WIcyqssoTd4mwdj3LoBJA2eZhIS/PDdFxsOIh4GeowJc3vprEySZWdc90uYx8Rhx
	A5vDtPAePXRuvoY0+U0QJm7xVoRWsSJSE8+Hd7qXp505wINUoXo1shGvsEG+EahGBePp9v8FtXK
	gpeabExQIgrPG1c3X3OFzq9DBtACUautfE79YZaAEbAUz34ARIYG8RsSmo0rpDYiNC/QNfzWO+o
	7x6sscNKHbzWsUD3xtynz+oaH6UAPiuU0ghAYYObGuWpzz5d9eZJ/AQ2Z69NGpqTBRw7Qn4dk/m
	hVFmRRrQjIua/108Smb49d/uVQ8jHUHS77iQvFqb5bxJQM7U5Apsg9oJuuTKTfvtGQxXBjZXLVq
	HdAk6o/vqu4+6F9ip+XYQuMpSbZsTPHD51MaryeXBOjb7mYngZ3e7oJrSaZvqr50hxhk/BnaTYS
	cxdoXED2AqAcgWwqKR/cIY8kf1zx24hdlrh+
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr42275504eec.11.1798748970554;
        Thu, 31 Dec 2026 12:29:30 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm50236763eec.17.2026.12.31.12.29.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:30 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Stanislav Yakovlev <stas.yakovlev@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ipw2100: fix sysfs remove vs rf_kill deadlock
Date: Fri,  1 Jan 2027 04:29:26 +0800
Message-ID: <20261231202926.3226037-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ipw2100_pci_remove_one() holds action_mutex while calling
sysfs_remove_group(), which waits for active sysfs callbacks to drain.
A concurrent rf_kill_store() holds the sysfs active reference and then
takes action_mutex in ipw_radio_kill_sw(), producing an AB-BA deadlock
between sysfs removal and the rf_kill writer.

Remove the sysfs group before taking action_mutex so active rf_kill
writers can complete and release their kernfs reference before the
remove path acquires the mutex.

Fixes: 2c86c275015c ("Add ipw2100 wireless driver.")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wireless/intel/ipw2x00/ipw2100.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/ipw2x00/ipw2100.c b/drivers/net/wireless/intel/ipw2x00/ipw2100.c
index 43b4e43..c907028 100644
--- a/drivers/net/wireless/intel/ipw2x00/ipw2100.c
+++ b/drivers/net/wireless/intel/ipw2x00/ipw2100.c
@@ -6323,12 +6323,12 @@ static void ipw2100_pci_remove_one(struct pci_dev *pci_dev)
 	struct ipw2100_priv *priv = pci_get_drvdata(pci_dev);
 	struct net_device *dev = priv->net_dev;
 
+	sysfs_remove_group(&pci_dev->dev.kobj, &ipw2100_attribute_group);
+
 	mutex_lock(&priv->action_mutex);
 
 	priv->status &= ~STATUS_INITIALIZED;
 
-	sysfs_remove_group(&pci_dev->dev.kobj, &ipw2100_attribute_group);
-
 #ifdef CONFIG_PM
 	if (ipw2100_firmware.version)
 		ipw2100_release_firmware(priv, &ipw2100_firmware);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

