Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796254496;
	b=RnSyc3fBqL8cu4db29iTV/YgeCp1jlLbAbjdqArKEx4H6QpIsjE718TTfdefHZecdaux
	 VA5/GxFNBWWC7vkPfwYript92jZEOB6rwOk717n01DMuvSQDJk8vcAkW518K64rzIZP/v
	 Isab4sQZOyLutzNWTv0J67VNJFuYVnoyO5DoBbdi8Nw+Z9NkMqonJErQ4UVojbxfcBtd9
	 QUFstbH3gb/qY/b/wDzUR9tyzQM5yYOaDi+oF1KutwwDF6nInjz+vBgnsFkrOc6or6q8e
	 18lwAxomHLUEjCaBuBUrha1hRO0XXlfheA/KaBKPQZfc3lDzO1vdAMjUm6b87yUgzbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=;
	b=YSgo+NyLThOkT4YHyVPIUw5sCU4r7uzRhxUzj2uqEYQ74kzTDn7r1+FBuCA17GDQxsGk
	 /Q2JvnYDvyIMYESre0x0CLe5Sl9iyY3lLyp33UN65ScJmxcYaXSlhK29sbUaQRV5Y1P9g
	 hzG2AvuZDWrvtZVrVp13QB1l+CLufdFUbdIiDzdKuPX+CRrnHiAcjo1oeQsdedaZEgYyz
	 twK56OiZ7yUUoq1+X9CjH8IR/MQaeRozMQ/sTYmke9DnJ5XelleSqdK1fuIKeD63VoIG7
	 mun9HyCsab/pY8WuYEOogPrFShsVVl2EtbegoxtqN2dg3EnZY9buwi+3Juz6olhN+oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b54Atl0V;
	arc=fail smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7D0606A32C
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 23:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7D0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b54Atl0V
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5eac319a6c2so9174090e0c.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 15:34:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796254495; cv=none;
        d=google.com; s=arc-20260327;
        b=Xl0jwcnd2PDwlhurnrCEWPBiXNu5zQM3qGqhzktqn6KbiTDRElwLCbUXlOXMG5wuWg
         kU0BEDC2F+fIhDEPdXtng1CIawKLBnYLxiqb/J9pgBQKpP9iqsiAdnI8IhoV0WpE5gSj
         H6/Z8SQooyhmajrgGmzGjVI9IEM8AJZCrLDImx8Wu9vmyeSQ4Ep3DqXDtzfBguY/rYX4
         GrxR9JR2tKDbcvgDr9bpA/RJ5ztPRB39tHyke7QG52diG6pKbO6S8tGo2w9aPfL7cNwx
         KfYUYD/zVSqYndNvrS57IuYz/jFWxlWFgjG//XL7PozpvUY3XfVMpM3tqQR+1x5VfK4g
         5u/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=;
        fh=lTDWwLzvcWGx9Lr8q+wuDTKM/1ggovfSFZDEyOsenJI=;
        b=aYjeagqBsLnF23Ed4/dN00dZqe2AlV8aAGgS5mPlVRRPTm+Uxpk3NbqNUzPqzqt3eR
         P5peWTF7Pj2b10Vgl+91wzrkS1q02magAcyeRxHhL4GqBM02dnARSutw+xoQSdul9i3X
         St3AkcETeMba+wGydI/yQxvP/7GWcgQ/rgJjWFNdoxwB2baIVcMkdRqM7KKkYcTPutQW
         4PYws1IRELrHApIT4ct8GylI5k12cTnySRL3MwkxGH8G2NsHDUlhguhgDLaUflsRXsV9
         pW3/2GdpjxXWkc5M6MX4WSWIA7YTOM/G5ko4zRMl3HYd7nW+HF+UJfLqM54xD0dcD5TS
         VTVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796254495; x=1796859295; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=;
        b=b54Atl0VyNw5BiNNa3Z5IivnhSl4fIsOCNKwrjvKal6Hgs/7TTrr1kbwf9P6JOrGFa
         lnlnGOmZHYtZknBM0Jk7tOHM/BXPe5hk9WnFpsux7qy4l+88X8n8iQMqHzH/1JvYYb7z
         bmUQNtoKNzs5Vtm9EeGhrkgEbgrMV9rAvnnWoCVvEo6w3eP1MIV63LXyYkY+cl6hF0Vy
         OOnniK/U+ypsyqyll+brIW9HtRq5dPpDB3w5bjtbfApOpTfcOdiRc0py5/j/GMA8kDZK
         yGC8ZjhkTJ5O8wZo+zKRSqWlS0N76NX8l259gRfis4wq1g7QjYP6nCbVTgmS/yUkVa8w
         v0IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254495; x=1796859295;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=;
        b=rP36f8MIpJZYf5qoXBujVxhzOvgtx98w06ojIRDTf6Io+77B7NkbZ67q0d1WDxGvGh
         gdgBreN4POBcsMZFt/X1M3lRbpyJJwkOfqm8vvHGUwoFRlPyRrwCfEza1QZEUCcx875H
         amVcKAcINry9+Xl7sb5uDL2g1sYAgsNOCWd82cTzgxNIKZjPveLD3Z/sSgapbDlbNol2
         IXJiemL6HMx4chwMqBcx531oohXcAaFvW7OGHEbERB3pk2w/rN4b8gqn5xdk/iiOBfn9
         N6HZkzkJMZzDBZle/WlqARTtk0HgT+LV8A/8M7DdWYfVQffXzyHzy6YqfLG2bwjfBrof
         TJHQ==
X-Forwarded-Encrypted: i=1; AL+hErGspjIjq5PL22/lG4PE2EUU5JLfsbSGZ4+H6Mg9v3V1biOLiZRHsJzHZD3J7gUIUW9z69ND+8MW2U4NlU/UKA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/KLEu336TKa/qaTdBeDkEPkAwQNopuq6PsuYjop2of6+PwZmay
	xPyBhdWq5vgtSQFsWf+kkdnYco5hm1o5bZm/FZpghZ7QQ32STvrD0Y2XeXZhAxOjXTlsCEa6ex3
	Ty24NMtFMNhP9bvIdp0is2N55xPsrIgkC6YsE
X-Gm-Gg: AZFdTZfidwrTXse/majBqBAnhQj7j9Ma8zhmUEvA8QmbZHxbHlXJYqw//r62NDRFQg6
	nmmKYAsOKTOsUjXpy8gPDC8VTG4IHF03YoqwY+ZUyhrsq1EPR5Yrjj14ysPs+VOqKg6XXC4NPiL
	Th9B/IL4RsqSFVlBvp8tn/AuKbvCyFLLcQppolXjc4Fd8Vzy2wfjscWe941swNt6lzACYTaa71m
	llgpHd/hcACCzxZBBde+4gluHhOO/91fVrQ04vRQ+XdcbMWDpyZmRfWHh3YPwLQ/IR44th5EwX7
	B7XH/eedfV1u2hLfU9/+lqZKuk746v+gS4O/XevjGWdRi59Py4FstgnjLM6etotutrf0e6jUzi3
	+CNyZrafCh9zGgI/a76ZmIJkhDmmuG8bvwj/2yK+kH5ZHFUDueVy/psEION6TjUDFB4vuiGEPI/
	tlBsk3rz0RLzYO55eTog==
X-Received: by 2002:a05:6122:1823:b0:5ec:3e18:a8fa with SMTP id
 71dfb90a1353d-5ee8af737e8mr30541405e0c.20.1796254494861; Wed, 02 Dec 2026
 15:34:54 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Wed, 2 Dec 2026 17:34:44 -0600
X-Gm-Features: Aa3M54qTptSAwpDj1gFVTGiYJr63_iiM3XYmc32XLNglWTnzmm2VBRHdtmN3L9w
Message-ID: <CAKobHXAUZmEwOqNe8hjt34aXfTrqw4n9xBgYJ46JvgcVVQCZ0A@mail.gmail.com>
Subject: Re: [PATCH ath-next 0/6] wifi: ath12k: fix MLO capability
 advertisement and peer association
To: hangtian.zhu@oss.qualcomm.com
Cc: Jeff Johnson <jjohnson@kernel.org>, Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>, ath12k@lists.infradead.org, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hangtian,

I tested the series on QCN9274 as a non-AP MLD across chips, which may
be useful since the posted tests are on WCN7850.

Setup: an IPQ9574 access point (Arista C-460) with three QCN9274 hw2.0
cards on PCIe, joined into one hardware group by a WSI ring in the
device tree, so one wiphy with 2.4, 5 and 6 GHz radios. I applied all
six patches to the ath12k in OpenWrt's backports 7.2 (Linux 6.18.60).
Only one hunk did not apply: the wifi7/hw.c hunk of 2/6 for a hw_params
entry that tree does not have. QCN9274 hw2.0 gets
mlo_max_simul_links_by_num_radios = true. The station was an MLD on the
5 GHz and 6 GHz radios (two chips), associated to a third-party Wi-Fi 7
AP MLD over OWE.

Results:

- Advertisement. In the Association Request's Basic Multi-Link element,
the unpatched driver sends MLD Capabilities 0x0000 and no EML
Capabilities. With the series it sends MLD Capabilities 0x0022 (max
simultaneous links 2, from the three radios) and EML Capabilities
0x406b (EMLSR supported). Writing 0 to mlo_max_simultaneous_links
and eml_capa_present takes effect on the next association: MLD
Capabilities 0x0020, no EML. The AP lists the station as STR and
EMLSR capable with the defaults, and as neither with 0/0.

- Throughput, iperf3 TCP, 4 streams, 30 s, both links at 160 MHz. In
the same boot with the same driver, changing only the debugfs values,
uplink was 2.15 and 2.16 Gbit/s with the defaults (two runs) and
1.75 Gbit/s with 0/0. The unpatched driver gave 1.83 Gbit/s in an
earlier boot. Downlink was about the same in all cases: 2.1 to 2.3
Gbit/s average, about 2.5 Gbit/s steady. The AP split its downlink
across both links whatever we advertised, so I read the uplink gain
as coming from 4/6's peer-assoc link counts. With 6 GHz at 320 MHz
and 5 GHz at 160 MHz: 2.50 Gbit/s up and 2.54 down (2.7 to 2.8
steady).

- Stability. Module reload over the running driver, six associations,
eight 30 s runs: no WARN, no oops, no ath12k error.

Side note, not about this series: with the station split over two
chips, device_dp_stats counts "Frame OOR" on both chips during downlink
runs (805 to 3,394 per 30 s run with the series; about 12,900 in one
unpatched run). TCP retransmits follow it. I have not looked further
yet.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Tested-by: Christopher Griffin <christophergriffin05@gmail.com>

The test runs and this report were done with Claude, an AI coding
assistant, on my hardware.

Thanks,
Christopher
