Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629186;
	b=nARpO7rzuIdL6lfZiRNDvCBcianjQbDYpKza7nD4K9PqWBaT4BMGuP85XYBfLBOMHZuP
	 BG4VWED9MBxpFdIbYSNKLxjzW2YaadPMGKYqprVgNopJFVfwV7yA7bKXO3WLPVk8d271o
	 6RrN1HNVKw41BtNZVsiFOybAoB9XYhJnO0q3IMAuF3QQ9396oo7qCp6+eZHDKAZK38PUB
	 yH9KaOUP5T63++ST45MDQVOZHWYdPopvC+6OAv/o0z142cJA3yZVdxWBaIqqp3Tk0hgMc
	 oMeeBJoRY5WokpJg57w7WQI8RhJaCSQd5eAedolz7gYbHhFfkDB89hsKKGHLOS5tAnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ig0x9QitLQfQt5przZsZAyckIsVhLVdFGR/nQQ5bDvo=;
	b=eoAlkQMYe+sWzqYP88Kj0MzezslUIfjDnyHZSW/cbXKB0AwpV5HBwvMKmw+/Yt+Ehvt0
	 ENu++oOOvl5X2/AfexU+lrIbJg5h8Oto6UsRMvHLQxA53zOQhjxTERjouVHR0uzvYPE8I
	 CaguSuAECQKR6Qmmk6tTBAtZRfM7FfN2mHQaCuVBQRNC6YG5sSqJUgYHYvahongaUqYg+
	 a60y1mCMVwZc22CLGhovKbbi8EVYa3FIEul3w4tgIibCUZ2jW3Djz6PEkM46p/2pfSGLl
	 fzdEHiQ+a6msXCRRF2R6yauWoCrM9a4pdEu2nj9z0BxcZxGSglJL8F0VM+42WyFD9xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcmRKzCn;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85924606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 21:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85924606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcmRKzCn
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86649c37069so98317a34.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 13:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797629185; x=1798233985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ig0x9QitLQfQt5przZsZAyckIsVhLVdFGR/nQQ5bDvo=;
        b=CcmRKzCnwHIGRAJ/fbZjT7DeqcuTONi3rdskCSafJ8tiIt/6Qmw6e2Dz6605SR5TmR
         FD/jRbzyNeTg9y/C7MsHSXgEyGjaowMDEJ1fLr4zWrMxuOdMK3yR1DiCPIQsNdBbGRZ4
         Rbay14ECudTGCBLNZ6SEKbFRU4VN7QQ5U0ROOGdurAJJXrz/OcYs7/kOd2CqdY5umvTh
         2LUFukdzzRDKd+MHgvLvLgfHw3XmDvzXT8zCZBGLanjjOc4KaSa0QfTHxKn9+UjPFV1E
         Q2Ew7LNZY0WXnZ8h30JxDphgeHjQu7zXpn1G7ZIPZWmxbIR33hu/+tRRY6xuIPVwwC4d
         LlaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629185; x=1798233985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ig0x9QitLQfQt5przZsZAyckIsVhLVdFGR/nQQ5bDvo=;
        b=ymY+UOLU6tvm/cbU7jzMXptNfGKU0UTR2i/XuVn4ijeT7J0+EjcL1nVN151M+F2Gbj
         79lKCY7rc9TKBz70JHLUv9HuDbebFMdNE2KRilZrQcePFZh7F9aFRitSPqxP+YXmQaU6
         5eA4kYFmtxPMrJwBlWYPgLK7xKT2Kfuh/phpXnJU0CFcmUIZ97L7A3ATGB9p0tUIxdpv
         uDNcacJWsK9tREP0URiaqEts99mtJkXYp5iy7meGgMEo5zeUCjyS4+ovgJzqvcIuHxRU
         65fypZm7ywoSL7AkemifTyRUy0ERnpnf/N7/nHW81wxiriM+UI1zpC7Sve3xWSjEzBkY
         g6bQ==
X-Gm-Message-State: AB4q+uHAFgBszLP+QgVj3XGxM+PcIgacO/5sIan7s0rsJ57/EXWil0Kf
	omYZZj4Yi3cevePMT+u+pHjC6YlPMuT3xthGX1mDu9X555MSVcAUYgC9
X-Gm-Gg: AZFdTZfHcx1PX2+ifcIYIvqxIRcDtrg12IjFmCRTnBax0e056pEQrSn9Agr6P5iB9lV
	6U/JxgaEuOaORYzG99SfGWtA18lWv5jJnt/OIqR6LE/mhsjgvk2tFBSfFww2w4eNTftR1UH8adx
	kMLxHPJ++YBy/1VD3RKF4LU+7mVTqMOpF+wdxw5SUvq88dCW+f8Ob51yisu01/PYBc8wmuTLLtv
	zpk8kU42yXFXn1h8deLuQB+sekbIYkgFQaZJg4C0TTdGL2CX0JISP8KUaA+J9ji1FFBwhr6SeWU
	M5NNbCfjxNPY6YnB2q6v5sj7a5Bm5Rofsd14OTZoIKuSgNZw7+3iSwQ3VXkYqeNlIF5rfGXPFeF
	P2sYQOfep/Zlp80wDByCA50KPuhGcUrqzdrKqc/66ThtsjgL98Iqjb5hHunj89AAdXPW2MXybNu
	mt72zkdrZ/R/5jET7A1lpDrvk6R10SNZi0nVWRhAaD+Ha/npd027rituTzqKu6O6GiwqGeuDGuz
	6pZJnu9NRhKO5KbXeZnYP3uF1t1Kf3ZUnDyvzO+z9NWwOSBRCJ2wMws8KMd4B1OUa/klgFqLM0c
	XN5bPCszCr9y9QcpwJtc4+JyU17RZckaB95nGV+e4IcKgYW+ipX47YJQzTOO+Vj7CeP4XdOalC9
	iuGUE8FaOV7H+2jGWFhrbFvZVS7xx4KPkaimLYaKXnDdBLNgciBUPOtx/dINk1wzrQZxbc2HLGi
	D5
X-Received: by 2002:a05:6830:3911:b0:862:a48e:24d0 with SMTP id 46e09a7af769-866304c4f66mr4899130a34.24.1797629185413;
        Fri, 18 Dec 2026 13:26:25 -0800 (PST)
Received: from localhost (dhcp-ip-130.corp3.michonline.net. [69.41.0.130])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fcesm12638287a34.20.2026.12.18.13.26.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 13:26:24 -0800 (PST)
From: Collin Rose <collinr@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: [PATCH wireless v2] wifi: brcmfmac: use legacy MBSS when interface_create is unsupported
Date: Fri, 18 Dec 2026 16:26:21 -0500
Message-ID: <20261218212621.42563-1-collinr@gmail.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <CA+d3OrdhgXy8Dhfi_V=9sEqU=FK4tDzt4HVgOz9Uqw7OTP+8Jg@mail.gmail.com>
References: <CA+d3OrdhgXy8Dhfi_V=9sEqU=FK4tDzt4HVgOz9Uqw7OTP+8Jg@mail.gmail.com>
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

Firmware that predates the interface_create iovar, for example BCM43602
firmware 7.35.177.56 found on bcm53xx routers, cannot answer the version
query that brcmf_cfg80211_request_ap_if() sends after interface_create
v1 and v2 have failed:

  brcmfmac: failed to create interface(v1), err=-52
  brcmfmac: failed to create interface(v2), err=-52
  brcmfmac: fail to get supported version, err=-52

The function then returns -EOPNOTSUPP and never reaches the bsscfg:ssid
code a few lines below, which is how this firmware creates an additional
AP BSS. Before commit 1562bdef9251 ("brcmfmac: Fix AP interface delete
issue"), that was the only method used, so adding a second AP worked.
Now the add_virtual_intf call fails with -95, and because hostapd
configures every BSS of a radio together, it disables the whole radio,
including the primary AP. A guest or second SSID therefore takes the
primary network down.

Treat a failed version query like an unsupported version. Set the
version to 0 so the switch default reports interface_create as
unsupported, which is what already selects the bsscfg:ssid path.
Firmware that answers the query takes the same code path as before.

Tested on a SmartRG SR400ac (two BCM43602/1 PCIe radios, firmware
7.35.177.56) running OpenWrt 25.12.6, which builds this driver from
backports 6.18.55 on a 6.12.112 kernel. Without the change the second
AP fails as above and both radios are disabled. With it, the driver
logs the unsupported version, creates the BSS through bsscfg:ssid, and
a primary and a second AP stay up together on 2.4 GHz and on 5 GHz.

Fixes: 1562bdef9251 ("brcmfmac: Fix AP interface delete issue")
Cc: stable@vger.kernel.org
Signed-off-by: Collin Rose <collinr@gmail.com>
---
Changes in v2:
- Resend with git send-email to avoid line-wrapping the diff.
- Spell the historical reference as commit 1562bdef9251 ("brcmfmac: Fix AP
  interface delete issue") per checkpatch.

Notes for reviewers, not for the commit message:

* brcmf_cfg80211_request_sta_if() has the same early return, but it has
  no legacy fallback to reach, so I left it alone.

* The run above was with the backports copy of the driver on a 6.12
  kernel, not a mainline build. The changed hunk is identical to the
  current wireless tree. I have not tested other firmware or chips.

* A change of this shape was first published for a Netgear R8000, which
  has the same chip and firmware, in patches/861 of
  https://github.com/88plug/netgear-r8000-plus (GPL-2.0). This is an
  independent port to the current tree and a re-test on different
  hardware.

* The downstream OpenWrt pull request carrying the same change is
  https://github.com/openwrt/openwrt/pull/26697

* If you would rather not print "not support interface create(v0)" at
  error level for old firmware, I can send a follow-up.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 46714d871..87aabb7cd 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -760,7 +760,8 @@ static int brcmf_cfg80211_request_ap_if(struct brcmf_if *ifp)
 					 &iface_create_ver);
 	if (err) {
 		brcmf_err("fail to get supported version, err=%d\n", err);
-		return -EOPNOTSUPP;
+		/* Old firmware: use the legacy bsscfg:ssid path below. */
+		iface_create_ver = 0;
 	}
 
 	switch (iface_create_ver) {
-- 
2.48.1

