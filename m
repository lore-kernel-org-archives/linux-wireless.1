Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798917182;
	b=MTVTxGN58f+/DiUWJE+WrSXoWqwRqeQmJneU5X1Wt3cPRlLxHmYZmNzt/xxdEXZ14KQD
	 JFj/c5Yp+gJ42N9DTpXblqx06ac3P5OM0z4TxPTZbxN1nUiM/UjXdFVlh3ryBg4RF+e3A
	 3DLw9BcXDdTAWptecdWccjVyG6ysK7EMI94afF+xQRpgA7Kqp4p61wwrZups3Yp7XLao/
	 0mHOjZu+gzB/LRUH313js1HLiGhaYLSXYn+JBwcpWPu494eYfmRueaRUYWsN++m7Vyhl5
	 lhZLzOtQvXu+d9jlnzj/0LwYvAVvkbVsZ+bqlQdcIuM9i+LzqBQEwCY23yG+1EnMepw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798917182;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2rhVJAydny2gqvHDEsgU4ikLm6bVSD619hZ5c27Kgz0=;
	b=5FZFz5Cm5tMdaqHtrMg5ct0j9ixvW8ZAycrqr77uoVq1q3b5tJQzGMb4JNPuK/naTXbk
	 No/0ChYXPHwu1fkZIK8mIA15xvIn7i65hBM3ULJu6TkDX/rrojHIkMay9vyrKPYEp04xN
	 HPIKjuitKcaBOTNtQiVz0XmvX7yvVYDYxITni3XhiWEaCPntAU8uYYE/7ujDL5SlP/BtF
	 OPteVLUkBfYqmfdMBt3RxM53U16q0dCz6JFgz6tEccmRtMNuMsYi8EeMxwM3k+i+kNey2
	 c9lj2/bc+5NrQwiXeF0038vtxINfZXeMjS8eAGlD3l8vCPXAY8gkme01MPSNB+xh2yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0pjJFGA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94B6606A688;
	Sat,  2 Jan 2027 19:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0pjJFGA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798917181;
	b=NrkGNKGQQn0siajWYsTbVGMN/zG3daI3lIlY/6aolg3o3nonxbCSgQGoA0r0YdguRjhf
	 2+5ePR61FU0nuDcZF8wa/bfodLeBSxB/IFyD7mbEqxJUOG3f03SogyRlCABWhnGn8toBl
	 pXE+Nw42BLqAEnZLa8OlGY3sczWaia6Rzl3Nq8Ki3QveGJd+hqc6JKGE4qJaQR6z5evk/
	 qKNvub0g7THL3JLVjC4HCcVwd9UlnaV2O+XMf31rKzEGdpRIdvgYb1YU5yrCldRh0A6h1
	 PCuqMiaBZPsIWB/YSR/XaUM17ZjL1gwHzAEu4kbcYjKwyf2rvZmbR2XZEVxbIEyOH+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798917181;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2rhVJAydny2gqvHDEsgU4ikLm6bVSD619hZ5c27Kgz0=;
	b=OtQ49dJJ+iLXJQgOGJyGzG8B1LG1zcRpwmu15LqKEQVb8IlD/fUDHmmApp9hTEkIWJJW
	 yVTAWN2s46FRokZ4BK85GBtJtt8Y+z6qPOvgVeBXxF3kUjVnsoOm1ZStYVnOEo3GedL+6
	 hlQbcrMTvXgwEmq+OsNIxFFZjNVQPH/IuLQINUvOG0hkHycSKX5KI/TJN0ICh++ATPQgB
	 QQw7mCVL5n1c3vGn+nvHYv3HW70EebQbCzUf4qO4XiQmrJI2s+QvIqFqHAO+IPbdpOtCe
	 357Jh+JiiH7WT4Ds2GfRWdtZlQ9qfSwfcZ6aWFHZDHIogxaoJTEf6aNmAE6bpC6b96g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 59AC91F000D0;
	Sat,  2 Jan 2027 19:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798917181;
	bh=2rhVJAydny2gqvHDEsgU4ikLm6bVSD619hZ5c27Kgz0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W0pjJFGA0afh4R16RYsOJO3Dy6bVyLGV+CA3i0CO0LrvMa+3gI+ux/Nt+37nVfSCu
	 TQw7f1/YI2w5jHLo0GnV9njW8FTCzPS5OUiF7GEzbLmLlrvnpa4Dx8gYfs5z2do0zW
	 jfuPXuvBFqtBQtyeGzZRNy+zWI7vPHV+WL8F9sJgRLa+EI0Ao62NqqqOgpz7iBNt9r
	 f64cUOxnaOKjGzEYaliTnB+nV+dtb1dRQsjwHVnY1oF4PTkGeSZrUCwcO1Vl2t+2TR
	 q8YO6RAPBJGuXAk+Vcm9D36XX5e5jxeZ5OUNrxO53rCVSI/sAxdUZb48s6sP4t4loq
	 1U3Df512UXsqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D95B4596CA;
	Sat,  2 Jan 2027 19:13:00 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:12:58 -0500
Subject: [PATCH wireless-next 1/4] wifi: brcmfmac: Fix allmulti fallback
 when mcast_list fails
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
Message-Id: <20270102-brcmfmac-error-paths-v1-1-6456e86017d3@gmail.com>
References: <20270102-brcmfmac-error-paths-v1-0-6456e86017d3@gmail.com>
In-Reply-To: <20270102-brcmfmac-error-paths-v1-0-6456e86017d3@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, Matt Cabrices <mattcabrices@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798917179; l=1959;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=Uv+WZihNDY8KhZRPN7XvU6qcMEkGjbiQVkOpiASLM7g=;
 b=lKo87sbxArY0J3887B51+W3Xl4qSj4pJWBOtWS0dy1sSNNnvihrX3dkNSe8z+YfZRLXwLsqpV
 cgvw+Zl+vs+CcpCNWTa8MZDKr6+EKbwWk58HIOUAFTL5UcOvDj93OU4
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
Reply-To: mattcabrices@gmail.com
Content-Transfer-Encoding: 7bit

From: Matt Cabrices <mattcabrices@gmail.com>

_brcmf_set_multicast_list() turns on allmulti if the firmware rejects
the multicast list and there were addresses to set. But the loop that
copies the addresses counts cnt down to zero first, so the check after
it never sees any addresses and allmulti stays off. Multicast frames
for the rejected addresses can then be lost.

Use a separate loop counter so that cnt keeps the number of addresses.

Found by code review with AI tools. Tested on a BCM4390, with the
out-of-tree support for that chip: the firmware rejects a list of 30
addresses with BCME error -52. Before this change the driver then sets
allmulti to 0, after it to 1. With 5 addresses the list is accepted and
allmulti stays 0 in both cases.

Fixes: 5b435de0d786 ("net: wireless: add brcm80211 drivers")
Signed-off-by: Matt Cabrices <mattcabrices@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
index a3d662348..585ea85d3 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
@@ -142,7 +142,7 @@ static void _brcmf_set_multicast_list(struct work_struct *work)
 	struct brcmf_pub *drvr = ifp->drvr;
 	struct net_device *ndev;
 	struct netdev_hw_addr *ha;
-	u32 cmd_value, cnt;
+	u32 cmd_value, cnt, i;
 	__le32 cnt_le;
 	char *buf, *bufp;
 	u32 buflen;
@@ -167,12 +167,13 @@ static void _brcmf_set_multicast_list(struct work_struct *work)
 	memcpy(bufp, &cnt_le, sizeof(cnt_le));
 	bufp += sizeof(cnt_le);
 
+	i = cnt;
 	netdev_for_each_mc_addr(ha, ndev) {
-		if (!cnt)
+		if (!i)
 			break;
 		memcpy(bufp, ha->addr, ETH_ALEN);
 		bufp += ETH_ALEN;
-		cnt--;
+		i--;
 	}
 
 	err = brcmf_fil_iovar_data_set(ifp, "mcast_list", buf, buflen);

-- 
2.98.0


