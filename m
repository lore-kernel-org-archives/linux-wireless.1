Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798452417;
	b=EZbZPkszD53ky7c2PZMvhhmcUa+3R0Y7rOrxr/07cNJzYRJLvn/YMKylsDsm+QIGTX28
	 rYm9MTx5vcoIT7Aqo3Pj9yoOwAfFcJ5E/L49vxJn8vd/oguEY3lefLCrQqbqj4gbcpcFP
	 1JF/JzpdOPOfE9KzZtRDarai3Tvi0go23XeNLWzbhL+cLY3NibJ6+szsSnKlo6f8cJ0z7
	 oCkf2Pt4NB5v3xQ85g3wkpnhgvy3PXXFSOWI8TXhP3F/1UBe26HggRVIF92u8XCf2cPcy
	 Tdb9EYVLN6QHXYJ2KlTbSJBLn1BtQBiKukIvNpJLfNZWz6eCu5NcZ3ngoWM5sXu72eQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=;
	b=p54w3lUAGHgQty/qaULAPlGbpB8TaKPzqSTtqn0fE/mgkGBGgK/tPaI7tPlzgZlUjuwo
	 /CS3IEqkLWtwZLHNpYjKzfDe27J5InnhQHQ9bmfTlZPVYLX+Xk5RQFmFU3neTl9HjZD3i
	 pmymUZHA8Nb09aq3NzIWJq5NgNcjvu+3FMMjWQcdgkJuE1rtdfEtc77JMDf42i7s+/siS
	 ujVEfZLd5MhqZNWczonSXcqT7uvn97CIi/h80blb4p5m64ZhL1rsfDGp8rT6P3lpuKL9Q
	 0IX2r5t00N6OwS4rQKgqAfvQrI1fwAxo37cDOc0Xh4NYwV4icQMft+62QP2DnqVC7kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="G7F/H/Df";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
Received: from mail-lr2-f6.google.com (mail-lr2-f6.google.com [74.125.230.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9C2606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 10:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA9C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G7F/H/Df
Received: by mail-lr2-f6.google.com with SMTP id 38308e7fff4ca-3c2b628d437so31850871fa.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 02:06:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798452415; cv=none;
        d=google.com; s=arc-20260327;
        b=lh/GA6KqgN0MHMNxKI46dFhi3uno/fBFuMLydWWznqEyJKL7gsA+bcnaR69sWGBtdb
         rw0FKoceu7VjQmrpy3gnfgEqHcViiwEQrzJGji8ehvD4xmd1wlUsFSPq7rsvWZ8IB0NX
         DpYZgvEiUN8pVVn4PY4iNKLROQ1u54lfwfLsOa5+Y+ywDtI9xQif9B4NJKU5lWZ+NWUH
         3bBunG6imw4QqSFpYU0MYuD+4elbZSaEqbrJV6gkSb+iYbnO1lGUdeCo0GKJV36NC7+f
         5bdHzGzVdLaLfJ/Ho8Zg3S/3KlfR/71AWPqkXD8ZBSKHi6tfj2MEC4uyltPdb1GvUaYd
         dJBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=;
        fh=IViOGu4n3pQtxOhPbqmikTS/EsSEFEU0oHo3cPswhlo=;
        b=mgjsBBTepJmmwE5EJrqZ4aezKxgSqqh9av3HPxKZQqPJ/UMVYcbqxU30OQhfMDuTaa
         J3NIMv6SL7H1vAgUIRVh6ImNsl3YgcBu/fy4sA48MCNhqSDE3bDrUllcBKu0QBPds491
         lnNzvNkyuacqdN194muSPizBhjL5XSpT40FiKCpSke56kdT5oB2C8fRL7b8hIbNjr11s
         zOfC9Csayl2hOC6XFrzSTZGpSVyuaeyGvYCf3PvELJp/efZdK6QPutbETvOoXUdHZ1Um
         UJim1ExY2BuJBQO4x/p7hMV9HwcwRZ2xNUwdSeRfAYo1CH0o7Ha4lFu+cLq3Uvb9Cvm2
         MUhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798452415; x=1799057215; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=;
        b=G7F/H/DfUFhC87HQbi+edB1vcpE57MA0rg0iGzO+xzPbSjOERaNTtiHCKa5mQX6Gx6
         I6hylEN+aHYBy4s4mNdrnc0dLQNB7jX1WBfCZKizWLxkG63MFDhUxUGUrEENUlSddPDI
         UK4z3BYwge7yNoqAgfQM4rqMTUXTezQAWdW7qZ3TE3ihNQE7H7qKeK6gDNxLbaHa6PG6
         MfHS78GW2LsW9nSo6p2OJUh/TF/qXZjARiFBEbpNCqxQ3jFjlyWrgQXTYFBpwjNWLDrX
         RIk7a6A0xOZyBR52916UVOxuQXlAbb90FeVbcDVGrAaQSKHteNIS4fPpgLF6hs0bcgEU
         NgJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452415; x=1799057215;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=;
        b=GqU18rAhuOsRqr24w9ZJnhr3O+JMPftHUC4kc54fJedRJ28W48dNVa24BB2XSSJe+a
         PMdC91X/KJO2yn/0TwbPeop2n0TWM3d0zL0E2LV6oHrj7eEq3zYFTti/VFIHYnGxDWiO
         fgdRwHn1HwUBi4jDa8svbSh24T7QFaL05BgjSTQIZ2GzQvbyJnx6D+W7u3kRHibLql38
         U41kDYhXipnb2QbP0qMsS8AgWa7FbSwXkSLY91DcFfsuFyDO+2Cw8Phvb3uIM8ebb572
         pcseN/TmLVIVUvi5/E2BCpRK8NWhFvb9VT+VENnHd4vZc0GQS9/lq+M3KB6gXRBDRNpI
         AHZQ==
X-Forwarded-Encrypted: i=1; AL+hErFaan+XLGBTitDjo0SwIX0LzeitHGLa21EE/rwEiJ7TXfAPofStM6yDtB9DeoPaWY+a0sjM1tl+F+L8L+hl3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKhvi3DkjF5uGDrbhLdF8FbOfYsnEAlGtkd9W1J/WhmEBZ97XQ
	64fHYMWO+srMgNKswgty8sUodPNLvPaCu/KhoD/MfaLLYw27BEVFo0y/FixrjaKo1nbtt4mlgHd
	DSgE9C/Vq7nUKfx2jlVbAkE0TYIHJ3TQVbJmYR65iAw==
X-Gm-Gg: AZFdTZcUGGiQyOwzmBt2CJ24bojLqm1ZXTjIuUL1pYrnS3v3kHb6v9qAgT/Nc6p2Xjd
	2qM3H1kXdLQs1eIquK/MqRB6lb4QyCu8IpsmN8qxM3dWHNyxtSIxNfAqEmUufaTxJfbBaN/MkJ1
	PGFyUzs8j+FiT4V5+0vXnWQN6Zj1Ggn+hQleW2qTa3+TTyJBeSl9nhpVeDApi4T66x6sePonKOC
	cmwAnuffvybp+P0yeSXzZXYJFaDGEY2SyjejIlFn7asPvCXcTD7tS4KdI5fvisgg1Ph0TL4w8VN
	AfMh2zWUMBrzBlRpmV7/4oEA+d4YAgC3ROAw4JV2krhQk+DC2VViPNiGRj/EiIG/vSrvBF4jc3c
	/gbLDr/FXT/OtZQlD4CTE9OXduiCddqPyz/j4o0it2RddniU52jZ4SiGQCSty6qif9YA23PPh7J
	ec6PqmGQ==
X-Received: by 2002:a05:651c:1987:b0:3c4:9307:e80c with SMTP id
 38308e7fff4ca-3c49307e93amr26667651fa.18.1798452414671; Mon, 28 Dec 2026
 02:06:54 -0800 (PST)
Received: from 722389167566 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:06:53 -0500
From: pietro.terrizzi@suse.com
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:06:53 -0500
X-Gm-Features: Aa3M54qYUjKBrMbjIV9NUmjJkO7QzGjPqrBl4Nil5DbWczp9_P4Djd1cEIHI8UE
Message-ID: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Subject: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
To: ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org, 
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

Wi-Fi stopped working on my ThinkPad P14s Gen 4 after updating
linux-firmware-atheros from 20261124 to 20261224.

There is no wlan0 interface, and boot fails with an MHI timeout:
  mhi mhi0: Requested to power ON
  mhi mhi0: Power on setup success
  mhi mhi0: Wait for device to enter SBL or Mission mode
  ...
  ath11k_pci 0000:02:00.0: failed to power up mhi: -110
  ath11k_pci 0000:02:00.0: failed to start mhi: -110
  ath11k_pci 0000:02:00.0: failed to power up :-110
  ath11k_pci 0000:02:00.0: failed to create soc core: -110
  ath11k_pci 0000:02:00.0: probe with driver ath11k_pci failed with error -110

The failure occurs after about 20 seconds and is reproducible across cold boots.
A full power-off with the charger unplugged did not help.

Hardware:
  Machine: Lenovo ThinkPad P14s Gen 4
  Product: 21K6S0A00C
  BIOS: R2FET71W (1.51 )
  Wi-Fi: Qualcomm QCNFA765 Wireless Network Adapter (WCN6855 hw2.1)
  PCI: 02:00.0 Network controller [0280]: Qualcomm Technologies, Inc
QCNFA765 Wireless Network Adapter [17cb:1103] (rev 01)
  Subsystem: Lenovo Device [17aa:9309]
  Driver: ath11k_pci

Affected package/firmware:
  linux-firmware-atheros 1:20261224-2
  amss.bin version WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.45
  sha256 of decompressed WCN6855/hw2.0/amss.bin:
  3557a7dd8bc800dd844f06d7b24e31c091d9d7ea0e3bb96161adf0862a755de3

Working package/firmware:
  linux-firmware-atheros 1:20261124-1
  amss.bin version WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41
  sha256 of decompressed WCN6855/hw2.0/amss.bin:
  e12b23ddc4b8d2d2a10a651a5d6fdcd00f60fcae884d2cf5dad17627211fcdfd

With 20261124-1, the same machine boots normally and reports:
  chip_id 0x12 chip_family 0xb board_id 0xff soc_id 0x400c1211
  fw_version 0x11088c35 fw_build_timestamp 2024-04-17 08:34
  fw_build_id WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

The only relevant firmware change between the two packages is
ath11k/WCN6855/hw2.0/amss.bin (used by hw2.1 through the amss.bin
symlink). board-2.bin and m3.bin for WCN6855 are identical.

I compared the two AMSS builds:
- 3.6510.41 is eval_v2_TOQ/HASTINGSPRIME_V2/QURT 03.01.27.06.00.00.08
- 3.6510.45 is eval_v1_TOQ/HASTINGSPRIME/QURT 03.01.27.06.00.00.03.

The regression is not kernel-specific: I reproduced the same -110
failure with linux-cachyos 7.4.0-6 and with kernel 6.18.69.
Downgrading only linux-firmware-atheros to 1:20261124-1 immediately
restores Wi-Fi.

I found similar reports from other ThinkPad models with the same
QCNFA765 17cb:1103 / subsystem 17aa:9309:
-  https://lore.kernel.org/ath11k/5dB86jzHVaQqwIvjc09ZUpVcHfGi-VhnA3-BG9aVipSRjds4HXSgKpXZmQFj2cgkay70XfH8QHRcna6HSrtUjPfMCdjYQjlp-m46RGIP5VA=@proton.me/
- https://lore.kernel.org/ath11k/my4n94fg.4a2d8c5e-9d2c-4544-ab3b-13b317964966@seagle.sh/

This appears to be a regression from commit
d2f64dafe28f275d763e086463968ca9ee4b05c7 ("ath11k: WCN6855 hw2.0:
update to WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.45"),
which updated the generic hw2.0 firmware to 3.6510.45.

Workaround: keep linux-firmware-atheros pinned to 1:20261124-1.

Happy to test a candidate firmware if it helps.

Thanks,
Pietro
--
Pietro Terrizzi
Platform Engineer

Contact me:
pietro.terrizzi@suse.com
+34 678 18 27 77

SUSE
www.suse.com
