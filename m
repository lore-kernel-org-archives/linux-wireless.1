Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455806;
	b=H6F0cpTjDD9m8rxc8kbC/1xCkLyam7z/38YxDxMejHCPiwZ0NhOl5sbm4zt7yVBgInMP
	 N4YS70xSJStirVI/7/IKwOmWJ2QVDlkT28ewlu6ot7X70igOo2MI0uB0NqtL1Y4YMYOGM
	 WfyqmSeSF2nIkDJtKh0qy6WoN3T0bA0nynDxC7J7tZNFnbpulBorDSPEABtllWeBmFZfy
	 frksbVbST2LpuQ44XG/vkCD52ovEO5FPp3AhQGgrkHAHFdJKWqAWHcvrx/L1V1gYhvrHn
	 RM/ozbhYt+GpZWR+uaA6luapWz1vNsqcLS8aRT2//8vL4uZ6DfKxrtgbW6yYqSG4QKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
	b=SucS5UwkcMO+IP4P+CQH5HklUauSUVOgF27HM6SrI9SOW1tiGCE/j9G7Frl8kl2lq1ze
	 gWetkZU+4q2KCn86usnNhwwhGD9ysoZBzTWQmwqdEpklnBhhsM7k7its7pqz7UrIfDV+8
	 3e7mgI1/F+f42IC+49Gq9dA2KwDDTZU/8ycnAfE9pcuYCqubthxGs9pW5hqRNT8XKSp98
	 ucnavpP+b+5nMD+1XnfX5oPpxTyHenwi9dSb1fInu2++6vlwE/teEmQqIcMhiWms24J5I
	 vEAFatG0PNpjL0MFh/OGDmHksl6LY0zcS6CwLg597hhZavogkCznXLJWQpQfynS0Jvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nli2cuZw;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337DC606A324
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 21:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337DC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nli2cuZw
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso8524a12.3
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 13:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455805; x=1798060605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=nli2cuZwirouNx5dlPb7V9w4LjevTWD+DX4g/aFFRikQetxbwLTlKdTL/pMq4uObfC
         irDj/5m6a8Z+o382EjrDy3HtHO4LT8NCr9XP6/snpwPD/mhGkW1QSSoCTVDM/tfxLo98
         j8GR0mFN+XJ9c1av9oSbxjpi3LEjYuFyaX6UmBU1gzHK+wC1hqieeeFYZ6vjjrt8Vipo
         D7JAcgxm45JdWM74xH6fHP50/AeRNzlmuUyNYoVtvj7BccNbFmyKpevTlta1F/9J/Eg1
         9fmSjoI8069SBHRn2T4mKWjIxSgf0u4h1ID6Q0BLshlP+1FMuDG0YTjq3/DBL18oBQir
         WhLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455805; x=1798060605;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=n6cQ5XIZa639N62ulTnuzpM8E4sKjFTQIcwchN8ETQ5cpAoRKCNi2o7W8Xi3IQA55b
         b8If6BlpBm9tzGHjKOK6VAufq+6RRU7/IG+mkiXsds2eUZw4jTJ8JprfHsPKBG3xBEAO
         vfnFw5AmmUFM6gnfhqJvnRkgg275IYnIwlD/WZOlGFCrjMDw4lysu9xhxGcIznHW2WAa
         tEpUSixikYLROCL0vFiH29ABqePRcS6On5+oJgbYuvCT/u86eDW9HPkmXwaAkaME7I3C
         KGDnuBMDEUBrNlULFkydkad131OQQn8luKkfoTmbch+1WPxAb9dN9z75Nft++P/qs3S0
         nIww==
X-Gm-Message-State: AB4q+uFpgVc6+jtSL2vAzJkNKi8Fr3P8a8dNzliK40d09AOFhMyiDLn8
	U4TgqTWo5gYOLDaCfpmgqzCKQiSfbsWZ++q1d8zakVS4/DCKbGvE6tzP
X-Gm-Gg: AZFdTZfq0iGsDlatcWetsfqaAJo14ZklV+5+aNHNNa5xG+n1mM9BGpMbGPLY+mGjXgk
	fhc4JvXCe8Cx4CZ39qzrtLlx6hotDGm6H+6HE3q3RgRinpI2VLXzIFF9C2Oztu6cPJwDNiYKdPi
	ruAG9TGZoCyt8r+2m5MmJbAO9knCfTEXqRiELBejN0pJfoR1ezQX2sEb98ILpeJSHXrk7CR+Dx9
	ObKqmelfUqIgqr07cmrdQ4Orjir8jGNVlkmm+nKuBK9PDJye1pD3IllS/xTVjlZpuJ44mQ6ITOR
	J8thx7gUPa7pPX5RTDoRjP+uLIMIcUFccmOcp+159GOWS+qIuAYVhfOfqLb7yeE7TRsjgpIUisQ
	WwKQkQtgBcQyXpzemX1+mNsCfc5l2qzRviD5qaeb665mTfTdrbXJD8ehHeTd6TBvRU90ExX/r3Z
	470tR0OIdNSAlXYFPwl7xaAe+da4Sh56oKl62bRwrb1DEOxg3D52chgzn+VqROLcGu35jtiOifK
	toY5AYbP/dITNl2f0nDOwxdE8+qAHalCIBOU8oiWPsdTwEFr0F86XIFY3bHoaGmc1vtI0Sql0ky
	Yyeja+kjZaIjHN/PbYZFtGbf1ODGn7cco64b8Z65T7eov+NK
X-Received: by 2002:a05:6402:1ed5:b0:6c8:7f3a:5a09 with SMTP id 4fb4d7f45d1cf-6c95e0c462dmr2609217a12.1.1797455804448;
        Wed, 16 Dec 2026 13:16:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650fc9sm2297661a12.11.2026.12.16.13.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	arend.vanspriel@broadcom.com,
	zajec5@gmail.com,
	johannes@sipsolutions.net,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	william.zhang@broadcom.com,
	anand.gore@broadcom.com,
	kursad.oney@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Wed, 16 Dec 2026 22:16:39 +0100
Message-ID: <20261216211639.224928-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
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

Hi Jie,

On Tue, 15 Dec 2026 23:25:49 -0800, Jie Feng wrote:
> Doesn't make sense to have two people send it. You can add my
> signed-off-by for the patches I put on openwrt.

Thanks. Then I keep sending the bcma series (v2 is [1]). In v3 I add

  Co-developed-by: Ho Jie Feng <hjf3108@gmail.com>
  Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

to the patches that overlap with yours on OpenWrt:

  01 dt-bindings: bus: Convert brcm,bus-axi to DT schema
  02 dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
  04 bcma: Translate core addresses through the bus ranges
  05 bcma: scan: Fix core revisions of 128 and above
  06 bcma: scan: Skip cores with slave port at address 0

If you want to be the author of one of them instead, tell me.

Could you test v3 on your RT-AX55? A Tested-by from a second board
would help, I only have the RT-AX56U.

One open point is the compatible: you use brcm,bcm6755-wlan-bus-axi, I
use brcm,bcm47622-wlan-axi, like the bcm47622.dtsi. I keep bcm47622
unless the DT maintainers want it different. Is this fine for you?

[1] https://lore.kernel.org/all/20261215223908.177979-1-wafgo01@gmail.com/

Thanks,
Wadim
