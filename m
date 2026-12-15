Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339355;
	b=ebi+BF6nrDlP2bBzBPM9C6gs+LJk4PIbelPDxjkC7Yu/hAG3+ojpuRY75UiR24hr8OPw
	 2q2Vl3eEX4x5l9RxB84NOi14fokWmGsnw+SP/UIlgco8x3kxXOsJIRUTOYQle0XtJklEm
	 Wj5jNZnPcfHTFzSuMlIwH5DsmQWehlYqacXNb7h8R+2/ZtBUi3w7wpk8l1BWqad/FtLu7
	 vqcj7PBxgWRiqVNled7tWECO/B4Zl/Sb2lwl7XG3PSWRB7Pr19s+Vuvsy8N/KrahvZY7s
	 50XqYvCmUVP1H+kRj0w7Wo+d1n/6c/kPMVGz8Gendv8zRjmjGLIDGqCvQxp+FtVaXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xAx2In9qojmTmcru7n7kVoOv8UiS+V7YYHObIt7cKZo=;
	b=J6FLaOIVYT0rTvVJVTAnt134iC21kbp+XDsSL/s4rs2/5Nm/SjiNwHn32VBaJmxQJ831
	 5QXBFh2FZBArspkAuvPaKOGYpCw73a9+YYVV7QWxowdEIRy+48Zi91DaxRoKn1ddMKW83
	 fERhvAlouE5yPeNWwk2xfiyteP6KeLGXyG82UXhIxvC47F676geYih6mNlJXGLWfwZRha
	 c/FcTEvjCeOdDji6eDBkYDtPtZbY/HggzIVw9vOLxZhOnyHeqvfchlPM12n/4zZdnGBxO
	 rQPUhmmtyk60uCgxn/Vt8OYwlFOxTfozheBfRGHmrmh/2AFk0zI5K8D8h66VaDcLSCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fhgfmb/3";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E65606A327
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E65606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fhgfmb/3
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd81927addso6810095e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 04:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339354; x=1797944154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xAx2In9qojmTmcru7n7kVoOv8UiS+V7YYHObIt7cKZo=;
        b=Fhgfmb/3pVfOuxvFHltWO2wonHQTOFijmW7ACN73/PcjWBKoyfKj/QEJKQTelrhz0g
         CLMX8d/eYvT3SlH2UqcLCekQAHwwHYCKUXk6kAZT6JJ5taHRCy4GSYVyPnWz+/NOH4DE
         BN6u9G4lwWRg4yDCGVH4ZH9xcta6tGgwjSCK6FXGbMjBPI8yiHRFBp4d+s7snESvMAL6
         AZUhprHr2kZN9DYlS5UQ6GQGtvNqUOKv8U2h7GwLzK4oUnI9OxFpamya757k6IY9DIac
         75T9SzaysVm/otHysXv5sPBPAF+nbWe/FBBbzzVk+SzZJ2+PU+e+7FhpEpSv8tL5mYpp
         FWqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339354; x=1797944154;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xAx2In9qojmTmcru7n7kVoOv8UiS+V7YYHObIt7cKZo=;
        b=tvaNnZazt+qxSqL4HloeWCjTosjn0bh4mk7N/jf6qjDNad26qNqd25p0UwAHO3793z
         jichn06lMSixbIoSSZ8YgYZ8z+qYXJqHEjMKNZbWp9+hndINbOXJcIrZYMTBp4OMaCnw
         v3HHIVw61EtWXoJkJ6ur/K4jeowT+fs/CxMJfxdwsjaCh2/aDJIQm5Vvt/MDOEf5xN19
         H3xBAMvRyo1sPQ88bmrdjEO+14AuzTgir9YOSQ62UcgoHcOUTdaRLbHrN9nrlTc+aUCp
         11A8knJ1S+Vs6uF44gQm0fhwFRdwDR8WLLZ2DiRbsx5MVEkWefWTArw1dEQnXdvsv5FC
         ADwA==
X-Forwarded-Encrypted: i=1; AL+hErF62hFBWk+f9Kxn3CMQLbnm0+AUJYODIYikD6lML+WTGquKabCct80u5gJwimMcIec+hE4fZ9stov2OUIcigA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEh0h6clgwMec5YtrXSQbfh9waRMmLw0Wz2tP3IU6JvTUED6ZJM
	UVxUeCS0hhtEDFR04hEYK7/A0maYeLMjRDWNvTcJBT8YCztVzZoDBiPY8Eyiidli
X-Gm-Gg: AZFdTZcE7RK0ZGSwDBbeD/j9S75rwHdrKNkgf7yvBkySpWOFPmFDDExZPkLzapOA2if
	wD5I3KMzPyYNSE2kN5TxKIxvDLhfgc1/1unERcG71S7Hv9bwhwBYDQqk498ImuyuO1jnnyAOrgc
	mk7l5Zsu/W9UEhkm0kj9y/YGAW5ZB1i1Rx8IGcedRQi+JiKnbVA15+ZeilxtRK2TybE4XByKh7k
	xDP+5f/Z0Wtx2dK8et5BSYiQvXzzjkwNdlLJmL+ZNtVe0Dd7ckenpmuO7dMZNrGca1jbml3C5eV
	oluysKi9jLN/8erru8efOXshOevHViTCgjCIqiQl+oPBQ6BxZejpkdrgNBDoQIN2l/zhJQ1+DTv
	zeX3lxhhAAaJ+f5XOm1ybPhBLjJbvRE3wnjuMesyZftshXkhdXZU35gH6MVN62lJEvjH7jNyC4K
	eY0GEb0msfYtPe0r7mbeM8222dZzYaHG/skWhl4mfYF0/IBKeNo8zhMudpg80/Zgs9APqf1rcbS
	yGrTiyDYn/YqZllUpd0w3W1tMwN+FHAjZCBf5m+FjRCnfPHS8jnLnBrRdLXfizPs3sH3/kMfUO9
	L0QEp7bg8ptU7sm+3B/0VvuXIaEopHg2jqQ=
X-Received: by 2002:a05:600c:4f0e:b0:4bd:8f9a:9654 with SMTP id 5b1f17b1804b1-4bd8f9a9750mr22092185e9.5.1797339353588;
        Tue, 15 Dec 2026 04:55:53 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm80008845e9.11.2026.12.15.04.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:55:53 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v6 4/9] wifi: rtl8xxxu: update max report mac id on station add / remove for 8188e chips
Date: Tue, 15 Dec 2026 13:55:43 +0100
Message-ID: <20261215125548.2635981-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215125548.2635981-1-mehmet.fide@gmail.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Georg Müller <georgmueller@gmx.net>

The 8188e only includes the mac ids below the value in
REG_TX_REPORT_CTRL + 1 in its type 2 TX report, which is used for the
software rate control. rtl8xxxu_init_device() sets it to 2, which only
covers the mac ids used in station mode.

In AP mode, every connected station gets its own mac id. Set the
register to the highest acquired mac id + 1 whenever a station is added
or removed, so the TX report contains the entries of all connected
stations.

Signed-off-by: Georg Müller <georgmueller@gmx.net>
Co-developed-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v6: Co-developed-by instead of the note in the message (Ping-Ke)
    
    v5: rtl8xxxu_update_max_ra_report() called from sta_add and
    sta_remove, no mac id range check (Ping-Ke)

 drivers/net/wireless/realtek/rtl8xxxu/core.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 6fc37b0f0c7c..069cd2e6e5d6 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -3902,6 +3902,17 @@ static void rtl8xxxu_release_macid(struct rtl8xxxu_priv *priv, u8 macid)
 	clear_bit(macid, priv->mac_id_map);
 }
 
+static void rtl8xxxu_update_max_ra_report(struct rtl8xxxu_priv *priv)
+{
+	u8 macid;
+
+	if (priv->rtl_chip != RTL8188E)
+		return;
+
+	macid = find_last_bit(priv->mac_id_map, RTL8XXXU_MAX_MAC_ID_NUM);
+	rtl8xxxu_write8(priv, REG_TX_REPORT_CTRL + 1, macid + 1);
+}
+
 static inline u8 rtl8xxxu_get_macid(struct rtl8xxxu_priv *priv,
 				    struct ieee80211_sta *sta)
 {
@@ -7760,6 +7771,7 @@ static int rtl8xxxu_sta_add(struct ieee80211_hw *hw,
 			return -ENOSPC;
 		}
 
+		rtl8xxxu_update_max_ra_report(priv);
 		rtl8xxxu_refresh_rate_mask(priv, 0, sta, true);
 		priv->fops->report_connect(priv, sta_info->macid, H2C_MACID_ROLE_STA, true);
 	} else {
@@ -7787,8 +7799,10 @@ static int rtl8xxxu_sta_remove(struct ieee80211_hw *hw,
 	struct rtl8xxxu_priv *priv = hw->priv;
 
 	mutex_lock(&priv->sta_mutex);
-	if (vif->type == NL80211_IFTYPE_AP)
+	if (vif->type == NL80211_IFTYPE_AP) {
 		rtl8xxxu_release_macid(priv, sta_info->macid);
+		rtl8xxxu_update_max_ra_report(priv);
+	}
 	mutex_unlock(&priv->sta_mutex);
 
 	return 0;
-- 
2.56.0

