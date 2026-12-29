Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570982;
	b=hz7Ur7olGcOmb7e7dwACyiFzX5D86345qXS2hxXVeVjAz05U5ffDBqOZApjOfBofC/Ea
	 IZonL3RhkEX3z0B+0uc3Xn5mqfNJmVgC4OThKB5ZYmakqZfEaMMGk3Q7u26sguv7WAbUA
	 oQt6Z4nd1OakTr8361mLgGWHE98w/OcDP84AEzkVbDPWjdrCBvdT6iwoOxobv1+UBtajs
	 nm+UOfFgfDqCobt0BVmZ1soVDNmRqwVnlrZNZJ5Ea1fIs6c6eKYm8Srr5/nosxIGQGqZm
	 Pd9KeygvVolliDqAbkRVy6a6IR3d6EgIhPMLdivAR6Nmz8JfI8bx2IHlZDYbcEYhP/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MNSr2ejm+XGpDWs2oBP0kdp5eWhFBI7ReJI9cVqYtQs=;
	b=432rMBl5v6n9oU5HHcPJtAFRjK2TVHE0A4K52byOadPoMg9UPisRL7rneqqQbo/Jp6O3
	 Q16hieHU4KVOQ1XRtJKub9QqF3g5hRN178mkuxh+MpQKKp5olOL1p7Axtr0CtRpYaODp7
	 kTriBR3QiBtYKz8/d4aLXpMp1Rcad5XK2tiMi7WN/EyIsojgwE01YD/msBOViK+jM8iiy
	 6fOq0f6Nsx5qusCYk658SNqxYd77DaOFXRqwMAHqCFpSDSs7nj1wFB0Q5bx7h8/k2mDod
	 /GsNHr97KRjRfb9FCmNaYyGkc8IaS6Gm/99SxLG90mXuX5uDU9Lysiofop2kekzkmog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huY3cRZt;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F43B606A684
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F43B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huY3cRZt
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso15791545e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570981; x=1799175781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MNSr2ejm+XGpDWs2oBP0kdp5eWhFBI7ReJI9cVqYtQs=;
        b=huY3cRZtaND67TM1PbNJaCn5boGAaeKlXZL55bJA6PqIJkeuE5l0Ghp1eVnlSN7rN4
         rXYgSuA6tDjFQMkNVTr/J34mhJ4Eca8yIoAuXCfxS0F0P3OahEhdMSoq0WnwRXw5fu+z
         T94dQ89l56JLCw7ygMe+1aCekxxPt+03gqj6MGQTon+YhwYKwEKhUsYLLzPWYS+owJf/
         d3SzrKoR8Nut0pOqZHD56IU7aMhRt3YBXXG3EaEugjOlKT+vhxE5tzNScXxcVHC6gJxf
         ctOLTthZ9GdkSllgCQEROivVxE+0iImGRvxl3uqHpWKrMQk6gsnpT9XHQPyg6UIGMNjW
         Mnig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570981; x=1799175781;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MNSr2ejm+XGpDWs2oBP0kdp5eWhFBI7ReJI9cVqYtQs=;
        b=Jyo0qVi6xw+Ee2H1VIlDG7Ef7rsUaV0XA/V7Al3fS18KXIz3+QqEapb3Aykt50E8yf
         lbdSOf+fWBYWCv92+mBgfWsRO1dV9tzyb3NvoakrxnW91USHSZoDHq/GHxqqmZJH0r5L
         blpEilQnIhSafBRf0D/0iYUsCV5+zaOJdqIm8REQhIwexsR2xZLDm7N6VjvBqXxWbv2/
         CLQ+WG/rI+s63Tgu6IafzxRqyNlacUKW0hHSNDMFdbpxf+89Z/YsrKeGPbvGDxEcw0zg
         zqExCpg83M8R0dWNwIxAtQ+ZY97NnkR7jriIX0wQq/zM3Zvh4cvVvl/LH39GIqYBq0Y+
         naMQ==
X-Forwarded-Encrypted: i=1; AL+hErEg+xoaJO/KT+SaINtS9HWSu6WzXX7Nx9Ouvo7cZhiRPdVdzSdLtDuIh87EKcPWj2fugOtvmPzEjXtdqDXs8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFChDMuJzuRhCFimtWzdMPXh0nGyZ3bP6i/WzmUBIV8xMEEnjMd
	pmN9lrr26F1AgE4aPgJglIKc7/Az1lmZW6GEZt1N4nHISG6uUcZR7P8c
X-Gm-Gg: AZFdTZfmV90xO+71ilrLjvHGzzf5MNlP67LNNWGDenZlcFEJL/kGwjSUVFOL3t4yGLe
	Ma4jrtZF+7FnOY3CFnPTyoyuZhEP9alNG+Q82UW5u5drUQM+4rwewn1vdyGZwh/IlC0HGgdlpnS
	/L53pYq6QrS67A7l5GDCvNsHiQNG1hyDsGCxHJnpzDFTlMIEPO0SrsX3HsLeWWUk06t/PrlZWAp
	xDS17KY5zKTA4debs3zO5kNoJx+DlFTlsLirp1cMt5qFnT9CrjqQDrBn/1d/MUY/z/OYkBez892
	xZYZlQMfSu0LQyIZAsl6STtf3gtPkNyCP0U077P6WB8NQ3R2u+3jluU+i3C1p6DyVuct9MUQTvk
	HSNSOMr5NFpQkw701u1WBSR9hVI/AiMOPBw85/zAlSrOXp12iRMSJJY+3mMyEcYpo22+R1cf64a
	f7Vrjl24GQ0UyLIS3nebzM6LJQWcvhPbybMuwokwRih9NXpXX2I5Pl32RTbgbnu7b0d2Zwqs1z2
	cuiYn+jMs9qeaPpHV4F5yg8jVhdrqerDNZs1ahsUWS86V0CXnqvMphhwd84GLuJCg9VNMr92a88
	nSBTEGus1Pz4M5kyBWPK1+i+zzCl5xBGfvF2ApyW55IFi7L7hxJMGien
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr333790175e9.30.1798570980685;
        Tue, 29 Dec 2026 11:03:00 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm685815325e9.11.2026.12.29.11.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:03:00 -0800 (PST)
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
Subject: [PATCH rtw-next v7 10/10] wifi: rtl8xxxu: Enable AP mode for RTL8188EU
Date: Tue, 29 Dec 2026 20:02:50 +0100
Message-ID: <20261229190250.3651374-11-mehmet.fide@gmail.com>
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

From: Shreyansh Khajanchi <hi@shreyan.sh>

With the per station rate control and the beacon fixes before this
patch, the RTL8188EU can use the AP mode implementation in core.c that
the other chips supported by this driver share. Advertise
NL80211_IFTYPE_AP.

Set max_macid_num to 32 as well, so that max_ap_assoc_sta is
initialised. The vendor driver defines NUM_STA as 32, and starts
station MAC IDs at 2 because 0 and 1 are reserved for
broadcast/multicast. This matches RTL8192CU, which also sets
max_macid_num to 32.

Known limits:
- rtl8xxxu has no DIG, so a client gets only 4 to 11 Mbit/s down and
  0.2 to 11 Mbit/s up. Station mode has the same limit.
- The DTIM count does not change and the TIM multicast bit is never
  set, so a client in power save misses many ARP and mDNS frames.

Tested with an RTL8188EUS (0bda:8179) on a Raspberry Pi Zero running
6.12 (armv6): hostapd serves a 2.4 GHz WPA2 network, clients associate
and pass traffic.

Signed-off-by: Shreyansh Khajanchi <hi@shreyan.sh>
Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Tested-by: Georg Müller <georgmueller@gmx.net>
Tested-by: Alan Almeida <alan241093@gmail.com>
---

Notes:
    v7: no change, was 9/9
    
    v6: the known limits state what they cost (Ping-Ke); my change to
    Shreyansh's patch is the commit message only
    
    v5: Shreyansh's patch instead of Georg's 4/5, with the known limits in
    the commit message

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index 687bcdebf55d..226bf745eb92 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1908,6 +1908,8 @@ struct rtl8xxxu_fileops rtl8188eu_fops = {
 	.init_reg_pkt_life_time = 1,
 	.gen2_thermal_meter = 1,
 	.hw_feature_report = 0,
+	.supports_ap = 1,
+	.max_macid_num = 32,
 	.max_sec_cam_num = 32,
 	.adda_1t_init = 0x0b1b25a0,
 	.adda_1t_path_on = 0x0bdb25a0,
-- 
2.56.0

