Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797131367;
	b=WSsIIWnVqP8aeDfJtqFWiCSl22uWJWSAYMhdZDF1vyc4gTfGyKCrCp/Aq4c0TD+QdkQZ
	 +fmzahqsOgxUIa74vtnAnznNtjqZ/BU0CABtGy5IZdzNFT5CBRpMK3Vfb8TOca1cN2ZAg
	 ZgNbC/3OKcK5qJAn+QKpBUezbC5VtO4Hs+EjphPbVbN3nTT/2/39LhSW6f6D7y1qVBn6g
	 pUltgTzsUWHchKXS0k43rPNHO7nPBNtUO1nA2B++o56Y1ZPpLRj2D9MIqyziawYjL1taC
	 KLic0ojcAtDxtE98lnSE+YeMT4uGUsxW2B8t3QohAA2A30QtdskIwOi9OCvLIQRd/nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=WtRc+0TalwiEFZglgw5aN4aUuRTCMtd8VxxW5KWpy5g=;
	b=fAhwP1dzpT9lOOl2mnL9gp3kqOZLf7oaQdY5I1O0AEi7Qz/vQRWEG/XiWaZOShQLETRf
	 S9FnkLswMmtlapnqIclMswh8FBfLsOFZm7VVTAEZ8PLjvDtDYbBfeXwB66eHN0jYI8L0Q
	 wnt63BjGkGrQdPqkyRAGZOQ8gcxWwfXU6WRqA0S8KcgEGgY95JwiuK+DehCf2Bl/UwHBY
	 wcp//yYFEsHiiUZa2ZmE/GHuBJuoB40gjhEghwLH8Kf1dAxJnAqEuXFn7GBLDqPZW0eRR
	 79JBSMo/C6/0Q7vKS/pZnNjj6PugEdIkUBdhtr2EfZVtQngLxA2kipvtBw6ummc5xaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiPQUkVN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C0A606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiPQUkVN
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0414c1062so12283425ad.2
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 19:09:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797131366; cv=none;
        d=google.com; s=arc-20260327;
        b=TjtgZZM7/zIkGDvb9mUjA8F0agYM6cMo0PnHJlqtdscNGg7dGZq1Bfdm1UeY5/Vbni
         P2MA1LlWbJyFZtGHopYtU9pMr8UJT3M/Upvr6yBLFwA8JiGIxWD1mVPruKQAobK2AsOu
         F+H80nfADWoq0U9eNgVWFPErlhpTCeu4ik/7fMZVbxxI//PneFkCrZgeOIyjL3TFktD3
         gCorO8A08rGPnFGBTOkgl6roABSqmH+tgh3aUZFcoHdYjreMvQ/byy09COZonoef9uEa
         S8QTBU+o7jZdHWUxKRUiSl4ho32rm4yl9TiBgTvh1WxrTnNbGtVZFhwzNdv3LVXbAx8I
         sdHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=WtRc+0TalwiEFZglgw5aN4aUuRTCMtd8VxxW5KWpy5g=;
        fh=z9LM5XlS+XSA76mrdX+wpUuyaRzg5TsXqzp2q7AJpSg=;
        b=QRo82oqpsdANplhNmAbbGyd3PSJwFjQ6ek1L9wy3QtnALFqh/EzQ/wUSvQqPfd012O
         YyMslBkbi/hAInJMKcmrJaNKDPY0qfJocsxtgpxfYddOkDw9kheXttPEdIOXhXfuoQS0
         2GBaOqedLQnAwmOt4IpAXZNm8IPVzZ+C+roUVIBEBrQkTiGfymIULyxiMQUOA+O5DHUw
         IkMPOQM8tnV0K/TnWgUMV4arrk0TXlWoGE4Up1GY+HAzoqJ+vSG/2bd9mzTwSd3SASXP
         bL7VTFJ82u4LdVVIiZvvgmkLoo86Q7N7N+vnxBzjaGYfsdYY36FhR4wU5INE9NTzNIbw
         AbnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797131366; x=1797736166; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WtRc+0TalwiEFZglgw5aN4aUuRTCMtd8VxxW5KWpy5g=;
        b=hiPQUkVNP2hqwPiGlf3LNMtjDL7SLOql9088lQ5j0SjVb4yXFVzZTeRB36Y8eviQ5Q
         iD1RD9ayOI9zV2b2exZ9pXKH1wiEDUFP2P+VCiOuuAIbJe/gM35Pf4gNPQ3wgP0QAY6n
         13sZcxF03N64UYs7z5LrQS5xIIxVTLtd49JBOBefSq1zRQNnaIrYwpDkMWm08E1uCMm3
         4B/xoY03GU1fbY5+xmWgWgdjsrfukhlymIeS1xCQQgn6qWNLrepGqRPy666THAt9RxZ6
         UQ+s0cBiuaRiinBIrDqWea1gpAQaY2hCzXT/Njgacj0eSw2Q96lAs5lTH7XfuUrWCz5u
         N27g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797131366; x=1797736166;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WtRc+0TalwiEFZglgw5aN4aUuRTCMtd8VxxW5KWpy5g=;
        b=OqOl9jdpJpqILZA1lKjsGcA0gyE9Lp/puYU86V+XEcGpThVgnxhffwnRjY7hR+P1gx
         kHEp4bHmBJPMZhqST4jYKbYnpnVxng+MG6Q1cXpYwenxffm/VTbnBhwA77tQv0S16qYb
         WYW1e6xD0MjE8lOjWFWbn1RDGGB8mBQsuNgCkKlEjnKQgNwNH2G2GX4b+i6t7PbfAyjd
         IOHn0uy6eys4L/FQBQdnKr4u+8Vlx/BBh397dly6+VtklBLEKgK7f4nn2IePt7YxCVHi
         H9+t5TfCINBwZhidX+YVWANRdqimXoN0745D2TDx7tFYg5Xq3ZrPGGjjF0MsiJC+8bvl
         d0sA==
X-Forwarded-Encrypted: i=1; AL+hErFnzXI+0gh4G09gBcnaEUZfixB1qYVA+OQTFr1pgcqsablGup+TyNN2u7D+NmzpARoP1PE5PqE/Ne8yJ2pMPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7rpr/X3T/4KmGHlNkdZeAS6xG62udadu4cvarCMrjmdN6Vh5p
	AUyCGzXEcssL5MyPbBhADpYwy+dZLyJs9YRZrW9EUm15eBdNkVbCPAlohFAEWEkQfDrozuShSkj
	OVf3KTQiVq1D/Bvf0mfTKXO2m65Q/BXw0HGst0GxRGA==
X-Gm-Gg: AZFdTZdIDITumSkBBaZ3M2V9Npst0139gQLKXb+sXXQoso+C3g3hPzkyrUuUj9P6oEN
	imfyrAGNn9zgB3YOpbqugMH/QREDt6ZhPYFbV6U3i1izD0vytpcRuZNdpPUKava347QRgcYtgWG
	EZaarBWd1bFS2++CBV9YxZaVSgc/kaYzz+RYtOHFoxhwVpSR4H4+gaWrBw+Bub20WJBoO7qJCD4
	Rcrl2R9xd9AwbQ2Uh7BPcNsVJySlvbHBrgAkOlFmwduT65PixHdhnAgYudBo4SJtC8NelAtK/xS
	MIdYtA8t7/DqCx2OeuWHUVDojb423n/PE4AXLFBCGiDjuhoZvbkg2qULPrW3u8IbJ7wgw+DDWPj
	UxeDCziVSyxuQT9sjyCZ83UE336xD9j9VF2rEPNm+PzkJTbLbmJKyS9vVWbHGFJPljv18YA4dRN
	+9a3proybn0bjVVBtigjX357es5A==
X-Received: by 2002:a17:902:f606:b0:2f1:8fcd:80eb with SMTP id
 d9443c01a7336-2f49f3890afmr23202225ad.8.1797131366361; Sat, 12 Dec 2026
 19:09:26 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Saathvikr <bicoll638@gmail.com>
Date: Sun, 13 Dec 2026 08:39:13 +0530
X-Gm-Features: Aa3M54op_V_aDvRjpW7J9RWQ_QA4WMuaAizjrOCMhAyTEU4HVxmQLbNX98LbRzk
Message-ID: <CAKwd_0w36gx_bjU-2EjVqhKSEzz9n-E7dVaitT955BK8xY24nQ@mail.gmail.com>
Subject: RE: RTL8851BE 5 GHz Wi-Fi chops during A2DP; coex falls from
 WL_5G/FDD to FREERUN
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Saathvikr <bicoll638@gmail.com>, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for the quick reply. I tested the patch "wifi: rtw89: coex:
Disable pre-AGC for out-of-band links" and it fixes the problem on
my machine.

Setup: RTL8851BE (rfe_type 0x2), WL FW 0.29.41.5, kernel
7.3.8-1-cachyos (clang/LLVM build), 5 GHz hotspot ch 149 / 80 MHz.
Two corrections to my earlier mail: the kernel is 7.3.8, not 7.8.3,
and on 5 GHz the signal was -41 to -46 dBm (-30 dBm was on 2.4 GHz).

Before: with stock rtw89, A2DP playback on 5 GHz repeatedly gave
beacon loss and disconnects, and btc_info moved from
action:WL_5G/ant_path:FDD to action:FREERUN/ant_path:FREERUN as
soon as A2DP data started.

After: I applied the one-line change by hand (the context in 7.3.8
differs slightly: rinfo->link_mode vs link_mode[RTW89_MAC_0]) and
rebuilt only the rtw89 modules. With the same hotspot and headphones
and no btc_manual workaround, A2DP played for 20 minutes on
5 GHz with no beacon loss or disconnects, and btc_info stayed at
action:WL_5G/ant_path:FDD during A2DP.
