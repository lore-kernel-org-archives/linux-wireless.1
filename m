Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649732;
	b=Vrbce5Xzjoz6q62auXrM+7SJpPtNCbLZXqh77RXu2BuuW4jCLW7sbTHZTTD4W3m06pmh
	 2tHqpuchi5CcZ9zoR6cvpe8fua0q7+0FEwRllih4/CXPywlPFRfc9KfvaNcFzJnyBR3m3
	 6XQHVkOPSKLjf1qUeaebHT/35vM6MFAPQU2C8JDDCcSXa253gvWBRG73bmKGjHsxn0Gtz
	 CRfnGIslYdMekC8w3FWICFBoxnunFV5zF928/3ifpS8gtRglGM9j4Vt+xFLZ1Z2e/OfFQ
	 yneIHMPKn79o3Mll3lbbDI4PWdIJD/TyweqkTYL26+QOIxpTg4b4pCNNDRJNozzpyFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649732;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=aPBORta7+VkvHr19vUOpuZSxqE6vSbHV+PKXoq0WlC8=;
	b=wutyrJZ6fbaigOajcF2IYPATKCzS1LaSDuimdZoC3dSRv7EN9CnBtZkhxm0nN6GofXbB
	 ym4bXJK2qb0n7h29wCA/FT+Y6gaCPER723xkGcwF59u2SqZe3LbBN9Wy5oa2QoYDvseX4
	 mHtbYNlVaS7UT2JHFr3RFANOORqSDYoZPDsS7mA493+MTcBL3KFjEjfRmhtBaBbAIGYXZ
	 1JK5fYrh98RaHGb0JjC5NI1udSAEAbbp2J4Lw2lwgy1Ivg2/XAz/J/bK1xmNXEwDVEErJ
	 09UrReKXKM6fsBs1GqbL8V2INJZvSj1hPp42yUJ5UdSrjMP3a9+da2TF8b2VLwn5cpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=LeoyL3rm;
	arc=none smtp.remote-ip=79.135.106.27
Received: from mail-10627.protonmail.ch (mail-10627.protonmail.ch [79.135.106.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F39E606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 13:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F39E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=LeoyL3rm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796649729; x=1796908929;
	bh=aPBORta7+VkvHr19vUOpuZSxqE6vSbHV+PKXoq0WlC8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LeoyL3rmZ2EeO5bMQGDCAF6ZzRFsdGDfXmdRPbmGLtdMkAHQiQ7RY0ND27JYZYpkI
	 8f3Ql7FUyF5zLT9EvTrpI2fwcOYaeKILCMUBDJ8yo5lQknsxv/+MpVmzczx9Mo8r0r
	 TR7r7Td0F3pYKVIpnlIhUqSyYeGlT8duXlSBCd++hFrZBzYAljbHOB/85JyaQwW0kj
	 +HE/ZpMsOhGiN8fGR7mRkwlg6Q/d8kyMntToM5nQ4DBrHdDEaYX6v025sPf60UsU/+
	 3ZBQS1t3vbU7YESf0vcC4UkU5ILdUwYye822l+FTB3iJNqdIs/GmBTboXPGQDxS4ty
	 vPTDnzGb8CsYA==
Date: Mon, 07 Dec 2026 13:22:05 +0000
To: Brian Norris <briannorris@chromium.org>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Francesco Dolcini <francesco@dolcini.it>, linux-wireless@vger.kernel.org
Subject: [PATCH 1/2] wifi: mwifiex: close command queue handoff race
Message-ID: <179664972261.59020.4046663055719423259@jaeyeong.cc>
In-Reply-To: <179664971614.59020.5220160240705717905@jaeyeong.cc>
References: <179664971614.59020.5220160240705717905@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: a92b14b1e5e4f7831ee2e05543a66dae0988b182
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

mwifiex_exec_next_cmd() removes a command from cmd_pending_q before
mwifiex_dnld_cmd_to_fw() publishes it through curr_cmd.  A synchronous
waiter interrupted in this window cannot find the command in either
place, so it returns and frees data_buf.  A later firmware response then
writes through the stale pointer.

Publish curr_cmd while both command locks are still held, making the
queue-to-current transition atomic to cancellation.  Clear curr_cmd
before recycling commands rejected before or during download.

Fixes: 5e6e3a92b9a4 ("wireless: mwifiex: initial commit for Marvell mwifiex=
 driver")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 drivers/net/wireless/marvell/mwifiex/cmdevt.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/cmdevt.c b/drivers/net/wi=
reless/marvell/mwifiex/cmdevt.c
index 6e04d7da62179..25359cc334eae 100644
--- a/drivers/net/wireless/marvell/mwifiex/cmdevt.c
+++ b/drivers/net/wireless/marvell/mwifiex/cmdevt.c
@@ -179,6 +179,9 @@ static int mwifiex_dnld_cmd_to_fw(struct mwifiex_adapte=
r *adapter,
 =09=09=09    "or cmd size is 0, not sending\n");
 =09=09if (cmd_node->wait_q_enabled)
 =09=09=09adapter->cmd_wait_q.status =3D -1;
+=09=09spin_lock_bh(&adapter->mwifiex_cmd_lock);
+=09=09adapter->curr_cmd =3D NULL;
+=09=09spin_unlock_bh(&adapter->mwifiex_cmd_lock);
 =09=09mwifiex_recycle_cmd_node(adapter, cmd_node);
 =09=09return -1;
 =09}
@@ -193,6 +196,9 @@ static int mwifiex_dnld_cmd_to_fw(struct mwifiex_adapte=
r *adapter,
 =09=09mwifiex_dbg(adapter, ERROR,
 =09=09=09    "DNLD_CMD: FW in reset state, ignore cmd %#x\n",
 =09=09=09cmd_code);
+=09=09spin_lock_bh(&adapter->mwifiex_cmd_lock);
+=09=09adapter->curr_cmd =3D NULL;
+=09=09spin_unlock_bh(&adapter->mwifiex_cmd_lock);
 =09=09mwifiex_recycle_cmd_node(adapter, cmd_node);
 =09=09queue_work(adapter->workqueue, &adapter->main_work);
 =09=09return -1;
@@ -205,10 +211,6 @@ static int mwifiex_dnld_cmd_to_fw(struct mwifiex_adapt=
er *adapter,
 =09=09=09=09=09 cmd_node->priv->bss_num,
 =09=09=09=09=09 cmd_node->priv->bss_type));
=20
-=09spin_lock_bh(&adapter->mwifiex_cmd_lock);
-=09adapter->curr_cmd =3D cmd_node;
-=09spin_unlock_bh(&adapter->mwifiex_cmd_lock);
-
 =09/* Adjust skb length */
 =09if (cmd_node->cmd_skb->len > cmd_size)
 =09=09/*
@@ -256,12 +258,12 @@ static int mwifiex_dnld_cmd_to_fw(struct mwifiex_adap=
ter *adapter,
 =09=09=09adapter->cmd_sent =3D false;
 =09=09if (cmd_node->wait_q_enabled)
 =09=09=09adapter->cmd_wait_q.status =3D -1;
-=09=09mwifiex_recycle_cmd_node(adapter, adapter->curr_cmd);
-
 =09=09spin_lock_bh(&adapter->mwifiex_cmd_lock);
 =09=09adapter->curr_cmd =3D NULL;
 =09=09spin_unlock_bh(&adapter->mwifiex_cmd_lock);
=20
+=09=09mwifiex_recycle_cmd_node(adapter, cmd_node);
+
 =09=09adapter->dbg.num_cmd_host_to_card_failure++;
 =09=09return -1;
 =09}
@@ -774,6 +776,7 @@ int mwifiex_exec_next_cmd(struct mwifiex_adapter *adapt=
er)
 =09}
=20
 =09list_del(&cmd_node->list);
+=09adapter->curr_cmd =3D cmd_node;
 =09spin_unlock_bh(&adapter->cmd_pending_q_lock);
=20
 =09spin_unlock_bh(&adapter->mwifiex_cmd_lock);
--=20
2.43.0


