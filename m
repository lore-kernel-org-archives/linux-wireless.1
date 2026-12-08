Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752482;
	b=4UfQP1LZq/03APXTjIZ/zzyshVFyMjmQxO5Vki0qxTBPo2bSw2lE5sfxl1KghoOAl3d9
	 7Tj8obobMddmdrj1YVZlemXqfLtTVt8OsXw3TjgdR06MdmBznuJAgJoaD5CbcxBqMk7WM
	 RaEhlEut0ExwwSLSWYJvhPK5agZz/Tb/RDB55kw12BatpWaRVzLxSH5RKEx+0M+tYU98v
	 dSpOrWuk7y7ALXaUc9WqpWRsoF4r5o/vqkbflKj8SE79ouzs+WXfnT3qf9n3MIpF515N5
	 AUzqxjzK/x++/0i8qAgXJU/kjSPMarlcW0p+oO4Wzt5n2g7d8ViFG8P4pjXuY8cwVaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752482;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5cLtMVGjEkVYzvsluBPVCV9CF2LH15KKdohlT8A9Es4=;
	b=p4+fwrwxZrsXd6t7rctofbZ4vEkLqOGdce8lVA/Ux5eZXr+pDvSjJapDfOv916IKnZ9w
	 YXt48orjyBhjtohWO21R48LANwJohw6fLXE+bwwxwzW8R3rHZE7RjHt1pGEkov6tRXQ4j
	 Ns2+b8sQOSOTUYXSKh50vjNBw6hiyvAvJnMpoMC1evekLtmRWxFL9Xod6s3Vtf1Z1ORcn
	 3s7SoAiG6D9nnElcpuK6Ag/fEU9sBXoT2K73VuiOVOOr7j6p0vw0hJ4g25KtrDjv1x+nE
	 5+E+SC3FGunml8flPK/Ma1vvOfuQYYYVtAB+j7ChQt86u5B1G5ki+LsBuqmdBqyH0Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mtWKlM+q;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6434C606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 17:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6434C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mtWKlM+q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796752479;
	bh=5cLtMVGjEkVYzvsluBPVCV9CF2LH15KKdohlT8A9Es4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mtWKlM+q6y6xkXSPx8uKxGsVXUHYFvEr6cMqTTx9m7POxQOIgbjg1auLZoen49olo
	 uOTWvWw6T0E38kvJIxnTTv4kMJx/OfulSFWKL6cqcaxXDYK2aAOa/eqnjaqZyE1Nxl
	 uShzCHqFBWKpjmdwpALVgCGMB/SQBNM/yhZF0rsn3/1KLBunSTVlkB7oRq8OXUmOjj
	 FoPxeDDdnnn2QockYHpV4S05v6MuzX3eADB2E5Mb6bqjhNM3CxD+Kxac2X4GYUIpQc
	 5svsbOEjdAiYhIxlQNPrIOSgPD+dumiMmVhcg2qbASA9PpL0oBQVfDODW5QipGjpgE
	 5aq/Z4NqQ9p3w==
Received: from hermes-devbox.localdomain (unknown [100.64.1.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbeckett)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0B7E417E005A;
	Tue, 08 Dec 2026 18:54:38 +0100 (CET)
From: Bob Beckett <bob.beckett@collabora.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Bob Beckett <bob.beckett@collabora.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Po-Hao Huang <phhuang@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	matthew.leach@collabora.com,
	kernel@collabora.com,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw-next 2/3] wifi: rtw88: drop hardware-decrypted frames with an implausible CCMP PN
Date: Tue,  8 Dec 2026 17:54:14 +0000
Message-ID: <20261208175418.1256749-1-bob.beckett@collabora.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <179633181691.103641.17577380604716783416.rtw88-pn-guard-v1-2-reply@linux.dev>
References: <20261203-bob-rtw-next-pn-guard-v1-0-49f5fb2b7473@collabora.com> <20261203-bob-rtw-next-pn-guard-v1-2-49f5fb2b7473@collabora.com> <179633181691.103641.17577380604716783416.rtw88-pn-guard-v1-2-reply@linux.dev>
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

Hi Luka,

On Thu, Dec 03, 2026 at 10:03:48PM +0100, Luka Gejak wrote:
> I think this ends up tracking only the most recent client on an rtw88
> AP. When a second client gets its key, its address goes into the
> pairwise slot, so frames from the first client start skipping the
> guard even though its key is still in the CAM.
>
> There can also be two GTKs in the CAM during a rekey, and both would
> be checked against the same PN. Could we keep the guard state with
> each key?

Agreed, thanks. In v2 the guard keeps its state per key, in the CAM entry
the key occupies: seeded when the key is written and cleared with the
entry, so a key change only resets its own state. Group frames find their
key by the CCMP key ID, pairwise frames by the transmitter address.

Bob
