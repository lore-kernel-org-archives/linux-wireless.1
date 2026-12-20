Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796218;
	b=Lpt3Epwg94An1BDMPZFakEApZ/cMHnTNDwvt6dYAiCNtONFsN4A/kNZblp8BDdMjUKwQ
	 GpN091s5JhEp1dSD0MH+zAh5Gakmi8CVRx6watOewOL4HQsYoGOK9/ZjrAhTJA4YkogGx
	 MFVSJ4gdAY7BRKXShm9oRBPg9dyUNExJxxmm935ouCzpN3t5HXmnIo48CBgGRg7fMauGE
	 Y2zzZJsmWAm7fDRABEpQ8Y5VR7SXY14Fc3mSwmBsysh+p3SX6VcfkRegnLO2uXSpBpUN3
	 gqbwrjSHQdHocrFDtxigA39G4sErQZcLuEnwUOb7BqNrHy9Qgqt68sBkpIYnN0JzBUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796218;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7N9UWGeePWn1wwE756doHeh5WkEeHXqWKPgU2gr7cX4=;
	b=1FzeIvxiS7IdGa9Xpk5GhWGZF8y9o0PfZFXnFDZskgZn3dL7fiaToRZDj+ozrJp2snBR
	 Qx4y2CC3pSbLCvtk8ZsHCtaXPTTOlDdMZiga1aZ1fZZjKOQ7LHHZQbo2vttxnDgT4exej
	 6bP/Fjv5U5h37ZQv3QOaTkT6UG+/a7qD+q4DokyTPuQbIfY1EwweSIgObfSXJxQU3z3rb
	 ADP+0nXUPqRkkzTrKrLysglUtLrl7/5KyGNi4EDq3j6Ob905d0ae+FkCNeam8jkdkNc2P
	 G2gBnCxPWLH3wvtLeOWcz8RjhZUvAyBzooC4YNV8fty5W4HfZJaXEBWl7GTqfdRctJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hXdmbGNO;
	arc=none smtp.remote-ip=91.218.175.175
Received: from mta0.migadu.com (out-175.mta0.migadu.com [91.218.175.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C12606A332
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 19:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C12606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hXdmbGNO
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zLr23r14MMQ3aAcYRepefW6BNZyd2vdzrC5sT4RZdHQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797796216; v=1; x=1798401016;
 b=hXdmbGNO2kTRp5C9LKqhyNKY4W3leUlqeuELfuAJxNrETDR8zuicQYjzgDqelbURq4bIP4BK
 Qv/Ofy+x7oLT5dCRjkzGm0aXBWnlpUsLCBV7o9MyG1FBPzTaROPcr81wP5W/5BUN7LNL5pmubhM
 QRoz4fs+Rk4cvf0vuTsSIrA8=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7709114fd77af8f4;
	Sun, 20 Dec 2026 19:50:15 +0000
X-Mizu-Trace-ID: 7709114fd77af8f4
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v5 10/11] wifi: rtw88: add 8189e chip core
Date: Sun, 20 Dec 2026 20:50:10 +0100
Message-ID: <179779617265.142450.4560778255683217394@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a293006213-a3b203a1-acc1-49a3-9f64-25488440b14e-000000@email.amazonses.com>
References: <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com> <010001a293006213-a3b203a1-acc1-49a3-9f64-25488440b14e-000000@email.amazonses.com>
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

Hi Alex,

Thanks for addressing the v4 comments. Two more comments below.

On December 20, 2026 10:30:05 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +	if (!rtwdev->chip->c2h_ra_report_size)
> +		return -EOPNOTSUPP;

Could we document what zero means at the declaration of
c2h_ra_report_size in struct rtw_chip_info? It is now used as a
capability check in several places.

[ ... ]

> +	tx_desc->w1 = le32_encode_bits(pkt_info->mac_id, RTW8189E_TXD_W1_MACID) |
> +		      le32_encode_bits(pkt_info->qsel, RTW_TX_DESC_W1_QSEL) |
> +		      le32_encode_bits(pkt_info->rate_id, RTW8189E_TXD_W1_RATE_ID) |

Does the 8189E use the same rate IDs as the newer chips? In the vendor
driver, phydm_get_rate_id_88e() returns 0 for BGN, 4 for BG and 6 for B.
The common rtw88 code sets 3 or 1 for single stream BGN depending on
bandwidth, 6 for BG and 8 for B.

[ ... ]

> +	tx_desc->w4 = le32_encode_bits(pkt_info->hw_ssn_sel, RTW8189E_TXD_W4_HW_SSN_SEL) |
> +		      le32_encode_bits(pkt_info->use_rate, RTW8189E_TXD_W4_USE_RATE) |

As far as I can see, use_rate is also left clear for normal data
frames. The vendor driver and rtl8xxxu_fill_txdesc_v3() set that bit
when rate selection is done in the driver.

You mentioned in v4 that the firmware does not honor RA masks. With
USE_RATE clear, what selects the starting rate on this chip, and which
RATE_ID mapping does the hardware expect?

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/phydm/rtl8188e/hal8188erateadaptive.c

Best regards,
Luka Gejak
