Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404054;
	b=2rmnsUMkA7QcyFZN45XF0gYvVygSnFvm2PnWGPmXDoDZNP59yCaMgdloXnX0M6AxLT6w
	 HE4NGa9ZxJ9T2/+rUG/orFBNHDNJxbt6LbfJgpQdhpYSdEb41s19upQoKRDiWdQlC+jOB
	 inWorWjoiS4xGWyUWzVHewCNYQaGwnqPIXh/ni39MPVCIfUT/lrqLyn005jri/KeaLKjE
	 Ty+MRVNTflGGXQL3oSPoxBn0l7AkV6yYpAX+GJWkIrOPHr4756Mwsu2xfosFz/U507rO9
	 zhwQMVkKsRSBiIue7ctHrjhZAoXGKePaIR8C8L7BlImxMVtZM6bQUINX9Cjn858+H9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fcdWjwxOqky8iWNyrBq2wdHRDiLfDZPg2wpG5C+jUU8=;
	b=zRRZtgzdgMc02nr7Im6JM5ccWHqJCkUhksgX+ZBIC/63igZm6CQZ4j687kkNPuw78yEa
	 7lzeNiI3wL0wrlLmXHeEAHzMIXGGIjJcHgzsLxHJ/syunTCyCL9Glbs4a67Wiu5StLMf8
	 zS8XrZ+lpIWheFvRos8Ko9TkRq1lmZhk6UYS6kcesLUc+8BWf/PD9rPgbiTxJYEDL8i0S
	 esFfgHfJKCL+4JxIxTSVDWuAEzspF+pHjEnhuVHLOy0ch+CC+u0rUzoH5nwgniHt9BGPy
	 ngo93PLOHmj8Pafxlz3JMQmA2KpgtbE75hX/6fg2aLJliXkFCdH6NasxpXJe4AqTlXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njgDExRg;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995ED606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 20:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 995ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njgDExRg
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6735665c88.1
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 12:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798404052; x=1799008852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fcdWjwxOqky8iWNyrBq2wdHRDiLfDZPg2wpG5C+jUU8=;
        b=njgDExRg/GZS6AL5xjTu2eWPUlVPeX1pF1odsIaoUUCvS11omqi7WpivBxm2lPljX/
         Iy6nzio5hUEROZUtB+zirkIHwqQhETX8ED96uVqrT6L6Rz2AaA9/XqkveLtZg29oW89O
         VXePSKsAHMZ504ynCHlJbJ++AXbX88+yOf435gok+57UkhriHvtpPWRBIsl5h+PAbgHq
         LDZwRrOlpcMttzNbxJOigHh8NKl8DpR8w/Z5sTihMoQyNPseCbthNy8ro+G+Cif9Us2a
         U3r+zgsnu6LyKtUqv5HK/R+lq+xrRyUPVlom51RLuNcSDXZ57Rc6ny4W0W8iUZHsCR+u
         g6kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404052; x=1799008852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcdWjwxOqky8iWNyrBq2wdHRDiLfDZPg2wpG5C+jUU8=;
        b=iggtFYIHOnzGbX4FwMTcIrUgnZ3Lt915csZB/5F9/LTka2y92gnHKLleh7x+vRwEGN
         g+lT+ONUAVANatAWDw4szFjoSGqmdIKZaZxtDSQCU/w10fggrTlXpwWtJz3HULW0S7Zv
         UwA/WUqCMIO4GsWEZ65cFacM9pxnQuVyHgY6nCOPmvlyam/p5n0loBrkK2ZsLm6TQeZZ
         wsHvKNonrVulb/T+Vt3d/Bs96+DvemiWmB4OQWiLhr0PwPOAwZ5I4cSUon3CPiqgBLGy
         84kWvG3Ve1x3TONqUOjzIOMnVw0gzwUvIgc0MsesUPbFHyXTMeL1WrPzQ85hfXtbRaY/
         tlqg==
X-Gm-Message-State: AB4q+uGE5asqXPCBYLI3J6Iwt13x69vgARs/4rAE/cgRkBYaOTmHj8el
	dq1fdW5mxtCBh5IuX2pONO6DsF53LLu8fw2L7dznfjb7Bt+0I4C2R8DJ
X-Gm-Gg: AZFdTZf5AwnaRdDWwwJDSCYmUDR1kxOkLPqvyTw8uzvdMKFnPZG0qFeHLNoFagA5G+I
	THqnoZ+1GHQo5cNQjfIAIsyaQt1YsSm3VjfQSkxZdTwPl+mNKcWPuLZL3lX8td5khEjVQePwmZl
	oMnSdt4ls9sddWcWaJVhIlpHGt++Xz2AYdT4a3kX7OW3cPgFvp2cEWLcOUyxNSfu5MwkkBFCu2X
	y1IQ/Jg+LX9UAv6dJJ2QBi7pC40awCJ8tlgArqzZTYslZ/tjrCCduC/V0SaHA4KRG36fGapmPjc
	+EhrIYg7nE2fniLdjGt6PyinWS6Hv9Oupk8sdgQbhygDvJPwgi/f1/jp1CLfnphtxGzOFReMAno
	sLoX4XRk0wmsyLcviX1xo5K5RiakUAr/OwGCjMRxSYtVfSMylHHH3OdAhcEjiN+HPcCL7KQkfGU
	zwUwAUrpS9AeKmHXy3GINde5TiFG6LCsQzoaqgmElkU+Q5Wapxe/TB6GlHp9nt1SSdf/cjs75cg
	KOVFNQr2gTKc1XTUZFOm3dDEUdln9dEEU/yN8KYMcp1UD/GhxKMBVkYKIMmPb7HDc1lUSIsvB6P
	Ue2650+FKE0qwMsrUFLJkCEZa2XPbTOxRjGRdQ+6h6qec6V/A5qHVbBm5sKG6EdgdCkDqy9SGcc
	NMs+zfsGCgjPK5l2jSF1JH++YIQECCw==
X-Received: by 2002:a05:7300:7312:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-38b182e1c5fmr24593372eec.19.1798404052468;
        Sun, 27 Dec 2026 12:40:52 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:228a:43c4:3cad:b7aa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm29107720eec.13.2026.12.27.12.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:40:52 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	=?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>,
	Mehmet Fide <mehmet.fide@gmail.com>
Subject: [PATCH rtw-next] wifi: rtl8xxxu: keep the group key slot when another key is removed
Date: Mon, 28 Dec 2026 02:10:19 +0530
Message-ID: <20261227204019.830523-1-alan241093@gmail.com>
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

In AP mode, broadcast and multicast frames are sent with the security CAM
entry in rtlvif->hw_key_idx, which is set when mac80211 installs the
group key. DISABLE_KEY resets it for every key, so removing the pairwise
key of a station that leaves also drops the group key entry. From then on
group addressed frames are sent without a valid entry, and the remaining
stations receive none of them until a new group key is installed.

Only reset hw_key_idx when the key being removed is the one it refers to.

Tested on RTL8188EUS (TL-WN722N v2/v3) with the pending AP mode series
[1] and group key fix [2] applied. A station joins, leaves and joins
again, then the AP sends 40 broadcast frames: 0 of 40 are received before
this change, 40 of 40 after it.

[1] https://patchwork.kernel.org/project/linux-wireless/list/?series=1244196
[2] https://patchwork.kernel.org/project/linux-wireless/patch/15113361/

Fixes: b837f78fbffa ("wifi: rtl8xxxu: add hw crypto support for AP mode")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
 core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index b332d28..9b13fbf 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -7258,7 +7258,8 @@ static int rtl8xxxu_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 		val32 = CAM_CMD_POLLING | CAM_CMD_WRITE |
 			key->hw_key_idx << CAM_CMD_KEY_SHIFT;
 		rtl8xxxu_write32(priv, REG_CAM_CMD, val32);
-		rtlvif->hw_key_idx = 0xff;
+		if (rtlvif->hw_key_idx == key->hw_key_idx)
+			rtlvif->hw_key_idx = 0xff;
 		clear_bit(key->hw_key_idx, priv->cam_map);
 		retval = 0;
 		break;
-- 
2.43.0

