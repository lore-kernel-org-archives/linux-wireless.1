Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796063550;
	b=X0ufGvtYF7Xt/1i/2YZ3Dzgl7IbhgLk7SVFLnxkvbD7FiigLAiIASmWI5zyaxNw4B1GW
	 IJvGn5ktSG8/TPiso1igraOT/aMWIPxcAFoJa0p3E3+5dg5HjajQzCCNLyBcJt7GSDR29
	 1ZtuQCeF/wOoJEQa0bE3VcghLG3QSlJuz04dS0YxOEH4Y69D/r2tklinO+0F94cJSiuTG
	 DR1Qnb3s73WTeBYq8MVUpMcm3lxMpeP8MpDBpd7QUCViMfITG+YmhvJvmdX+M2xB88YaV
	 t0p+yGMSE2HYDFscPNfcyTLbvqLwkq6EujHLrRy+glfRgsAxTVmdNAWU+suFL4xKUng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=A73qwvLikcGL9en1neb8lrQm0T/ggQmnEUuvHUAr7v8=;
	b=akSKKdxptSrTnpqtLw6jVS9oA1Pu3859pcvqqn9q+VqrZAquG/0mBCHnBi6jqDG9ldvQ
	 /uIJEUkhefcX+c+Z2YD/pIdEFivb93sG/oMB5uupGUWsU5SE3kT+eOYAXSf4eqyf7b5hR
	 KKFRzs9cBN6frISnWvFpibiS/1eRzVa2qIYisHBdjkUmzCAuA2v3pATHjOjbHS6zk6a7G
	 tzInWatKiKCd4jTDPuLDkL+e90gQt9JalUxOVOmvmZAiY6aY2KyjA9wm2MJJGKkS4jzEt
	 qT96wHQpp85Vep3wq9pkjRwCF+y0GnophdaXso2TnkDifzxmkmD7MZHlM0GNSZFOqxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZXFWZFro;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E07606A320
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 18:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E07606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZXFWZFro
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so1987738566b.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 10:32:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796063548; cv=none;
        d=google.com; s=arc-20260327;
        b=K6Sgd3lFDyrZNGPO/K8D3A7OHJyiMXlZ9Xklz6f1Ia243qFQvHVLTdJoeBhU5hgowx
         3v7IQFlzpShU0GJwegu56nhQWEIaQ5shgYWJFUkm+fbcbf0hFX7lA5d/ot8JwasrBar1
         X+ELwa+frLPRRUiUURdfgtzCXdOkDWqwpuXRP+cJMHYciIqE3z56YpeJILlA+/9o5EcY
         nAhfrxxAKb2iZk3L0yMNTCPWKJ8cPbvxjH3pfJDRmtC1uN9RELz3mL0W4NvhVC5Awmhq
         nELQbAmEnYIgiL8rTF0LvCTWlo3Yajt12LNCQq6342qSjSarc6Ktk9/pFbaILmoV3IVz
         JVHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=A73qwvLikcGL9en1neb8lrQm0T/ggQmnEUuvHUAr7v8=;
        fh=2OtDbLj+DyS/wbI+ZtbYSy2qA8h7ljLpZqKYOgvie9A=;
        b=oahHGyNVJnUaw9QkfeX6039cIhuUrde9x2CsWZHY1+AbjJjvPJEw8auStiGGY6LajE
         WXTHNFH3IdqZCzvgJfpylEPCFLi5Wv/ryy3/8Wf2vfFs7K4El12BTp/dCwWYPYaj0LfK
         cWR+W2QW/svsQaIc4SVWqgWiDVGNdNhfhmMKzL0FPTJrT5w14SbixbIy9lI4l2kTSoJt
         2zj577rMIc4MtZ88YUsHKEDJAGy5lnYMbE64aE0Ttbtv7wEVU/D7Fl8NjdEje3PjwtT/
         WL3rTA6iwAOicNw4536rSbbh2BPXNNEdVhMqy0W37e6NkIfV9dhiFygVTy+5T00TFBvI
         h+Hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063548; x=1796668348; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A73qwvLikcGL9en1neb8lrQm0T/ggQmnEUuvHUAr7v8=;
        b=ZXFWZFroKWSKPuRCUO3pVT6zQ5LYLWjBT3uYajZilQECQN82vrbhzTF30P/heTtu2l
         ZEffauU5ftn1ZOqHT01ZNMLKjAtVoERgU276gXhdoD5D52XP+My9ZcDgsFH5T6kY9hAt
         ryKhYP7sD13AFgQftEq+1e6jDVLA4al3zm3JuiSPOEWmylcmC1lbYA+J2+mvDjQ5TXbN
         rEkeottpbQRwrCK26yWaFCFtgGltSYbHwYD2Gc94NK3YsjhAVxR59k+PIm6ccr4JHrF1
         a4aTIWWK3Q24rACYgfwlZABUvNS8qFEPUE+Olt8ra5HkukY91hkVoAdxU1/2wfn/jllV
         jMMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063548; x=1796668348;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A73qwvLikcGL9en1neb8lrQm0T/ggQmnEUuvHUAr7v8=;
        b=oDb8Ka8yAVRX6YgLWAYWyNt2nMYRoEUbvXJEsUGS3lga9Cq6m/CucLHt05JOP5VEqf
         Zm2WmadTEm8JjdFb7PRsod84q4+rYJ4XTgnT0KwS+DcfzThHeurITOmC5ZgI/PSQ+dq8
         c865UPcVd/wVR8DBC0JswagIGAxPKuDuktTqBetKqS4utjqpmhnR+EmOWFkFMXyVO8Eg
         mDl/D0AbmamPiBgdEdvk9+55PcaHEf4KoS9yURG5GZzjNQ2216OCez+SeTfS96NBbP4U
         8j7titA+UfAeta3fup2Jomc5aPQuphouIUYPTeU2KQcx8YXP360V/CwEKlxfiooVHG0D
         1Agw==
X-Gm-Message-State: APuU4Z/oiSNiJzENPu2E3cv6d2YAdrkhsNvJcqxMpBaPufpzLf2Yazx4
	/DNOSgWTqLizEwEzQ4JZ/5GgENP4GkrkYDXcs8kWZbRn/EQc2/rhhLtHbHusz51bADewe/Md/Nl
	gAOTOd+WCev6qggbBwr0uhLXuEX72SH4JgWLJ
X-Gm-Gg: AZFdTZebtP6o3klpl5z1waaMNtbaoDzDdN2m8XEkH5KNAEJ8mNUjkldSl06K5/lZvR9
	+X3r7xnpTIoMYqWmuYxUd69nCRkHu7KpxE1ETXQHfpvkf43KzR1jIDJvF6YuA5wzsbytPDWhNIC
	sHUhYltvpxpVgAxx0iEXtWQ2oSzK3/UfHYUqEIFsE0sUuv2/mEW+IXr7raqxy4NtO0h/V5tH1iv
	G9jfRvyvTT9WJSk/OSWdAAdWtGDzwmwg8kD0E62OR6hllVYHP98WjZuQdxvJyv12CiqIJ3dWLtj
	2aHamtzr29slu3EqSgmAlj+I2pOYiibMW5VPtom8PtKy9hGcs4p0uxKdbthCM1C3uwhr8lwEaV/
	C0234FvUC6BiK9HSa/t+5YkANZcmf1ouBsIGfDP6KkrMDP1x7DLwFTbu+KEkE8+UjxWYTVPr243
	s7DOD8ImU84rNBPiAtvus=
X-Received: by 2002:a17:907:c0a:b0:c51:5589:31dd with SMTP id
 a640c23a62f3a-c5155898474mr2652225466b.22.1796063547953; Mon, 30 Nov 2026
 10:32:27 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Dominik Ostafin <dominiq592@gmail.com>
Date: Mon, 30 Nov 2026 19:32:16 +0100
X-Gm-Features: Aa3M54oAlK7UHxliAWcI086IiUnkzyjNTJLn2w0G-oSLtigZaDn1NmktQWL9-_U
Message-ID: <CAKJopGZJYz5Ygwu9+Q5_QfFCxKWHntCzyN8sMfdse==Xvgg9Ng@mail.gmail.com>
Subject: rtl8xxxu: group key in the wrong CAM entry breaks broadcast RX after
 a GTK rekey (station mode)
To: linux-wireless@vger.kernel.org
Cc: Bitterblue Smith <rtl8821cerfe2@gmail.com>, Martin Kaistra <martin.kaistra@linutronix.de>, 
	Ping-Ke Shih <pkshih@realtek.com>, Jes Sorensen <Jes.Sorensen@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm hitting the problem Bitterblue described in [1] (group key's
hw_key_idx != keyidx), but with a different trigger, so here's another
data point.

Hardware: RTL8188EUS (0bda:8179), station mode, wpa_supplicant with
WPA3-SAE, Ubuntu kernel 7.0.0-34. rtl8xxxu_set_key() is unchanged in
mainline.

wpa_supplicant installs the pairwise key first, so it gets CAM entry 0
and the first group key gets entry 1. The AP alternates the GTK index
between 1 and 2 at every group rekey:

- If the station associates while the AP uses index 1, everything
  lines up.
- If it associates while the AP uses index 2, the GTK sits in entry 1.
  With SEC_CFG_RXBC_USE_DEFKEY the chip looks up group addressed frames
  in entry 2, which is empty, so they fall back to software decryption
  and things work.
- At the first rekey the index-1 GTK goes into the next free entry, 2.
  From then on the chip decrypts group addressed frames with the wrong
  key and passes them up as decrypted, and mac80211 drops them.

ARP, NDP and mDNS towards the station are lost until it reassociates,
while its own unicast traffic keeps working. So the station looks fine
locally but becomes unreachable for other hosts. About every second
association breaks this way, at its first rekey.

In the bad case the mac80211 debugfs key table showed the group key
with keyidx 2 at hw_key_idx 1. A broadcast/multicast RX counter on the
interface (nft) stopped exactly at the rekey.

As a workaround I keep group keys out of the CAM in station mode, so
mac80211 decrypts them in software (my mail client may mangle the
whitespace; the clean patch is in the repository below):

--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -6932,6 +6932,22 @@
  if (key->keyidx > 3)
  return -EOPNOTSUPP;

+ /* ...explanation... */
+ if (vif->type == NL80211_IFTYPE_STATION &&
+    !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE))
+ return -EOPNOTSUPP;
+
  switch (key->cipher) {

It has been running since 2026-09-25 on kernels 7.0.0-34 to 7.0.0-44.
The bad case survived the rekey that used to break it, and there has
been no broadcast loss since. The patch and a build script for people
who need it now are here:

  https://github.com/demonik28/rtl8xxxu-gtk-rekey-fix

Bitterblue's approach in [1] (group keys at hw_key_idx == keyidx, like
rtw88) should fix this case as well, and I'm happy to test patches on
the RTL8188EUS. If a minimal fix would be preferred for stable, I can
also send the change above as a proper patch.

[1] https://lore.kernel.org/linux-wireless/b47a1c95-60c4-468d-9944-c59546e082bf@gmail.com/

Thanks,
Dominik (demonik28 on GitHub)
