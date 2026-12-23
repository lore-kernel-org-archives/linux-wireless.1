Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798046632;
	b=pzkseZYAUaUlyOU7NVRe4GMu8gdWraQw26bWmEM28R86EBXIHBQ5Vg5lAfRrHSazn2GV
	 LjWN4AXkRauqZSWtb1hjoRbBfIaeHykF6vgK2bFC8vp3MdhdHcyIvzTRLxxV4u31A9Vat
	 XXEXIUX7bHu7AjCIATGtDOuhAwXK9SwrrpCXyUHZvw8V1mGKjdpzGU/qNRgmygN9y2DKP
	 KugEfKurRrpTLFbe7Z91zWJoZ8Ox5yuNo7GeSDfgEFRw+MwvEvgNjz+lbLZmfFFdfNrI4
	 J8MQpwEMD7AFlNU69PR/1QTYa2VJgtdUSBd/Jn4MESK/hP+qmy2pfP2OPugHID5xOtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=;
	b=YzJx7ic9eX0x0HTT6NH/4MnosZRCZ3ECMxZ2DFGt4ScKMvvae0mFGRTmx5reHfBD0kKq
	 TKzyr/9LEq7Q4b3mrojFtyG5Y78sInhm87JiexIC6Lgtyxy1NVKWk9RnGYwoDodfS9sNF
	 ge6ZotRcQ4bugGGPfybX3kadcTF/2zWCxdW4sQqZGPYiPTwMma4rLTOzEQAKO/4Bebs9T
	 tqjhJP/yIAFtQGcYGg4RpoDbEi2m1RF4/I9De3loxlRoOYJA8X9HTJBhg3EBb/6YifqjO
	 8ANNZAXPH4t3DK19uhpCzxgBlcY6AXkoKwe8ahFGzEcxKBuKM8XR5ZU8fMTN0shz3oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzN8iODX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9E3606A334
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 17:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9E3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzN8iODX
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7dd7790ed25so1077967137.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 09:23:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798046631; cv=none;
        d=google.com; s=arc-20260327;
        b=n5yfsXyopLbGWzrSnUJ237OXQPu9HYBlRz07ayp64g/bhM8PJR5q/queuIxRXqZ+OC
         aW/Y67mzU/Meh6Jlh47PUyZ3rW30Mbw7QyvcVumCNmMq3eMPzcc0Op6WRTaRlfZ+RURS
         /R2gNISxrwAgiNXO2Uvx4laX2r8/f3VrMwmkgK+SgnzMH983ivpzR/41zxdFwvmPtUcY
         EnB92NwukSCwssXzGpiytXHvP8ROTUCve3S3gv/bieclfpznG/qZfLTolhiBN5sAghwD
         hgJ3miJEO03MtA3gKzcknoQHcjZ7ErvHhtso6v84rtwc30ztlQM3QFL61/HNiuNkQBBN
         9Wcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=;
        fh=hGhlxBGOrjMM3t+ci7xuS3Do43MkgiXJECYVW8Bb0Vw=;
        b=ijCOgT9QPPXP0lWkKLa8Z5FeoKfLlr05gEsOVlUD1m0GOFSOQjAeXGA+rK6M+Cf2V+
         +MTDv7MJv/9IlbY62A7lwPyKdPuHe1Uz3u4u2N/+70jAH0nwRdECcNSObiYtFm/DIKPD
         aERp+N7u9kyCyMy1y4H6T2V40RWUSJfxaReMDtWObLxKMs1Kk7JI2RCYl5UOUvTkEKc4
         6uV6ErQPMrcrZoZd6FGQQ8JDZX4AA9ipr+eUbiNzpnuwjFM65CnRxs9tp4aOgAEoARlY
         4GvwQiDToOpi23KyUPABR3hnN3UVZ0oyuTOBQryQ2Ghz5xGT4qwXWq4tnSqKUdSEoP+Y
         vAog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046631; x=1798651431; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=;
        b=hzN8iODX8qvTb7FJoIxUkoYtbl4huhIdOchOwnAgndYMGcc4Dm8VBKagejoD8CHcvT
         6MA7CNTDsDcMYvSvPFIDe63oV83yLOx5sRF/NNh+pmtFwYjoE9hp+C853FAPbeJj8oXL
         HYdjBcS55vvBlRvIDEn30SaJpnh6GDrkVm5yTLKTJi0ti9srLqGheE1clAmh5wlSeEHe
         V6fycHtrNIkZpRaIIY3UBgbJYHY/gDK4hASyB6p9oG+WmoygwggVz8m2HA6DDOIboFCK
         ARWtrx8Bbf+hdeXPWsdQgO7eEoaHI6dDGd0hOT2kjnAyiqo22TgDIlrU3y4LiV1ber5n
         3R0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046631; x=1798651431;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=;
        b=fPXTznKZtgknSuOUffEs+Fq4bwHhTnU9Hb/h/ZrZfHV1LwISBvNf6a4AIeCmNbyEQO
         ZhwzG9+1+zpRqomJt5dJFvUB/MKTgdrk2s8MjkgvfEKA8gvUO7vI5XURkScN4QYjWGtd
         mjXUHVfw6ElaxgTuz4kJ8U3Iw89TusRzNPvhK1JbZBIZOBMTUEriw7iAgEvC9ysZtt1u
         0cSEAYfxUVA6TStbsV2Ke4+IasLwU//UCcd7wwEnQeUn5n/r2VVsNxaNgbKpNDMEJ89K
         AGWujyDtcFP53ERu+SwOmODAZUImsN8ifpvGMuY9T6zIWdBjOMScnqkwoHDhlHKNdeC5
         bh2Q==
X-Forwarded-Encrypted: i=1; AL+hErFTWpVuT09DDBoh7LQctCtYuaiHQ4V+7/jZHaHfjzigjGFz5tMV89h4BbxYnxei9Kvsw/fpdRCEV+NDR6rJ8A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEm0BlZSG7IFl4NWjGwZdeGQHXuRuokk1s9+gy5gCwCf8ss/Xkg
	9SpN+dKcWDnIxtYmS2BXbUsJnbJPXfHJtj1uEDKaqA2ads1/VLBBiTM1Tp6dNjGdERvom0elwMd
	/fIq5CKhhytagIZ7yCOp+7It/BLB2N9H0x7G1JCo=
X-Gm-Gg: AZFdTZcJSDSHVX+hTTxR/M+FkAE2CKY/FBfZCc+JPAT4nYZOjvevZtzCFLFzsq0T0lk
	UYz8tsmzILw5w5b60tfzKaEB90w/YLN63GaOEsTz5N2WgnSs+ywuk67LVDxVpCmh5BhI1PYsbLb
	3br1t8G5Ma4O9OL8L+o+NoB9gYrsCcCv529TSIZutFuhjcOGQ0vCqmAm4bDzGp/b9hRHTEj16Ew
	mJh5/R7CX10hdB2RWmMgO1tIJoocd9ItyvhBxi+nABaJFLYERfc6dippRjBQwviGIydWryId93B
	21gRnLI1Letfw/uDuf+qsREVqpDPWUH0T6Q71/8zdm5agLsnlaTH1K2chKkWfGl6WBa1PUVtfv+
	ahIrQMVXmazAKCUcSMUDdP7Znp8QhcBAmExZUVqH0dbuBXL7x1lMhVgfe6au+pMKn4Iiocz44ja
	/YHtBEO7WJVMIT+B9M5HsTHWDBz+gwD01MBSu6tN8=
X-Received: by 2002:a05:6102:3e84:b0:7db:b79a:47db with SMTP id
 ada2fe7eead31-7ddbffe5f67mr2652899137.10.1798046631081; Wed, 23 Dec 2026
 09:23:51 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222201106.1923711-1-julius@bairaktaris.de>
In-Reply-To: <20261222201106.1923711-1-julius@bairaktaris.de>
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Wed, 23 Dec 2026 11:23:39 -0600
X-Gm-Features: Aa3M54pdSjXxbRgZgPq_f6YUvBl9QRvaalNcHAjU9S4Vsus0bvMUu6ngBU3iOaQ
Message-ID: <CAKobHXD0bAM_Wt9-YH05_P=QAzsD2KNWP9zrimkm2M7HWZ6ZLA@mail.gmail.com>
Subject: Re: [PATCH ath-next v2] wifi: ath11k: report TX retries in station statistics
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath11k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>, 
	Tamizh Raja <tamizh.raja@oss.qualcomm.com>, Nicolas Escande <nico.escande@gmail.com>, 
	John Crispin <john@phrozen.org>, Kalle Valo <kvalo@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Julius,

I tested v2 on an Arista C-360 AP: IPQ8074 (AHB) on 5 GHz and
QCN9074 (PCI) on 6 GHz, OpenWrt main with backports 7.2. One 2x2 HE
station (WCN7850) downloaded for 12 s per run, and I compared the
change in iw's "tx retries" with the pdev mpdu_requeued counter.
That driver carries other ath11k patches too, so I placed the core.h
and mac.c hunks by hand; the dp_rx.c hunk is as you posted it.

On the QCN9074 (160 MHz, about 1.3 Gbit/s) they agree in all six
runs: 22001 to 29649 retries, never more than 58 apart.

On the IPQ8074 (40 MHz) v2 counts too many under a full TCP load:

run | tx retries | mpdu_requeued
TCP, 4 streams | 3379 | 2262
TCP, 4 streams | 3353 | 2250
TCP, 1 stream | 2675 | 2080
UDP, 300 Mbit/s | 899 | 887

Five more TCP runs were 28% to 79% too high, and UDP at 100 Mbit/s
showed 197 against 184.

In the four runs of the table I also summed the TLVs. The completion
TLV's mpdu_success adds up to less than the MPDU count in the ack_ba
TLV (HTT_PPDU_STATS_ACK_BA_INFO_NUM_MPDU), and the difference is the
excess, exactly in three runs and within 10 in the first. On the
QCN9074 the two sums were equal. I don't know why the IPQ8074 firmware
reports them differently; maybe someone at Qualcomm can say.

Taking the larger of the two fixes it here:

acked = usr_stats->cmpltn_cmn.mpdu_success;
if (usr_stats->tlv_flags &
    BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_ACK_BA_STATUS))
        acked = max_t(u16, acked,
                      FIELD_GET(HTT_PPDU_STATS_ACK_BA_INFO_NUM_MPDU_M,
                                usr_stats->ack_ba.info));
if (usr_stats->cmpltn_cmn.mpdu_tried > acked)
        arsta->tx_retries += usr_stats->cmpltn_cmn.mpdu_tried -
                             acked;

With that, on the same radios (the v2 column is v2's sum for the same
traffic):

run | tx retries | mpdu_requeued | v2
IPQ8074, TCP, 4 streams | 1839 | 1839 | 2928
IPQ8074, TCP, 1 stream | 1908 | 1908 | 2504
IPQ8074, UDP, 300 Mbit/s | 972 | 972 | 992
QCN9074, TCP, 4 streams | 28598 | 28596 | 28566

(I ran it without the final "if". No PPDU had more MPDUs acked than
tried, so the "if" doesn't change these numbers.)

There were no warnings or firmware crashes in any run. With that
change folded in:

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1
Tested-on: QCN9074 hw1.0 PCI WLAN.HK.2.5.r4-00683 (AP vendor's build)

Tested-by: Christopher Griffin <christophergriffin05@gmail.com>

Jeff, please drop my patch for the same thing,
https://lore.kernel.org/r/20261101-b62-tx-retries-v1-1-c00d4e6e2739@gmail.com
I sent it without having found Julius's. It counts the transmissions
of each MSDU, so an A-MSDU counts several times: in the last QCN9074
run above it would have shown 184403 retries.

The tests and this report were done with Claude, an AI coding
assistant.

Christopher
