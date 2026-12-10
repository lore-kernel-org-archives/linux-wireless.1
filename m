Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914293;
	b=bkKBEzeLXC4SOYAr8KOmumZsqIRKerdcmEutwsfmSq1J3KWuiRHN2qxDInztHXYW8e+P
	 9N4dZmMSnm+towywLXi9MR0XfCSwj+X65i/rA+GzHtDRRGNBl+qwMQSXeFIf/DkxM8pH1
	 8pScfo4mOLSMOnH6YrvPBL32gsFhQhMb3A9Ecb+IYhj7rO6ZjhgnkijtDOWD/03LYuwYI
	 e1EYi1u/YWpay4M7SPgRKmlHnSd9g1V0borZyP7I8tM0KWx3LpoerGiMnFHTj/VwFVOmi
	 LUeLwZgE7+krtZWx0Krd7Kr86/IbefXMlHyqSzZ3JtWVgVLIOokkdoIBGPeVD7scjaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=90XxJovt21J43fYbhNUbTagPSNAzHFz24pxewRkXQko=;
	b=VFU61ndXRDWjsZxL9Ji3iq43Cx7DbTy4vttAqoiUVps8kt2crDLQ2xM9ylT3AZZtjra8
	 2g3i+NneQy7twnAGXjsI5IMjvMum444J+0tVwAR7hhFHt5jo4LZYS3MyHmnTE99BCfl3E
	 6zu+pJI2IzMKGQL14bCqJ1PE9H1c3K5TsN4UWxrT570Ksw/dBh5arykpEUOf0dB8jWVsR
	 S34ESWmcqmOh91yHBseqCyu8pzSGprDWYZ8tBtxUkfH1yp3j3BylHphtF8d5x0WIGz7sN
	 BvWXO1H890YBaCtSQ7wMs0aLo33glSM0GXzSI+3Z3GlADwyf7TXykPt8pQss9EKG4jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0TCnP3I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937ED606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 14:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0TCnP3I
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be4716d76fso116066e87.2
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 06:51:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914291; cv=none;
        d=google.com; s=arc-20260327;
        b=n+Rmz2xn1C7EAeP1w1h3gIa1RtzldjIcOzNXB8uuOkKEYzPheVKFClo6mSW2/w/qEI
         yXXT0Z+lkje3R+xOsNdcdct2Wg8NbTxWWHNEf/AmRz1rx9WAgeM++KjK3u1eZMn4/YTw
         dFPKl0SpxQ0jylSXKObfJ0jo0NaDiNMylAGsUDySX2wZUCI/01rf4W5HS5PxO+eTNzr1
         c5BkZc/2pDbpHucSqrAwbefQZxa7jik0dNoiHRpwD4vmUi0+vmQu58DY5UBcnJPGO4Y5
         5W8nS2MrhkkitcnMDi1aZ3zk5naZfKACXc+7J3zMFLQKUR+2/D5TIqIkfgEsYwi1Vjh0
         2btQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=90XxJovt21J43fYbhNUbTagPSNAzHFz24pxewRkXQko=;
        fh=NyK30OAk+Qec8ixA6i3rQ9u4CyXm5LYSheKUuvvSyTc=;
        b=cIj8mS6HHI2mZAWjXAEzlMCh/CF7f+p7/BGg69xSRhEDlULuQuZkTbOQBtpMavJbxJ
         25C1v68YBKw+R+huTx+TaShP24kS9y8obf/Yr0cWMAulCzbNDcaSQuMccuaO2aSOBHje
         4SsS/W4FZijGYdgD/burKedWOAjGv1sDa11ISUWzTXmugrOxZh5LKCqyJwwvQYywqAjB
         OqHR3nk5UcTcwGWyqcLTaNhaWNW6Nhxn+UKRMqJCsyolVKVwjc9+PM7y3aJn2VF68JLi
         yDGkPKqySamFrsVsdAWxYA4hTDGLJ57+Ya+EAjysKWpVcYyWv5cHQlSHg7y4sT/+HLO7
         gP2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914291; x=1797519091; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=90XxJovt21J43fYbhNUbTagPSNAzHFz24pxewRkXQko=;
        b=I0TCnP3IBbP5HKcr7nZvTE07X6QVvioVtmtqNxV0S/V9/pZQGajT/9sLYmSvnYDzMT
         iN3OXQ7XPe7veZf3c8wTvqen+EiQoGRzpM5iZb3TKeyEsx39rdjqATmlKAqwi0GB2olE
         RPY1LXmLdEi3MnQvrZgBYhTJnsmJAlnsxMfZiSHaJYvpkidqPtUUXmbi9cjALu3tYyeT
         cE5tYOsIblEmk1Uczkoy6Cp/j3JtzB6xP9SReeTPzTYmGjNqTTXdm75nn/Gnopxx1kxV
         YE4LKYUZpVcIO9J9+3hqmrB7y/zNXuw7vtsyrrODgHJEolRg6K7XzRn+Vhy07/zrt+yu
         VWow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914291; x=1797519091;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=90XxJovt21J43fYbhNUbTagPSNAzHFz24pxewRkXQko=;
        b=FDRxG1iMb+V5BSfD4+LE0zbXy9FnfUlO2Tc2whbySS4iJpBKipv8iJSBfcUIRNK7QY
         7fWzg3iqseJdxpc5gjOHwepL4QviRz/9DuuRMZDToh+j3muArRQta6wN/4c57IcVnszV
         2mzN2zu9iAraA1fjikddKbzjaDIxDxeiai10F2Iq/noA0UJnO587FXSksqrCzmrMybsF
         Bnf5CBWb/t58tTppUID1Tcp9dxvptJm41oTvnof9IIfC1jrw9NUvz8cRSESKTbwL33Vu
         kaoU+ajH4Jc3OIHeiCicj929+SGTCHqBM26c8DVvzlHTBcr0Gp8kmnAS4pvLulB7Ow3G
         OkYQ==
X-Gm-Message-State: AB4q+uFvGVFdmmTTRIVLfrEm0w+6PwRtQa/Uu73QGo1m3soTQ58UEC9A
	0wuebo+AKY/vhZEU+7TogQ/utxAe7AlyHFCSzJ/hBdvnOGMj9Pq98kkahLnOuni33LSKwGXWJlM
	XCdvTPqEtCMsvMMRi4B0ABdp+P6s+fUd4en5LxV6hKA==
X-Gm-Gg: AZFdTZcOQJSQDJWn243VA6sXvcLM664f7juKjqmBGO2CbnxZD5G6t6Zqzq1gpqEZc9l
	yiNDH/fyZXzt1Zz+huAIXcIhm1SI8hxe/OkDoUz5m0RtxKIjcpDva/5HlPLePQFpcniAwgv4rJW
	ze3ALdIPqtJMMHaPo9O7x0P1LAZ1Ta/OIaxI/j4hWJbGXR49juLDgXtoBnqxzmZN+E0c7Y8NveU
	Ng0KxPbZUso00uUjMi+yZKK5KAt/k0/zAS+CNwkhBx5nVp2J3/tAmVj17JSTkAmpAmePNTXSZPT
	VdnLvQUTNUZQWLkhiQX3yAFcpyWDQJIR4hTuGltNkBdXMVDOK4AQ1PmbJyptfkSNYl/2mLJMCFE
	2fBC5msc0TAcNDILzH5GW/Wa0PoAQsyVnqcUKmOpvf+kKU7khmKU/WpdZRgwsv1xA/SLgGmoJJj
	9/hAsFOqShWfV+ylk=
X-Received: by 2002:a05:6512:2507:b0:5c0:465:3fc6 with SMTP id
 2adb3069b0e04-5c3b4ff57c4mr1903162e87.4.1796914290492; Thu, 10 Dec 2026
 06:51:30 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Serhii Danyliuk <daniluk.devel@gmail.com>
Date: Thu, 10 Dec 2026 16:50:53 +0200
X-Gm-Features: Aa3M54rvPSSlFOCspdMmY20qkju71QW8PRxmGMBu6sYTwVqpONVLsf_4sPQVg6s
Message-ID: <CADGqs8FbNM73Q8uMxLuWU_kfi6g17ahaOhkXoEkR8kKvrixnuA@mail.gmail.com>
Subject: [RFC PATCH] wifi: brcmfmac: use country revision 1 for UA on BCM43602
To: linux-wireless@vger.kernel.org
Cc: arend.vanspriel@broadcom.com, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com
Content-Type: text/plain; charset="UTF-8"

On an iMac18,3 with a BCM43602/1 (14e4:43ba, subsystem 106b:016f)
running firmware 7.35.177.61, the adapter associated on 5 GHz, lost
the connection about a minute later and subsequently reported only
2.4 GHz networks in scan results. A second device could still see
the same access point. The regulatory domain was UA.

When the platform supplies no country mapping, request UA/1 on this
chip. Check both the firmware country code and its revision before
skipping an update so that an existing UA/0 setting can be replaced.

With this change on Ubuntu 7.3.0-15-generic, the adapter reconnected
on channel 44 (5220 MHz), found the AP during a subsequent scan and
received all 121 ICMP replies from the gateway over two minutes.

Signed-off-by: Serhii Danyliuk <daniluk.devel@gmail.com>

---
This was tested on the Apple subsystem and firmware identified above.
The wireless-next version was checked for patch applicability only.
Is UA/1 appropriate for other BCM43602 boards and firmware revisions,
or should the mapping be board-specific?

Codex (GPT-6) assisted with the patch and submission draft.

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 576890265..ff1758f63 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -8171,6 +8171,27 @@ static s32 brcmf_translate_country_code(struct
brcmf_pub *drvr, char alpha2[2],
  s32 found_index;
  int i;

+ /* BCM43602 firmware UA/0 has no 5 GHz channels. Use UA/1 and
+ * let the normal notifier refresh the advertised band capabilities.
+ * Preserve any platform-provided country mapping.
+ */
+ if (!drvr->settings->country_codes &&
+    drvr->bus_if->chip == BRCM_CC_43602_CHIP_ID &&
+    alpha2[0] == 'U' && alpha2[1] == 'A') {
+ if (ccreq->country_abbrev[0] == 'U' &&
+    ccreq->country_abbrev[1] == 'A' &&
+    ccreq->ccode[0] == 'U' && ccreq->ccode[1] == 'A' &&
+    le32_to_cpu(ccreq->rev) == 1)
+ return -EAGAIN;
+ memset(ccreq, 0, sizeof(*ccreq));
+ ccreq->country_abbrev[0] = 'U';
+ ccreq->country_abbrev[1] = 'A';
+ ccreq->ccode[0] = 'U';
+ ccreq->ccode[1] = 'A';
+ ccreq->rev = cpu_to_le32(1);
+ return 0;
+ }
+
  if ((alpha2[0] == ccreq->country_abbrev[0]) &&
     (alpha2[1] == ccreq->country_abbrev[1])) {
  brcmf_dbg(TRACE, "Country code already set\n");

base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a

-- 
Regards,
Serhii Danyliuk
eTrans Solutions Inc.
