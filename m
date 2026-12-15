Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339360;
	b=Qp1ywK+LLwOryezu8TmXZcWRZT6RtnwclMFpJWIGgcZD8pmgE4yuTX6t2eg/WYdE4WB8
	 fxBu2urwzPgY/1eJ0ztZ6zaYi9GWRNJriY8MrRkn4ZPYlHT0wot9oS6LAbY57ZnFRN2Vv
	 8NPmfLgrfzaHCjnoNweLBKxUZ72sApDkDic/RzmKuJoZH7w1ozn3Uj1+lY7V0i8iMBoD+
	 7VzwEV6l9f5EsX1VDG/9lnYkIvF+OLcx99NisuhT20pwr9/fkv2/7tb24/lVRRcL+S/rk
	 kTy9dcB355mFrd2Y+tTt7KUl0Z0LPtsjPIoHEr8sTqORPWz7sn5nXKbcxIGDPciUjYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3rlDK7+6mqPEMPvXk9Z33cijBgcJz0YxvS4Y/yOYGA=;
	b=de9kbPAcgehJm3aOf2uvqGE0uA/nTaE3iVaSIWEWOwL0M8nH9qHV1/d3tiFugBV2KvYl
	 7DzdhTXR7A2jOCSuMxENHoBCLjBTC0kX/I596KCElB6n54UCsb8xXY8MBQUS14guUHmnB
	 TcoZqDiytPlv28tU1CQQvmo7fz6yRbbisvuaN/ZYCQNBQ2dNz2rmHDJM5YQzC8u9PZy1E
	 8NJWPp3OKUDVABYFjziRH4X5URhZxlT+obFrXDUVUPkuIaMLT1nKXFkMhlV3Mg6dgUpnu
	 u9vNq5qsJO4r+tQuHPSqb8syKoy5H73lB3FMnxBdU3UDUvkaG/ia2TvQIdWOIF+p12g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaZrJBCo;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A90606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8A90606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaZrJBCo
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so6582975e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 04:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339358; x=1797944158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3rlDK7+6mqPEMPvXk9Z33cijBgcJz0YxvS4Y/yOYGA=;
        b=NaZrJBCoKSSM3I4cLjtjVSGsrtfzVgEB7iHWbX62qmDcFMH3hmXoZbo8nYdmqsjIx8
         0ua4k6l4+A8JOu4EtkBdATycK7Zp5lfJIG9Woa/hEguuBK9yG++5mmzS1B1/1fctcRJS
         68J++Bigh6bIBxHb6rxlN0FSTmTovplMvscIthBSvv5TAVrKiW99RxbUrPXXmBy1N7mQ
         y2mxbK9BdVjBb41ZKsRU/cwmANoOg8Ouo0Gnv9NHYiw+wmBL7+V6MN9JztqDCOT/hgtO
         3cbT5lNhEt9w/SpoqAGF/Uh3y3jzOZxIfile6HD4Ox+UVQcyRaobsa0PSpMtavTQVSE8
         Wkxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339358; x=1797944158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3rlDK7+6mqPEMPvXk9Z33cijBgcJz0YxvS4Y/yOYGA=;
        b=P+7Ykz4hV3rbl0AcH+2dBr9/d9ry9tDBtL4LGQwG1zMnq4jF6evxkeCxz98SBNol0v
         s82+AMyK72v/1JoD5BzI3BNIuVeL3H4yXUEdaelk13ZAAojASc1A0iOyfQ3xqfZsgsUW
         FXpBIuAbNVEa/uszrdHbJp9Srg67VhPFYFO/yaJwxUajQULjCLtoMAPiAVOhpH3EtIia
         KLQkDoZUkVz8aXWopGOBUZfyXIpU7At8vyAoRcfa0GOIfayHcT/GkIr//Pf/N/+DU3Ti
         3j9Hi9KQCb8I6FcbSPRYVv3PEVgLfDzZKriFG7j2ijgnfzHopONNQzvNdsDZCiSzRbdZ
         eJtg==
X-Forwarded-Encrypted: i=1; AL+hErH/pbxGtLHXNsrxd9Ck6EI7NF1y6lauV4e0Sdk15DmFNkpyiyOq/W/ac9xfVw4f/gDaCOtYQIBFZSWm4c6iZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXcSFtCnWm3jQ5sGdi+noxktQAek0ISfVcS0E2hPTEZw9KgK3Z
	HtFjir6+lpTjBD3FZlZMCZudSJO3R8NUQDVK/N+yxJqgOeW4WYa5Njzh
X-Gm-Gg: AZFdTZfp06V+wyjqlC9F+ceonriTQI3BM+iwzm2wZ1UPifeFx38EYR6PZL/OvV0GGVA
	1Un6tpgz3UEeUTtYycnDv90AKN+z6cjdtvJ2zvNmSxe8VwyHBwOEXOEDkGZKmTxPkiSByelgXgu
	V0QfNj8IICbuFFnGV9TqaU1IxzroIANGbgC9IwAWDsNThmG9gr3tehCYsR6UuBZHG8mxYRWbbCn
	HJ7K4cGyIIVxMBHdlMt5FCApAIDIYdemXHYhKXpUkWXQliTBOMXj76n3m9T/x/I2TVQwpBYgzOb
	UuPj/KsuxvlSOz8m8tqHYoyhSxZhYT8OgQuBYaqDxl1+7lQNXg+nHeefQ8JbvLvenxzXTO3Cy2k
	sFalC7a+sB6bwW4ONab93UJvZ0dDB2wCErVwbR/EmFWVPCz3wBkiCR+owUgPPoMoZ7XEdMNZIby
	qaBr9MPTFEzUuV2PpLYhP/7m4xoQv1wmFM1JcDjWBo8ANznNUxZif/yz76FStNFadwzCutSLHSG
	B8njRAoT77KYqL3911BNahe4M0/M5UwdZFm/raZRg8sV2f5VBug8lKLTy4otKz0zARnzyhqiLNQ
	XHaaKAfnXL2kH1KkF/B+tgzEmHvO1+PVL/k=
X-Received: by 2002:a05:600c:e554:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bd834864bfmr76260715e9.13.1797339358185;
        Tue, 15 Dec 2026 04:55:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm80008845e9.11.2026.12.15.04.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:55:57 -0800 (PST)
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
Subject: [PATCH rtw-next v6 9/9] wifi: rtl8xxxu: Enable AP mode for RTL8188EU
Date: Tue, 15 Dec 2026 13:55:48 +0100
Message-ID: <20261215125548.2635981-10-mehmet.fide@gmail.com>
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
---

Notes:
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

