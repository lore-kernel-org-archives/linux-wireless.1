Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463744;
	b=Ildv/orMt68c5p0iUdFx486fihgFauRzAd78mrbRAxDD8+aN5aBsJGiU7SY4VIHMWaPw
	 ogRpsK8DDEwOjjg4H2UgYdhkE0aY2cAI6GBycpBXUz7K2GqS3uZaE8bmNH/QWfGKWr59D
	 5O8PFhY7lPgAzZ4Sv599Uh+mALQU5pAHZ5LAT9m9fG9+fu5wupk+JNUBWzJO9WVETA8IS
	 VodAbOi5ROul+UumQ9xAeHANtSmzjwOKUMj0sk+i/dW89QTio0j9yXDgsiZURRxXyvErT
	 G32oJB8xS2HeSSEbbZkruMmn0SS2yqHW5Dh1Ol/BmkmxjTwwbQTGGl34r9NOXiA1Z/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=;
	b=Z7BCCnZqoop1N7MCmi7QYkQt5WEMYCX8EW5e7zB9lnXmGC1esbYoS0JGe5N3/LeYHjor
	 TOYoOhhWBZywH4SWR05h4PtIqdD1JeNa/sHr6dAEp/o72YtBxhw4TfZNHOQaDuPxg9RrL
	 e2bjsPF+6hCxmrwi+fnNMfIyMIN/DSXTSu24zfiMZ0/2tqgoTyd6BvG9XwazOzM/lszTH
	 hHEwlPQevSRqX7AMsWUe13djNG4nvcB9aYq5Ct13MH+XYM9NBcTbagFfhr42tP/j3Zus2
	 0qBOjWvmQlFWFR1Amrnc/myiFgZTwEeX+2JqtkviA/EYx+w4Nywp4rX+QKKM+VO3DJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DjfSGXbG;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DB0606A6A0
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03DB0606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DjfSGXbG
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c530a7692bcso613224466b.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463742; x=1799068542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=;
        b=DjfSGXbGNM8VIwpMj8TjVD67+GhRa+VCr+cRXr+6BGkqPPM5FoJo/F3vFvNJiqjyuf
         Rrs5RwmO7kpxxJzTXJmOlNndr+Vdq9+0DVqIUmGgch0K9I5x7bVH1PYLVynS0uWA+Nql
         23FjBolDfEaV73G1HcNhRMuRrseAdPwZH+InoURD1zcw8G7A+lZt4ArF3Ewf3jlYpq42
         AHacBIeIrilL8Y0Uz9HHFH2aJHQmLxvML4TcQTR7FMjNCHaI3CGUBvpGiQ6X7bjnPdN+
         ue7ajT43ZSiIBP8rnmYsGk1sArSA7C+B3owK5S4ilF3jaIWNrxZjnwgOFaoIUVM6DDA3
         pipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463742; x=1799068542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=;
        b=2ROuU9fxeeiER5qLgIAYZhc9UVKX1pzYQD0MGXaOzo9Gxuq/B86ZTIgXoQO6b2J7bk
         KGPeYsDhVmkjuYLLcrp7grTWEjGxkfKJ5oEHsxKRhl9MXuP+LSD2BQk3BfNoac8B0AR0
         YNVroziHjQycci8jzYIel6i4JhkBOdpf8uY4keDSbutKi7ZztfH9QeN1R2tqujBesMrK
         nwfNtgk+FSP6u7cvcDbxGe/aQeZUid73l6HwATKxS2w7bwvmK+ZzgmYrNJQjZ2KJY4Id
         5KFg9CqesuIpWhWX0yrK8plwRv/LIjfniT9MIwskzN6EAhGeh/8rjN5tok6ni0irPM4d
         /Lkg==
X-Gm-Message-State: AB4q+uEy/LFJ7AzMuLzXzXbGFsxMVYE34sZR5biNj0is9DUL0cIJrS7N
	4TEoNrNnWSRTgSYXFrgBmcdc65v8QYUg6NPaQsh6oHOaD4G1fcjuEinxx1+eecoP0Q==
X-Gm-Gg: AZFdTZd+tFju96yz4WXF4CfTKD0sJ2kNQfq2FV946BmAjIenJIOM9YBPO/0QZBwr3i6
	bDfeF3ojHdqAF712aG70N+RTYbVDe9BHriDlnpmLKBx9LBYDJJpODg1BZkiyM7/aSx3s4ziItaB
	JTDQ8xbeat+QhgxGCSjkF4rQSaN3XB71dLzv3LBJy8pw3v5/SfIZf6CWESfnIckMOCUBRKcP53r
	8jRlTnXKdSwb3iubBgcogctvSV5XjIZVMGWsDKZ80aXnuh3p2xMIWAJOOrgJgaTyEDVRp8sZC8T
	KKyBWfnp0y3fF0G032nkiHhsZQcUghO0SZVkELtOEelf4R311Rr/Axoo2vop8Ny9VZ7N580l2Du
	yl4Ew1DozOj9lpi9rjewWrXT7nQkzQBgPFJDaHbJh9B8XRqzl4Q9kccgR0QNrR645dMC8sQMlGr
	+Gm2l6IL1ZUfmc5Q/lyfo6OKbWhViIIXRVpjbLeztYGE4aozTZVUzIJ5MA4VjLXLESazwHFy85U
	NVPmVPrXmhuHgr9jWlj5g9UyVng+J0MAulz8WDXdiVpS2svwL2LjkN6WBhWHfy/1yGAMhsoSUdi
	NHltRlWivuZN7Gbi60Z+JZPM1rHgM9wo8Lmp6NLoMkhqhtbz7sHW0d7m7Myg2HlJbSP/Q0CKBJJ
	XTRYzhZzAATLzvPBRAJW6oaUWPbORO+h06X/yViuSq3IkHSJBqG99Rg6Lw+19AaYEmj/OeWundh
	XvcbVbqzqFk6DLYj9f4Rb6e/b1ZIPz5QB03lqbpBqe1vEwV+cfkprRpwJ/tdM4xWBp5eI2PSsmg
	qyi699dIbjcgyX+LhAxeJsyr/KFOYAPDsv31FQqgq+8T15PyVESeoAntjXYM4jVu8kAs2VcW3Q0
	j0jGPcFZDI1Z9KTxs4zstX/Fh1PhlQufDwo/H0UGu4XoxZJOk2OC8H+vxpruDfZNoGhT7uomNJg
	I5FevPeNQ
X-Received: by 2002:a17:907:86a5:b0:c56:c70a:7fcc with SMTP id a640c23a62f3a-c59ea801397mr1134344966b.15.1798463742402;
        Mon, 28 Dec 2026 05:15:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 09/12] wifi: ath12k: keep the HE settings of a BSS over a restart
Date: Mon, 28 Dec 2026 14:15:29 +0100
Message-ID: <dae9eb28858e183939d64ead54c6345d959c3f27.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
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

mac80211 passes the BSS color, the OBSS PD thresholds and TWT to the
driver when an AP starts or when they change. ieee80211_reconfig()
repeats none of them after a firmware restart, and the new firmware
does not know them. The AP then sends its HE frames without the BSS
color its beacons announce, and it has lost spatial reuse and TWT. As a
client, BSS color collision detection and TWT are gone.

mac80211 still holds all of them in the BSS configuration. Take them
from there while the interfaces are added again.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Fixes: 7b789ea39045 ("wifi: ath12k: support OBSS PD configuration for AP mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 74dba647661e7..73b6611b458b7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4952,6 +4952,28 @@ static int ath12k_mac_config_obss_pd(struct ath12k_link_vif *arvif,
 	return 0;
 }
 
+/*
+ * The settings of a BSS that mac80211 passes when they are made or change, but does
+ * not repeat after a firmware restart.
+ */
+static u64 ath12k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
+					  struct ieee80211_bss_conf *info)
+{
+	u64 changed = 0;
+
+	/* the setting is one of the radio, leave it alone when this BSS has no TWT */
+	if (info->twt_requester || info->twt_responder)
+		changed |= BSS_CHANGED_TWT;
+
+	if (vif->type == NL80211_IFTYPE_AP && info->he_support)
+		changed |= BSS_CHANGED_HE_OBSS_PD;
+
+	if (info->he_bss_color.enabled)
+		changed |= BSS_CHANGED_HE_BSS_COLOR;
+
+	return changed;
+}
+
 static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 					struct ath12k_link_vif *arvif,
 					struct ieee80211_bss_conf *info,
@@ -4975,6 +4997,9 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
+	if (ath12k_ar_to_ah(ar)->state == ATH12K_HW_STATE_RESTARTED)
+		changed |= ath12k_mac_bss_lost_on_restart(vif, info);
+
 	if (changed & BSS_CHANGED_BEACON_INT) {
 		arvif->beacon_interval = info->beacon_int;
 
-- 
2.53.0

