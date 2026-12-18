Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566198;
	b=TDwPlau47G8s7k3etlF0A3JCnmho+ycXzxnItqXNrlxSRvlcBjaTTGJ5Jr5Hc9BtLhoQ
	 gtcky+7/uwXai9szebBVkojMnLgtuAjukRdL78FoQmaNOv8Cdla07hwqQsdaZNJrwsIYk
	 rKjjDYVcbbCgOX8uSAHSgWK+Oc4LZ82ekS7oYTtgUpTLheoQRXTaOXzBzYJIFX1XLWPYa
	 WOzYch2rj0Us3OlkMDNwztgVRUhiI1C+JEx6WgxUsU4U5031FevviUz16kgbDkKA0Pfjv
	 k0UzBHOGwf1A5Dw7Xih2+vYSebak591l4XfaK+81zES/Qsqwi0pPa3QkwlZJiLEx4OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMnwu4/qznd6hbjBvQRmfsqvaUJNJB4ojl0a0iITXng=;
	b=Wn7NEd78CrNV3o0p04ksc5DtlEY/GrqfjNkajeLYJFYOQFHgOnuCsWjIBLc6/fDLGbrR
	 PSs5IOb+LiIRlDq38ZCBrjlsbFOpgks/C66QuVjzu8Q1li1e60c2tNCQnUhjH8I2jdoiV
	 8N/WVMVSxHqhezOorm74hBezUvl/4NtLgHR+C2zW0i+iXok8nRuCXm78ALxokKkEui+ka
	 DI+PyOcDJXzqLQoXqMty0oRPqS1gf3/n1H4HfR86XX86oxAxuYXtKs8585IpqEFfE8rsW
	 4L3AyOs95qZmYb03c+4NX6faO+Lrg2uZeE/Gs0bxjcsuNmAS59kaWbP3Neg8jzlSHag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uEplbDu/";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7D0606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEplbDu/
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d1859e1cso228114eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 19:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566197; x=1798170997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMnwu4/qznd6hbjBvQRmfsqvaUJNJB4ojl0a0iITXng=;
        b=uEplbDu/OduA7x5rSKgV5Dc7tsDdn/30eMyuBXQBfEFccEs6wlds1t8Slkn1Z2Rwgl
         /uzkOaiFUuP+/hLyHmbz3tIevdg+uvAbkX8tWdqShvLCTL9Ts9GkmnTTTUx55Tj8q33K
         +0sAvGsTQL87ZY3Y9EjqlkuXDv90NbjyDfiLsMmY+/qYt2PBBNOKDH4+SEB17ueeHOuo
         dQtMyyY5vBExjFgg9pev56mjKavPGL9adZJ4hQ6h0GEQYbthETw0FOZz+YbC/2h2UWxj
         UavYESlhOJ14emL8AbwbjlqI/rLz8LQQ/HrMZF5ZxvRLDuYcr5rtAmpC9U5ECT+6mWhE
         AGMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566197; x=1798170997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMnwu4/qznd6hbjBvQRmfsqvaUJNJB4ojl0a0iITXng=;
        b=DRAm9o4HdDzV+YaDZ9rT6c0Ra1a2Am06HbyBKAzEswt8x3PGz6ABQ2rA4Z+ZPOiUVB
         jsJEtMXNIK3mO4YHSj0rCDa4MZGBRyE5BfdY1nh9ZhPJGKKmBecmc7MPcK9Zslxs3PPG
         a1fX5NV2v/XuhrIEec0caRnUwv8TiqinlKrdpy+Dp3qABfaQQ7VZeSLvaqhWVMpuo7fz
         2+x/OFQGg6a5dwb6EZ7k00lQbtNSILdrY9ugvYk8ED3oGkjIBbE8Aah3Tjl/mpGR8SrS
         e8Fbk/ng4XRxu0WNx8lzfP7kLgMoHZ7VpUv60W6GsxBy9i9wdIcr0X0JtQODEkU9Cnhm
         mb6A==
X-Forwarded-Encrypted: i=1; AL+hErEJjdKmUPHMlO62jaE1wgsaPvMmdUG+ThvX8di/D299pOyaULVshtsmwVG4iD9/h1GOwXSLovqj0+4z5LfhpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXz+wbGzNCCtch+JGkkUv2eeHHggpx7BW0Q/R7qatJ8ZfgY+cP
	E6sJEPUYbOcZBInMf9Kqw8pF6w9vggkxxHWx+6fvrwPEdmul8rsqaxQ1
X-Gm-Gg: AZFdTZfm2BE8tcAPjrYEiaAT2LbuAxn7+y8CsU8lKP+HB5ymJO7VlpEPqmUpE0aP3NW
	Zf2dH7u9JB0g30/CzBFa9KYvzzXDiQDBwUMkoXuXDtr9I1pj18otaBTql2VWDn2lHMFQ2Vi9Txe
	jSOY/c/RpmwyKEuRRsDr6oXW/Bikk56WRU+yGaIc8fJ9RqVaguetX527JVaCRLHQnWWH2sjIzyu
	0TJRH07Tgv7Ym5OMnkpKZjjUx39r4e5dkKX0tJB7Xa8xYwnDqj2602Ax9FFF8Z/jesGpm1qUpYF
	OKDKnBhUj36vDeG/Sbtyq/St5bb3YNmCPvuwL9auRKNqtyK+7dpc4i3PCmGv9Y28MnssTXdI18L
	gUmp6tlJCogFq/M64yEuy9tKt0Xy+iMmPlnvSNbjd46psquopmKwIug37tgxCxsgQa+vJ7gBGDt
	ibzlXaSgzp3QijNlxbboU0PKjpckN1Prk/zIspHCYHBKMvi9NnyUIkt0SplxLE4ygoBkGn9k7IG
	WRPsNWBpmIr7pxHxerH0ApfuGsv3aFWq4Ri4kZIvjKbWdO+IOX9PrH6+uHBy9bLHBg5cqRx4QCV
	blhFIzZbva7u8HeiftS5ynSL48gdRO6a444YxqCGRyIJS9Nqip/ESJA4LD5qXfnCB7i1ItEyk7G
	I
X-Received: by 2002:a05:7300:501:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38a7267d048mr6400903eec.15.1797566196621;
        Thu, 17 Dec 2026 19:56:36 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a7cb3c919sm4760443eec.6.2026.12.17.19.56.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:56:36 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Zhi-Jun You <hujy652@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: Re: [PATCH wireless-next v2] wifi: mt76: npu: mix NPU flow hash for RPS and gate on NPU RX queues
Date: Thu, 17 Dec 2026 19:56:31 -0800
Message-ID: <20261218035631.2726025-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAHGaMk884gq8fJnHxZJxTk_h+A=cHuTQ=5AoMp5ZtSukhqJA+g@mail.gmail.com>
References: <CAHGaMk884gq8fJnHxZJxTk_h+A=cHuTQ=5AoMp5ZtSukhqJA+g@mail.gmail.com>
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

Moving the queue check inside mt76_npu_check_ppe() (with
mt76_npu_device_active() checked first) makes sense from an API
consistency and maintainability perspective. However, I just noticed
Felix already applied v1 in nbd168/wireless (mt76 branch, commit
4113079e9810), so v2 should be dropped.

Keeping the inline mt76_queue_is_npu_rx() check at the call site also
avoids the cross-module call into mt76_npu_check_ppe() for non-NPU RX
queues. If you or Felix still prefer moving it inside mt76_npu_check_ppe(),
I can send a small follow-up patch on top of 4113079e9810.
