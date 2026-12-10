Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919267;
	b=4xCEJW3TEsUcwYbZuS4uT0ATDvXRbp0KHXgjFvV7RbDhaKJKgfAb5oO/vRwjZFwNTQKg
	 OFMxkvecNGohVAE38myUytvzde9kJV+OIOwR/u9pcZRCCdpNYvCITV4eLP/GrOCgywEfL
	 hnbw30r0wSP3bnJGYcvUa62LxKZchD2v6QNd+MyjwEcSV5WPwegmkFvjtDlYu/JQlashI
	 XTTHZrI9Vk02szkz/jQWUDo8za9+p2DZsWEbdr8rCj7TWTpLuc92+YCR/C24E47s8DPDf
	 BUaNjrYF2ElzakSIiETbijM4HA+dSqulKLGLHf/Yd4gLe8P3VSwXDqtsl59GAGhRXGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919267;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3GPzf/EFTgCOI4wUqlJpMvqSsJVvVDnE3T2hmsCGCGo=;
	b=kffAl7s3Kc4K7mzdIzd+zNCUmH0bhANGDzOx5gPEapcLdjVy8m2YDPICNg01QU0yA8Z6
	 EbRTrmA8ObTpu4wp0QXc2ylQFYgRftFB0bZGmgJ0qlJbwERS+2HhYtVm6A2+AG25SaIyp
	 ZJIU4yyqXomNkq0wMZgnead2Hz/rT/ZghtATVBveW5Cgr18Af2b0V0Me/UToN31tYdyww
	 OekhxnlD3zTRMczjBu9bJjEW+2JSe5aTfWtQBUJTwdKqIo+Pk5Hp751gKERHSSQoVzqSE
	 tH8Pzl4ZouSMSHK2N882xK0vo3QeEcx0brAbwit/K+gDeE+6itwqIKnuyF8HN3nD2mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TQFAyM3D;
	arc=none smtp.remote-ip=91.218.175.42
Received: from mta0.migadu.com (out-42.mta0.migadu.com [91.218.175.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C6C606A681
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C6C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TQFAyM3D
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=W2t2EbelnkEz0mTKsrRZd1kabtOmg32A2JvIzadw6rM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796919263; v=1; x=1797524063;
 b=TQFAyM3DT97T1O5GSEuBJ9vMKPhZ0Rx59yhOz2HEv4aoEx5NF6PLhzTEMSp6HNXCogDVLzRM
 wFM3BpK7Wj1pSV6dWsgyCBcuXA5CtUCtTZ1hs4CnfKE/Arjef3cnOXotAWYY59SGoFfncA+CG19
 QXqDV2THglTsBsB5HzEgknOs=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 439aca2da2898354;
	Thu, 10 Dec 2026 16:14:23 +0000
X-Mizu-Trace-ID: 439aca2da2898354
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: rtl8821cerfe2@gmail.com
Cc: linux-wireless@vger.kernel.org,
	pkshih@realtek.com
Subject: Re: [PATCH rtw-next v2 4/5] wifi: rtw88: pci: Add functions to support older chips
Date: Thu, 10 Dec 2026 17:14:19 +0100
Message-ID: <0198757d-3ec6-46a0-abbd-6263d83a752e@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <c84f6b77-f877-4823-ab12-73cde6c34ccc@gmail.com>
References: <a3e4d1f4-5376-4cd2-b000-06cd9b91c9a7@gmail.com> <c84f6b77-f877-4823-ab12-73cde6c34ccc@gmail.com>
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

Hi Bitterblue,

Thanks for working through the v1 feedback. I have four comments on the
PCI rings.

On December 7, 2026 11:49:45 PM GMT+02:00, Bitterblue Smith
<rtl8821cerfe2@gmail.com> wrote:

[ ... ]

> +	for (queue = 0; queue <= RTW_TX_QUEUE_HI0; queue++) {
> +		ring = &rtwpci->tx_rings[queue];
> +
> +		ring->r.rp = 0;
> +		ring->r.wp = 0;
> +		rtw_write32(rtwdev, addr[queue], ring->r.dma);
> +	}

Stop unmaps queued buffers. If OWN is still set, this reset leaves the
slot marked busy on the next start. I'd clear the TX descriptors once
DMA is idle and keep the pointers to the next descriptors.

[ ... ]

> +	for (idx = 0; idx < rx_ring->r.len; idx++) {
> +		dma = le32_get_bits(rx_desc[idx].w6, RTW_RX_DESC_W6_BUF_ADDR);
> +
> +		reset_rx_desc(&rx_desc[idx], dma, idx == rx_ring->r.len - 1);
> +	}

[ ... ]

> +static void rtw_pci_old_reset_trx_ring(struct rtw_dev *rtwdev)
> +{
> +	rtw_pci_old_reset_buf_desc(rtwdev);
> +
> +	rtw_pci_old_reset_rx_ring(rtwdev);
> +}

As far as I can see, rtw_pci_stop() reaches this before
rtw88xxa_power_off() clears REG_CR. The card can still write RX status
while the host clears the descriptors. It seems safer to quiesce DMA at
stop and rebuild the RX ring at setup.

[ ... ]

> +	wp = ring->r.wp;

[ ... ]

> +	memcpy(&tx_desc[wp].w0_9, &tmp_tx_desc, sizeof(tmp_tx_desc));

[ ... ]

> +	spin_lock_bh(&rtwpci->irq_lock);
> +
> +	skb_queue_tail(&ring->queue, skb);

An AP can send a PS poll response through rtw_ops_tx() while
rtw_tx_work() sends data on the same AC. Both can pick the same wp before
this lock and queue two skbs for one descriptor. I think irq_lock needs
to cover picking the slot and filling the descriptor too.

[ ... ]

> +static int rtw_pci_old_get_hw_rx_ring_nr(struct rtw_dev *rtwdev,
> +					 struct rtw_pci *rtwpci)
> +{

[ ... ]

> +	return 0;
> +}

[ ... ]

> +	count = min(ring->r.len, limit);
> +
> +	while (count--) {

[ ... ]

> +		if (pkt_stat.is_c2h) {
> +			rtw_fw_c2h_cmd_rx_irqsafe(rtwdev, pkt_offset, new);
> +		} else {

[ ... ]

> +			rx_done++;
> +		}

[ ... ]

> +	return rx_done;
> +}

With a budget of one, rx_napi can consume a C2H event and return zero
with a frame ready behind it. If the interrupt for both was already
acknowledged, the frame can wait until the next RX event. Could we count
all consumed descriptors and check OWN for pending work?

Best regards,
Luka Gejak
