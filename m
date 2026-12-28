Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451322;
	b=nMLE/Ig7/5t1+XNO7A7FclORPGjNK66pH6cMQuax65QPVrGybjvAloRJnAWczponhr7W
	 7ZwlQHWx/Ba+i3z9EvYU+2axnCBBAfc8IEjjf5v5xEoeXE2SsuUH+yvDzOeIGD6wK7YHr
	 4GMX3QwR5Bbir80wkIrI5RZvpOAb7bmI3fwfc7hLZOeg0CM7R0Mi0CTBiT+o5mlcVaQ58
	 /gzBpgrbXdHDv7ZmKY8kugjSGzHSF2weigBzIrF9zadzgYRt6esNcsXKVMGMkzuxI8fec
	 rFLFlP9ECdUNyE5+10gBPVs1zCp90LLXMDQiiLzw7B+XMbOqIliRiYQv8XHp7I4ev6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451322;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Car7msbylUrqxT0k/cZeeF5H/IBHxVUJupaJ26wqZxQ=;
	b=mn6Gx4WbH0OmprqnsA5qBmKk3Rbxgar8VU9mkg4PwkriqQ62cbLqQIRLcqsg74pm4p7h
	 RA6Z1VQVIKqFXtKj/ankL0nt+5rM3jKyZM2YSucIH+P1dtvKXlcC3zcHlAlASb1wGxSvW
	 BRWqvhrzuUyjqwRpQuvfXrCCA4P2DSsjTqK8khylUGuPCemvhSE+zk8Vl4AhIDj3DfxEz
	 vNhWtDml+dGW7BBgTDiJ9EVH5KRwp65q7dF29NQoX5kiU5zZDWBdRJ6vVl5JkkZM8n4Pb
	 TheNGd+tuttiFYlXuZzeBCs/jxAOAfbfdmKcnvIRcmTMPzw0h7h8+QsDUb0ha3gSzUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Kb9NUoGN;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AF4606A684
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 09:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13AF4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Kb9NUoGN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798451317; bh=Car7msbylUrqxT0k/cZeeF5H/IBHxVUJupaJ26wqZxQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kb9NUoGNph3Y5laDEnNh4bh4dykn73sVTkDbC0r5pCUPp4J/9D8uKsytiolTO8CSS
	 ClgkdLXsEEI/QOeTvjc7XCX2OlEbbSmrGwex7qbtR4bgdPLgogchniy8PXSPgrMKtU
	 aVTNpUqKnmm+c1Id7gvIh6PJW8CmMl5oHwHbfaz8=
Received: from martis ([110.178.11.233])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id C10AFA89; Mon, 28 Dec 2026 17:48:16 +0800
X-QQ-mid: xmsmtpt1798451296tdo2y9m3h
Message-ID: <tencent_A83C26CA9F962D77694D7C5332CA22BBC706@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznPRtMeCK0Jf5KmGa4NBWCu3ZEhqzEgyOE6arGkLZpwh2jlSlxOj
	 u1w+nsErHZrnSqgIUT97Qe2wI+UHotBorufr2BEn7dDz6IGGPYUDuIiSKNneBHne6je9PRPHLgS2
	 5lrCwpHyv6b3GhllOtvmkE/astqtLBGJ7cExq4wpL5OzBMwJcbDxjBl4TNsa3QHjbnsyJkHHCjKf
	 p9CxBJB6YwocmKV1DGvQXq0Pel1IK53/RHlwg84tFjKopjavzINaZs+qheteqhf3/9/41nxrCess
	 wn7fLkprhsuS/jl+0zpzf+HcscVTHimFR9i2GabUFxg5pt0LKY2jA8LHF3jIixLcpGNDUcImpz7L
	 HBp+Lbf1iKQKnqTofY8V6ZVNITXmyJ2OoNC+F7DUrpw/K/CKLyNqPMkyu/vIc58cgl6jaqVodB3g
	 vv3mUPns2O5VaJRk5zSPFXnw4Qt34G4D6dLwcVXdZrarv4gbCKdfn4pgEWFzMqVun47eUzk4N/D5
	 QVTZBJX+nPWecwC8x2gizjsn9kYvdwCFLSV4MQiZQoMmuj6jVYsQXXvwdabKNTiIGqBTN2me9aTW
	 XbVmYHcryBMy3BK+mT8QQorBSGRRwjTktac2iKTSKPvi25L2KyS5/WwQLENKFDoOoWd3IF7D7z6t
	 e85Mc7SIw/ff8kdpxP7qw6QSK2JBC+W/2MDpqTXFHmHuNjOEtL4L6mLV1WBfqSSTwACYQs/9GkMy
	 ZYIpXwXEUWXUP60gqAvUfxWAD36uRjP3O5iKyogtVtSadv6qu+ZMOUTdrUldvryNsYvtKkA6xCWe
	 JDDq1IyPUeZv4yKHdMQnIbCU87vTq8EbuN8HpNgxoj2VypFreXLfFIcXp9q93rr0eV25XM6kpYB7
	 7Fy/R66ZxswHuzsGbW5B4A0bc8O7MhJR3hdqqM2UuR5qtbDVjCJGNdgaHM4t/XfCujI8PKX6vris
	 nbh62DEApUKsf+Vh5jGRcufjoCPq0oVdqNvtxZGndJ7Os4wpXFaFf8ynoHNiDd2km/3ZKte+CGT2
	 VHLFSx8g==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Haoxiang Lin <1328216639@qq.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw-next] wifi: rtw89: don't return an error after reporting scan completion
Date: Mon, 28 Dec 2026 04:48:09 -0500
X-OQ-MSGID: <20261228094809.151899-1-1328216639@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5e27ae584c204425ac99d22c9d9e9f6f@realtek.com>
References: <5e27ae584c204425ac99d22c9d9e9f6f@realtek.com>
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

Ping-Ke Shih <pkshih@realtek.com> wrote:
> Please use your real name. Though you use LLM to generate this patch.

OK, v2 will use my real name in From and Signed-off-by.

> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

Thanks for the review. I will carry the tag in v2.

> First line of block comment should be empty.

Will fix in v2.

> How not keeping original place?

There was no functional reason to move it, the order only affects which
message is printed first. v2 will keep rtw89_hw_scan_abort() in its
original place.

