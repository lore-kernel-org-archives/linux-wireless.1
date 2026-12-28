Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479936;
	b=5f9GS5YtVLwv1pVte8E43XbpFV015meEmLfQFuQ+b7wJwlQtB1LyR2xF9+D4sA1m4TMi
	 NBQqzhNDEzVRoXGLJBxzgYUPD3bXbu89MdrCBYqEKQF/X8eHoicH4jgad8AUKE+tHu4Wn
	 JiaiCS58ddkFrxo9HnufR421kRmndksdKgZE4vPuVHVcyceVh+nO4rwSEgcEAADt0Cxuo
	 1TBVE1bcIVKfhFlQl4RuQJDom7kxzxKZD25tyVKdM7i2W3PQdGe/bqaMxW7uH359xXgN+
	 MjTNpYxIZq2b+F2uOys4o63oPgA1aD6C9VsQZ8pynQvoRYBpsGjNJMsfx+mcHkHALsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=;
	b=OHQk6NC0BCm9Z/t6RgImaQjZTKj1mTnzKVSKt4lVYh//ZFUIMiRjorOx+vnEsFEU77g5
	 FnVRtCaFF2wDQy6rQOxuySwhxKsd16NSZ5PKZl0NS7YdkE7EiMlhCcXAU/VLkg+ACTqnc
	 +NP7WsNd8BqBGwbRZf1ADmpkOxF3CnBUG31ekM0eYucKUj29jY1HzSH6pNZI76EtAHGwl
	 Ahqgg6Q0F2deR7eobNB0mLT0Rc9leDowbmSHd9ctdUYHX+objYkial8mgg62poUP9FDq6
	 U09Z7rEKx11X2T3kuTGMh/QNIQvi0+LMumF6hfmMBWuADD0qi7Jf9vuqEdwZ0OIxKKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OSTDZmfe;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FD8606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FD8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OSTDZmfe
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598f0c533fso770556466b.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 09:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798479934; x=1799084734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=;
        b=OSTDZmfeboD7g+QwYl2GaxxZ2iX75BkoT+cuDDuZDY3FUuFUBOohMrksxidZ3VTlSV
         yqXvZYbeTE6ZGmxFliA5Tw8qEC2FmBfxS4/HOceNcE+w4dNOgUKDEFnAMuAAT7E4nDXs
         xrbJQNZhLCceREEwG6am/azZ5wB++wpwmLUD4Z6E95WYq7fBSyUnutUimDGFejOVctAI
         aJCAoxL3SUNyuqq/oDe3iOT7dzOCHDhsH293fQ1U6LxWUI16ujZoj2BSxfUxehJwfiHe
         foIQODnNCW3fn3RrV1d1vXtmsifmq6tPwNq/XBrvpivx8miFAcWISxGJO3K9W1uqFJ/G
         QbVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479934; x=1799084734;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=;
        b=Aipsiyao2IVkAu2XV/PcbgW+z+Ukcf5pOyrfaGNhPGXzJ/AaqFRstVgNUp4DgN9xyq
         IUP2x5439rCi/YnqZmGKaxXWQF83hc6HDoJnbfydZ0WdPGISwfucYBsm5mAj56WxP8z+
         S7Q4O61kae+xok9p2cMXAnL3k9MAXino7jzBmNvSPu1LB3F0JzeDdbdTnt871oJemWMT
         jnRnNs9pIzH7pMGoAFkEGCOhGdzARx2PYugKy71c32xNDmzNsp5d+GJ8pr9ZjLWBoGOb
         NcJ4tMhIm9h7n9TedA4TBzHWQ/Tt5o/A950RmUSYI5VAs6hlV2I/KeUYPBkTABBKTPOn
         ro8g==
X-Forwarded-Encrypted: i=1; AL+hErHFgjcXzwMh7/vIQtp72A4bzLNj1TeADrIP9VCEPDIhP4tS3tmX9MQ1l+c2Cr8pNqr1r1xUtFDHLS4/o34GwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGT2Bg1YXOWbW86KUjy9oX6Y4s0D137URyWhglTChwD/V9UYljG
	QUPHyoSHGRN8mGp9G6CHtM5aPTd4cINHNqXpIsqygpdrn2S7S+P7krnU5Wd4Bvshew==
X-Gm-Gg: AZFdTZdwkSnNnAR8kwtjucesJW/+ijK5CgRX321qZNRlVBjdFahgN5iypEd5geF+aeW
	JPoAeqoAAuNXP03Chv0D2gS3nFqX/74TxqLXesuaTYNOYhod6yBqqSNaoeC9R+I4JtFCZA/s4iu
	2YcAaSC8BZ2jdRc9wEkso7WjxHhX/LjIYndEz4dXGVGF7iSdurBjr5JwDr/m83ixca0Eu94szAj
	zGczkiPs8FGME4Ch1XfIKBpYvUtlZySiwahyOt4JRHM496wDaAY+EQUKAmzazGrdBmrNF+ymC08
	XdI2QnbuA6fmxbcZqTnlTXX90RU5xP56bS3QBeb2veUA8Zc9ijH0dEDufU9HX3EYSnKh2m29TfW
	Bdw18BW2EjgvZOqrK9XgK/LzD2m3Q30Ru6q4IfVnoNdPPy19XWEp+3wfLdyrTWWeCSmQ4JT5Qjg
	4CUj9ysKEyGHfQzLjAU20mStl1oCHo6KyZghpOqwuFvl8BSPy4E49s+8NXtQi0ERqit/ugz3xwR
	Pm2Sb1qqB6gR6cGzVIdHb6qsoYhMxVPY8iBumHU2MU2aBQkMSKKiqpjfTt0fPVUw441nxjtwUWX
	ZWCrnYBnundgC3D2RJ8tZn2APmLhPxiCAMrRfunqz1D3dFG3O7zh5MmjRqDjNroSzpnrxUcuPsL
	yUsSh6MNjBKp4TzXZuuqjfvN/qACnqv15PAZpyw83DLFKASDf+Jdtt6+0nTP6jtarzZGbFIaUM1
	OGjPXayinIA+J4R+XTjZrImQYOutbaDg4VXMvBd+jjljyfPunyPCYS0W4+Ig69ZT+gnIWPLwP7u
	BrHYaEKuB2X+vJLUyFZYML349D3e/rDFNdjIIF2uEWM5/gX2HUMWZrpdqfeXDv956fAPyafGraP
	eqr0UtFhlXDpn8rYdUIpUx+OOjuuc8HPk11lA/WXJYItaXW6rydyCb+62i2Z2g==
X-Received: by 2002:a17:907:94cf:b0:c56:c0e0:900b with SMTP id a640c23a62f3a-c59ea811600mr1211403166b.26.1798479933845;
        Mon, 28 Dec 2026 09:45:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637508sm792708266b.57.2026.12.28.09.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:45:33 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org,
	johannes@sipsolutions.net,
	chaitanya.mgit@gmail.com,
	fmaurer@disroot.org,
	baochen.qiang@oss.qualcomm.com,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 1/2] wifi: ath11k: reconnect the stations of an AP after a restart
Date: Mon, 28 Dec 2026 18:45:31 +0100
Message-ID: <20261228174531.3511461-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-1-4873737b2b2b@gmail.com>
References: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-0-4873737b2b2b@gmail.com> <20261226-b4-ath-recovery-reconnect-ap-clients-v1-1-4873737b2b2b@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Christopher Griffin wrote:
> hostapd then disassociates the station, if disassoc_low_ack is set, and
> it comes back with a new key and new numbers.

It does so on my AP too, an AX3600 (IPQ8074 hw2.0,
WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1) with ath11k from backports 7.2
on 7.3.11 and my recovery series [1]. A WPA2 station pinged the AP five
times a second while I crashed the firmware, 3 runs per build:

  without the patch: 0 of 596 pings answered after the crash in each run
  with the patch: 572 of 597, 590 of 596 and 573 of 597, with data back
  after 3.4, 1.2 and 3.4 seconds

Tested-by: Julius Bairaktaris <julius@bairaktaris.de>

[1] https://lore.kernel.org/r/20261222215457.2646267-1-julius@bairaktaris.de

Julius
