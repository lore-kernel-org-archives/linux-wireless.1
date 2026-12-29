Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521478;
	b=RDRio0wmahKHZyflMa8+JgAaQqYLy20i8fU9cTSM7VipN/pxgZyiJoDYRVPvTrhXRBG4
	 J5rKe6PgrqngeMELoY0vDUkZH93VpGvf5pPkWqGDVLDsLx8QcnqITDnqOiRPUkgY4ZsAL
	 dcOwyisDAqyTnBGMhTvvwSbgterS0rZdRRg+m3tAMsaLgUPz+6mI0mRMkd8WpTIzYrpcv
	 z7hz0iASqbLfhjMLgtWydHT4qpH9pleO7H7TKenC9QM6mCWFIkjM8ShPdc7LQUujHQnps
	 K6RyeeDXnf//oxq4I1pbVYiaybgJyc6yK4hBp19jh4MSCY+yddS1TBoLg+h8hRfETqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rzwbaoMoE0wNX13kkFvO5/lib7t3I4IV0ENPIQYCJms=;
	b=Hx0JI+LrW57ZS40kG4RZs9m9V+Q4RsrfIFRkbe48zDm/uTkYNmA03tjaj1ZlFpyoLTlC
	 9IriGlOQHDpiNQjKqOZvEnlWCN9D7eR1/JtNqz2n95de4ci2L9jJGILbFBTy7xiwzgH9a
	 pVBoUA4rtdRuLMfrn9g+wMHng1m2BMHCK3+aoEYcG8u86jWNLm58wRxvPxygaAwEAAZbf
	 V0aaKBDlgmy995715lrdY0BYRg7DNTp0hAlChA+jCynJt+LyZrNcuQ1QXjUh3HRecbUFN
	 z0049wNKLC8YafPjDrS88iUSX5crIJj2Y2ZQeXH27EXnMQ4+5H7GqxZ62KuMHFqJyWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUcH6+Hj;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB5E606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB5E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUcH6+Hj
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5aa85545eso3963334e87.3
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521476; x=1799126276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rzwbaoMoE0wNX13kkFvO5/lib7t3I4IV0ENPIQYCJms=;
        b=ZUcH6+Hjx+7HX+kmr4fQ+G40m7NEBsYV9/RyjYZYmsF4tYKU/VtnqD8QaAn1RzBcuM
         i28MPA1NSA65LnGP+GBJF/3exURt1NPq7CEnY7qsRhzAbEu2ZNV3WinmY5BcXLqy/tHP
         1FT5ptydBjUG8USzl0XJ51VqOaM2Qvvw7xAqzf01LyvozbaWBYJm1KBJYv0nsQYLEFDr
         BbC9rXy9TeJwGceXj9UiEgx6gTmBNBTlmkBpBS4zrAScE9vvtyV/OqpzXn+klh6pV6W9
         iMcacsvODQrtKXaFU3ttF53w2kNptDFERU8S/UXpSOuddPJPXmb5zAOZT0GQ186UfiuO
         FcUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521476; x=1799126276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rzwbaoMoE0wNX13kkFvO5/lib7t3I4IV0ENPIQYCJms=;
        b=hQtPX+IY+PF9ZrmyZFMD8JYfyuduADbYwEJvUmI+/iQQ5XvIq3l5iJup0lPlKToDZ/
         hsRs01mM8lY3xyxte6DlyFR5mUlt9rqJOC42zelKIcMJvO14smxnJ2a6CjZpC1Z3dXAd
         hPBXRBxaw8yQJyZEh5gFwAgtrugBdq1ciogNb99T3pUyaMjCFKZwRQR/4yUdMgeQ6kot
         NCAqbpcq7x7huGWsZLpf3Cb5uhRU92qMs4oSBkpXFwvweyT2vjE/MaXxz7TIB3fAvT82
         zH0WcSLdYoX4jCbmestYoUMAJrVX3F8ip7RgK6nwFMOrBOVh/W0U8ro/cTMEf8CzYS48
         hHpw==
X-Gm-Message-State: AB4q+uFRTaLzNi/A5EaNMVyZt/XuY6pmNmJz5MHVm1xAuU/qAZ0hFg6U
	Ym46/13pAQqK8yMQHqj36ojHD7RDDirRqJfBQpNOrzduCTdyrL5K8dQQzT+ld/Rv
X-Gm-Gg: AZFdTZe+lh9r8Mo6llN1T1kUadcbInS5bwuIYq6+Rgvtv7HEtqL0+mEjANnRGdJSrQm
	dq5quX9DSGRlf4knF98pG+kfvgGlLJaIbIDMq9LkOWQs0HUVGgRxeb/1zsHOIBQEWEVw3Ny+C9/
	vOny7Hqx6tP4ToPf7/ptRYnCIcUmqGaQuKZNx0TVGv6gRXpyllxr5aq4gioNCleOlp+Y+5M2z2q
	9bk9E3RzLoT0ri+QRnkbTar250gYBVq99LwcjNP+iIfhpg/Xp5kEiSTDo/McV2WTxrjAWveJHA2
	Mj+9dYgRlHqvH8Sujl+fcqnLG70KucfR42TdN9+8eACHyJM9hGFoqApOmM5NgW7JBSknnLp1tcr
	r7zZCn+sH8y/zy1tsolG5toLp8DvRI67w+FW4bnsBYJn5ck2nsGo1S9XlF1uWl2tTXPdijrnn9v
	kqEPyrNefrN1myQIicJHP6wyagdLtGey9OC8XPyqfPpcNcXnEj2yl/mN+jE96aPSX0cN4Aa75Pi
	ivw57j13Z4Cu+m2iK5QzTJjmQZ1UMeheVzlFCcr49PE0vfe5LO/zSoLAJJG3D9nBA36i+ZR8vxZ
	cLhEzD+m3f/7qLOt0xzHpK3P2v0EtO+N1sf6XzdVv6TslE7UQpX1FGnOYrwS+J+7S69819vF1vn
	Q2TmFvwcT4Ogc
X-Received: by 2002:a05:6512:696:b0:5be:5199:1c11 with SMTP id 2adb3069b0e04-5c5a3d2cf82mr5097735e87.60.1798521475572;
        Mon, 28 Dec 2026 21:17:55 -0800 (PST)
Received: from localhost ([185.169.100.78])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a4absm5661835e87.50.2026.12.28.21.17.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:17:55 -0800 (PST)
From: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtlwifi: rtl8192ee: do not start the keep-alive of the firmware
Date: Tue, 29 Dec 2026 08:17:53 +0300
Message-ID: <20261229051753.3265-1-i.t.akhmetshin@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

After an association the driver sends H2C_92E_KEEP_ALIVE_CTRL with 0xff,
which sets every flag. Bit 2 selects an ARP response instead of a null
frame, but this driver never tells the firmware where in the reserved pages
that frame is.

On a router with an RTL8192EE as a station, the AP went off the air for
about a minute, for all of its clients, ten seconds after each association.
Ten seconds is the period given in the command. With the keep-alive off
this no longer happens. The frame that the firmware sends was not captured,
so what exactly upsets the AP is not known.

Switch the keep-alive of the firmware off. mac80211 checks an idle
connection by itself.

Tested with an RTL8192EE as a station (big-endian MIPS, Linux 6.18 with
backported wireless and other rtlwifi changes). On Linux 7.4 this is
compile tested only.

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
---
RTL8188EE, RTL8192CE, RTL8192CU, RTL8723BE and RTL8821AE send 0xff too. I
did not test whether their firmware does the same, so this patch leaves them
as they are. I can change them as well if you prefer.

 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/hw.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/hw.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/hw.c
index 0004891..aba537c 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/hw.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/hw.c
@@ -659,7 +659,11 @@ void rtl92ee_set_hw_reg(struct ieee80211_hw *hw, u8 variable, u8 *val)
 	case HW_VAR_KEEP_ALIVE: {
 		u8 array[2];
 
-		array[0] = 0xff;
+		/* Off: 0xff also selected an ARP response as the packet, whose
+		 * location in the reserved pages is never set. mac80211 checks
+		 * an idle connection by itself.
+		 */
+		array[0] = 0;
 		array[1] = *((u8 *)val);
 		rtl92ee_fill_h2c_cmd(hw, H2C_92E_KEEP_ALIVE_CTRL, 2, array);
 		}
