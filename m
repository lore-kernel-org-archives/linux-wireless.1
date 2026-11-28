Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908724;
	b=butqj1RbZ1fcD2sB0n8zPP07YLLJBvjdsgRV4GpVg+9rzLYmeY6veiux3CzJliaBtm+y
	 uKMNo0s3Bn3cIIxuqTtr4UEMlsJKwC8MfVLYOxDoOep+HLR7nsBIZx4M299RKmp7NFrGy
	 X/+sdy5L8lKbG9NQ5UbKm0ZKeybu2SRKP86LtI7OWvdLO1uxG7zG+mXWFihakoisPwmYk
	 5pWQD1JHewVHRXvsKJTPPobibkQoWJWzywcsnurEmpoQtHuXzXjWqOy2LkYUtCkPzSm7I
	 1AQWzRr/i56Yn+l/84/Qgl/5MuWT+CCvEG2kK+YA/jZpvzj+3wwwrkCOsXiPc/ec6GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OUju9Binhy8Gx3J8XxfCkVDeyQWuybbyu5NCXurNXYA=;
	b=yqPoHYXEjocPO2MuQpcKcVmwFTUlf+QjKRGkrRbjY3Ee10ZvAxugcMstdoMkX9cpYYgw
	 DpWkPy2bzcSelN0Rcsb8bsfDUCBqLNNiroynz5Gr6qleTxsdeYTb77G+5TQPgrkZHlm1k
	 UX1bZefz3sHJvC2/XF2D/B8XrNd4nCe366sGS7karTbsZTv//oDsLvKXiNe/GS8MRw6/q
	 2fnNjW9XKbsAqh7MQk08KcJ6eZSH84rb5AEH82Mv2mwX2dB1fB/8ezme5Qfpy8LQJH49M
	 nTbf8CGmwN/fNJv4m9BO6Ab4wcc1xUwBmDnoctx0qj245rYH3kvt+KU6EUpPlckvhbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lnxiu6TQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84329606A337
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84329606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lnxiu6TQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso5272350f8f.1
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908723; x=1796513523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OUju9Binhy8Gx3J8XxfCkVDeyQWuybbyu5NCXurNXYA=;
        b=Lnxiu6TQJI0rmiK+L9qUqeBWAqodf7g8DMjy4xK4x2z6AhWSDyLIwF1BoUspXHrTPs
         kLhAlItK1CC0LgUIut9b4ai5rLDh00u2DBmw3n0M9+hv/QkxrYqzY/4/hSyVfzYJA29x
         MknlR8nLXBKf+tBzmoYlTuq0LFResvYZBh0yyGIMowVJl98CFxMX4W8CyB6VMSnNU71P
         fSseE8zHs4xFjSNHutDXYL6L2nh0+453rpRA1TUAv7VPyX7Or00e0iTsfuj0OS2YW5sb
         5x2bmEKh/scdEo3egbbYg7DA/JCeTLMn52Zly11iunjr3z2fskBUd0SpBXmw7pROetzh
         XZvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908723; x=1796513523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OUju9Binhy8Gx3J8XxfCkVDeyQWuybbyu5NCXurNXYA=;
        b=Uuugoi5vvlt6HLF57of1PZsefb7eEHVEmbjMOOqxKOGaEZ8gcn6jKMotihfAok4YHX
         4axHyrrUVC+4Gm2eN6tec86xa2McAUGuEsUSjTmJa1sD6pz0/P4vWFUKarJp2Fhjhdkw
         OsoeCOQejDfFJ5h2XAWGI9T8H3pBF87SeBe9sOlDNbh2KoQ6PpUerH5SSv+chdlqR69q
         8OxYs+lZPmi5SuZXIEAhWQ5h3VdRE5CLRb74eERhWCLRcR+ZswfSeFKvTsfn47Mg7EMi
         roEkvZV32cHiakFs9ACDAUT2kBfPMjhbUetne1smZFGpsWtJmTsAW/4Y26V7HJhVJdAw
         FZRA==
X-Forwarded-Encrypted: i=1; AL+hErFTPdsB+54U7EIqaiY1wpbKl6BWDUcly+DvIdldE6l9WeUMBQJhPArmQfnkWzNN8EsmV/WSu1Qg+ZL6PvCxPg==@vger.kernel.org
X-Gm-Message-State: APuU4Z84Vqra5g8pGsmh5GzyVqwKhYzURdcYCb/9+MFyeDGrZdz1Nbsj
	XiSCMZPFYdjMhvH+DO4U2kvqPJrVD3lesGBsr1Mz/WOqi0Hf7CoEf78n
X-Gm-Gg: AZFdTZe0ckmA1JKbncZloejb+fjIL8b4LJ73aPZ1ZKjEuL2SCh8vfhqWOgyNWMkF9Mp
	Yf4bgBU9TpVLjqbYPk1W39ygDcHAHgFxX+Tc9o78qa+VeTgveeiHOz2LK/35cGlw9R1HVlK2jtf
	NdLy2pxijpcgFcgXYlxIEG9IAhdBgyoyhkCqskd0YElioIcIfXoA9sPXeEE27heEm+94jL75+2k
	Smw/rv3RHnzNxped+hlLa9ipggrTp6WgeaZ/EhE5z0Sv9GaMZhWO4GoJQrm9sABzk9Kmp0yq7lc
	jGBCbbi2p4d9Ku6API4n/WIxF0f9axBIlH0XnYuzIcEWbsmBLfmjctJN52UFEXCUMB1NBitx3Uq
	1Gb7N/eEnATiSUsWU3LPb0v0ENBpIIMFrIX9G8abEuEQ65+XiliJp4+omb3qrov9bP3ZqgDng1w
	AsOCe9AdSxNzPW5FdulJ/ja9AKgwRwJSd4uQyTpS0CrWqDeQY+qhr7gRI3hl7oIGYJJ/dIlC50w
	HbeUhi3JS+CXlCm0z9sT4mj1ca8ogUjJqY0wG5aF+QvvBlgP/Ccsy3s0txb0s4g6i75/Z3ffgzD
	t4BbcR/Z/Kgidwvl8kHz1l9OgTO+JGN657cfFC51ARQjWSSeFRudPgVEhG3vC5cXsw9/Y5kyVzo
	=
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52b with SMTP id ffacd0b85a97d-4abb0e469damr59301783f8f.19.1795908722654;
        Sat, 28 Nov 2026 15:32:02 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm10540130f8f.53.2026.11.28.15.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:32:01 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH ath-next 1/3] wifi: wcn36xx: set RX decryption flags only on encrypted data frames
Date: Sun, 29 Nov 2026 02:31:55 +0300
Message-ID: <20261128233157.966718-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128233157.966718-1-vlwwwwww@gmail.com>
References: <20261128233157.966718-1-vlwwwwww@gmail.com>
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

wcn36xx_rx_skb() unconditionally sets RX_FLAG_IV_STRIPPED,
RX_FLAG_MMIC_STRIPPED, and RX_FLAG_DECRYPTED on every received frame,
regardless of whether hardware decryption actually took place.

This causes two issues:
- Management frames (which WCNSS firmware delivers untouched with
  bd->dpu_ne == 1 when rmf == 0) are falsely marked as decrypted,
  preventing mac80211 from performing software decryption/MIC
  verification on robust management frames and bypassing
  ieee80211_drop_unencrypted_mgmt().
- Unencrypted data frames such as 4-way handshake EAPOL frames
  (fc 0x0288), where WCN3620 hardware leaves bd->dpu_ne == 0, are
  falsely reported as decrypted and bypass ieee80211_drop_unencrypted().

Only set the hardware decryption flags when bd->dpu_ne is clear, the
frame is not a management frame, and IEEE80211_FCTL_PROTECTED is set in
the 802.11 header (verified on WCN3620 that hardware preserves the
Protected bit on both CCMP and TKIP hardware-decrypted data frames).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/net/wireless/ath/wcn36xx/txrx.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/txrx.c b/drivers/net/wireless/ath/wcn36xx/txrx.c
index 882699879..a554c59de 100644
--- a/drivers/net/wireless/ath/wcn36xx/txrx.c
+++ b/drivers/net/wireless/ath/wcn36xx/txrx.c
@@ -355,9 +355,11 @@ int wcn36xx_rx_skb(struct wcn36xx *wcn, struct sk_buff *skb)
 	status.antenna = 1;
 	status.flag = 0;
 	status.rx_flags = 0;
-	status.flag |= RX_FLAG_IV_STRIPPED |
-		       RX_FLAG_MMIC_STRIPPED |
-		       RX_FLAG_DECRYPTED;
+	if (!bd->dpu_ne && !ieee80211_is_mgmt(hdr->frame_control) &&
+	    ieee80211_has_protected(hdr->frame_control))
+		status.flag |= RX_FLAG_IV_STRIPPED |
+			       RX_FLAG_MMIC_STRIPPED |
+			       RX_FLAG_DECRYPTED;
 
 	wcn36xx_dbg(WCN36XX_DBG_RX, "status.flags=%x\n", status.flag);
 
-- 
2.43.0

