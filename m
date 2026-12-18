Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594780;
	b=uBGvW54O9pYlv9/YP8CL1r/K1/yH0OHXd36QObz45JDbif5rmChYc9u6gYbAFMf2q4+g
	 v4oDORVn7JdOlxmp7pR7CR5luV5Fb72S+uBIRVapEcfPpPfobiN8gIOTY0O/o2BkwK+/w
	 Qok73QDOjgsdi1/3qrpmovHx9adMnIBjdJCZBJumV7mume7siQwn9vaTxc40R7Dditm/l
	 99xFIB7+HQQQxcdNYKKvLczdT4BwKCLgM9tKGLvCEk4dN4uJxvr5/gDHELor2qhMHxlem
	 a7TvHum/EeNk4rAMCN+sIx3vhGApceF3ynPR6tWeM6LE5eECmuIgRHicL4mhSbVhIyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=;
	b=iXfaYRQiob2YY8Mb4eK+6Mc9PjKoKy8ovcZNVUTXn1xeJuPptLlJYDRAGgS5xE5EPZnx
	 dwEKHS6kFff9kaGpWDZqRddMmvo1X47bCqlWGbvSqwJC6yS2AcU26m/PfJmHOfwtqfq4c
	 LROSN8SIT4SJhMpnpqJre7anT6W8mGq6+Dn1kgxIb628Hkf8jnzDGIN9NUFCVI0XYUsfC
	 yfos/W/89nAZLbulBdF1Xtw0lKek1XF/6+TkOiSGKWzMubMzU3RHC8sClm49zqqhXg1Hp
	 cxGtr4XbxoJVgzSAa/7UwxyIf4vtHNOuL1q9y+NHRybBKAXesL4tyPacYPkbypMSRNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kcu42siz;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F019606A69C
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F019606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kcu42siz
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c567aacc198so314324666b.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594778; x=1798199578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=;
        b=kcu42siz4pY6XGvc6v6jjSGCVoExqtPnah70YpK2GxlUwY2BGEF6h66OpY76vfKLwh
         Iwv+WpNel0b3XG/HKVVc4mpZccMFM5193ND/VdDk8LiBNjJqHVuE6Vb9sShOBxqRFHnl
         Bf748S3WjAh0+7uatkET9gesuSwhLYwOhEE8UMx4hzV7+wgfMpLEKhTgUyaxUrGbj2bJ
         xhVg0AiDfnLSsNSqPbVsODUmnCgXx837ls1IYtO+9LHjGFnmOzFVGnoFhSQyxUKWNTmr
         eN9sXkJv/MsTbtGgXb4Eui6MePrMDQC1o2IIpu5irdIhpHivJHmZJLeuri36htvyl75W
         u2CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594778; x=1798199578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=;
        b=KCyrKYYLKHBVYq3/pTRCg914IdFaop14FmeKchKsE5eOlP2zitf3rAf4amOjNTx+Ea
         JYcx0Xi6drXzfG7e0TwsTMlgrpoVovuhTmIk4xB5fLtgyzgccIDh2bjt/gic1Jd0XhCN
         q+oXUi4GoTyh//Fn7OL1bfPtvLhpvXVUesdGOYVGUJgWDRL3ZqGlPeDRs+6oTTgLcuwM
         aIJ3GanC17Az2Gpoakh+ltBxdRfSO9IfRj003qsTbuG6w1M5+qihFkxTInFtVH4qWGqg
         dVZxmMc2OvWPXWxWRC1LOq9hTqK9dgtgrD3vDTmvmXyf7Qh7bLDPedab9HIEPW/tgUOp
         SOLQ==
X-Gm-Message-State: AB4q+uFCXTJgij3ZWSQwS2Y1ZUP3zo7LbZ6HTyugln9grl4IsO/ZiSpy
	wv/eUNoitBpBtzSkxvGLxiUVbYtQvI7GoY2kGsyfuhFAvWwSdHttk9wNiftAQh8Z+Q==
X-Gm-Gg: AZFdTZeJZ8czUe+AnvAQ/Nv5TM1VpdHO+1xJIKDvJs2DJWo83mL67ydY6LRm+5x6UxE
	GcyOENV1+/a5SkYDZ9av5/dwMKapvmfXrhDhOK6I7JSphLWDpoSLj+SZfeYCSa8n/3zDDM0fIbj
	HPCo9fnUArUSe/sr+s73cpRhSeI18nyVrxct0TVcQDJ5KhR2ORxHFDvRMgFOmz8KPUWtVzuAnxK
	pN/HVYShAOwuaalJwmXmGfc5J+daKzfQXnP/Aq/M/eUV54/hIzDKcUmsyvu3AgEMjSoV3a/bCom
	LfQ268l4JPFr3tV7yHCtlwrCX633bHT7ZE+4uTEH378jW6Ivl6SYrEhU8Jqn4UsX/Z1t3C8KpDD
	vBxNS81WaTCZoSJjy0BQh9snl4M/XS+X31Tan21gPZgKCky0SEJ2pSqidXxPfTXqt/OXvf388zY
	cJHpqpVv5TLPXbq7pbHRm1VH4jqTAP4IK9tIVyXKHpWPbocsItzvwmy2FL/eT1d7NZ8pqKpF+Wj
	4sXuE3+FSuUvbx1Dmj4vNnmMCU+4dWZd0A/qWcBIBPE07xXUQpI89eSKWB+n+NeRzDfApMgPeX9
	aKiT60usv8QiekMycJzVqzgirdAGg2ZuzWHL2Tq9ANeJQFrKFcWm4+gwLL6tsrCUnxxxByslJFF
	nCaRxHT2A54LwUB55ZX4VQUIpgVgCjugolz6s6FFVXln9typqvsO/4Cn8tJWIEo6q05lGYcshv+
	q+ghB014sX7daOXuVuenLsF23DZrgAuqEYcQUAe5zpAqbjdvwaaB5etGwWHds99XA1+xj5tleRJ
	WMHw31C3P34vpN6/GeuR6IYcVyAjuOz89KeMM2GH5fOY9Uu8diHE9wxsYSBa+urV4TXNZq76hh8
	IajdW4jSM2uQZqxcjAr97sAJMRPBDshrZc8=
X-Received: by 2002:a17:907:c05:b0:c55:48e6:d65e with SMTP id a640c23a62f3a-c56a37128a6mr393992466b.34.1797594778170;
        Fri, 18 Dec 2026 03:52:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:57 -0800 (PST)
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
Subject: [PATCH ath-next 6/8] wifi: ath11k: keep a peer the host has not deleted on a peer unmap
Date: Fri, 18 Dec 2026 12:52:49 +0100
Message-ID: <20261218115251.1475297-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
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

ath11k_peer_unmap_event() frees whatever peer the firmware names in an
HTT PEER_UNMAP message. The host deletes a peer in
__ath11k_peer_delete() (or replaces it on a band change in
ath11k_peer_create()), which first takes it out of the peer id and
address hash tables and only then asks the firmware to delete it.
ath11k_peer_unmap_event() does neither: for a peer the host did not
ask to delete, the peer is freed while ath11k_peer_find_by_id() and
ath11k_peer_find_by_addr() still return it, and its RX TID queues and
fragment timers are left behind.

A peer that is still in the hash tables when its unmap arrives was not
deleted by the host. Warn and keep it; it is freed when the host
deletes it or, if the firmware no longer answers for it, when the vdev
is deleted (ath11k_peer_cleanup()).

No firmware is known to unmap a peer on its own; this keeps one that
does from leaving a freed peer in the hash tables.

Fixes: 7b0c70d92a43 ("ath11k: Add peer rhash table support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/peer.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/peer.c b/drivers/net/wireless/ath/ath11k/peer.c
index b30a90698544d..5f62695d0718b 100644
--- a/drivers/net/wireless/ath/ath11k/peer.c
+++ b/drivers/net/wireless/ath/ath11k/peer.c
@@ -109,6 +109,16 @@ void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id)
 	ath11k_dbg(ab, ATH11K_DBG_DP_HTT, "peer unmap vdev %d peer %pM id %d\n",
 		   peer->vdev_id, peer->addr, peer_id);
 
+	/* The host takes a peer out of the hash tables before it asks the
+	 * firmware to delete it. The data path still finds a peer that is
+	 * hashed, so keep it until the host deletes it.
+	 */
+	if (ath11k_peer_find_by_id(ab, peer_id) == peer) {
+		ath11k_warn(ab, "peer-unmap-event: peer %pM id %d not deleted by the host\n",
+			    peer->addr, peer_id);
+		goto exit;
+	}
+
 	list_del(&peer->list);
 	kfree(peer);
 	wake_up(&ab->peer_mapping_wq);
-- 
2.53.0

