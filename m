Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108804;
	b=2R5n7x1hqAqNGYFj7XQhltZMPzO1jcpNoy7/9739NAjnt5asl0pGemqpYlNxrQGWVkbA
	 9Edmq9QyqP9U0dRNv1OO47HuKzclwk7F8CB6fa/M/vTeBpBUau14OZo/jgkiZbD2LOpUq
	 qMtQZONuZpQiD2eEFEaDo3KYjuaZvZFsnqZBNmT25bTeVpGqBcr0b7wrsGWtBsO7b1v0z
	 qY0NJ6wMxa+VCbrcQgN5IbC4s8uw4w72ximafeAMici1O0mFA62jBd/vnU7tEYFY2pDFA
	 orF5ViVmgsLuOyDZQSISptNfpyy2Vsb6UkAzFH/8WenFrbiFRTp+D2sRNVRvNLy5ILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U0Cos6mVEkMgB2t7ZifO+AVsShXcJ2a8eBolf3+TWLI=;
	b=y7wquGeoUWD63nxPm2w8XBdgeWJKMFW/PIhHJPYCID2ulj4zd0IXGAKkbPtmAJnvx+k/
	 untkOlQAgVncT4SfXaXHj0wEk/rYpXOumrG5dXpRGTm9NtNA81oEAVqJtwxRP9khXisHQ
	 j/hgBvJqKFrP/EV2uW4T8xtJpKhSIIhFzgjxAnESrM2bkJGacXbhGy39DcJY5WkOr84ul
	 9nTyVTr4bn03Ct34xSRWRV79jcMbmDtlR5A1ALDRzIOkhUdSU200VGT5ULMi8/SczGicr
	 OzzHv7v+UKbXwDR4v/tBBCweBNj5yeFfWnb11DQRsIQaDo+uFKzbL7zkwH4vNiPJ+gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h2gIEBH/";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8261B606A327
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8261B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2gIEBH/
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55eafee7931so3443621cf.3
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 12:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797108801; x=1797713601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U0Cos6mVEkMgB2t7ZifO+AVsShXcJ2a8eBolf3+TWLI=;
        b=h2gIEBH/z8reD92ouQ9kTn6J4cJ4jsUWTLrMh253CxhU2Ze/6Twk2czmUFaX4YJhgm
         8ho7VQEeFt+BXRxT1HgUn0fEMDx522mmEWr1vVyV8AiTbEhwNiuIiRU+qVcNgTqxRUjv
         R/dFQD4VY/8dAlCNY5SMHHelEmC/v9ykUym1vU7n1RL/qJdXEG3s07rKI8dZ9IvSArQK
         FXlvFwIvOMk0YMN24/w8s8U2ceiWf02ZAhzInhbJpE+E4HH5Dfu8OMVRSMC3jlCROXJJ
         X7w4MYqKY4SJbKcfYllnR1eZB5Tg1wQCCYQXe7STsT044Opl2Or1SlCsXrrInENZN9rw
         fmoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108801; x=1797713601;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U0Cos6mVEkMgB2t7ZifO+AVsShXcJ2a8eBolf3+TWLI=;
        b=YrIGlwA5kJk69ZDxGcV7OPESLsRjzpfvQSm6JVccLHqhBAcqrlVvkM0d7MHfxU5BzL
         p2Fm7d0HTtg5p0vviWAL+m7K97/T7S2YOS8aA3ilNuShFwIytBdjOu/AIVYvExfBPCVu
         HaTVH5ejSiDJYTBEpeGMEUVhflXtoCBkR0LB3cbTg/a54Ysx3jQWFKLhMfJOrlX9noWf
         /Llwyhr8H9zChU+f65WHHfEydxDV8+TM+xsOjKcaxH/sF/Hs4yhCKRSYdHIbIGA9hxEH
         1Uyq1r6bcLrW8kCSMPd/PdsOcA3VtYDZRDK0IXt3ZZbPdvR95OdlS+cvHuY1AL2XIknd
         84Iw==
X-Gm-Message-State: APuU4Z+7JTvkFDdDE81+FNNs39im7q2zra+pluULFh+eVPVn6WuSpdqE
	EY0sWz0fkVYngnrNk+DvUXqB/AFk3bi2iEEjgdvvkXKyKWwfcK7xPtXPA9fEbduIkes=
X-Gm-Gg: AZFdTZdPNT5WTiaktmaAMV3yPdDXTi1l8dQxkxOKlQxkjcJbWASHjUUnEWpnFErdimV
	3MqweDi8HNEDXQDtQ+gXkda2sVm48pMBS48mlOgqjqkDUVkosKstZw7mgegQZ45Am8jshNGGzIZ
	kTo9Lc0mrEdo+2fU9qwJ3HIMtv3/9GfHfp4MEa8USFTXIcg+CcJAbz6dehI7/BOlzWvNZ7SxPxf
	5XTP/miktzdddTAp5lh1yQt9WnKaWG7SSLFG5ppseI9byMm+mLLi9bYB3dmUSKbHGCWjJGDEv81
	a64JY40wcgExwMUqtnV6r/fEkiFhHwBdrmyTYNKgo33fZvbt9uk1yXlGs03crgTZVx+pHPx7DR0
	NfJZhmjkxUNl5aQCo1l7pQIwFpIl5Zp0IUg15WZoPQVbyqq7yjpBD4t6fJNMwOkra12FHS0pbnC
	JZW46lihI9WnCHnfpiC90WND/DpybdxwNhpcEDrmLx7GaH9Q/F5kmgD4Wd0CNTv6rlC24dZaIpy
	60V139E+sT1RBzqKXK6Jyz2z8gfQ1iUqyHEKtRIdWhAVrHkccLHjDcwEHk/MRUpv/f0QJvBE+GW
	XhBXDArX4DfZqpUZQDFFCNalgYICjI8cfXPaz9pw4B0h7yYqJzV2bOVsfjjkM0Ic+Ysww/lSJUQ
	9vyBqJGRMYFlry5ZfrNwVNsBWzP7mCIpfWtd51uwp
X-Received: by 2002:a05:620a:7019:b0:93e:d364:c9fe with SMTP id af79cd13be357-94b0035d66dmr347139085a.40.1797108801283;
        Sat, 12 Dec 2026 12:53:21 -0800 (PST)
Received: from fedora-xfce44.tail414ab7.ts.net ([2620:8d:8000:1034:c669:8d51:e1df:e18b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94b78dc8118sm21823285a.31.2026.12.12.12.53.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 12:53:20 -0800 (PST)
From: Spencer0187 <sviatoslavsvii@gmail.com>
X-Google-Original-From: Spencer0187 <Sviatoslavsvii@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com,
	ku920601@realtek.com,
	regressions@lists.linux.dev
Subject: [REGRESSION] wifi: rtw89: incorrect MAC register programming after masked IO offload
Date: Sat, 12 Dec 2026 15:52:44 -0500
Message-ID: <20261212205245.2691988-1-Sviatoslavsvii@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hello,

On RTL8852CU (USB 28de:2432, CV1), several MAC initialization
settings are programmed incorrectly after commit 6c095c657b31
("wifi: rtw89: coex: batch PTA init with masked IO offload").

The masked I/O wrappers position data within the mask before
dispatch. The raw I/O callbacks consume those positioned bits.
Firmware offload instead expects field-relative values, as
indicated by the existing unmasked MAC byte command and the
vendor driver's bit-8 write with value 1:

https://github.com/morrownr/rtl8852cu-20251113/blob/fcb70aac55585a8e63c72da4e6d24c39d7494307/phl/hal_g6/mac/mac_ax/cmac_tx.c#L489-L505

The culprit adds masked firmware offload callbacks without
converting positioned data to that convention.

Reproducer: on the affected USB adapter, associate with the AP,
then read MAC registers using the driver's register-read
convention (USB vendor IN, request 5, wValue = register address,
wIndex = 0, length = 4, little-endian value). For example,
extract bits 21:16 from 0xce20 and bits 22 and 10 individually
from 0xda24. No register writes or interface claim are needed.

The following results are from three builds of the same private
rtw89 backport on Fedora 44 (7.3.8-200.fc44.x86_64), firmware
0.27.138.1. PRE reverses all four files of the culprit commit,
A has the culprit present, B adds the proposed masked-value fix.
Diagnostic options were enabled equally. The comparison does not
constitute a bisection or boot of historical upstream kernels.

  Field                      PRE    A    B    Target
  RX_MPDU_MAX_LEN             23    0   23      23
  TX_TIMEOUT_SEL               2    0    2       2
  TCR_UDF_THSD                 6    0    6       6
  TXDFIFO_HIGH_MCS_THRE         5    0    7       7
  TXDFIFO_LOW_MCS_THRE          7    0    7       7
  WMAC_NAV_UPPER              196   0  196     196
  WMAC_NAV_UPPER_EN            0    0    1       1
  SSN_SEL                      1    0    1       1
  SS_WARM_INIT_FLG             0    0    1       1
  COEX response priority       1    0    1       1
  COEX beacon priority         1    0    1       1

Eight previously matching field values become zero with the
culprit present, one changes from 5 to 0, and two were already
zero. All eleven selected checks match the requested values
after the fix. The three control fields are unchanged.

The uncorrected and corrected readbacks also reproduce on
firmware 0.27.56.14, 0.27.122.0 and 0.27.129.4, with selection
forced for the older versions. All eight firmware/driver pairs
associate and exchange five ICMP echo packets.

A further comparison on 0.27.138.1 also checks these fields:

  Register / field           PRE    A    B    Target
  0xda00[31]                   1    0    1       1
  0xda00[16]                   1    0    1       1
  0xc340[5]                    1    0    1       1
  0xce4b[0]                    1    0    1       1
  0xc660[5:4]                  1    0    1       1
  0xc090[7:6]                  2    0    2       2
  0xccb0[20]                   1    0    1       1

The byte at 0xce4b was read as bit 24 of aligned dword 0xce48.
The 16-bit and upper-byte examples agree with the initialization
targets in the driver. All 21 selected fields (18 affected and
three controls) were read twice per configuration with five pings
between reads. Each build returned all five pings; field values
were unchanged between samples. The expanded checks were performed
only on 0.27.138.1, not the older three firmware versions.

These registers control MAC initialization, including RX length,
TX thresholds and coexistence priorities, so silently losing
the requested configuration is a functional programming defect.
The practical effects of the individual settings are not
isolated; no throughput, latency, stability or Bluetooth
arbitration regression is claimed.

A minimal fix for the three masked-write callbacks is prepared.
It normalizes the value by the lowest set bit of the final
command mask while preserving raw fallback and empty-mask
dispatch. An independently compiled callback test under mocked
register I/O and enqueue found 601,656 modeled mismatches in
1,256,370 nonempty cases before the fix and none after. Both
builds pass the forced fallback and direct empty-mask tests.
This validates the host encoding under the field-relative model,
not hardware or firmware behavior.

The fix compiles with W=1 against rtw at 2e57a53c00d8 with
RTL8852CU/CE enabled and separately with all rtw89 PCI/USB
device variants enabled as modules. I have not booted that
upstream kernel or run kernel selftests or concurrent Bluetooth
tests. I intend to send the patch referencing this report.

AI assistance: Codex GPT-6.3 Astra identified the defect during
a wireless adapter malfunction investigation, drafted the
experimental correction and performed initial hardware validation.
ChatGPT GPT-6.2 (Sol) verified upstream source, revised the fix,
performed additional hardware tests and drafted the submission.
Independent Astra reviews verified public source, callback
behavior, live register readbacks and compilation.

#regzbot introduced: 6c095c657b31

