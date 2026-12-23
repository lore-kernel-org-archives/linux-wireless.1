Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068550;
	b=oj0zN/YNm+LNA/lVN2TaJPcEFjCs8HHVOZtd78UTe3Rz4wV+C7N/OPG24+LfRBXnhDe7
	 C2vdtdM8vXbzBCAY5tXb4y9fEOcvLU3K35Kzat2e77EXZ1StFjHQf1GnB4mjSbVVdalrB
	 W+UySQ+etylo7ehASSHWiwex0f1uvQx/JG3p8OACytF0MyCRq2PJ1/F2oovRlrB9flUgu
	 netyp9qTDDo4Vv1fZjRBTjwAEmVZItpbxSNDiXMCqX46KLEmD3qb2vcdPyzAInuXgG/Bt
	 c2NzWPFTzFG5SBQpAZCSlQChi5ZW1bpfRSafJEMmRPy9++wYSeWRhtfYy4Jb+kBfuKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fBQPbBPZtyMhGDQzLAKoo9B2wB2qd7p0ziwf41zsitw=;
	b=3NeE7lrw9PcQiuqnxUE4zT5GVveb2dv5GiJqSCgjAFgXh1lyxCkQiXJkfHEftebsKIO4
	 2X+rL1NSNfRabE/H7jEm12MKfLin1brmT02GxpcRRfXn4bJWd54mQSJYwE0yGTr24/IGq
	 +aXEeS5TCKXqnS0Pg2vJWfyQ6x9agExzcn1BYKlq9lJi//mSPH3UcURbCosrR6gdKhNs8
	 qAkjSiDuGPpp5Of3p3YBbR6oSRjXQdTk1xqBw/x55xUcRW/v6SpXVE+GFhWBOd9QC1v0t
	 ItyS9A9B3S6edrGfBBlsSTBK7M9bIWUKtaBh8qH3PC8QRUYJsSIFB1QwC25CQXT8jOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4dpJCta;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10F6606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 23:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F10F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4dpJCta
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so3115237eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 15:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798068549; x=1798673349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fBQPbBPZtyMhGDQzLAKoo9B2wB2qd7p0ziwf41zsitw=;
        b=b4dpJCtagzWgF1TqACBTqDG1bH+78CAOcHLNc/19Or2iSbSfPSkj/YHbPR5fxL7sYs
         iSBkPV+MC351fE0FVwFBCJKAoUP9bhlzZtryFsJyJoNiOUuVmDqDpKnM0G6xi0BIMBcd
         P8DzO00nTCi5o/9QSLeCQT25K3chn+C5P86paF3avfX4KeGBBLhdyGxImB8+P9vhgius
         nc+trqRHHbuZjirTxJ6qbLGJ10tdlFHlcT/k4BlAbLNlag6VpitAyx3p7CYi1bX1kdXA
         5fyF4THdseP54WktxZEJgB3E9BjX7rtrDsm1NhcRYS+K+gfXlZfat8C4dUhgl7MTMy5l
         knaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068549; x=1798673349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fBQPbBPZtyMhGDQzLAKoo9B2wB2qd7p0ziwf41zsitw=;
        b=DVvRozcgaXCeXHoi+Uu3S4YVe6P5yVK+I1nbnlg5YvpjA4BZwKxK6S1n4E6phPPMaU
         Vkxq850pm4VyV6svE6YYPvzw6J2PNDcnPSyJxSZKGoLFbbOwR3v0czEmlzU43NrQPFFg
         KI5ASBq0H5IuxeqC0+ajlfXUSucf9fsh3ek1oGdsSt4WU/vStO2hf1ymVBrS3szKn0jX
         q8AysVvJR/54dZPkzOidc3rxUvRoUHEoslvLU7D7KJp2CZI3WeY/T4/863nXkQvyX0PK
         IYu7MhVpu+MPyjEK5U4JDCmu2pdU4rE5rv+bYoTLq/XueJOwrUd7CzxOBHKyH2Y4RUDx
         R5Vw==
X-Gm-Message-State: AB4q+uFJLCJDniRcSgreSJZYvyl0ON98/zWV+RPlYc/2Y3CpM+HpY5xN
	ebPEKgZM7A4+ziFBCoLA499Suafej4KCrUBnjQPvHv2D0+TavBfhZkCX9vul1g==
X-Gm-Gg: AZFdTZf8Z3o9FoS5SoSC/DSQ1niBqbZblsM/NDU+vXGygXqhvLneugiDvyvos95nyra
	TtG4GZhtZlCTmgAmzDonVSEgjgtb7FkTBfW4/47ivRo2rrTYa7CVuY97pZM/ZaYjP5uINXKkMJU
	+BUmmUq1OXMLKiaFLtsOyYwnGZYJY92NVvN5EiXAvfkYb4je0r9q0xpBI89UP8pTU72alqOppcJ
	aYpgBUx3oN3NvRxUisCjg88zBBbzLdYkUdsVBNt6ejw/TVqPpZwBZG3/T0/edXviZZDaZoPN6I2
	4E7Fgzf9n4GqAb/sHcQnysz40Sd3VJOgdfkKNRZk9WtRGUrU9P1pZPFufDnQSP91SBknkY5JJM2
	klimMHTEDPiDAmU7r6WHiaWZhsMXmz3GmzNaQB05B+/71filoVLxdx3Ekps2sMlYvOkle4utvJT
	5L3RJPQcyLHPwNxRnjAkPGDY98ewKqp0vVVO6LJYUgAex6xYinaSleBS5DMKPIdOZwAzN7RhRXF
	X0v/Vb4obcgRAoLSogvuzsnUKEeaxTkdMObOI+3NI6BEJiTyAMs2ApOHKU+DRKWoAt7G44NLZBI
	35jxwnQN7pqnpVc4RjUFEMlYVWMc0iokhaKTnNrIn6kzYWzLiGYEhsyb0dZT90Zf4ygbA/dH0AU
	9PalkScq1E6MRsY28jH8DEajdkECA9Oc9fyW7srYI/5vGmR/yY3DFiDD5YdpRkCgwEVz1
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr9597016eec.14.1798068548728;
        Wed, 23 Dec 2026 15:29:08 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:e2fd:85bc:bd1d:9937])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm48877489eec.7.2026.12.23.15.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:29:08 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Amir Mohammad Jahangirzad <a.jahangirzad@gmail.com>,
	Farid Zakaria <farid.m.zakaria@gmail.com>
Subject: [RFC PATCH wireless-next] wifi: mac80211: mesh: keep frames that could not be moved to a gate
Date: Wed, 23 Dec 2026 15:29:07 -0800
Message-ID: <20261223232907.2808990-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

When path discovery fails and a mesh gate is known,
mesh_path_send_to_gates() calls mesh_path_move_to_queue() with copy
set to false for the first active gate. The function takes every
pending frame off the failed path onto a local list, then copies the
frames one at a time to the gate's queue and frees each original.

The loop stops early if the gate's queue is full or if skb_copy()
fails. In the copy case the rest of the local list is spliced back
onto the path it came from. In the move case the function returns
instead, and the frames still on the local list are neither freed
nor queued anywhere.

Splice the remainder back in the move case too. The frames then stay
on the failed path, as they already do when no gate is active. They
are sent if a later discovery succeeds, or discarded with the usual
accounting by mesh_path_flush_pending() when the path is freed.

I could only reach this with fault injection, on mac80211_hwsim with
failslab limited to mesh_path_send_to_gates() and five frames
pending. Before this patch the WARN_ON() after skb_copy() fires and
kmemleak reports the frames. After it the WARN_ON() still fires,
kmemleak reports nothing, the five frames are still on the path, and
they are freed when the interface leaves the mesh. I could not reach
the queue-full exit without a debug patch. No kernel selftest covers
this path and this patch does not add one.

The early exits came in with commit 4bd4c2dd8e73 ("mac80211: clean up
mpath_move_to_queue()"). Before it, the move case queued the original
frames on the gate and could not stop early.

Found with borrIR (https://github.com/fzakaria/borrir). It reported
the skb_copy() in this loop, and reading the loop for that report
showed the frames left on the local list.

Fixes: 4bd4c2dd8e73 ("mac80211: clean up mpath_move_to_queue()")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
RFC because of one question: should the frames that could not be
moved stay on the path, as here, or be dropped with
mesh_path_discard_frame()? Keeping them matches the copy case and
the case with no active gate. Dropping them is what the gate's full
queue asks for. I can send either.

Tested on wireless-next 73726e7bf8e6 and on v7.4-rc4 in a KVM guest:
three mac80211_hwsim radios, with one or two active gates, a sender
whose destination is never resolved, and kmemleak.

The other early exits need a debug patch that fails the n-th copy or
fills the gate's queue first. With it, the unpatched kernel leaves 1
to 10 frames behind and the patched kernel requeues the remaining
frames. Without injection, about 17,000 moves on 4 CPUs (v7.4-rc4)
left nothing behind.

A patch from August touches the same loop and is not in
wireless-next. It frees the copy when prepare_for_gate() fails and
does not change the early exits. The two apply in either order.
https://lore.kernel.org/linux-wireless/20260822165117.34396-1-a.jahangirzad@gmail.com/

What I may have wrong:
- The lock is dropped during the walk, so frames queued meanwhile
  plus the remainder can exceed MESH_FRAME_QUEUE_LEN. The copy case
  can already do this.
- Freeing the remainder with kfree_skb() would be simpler. I did not
  do that because it skips the TX status handling.
- I have only run this on hwsim.

An AI coding assistant (Claude) helped to find the cause and to write
the patch, the tests and this message.

 net/mac80211/mesh_pathtbl.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/net/mac80211/mesh_pathtbl.c b/net/mac80211/mesh_pathtbl.c
index 3b8ce601589a..ca70d3f0cd73 100644
--- a/net/mac80211/mesh_pathtbl.c
+++ b/net/mac80211/mesh_pathtbl.c
@@ -177,7 +177,7 @@ static void prepare_for_gate(struct sk_buff *skb, char *dst_addr,
  * @gate_mpath: An active mpath the frames will be sent to (i.e. the gate)
  * @from_mpath: The failed mpath
  * @copy: When true, copy all the frames to the new mpath queue.  When false,
- * move them.
+ * move them.  Frames that could not be moved stay on @from_mpath.
  *
  * This function is used to transfer or copy frames from an unresolved mpath to
  * a gate mpath.  The function also adds the Address Extension field and
@@ -231,9 +231,6 @@ static void mesh_path_move_to_queue(struct mesh_path *gate_mpath,
 	mpath_dbg(gate_mpath->sdata, "Mpath queue for gate %pM has %d frames\n",
 		  gate_mpath->dst, skb_queue_len(&gate_mpath->frame_queue));
 
-	if (!copy)
-		return;
-
 	spin_lock_irqsave(&from_mpath->frame_queue.lock, flags);
 	skb_queue_splice(&failq, &from_mpath->frame_queue);
 	spin_unlock_irqrestore(&from_mpath->frame_queue.lock, flags);
@@ -978,12 +975,13 @@ void mesh_path_tx_pending(struct mesh_path *mpath)
 /**
  * mesh_path_send_to_gates - sends pending frames to all known mesh gates
  *
- * @mpath: mesh path whose queue will be emptied
+ * @mpath: mesh path whose pending frames are sent to the gates
  *
  * If there is only one gate, the frames are transferred from the failed mpath
  * queue to that gate's queue.  If there are more than one gates, the frames
  * are copied from each gate to the next.  After frames are copied, the
- * mpath queues are emptied onto the transmission queue.
+ * mpath queues are emptied onto the transmission queue.  Frames that could
+ * not be transferred stay on @mpath.
  *
  * Returns: 0 on success, -EHOSTUNREACH
  */
-- 
2.56.0

