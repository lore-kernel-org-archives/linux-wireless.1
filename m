Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320258;
	b=uVIDqorZvq0EiC7Ch8t4VSKv84A/0ln9Ku0NFZs/8+H7E3gY3jSmYuadhfz2uJx5liGB
	 RFlV1PKREjrKQcB4uGOXPrBFDqBnWi8AnDS5odRBPStb8jCCabmYTg6Hvu98LQelJqdLR
	 Q/pIQyFxffVCubf/sODGjMCRtlaclHZMF8kM49bjBh+J5ikfmNxjaQ1yAIfq1dpVCLSKe
	 jgi4jODJy4cS7cWZ+brufAkDZPNj5cRjqpZGxF6k6PF0CLdq0uUtJFIivTtCsAYjK2qw1
	 lwEbze/vhDPK6EU8NFtiH8YrCWohyr0LsE5QIYAkmTkNwvIbVIoecnv3JX3Ny/ndtEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UIz/xp9AX92y4gsrm9DWWkdH9LkE1Xzxi6TabZaLih0=;
	b=lFY+Fh8awsq72gM6709ipmPVPy5kZJTTroa3FfGAwT8r9IvYWQLZnwAgLRvrGtZV6lAP
	 2iCTHPKaR8fajvqhg8+BHWbSlr/3COWTcbcW5TWk28ebSBQswYc51o19E5UfoXJw0KiXt
	 hq5B70AYwOH20b33/I2GUvsleOG2oFd8tBiljkks4lkg+C5xnoE0aykWTQQF3nZrCkNRe
	 JgpYIomYAqPPxeQ3zC+OWxdCCXd54a3MCvYSfJc3meJWlyofEbbO/akpvZJRfRPVxte4+
	 VR88jFjLlZo6pmY2NtA0ZsmOlCiPvHktO2QSvdl2GU/1/ooyjLf00BexgqzHlRGW9Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cM8WY2NU;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76372606A692
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 07:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76372606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cM8WY2NU
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso2302685e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 23:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797320256; x=1797925056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UIz/xp9AX92y4gsrm9DWWkdH9LkE1Xzxi6TabZaLih0=;
        b=cM8WY2NUzrOp8ZPoh4ndXNOKlZiCdrDLLnOuP2iBzC/knPHRJR/H+e5ts3lvdwm61n
         ISqFRWn1p9cRZItIrsfbJjeyfoH/hP6qwqK4OXXIFKr5LlMCOQUjQJNO5p0EKsx6bstO
         lbpWMXZRnJJlqugNYM2NEpQRTN/ukrZqgYa+RfTaNZ3o3eTVA4ba3v4uk3HkMU4jz/w0
         WZbTciWfp4ytYqx1crRxPnpHOAussUm8FwE8hvvTlSXpVeaaNTlEP/54tzFGri5AYkwE
         yUhADlA7+SOPnLiJHT9oK+fjo/AeWPXmesFEm/Ms4fPVG0RpWEO1bqRVv63I/SuE+SNd
         wzEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320256; x=1797925056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIz/xp9AX92y4gsrm9DWWkdH9LkE1Xzxi6TabZaLih0=;
        b=ZLELsC5Ey8l27I+9nOHlZQ6eyzuGxdyEAOAU4ncejwHCjRIG8RyTODF57cMjfR60+L
         4sx6A9w1TE853l2x2+73MNpHhEBSvgo61oLtjjpxUqPegolIKO/LB+UwM0cToMRKdVlF
         vEt7vMb9TtDkQobNpSgasZEuRY56S7mhsrqsBREHows1h0UlM0OtpVg2zGQqm34cu6Gp
         HDUtrpEQBie+nfmqffiwy4qom4RTQdSR8sXCNjDW2pWo7YAwdk2NuVv9mU0BdUS7F8yS
         c7Y+DtbgDrNSUao1UI4GrOXwAIJaoNBc7tXPIDMrXXz44DIYer5gqtI7HtRCU4gWX8cd
         WEiQ==
X-Forwarded-Encrypted: i=1; AL+hErHt3A6WcMmwubdv5RK4M2QgeiXh517hG/ELEKUPaylymXTlxXmmsht8gyp7FXroLTtJTJVxpkycr48df08ZDw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/hGJZvzqPrRBmzZcnrJu9+CaN1a3GqkssEcpWWMi2vAHphFQw
	KqDXSTD4k7A1kBpIIQN/0zos0kwb+0g9KzTtvxfPUHAKvZQexzVOJO0=
X-Gm-Gg: AZFdTZcLMa/TKSBNUE5/5330HkbNPuOfRWWHCkXc8Yhghdo23ugHdw0jqgoT5uEFUeX
	TbnC1FKM1bQxPYHXbVb+2OuxZ3RHX9iaDm/cdayN4b3J6nWb6bh+SKa00uOEjQsybdtwsUcZqkF
	YvmdqWOuoy7PRdIMYy3rVdGHlp2f6v/WNd21po66tRt8+10/FcXKHWAU5+OHa9JG571fcbaicXI
	hM2LF555mc72CtYQhA+NteAnfhU55QCSKscm6Q5UIkwkxuTAMYlNL6E3OfB9T4GMfFZqyP6QREf
	6pvtuXKJPtgXzhCLGGttntui9phKpR4exW4R4VGEfC7jJjKeI+9eSctaMKHySe4E/Ohyb6XqdHT
	z4ZUQHijg4i/DkW5WenK5X3PoFNTlBWVVZnJCFOvBAtyAiVEHupqdQ7JfyqBllh1vO2/GSruNum
	zH2rRhJtlW6trJ/NbwD9Xc5Y8+ShZ9fS3KymT+48gB5ttV+zSdWdLSHdgOHzd4QA47F0VTZoYK/
	mVxRjikHEuwtOESHuvDNG3oPm+6IT9tQzWU1BslYNVGNnknnRGltFVuKD0cpSuGaLfp/RD4n5NX
	DtZ4EkfT+HjWJfT5+OR2GhH3c0xxKQOpjHsZgZIAUD22dMXlrM3xa9+wDOSa3DsuvfhGnRQ1Cdg
	2aHl7Bg==
X-Received: by 2002:a05:600d:8:b0:4bc:2730:fb32 with SMTP id 5b1f17b1804b1-4bd8c196d1emr15113635e9.9.1797320255671;
        Mon, 14 Dec 2026 23:37:35 -0800 (PST)
Received: from localhost.localdomain ([178.249.211.69])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm240299045e9.4.2026.12.14.23.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:37:34 -0800 (PST)
From: Andrea Pesaresi <andreapesaresi82@gmail.com>
To: pkshih@realtek.com
Cc: kevin_yang@realtek.com,
	linux-wireless@vger.kernel.org,
	Andrea Pesaresi <andreapesaresi82@gmail.com>
Subject: [PATCH rtw-next v2] wifi: rtw89: run RF calibration after a channel switch
Date: Tue, 15 Dec 2026 08:36:14 +0100
Message-ID: <20261215073614.2273048-1-andreapesaresi82@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A station runs the RF calibration of its channel when it associates.
When the AP moves the BSS with a channel switch announcement, mac80211
reassigns the channel context of the link and rtw89 only sets the new
channel, so the link keeps transmitting without a calibration for it.

With an RTL8852CU following an AP from channel 100 to 36 and back to
100, both at 80 MHz, uplink TCP dropped from 734 to 105 Mbit/s and the
AP received HE-MCS 1 instead of HE-MCS 9. It stayed so until the
station reassociated. Running the calibration on the same association
through the diag_rf debugfs entry brought it back to 634 Mbit/s and
HE-MCS 9. A second client on another chipset kept its rate through the
same channel switches.

Run the RF calibration of the link once its channel context is
reassigned, as on association.

With this change the same channel switches leave uplink at 649 Mbit/s
(638 before them) with HE-MCS 9, and the RF calibration history shows a
new entry for channel 36 and for channel 100.

Fixes: edba3f107844 ("wifi: rtw89: implement channel switch support")
Signed-off-by: Andrea Pesaresi <andreapesaresi82@gmail.com>
---

Notes:
    v2:
     - run the calibration from the caller in mac80211.c,
       rtw89_ops_switch_vif_chanctx(), instead of
       rtw89_chanctx_ops_reassign_vif() (Zong-Zhe)
     - drop "chan:" from the subject accordingly
    
    The figures above were measured with v1 in station mode, on the
    out-of-tree morrownr/rtw89 driver and kernel 7.0. v2 makes the same call
    at the same point, since rtw89_ops_switch_vif_chanctx() is the only
    caller of rtw89_chanctx_ops_reassign_vif(), but v2 itself is build
    tested only. A channel switch in AP mode goes through the same function,
    and I did not test it.

 drivers/net/wireless/realtek/rtw89/mac80211.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c b/drivers/net/wireless/realtek/rtw89/mac80211.c
index aea06272b..010d5698b 100644
--- a/drivers/net/wireless/realtek/rtw89/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
@@ -1528,6 +1528,8 @@ int rtw89_ops_switch_vif_chanctx(struct ieee80211_hw *hw,
 						     replace);
 		if (ret)
 			return ret;
+
+		rtw89_chip_rfk_channel(rtwdev, rtwvif_link);
 	}
 
 	return 0;
-- 
2.43.0

