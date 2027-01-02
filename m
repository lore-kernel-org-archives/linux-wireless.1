Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798917183;
	b=vSTTu/zjjDsNBFZ6JWHJRej97sx95ddOOYKiHDnO19HcWaPPNZvB7hXPNr3YZ0qP9MHv
	 USrI8eUT3krXg1w6s4Hx72xbgbaab7+ti/dq0Y/oDWKryJ2oxi91uSwX+bLOtCEN2NHYR
	 RgQbC4eeM4hV4e0dR8223IwUEMLl/2JF7FB8EMJ6j20Vlr9p4+ujIqrOFoUvPIinLUyHN
	 7TvciKNQEjrxOfnjU6FJ+JFI8L3sirqDvQRK0UPkshML+Jba3Xv0J7NQU7KXjiGy8HUPa
	 +T9nLGrZRRzrLvXRK8gXf+Ebu0zIZHjaUOhHk5BcBGsXUKrLNki/Igv/lrcT1Anjp+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798917183;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5l796Va2/eos8eGt3Anf92tSJx1MOkv7+fAPnI7eJlc=;
	b=rqOVlq8XwU30H+8LZDARo1wsuLAGWmYvaZS5qDZvwfEwCiCNSsThUMMMQQt3lkhKLFc+
	 m32nPXEApkh7kssV5gGGtoU44j8lL9kx9EfAH5KAi2c8ohJQHEiW/Tfbd8Bpz1eJeOV6k
	 mHMfzb5OKaD7H2y2fuDPhfoUDr2rxIIhuWbMdvOSsax6c6zf3K0bIi7jUYWvmQFkAPtO1
	 ny54GeYjhF5G/vgB9l4lsbaDnzNNngfv3f0MIqza2SsiczaA1f0u6p2Y4F91/mK5TOfVP
	 qF8YRA/pwGOCgT2F73Nk2kn+jblvEB2+5Fcw4oJoIYX8ezec6/Kc3Paca4RBJ0n9llg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHZn8FKW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FD8606A683;
	Sat,  2 Jan 2027 19:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHZn8FKW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798917182;
	b=FtRXt2JLTiGLIvThMawh5wzZ1XQ7I0LWsL3W85zOwJJGbA81aLLca/I1B3OYKuZ/l/nL
	 6XxRwhQ2aolJ2/fMzDDSb6c28UAzLtE0v5ZHdiA3wADjYkosf1u/SO1qTimEBjQ5v8K8J
	 sdC7+t4lpx8fB119LYyOnDizYuYcBBaP+cxu4gLnpPkd5iDSen25xH9IwMiLQl3stzD6g
	 C8zdupq43SJe4QF73uC8HATAjLfbe+Q/eSrUYyW4DYNZQ7jtJRSXuNCb2zT+algKJvbfl
	 jYETE77RwgTZ1dQgu0CI+lgnyx8BRWgFukSHXAaKI/skT/pL3O7rODj/kprfGeazoDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798917182;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5l796Va2/eos8eGt3Anf92tSJx1MOkv7+fAPnI7eJlc=;
	b=V9mPODXSIQrWr5t49Jc6wZPQ9X4qIse/ciDwchJoGmZQotIlT/hdUrEmqiP46jQbIJoB
	 b30v2rCXGKTwA1lQcTqL/F+PTW97oPcT+7qFRhWEJGwDm1cxjFq35ij8ppqxvT4MhtS8x
	 SWxHu3lqqWm6iHALUqmRKeH1lbH7GabywPyA+F3e+7ZVdWH0q/ioqzTZkixO5AzsBb+6j
	 9cidpmy4BCYS93NJCTiTEEHGj0VC60joP0XXCUSjyjvPCb2j0ySyJFwZgsmlhlQOT4yYh
	 V1MmIyw/RR/UkFaZQlmMTfI2sdpieqvD32/ylcOyNoCC3vI86H2THdLn3GsfNnsWclA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 337251F000D0;
	Sat,  2 Jan 2027 19:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798917182;
	bh=5l796Va2/eos8eGt3Anf92tSJx1MOkv7+fAPnI7eJlc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KHZn8FKW7k3Xtdw/vFO5MWHhqZ8wwlfDz6P3DP8EpZqlxfGszwGMbReGbakFiMQz5
	 lY+jCLTRKt1U8l8uBEMTxcJt0tYwYNTf4lr4S6SYhRnkTmjz692XMHjLggjWOMen6+
	 2hlQeILoS5HRmxeQs3pUK2n3XromyA+44Kh1gk8aansvd3oD7K1wou2IUQJQDqLSYP
	 I0SPkUjXeBByg1XLHDxlDFWOvW+L2UgvLYGpY8dazlZZ7l4gwcyepyu0KNYahOiE2K
	 OFkOf2hYccYlHr725TFPVHLQRqbQq+0/WSkzaFvcCoDuWUftFOzMwbJPEGd04yg/DL
	 Abf58lo3tTZBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B4E69596D8;
	Sat,  2 Jan 2027 19:13:01 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:13:01 -0500
Subject: [PATCH wireless-next 4/4] wifi: brcmfmac: Validate firmware
 lengths and offsets in msgbuf RX paths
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
Message-Id: <20270102-brcmfmac-error-paths-v1-4-6456e86017d3@gmail.com>
References: <20270102-brcmfmac-error-paths-v1-0-6456e86017d3@gmail.com>
In-Reply-To: <20270102-brcmfmac-error-paths-v1-0-6456e86017d3@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, Matt Cabrices <mattcabrices@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798917179; l=3887;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=B+3Q5J6q8tjbe9L43kxmiH3rM+JBIMJVuPcS5djG8tw=;
 b=ML+Xx/II46sV1Acs/AWLZJ5kThrIp2EL9qfVf2l/GjnqJaTSXV6mE8Z9FDS3uIQ0N54YgOX7a
 hWLDH/PR3i9Df/YSC6ltTJByvECmi7J8MT979nnZwSG5gaRGt3xC6nD
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
Reply-To: mattcabrices@gmail.com
Content-Transfer-Encoding: 7bit

From: Matt Cabrices <mattcabrices@gmail.com>

The msgbuf receive paths use lengths and offsets from the firmware
without checking them against the buffer that was received into:

- brcmf_msgbuf_process_rx_complete() and brcmf_msgbuf_process_event()
  ignore a failing skb_pull(), ignore a length larger than the buffer
  (skb_trim() does nothing then), and call eth_type_trans() on frames
  shorter than an Ethernet header.
- brcmf_msgbuf_query_dcmd() limits the copy of a response by the length
  the firmware reports, but not by the size of the buffer.

Drop frames and events with such values, and limit the copy to the size
of the buffer.

Found by code review with AI tools. Tested on a BCM4390, with the
out-of-tree support for that chip: scanning, joining a network, pings of
several sizes and downloads work as before and no packets were dropped.
The firmware did not send invalid values by itself. With invalid lengths
and offsets injected in the driver, only those frames are dropped. KUnit
tests under QEMU with KASAN report an out-of-bounds read in
brcmf_msgbuf_query_dcmd() without this change and nothing with it.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Signed-off-by: Matt Cabrices <mattcabrices@gmail.com>
---
 .../wireless/broadcom/brcm80211/brcmfmac/msgbuf.c  | 38 +++++++++++++++-------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index ff47d4827..438ba5e2c 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -518,8 +518,8 @@ static int brcmf_msgbuf_query_dcmd(struct brcmf_pub *drvr, int ifidx,
 		if (!skb)
 			return -EBADF;
 
-		memcpy(buf, skb->data, (len < msgbuf->ioctl_resp_ret_len) ?
-				       len : msgbuf->ioctl_resp_ret_len);
+		memcpy(buf, skb->data,
+		       min3(len, (uint)msgbuf->ioctl_resp_ret_len, skb->len));
 	}
 	brcmu_pkt_buf_free_skb(skb);
 
@@ -1151,11 +1151,17 @@ static void brcmf_msgbuf_process_event(struct brcmf_msgbuf *msgbuf, void *buf)
 	if (!skb)
 		return;
 
-	if (msgbuf->rx_dataoffset)
-		skb_pull(skb, msgbuf->rx_dataoffset);
+	if (msgbuf->rx_dataoffset && !skb_pull(skb, msgbuf->rx_dataoffset))
+		goto exit;
+
+	if (buflen > skb->len)
+		goto exit;
 
 	skb_trim(skb, buflen);
 
+	if (skb->len < ETH_HLEN)
+		goto exit;
+
 	ifp = brcmf_get_ifp(msgbuf->drvr, event->msg.ifidx);
 	if (!ifp || !ifp->ndev) {
 		bphy_err(drvr, "Received pkt for invalid ifidx %d\n",
@@ -1197,10 +1203,13 @@ brcmf_msgbuf_process_rx_complete(struct brcmf_msgbuf *msgbuf, void *buf)
 	if (!skb)
 		return;
 
-	if (data_offset)
-		skb_pull(skb, data_offset);
-	else if (msgbuf->rx_dataoffset)
-		skb_pull(skb, msgbuf->rx_dataoffset);
+	if (!data_offset)
+		data_offset = msgbuf->rx_dataoffset;
+	if (data_offset && !skb_pull(skb, data_offset))
+		goto invalid;
+
+	if (buflen > skb->len)
+		goto invalid;
 
 	skb_trim(skb, buflen);
 
@@ -1210,24 +1219,29 @@ brcmf_msgbuf_process_rx_complete(struct brcmf_msgbuf *msgbuf, void *buf)
 
 		if (!ifp) {
 			bphy_err(drvr, "Received unexpected monitor pkt\n");
-			brcmu_pkt_buf_free_skb(skb);
-			return;
+			goto invalid;
 		}
 
 		brcmf_netif_mon_rx(ifp, skb);
 		return;
 	}
 
+	if (skb->len < ETH_HLEN)
+		goto invalid;
+
 	ifp = brcmf_get_ifp(msgbuf->drvr, rx_complete->msg.ifidx);
 	if (!ifp || !ifp->ndev) {
 		bphy_err(drvr, "Received pkt for invalid ifidx %d\n",
 			 rx_complete->msg.ifidx);
-		brcmu_pkt_buf_free_skb(skb);
-		return;
+		goto invalid;
 	}
 
 	skb->protocol = eth_type_trans(skb, ifp->ndev);
 	brcmf_netif_rx(ifp, skb);
+	return;
+
+invalid:
+	brcmu_pkt_buf_free_skb(skb);
 }
 
 static void brcmf_msgbuf_process_gen_status(struct brcmf_msgbuf *msgbuf,

-- 
2.98.0


