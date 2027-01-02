Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853147;
	b=Uchc0DF0RtEqFYNrkxgBlGoxBFAGlFfRNJioRq0Beq2S5Utp0zZx2obfRyndib8/Zw0S
	 gRYTCyZV6jQiLJbUewA9ILGoxYMOS40YUNfaLvkrLr9pS4kQf7MjuR5CRHZGuxSfLV84V
	 CgNPIwVEby2puCyMEXOKZ0Xf2Q8u0k8ba3RSK8/zWWLAAsLDR4X0LySJagbRgilohBrop
	 v3Vg8D6kjIZ/Sr+/jQ51QReylbULXR25zgyAwASB7vZM+nMVB9DYcP1LAUM7wt/2m9yoF
	 1UbH0UUMa+12boD7hWyrZBY5E8AbjhMvwkA2zh71w7y5J8TFaQkFccLBYe2Sy9/kPQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nWoAN0enPBKBdqevyF0GNkpzcQgIh4u6IyiOWPybvUE=;
	b=KeiHlLuCsLC03SIrV0FBb7r2+VsvfpWIZncEnqHkR4RfvJlSiZfq/sY/EL4Air0iqnEh
	 n/pAUJ87Ix1gpLXn6TTvrkdZUdgqVDToXE0PW4Ws2C2AJqw1KExv5LIpzTbE82VdqFOUF
	 uwP7sNn/wstp8wP4W6Gl/p7c+CB77oq23yPY1ObUqaYfj/5Hj1oL0nE0WpGapna9gi00r
	 VYbyy8mED7aPkPeImqX7k14jgX4e7byMF35pD50Tz+kFO0D2t/XARgup/48nZPY3qCmqk
	 avzF4EgMK6+9NVoA70V5Ztl3NeMZnyADJDTxhTYxCuZAZHctaeI4X2kw3kj2Z9LYQLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JEF3Tjgt;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C70606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 01:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JEF3Tjgt
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so3562094a12.1
        for <linux-wireless@vger.kernel.org>; Fri, 01 Jan 2027 17:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798853146; x=1799457946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWoAN0enPBKBdqevyF0GNkpzcQgIh4u6IyiOWPybvUE=;
        b=JEF3TjgtkMe8L6cRcRPpKBp/B8cvDhk2jobla9IrzRLs28b8EcOD6ViefxBO5CT9/O
         z3E0oEE4EFVN4GOqhOYLnuMKBeIzEMuXvn6WRBRwjpp2ia17HZ+KxTScjhn9OgqzmsEX
         IvKHRiPsJ55zpNbWqqMVcHDCX0tZZC6+EO1sDab4bSqK1shs35X4PrmC2/d9H5Nmqks/
         SmISrXUAacQnUpRlkh+3h3oX3yKLRgh/lNAqKB9s+zqS18Do0RkIAErM+DnYpGCJMSbe
         +bKZAYQsweTT5bi7YT99UvWtL9JtcuckTC0JlW/hYj3qDOmwRG9EtJsRYaAtMzTheM7w
         qkzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798853146; x=1799457946;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWoAN0enPBKBdqevyF0GNkpzcQgIh4u6IyiOWPybvUE=;
        b=ux4kDT7pN8CbuG488kEW0uAcQsW9eXX7PKkqsTRuqBVooMCJABgYSxx6at83qIN1ww
         uwVMe+UnjqsbMVAgzmwIUJ7yRdnBd3lUG+JS0tWs8HT50ZonRtcC/rIKuHB6SNTCYn2C
         rVoQzcNLo2Wp0rzn8ko2G/V0jmCKPwuVEKnTf458gI4sMv3izQeRQGUKi1xC/J4ZbudV
         MFOTZvr0ltMPa6etbj/dMRoogxtFhkCeQc+8/Y6/Ev4iD6XwXF1lWwXcz2t1FMHgSc7T
         Zfc6Nw+tWl/RZkSAwDFr6eLEXecyhF5mUf3Ao2tUp7Tj5+Obfm8sZdgfFhf0vKjEmmuT
         H83A==
X-Gm-Message-State: AB4q+uH0uvlmfqs7w3CtdVs3sKYwwUtqNT7SlybuiWKwhrxdfkDrtJQo
	ZzUQfQEsQn5QhZoimvncxTjO8pZ0fjP2pqtDlUT8RY2fjN9FVNzfRK8bQ7Ur41o5
X-Gm-Gg: AZFdTZfqqYQj9b/+f6LCBw5+jPulIQ9VHZkwxy/SEspr5DBID6QAf3ssrd0ZD3TO2cV
	IQm8IM7Br6Bhvy6UNnNP5VYHAnzBadszpYaWCdZT+ctQ3yNQXFw8EfUk5pFFTKLlXg6dsJdiMxF
	lYJ+HwHEh61UXG7iMr41Yhi8nFp4H485gyb5VcR4bGpUFGZiqcxYsdGTwXdJ9waCfe0tAd60QuC
	Pa95dpe+3LWtCot0fnfZXOr5SGL5P8WtNNEIymFRm2lGvupz/OFPEz3ridjWDXVkn/Bf9iNJFZ8
	bovJvXIc/SoMt+t0127GNxPjXUQ61AVWJ5ufexwpCugpbhj5tgDIRcb2akIme6itj2MOriKjTDb
	3MlpbhcCY0+ZQTkfQBQpPV0vQJe3MR0/B6o6zRgPkEk1baeqTD150gWuwjsjLZIK1hml6D8r98E
	VrIt9p9Y+l37RVvYS0/SIJuOhzT69DET8zbLdrszP8KSepxM/we+OBR5Jk58nc5qohIqxmNYTSP
	NeROf+1b9AInS/rDn7cCrcGgYJ91gk8Dc5ZJl1C9pBW82jEtcG/yTOn/oCZ5RwuWl2me3Lh5pN5
	IjBkO52Sp1825DYarXisV+KtOj//2choP1vMprA4KPpZaNcUuiM33R7VhTSRpYCclu0QfU7T4rZ
	8TAarTqrG
X-Received: by 2002:a17:90b:28ce:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3bbbb8d9248mr24647717a91.46.1798853146333;
        Fri, 01 Jan 2027 17:25:46 -0800 (PST)
Received: from ryzen9.. ([2409:11:4b40:1900:487c:8265:d65b:d25d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm65573678a91.5.2027.01.01.17.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:25:45 -0800 (PST)
From: Masashi Honma <masashi.honma@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	Masashi Honma <masashi.honma@gmail.com>
Subject: [PATCH] wifi: mac80211: keep mesh llid when plink open is ignored
Date: Sat,  2 Jan 2027 10:25:41 +0900
Message-ID: <20270102012541.205272-1-masashi.honma@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mesh_plink_open() only starts peering from the LISTEN and BLOCKED
states, but it assigns a new local link ID before checking the state.
When userspace requests NL80211_PLINK_ACTION_OPEN for a peer in any
other state, the request is ignored except that the local link ID of
the existing peering has been replaced.

In ESTAB state, the local link ID then no longer matches the peer link
ID stored by the peer. While peering is still in progress, the peer
ignores the Confirm and retransmitted Open frames because they carry
the new ID, and Confirm frames from the peer are ignored because they
carry the old one, so that the peering attempt fails.

IEEE Std 802.11-2024, 14.5.6 handles the ACTOPN event only in IDLE
state, and 14.5.7 to 14.5.10 require all other events to be ignored in
OPN_SNT, CNF_RCVD, OPN_RCVD and ESTAB states. The local link ID is
also part of the mesh peering instance identifier (14.4.4.1), so it
should not change during the lifetime of the instance.

Assign the new local link ID only after the state check.

The problem was found by Claude while modelling the peering state
machine in Quint 0.35.1, and the fix and this changelog were written by
Claude as well. It was reproduced with mac80211_hwsim on a UML kernel,
using the kernel MPM and "iw dev <dev> station set <peer> plink_action
open". Without this change, the local link ID changed in ESTAB and
OPN_SNT states, and a request in CNF_RCVD state made the peering attempt
fail. With it, the local link ID stays the same and the peering is
established. The existing hostap hwsim mesh tests still pass. It was not
tested on real hardware.

Fixes: c3896d2ca4dd ("mac80211: mesh peer link implementation")
Assisted-by: Claude:claude-opus-5-6 quint
Signed-off-by: Masashi Honma <masashi.honma@gmail.com>
---
 net/mac80211/mesh_plink.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/mesh_plink.c b/net/mac80211/mesh_plink.c
index 98951fbecf87..4d4919e1c39d 100644
--- a/net/mac80211/mesh_plink.c
+++ b/net/mac80211/mesh_plink.c
@@ -795,12 +795,12 @@ u64 mesh_plink_open(struct sta_info *sta)
 		return 0;
 
 	spin_lock_bh(&sta->mesh->plink_lock);
-	sta->mesh->llid = mesh_get_new_llid(sdata);
 	if (sta->mesh->plink_state != NL80211_PLINK_LISTEN &&
 	    sta->mesh->plink_state != NL80211_PLINK_BLOCKED) {
 		spin_unlock_bh(&sta->mesh->plink_lock);
 		return 0;
 	}
+	sta->mesh->llid = mesh_get_new_llid(sdata);
 	sta->mesh->plink_state = NL80211_PLINK_OPN_SNT;
 	mesh_plink_timer_set(sta, sdata->u.mesh.mshcfg.dot11MeshRetryTimeout);
 	spin_unlock_bh(&sta->mesh->plink_lock);
-- 
2.43.0

