Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209087;
	b=hgR4OAJu7jccrfDh0Y04RL2Jg3YAD8jK2OXc2Ms/jnx4hAVmqNkfmRfq14xeZSmLfDQX
	 nfhJIr9BHYgZJ1KGxRUe/8YjYevgMDYDh//TJw/QawG2+OxtgISBO8eMcn5FXVMrxj/Hr
	 4+iHyn9SzMt3tz8jtO6fS6MNuepA5OAkPvsKMY3jJ+E2SyNAtlhRLmUAi1sm0AC7sTq0q
	 AmcKFzbOWB3eX+BDNu5ZJdmK7UnT365hs+yCgrIiGSDiqDg1gtwh6pWc3nrkJLz5/JRxd
	 PsikhZQnjqZg/n6hevNBtDKuWpQs0SjjbWVe0aEU6FHyMAS81loUqB1X3OfYoO+jjyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CTFcswHT71ykPMokiDsbYS4190AyDyyLJfP+rjsnBHg=;
	b=FgoLdcjEDMJ3xh7Iylku4Fy1e4RDXCVEHBp2B/4oO/FyXPP28UAQYtvhpDjgH6DCrhgb
	 f0ozQ90kUeAjsg/iMJFXlwtmnZ55KsK1VTeW8iOe9/rO89LmeBkcviCkTqGROK1YRQo7k
	 N+q4tRMWFLkKjXluDRmoS/KchQwChfRRSdpq18X+Xp5Zoa5eGIsj7MM/yz4pZH5SZBt/v
	 5dgdB2svWpRqfaBj5U1KIZ2RGqXDfLbEohpeZ8pBPLcuMdLOE5TgENaj1depGbJNe7Zib
	 Q4w7YoHgHbHonAfYz6IJN45QPiY/ka/md/tp9D/NPiaMAddMzL/TLdrOHLi59p1j9lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o/+qseH5";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F15606A32E
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F15606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/+qseH5
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso113611515e9.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796209084; x=1796813884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CTFcswHT71ykPMokiDsbYS4190AyDyyLJfP+rjsnBHg=;
        b=o/+qseH5aT7H1Wyu/ooKFPOs9H/8YuqzFMfZ9MkHAtsJGbBw94Vv0e1tsslQsroWHL
         wF6mnA/K6kuPHywNQcvxOyyOnvaiqhV03JtybIDGCEKdUVO0su7dpABlVHkAlSa0QbIS
         DyMTJg6wfVy0SBq7U52fnoDMGEVUNfDdZvDI0gJssjfDw+AhFeXagGbNDYYcycLZOksi
         lDDTCv6U2PLw3Y1QOUIMVjBtlZqt0Exooo4t6oNlCZd03kaUoVvwJ9IHNN8fYa3mp+Qk
         1WmKEkC25f+auzO4bMqP0qRf8Q3RAzmLmHjBLfPBT7/W/ycyob+2B4J8pKqJcfayBfSp
         fxjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209084; x=1796813884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CTFcswHT71ykPMokiDsbYS4190AyDyyLJfP+rjsnBHg=;
        b=j6nGDOA7TjdL69FbUUjJ8wWbuYEEbD3bicansjgojdtnKUT00gfOtSc0Gj//HWEFRy
         FOD4yyrkGbmfuj+RaiituNyXGIFyWHBV+cpdsV4i+KAbgI1083WiOZrFosSXOXbWS40H
         3WtWRg9NQq4DHVZDywwvOaX3n9PNmCACNenzIMTmO7VIpqOllGem42CxmBlaYrtT5hIo
         4MMirESUOTkjiBG1GtlIIcUgU8HI45gtEPRdwhKvnaR7aA7JC27l52Uh5sGa3LCbC9kU
         3MhD+UNLxfCKI1DZCcA6JVh2HRwjfoqvgmYHg/PFDui62gZijbpoXnm5pVioFRCmd0H1
         cPvg==
X-Forwarded-Encrypted: i=1; AL+hErF4V18D2CwH8pN53gJli6xrZqAuRWhcb5G36YPTEwTu2B5wCHKx0r5/cU2w5Km8KjkFYHMv+uXluq4SHPWXAQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+c0FgsMzwFI23K+sbR0SUTbvcRjo+/LXwlRaEzErpHbFnWvep8
	3PTr46AfHWVZjPzBk+eByJoqL4q1PV2eaD2xR8N7Yhmeb8z3IW7gMAE+
X-Gm-Gg: AZFdTZfIS5xOG7sro9PWcLHhGyIxZdrPfM5RNzRrwwtBEZQKgePcnnfHtS5bxEelLMu
	J3IGZmVjmowLz8EzPh8XZ6DQatCEh/nCGeU838PPJ7/RMQWh/8DSc187I8p0CqYcsXMMZ1qCNYO
	UbBOYmmAxmdkLfIdXca81/wIEt58EO4rw7Qz9Kz9+go6ebMdbJe4EbGd7vWTo3b7T7QqnkqWKov
	T4ej3fOwI11rvVZuqFSXko/SJGcjrNeneUwl30WO8tNwqtw5DYfBt49VCz4fYoeIkJ2xxJ0VCvD
	p2FaJ22uZZ8puBi4XcBol6xw7cR+PSerHvyqHk0F9erSysVJEOrpsL9lLFtINN3Xe4Zax64u6RL
	zCNcHw6pzK2X7UhpjS+JpD+AXYy86hWaCC0TEIlzCxYN3NfvM+808bxhoeR952C0u/5FtM7vLtZ
	jbWo/fsOxGskxDXSEer7lTjLwbimgBqNl51wPUVWODct78WrMOfUkjWq0nO2XvyBcdVzuGI5DOs
	rZNvTjX0EZtWXJ0Nx52y9uMLAo0kZrv6Fowwh/ykCI3mtT+1WMwMy+5V2e2sKcRcT302hs1v17/
	10301v9uvVPhTg9EXDy9cVdwRpOPAiVr18g=
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr897266405e9.10.1796209083857;
        Wed, 02 Dec 2026 02:58:03 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm902211745e9.0.2026.12.02.02.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:58:03 -0800 (PST)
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
Subject: [PATCH rtw-next v2 2/2] wifi: rtl8xxxu: append the FCS to received frames
Date: Wed,  2 Dec 2026 11:58:00 +0100
Message-ID: <20261202105800.2584278-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202105800.2584278-1-mehmet.fide@gmail.com>
References: <20261202105800.2584278-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Without RCR_APPEND_FCS the 8188e reports some MPDUs of an A-MPDU
4 bytes short, while their retries have the right length. With CCMP
such a frame loses the last 4 bytes of its payload when mac80211
strips the MIC.

An RTL8188EU station of an MT7921AU AP with WPA2 got the ARP reply of
the AP 38 bytes long after 5 of 45 connections, and could not reach
the AP. As an AP, with the AP mode patches for it applied, the
RTL8188EU got the ARP requests of two MT7921AU stations short after
21 of 45 connections.

Let every chip append the FCS, and set RX_INCLUDES_FCS so that
mac80211 removes it. A monitor interface then gets the FCS too.

No ARP frame arrived short then, in 45 connections as a station and 45
as an AP. A monitor interface got 300 frames with a correct FCS.

Fixes: 3dfb8e844fa3 ("wifi: rtl8xxxu: Support new chip RTL8188EU")
Closes: https://lore.kernel.org/linux-wireless/bfe732f4-60dd-4d78-1259-5f9f6c11adbc@gmail.com/
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index ceecad84f58c..4d2475db22c8 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -4179,7 +4179,8 @@ static int rtl8xxxu_init_device(struct ieee80211_hw *hw)
 	 */
 	val32 = RCR_ACCEPT_PHYS_MATCH | RCR_ACCEPT_MCAST | RCR_ACCEPT_BCAST |
 		RCR_ACCEPT_MGMT_FRAME | RCR_HTC_LOC_CTRL |
-		RCR_APPEND_PHYSTAT | RCR_APPEND_ICV | RCR_APPEND_MIC;
+		RCR_APPEND_PHYSTAT | RCR_APPEND_ICV | RCR_APPEND_MIC |
+		RCR_APPEND_FCS;
 	rtl8xxxu_write32(priv, REG_RCR, val32);
 	priv->regrcr = val32;
 
@@ -8138,6 +8139,7 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 	ieee80211_hw_set(hw, SUPPORT_FAST_XMIT);
 	ieee80211_hw_set(hw, AMPDU_AGGREGATION);
 	ieee80211_hw_set(hw, MFP_CAPABLE);
+	ieee80211_hw_set(hw, RX_INCLUDES_FCS);
 
 	wiphy_ext_feature_set(hw->wiphy, NL80211_EXT_FEATURE_CQM_RSSI_LIST);
 
-- 
2.56.0

