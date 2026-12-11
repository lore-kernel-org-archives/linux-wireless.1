Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797023594;
	b=s67G6xwTYLUXeE2w7qJyypu4D17/3aKZPqCQjK/YYRCOaA4hxEVSF1K/h334+rIsGfVV
	 JNrNjVG/6yOHc6GUgc4W3kgXfm6fpX+xyfJmlkaC7uvXMVvIddwu9F8TkFsym+0CVQ/0o
	 3QSuww5I0USGyA1BSl3eryEFXqFThIyebjaLNiTlqLx2NRSs6lOQyigyEEJei1FuPvRWV
	 h7Zi1mSH1Fl2pj+A5ydBUMA5C3+SvHOVxAPn2u33cjFo96m7O8TQ/RHWJ130pA8vzeBQ4
	 obGkBYOIEl6bzmqSb6ho0i+EohWfiS5Fe+Wxoshrlmf90dCrP7zLz7sYQSHx+zr1e8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:
	 MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=FSmPalPjt09qwJvb1jDkalRS7gdGt16ZQjk5mf3cUB0=;
	b=2VWfxpXacfvgwdiAmS69CNGbRQBUePfnNEHLZfXKGjL2nfX5IeRNlOEwVmFntKvDPo7O
	 VkfVglVRvOfX3uuUecPsObUMBZBmXf21Uf02XzbXzbKhRioRMunF7XWuMeYKfgW+ur25N
	 zHIZxfb7HlX3tW14tUKwD7wKarCJaiMEyAVKJ6opEe/PKNPTe04Yi2KrSVKLzJw+giWvB
	 MHDhaYKQJAQD6xC9lTxnGg155LCF6l1BaknCo8ZA70kcB5CzAl2O0vDCZO6OW2Uo/xBnI
	 mppNYn0t3kG2BU07y3IzPMd3+YYVMpAiR5z3uV7clhuON79T70AHyDWifSHxcyofSvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1Ui8rWS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD73606A329
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 21:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD73606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1Ui8rWS
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9495c633eb5so88393685a.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 13:13:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797023593; cv=none;
        d=google.com; s=arc-20260327;
        b=huAGOvEDlZ4YhF+M5coX56SOqp7TfToVnrsydj7tUv+qYuaRs410O+EoLR7m9Z2Bkk
         xOxNbWQ5eQVo+n/AmDuG8zUCPga5Trf6xbw5/314k/NwRszgYx9eFwpCGHnlDqkozbPY
         V+PwT4zQjtbpL3frqU0MT+rC0pp4GYSgz1iugQo8w54760URbDpTfb3irXwbGm/TQytn
         HmhefmBprIFbyC8WJzHy6lrcKl4SizIRuemO6e9r95KkYqPBwljCuHLm491gPeIjTVX3
         9SljVRbmAiYCLRwuIpWkWapLOqyKJKO4oacOJ4eLcktWxABYUNz175X0u5clFo/T1Wou
         m2kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=FSmPalPjt09qwJvb1jDkalRS7gdGt16ZQjk5mf3cUB0=;
        fh=yyQX+eEV0bxT4hCT9l+IoWE4CDq6oxUqxARlbi7vkOw=;
        b=sYUTg5ttUfoGazY4g8B6NZRzloBUp+uWpAN8M7SBepn6/SbNsWlDfRrvqWjPofhRwI
         yp4pJETlU/VDil7b9GEmyuHhgcS9/4K57rldypamYh0rgwsH/LY3hgv+594ADotn/oH/
         eT49ODt1khMViCXiYi/nUjZBwAfWmUYItTgiv08c5OLCFznykOwCsHooxQDjE9tzS/Lt
         pVv3aWFA34ghWl/0Xz1wlge+EN5aik8al/H27hEWXizw24pl89BaWECviDCzFVlKrEQK
         sXTXnHqUC8V/oUi5RVL+8OvmG02Xg/4lvC4P4Wy5sAhVc5qPhig8mOKiDV7az7qqZB/w
         KkDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023593; x=1797628393; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FSmPalPjt09qwJvb1jDkalRS7gdGt16ZQjk5mf3cUB0=;
        b=p1Ui8rWSRXLJ2FUJp1KkUegvFOVSGKTMwAZbDz+JyrtEIVbV4GTNKadsv0ZBli1Oac
         OiRybGSZT1XcPPs5/OF2+hXzAyjYn+7hwpyJ7Hxj1Zb8MC8GI56P5N2NGvpcGZ+lPbNi
         C+teIlZx7JcFkHcw3LD0ZfFhRCRDvBoY9+HoP3JDZyKo+X1Ujz1N9sCmlzG2ynacx7Zw
         tos58Ak5op17S7Lak9SkUrfPgWyi9jJGiYmlD4k8z6xn20NXt3DNDpM0HXI8owV6evP0
         4GwbkLzAziAkkR2I8oqTUbJz1vKz9aE4CbrgGAYhyHMafuUqnKv0+3R0eX5xz7F2TRLE
         8zxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023593; x=1797628393;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FSmPalPjt09qwJvb1jDkalRS7gdGt16ZQjk5mf3cUB0=;
        b=bxe6ZeiMBsyVE0j7FXKH0golJUz+8VAxLp6/x3oLHvjR50Yayh1RmLMXQqlC2AkIkb
         pMIxb/TDJlSNqNf+nj8lt7ruSEmZp/TWrSeNZAbSxdNjZ1snNIpwCRuzWaxQ7KtfNu0S
         EaBMYydabT/TLXtFHdcp4aW4ZakDBhHF/suMIXdfdASc80SFlGzO/xKuoaX6Z/4kJyjz
         L+8aO2L85ZQ7t+vZ2kPBoKRRS7Hk0hk5FsB492dZmhoY3SgiByE+UQOYhBfbKk7cF0wI
         bQ6sIetEeeBy+GI8llJW1Ibm5ijpfQhsv3NymaS+Cf5VRUks4hX+R0IRhUDVVl5wcVwG
         gZkg==
X-Gm-Message-State: APuU4Z8JAhFh+JBizJTXdzrMdm8f+hKK9gZsrb76XUazqmNJbv8q5ZoH
	sxBd+X5PXXgO27gdiDxJp2qc03GTWbn+yrBKrjSo6qVow+XhLRC6ZhhlysMk7dWLLR4wTQrkyzO
	bknAwSR4+37Y2NwrIGjyzXNvcJ/aOuOahCxSt
X-Gm-Gg: AZFdTZfb8tytc1mR3ZXQNpCTFXeg/Hr+nQ1xaOGb1f7FzneUnubU8RRmtXQYNaZe1/F
	+NIdR4+sh3l6cn+BdEH0a5lP22ZoKp0ziic/t/IDK2pCPGSVq/yc9VGJuAfeQ2ZKcCLoBn6CkER
	m+3gfGOkMRyxaf/lF494VQxzdh3IEZfdUA4R4VVmmPRfCWMpdRymVki71ex25o+kYTL0owNFDyp
	Nwu98NnQAdnNa7T19j88P5cEegUa1japhYliIUQBWT7eJQ3cF833gTvyiSsfzdyL1ltI9jlieKR
	t7Vl3AtmB4QwdpulURWczcYHBAuQGBrMqBRvhb4m1Yy4K+oA5BjIDL1C7KqJ3IfuaEYQlA0aoH/
	I31Rkx7tgNkKdprRV881vgsNMkbrQBs5zw+DWqJXVamiBTmMJg4wQ83sCYDdXW9nBJr/4KkV4KG
	4LeU1iCsjyHsV7iXueuN6z2EwufgSw3VreqsYSqsmsQfl2BBUR8A==
X-Received: by 2002:a05:620a:4712:b0:93f:2cf4:e6dd with SMTP id
 af79cd13be357-94ae6eea6dfmr624331785a.51.1797023592487; Fri, 11 Dec 2026
 13:13:12 -0800 (PST)
Received: from 95886125678 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 13:13:10 -0800
Received: from 95886125678 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 15:13:02 -0600
From: Will Hampson <hampsonw@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:13:10 -0800
X-Gm-Features: Aa3M54r9o77CRCuSUba98OlqavsAYooLSOB4xS1GMej7h3IzSlwjrclBLhuRURY
Message-ID: <CAN=pWWT-XZaXEHeFx0dRVyKx1DOq+OGiQrxCxL=LgHXoQ2MLOw@mail.gmail.com>
Subject: [REGRESSION] wifi: mt76: mt7925: 20 MHz rate power limits set to 0 at
 probe since "add regulatory wiphy self manager support"
To: linux-wireless@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,

I used an AI coding assistant (Claude Code) for much of this work. It
drove the bisect, wrote the test-only debugfs hook and the test fix,
read the traces, and drafted this report. Consider this a proof of
human: there is a real person behind this report, and it is not casually
auto-generated AI slop. The bisect and root-cause work took about 11
hours of active work with me in the loop, over two days and many reboots
of my laptop. I ran every test on my own hardware and checked the
results. I've been living with this bug since August, and I've tried to
keep this report to verified facts so it doesn't waste anyone's time.
I'm happy to answer questions or test patches.

Since Linux 7.3, Wi-Fi on my MT7925 is very slow. Pings to the access
point average 300 ms to 1.7 s, and tx retries and failures are very
high. On 7.2.x the same setup averages 8 ms. I bisected the regression
to:

  e9f3f1cc133f ("wifi: mt76: mt7925: add regulatory wiphy self manager support")

Its parent, 9ddb7487aa7, is fast. Loading mt7925_common with
disable_clc=1 works around the problem. I found no fix in
v7.3.6..v7.4-rc6.

Setup
- Framework Laptop 13 (AMD Ryzen AI 300), MT7925 PCIe, ASIC revision 79250000
- Firmware: WM build 20261016233029; patch
mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
- chip_cap = 0x132 (REGD_EN and 11D_EN set)
- Country "US" is set from user space, so regd_user = 1
- AP on 5 GHz channel 48, 80 MHz

Symptom
In the slow state, debugfs txpower_sku (units of 0.5 dBm) shows 0 for
every 20 MHz rate:

  OFDM  : 0 0 0 0 0 0 0 0
  HT20  : 0 0 0 0 0 0 0 0
  VHT20 : 0 0 0 0 0 0 0 0 0 0 38 38
  HE242 : 0 0 0 0 0 0 0 0 0 0 0 0
  VHT80 : 28 ...   HE996 : 28 ...

In the normal state, those rows are 36 (VHT20/HE242 MCS8-9: 35).

Cause
With MT7925_REGD_SUPPORTED, the country is first applied during
wiphy_regulatory_register():

  mt7925_regd_notifier("US")
    -> mt7925_regd_update()
      -> mt7925_mcu_regd_update()
        -> set_clc, set_channel_domain, mt7925_set_tx_sar_pwr()
      -> regulatory_set_wiphy_regd(US)    (asynchronous; reg_work
applies it later)

When the power limits are built, cfg80211 has not yet applied any
regdomain to this self-managed wiphy. So every channel still has
max_reg_power = 0. I logged this just before the US apply:

  wifi-test: band 0 ch 1   max_reg_power=0 max_power=30
  wifi-test: band 1 ch 48  max_reg_power=0 max_power=30
  wifi-test: band 3 ch 149 max_reg_power=0 max_power=30

mt76_connac_get_ch_power() then returns min(2 * 0, 127) = 0.
mt7925_mcu_rate_txpower_band() sends a limit of 0 for every rate on
every channel.

The firmware seems to keep the lowest limit it has received. A later
rate-power update with real values does not raise the table. Only a new
CLC download resets it.

Before e9f3f1cc133, the notifier ran after cfg80211 had applied the US
database to the channels, so the same messages carried real limits.

Reproduction in one boot
All tests used the v7.3.6 mt76 driver built out of tree. I used a
test-only debugfs hook that calls the driver functions directly. All
steps ran in one boot, with the driver loaded once:

  step                                     20 MHz rows   ping avg (50 pings)
  after probe (stock order)                0             1772 ms
  mt7925_mcu_set_clc(US,0) + rate power    36            9.5 ms
  all channels max_reg_power=0 + rate power  0           271 ms
  all channels max_reg_power=22 + rate power 0           322 ms  (stays 0)
  mt7925_mcu_set_clc(US,0) + rate power    36            9.2 ms

Tested fix
In the notifier path (wiphy_regulatory_register holds RTNL), I applied
the regdomain to the wiphy synchronously before the firmware update, in
mt7925_regd_update():

  wiphy_lock(wiphy);
  ret = regulatory_set_wiphy_regd_sync(wiphy, regd);
  wiphy_unlock(wiphy);
  mt7925_mcu_regd_update(dev, alpha2, ENVIRON_ANY);

With that change, max_reg_power is 22 on every channel when the limits
are built. The 20 MHz rows are 36 from the start. 300 pings averaged 8.2
ms with 0% loss and 0 tx failures. No warnings in dmesg.

This was a test change, not a finished patch. It only covers the
notifier path. The other callers of mt7925_regd_update()
(mt7925_regd_init during probe, and mt7925_regd_change from scan work)
do not hold RTNL. A proper fix may belong elsewhere. For example,
mt7925_mcu_rate_txpower_band() could skip the max_reg_power clamp while
the regdomain is not yet applied.

Separately, mt7925_regd_update() hardcodes max_eirp = 22 dBm and 6 dBi
antenna gain for every rule. The firmware rule data may carry the real
values.

I can test patches on this hardware.

Thanks,
Will Hampson

#regzbot introduced: e9f3f1cc133f
