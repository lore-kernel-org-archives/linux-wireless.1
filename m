Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992245;
	b=G4piUa1+F1o3q/BFT9l4pIFKLv6+fj/reM/PFPsqTuejyYO6U+Yx6BlFNW4uCngqZtG1
	 pw4sFYGbdjz6fOBHpOTkvsEC6yLHQbW1itWpFnChx2eq7n/84koiXLkG5RoMcs2gZND33
	 VM0E5G2L97rwh2qCRD0INdeGbNX2wYrzzHhmCCQBLkkglzhgJZSnU3Dl5YrzJOpeeTkeO
	 3npY9ZhmPsuGMhKTmJ1lcHct1zKGyqqIt6/bOw/46IICE+SJVuujJGWujBIhkdUR602AK
	 ++fvN2NYvCFA25emUhZh/GSP0jtSn5bKJBtDOwblma16akhJMIk2PlzddwJw6+mmvMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9oq5cc525vLvQmxH7oyD8P3JFj3nJprfjUcPKwTY0cM=;
	b=ItYlJxHcCmvWyRccFkQKkHTECWNcpnkzN1yXGsxqkaDTjJ9W8rgGHb9BxYqJv002dHxQ
	 HRyN0V3e8yFgMzNLLn7nJiAwY8zicDo+QQRnth2OV1jikbYq+ztLthdTI24LHxXMJpkSG
	 PkR7fMZNanv3TV7lNMYheUR8R4cnWP1Qc2qq1GHfQA4QE2f6TPBMZ3qtpzSOB/3x4Xl9o
	 ANLrPMrlUbcaYB0ikODPB7HyTpHBFZjppYy2bNcAMR9xjJz5nItVqOdA4okzGJZWfV9rn
	 3h7md7x0Le5+hRb3catgfKAWzxH2oS+bOP3WuuaCh7Yc6BsW9s4Zz6qDjs1fEdSqrIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMVbZ1Zi;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E31606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 22:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E31606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMVbZ1Zi
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491971ac844so8547078f8f.2
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 14:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795992243; x=1796597043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oq5cc525vLvQmxH7oyD8P3JFj3nJprfjUcPKwTY0cM=;
        b=yMVbZ1ZiKtk+YWIEvXd1hCWyjMsiieTecMJ5ForC+N/sTtHvc67I2ZYadAys0rpmen
         Xbx3fUSpQMNeFeFuxg038M+ShayvgKjxB4hFr5MYH+ClCsA7IIsMhRo1jGVy0UWSCHb2
         /2x8X4fAOKcIfGayuKgjI5R9XobovLEa5Ep2EHCh5ZxHNLbIGjlMr/VAsxSQF+ffr59t
         Wa0UB9s3eVwFnWKocvKM9fgJZy2Hc7CnlczY3X8yUwczWGfNYoKxzfCHuajBriKui6Sy
         AZg8ZzBK2FsPLrf347/QCeip9nzwo+ylQKhrKtb31Td9fRPt8iL0mnrT7tV/OFnDG1g1
         Ikcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795992243; x=1796597043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9oq5cc525vLvQmxH7oyD8P3JFj3nJprfjUcPKwTY0cM=;
        b=EZsdv3UrQZyRrQz9/Y/3vCj7LQOt7mPMJ+axkAoQsezTxZjuGSZ/WsO0id2CelDjhp
         JvA8Alo13y/gmLf3JG4rmOkU6MZLrioKX1gyFiEls95fVz6og1VRonj+avajIEwIcYbV
         ahWQMjwOjWfZ47NOM4X9T+gPqm/Z4kNi6LmZBpjjufq2beJw0hpDBDf1sN2qCh1uxBGY
         7nQ2HJUTDobcQ4XOj1dHDBmtT5SWhWbSAfcJpeLiK8ltqY2xmm5qhrDx6SRoX98rY4lP
         SyhI3GAb41Zc1DPLnP+nng4W2Vb6AdtAacOAXabl85RHHcVD1iJrnClHOnjptfBXSf8P
         CzCw==
X-Forwarded-Encrypted: i=1; AL+hErESYfHFQTMyOIn7LOPWxABz41+94EhIsWyquWcwqC3R/qqTis9C4Ecv0AtSY6gpXICUyCNA6RAdxhZLdL5llA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9RIXujV0SuqFc0yXJDEuI725dhuyn/bFzx6prOAAquWgrk1lIy
	sEhRRvmfu5nv33JURpxBBibIoYLY8IsVImuKwDdATn93TlJVBJk7w2H5
X-Gm-Gg: AZFdTZfyvIC5V1Z5x7Fe7rXqpxtZLeZpbAdxdRpKPficURQfvOh/05XwhwRUK6qjofY
	jJ3qWpSK5Ep8CgYXCp1Tfewvr+KmiX6RXkmRBr5cPh5MZ7a/UXF60yhoUpkyBwbD0emz7IiXvFd
	tztKXyOdHZcHO51OfDqO9ThuWFhrX7e/9BxWjIzyZFTlm8TB3SqeltIcxAa9XtRTwEOWAf/Q47M
	9Icmr/NUGBCtqBz6k60+Vzb4e71y2rwOiZlMG0YUdJfmaXx5oyop1q+nwQdWTDLu8XXBfp+0rh2
	Q9jNeqFr4CVIkyIBBtQpB3xXmEloa1T+AVhiyS9KUXrXsQV9WvyQj7+hVqkQWQcRhKFRlGxUWA9
	eB/ssVnp+lTnxQg+Uv/+izzCr04hB4I6qTVgPzUYlajSGHNvgWfnUYAh9Wm2guZBAuGUUJ4qf1V
	Bn6W/+PbOXnmXeO4LgUoT7tFzXZ4azjj3ECOb84c/JkgGDHn1hTrlp9YqStyta3wYDSj9NG36gg
	DQrjJNjlD2RVTMqxbTTnl3CKDCLRL90AbojSXkiuaA+GRxX3wu+yziBEObv8lAlffxHsxcQ2BX3
	1wUrad+jrRxBdnTYgHtpruoiYTo6pizy9lLEIIGW4SHtVyW2PWl1+81C2K81Jw==
X-Received: by 2002:a05:6000:4027:b0:4be:385b:afde with SMTP id ffacd0b85a97d-4be385bb1c7mr20467643f8f.46.1795992243530;
        Sun, 29 Nov 2026 14:44:03 -0800 (PST)
Received: from unicorn.lan.internal ([2a0d:3341:b894:4600:8861:5ef2:57ea:3308])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm50695355f8f.45.2026.11.29.14.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:44:02 -0800 (PST)
From: Giuseppe Piscitelli <ooonea@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH ath-next v7 00/10] wifi: ath11k: airtime queue limits, airtime fairness and a driver TXQ scheduler
Date: Sun, 29 Nov 2026 23:43:52 +0100
Message-ID: <20261129224357.744467-1-ooonea@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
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

Hi Julius,

I tested an OpenWrt backport of v7, the three TX flow-control
prerequisites, and local adaptation and review fixes on four Linksys
MX5300s (IPQ8074 hw2.0 AHB, non-CT firmware
WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1). The base was OpenWrt r33416,
kernel 6.12.118 and wireless backports 6.18.55-r2. Both AHB radios on
each node exposed AQL and airtime fairness. All four restored stock
after the test.

I ran two reverse TCP streams for 25 s directly from one AP to a Linux
client on the same 5 GHz HE40 BSSID, with RSSI between -48 and -49 dBm.
ICMP sampled that hop at 5 Hz for 21 s during the load. These are p95s
of received echoes and receiver TCP goodput, one run per condition.
The candidate ran first.

With a 180 Mbit/s target
  stock       169.8 Mbit/s    598.10 ms    103/105 echoes
  candidate   180.0 Mbit/s     13.94 ms    105/105 echoes

Uncapped TCP
  stock       348.7 Mbit/s    543.85 ms    102/105 echoes
  candidate   380.7 Mbit/s    102.40 ms    105/105 echoes

The stock uncapped run started at one RX spatial stream and ended at
two, so it does not establish a throughput difference under identical
PHY conditions. The paced runs showed two RX spatial streams in both
snapshots. These results cover the combined backport, not the separate
effect of each patch.

A repeat after installing an official-ImageBuilder image with the same
driver gave 25.02 ms p95 at 180.0 Mbit/s and 61.38 ms at 307.3 Mbit/s
uncapped. Both returned 105/105 echoes. The installed firmware also
contained newer LuCI and PPP packages from the feed.

Codex helped prepare the backport and test harness.
