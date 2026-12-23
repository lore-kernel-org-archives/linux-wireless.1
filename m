Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028484;
	b=yNmJVazZ7Rdp4GHckGZUTPHEOo/JB/K+UoVnovU7ZyBOGu44kqZ8kkKLMw/5JW+ljU6I
	 0fcNW7hbsv+QlfmtwRMLg/BFe2hrbimCcZHIiUet4/P5Jh/6CQDvo+1WZoDQ4oVw9jtpp
	 1eJ5DshfOlN3wN5rRWlAlsoriQQjTUU3e1EpBlTtTtoRkTU/yDptqK9COeppH63ZoUE7F
	 +4aTWEDD1qf1NgMOlYU6fJ8iffOEM7D5tneMX6TPGAvEly+f367GqLtn7rjU1p5+rdCjB
	 VU7HDJrpfXOQ6C81Dk2PBL8HxNzJj2KWKawgpRC2204i95qOTmevgvnYZ8YYxKbu4Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
	b=0ZALGbc9KTzRMg7gYoSMUyLA4YEOtm9u4jspwJM/92ETsdE07UG2SfgH5dF5gI1apflJ
	 mxxQ6JlGrmLrK7hsEYQOYjEYe3MhSiaVliw2MtZTB6mWe86l8SUJaWQem3VSYspY3QY13
	 WEfs/HBdoFY0HoH7rx67FEVLg9x+204VYSV2pjKah99U8VPUN4tWht8spYZazWcLDj1tF
	 Ecw0vEiWxPW0BHGWx89YyjReFMIvxHXsbvrX4/qqsymlDnrlkY4F0R4eC3PiNaGOpdKQl
	 SgAQIjmAeNHWTas4nO4+sjV+RaXhqCktOR8aR3EZny7IOmlMgaINI7kKdTpXg0PMh3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=opEZASCg;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E85F606A680
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E85F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=opEZASCg
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598e30a5a8so269269366b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028482; x=1798633282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
        b=opEZASCgqtQkxwQH43GUa5Xri+UgXzS8dBNnyiO1eGvIvgY//p/2gEkrz8q0a7qGyB
         f2ak5Atm0JoLm8VoQATDBiF5Wy/fk0gSKIv9E9zSyJpWOU7Yzn/jIVZBMPxWp3kIY6f6
         UfZWqboK3OknR58IT+wteRR/yqiSV7XalzC1o635sgENsEVNwMNgwG9j+q6Fclr1jF8E
         vCEtiMSgtCjslnj12/B8wIlyUT8gMppozxBTJLSaxamHyo+KKHDkKsIaYd34x8lSaFUh
         mhq98aCYH3m04aMlR/IPH/TjuU7iXGp4py64UJp5Q27deCIvcG0t9aDBO8xr8O+7+B/A
         ojwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028482; x=1798633282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
        b=f7kUT1FKZ5Pz4kNLr3JVo9Uh07tbINI0qSeXPUcn+024uOlpdu09Ak75l5bN7uxYxL
         0l4YZiGfl2RbJVHQwRckJ2rDv0d1O8xujiipPPmCPXOaLMIkitaXm027RV9zn/nWITBz
         s9VBiMXHpUkYros6iV4477M5MADbIYgNXyPejL/O1O5cuGFExnu3kKIMJXzAcJQrno4Q
         ada7ABKdapq2LsDvV8MXyqPwGGRVfPXi5dAKKMwbN71KufHyIL2jDpmGwS2YywRPRopj
         4Wsp7unoMj+monsPyJ1tC7io6FOPEUbJzUVwGVLTNSi0Q8SiEar6MlLaLEUI0q4MqO6O
         +XUQ==
X-Gm-Message-State: AB4q+uF6UbTfMmnEeyMsvc4/bp5i27jfeA01ru7c4a2HZ0XwFxTMS0P3
	tFo6PVx66ABUF4bEytm9vVY0Xl09uj8eTU/2MVoDOu4UIwMdYwTLFLORDLE4t7AEqw==
X-Gm-Gg: AZFdTZdGom3B0lWkdWVaOGL5fcX3F5bK1fbFOhYR5cC9/045ij7ngyQfFDvvwWnltS5
	o30ETWWaHbsdLQOdHmHJqJJozKX2OzkZKOUH+JjbbOS2M2eeiVBx2tSpX88tf4EhWK++MwtjmtG
	VicsNe++6meue0sgU5mt+psUhtF4lgGbMsE6N6y8IvXT3ghGHZqk13Yf6BXANypVpxF9yk8qdfn
	mFfQyfo3HfyjJPhOcx0ASLGahpbDRJ1Vg7QguWBxcucrEZmQrV9jmnf7BRZxNWuttUIfY07M4Nt
	Xa0QI4io/a6slpX8K0J0GuARNpUJidc1bAF7DBGlbQL7o1h++rkLYgm1JI4K8lJ0er3BEDm8eQz
	nOIscNJKKZq/c8IGzVNwnC6g18MX7Bv0czZ1ipfIbuEEzVChlWvLcojMxLVOPa221Ql62JnolfA
	lDz3c6mAPhoSiOdU81n3lDJf4D4TuAeaCDjdjHB14qHZny5LtS8EpsWQJFq6PMEyKDYNEwr6hpF
	XNpLadhnc66Tiu5BoCA9BuRf46+d5wRyF6qAOmcVTNZxtMbeZ0Ow7mUZqvVVc6rawngjub802re
	EKzAqeyqmyA9OeKn43BIlPhB6l9rvdlA3QCrIWF3EXaVWVWnx0vo5JmGprtfTGUiVZzClXukPsz
	QLV9IYWQXCUMDafK+Ff23s2t5lj18pVNqUBR84SowoFkrcdEvlmEsW/KS1junZlNzAkh0uK/mk+
	mvyYhawQ++2h3dzk2YSROCYuVX5AqNiKQZbCh34e3MWF0Y5He7Zj8EM6hCRGpKCLMHdxJGrTBSF
	gBhA2EBrM3V9YG71llM2drvDJnIExmppNX7b58idSqxoAYQ2jGQ2Tj9dZFg8w5f1S76q8G3YqnA
	MmCTG/qCcLFmDllFp9uMyDozwL8145tpHiZ8kbZAMRn4FdYE98QWZ0U=
X-Received: by 2002:a17:907:608d:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c59ea80edadmr329916766b.27.1798028481996;
        Wed, 23 Dec 2026 04:21:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:21 -0800 (PST)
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
Subject: [PATCH ath-next 4/7] wifi: ath12k: register the cooling devices without hwmon
Date: Wed, 23 Dec 2026 13:21:12 +0100
Message-ID: <9eb6225b9d454362d9b267fb2313f02ebf50e568.1798010044.git.julius@bairaktaris.de>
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

ath12k_thermal_register() returns before it does anything when the hwmon
core is not reachable, for example with a built-in ath12k and hwmon as a
module. The function also registers the cooling devices, which do not need
hwmon. Without them the thermal framework cannot throttle the radios.

Skip only the hwmon sensors.

Fixes: e12d2d3983ac ("wifi: ath12k: add thermal cooling device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/thermal.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/thermal.c b/drivers/net/wireless/ath/ath12k/thermal.c
index 97fc49c40ac15..55799afbc0769 100644
--- a/drivers/net/wireless/ath/ath12k/thermal.c
+++ b/drivers/net/wireless/ath/ath12k/thermal.c
@@ -229,6 +229,9 @@ static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 		goto unregister_cdev;
 	}
 
+	if (!IS_REACHABLE(CONFIG_HWMON))
+		return 0;
+
 	ar->thermal.hwmon_dev =
 		hwmon_device_register_with_groups(&ar->ah->hw->wiphy->dev,
 						  "ath12k_hwmon", ar,
@@ -260,8 +263,10 @@ static void ath12k_thermal_cleanup_radio(struct ath12k_base *ab, int i)
 	if (!ar)
 		return;
 
-	hwmon_device_unregister(ar->thermal.hwmon_dev);
-	ar->thermal.hwmon_dev = NULL;
+	if (IS_REACHABLE(CONFIG_HWMON)) {
+		hwmon_device_unregister(ar->thermal.hwmon_dev);
+		ar->thermal.hwmon_dev = NULL;
+	}
 
 	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
 		  ar->hw_link_id);
@@ -275,9 +280,6 @@ int ath12k_thermal_register(struct ath12k_base *ab)
 {
 	int i, ret;
 
-	if (!IS_REACHABLE(CONFIG_HWMON))
-		return 0;
-
 	for (i = 0; i < ab->num_radios; i++) {
 		ret = ath12k_thermal_setup_radio(ab, i);
 		if (ret)
@@ -296,9 +298,6 @@ void ath12k_thermal_unregister(struct ath12k_base *ab)
 {
 	int i;
 
-	if (!IS_REACHABLE(CONFIG_HWMON))
-		return;
-
 	for (i = 0; i < ab->num_radios; i++)
 		ath12k_thermal_cleanup_radio(ab, i);
 }
-- 
2.53.0

