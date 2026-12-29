Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570977;
	b=g12O1eGKO+P2l5xvS2nMybnj8M87sytCMJIbFUNo03k6pliq4Cxdlb0IiqnahmDGkg3h
	 6BtI5KUiAIv7THMqvtOKKy5CYNyqwet39WTksUEyNmMaf02qclLmiavIboiYytt3yhArl
	 SScZLHAZy23vp/X0xBXkcUAH07OectTDl8TlPEHUJxFMs5s1zRL3cSu0Q1jwFd2ns5EuG
	 xAyZ9WReq2jqBijaxbH2uvTJhHbMdz/TGsSayz9V2wMVL0klOeHfVjfO0/R0W/+eAeanR
	 6pJjQl+JlSYS+AuIg/gwiXbSOnRSZAcz/2SRUB4nnWcUSo2b8OfE0KD88mOq6f1ifsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Df+fZRtq29Jsy3CNTf4LOySiAph+3brUFxnyzc0axQc=;
	b=M4+KyttI32peNEwO4zqliC66xce5GoiqDZtiIEBQmhGHNikU0IY9nmnklFTri5osXUJA
	 cWHDWRwuDUTvReDTMTFi5WjX1iCgHvrKj+r7T4NyhTgn9zfZbDy3XZi3ui3XL2J19qTEt
	 dJXU1g7kEhmdq/vggjbW6t0EOTcAbAP8V4gxTs8w3DzAYTEi0Bu0IUzJW8b2EnKiYbikw
	 QEdc/k68QeGXnjMy0PG8zSGwySGLuEbv0/Fxj00PpQAHjAKHDJJBNZe6jkgt4B1Xr1NGO
	 /vyv9T9biLiBxmcAJUOXT+7KX90ngIv4tpgbQgomDM+LDKARWwGGlW5qFUf0dwd8Spg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6IDF9Jq;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0375B606A335
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0375B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6IDF9Jq
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso51051415e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570975; x=1799175775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Df+fZRtq29Jsy3CNTf4LOySiAph+3brUFxnyzc0axQc=;
        b=Z6IDF9JqfkTzksdkWC7IOL8nIgVr0QipnkfRmevdfk1dDJIB0vnR2U28Q+5jclNx/x
         bUEDfl0hGuAzml3+NEI0T6b3pp88/JL6reQs204vNafW8BG6YGLWSBeRUhTVS8m2Ufw8
         2A3YYadbZt1pqQI9Jrrhjh+CWsM1oZ4lGPIqQKuNeokzbdFNDB0OnW8/NABR4duNWHj0
         4h/JEhLWVpcP07G7UfYtP0KftAmgevQw5+4TESqjEKlWFTqUTr5S5XB/Elf0vSu6A/pH
         2rxS8zkQHjvOmdJt0PZjx4ZZEUO/adGGaCmBYfgmbsXnMoqso5KzfRxemfYffuH40v2p
         PPmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570975; x=1799175775;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Df+fZRtq29Jsy3CNTf4LOySiAph+3brUFxnyzc0axQc=;
        b=DbMMbjazuO5QNOYqIztJx1Cai+71wBFHYBjA/fMNz15uaVdngw6Jeq/FNpiKYwxJ9+
         Yy5CCTB+t0GimyrNL6pbnEAYBzIcmIlZY30dXSJLaDvJf1kajhr7BpkvOZ9LzVi2NKQL
         IavrSh2xHm80wKaVDUwSj/fss7oP+YckTuxL+NJi3rTRDfHKIbNAo7NTMep22Fm83I4e
         LrVGX3fHWFKhFYqjkLNMC81HHcPqroC6Typ5wR2zaUrDQWkJD+Hm+TBFkdppmnFNOKvp
         sS8xkwWs6Dxmg2aTI+bY+mtuQJj7+i/ObtTccYvtecoGkHHzF3HP38XBEHDE9CNC/my+
         MQnw==
X-Forwarded-Encrypted: i=1; AL+hErHdwktCo9MatKieU3hFuEQ27IrhRJAPF0MDONaTcl5EmxGZoKyIZvmPv+k3/77h12gReJamOrne4pOPMzfV/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9GYP1Plo0bOPEpA9Tz6KvQL1yxasD641SPqcu/6rLQm/s5Bcs
	kc1N/1REW0TbacmD8LNSu2ffLlnv6WNQjt0VwnNZV48lsVIg8OO/q+CUZ32tr1Kj
X-Gm-Gg: AZFdTZcGUzJP/ptA7aDxEEM5KtHq9BPmTngDiTPcW8A0cNGSK/kedLdXaSvZqR6AdVR
	lkGU7E9/orHi/mQs6K0yq4lsC/zYAvqZLpkLxa/hzTorBochirK99f68/fIKrdorBrhSwYyqCnG
	TQD9DgvqD0hPTEOqy4hKLPgTmFs8ZSQGgfXnt4Q53Bhi0TuFFXIn3J1RGcAAtR9olxexvABSCL0
	oJGVhPQ6Bj+CsOXylxL3pqKst3Mi0/b08Hiw7387Qp7vrMQ9F08uSaDedAnzjNrZrcksDKa79bR
	9/1VArZod/+GxG7YiGwKgKagwBx1Xhubt4duY1BZ4wBgJqMnxiC+qs7ceOTrFrhpGEUO0I3JCLE
	9A7bUDypPG5Pwd2+U3lD5S41eShVpFXDQPUbxAM74qwr/NlE4C+q6JYDXnIw+D75qMbkCa6D7gs
	jmEiI1HXXboIR/Xagy/AEQp240p0T4R1ugfPw2DAp5YqizkEI2BJYuYmaULNOywyWkMNzYLJL4j
	MEESUoCwd9Pdwhfrrb0uXSjywACmSwoeXhgvmmbxlCF0Zg9aFGie8jtl0jm7Q/O24JrlhFmUCRM
	sqPA3qF5HfIYxA7Uwd+43tbVIWojil2jjnOliiWHDx0LMiSKUKwkI2hk
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr401276475e9.30.1798570975274;
        Tue, 29 Dec 2026 11:02:55 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm685815325e9.11.2026.12.29.11.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:02:54 -0800 (PST)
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
	Alan Almeida <alan241093@gmail.com>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v7 04/10] wifi: rtl8xxxu: update max report mac id on station add / remove for 8188e chips
Date: Tue, 29 Dec 2026 20:02:44 +0100
Message-ID: <20261229190250.3651374-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229190250.3651374-1-mehmet.fide@gmail.com>
References: <20261229190250.3651374-1-mehmet.fide@gmail.com>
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
Tested-by: Georg Müller <georgmueller@gmx.net>
Tested-by: Alan Almeida <alan241093@gmail.com>
Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
---

Notes:
    v7: no change
    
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

