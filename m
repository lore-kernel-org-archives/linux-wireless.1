Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594773;
	b=vFUQkqO6bqJ6g8BtXcv2H973qKE5qPSP9bz8lrfO0R9fpsbMQYhan9Wf2rGfxNWrtmtv
	 ap/IjuyHaAiQQOkFggWQarOPE+i9UcGGjHPIA1J20DSw8GVx75yTpbjMtl23yiey56Eve
	 KhI0inxCsCQ2KjOpzRDgXpw19zys5z2tUENrVg72P5V/OBpR6ILg489aPJssr5t3ca0Wj
	 LMlUTAQLOecmShjTCGrMhJoe/MFTxQhokgwz6X9yZOiGXMfzMxX1/mzlpkfOpodDQjVG1
	 La2qZqXA+s8unyA7o505rWbAC1NdIcFJCRvsOrekL7jlCt8YUq8xDi4EMR91SgaLBLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=;
	b=Ox2lMPmsYobNohmwqKJWhBwvhgHhgqK21enynC9Lo/PDvkl0riZSXxwoXPeDI+nSoDOW
	 etRayz44/vJ3dpj0cDNxIQY7rIExAFPoNaTGA0+8Heh3liRjV521j8hE2/N7CJYZ8ipsH
	 TuuF7TzIMpBDtWQ/SwMtrPFlfhbpkcFlAT0mGoQH7N+XYrw6NGB2ivtf60EWIEDkGykA3
	 Qex2+mVq4D3HM8OLigkjqLgB3PNtOzrUC7A0RSjY6z0z+O6/w/N9Ukssvk8tv1TEncKDV
	 kyyTCYBXtDqWE0VLej8rGCLUj/1xVAuXnA4dvE95xWwKL6QscdcCBo33SliEypiNUGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DNJzPFlt;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547C3606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 547C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DNJzPFlt
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55e785b41fso272855266b.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594772; x=1798199572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=;
        b=DNJzPFltt92IawH5rA5mD7Ial/rax8EeTN/FIRfVe6ArRXHnzq9ynnTvAUUq5SjOGv
         hq8NISrxD6gflZjwYJHmTMq5uAGKOu7P86uMIy/e2PcWBg6GvpVW5WDsRQ3dlHzE+Z6D
         9Y/j4uJ4AVj+vZmgRRrBGjeWMp3FXY4thr8xePJS46dvL4qafGBPr9EmGG5JTixdwa62
         /i777DsMVY2JUyMJrR8JJqcCiAJX1wtK5HxIKjJGqQhxeHqWUr/Nt6pZ3dGr46aNey+y
         Cy7+nxpEe55F8UkebV/9GzOzTHOKNai7cv8K8SDNPeuEiUDNt4d92rtJRqikFSWJ3b4x
         YQ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594772; x=1798199572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=;
        b=r5pKt9ujJruTVZD+W2QSxD1ixQ8daswTQTizwMjKtcHXOTojc5BspROlkIgN9s0ZAt
         nr3N9Hhnx4f1sO6QHKPy84Lw56x6TtNvFVlQ2pstdj2Ot/WImUWy9oHSb998YfnFYZMh
         T04hPYkIx3W7WvUpVMtBV0+o7Luhy+m2flkybivfiXk41qfgy2zgLqaRVDbL4N/vr7f7
         ZSrdCfxrTYo0rVw/ckv8ZB3Z3qDb3LWiTYy4NltITQi7Xv4aHv5BbyrjbsDa+ckAYTay
         mQAwjues0d2pGUVIWY8Z1Jxea2ZNr/hl4KwG/HKAg209agW0CZZRPO1V52N7+XeX3E4p
         zQpg==
X-Gm-Message-State: AB4q+uE8PrdtKkSd7FHCAytuljnUSxL9LpMyAu0I6ACG1GHWNd2klfh4
	zXaDJek2XABzucPQkNhGjEmRm215SdUrJLEgNQsGMGLi8Mhfn93nxhPhbUXV4hhuJw==
X-Gm-Gg: AZFdTZeAH1cvnnOU1XNWtaoux5n27otFKaMCDmj40ZskaePXsVmNGLYLXQYvKhBbZwr
	IqLNXpicdKfib6rcBA1T9WlvfmRXywopowfQbRtVk3Ei5djJZxvR0+aTjTnW4LDWv4cWovuOP6R
	lo+5dIdw88b7M1+cBY8DRJRrzzAf1fLGZNa8uNWY0VfV4KiZSKIWBiy8Qf8vVnf7nyJgIeyo9Nv
	2SeXooSMAima7zJeuMQ2babTtmL8koWWAKurW+CjhWPVK4KaOGTsmZnWu/8pqwQ8WBOst+8ljOx
	xYzuPgw+MYr0eNd1FLbuMp/LhG3h+NNN8YD/vlr+KvxYMZImF2+rEsJvjk3uzak6Gc5qns1/P4D
	JRysfNmwic0BMquy/wU0pZUNe82MVyb/St/L2zER71VHXclh8dcD1mOklDEckEBJJMNXjEX4ZKl
	iZhpGYlgxwNceoIkqh/uYeV2GOLW+SftC8Kz/SCq6xeY0CHQ3UqZGrcfEgeBlHdtwrYLSImioBI
	VxzNjw7Ams8mPz9n8+7l1tkLt87gT7c7V9SAERdUhSgKBsvPIU8KCE6DJy4IF6NmgL+16v1KVVk
	8cPvXTBDEAMrzYiw1eVmstLQRLWBzggw3H8LjfFTdndsYo3Rtu5xfPY743Nd7I/eR4MONfBEyCZ
	NFbR5cLo1LI26ms0WY4kgCTsk9kLywrHMZfIOvaGTsN/swagjN1gKTHtdtjLrsQ5GVB8EHmjfDP
	ExCaPsNW1yNFwCLZh/LHMyOENAxQr7mHKP93N4IW4wGrhNb+TnRrezyPWV1GAVJeMVcR7CEFYoC
	mFrWzEAOPegpn07Hcd0+Ve13FQ+t+bt5oSl5f4O215v1qdnqB7QFJabUzoskSMIs9KllohqunQK
	5c3Uih4ZSTQZIq/jSFwdetlaJ13Xp3AEl4w=
X-Received: by 2002:a17:907:3d12:b0:c55:53cc:a873 with SMTP id a640c23a62f3a-c56a37606cdmr406727266b.38.1797594771586;
        Fri, 18 Dec 2026 03:52:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:51 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 0/8] wifi: ath11k, ath12k: TX completion and peer lifetime fixes
Date: Fri, 18 Dec 2026 12:52:43 +0100
Message-ID: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

TX completion and peer lifetime fixes for ath11k, and the ath12k
siblings of two of them, found by an LLM review (Claude) of the code.
The ath11k ones were first part of the RX fixes series [1] and are sent
apart because of its size.

1/8: the MAC id of a TX completion indexes ab->pdevs[] without a bound
check; the radio is taken from the frame instead. 2/8 and 7/8: an entry
on a TX completion ring that neither the TQM nor the firmware released
is taken for the completion of the frame its cookie names. 3/8 and
8/8: the TX buffer of an HTT completion with an unknown status is
leaked. These act on values the hardware or firmware supplies; no
released firmware is known to deliver them.

4/8: the RX and TX completion paths can still use a station mac80211
frees right after the driver's NONE to NOTEXIST transition. 5/8: a
station whose vdev start fails keeps its data path state. 6/8: a peer
unmap event for a peer the host has not deleted frees the peer while
it is still in use.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de

Julius Bairaktaris (8):
  wifi: ath11k: take the radio of a TX completion from the frame
  wifi: ath11k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath11k: free the TX buffer of an unknown HTT completion status
  wifi: ath11k: wait for the data path before a station is freed
  wifi: ath11k: clean up the data path of a station whose vdev start
    fails
  wifi: ath11k: keep a peer the host has not deleted on a peer unmap
  wifi: ath12k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath12k: free the TX buffer of an unknown HTT completion status

 drivers/net/wireless/ath/ath11k/dp_tx.c       | 29 +++++++++++--------
 drivers/net/wireless/ath/ath11k/mac.c         | 11 ++++++-
 drivers/net/wireless/ath/ath11k/peer.c        | 10 +++++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 10 +++++++
 4 files changed, 47 insertions(+), 13 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

