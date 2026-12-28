Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464186;
	b=C9Ad1LYV1QxLtpbByS4R6mCxHcQQO2Lnh+gvF4YPTdRNoa7fXDtwV6JodW4O56gXDfox
	 7lSvcb9FleockAip+RYiQyOG2L7/jkW2PjFHSYTZCp5S2SkX4Im8aFHKC3rVn9zf8rERn
	 3YecuB2e/tA7rbvcWhPY0S4JmzLntp50llfFlNnuKZpsjp4X4Za8q1AfAtRySk1Z4B0Wx
	 GzFHxoW3rmuSTk08cdPPD2YzX3sHEkZ/qYLE/g4dyZXhpujAyNwWHSuShqSrvMNbQ7em/
	 LQdWHNLK9THWCY9Ge3wqL+N5HQHx3v8eZZqdoW7O+edTsU6/bpx9KOGV0gzx8rir4Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
	b=DVXQodfrTADMSQccpuluSoXBS4UmGcD6m7zwhI0AzK1LkNh9zqNguVOdEjp1DJDhnsWO
	 aUUQQi1JjtJm0OfJBUa6Ad2tFHSlVo3aQnvPcFFSly+0Tdwx4D8AqkVXvKCxiUuIFuOw5
	 8zYRqX+yp17c93tJh9EI2nR6IEB9FZPDsC+fpZBlLx+6Z8FYH5Fwhr//56KkKbRufqM7I
	 8YVpcG8H4v0Ve0JrIyko4Samh7OnVydwBb+RdI9jee9Ku2Xeb8UgGdbRZ+z/Fo+QAqNuV
	 6WrkQnT2zrRG2dYZHCbMaDExI9jEhDvKRgEWrC+2srOADScNoEFVzdmRRy+42hy2Cew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF5bwawF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09B4606A682
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09B4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF5bwawF
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so8416734a12.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:23:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464184; cv=none;
        d=google.com; s=arc-20260327;
        b=KTqq51Dh4zBhEWt0GaKl7JOME56qKlRbpRdaaCBMl9VAnLxecLIpzXbNLwoGB797TY
         xkVdehXg91J1pdCQ3cprBgUh7w/ac/oUUeplk8szjggfKRPxjsJ5d4kLykXEUoYJUMM8
         N4IeC+XhaPSkqXcPoKb4iE8JFfXxaMWJJzH3xq9OTD7EQL1Wh4k5VALKd09QAKQ9CElc
         KhuD4sUnca5KfFFaZDNb0RIQACMDjXxKNZV3OSLVc0Z3d7XqLgK2cOcAjTp6vCtQcpKm
         k5ft31Few7vHeTLUhQQ30jZzbRdfRFbUkEtvaBT0cgz4YRSzTqgBWiWouT61mR29r/2D
         RzMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
        fh=X7Hd21lVyv1ef1r7J6T/SNbBJR8XriKdqHYaGYzv+Tc=;
        b=O/JjxA/IMXdQCe6oTJ+PfNcbjQ/fzSqVdGBF0OtvPk1RcCTAVtQ/tN1k2RCAsu7LiY
         FNOoj78WBh/VmumM78U//ksocv69KwsjyJCpEkoroXuSCkzHsK74MxhF5QG6/wQmX0t6
         toubCaA+9wd0axR6MM9Q3H0cWNSAQscGKjIE6OaZFBbJosEeQ4EZO2BRTaKkW5b347ZZ
         YjCstCYAMLNYSh9Ja9JqaoGDF4hV628gqkpaY9cjFAjszieDxpsyjLSi2nJO63+joSes
         tfbWiRrL/f1gkoKORPRVxnSZ4bkl/mbSKUf6aEvLwnMawO29xHyKkY3jQwvCxuB3mHJc
         3B8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798464184; x=1799068984; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
        b=VF5bwawFlicl6UO/4eEBxyHoeX3qTmB5FjFDyNhCKZNKW4yqbTnevSO4dVBOdud1Hi
         yuGzgB76TDfaUVQge9LCoNwcOWM5TqdD1isr/Wqn40JVeYViBdfIxVCUXIj+lu9CIp12
         IKIymbU4TroIlQsWRnBlGIwx1UEpyYTqBSkeBfRGv5K8XExGMt7qGFPnOyLD/M5MkYUr
         dl2qJTvKhBrK6mN7AANTq2/9xEH/Gl/xSWB/fqy6U37qzFooNLLI5gPfOJleDCdfmYb1
         L/U1zSAwvR+CIyJBABUCcPB1R3VALrrpin4LZ3y0k0cjPn+9ruas1EDMRRBWk5OEXmvl
         J49Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464184; x=1799068984;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
        b=rHuSP1Vq5m/WJBJHLZrr+0OYpFkA3JpmTTCK/Puveb4TK78nEPqHhUriTEh2CPL5gw
         elcS4pUlscvPYLsnwRXWjpWOMoQSSyEuQRZ8/UmJ9zgnd3M+YLVzN4uBFn7r2yn7Hdjh
         +HPmCOlQqM6WM9hJ+KCHSBJZ85Q+8p6iMPN46Wnib7UdP0x8XFFCYNaUO3XGB9yQbWqq
         9sxAwu1xQIMDUdf343lUVpC18QEsxSacx6dIP2UvV5eQ49TIV+kmVVQQuEd81RNoGhv3
         mhgBiQ5S31F5dBI9nhF/L9SMm1hWby9kheLmCUszTwI6atYr+PKHJLbC/y8N0kSVeiDx
         c0ig==
X-Forwarded-Encrypted: i=1; AL+hErHfXerICV5UAqcSS3qxqK83w/BQsDlY1zWb9P8PmCRd9kClPsYRd8bC3kyJTENj0Vdc9w801QmoecbJ7utfhQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlVJ6nlRT9TuGp5vbYbLR9ZlBUhIIXLogYCEHbP4WJ+ReI0OV+
	iO6rJzd+st/ZEqzIsQxHt7p/KJAt5eg7a/gpmZLbxfq+OEx2R05I41Hg+w3AahGKcF0bCPfRicJ
	IPh0Px9R4dVsxAJ+ejW0WRxTp67LwNAAb0BiOInMKSCpb
X-Gm-Gg: AZFdTZcrk+DZ9BdSMOlr0/vmB4msSm4qR7MSjsXpqBWzTXhVQxJc3PY8XoDDGfDz+ds
	6ulIMEBVEHgQqX9T0ZpX64tnC3kYsV7M7k2VcIGVQCQcH7hvUdMLNLG8Za5jBi4H1JxT6z0KvpU
	Z9zhrgfQi1aGtqPOTohqYiiEl/nfMq6nIKa+kBLvPnYxEvsjgJ9u+w2qSzx9WhKA4+0NuHVGCuv
	AXwbhec7sCsJzn9p3Cn6xUfa2bsrkYjuD4J2XHo+0rNgB+u3e3UWjJcaBF650Ykf64P1I2cekbM
	deoNkgwiXblOAxYVMkjyNYg5rYZyG2i4aDjnKq/FQSrLJOKqowPQN4XCwF8d7Ht/an6blKUoZK+
	1kA7rBR9dz+kJgzOP0v8nPNLRJR8rH/zdiSxeHd8yCAOWESMPiVoLyK/tMHDfB5YQG8YQw+CbRN
	AmXlsbH4NYN7OvRQ==
X-Received: by 2002:a05:6402:4347:b0:6da:7d63:98f0 with SMTP id
 4fb4d7f45d1cf-6da7d63a2a4mr3172751a12.17.1798464183773; Mon, 28 Dec 2026
 05:23:03 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Vincenzo Palazzo <vincenzopalazzodev@gmail.com>
Date: Mon, 28 Dec 2026 14:22:50 +0100
X-Gm-Features: Aa3M54pLLyXSW8DFJ6X6pGuGSIGMEnbojVxsc4y3fGwt4H6xPtlveDbBXwQq51c
Message-ID: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
To: cnfourt@gmail.com, nbd@nbd.name, lorenzo@kernel.org, 
	ryder.lee@mediatek.com, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com
Cc: stable@vger.kernel.org, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	mingyen.hsieh@mediatek.com, lucid_duck@justthetip.ca, 
	yu-ching.liu@mediatek.com, leon.yen@mediatek.com, 
	linux-wireless@vger.kernel.org, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Oct 25, 2026 at 10:01:18PM +0800, Gris Ge wrote:
> Reproduced the panic by injecting CSA-less "abort" beacon, works well
> after patched.

Hi,

Adding one more data point, this time on aarch64.

I hit the same NULL deref on 2026-12-27, on a headless NVIDIA DGX
Spark (GB10, MT7925 14c3:7925, mt7925e, WM fw 20251210093025). Kernel
is Ubuntu 24.04.4's 7.0.0-1025-nvidia, tainted G O because of the
out-of-tree nvidia modules. Ubuntu backported 7900da40e315 via LP:
#2129209, so this kernel has the bug.

Same shape as Andreas, no injected frames. A normal roam, then the AP
starts a channel switch, then the oops:

  08:03:46 wlP9s9: CTRL-EVENT-CONNECTED (new BSSID, 5200 MHz)
  08:03:47 wlP9s9: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5200 (80 MHz)
  08:03:48 oops

  Unable to handle kernel NULL pointer dereference at virtual address
0000000000000000
  Internal error: Oops: 0000000096000006 [#1] SMP
  CPU: 9 Comm: kworker/u80:6 Tainted: G O 7.0.0-1025-nvidia #26~24.04.1-Ubuntu
  Hardware name: NVIDIA NVIDIA_DGX_Spark/P4242, BIOS 5.36_0ACUM027 06/12/2026
  Workqueue: phy0 mt7925_csa_work [mt7925_common]
  pc : mt7925_csa_work+0x80/0x190 [mt7925_common]
  Code: f94c0b02 aa1603e1 f85f0260 52800004 (f9400042)

f94c0b02 is `ldr x2, [x24, #0x1810]` (dev->new_ctx, NULL, into x2).
The faulting f9400042 is `ldr x2, [x2]` (dev->new_ctx->def.chan). Same
bug as the x86_64 reports.

On this box Wi-Fi was only a failover. Wired Ethernet was the primary
link. The oops still left dev->mt76.mutex held, so rtnl_lock wedged
the whole host. 133 tasks stuck in D state, getaddrinfo() hung (raw
UDP DNS still answered), and new SSH sessions piled up until sshd hit
MaxStartups. Power cycle to get back in.

I filed it on Ubuntu too, linux-nvidia-7.0:
https://bugs.launchpad.net/bugs/2194385

I have not run the patch, so no Tested-by. Hopefully this helps the review!

Cheers!

Vincent
