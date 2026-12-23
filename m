Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028834;
	b=K652vvwX6+3I8VIsenj/AMg2F/FLFzuhsZjTd1e5drNuEI1OM3wAln0qxdMCqXF2VSG1
	 65p7mZwwunxey89E8swdbh/h0M9dAEbJe6qWPscTQuZWyRXH7fJ0MYMW10eLunEaTZBDQ
	 /7Hu2kTtvmIT0IyHCqU0tsGFX63I2+bj0B6s5SHb9bDycqbkhJgL3dbZzRWeH2ZJ4ew85
	 pYyPU1VTsyMG1ypNiwruEbB7JM94i4qfncZTfqeh28M5shKa0eSXzrwQciO2daITFCjtP
	 YCfLKu5PbsoteFVnjCc6IFXPzSDcBdKWfm7AvxJoajf/cLGGd5WYPwhb8S2vFuLso4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
	b=qRXcwN3GFY3rtOvLsevge3ZBqldHyr41U2UHsSOzH571KO+TsxQf6i1MUe75qdeX7vGI
	 gBKK6SP9ihQ7V0P8GQgitdywxcqZlh0LElwVLAabobP+Sa9MI5IsHiwO3gMKiCEp+lhjw
	 3CaRORiXlNc3Wqz3XghGLy0NiKpizDs5bnhZqa0VG9sf3ukiKCjQgdZ+BHXiCS3+e90SR
	 AQhBVEBsFFEilv0lDRh+thc/dmIdYfQ/aH3Zj+zUukyPEbtMxbDqMpqSI96hh1TZf4f7E
	 Z0R5ehSwyiVr7wWMk7UOYa+8PB3GN9ixgHSnZKLFnENJ4Oj7Z9YYNSIxnOIrlwontvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sVZYXM3r;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA09E60A2620
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA09E60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sVZYXM3r
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c59a1620ef2so297526166b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028832; x=1798633632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=sVZYXM3rznf6QdwnrSRxCm/N9ZaX0EZtb+Ur9IoGLlYmN65CSbSBp4x/4bNke4iB6V
         omHKcM0OaZf+iGBeNFSZOLhlCwJ2lCTF49iwV8h4+lk9mCpQQagSwCeFcrxumYZClE9R
         MJLdBzqNBonaadLWsj0PD5lE09BIqAmMxy/RtDjAyjHUtjBeTduOPqCHocjxqOmB5yaA
         0fp/WnhWW39T/thS+cIb5FxGVkCkKKKt+njFI7hr4K+u7ESvFSes7NT4i1x8HQ7KN1s3
         A/yHpXYlv2KYberGttKa9PB4tbc9njrKtf89/EsmorrOvPyB3UFSmumjCeqMCACGtNLN
         qiHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028832; x=1798633632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=plsBKY27oMJ4DmBuzp3KQ8rlfgmJo68b/jNnWHm5dO78+1fIGYOqhgFJYCyKBQExUK
         cQEFzI2jjnFcv60B6vOmQmcCjTfi7nbjqvVur133fwKqZMLRh0IAV/Cwy9KQoJCni2JD
         xlDvKouiLWihpZSaF87Orpsf3xg6ncsIagFPJ5LPVbVKOu+6Jfq1EbkPls/L51915R1B
         5CiQk696kNdnMMaa8nLeviy40YC09ATbOGOL74vOiqqMLaeSCHCCP0bViJXRAas0Zf/C
         5QHmVm27MK8Cr3cnjkOS3QtLMeJDN1BIkTAlOw7LmBopYDEnGwHh00334rQto8Zkab3F
         l4xA==
X-Gm-Message-State: AB4q+uFb8ai+yRHsktvdfcsVU7p377JZjp2+iCv01iE1d89oUG0Orzjk
	sQ63fw6oCjfy8tq8GhgoTzJEd7b9USdO9HspHOs1dLXKbuJT5ollyBJLyEi4Ga6j3g==
X-Gm-Gg: AZFdTZelmIOyUF7oa83vpFrEMQTaZmXagyzHZP/MRbur8sPy3JWUXVtEjdylw4SjP+w
	PB4so0aGoyC/+EO+wBguQJtOwd3fAsMMdh9euwcm60thHeHZK3ypWBL3+i9w6ZRnpCaw/qSfjME
	IqIRt/rOQtRNqsAIt53jK/RY92op8N2rKryNMiD6LAqNP3s5ePwEaFoOFK9DfYIia3DkDa5UM5t
	oOAWZgE0LtICJoPoEU/hZlOdZdpuf4AmOCX2T+kkOfP5ksaEJOAf/zuFe5uabaqRqjBB0CchhBq
	IsDB8iXXFtH0Nj0I1HzYx2JTgWXRCKMAiwLqYoBfsQY1ymx0r74m53W5kM+FAaC43ooNXN6lnHn
	4vAV6i7HPXRPpaWgsQ7xNoaJFLKcanmMI0rVKfDLIuAiHHCCMABmcEcAyqITTRNpSKOVdptDPRG
	97OJJLsltpSPRiF0a5sgoIeYtsRNIELmSrEf2EpMn3nnWlZ8mNdPy21cqrJKyg3SoyhFZ9S+BHN
	NFO+JyEmlxap48SM5J33ydGDnsPx0ZM/PynuM6jRkm/kkngT5TwTlESvULsvQeJFTlm0tzISUru
	WIW57H6X8HPnzP1W1LaGwnGflneN2Swo0SLSgjDlndNgKfl9J2LlG8MxZAfiLkfzanLp5U/QOxC
	VAQm9GqioaBDJ+ycPMdDLnYdkAsgRPreX5BCuI4dg7hcbseNF4HDKpPFSKky3yj4w7T4u1HqL0y
	/5iwFGt0iM8CI7UbcTYttNgPjygnNTrmP6yWNqhPNlUAehFeOveFCgDlnqHf3lNUCbpu92RG3o1
	sG9qi9K19aqzFIf1qOJADPRoweuM/FabisVhgAhS1j296SvqdshQ+Ik9VGSjoBR10yVNxWvEh7m
	FgRnuSUPM57mT3JHpckEShLkSFJK7ZTAPw==
X-Received: by 2002:a17:907:3e9d:b0:c51:5f6:cf70 with SMTP id a640c23a62f3a-c59ea5d4b49mr384668466b.1.1798028832317;
        Wed, 23 Dec 2026 04:27:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:11 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 07/12] wifi: ath11k: print the sent management frames in the peer stats
Date: Wed, 23 Dec 2026 13:26:57 +0100
Message-ID: <cef102494738e0748cc8fc06f1ee72870cc7ee62.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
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

The peer_tx_mgmt_subtype list of the peer control path statistics is
filled from peer_rx_mgmt_subtype, so both lists show the received
frames. Print the counters of the sent ones there.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 1c1a98763537a..6c2e392dae66e 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4148,7 +4148,7 @@ void htt_print_peer_ctrl_path_txrx_stats_tlv(const void *tag_buf,
 	for (i = 0; i < ATH11K_STATS_MGMT_FRM_TYPE_MAX - 1; i++)
 		len += scnprintf(buf + len, buf_len - len, "%s:%u\n",
 				 mgmt_frm_type[i],
-				 htt_stat_buf->peer_rx_mgmt_subtype[i]);
+				 htt_stat_buf->peer_tx_mgmt_subtype[i]);
 
 	len += scnprintf(buf + len, buf_len - len, "peer_rx_mgmt_subtype:\n");
 	for (i = 0; i < ATH11K_STATS_MGMT_FRM_TYPE_MAX - 1; i++)
-- 
2.53.0

