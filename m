Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028520;
	b=dQIueScXH5PB4Y8/RSpRfUNdp1VV3/NMZX+n1uOmO3adg5yx5zEAx3ZhAEKNSg0Lg7q9
	 4H3Gbw/58daflLoZPAMdPJGKwU8vjV4K92gGxkEzzqWeKtL81f4AI8Koipi2pVZdmAzBo
	 M/InctqmgebdE1UeNQP+JGnYKZS3dYPxW/bXL91DyNLOxehouLVldNlXN4pkw/fsAvR0d
	 5EjnAFgMUg2XK+oTG0IZEb7m9YXAFxmKXSTznNo3n6fOlL8oXkix6oSkVWiWOhJhd3YQL
	 VPeVbrzNJFNUURrnacp83RXezK2KltlHRhA2gGmxhJejvhXWxeDaRSi5JWB505wVg/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
	b=G/Qm4b+0ZK047J1pvvJfP8GJfNc1Bt/e/RlU1kTwrZiGMEFbTt4PWna6iW6mNLpLB8Zl
	 EduIHqA4TOuuvBg0cAZfgcQulDTsosYFiHWQ5dU2hq1CoCtvKwO2qmfbcNbLELKi+YbbH
	 sRINy3aDpD+nnv3bioMrR4OMsF2rzsVTQK1pAFilV6E3Oia+CP3p51VDeYxiXFW9PJo25
	 /s9Hhttpokrc2duu3J9njoL/+zU7yiFWxe7I5uh4PZQvCZQnCDrBdD5HUl2dD6LOPYUY1
	 1i3C6JyohenxBEFkCLTwSJBy8snd2nSl0VIXwMRSoSgoq5GOQy9gmIo7q6aDNBuQ6Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XRcPuC7p;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A8B60A5BCF
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A8B60A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XRcPuC7p
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566b9e2899so292211066b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028518; x=1798633318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=XRcPuC7peDM3rhsU6hPAvYZCdVbGsOprbdmeRCn8zncv/M9q0sFwatlkxqZR8IhReN
         Yi2A6LhbiAuQDDRk5mVs2+j9mFyyOlf/mdqT7hap78Dy/hYSo9wibHuyifF6V53GXJRT
         6jQ5jr5TeMMIxpMfAAZYsaP12ZEtacKUh8GFJpathqLKWN/QASmNqUkJnVoXPSGynGqc
         o0aP9uX0atA3BZYXjjRJ2BDeGnMkGsuBe6rfo9Sn5mHTbqtNlBlQwMbG09f/sZesysvh
         36xzvvofuxhptyx9Hwxgf4RswQEaeBDZgpXhhIjxrbt0jcqKu4XOfUnXA3KK83K+MJa4
         L6ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028518; x=1798633318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=Jqrh8b8cy8wyfe/vEdqWHXCn1GyqrTTVeK9c024KjV7T6sQKDhTrxv+TwXpIPd8/xW
         8EO6hvh5svlbrsWYRnQCH+arw2QhfdONCJWhEJyJChA5HkjieGvcNPL0X5we+PXndHSe
         RHqboPzi3FvAKUrJWrOijhsn8oa29bVvGpIW/XL8hl+JcIIKEWLET+USdjXRkK9DhDpf
         wuzSl4wN4KNoBI8kxRYAKN05FAPHale84OwKpv2PfFHXTGJg5DHFIWPnUcE5nrXCvpye
         Xb1h+9aQv4WkYZa/QxiaNA4hXzLL/M+2mmWLLsS+0FLLBFzGaKlOaZiMde9BZD4XX249
         76Lw==
X-Gm-Message-State: AB4q+uG+mYCi0a8mhNQ1kqJYwtdNK7f/3rrXkm7U4t5Rx1YBtLDPRzS3
	puHCzOAllIBSq3njDJQY6FAQITRe3IcrOQbHbsJ5pobw/aeaBhHH16QVc8LEaz7/qA==
X-Gm-Gg: AZFdTZd/ZLfdV+qxvHLjCG/p3VjXcKQbjJAI1bk3Mqnx58dqGxFGjGJVoV0meKEnIu0
	6O0agkdCAjL6Hr99faeR2MA7UmsepTNk/sFLgp4EvtNk3olFCgPnt8qKkTFZGlXt3KCcS4cyk56
	PdYQ1goUbe4rMHl2O2v6kknH3CpARlmyyN5CUvnodCrT7ePGebTw8NkIa8LefSp1D3YkI7ykfJU
	XlkU2kKpynYhI/iex5wOvaGuGzxpp1oOYgW2fQY8uwwifT9RBObElx+KH+xllPzOv7NL2RUgSL6
	ppmX1ttXnNz84SDfBViBr+ostcKXSsJ3RAN/tbqQpoaL40IiCZwF69o6gX4FCuoeggiKGxzA3ij
	x4a/Sx+pPQC6hE+RU4ew1k9Gbj9MLeXQYinXv6vCqJ7meppRlVv/vqK3crKNvuihFByK/EbqnZ/
	+GqwsxG0IYNRCvwuFwmZlGE+GJwS+YTKltC76UZS+lClcYQZQgyEwRKfCQs50kpiE9sxBURRCJr
	x8lubAH+587aWggAJB8ETi56XeT67Ac5NJTvGepsvLNWVMFNRvbdo2ECIRCBKczgLIA5+AFT31z
	KlCceBYBZ3/4WC7AaV0Bp7E7AK41mVx7XUbEhD7WxT8dxtnmQWp1f8Z+BSmyWJOjUj8FAROBrvk
	Jg+RK1lihEqFIOxDAPuvi8ASneVOiK06duh09zVwfXBhjEQUo6gPcINB8esya5pDKuXiL7P7ylF
	I++pkoeFLj8dbDhedwrytKHpLuykXDRTy/hBgzgAjHIxtKjywmU7eLBfSocqaZzkIC0Prex/2kv
	47QnQwMJNsaism7Rdd2r+cTL3RI6nyND9x73CAHZubsurjeU62TbKYk0wgGJaDtsdm0CQ2XGBOT
	GWp4LPpAuOIjGXNPfBJ2BVpEKXqopfBApQ==
X-Received: by 2002:a17:907:9624:b0:c55:731f:c5ff with SMTP id a640c23a62f3a-c59ea5ff396mr371278666b.1.1798028518055;
        Wed, 23 Dec 2026 04:21:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 02/12] wifi: ath12k: count the header in the length check of the HTT stats
Date: Wed, 23 Dec 2026 13:21:42 +0100
Message-ID: <7facf4843871bc3e66a658f98b8ded8887ab55d6.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

ath12k_debugfs_htt_ext_stats_handler() compares the length of the TLVs
with the length of the whole message. The TLVs start behind the header,
so a length between the two is accepted and the parser reads up to
sizeof(struct ath12k_htt_extd_stats_msg) bytes past the end of the skb.

Fixes: ad201b35d3ec ("wifi: ath12k: Add htt_stats_dump file ops support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index f84f1828275af..727f43f7614bf 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -6145,7 +6145,7 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 	spin_unlock_bh(&ar->data_lock);
 
 	len = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_LENGTH);
-	if (len > skb->len) {
+	if (struct_size(msg, data, len) > skb->len) {
 		ath12k_warn(ab, "invalid length %d for HTT stats", len);
 		goto exit;
 	}
-- 
2.53.0

