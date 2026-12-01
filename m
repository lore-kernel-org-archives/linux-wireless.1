Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083797;
	b=gGRtZ+Z52UoGj/P/yHgIbr2mo/YQwUAdKNR1F0FgMENZJe8rTgBJHZPmTUEevg+q2TFv
	 A5edJfDl5CLBXdGJhLx73Sppv+9XCg0ZD2Jg8SdbGcjnNe+IePAIjNrJvkLIW65R/PWbr
	 YfFLX9U7ArISxNuh9YEKHrFjbXHR2B6FjKj4fvVUce2big9mTon3/GMFJG9AB0iRfUxZI
	 PhuQ4Hj0sKR0IjG20txrR2ClC0lymOOVgCeez4JB81dbf9DVwSSuBinYEOLWIdi+YIQmg
	 YI/wsL6+Mm601tTFKSxLrucXBCX4tLaRxV0OvUJeH+zOGVzfqx6TP6BMcyk8nERIQqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083797;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xFd0/ZhN1MAubN/E7CDUj6L11XwqgPbuqodWqI+8g4s=;
	b=jLxHNulJKIFZoGGJLmK9g6xtr0OVgfqhuGWmOLvW+iLNi5OE/J2h5C0uuf2iu7kTBZ7R
	 oCstCNxh88aiyzKyvPHFuBhcAaCmvPeEPLwx3Lo/TtePd8Vzg0pOoewlQrRa6VqSTglx7
	 TGGUHcpxPG08wWszLJydhE0Kox/YRfEgPk9ihSOF3BeGs/0M/K5xCfE4rYv+WEAYGktF7
	 93ls2SFXPeuqAMIHeDFb+DeHfyQS6SWrAlxdF2IM2hbCTgxVKLndETJezB8ucgNQ707rm
	 C8fnvVJI1AXyfpUqGWO74vl77w73CnuCc5yj99yKGXMDx4hR3xKHrk/9G2OGKp4vXBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHttKofK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15BD606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 00:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHttKofK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461001F00893;
	Tue,  1 Dec 2026 00:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796083797;
	bh=xFd0/ZhN1MAubN/E7CDUj6L11XwqgPbuqodWqI+8g4s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DHttKofKU2Nh/JiaQm+9yxqeCF8TWu8YpDtt48XAChK2bltBwYIsdS5M0+GNxIT4g
	 k+XY+Ul3QVDMKvh+GASobRLlnw7KB1LyOR74hzZGlFNZzjatRiX9XeuMUKDvYe2/ff
	 z6tygcYZQCWw3BpQINoLE1eNfOxKcTaIft34SvIB1nMXTFlijVInklJW+GwHJ2lVwd
	 jghIw0FgBItM96GrUwUR8sL4veGi9gd9/fYeCKcdDJ/adxxAo+Y7Wk1C6ShonnU9hc
	 L/aC1qJbMmQQ8mYM/hZoiJ/KEZq/wqDpk/jgSG3eFGVZ6J+jjf0KMHol5TcH/mtCt8
	 c2vp+eH7Aa/FA==
Message-ID: <8642310e-2859-43c0-8e75-5235c57af7c5@kernel.org>
Date: Mon, 30 Nov 2026 16:09:56 -0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] wifi: ath10k: fix missing unlocks of htt stats buffer
 synchronization handler
To: Morgan Wong <pbodq2@gmail.com>, ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
From: Jeff Johnson <jjohnson@kernel.org>
Content-Language: en-US
In-Reply-To: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/2026 1:03 AM, Morgan Wong wrote:
> Unbalanced unlocks or repeated locks in the normal path cause kernel
> stall in the long run.
> 
> Tested-on: Linksys WHW03 v2 with both radios,
> IPQ4019 (qca4019 hw1.0 with firmware ver 10.4-3.6-00140)
> QCA9886 (qca9888 hw2.0 with firmware ver 10.4-3.9.0.2-00157)
> on Openwrt 25.12.6 (kernel 6.18.60 with built-in mac80211 7.2RC backports)
> 
> Fixes: cec17c382140 ("ath10k: add per peer htt tx stats support for 10.4")
> Link: https://lore.kernel.org/all/1475852332-18217-2-git-send-email-akolli@qti.qualcomm.com
> Signed-off-by: Morgan Wong <pbodq2@gmail.com>
> ---
>  drivers/net/wireless/ath/ath10k/htt_rx.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c
> b/drivers/net/wireless/ath/ath10k/htt_rx.c
> index ab2d373b4750..59b575dd5776 100644
> --- a/drivers/net/wireless/ath/ath10k/htt_rx.c
> +++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
> @@ -3942,7 +3942,7 @@ static void ath10k_htt_fetch_peer_stats(struct ath10k *ar,
>   spin_lock_bh(&ar->data_lock);
>   peer = ath10k_peer_find_by_id(ar, peer_id);
>   if (!peer || !peer->sta) {
> - ath10k_warn(ar, "Invalid peer id %d peer stats buffer\n",
> + ath10k_warn(ar, "Invalid peer id %d in peer stats buffer\n",
>      peer_id);
>   goto out;
>   }
> @@ -3965,6 +3965,11 @@ static void ath10k_htt_fetch_peer_stats(struct
> ath10k *ar,
> 
>   ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
>   }
> +
> + spin_unlock_bh(&ar->data_lock);
> + rcu_read_unlock();
> +
> + return;
> 
>  out:
>   spin_unlock_bh(&ar->data_lock);
> @@ -4017,6 +4022,7 @@ static void ath10k_fetch_10_2_tx_stats(struct
> ath10k *ar, u8 *data)
> 
>   ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
>   }
> +
>   spin_unlock_bh(&ar->data_lock);
>   rcu_read_unlock();
> 
pw-bot: reject
