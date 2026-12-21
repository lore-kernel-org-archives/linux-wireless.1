Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839116;
	b=v2xcEhNkns8x8OYB15gzGi/Kp0UWahUr2tqwg6tQQrshJOmKh29lKBQKXdGHjJa5JDUG
	 F7mHN/cv10mVE4/z8uIToXnFIhiTFYbVXVoLTOe/w+9Hrcpu5mCQtOkLrL5hhWKG3F343
	 iPp2xvDq0j6/SGViu/+JT/zG9k8ce9lv9jXY6y9FynHsAMMi9ruWWIHZ9GDRES8f0ZVYD
	 3ik6PFOHWRc2Nti+ChhnOLHAO1iZQnknqiXxRT+jUqEC0A8Mv3G9bG1EvuF436NH6Ehr0
	 +K8pRbOPuWbv7HIg+UV5Z9LPBM0CuRLPcB7GnaKChM2lr1W/Dba/yOuTiLq9FkIcEwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OtvKS32ajnF2mVBec4+ShqfEz+KhC5L2C07wRTTrwvk=;
	b=Q4Ugry9Xy5BxF/DbCg42QHJWZIDSkENu8tWXLcU5wUeaNshG0D9W87zlGErCA8Smcice
	 A/mmxtbdkRg7yZJk39AfCbAOXdtMr+dH+Ah+7AqAC8/p+HGTYZadEfxUGW/t/eMJJBUyd
	 6uANX4bOgvI4t56HXRiFV4DoSxSedF1kQt0DXaMuJzEBIj1ycE9dXglJ8dWfigzVnONp4
	 RRpxsehXx3eiSe9OnPYH72zC9kjEKQ5oLa8TrXIfYuoyrL+EjuytQs0AvTQCaVDpnnkj6
	 ORvof9GyE/Prx2k8cYb2dQlLhU+d7VgF3lFGwxZXt5JCANOcVJs5dNZWcMxpLlVdUcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bNzuQZoy;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAFB606A338
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 07:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAFB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bNzuQZoy
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso5101195e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 23:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839114; x=1798443914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OtvKS32ajnF2mVBec4+ShqfEz+KhC5L2C07wRTTrwvk=;
        b=bNzuQZoyKGlJI0WquCYAobBJ+lshUvkLo1WbI6wmlbuCnJ1ZFyZ5UvhG61p3yTnipm
         f25naPfzQ/FhkLbPgct2MqHeuSghh36IUBAF/4tAHQm3u+xC154UNINWq7tRgkJVGUAG
         2jGRLYYSQ5poMt5o8xSMFHTOaNLcBQL0vptC4WqeKjtrb0tP7drYqXfBw5Isb3xWJmMV
         R9+7xhaOaAXLHiMxqDHXMACp+272qXzCKm+iSmd/Uw4+vHadiD9gOh+hcHJbRroI4Dzs
         Siq6lQobQLtIBiDdkFD5aMFdwAOywNgIs2SvQBGEa/dBxmSVT9ikIUwPyaoanNFwCIVI
         GEmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839114; x=1798443914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OtvKS32ajnF2mVBec4+ShqfEz+KhC5L2C07wRTTrwvk=;
        b=ICknzka62SG3hu8GLE4VBae80wEVT2zJsRmsU9PU2x+KGrFhR8tjBPWHWb2KNBksLm
         IqHlumkQIr5OGTlJgBeVvZ4Zm3g8z81EPwSklpAMtpjc5upseATXA00OJjcl3HR3SNUh
         IPLa7wbJjYq+acwLaJJU6mUT1EoiuA2xq0aWRYUCWKMGQuZd4hTzbJTN3D45zdqByw6H
         FJE2Nn2XTmesvLOgcv3KbjNzVbOD53FfV76Ixstdc40Kd3CP+n1k/AZDYqVh9KkZFjqV
         5Ebkqil0ApVmenjPiBj60p4n1IOrikkph7EMdA6xbwNkfD+uDCT+wwh3zS4u/jas1lYN
         Ljsw==
X-Forwarded-Encrypted: i=1; AL+hErGrTUC0HfoSWiaaXjB7wbWX+/mcBaxmaJB8DDVgJNYyD/rPR2Ih6aDDQjtI6TqsBWGv+ei7JWWTElbIzQ7Wsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkCrPdE3bZABM7RbhuygvD2ACIiGNOxS7nmwGQyLyLC5GuAR7z
	PfEwGuAUBmc90io7kATVN2W6+3gtflHmPWyPsX6rd7IhPGZwqDgbbVtp
X-Gm-Gg: AZFdTZcxA3oE4uE2h/f/O75fREViY5agGMORzJbMhU9BTbZYXPxIcFJeXVnqe0cBogt
	Ptv7RqhK/rqm9e+CPP3BQ9k089vU5fkxTBNMc3SRNNt2go3PYAGMbBZ+0w3NznAhwqLVDjmdgZ3
	NabxzfsNvSXlQ7t5in33c/W1AaEMorrhCpcm+MvgwROHKSzUacgpsMsuaSl3CrURlK0NeHsIr6C
	PMpHJSTzwUD5dwag7m+1S23sZTA67KPFbmdBKK3L8SshpFXBfHqOwtR/LPpHxwvDWDctUw6X3SN
	r4yNjDyCnJaQz0S/kzhZWS9blSBI6alnYgnnyJePjK7j4bfa8SmBQ/n7LPVQFrOg/HKf/olwQII
	HgEakN3Mm2tkpq4ij/awxfLuIkupqGwpRwCc6dA83xen1SYtjQr6NGnNpY3GkDBqndhkD7Sw0/x
	WnxRme5/hOhyozR7UoxCuHdjH07LATMF5RikwzstKhxmtkD91qS6iSKwxgdp+4SnwRApkCaui+F
	2ZX3ZnYNsWIhxZkOyUifcLXaWTo8PA3fp0a76p2sPTABFPLjjShuoldDETt5qAHT1pqfSwa/wxs
	ygBPKCnUwLfOvFJQ9M971NhVEn6O+FDpI8YTe5FiR7F0NCHBYZyA+tzFYOmOptIuvC7XiQAArBG
	9O1zj223CsaE1s1f1nB835XK3Czvov76xsYFP5TL3aeUxrFuFXRENN4+ZXM2aMYa9s1d+9ARE9b
	Hmecxux/SlwT0LZJu/GbdB4xTO+Q2GdjqisSYC3vYVEt86goOasGXppESPpGbcgoNZth5zCDqXK
	SstM4n9fqVu/vK7KQWs
X-Received: by 2002:a05:600c:8b18:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdb2533637mr103263625e9.1.1797839113959;
        Sun, 20 Dec 2026 23:45:13 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:13 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 1/6] wifi: mwifiex: configure RSN in the firmware for WPA3 in AP mode
Date: Mon, 21 Dec 2026 16:45:04 +0900
Message-ID: <20261221074510.27297-2-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221074510.27297-1-antoine.pichot@gmail.com>
References: <20261221074510.27297-1-antoine.pichot@gmail.com>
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

Devices cannot join a hotspot that offers WPA3 because the driver
ignores WPA version 3 and does not tell the firmware which protocol and
pairwise cipher to use. This patch makes the driver treat WPA3 like
WPA2.

Tested on a PCIe 88W8897 before and after this patch: an Android phone
could not join a WPA2/WPA3 hotspot before, and joins it after.

Found, written and tested with an AI coding assistant (Claude Code with
Claude Opus 5.5 and Claude Fable 5.2) under my direction; I reviewed the
patch and the test results.

Fixes: 9588469d0697 ("wifi: mwifiex: add host mlme for AP mode")
Fixes: eb84567e7208 ("wifi: mwifiex: simplify WPA flags setting")
Signed-off-by: Antoine Pichot <antoine.pichot@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/uap_cmd.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
index 1bca4c8e5e5a..2ac7c00d5824 100644
--- a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
+++ b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
@@ -17,6 +17,9 @@ int mwifiex_set_secure_params(struct mwifiex_private *priv,
 			      struct cfg80211_ap_settings *params) {
 	int i;
 	struct mwifiex_wep_key wep_key;
+	/* WPA3 uses the same RSN configuration in the firmware as WPA2 */
+	bool rsn = params->crypto.wpa_versions & (NL80211_WPA_VERSION_2 |
+						  NL80211_WPA_VERSION_3);
 
 	if (!params->privacy) {
 		bss_config->protocol = PROTOCOL_NO_SECURITY;
@@ -49,7 +52,7 @@ int mwifiex_set_secure_params(struct mwifiex_private *priv,
 	bss_config->protocol = 0;
 	if (params->crypto.wpa_versions & NL80211_WPA_VERSION_1)
 		bss_config->protocol |= PROTOCOL_WPA;
-	if (params->crypto.wpa_versions & NL80211_WPA_VERSION_2)
+	if (rsn)
 		bss_config->protocol |= PROTOCOL_WPA2;
 
 	bss_config->key_mgmt = 0;
@@ -81,7 +84,7 @@ int mwifiex_set_secure_params(struct mwifiex_private *priv,
 			if (params->crypto.wpa_versions & NL80211_WPA_VERSION_1)
 				bss_config->wpa_cfg.pairwise_cipher_wpa |=
 								CIPHER_TKIP;
-			if (params->crypto.wpa_versions & NL80211_WPA_VERSION_2)
+			if (rsn)
 				bss_config->wpa_cfg.pairwise_cipher_wpa2 |=
 								CIPHER_TKIP;
 			break;
@@ -89,7 +92,7 @@ int mwifiex_set_secure_params(struct mwifiex_private *priv,
 			if (params->crypto.wpa_versions & NL80211_WPA_VERSION_1)
 				bss_config->wpa_cfg.pairwise_cipher_wpa |=
 								CIPHER_AES_CCMP;
-			if (params->crypto.wpa_versions & NL80211_WPA_VERSION_2)
+			if (rsn)
 				bss_config->wpa_cfg.pairwise_cipher_wpa2 |=
 								CIPHER_AES_CCMP;
 			break;
-- 
2.56.1

