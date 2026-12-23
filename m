Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994903;
	b=1enuvlKck/A0BZiJkL7tWIAszdFKC2DPiUtOxLQcAbPfkxJo4vT8xYoS5ire5xsS+Tc7
	 lqU6kyjy8lu/G7kETJYh/kZqlH4fyC6T1aRzBvl+evb+UyZWiZzq111b/sIun/yEw0/TL
	 Q3kY4Cya9TIoVwWlhvjOErv2hso2ZO3TwAxC3sveC+RHZQPNPeI8nQ9/sDevtDt4N/0eW
	 5o6dB3WvTfDxuINXTEhZXdCOUvTYzERRxAoh9wgA703E7G7gpssTxDfoUM+cGXXHrQCiS
	 h2jVNdfIKAYOoZZocWMZlTpQphkT/Qg+6IG98LItPjs0zkLzrMhmyOJ4LC3TixLo6XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IUtQieTL4v2njpd8XY1dfbM2orynoZ9uQ0Q7O0B/jDI=;
	b=cMq8jfWMoMLl/n47ZKCD5c17EJ8S8agymB1sgzry5pMaZGNNbHbBDEpw+98uF+rhDsHq
	 nlhPXhd96o6gNcCY0H42qAjKg17vF0UwGym8zMCV63yWiWgKahuZNr22r3fqwccaD8xpO
	 EtR5r/rnRS75gilNvTGDjmahAfn4STmCpi64cw07IQ2vWVwHMsOMDuzxLYWWrelwB2/6Y
	 vjPtWIiZqlZbBDUCtz61lKOVF7mx3EC0otgrj+3F7UZroeF6JyX3K+ZDLamhmQ89HZTuU
	 lGStQlDqYczeVBmAVqBWJVexf/BpEmAZvldBIsfQgr9XW/ZjdADWYo++gxRazuSgcXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RBr57EI8;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40FC606A338
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40FC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RBr57EI8
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55abbe80d3so223344866b.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994901; x=1798599701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IUtQieTL4v2njpd8XY1dfbM2orynoZ9uQ0Q7O0B/jDI=;
        b=RBr57EI8WA/yz22xFrwi2tdfJ9m3IlZ0M5rHWdbYE1LJh6E1fyXTkCvHSqeOg5Kf3I
         iNXrpgfJy41Y0bOE/qxBoY6OpKwAAFLEkleflyVxz2iQzFbJglhiJYC2DkDs2Ds5RFMB
         r6/LUk61GsBacCDISvQ7TQa5cZyNwzlhaSycQ2uFD2/2842pdDDOlh+iDbcYz4mfQ8KP
         G1F9U0G49lLllGiYClVqety+DjZuxvnLmqpWulieF8BEL/0k5LUzAf+f8d8bs/tnutaL
         w6Yt0m/AKNk4pNIDelGBCLnVyuvZdsEeyGP40vJjG0dGCuoL9DQRm8zqzhcZ+PqBU0xA
         /CPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994901; x=1798599701;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IUtQieTL4v2njpd8XY1dfbM2orynoZ9uQ0Q7O0B/jDI=;
        b=TvUOI0QUK1beKH3u6zPGPpM2QwXjV/lK6oR8q35gMjOfXhwir4cR0cdV5CLMYfmRT0
         BqRjgSfNSQ7Novg+yY6/ww2fU/ED5YKnRZj+nQpCNziM8B0ExdLRT3sTb6g5BzX/ANOG
         Cz+n85AXgzrnX8L2s4sOOPHdYWe/q9oNjh+Vht4pYHDpxhdUtT+9v8pK0DxMZQGEuRjG
         Ufh/9rcCbbzzDUaRJkoqJ2sV1UJBdTrqe6OfYiKpACHJriev2KcVE6mdclJT6GgTAKdj
         JrosPgh7+Wwn2HqrOf3dvE/2EZ9JFL+qZ/B9z1vm+qFTsHMReD7OGvSe6+/ka6cU48Ma
         mNuQ==
X-Forwarded-Encrypted: i=1; AL+hErFq81K7HG3i2guN00sLttj65wJUgnRGO90J6HCZJt//m7TQeMOJxZxUBG2vubdiQSC/2I5t6sVPalDOqJjkBw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9JKDyDrq0mVWNf8Tdvwy7pzcOAKJX2ktf6qNgY9cT0jJDBq7K
	O2NyAeBrBVQmM6HVt3fHCfZHwpqFf6g5cW4vneA5DbwK0RiWcB4Itx7MyDVhBbtIew==
X-Gm-Gg: AZFdTZcdka0ORFDQxrBFsb4AR+Kzqw8cnPhMbEFipLNekAVk1HY8vua7hjhxgufZ0Gz
	lhKEaEYb95PxRdRO8eOGfYIa/dmIEo3x+bijV2vDY2NVz2Ar1VVD6P4XvyEwlgu0sF1aCVbdy0A
	67Is+RDN2lBUGkuf/X5epyUDRaMCK35dVmGkQBAL3EIninjVm8rdTsrL3XhzfmEJ0hvGV4oWGqW
	RLRSAsNXSBqdf190O5HH/e6UC+Vfkcd6O7sgU34x2AmqQsDAI+9RvY8moTmgAphJzUWS7vUrMsC
	W2sOToFgahxUwsaST82y4hmRg6B7RUFqhhz8Ct0Ru7pUiZczTKDYf31vsMgRxYgP4va9/U7y8M3
	gjDzxQPe4Rm1R7JpuP7QPj8ui/vlRKmovjzqZQLAKu6kzJN8x6OzydPoOxaKBEvTfbiCXCLvu6a
	PjnUPhuYpsvnJ42J2qk1RZIasWmL8oCH0mtU0RfOMMui/q05RdcVpTu14DUKCToyJi8Q96vXGSD
	NBB212RlRTkeeLTWywQA+2MYSoy5spwNJWWp89GQ7/wGbzrVnq3qfzHxLZBjWjHefvd+mu4FSjf
	J01YEzJJ7Bxso6WWUC0TCbgO7RwBBK3cSZ72rljebf/UP3MD2kh64i9qnnDerkR1+dkN5suxcdc
	5Z/+NipWxoZ+b2SdhrJb9rz/6nzhkPJhq2D3XX+rK/JdAHf/BEL/XEuBfGexckVELcwjq6PG/q/
	9FLDA0gX8nUN/tIu8aPTQ1tBB66metyvoGckYpidiUC+ojrdmvaw6f6RqUSRA3G/JL8etm6x87F
	9nditY2siU72rFIiDR6sd/lbAdsNwvC3ZpGVg6ZuHHKa+D4nu1hjoIY7u1yWAbV9TabIrnbq/sj
	yoFFhCtNbslUUYt94giZ5cyWpjNvjzm0NA==
X-Received: by 2002:a17:907:60ce:b0:c55:8ac5:91d with SMTP id a640c23a62f3a-c59ea80397emr264893766b.15.1797994901519;
        Tue, 22 Dec 2026 19:01:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f332asm296571366b.40.2026.12.22.19.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: gaole.zhang@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	jeff.johnson@oss.qualcomm.com,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	hangtian.zhu@oss.qualcomm.com,
	gaolez@qti.qualcomm.com
Subject: Re: [PATCH ath-current] wifi: ath11k: fix mon_reap_timer setup/teardown mismatch
Date: Wed, 23 Dec 2026 04:01:39 +0100
Message-ID: <20261223030139.318953-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
References: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 17:38:03 +0800, Gaole Zhang wrote:
> mon_reap_timer is only needed by chips with rxdma1_enable=false. Move its
> initialization to ath11k_dp_pdev_alloc(), before any RX pdev allocation
> can fail, and guard it with the rxdma1_enable check.

I had a patch for the same bug (14/14 of my RX fixes v4), and drop it in
favour of yours.

On chips with rxdma1_enable=false two paths still delete the timer before
it is set up. My patch had the same gap:

- ath11k_pci_remove() before the firmware is ready runs
  ath11k_dp_pdev_free() without ath11k_dp_pdev_alloc().
- A suspend between ath11k_mac_allocate() and ath11k_dp_pdev_alloc()
  deletes it in ath11k_dp_rx_pktlog_stop().

Both give a CONFIG_DEBUG_OBJECTS_TIMERS report in a KUnit test with your
patch applied. timer_setup() in ath11k_core_alloc(), next to
rx_replenish_retry, closes them. Do you want to take that into your patch,
or shall I send it on top?

Julius
