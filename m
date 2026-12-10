Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942883;
	b=i0HFiVHpAtNwHSc7MbprA5F3y7BIC5eC/PXBAVHm3vdix6unbxDVj7anUKJYyFtSCyDk
	 8RSSEzJJHyqoexWlR9ZfPPdfXNHDS8XsmpArhfN66KGIIv9Ei+9kn6oeIvglKH9qG9oqP
	 qrh9S6Ly25st9L1pCD8gVVa/xDWRcYV8n4nn3/3U5QtJnyInhk58jT+qVupKahUtVNkn5
	 PEUEn+9NIYRsg3VFEnz3Vv5fXDfo/17dXi1PWvp5UUh4L2TI+MEmXfRswL6LjEoRehXHe
	 AHzpxr52ys1uN9LYbFeLOSUqv4leCnY0IFgZ8RdXaDsJVc4PaO0kghASg0YYnLdIDwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942883;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HK1OpPd3nVQ1bmoBDbhr8dBACCocQAacSLPiVUt8UWw=;
	b=4d3tervUxeayUIL0wq8+tltNNo908zvVAxjKl+gP23qWB+gQqM2BTqxUbXrIwkwwU12b
	 QbYcOHQadpmOtoYAYz1BEFL+i27rk6A+hlosCteECksF95MduI9LNdIRaNPnaZ4wxTcW8
	 iZK6ZKSvcgx5XLMiZf7g02drpKuFuoXvXDNfIZFi5VshlcXGkapRLjL/bydVABSFkvmMR
	 jJN0xNyQfjqLxv3z6KJXVEwQe3eyi+37y1wLS1OGQnZQ5Ho8w9MYjibBhffdwFeEax2UF
	 FVQx+jYWQ94NIGsyGBPEhzyO0IHqJf70mqjLqDId4u4CESfGbtBziwOdvF62/wFD4gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YbxDsajq;
	arc=none smtp.remote-ip=95.215.58.69
Received: from mta1.migadu.com (out-69.mta1.migadu.com [95.215.58.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC52606A334
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 22:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC52606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YbxDsajq
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=twcHCenfMRvJ5TlsuA7dCLJQ6yYl/glTH8vL1emrujM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796942881; v=1; x=1797547681;
 b=YbxDsajqVh8HdL2f3bAGGHmV94p8WizYHh3hvCyW4uZ96mxfnz/+yCAOpkN5dgyM14yo2VUK
 oBnl5pw7gVMSwW5e5bN14YIb05WjO0krG99VIVW/dcSbpn9WAnWbvqaxMhYyY4JgKWX4hP4GeSo
 N+sJLOLiamPYutN3y8Vj4Oac=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f853a3b166d6cfc6;
	Thu, 10 Dec 2026 22:48:01 +0000
X-Mizu-Trace-ID: f853a3b166d6cfc6
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 23:47:58 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>, pkshih@realtek.com
CC: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com,
 christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 09/10] wifi: rtw88: add 8189e chip core
In-Reply-To: <010001a25ada0f4d-4bb18b26-d82b-4e4e-92dd-38b8fa860b2f-000000@email.amazonses.com>
References: <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com> <010001a25ada0f4d-4bb18b26-d82b-4e4e-92dd-38b8fa860b2f-000000@email.amazonses.com>
Message-ID: <2223B99A-5EA4-4430-845C-FE648F4C3E0F@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Alex,

Thanks for the station test results. I have a "few" comments below.

On December 9, 2026 12:49:29 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +#include "tx.h"
> +#include "rtw8723x.h"
> +#include "rtw8189e.h"
> +#include "rtw8189e_table.h"

Could you put these headers in alphabetical order after main.h?

[ ... ]

> +#define BIT_FEN_CPUEN_8189E                  BIT(2)

[ ... ]

> +#define REG_TX_RPT_TIME                              0x04F0

[ ... ]

> +#define REG_FPGA0_XA_HSSI_PARM2                      0x0824

Please reuse BIT_FEN_CPUEN, REG_TX_RPT_CTRL, REG_TX_RPT_TIME and
REG_FPGA0_XA_HSSI_PARM2 from reg.h. The reset code in mac.c already
uses BIT_FEN_CPUEN on the same byte.

[ ... ]

> +     const struct rtw_chip_info *chip = rtwdev->chip;
> +     struct rtw_fifo_conf *fifo = &rtwdev->fifo;
> +     const struct rtw_rqpn *rqpn = &chip->rqpn_table[0];
> +     u16 last_entry, val16;
> +     u8 boundary;
> +     int ret;
> +     u32 i;

Please put the longer declarations first. Here the assignment of rqpn
can go below the declarations if it gets in the way of the ordering.
Please also check rtw8189e_mac_postinit(), the CCK and OFDM PHY
status helpers and rtw8189e_fill_txdesc().

[ ... ]

> +     rtw_write32(rtwdev, REG_RQPN, BIT_RQPN_HLP(0, 9, 238));
> +     rtw_write16(rtwdev, REG_SDIO_HQ_MAX_LEN, 0x7777);
> +     rtw_write16(rtwdev, REG_SDIO_NQ_MAX_LEN, 0x7777);
> +     rtw_write16(rtwdev, REG_SDIO_LQ_MAX_LEN, 0x7c7c);

Could you give the page counts and queue limits names so the setup and
the values they use can be read together? Likewise, in
rtw8189e_sdio_enable_rx_agg(), names for the page threshold and timeout
would make the two settings easier to verify.

[ ... ]

> +     rtw_write16(rtwdev, REG_MAX_AGGR_NUM, 0x0707);
> +     rtw8189e_init_system_cfg(rtwdev);

rtw_mac_power_on() already calls this hook to enable power down and
the MAC blocks. Is there a reason to set those bits again after the
firmware and MAC table have been loaded?

[ ... ]

> +static void rtw8189e_set_rf_path_switch(struct rtw_dev *rtwdev, bool is_main)

Both callers pass true. Could we drop is_main and keep just the
values used for the main path until another caller needs it?

[ ... ]

> +     rtw_write32_mask(rtwdev, 0x0878, BIT(13), 1);

Perhaps you use REG_FPGA0_XAB_RF_PARM for 0x0878, as in rtl8xxxu?
The IQK register writes can also use the existing RF_LUTWE for 0xef.
Names such as gpio_muxcfg_backup would make the calibration save and
restore easier to follow than raw_040.

[ ... ]

> +     rtw_write8(rtwdev, REG_TRXFF_BNDY, boundary);
> +     rtw_write8(rtwdev, REG_DWBCN0_CTRL + 1, boundary);

The S9082C reference writes 0x1f to the other boundary registers and
0xf8 to REG_TDECTRL + 1. With the scrambling in patch 7, this now sends
0x1f to all of them. The byte at REG_TDECTRL + 1 was also written as
0xf8 in v1.

This seems to matter in station mode too. The association path downloads
reserved pages for the PS Poll and null frames through the beacon queue.
Does the DMA head byte need to be exempt from bit reversal? It would be
worth checking whether the reserved page download lands at page 248.

[ ... ]

> +     rtw_write8(rtwdev, REG_RX_DRVINFO_SZ, PHY_STATUS_SIZE);

rtw_drv_info_cfg() writes the same value after mac_init(), and the
PHY setup in between leaves this register alone. I think we can drop
this second write.

[ ... ]

> +     u32 rcr = BIT_APM | BIT_AM | BIT_AB | BIT_CBSSID_DATA | BIT_CBSSID_BCN |
> +               BIT_AMF | BIT_HTC_LOC_CTRL | BIT_APP_PHYSTS | BIT_APP_ICV |
> +               BIT_APP_MIC | BIT_APP_FCS;

[ ... ]

> +     rtwdev->hal.rcr = rcr;
> +     rtw_write32(rtwdev, REG_RCR, rcr);

Which changes from the common receive filter does S9082C need? This
sets BIT_AMF and both BSSID filter bits, and drops BIT_PKTCTL_DLEN.
If a different mask is needed, maybe rtw_core_init() can select it
so the cached value starts out with that mask?

[ ... ]

> +             if (primary_chan_idx == RTW_SC_20_LOWER)
> +                     offset40 = 1;
> +             else if (primary_chan_idx == RTW_SC_20_UPPER)
> +                     offset40 = 2;

Would you mind giving the two 8189E subchannel values names and using
them here and in rtw8189e_fill_txdesc()? The shared RTW_SC_20_* values
have the opposite numbering, so separate names for the 8189E would make
the conversion easier to check. BIT_BB_BW40_OFFSET_MSK also seems
unnecessary when extracting the low two bits of offset40, since that
value already fits in two bits.

[ ... ]

> +     if (!(sim_bitmap & 0x0f)) {
> +             for (i = 0; i < 4; i++)
> +                     result[3][i] = result[c1][i];
> +             return false;
> +     }

Can this branch go away? The loop only sets bits zero through three
and the check above already handles a zero bitmap.

[ ... ]

> +static void rtw8189e_pwr_track(struct rtw_dev *rtwdev)
> +{
> +}

Could we make pwr_track optional and leave it unset here? The
watchdog currently calls this function even though this patch has
no power tracking work for it to do.

[ ... ]

> +     if (rpt_sel == RTW8189E_RX_RPT_TX1 &&
> +         skb->len >= pkt_offset + RTW8189E_TX_RPT1_LEN) {

[ ... ]

> +     dev_kfree_skb_any(skb);

As far as I can see, discarding TX_REPORT2 leaves ra_report.desc_rate
at zero with this firmware. Once associated, the watchdog treats that
as 1 Mbps and changes the response rate bits in REG_RRSR from 0x15f
to 0x1f. That leaves 6 Mbps as the only OFDM response rate and drops
the 12 and 24 Mbps rates.

I think we should keep the initial response rate mask for this chip
until we have a usable rate report.

[ ... ]

> +     .rsvd_drv_pg_num = 8,
> +     .band = RTW_BAND_2G,
> +     .page_size = TX_PAGE_SIZE,
> +     .csi_buf_pg_num = 0,
> +     .dig_min = 0x20,
> +     .txgi_factor = 1,
> +     .is_pwr_by_rate_dec = true,

Can you follow the field order in rtw8822c_hw_spec for the fields
that both chips have? It makes it easier to compare the settings.

Best regards,
Luka Gejak
