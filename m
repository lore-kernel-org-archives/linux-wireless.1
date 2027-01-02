Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911028;
	b=0RjaF8wiKJAUYmCpPJFqyYdTRtb/2MeAxViMhh46j4CaiXmGoY0aZk3zQjYNbumsMqhE
	 aobyk1zcYnymjQIy1dv/4mKUl9nZJZQqjMetoBgTO6ntNlAaSL33f40mE8RJZptVAp8Gx
	 3b2/4l57BV9rBQ5jjUpYZ0tLBILVCWy3owbbU1JN84sY9KUjd1C0MqqhQxbOcoIHv8jP0
	 beEyiK5YP97SQeIyGfrcmJknCTCXEZKXORLGrVAS04/1T9EaNJ51blAQ3Q+suvH36+Rx/
	 hXSSzzqgk8WpVOCh8j7AvIaPxd7p4SlQYcOZjTO8013pejDv4afBMHjJcvzH2tOL8PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Sp3q36fZSuHM5BJZTEDv1ToBjArkjx1ew5ErVfnOVCU=;
	b=fjCmiD8W6+eq8a30DdOo/WWWW+9gZaenlf7q8IP++CDjQtdgE+EtA/cPko74n/CWTO7i
	 gwp2jfhNTpF3JfdUnpLYN38lW7WInVf6v7YU4YBjjCt5Duz/F+GMzJ2m5Grs4qyutnR6r
	 M0rqs5PIguDDP+QD27bhn/a/mvmA9E0DOO2FUL/Lms+gKRAk7IMMEdAyR6epfc3EePG97
	 Z3BnRvA9MUeQALI2eVSGEI116nVa6enBhUUjwyKStQJiG7pAIdXzRXdcyiGgTvGsFoMNc
	 nHk/GrzCJlN54zJxYILc4M0kYaFNRg9cOMb+kAXnBpjo0OILJjNAx3/g0YZx2WAls/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/8tmAWf";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59576606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 17:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59576606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/8tmAWf
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso60792705e9.1
        for <linux-wireless@vger.kernel.org>; Sat, 02 Jan 2027 09:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798911027; x=1799515827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sp3q36fZSuHM5BJZTEDv1ToBjArkjx1ew5ErVfnOVCU=;
        b=j/8tmAWfsHyIMkRQnOiUAf5E2Ar6vQpRN1RqxzmBclB9XECHauLiDGsf9k9i9sJCbC
         vnZ5PDucrqKA6+w56fAhwcubWXjZmT43Z4lT/myvCA64G2KllOQp4rXxy/Jbyb2/fAC3
         QMA23cUX7ZS3ahwOahDEZE17/29uQGhmeJuWA0Uf0jfHXthGIhFJbrtLgltRhJVtl7TL
         zy7WwaR5QjlPqGc71gYjH1pdjxfiFCjPMnk53RmAz0/4a8wHP6reQYAeHhWWsbQMcBGF
         AmfKdvWTKjZBeLATliNZIXmD+FtcEOwB1dAQjrjysd8oTa9gcp8h0nbLEk9mMxDNnh6G
         nyiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798911027; x=1799515827;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sp3q36fZSuHM5BJZTEDv1ToBjArkjx1ew5ErVfnOVCU=;
        b=iolDsstiYWn0I0cfD745Limu2ybXjhgpM7vG5DX3IL/eZHRCF2Pk5COZ3+XMjMEocl
         0yXjoT1oX4LfrksSRKljg90z661azs+d2GhOQDPWC+Qe3FZbJ2BZaPFwy4ojfhAP/qHF
         MbsxbMDbrl4U2VwEt17xaeoQjC4Os7umxE8Z2GvAnrQzdFs5wxrCV0mTM2QowNcoJman
         RwG7ssrF/5ISuliBET7UloYzPUj2Ha373ZI5sZFMM2CRk8xj6CFIVGJRIjgQilOnM8dE
         ekAiJneQE2hfgw6qTWFLWLLJw4gUIUmXFUseXb8JI9PlZVfATgF8uTsaYoFscULMd2j1
         TCYg==
X-Gm-Message-State: AB4q+uHAX4B8m3jydFoGExwA/VOSQjtfX3eUIgiSN1Cn+dGK5MVVEowV
	KbbwB+FngkwJ2+0s2GYE1qkqwGIZUAvQ4T3wFI4cSX7KWhNnXwXwHCQ+
X-Gm-Gg: AZFdTZf2sIgx5XVeEnjARsINmoLm6MvR7vkdDB2hJyje4hIhwdJzqEmuM+oOJZMK3o6
	cm7HtkJhyoVLAPQTGpYn2nIGnafhmzE6odZHwX+dnzRO/m1FjheROMnhzzBCVSEiil63JyiFFS5
	wJgDzOslG3QLem6f0q1e4swnL1iwdOjPlf90SrWIBXkk1plDthy0+1cBFmEIlXrWzERJawUeFD+
	E9HcvzG42sJz5K7pW8eXwq+Ma4akg0QfpYVdWg7r5CYCSd8Uu3yQzu35YfEEJ0Xy/af6heezSkp
	VCCLJ3vmsGdEb6v/yu8shiFR/vVsrdvZsGWOlM4fnST6RGCLw3MY10lqq6jgh3if3XsX+Td82p3
	3JOz4Kt/+owQISW/t5Ja7CgVVp7Bz3n7qG032VF/Nq+sR26KVMU3h9rOFNvK1dymKKCti6AntIQ
	g7eeL7uyu9C7MF88jyXQOcLHe6uc74eG1TTHzRNSAKQWpmIPILjkXDWzMJiyTb0Z+SjgDqH1bkP
	+NSM1nvrlPl4WJUe5iOp2lftFUGdpd/L5BkmejCamg7dWDANEWTHIGNOIyi4ol8yUfz6URV385h
	IjaSOR6yFiAoiv546/XQIjpAkTvd12REW5bahmT00jl4YrfvKE85a6e3AxY=
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr510603825e9.14.1798911026667;
        Sat, 02 Jan 2027 09:30:26 -0800 (PST)
Received: from [192.168.1.50] ([79.119.240.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm474920185e9.1.2027.01.02.09.30.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 09:30:25 -0800 (PST)
Message-ID: <4f80942a-59a8-441b-88a9-3efec14620c8@gmail.com>
Date: Sat, 2 Jan 2027 19:30:22 +0200
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH rtw-next v2 4/5] wifi: rtw88: pci: Add functions to
 support older chips
To: Luka Gejak <luka.gejak@linux.dev>
Cc: linux-wireless@vger.kernel.org, pkshih@realtek.com
References: <a3e4d1f4-5376-4cd2-b000-06cd9b91c9a7@gmail.com>
 <c84f6b77-f877-4823-ab12-73cde6c34ccc@gmail.com>
 <0198757d-3ec6-46a0-abbd-6263d83a752e@linux.dev>
Content-Language: en-US
In-Reply-To: <0198757d-3ec6-46a0-abbd-6263d83a752e@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/12/2026 18:14, Luka Gejak wrote:
> Hi Bitterblue,
> 
> Thanks for working through the v1 feedback. I have four comments on the
> PCI rings.
> 
> On December 7, 2026 11:49:45 PM GMT+02:00, Bitterblue Smith
> <rtl8821cerfe2@gmail.com> wrote:
> 
> [ ... ]
> 
>> +	for (queue = 0; queue <= RTW_TX_QUEUE_HI0; queue++) {
>> +		ring = &rtwpci->tx_rings[queue];
>> +
>> +		ring->r.rp = 0;
>> +		ring->r.wp = 0;
>> +		rtw_write32(rtwdev, addr[queue], ring->r.dma);
>> +	}
> 
> Stop unmaps queued buffers. If OWN is still set, this reset leaves the
> slot marked busy on the next start. I'd clear the TX descriptors once
> DMA is idle and keep the pointers to the next descriptors.
> 

I guess that would be okay.

> [ ... ]
> 
>> +	for (idx = 0; idx < rx_ring->r.len; idx++) {
>> +		dma = le32_get_bits(rx_desc[idx].w6, RTW_RX_DESC_W6_BUF_ADDR);
>> +
>> +		reset_rx_desc(&rx_desc[idx], dma, idx == rx_ring->r.len - 1);
>> +	}
> 
> [ ... ]
> 
>> +static void rtw_pci_old_reset_trx_ring(struct rtw_dev *rtwdev)
>> +{
>> +	rtw_pci_old_reset_buf_desc(rtwdev);
>> +
>> +	rtw_pci_old_reset_rx_ring(rtwdev);
>> +}
> 
> As far as I can see, rtw_pci_stop() reaches this before
> rtw88xxa_power_off() clears REG_CR. The card can still write RX status
> while the host clears the descriptors. It seems safer to quiesce DMA at
> stop and rebuild the RX ring at setup.
> 

I will add another patch to call rtw_hci_stop() later in
rtw88xxa_power_off().

> [ ... ]
> 
>> +	wp = ring->r.wp;
> 
> [ ... ]
> 
>> +	memcpy(&tx_desc[wp].w0_9, &tmp_tx_desc, sizeof(tmp_tx_desc));
> 
> [ ... ]
> 
>> +	spin_lock_bh(&rtwpci->irq_lock);
>> +
>> +	skb_queue_tail(&ring->queue, skb);
> 
> An AP can send a PS poll response through rtw_ops_tx() while
> rtw_tx_work() sends data on the same AC. Both can pick the same wp before
> this lock and queue two skbs for one descriptor. I think irq_lock needs
> to cover picking the slot and filling the descriptor too.
> 

If that's true, rtw_pci_tx_write_data() has the same problem, doesn't it?

> [ ... ]
> 
>> +static int rtw_pci_old_get_hw_rx_ring_nr(struct rtw_dev *rtwdev,
>> +					 struct rtw_pci *rtwpci)
>> +{
> 
> [ ... ]
> 
>> +	return 0;
>> +}
> 
> [ ... ]
> 
>> +	count = min(ring->r.len, limit);
>> +
>> +	while (count--) {
> 
> [ ... ]
> 
>> +		if (pkt_stat.is_c2h) {
>> +			rtw_fw_c2h_cmd_rx_irqsafe(rtwdev, pkt_offset, new);
>> +		} else {
> 
> [ ... ]
> 
>> +			rx_done++;
>> +		}
> 
> [ ... ]
> 
>> +	return rx_done;
>> +}
> 
> With a budget of one, rx_napi can consume a C2H event and return zero
> with a frame ready behind it. If the interrupt for both was already
> acknowledged, the frame can wait until the next RX event. Could we count
> all consumed descriptors and check OWN for pending work?
> 

Is the budget ever going to be just 1?

Should we count C2H events in rx_done? rtw_pci_rx_napi() doesn't do it.

> Best regards,
> Luka Gejak

