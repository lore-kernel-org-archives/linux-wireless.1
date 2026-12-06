Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599623;
	b=siaiWoxH8D8agRyZAcdctmWpFvlJwMJzxGgpUwPLpd91Do5zngprsk1NCPXQe1R+d8f9
	 b3fyGnqfN0JNebwCDY+i9ABnNyA1EOWDwZaiv0UbWOywFsDOBEsj7oiBu6cFMYbewvTJ/
	 1TbJ6zx0MuH1BWCccztmx18inw3CSeEmK5SM+MP5BTyGZ73QASwXkGHCI2mHukmcK/RTL
	 l7V8ctug56RwAa8ihEdTfsxYCRzUmLFW/d8rpmyKHj/KpKIHr5VwLOJ3HuNcTGX1ifa9p
	 /sVHxRUd7dvcXKEIVYkPdTpSssPFf9c9Iyf4Ui6+Yrip479gwNvwJIYSbEWe+pH480A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599623;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KY9LZ3uYqpM0lGSvTZ+SbgjXGNNflMj5PipKpKzzW9Q=;
	b=jFgOfdmLBTqEQhBtJHMHrmT1dnKSs3Yw8GFG1bxDL1Jj8HJoDmGAltTGXeQk/Q7F2gZD
	 LvQ2224lIrhhHE5zm1qw21SZpYJe2gqxKZ9cncajq/sOWuAG9R8MOL1hJCcIDDHVhxdFC
	 9+/q4aSZwDS0se/OFh+qhu8vv2YLfvpq/Y18WZggjXfsvRCfZ0OPuIm/GePJB83VXtqAy
	 dUv83D9itPMmdXKe71buqRIHcHlqtyN02ojo1U7IOiEuBGI7cEPaktq8cdPM/he8kJivX
	 a3Ef/m5DHLHy985NhCLZNFLlkC2P9MeoNd2giReUSn9gmPrR9TSlCtL+YaC7OHTxJcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mIU4JThT;
	arc=none smtp.remote-ip=91.218.175.223
Received: from mta0.migadu.com (out-223.mta0.migadu.com [91.218.175.223])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9F3606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB9F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mIU4JThT
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XH15JBFd8H2Js3BoVU2GvSN1qrPd1vbf6xFvSaAuGjU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796599620; v=1; x=1797204420;
 b=mIU4JThTJ30u76QxaY3traUjDhOQ6C284UuLpeUeEeZebUWuxJANOIyHdCkchwLi4KR0p/f4
 KwGBmAFYQRBUJRrt+N1THkGBkD02yv7H+4gPi1bwzR8ULg6WPuQcK68+EdlYQT4Oj+1k1jq+Hc0
 EK9EzbmnV1oiCtYSNbwpLhiE=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c3473a3514327b3b;
	Sun, 06 Dec 2026 23:27:00 +0000
X-Mizu-Trace-ID: c3473a3514327b3b
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v1 7/8] wifi: rtw88: add S9082C chip core
Date: Mon,  7 Dec 2026 00:26:32 +0100
Message-ID: <179659958251.692530.10684819108164810791.rtw88-s9082c-v1-7@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a24b23ed15-d1c0e4e1-4980-4488-bd0b-4dac83dec5ba-000000@email.amazonses.com>
References: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com> <010001a24b23ed15-d1c0e4e1-4980-4488-bd0b-4dac83dec5ba-000000@email.amazonses.com>
Content-Type: text/plain; charset="us-ascii"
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

I have twenty comments on the chip core.

On December 6, 2026 11:36:15 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +static const struct rtw_rqpn s9082c_rqpn_table[] = {
> +	{RTW_DMA_MAPPING_LOW, RTW_DMA_MAPPING_LOW,
> +	 RTW_DMA_MAPPING_NORMAL, RTW_DMA_MAPPING_HIGH,
> +	 RTW_DMA_MAPPING_HIGH, RTW_DMA_MAPPING_HIGH},
> +};

There are separate descriptions of the queue mapping here, in the
0xaf0d register value, and in the port and credit callbacks. The first
two entries here are VO and VI, both low. The credit callback checks
the high and normal page counts for those queues.

I think the queue functions should use the same mapping data. Please
use named fields here and the existing BIT_TXDMA_*_MAP() helpers for
the register value. REG_RQPN can also be written with rtw_mac_write32()
and BIT_RQPN_HLP(0, 9, 238), which gives the same 0x01779000 on the bus.

[ ... ]

> +	rtw_write8(rtwdev, REG_EFUSE_ACCESS, 0x96);
> +
> +	val16 = rtw_read16(rtwdev, REG_SYS_FUNC_EN);
> +	if (!(val16 & 0x0800))
> +		rtw_write16(rtwdev, REG_SYS_FUNC_EN, val16 | 0x0800);
> +
> +	val16 = rtw_read16(rtwdev, REG_SYS_CLKR);
> +	if ((val16 & 0x0044) != 0x0044)
> +		rtw_write16(rtwdev, REG_SYS_CLKR, val16 | 0x0044);

These values are the encoded EFUSE_ACCESS_ON, BIT_FEN_ELDR and
BIT_LOADER_CLK_EN | BIT_ANA8M. Please use the existing names and make
the reversal explicit. The ready test in s9082c_dump_physical_efuse()
can use bitrev8x4(BIT_EF_FLAG) in place of BIT(24) for the same reason.

[ ... ]

> +	rtw_write8_set(rtwdev, REG_MCUFW_CTRL, BIT(7));
> +	rtw_write8_clr(rtwdev, REG_MCUFW_CTRL + 2, BIT(4));
> +	rtw_write8_set(rtwdev, REG_MCUFW_CTRL, BIT(5));

These are the reversed BIT_MCUFWDL_EN, BIT_ROM_DLEN and BIT_FWDL_CHK_RPT
bits. Please use those names and keep the conversion at the register
access. That also makes the checksum and ready polls easier to follow.
BIT_ROM_PGE already describes the page selector in the same register.
BIT_INT_BOX_ALL describes the mailbox bits written at the end.

[ ... ]

> +	val = bitrev8x4(((addr & 0xff) << 8) | (data & 0xff) | BIT(30));

Please use BIT_LLT_WRITE_ACCESS here. Naming the address, data and
operation fields would also make it clear what the write builds and
what the next poll waits to clear.

[ ... ]

> +	u16 last_entry = (rtwdev->chip->txff_size / rtwdev->chip->page_size) - 1;
> +	const struct rtw_chip_info *chip = rtwdev->chip;
> +	struct rtw_fifo_conf *fifo = &rtwdev->fifo;
> +	u8 boundary = (chip->txff_size / chip->page_size) -
> +		      chip->rsvd_drv_pg_num;

Please group the struct pointers first and order the other declarations
longest first. Moving the page calculations below the declarations
lets both use chip. Please check the other new functions too, such as
s9082c_download_fw() and s9082c_query_phy_status_cck().

[ ... ]

> +	rtw_write8(rtwdev, SDIO_LOCAL_OFFSET | 0x0000, 0x04);
> +	rtw_write8(rtwdev, SDIO_LOCAL_OFFSET | 0x0080, 0x00);

The first write sets bit 2 of REG_SDIO_TX_CTRL. Later in the same MAC
init, rtw_sdio_interface_cfg() clears bits 2 through 0 again. The
reference leaves 0x04 in that register for S9082C. I think the shared
setup should preserve the value written here.

Please use REG_SDIO_TX_CTRL and REG_SDIO_HRPWM1 for these writes.
REG_PBP and REG_FPGA0_XA_HSSI_PARM2 can also replace 0x0104 and
0x0824 in the initialization code. The page size value at REG_PBP
encodes PBP_128 in each of the RX and TX fields.

[ ... ]

> +	rtw_write32(rtwdev, 0x0610, 0x87654321);
> +	rtw_write32(rtwdev, 0x0700, 0x87654321);

These are the two MAC address registers used by the port setup.
Please name them and add a short comment about the initial value.
The reference makes the same writes during queue setup. Do you know
what needs that value before the port address is programmed?

[ ... ]

> +	rtw_write16_set(rtwdev, REG_APS_FSMCO, 0x0008);
> +	rtw_write16_set(rtwdev, REG_CR, 0x60fc);

Please express 0x0008 as the encoded BIT_EN_PDN. The REG_CR value is
the encoded DMA, protocol, scheduler, security and 32 kHz timer enable
bits. Both init functions write these values, so using the named bits
in one shared sequence would make the two writes easier to keep in
sync.

[ ... ]

> +	rtw_write8(rtwdev, REG_BCNQ_BDNY, 0x1f);
> +	rtw_write8(rtwdev, REG_MGQ_BDNY, 0x1f);
> +	rtw_write8(rtwdev, REG_WMAC_LBK_BF_HD, 0x1f);
> +	rtw_write8(rtwdev, REG_TRXFF_BNDY, 0x1f);
> +	rtw_write8(rtwdev, REG_DWBCN0_CTRL + 1, rtwdev->fifo.rsvd_boundary);
> +	rtw_write8(rtwdev, REG_RX_DRVINFO_SZ, 0x20);

0x1f is the encoded fifo.rsvd_boundary for the current page layout.
Please use that field with rtw_mac_write8() for the four encoded
boundary registers. REG_RX_DRVINFO_SZ can use PHY_STATUS_SIZE with that
helper too. REG_DWBCN0_CTRL + 1 follows the separate raw access here.

[ ... ]

> +	bw_opmode = rtw_read8(rtwdev, 0x0603);
> +	if (bw == RTW_CHANNEL_WIDTH_20) {
> +		rtw_write8(rtwdev, 0x0603, bw_opmode | 0x20);

Please name REG_BWOPMODE and its 20 MHz bit as in the reference. In the
40 MHz branch, 0x0442 is REG_RRSR + 2. Using that name makes it easier
to see that the watchdog and channel setup touch the same register.

[ ... ]

> +static void s9082c_false_alarm_statistics(struct rtw_dev *rtwdev)
> +{
> +	/* S9082C uses bit-reversed BB FA counters; avoid raw 8723x reads */
> +}

The watchdog still runs DIG and CCK packet detection after this. Both
use zero for their false alarm inputs even when the channel is noisy.
Could this read the encoded counters, or leave those adjustments
disabled until the counts are available?

[ ... ]

> +	s9082c_write_bbreg(rtwdev, 0x0870, BIT(10), 1);
> +	s9082c_write_bbreg(rtwdev, 0x0870, BIT(26), 1);
> +	s9082c_write_bbreg(rtwdev, 0x0860, BIT(10), 0);
> +	s9082c_write_bbreg(rtwdev, 0x0864, BIT(10), 0);
> +	rtw_write32(rtwdev, 0x0b68, 0xf0060000);

Please use REG_FPGA0_XA_RF_SW_CTRL and the two RF_INT_OE register
names here and in the RF path setup. rtl8xxxu also has names for
0x0b68, the HSSI parameter registers at 0x0820 and 0x0828, and the
LSSI parameter register at 0x0840. Those names would help when
following the calibration sequence.

[ ... ]

> +	rtw_phy_cck_pd_set(rtwdev, new_lvl);
> +	if (rtwdev->dm_info.cck_pd_lv[RTW_CHANNEL_WIDTH_20][RF_PATH_A] != prev)
> +		rtw_mac_write8(rtwdev, REG_CCK_PD_TH,
> +			       rtw_read8(rtwdev, REG_CCK_PD_TH));

When the level changes, rtw_phy_cck_pd_set() writes the threshold
directly. This then reads it and writes it again with the bit order
the chip needs. I think the shared helper should use rtw_mac_write8()
for the first write. That would let this chip reuse it directly.

[ ... ]

> +		      le32_encode_bits(pkt_info->short_gi, S9082C_TXD_W4_DATA_SHORT) |
> +		      le32_encode_bits(bw40, S9082C_TXD_W4_DATA_BW);

How does a 20 MHz HT transmission on a 40 MHz channel select the
primary subchannel here? The reference gives an HT peer the channel
offset even when its bandwidth is limited to 20 MHz, and puts that
offset in data_sc. This leaves data_sc zero on both sides of the
channel.

[ ... ]

> +	 * Handle CCX ACK reports and ignore TX_REPORT2.

rtl8xxxu loads the same rtl8188eufw.bin for RTL8188EU. It uses
TX_REPORT2 to pick the rate on the host and puts that rate into the
next TX descriptor. The S9082C reference also handles TX_REPORT2 on
the host.

Here mac80211 sees HAS_RATE_CONTROL and the driver drops those reports.
Does this firmware handle the common rtw88 RA command on S9082C?
If it still needs host rate control, where will that run?

[ ... ]

> +		if (rpt[0] & BIT(7))
> +			rtw_tx_report_ack(rtwdev, rpt[7], !!(rpt[1] & BIT(6)));

Please name the CCX interrupt and packet OK bits, and the report byte
that carries the low part of SW_DEFINE. It would make it easier to
compare this decoder with the descriptor fields above.

[ ... ]

> +	if (!oqt_free) {
> +		rtw_dbg(rtwdev, RTW_DBG_SDIO, "No free OQT space for queue %u\n",
> +			queue);
> +		return -EBUSY;
> +	}

This also checks OQT for the beacon queue, including reserved page
downloads. The reference sends beacon buffers directly. If the OQT is
full here, the reserved page write returns before sending the frame.
The delayed retry only runs for the TX worker, so a beacon update can
leave the old beacon in the device.

Does the beacon FIFO need an OQT entry here? If it does, how should
the reserved page download retry when there are none free?

[ ... ]

> +	pages_free += (free_txpg >> 24) & 0xff;
> +	pages_needed = DIV_ROUND_UP(count, rtwdev->chip->page_size);

The TX worker can run while mac80211 is updating a beacon. Both can
read these credits before either writes to the FIFO, so both can
decide they have the same remaining pages or OQT entry. The MMC host
claim in the write helper only serializes the writes.

I think the check and the port write need to be serialized together,
as they are in the RTL8723BS path. Please also use the existing
BIT_FREE_TXPG_* masks for the four page counts after decoding the
register.

[ ... ]

> +	rtw_write16(rtwdev, REG_RXDMA_AGG_PG_TH, 0x6024);
> +	rtw_write8_set(rtwdev, REG_TXDMA_PQ_MAP, 0x20);

Please use the encoded BIT_RXDMA_AGG_EN in the second write. The first
write packs a timeout and a page threshold. The reference writes them
as separate bytes. Please give the two values names here so the
settings and their order are visible.

[ ... ]

> +	if ((addr & FIELD_PREP(REG_SDIO_CMD_ADDR_MSK,
> +			       REG_SDIO_CMD_ADDR_MAC_REG)) &&
> +	    ((addr & 0xfff) < 0x100 || (addr & 0x1f000) == 0x15000))

Please name the address masks and the low register window size, and
derive 0x15000 from FW_START_ADDR_LEGACY and the MAC bus offset.
That ties this test to the address used when writing a firmware page.

Best regards,
Luka Gejak
