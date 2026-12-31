Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753631;
	b=zWeabWClSc825iMrF/Iob4NAdWpoOvh3cDUxGDnuNtCaElLw9WkyXPC9FRC7dRd9TRsm
	 iOdgtOhwaupdICtbKI5OlqOhnzZQR0CICcQumThu1hyzJDC0TLBQT18LVFtUsLOyzzHaI
	 tPx4DPXvg8QxLvAqrFcsElfuXqMRJwU64yR61x6AHleWYxBsVzy4XxfWTz97GicNIMLYl
	 jykqA4ZnhbpelrIVOj9KBNgS2puudoU1bhQE8WJ2Qfa95YW/xdjjuVo60KLpSs+/vsvZy
	 FoIGFQTPwZsRdQLT4OXX5kPzxn/MxCsI8o5/qJbhzxW1XiX/2128pa7s/hYfAv1UkTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vS09aWkGn8JnMz0oteXX4SAF5qPqHQubs6K489IY/dk=;
	b=Gc19aYPfWfz8EC/DwZYvBJg9R1AXxomKgzaatFHQuI+XRlO/EgyvAO/IZh0tgjHIAZ6Z
	 INnBlakI3wxcKIMxmTcPxnWKKj5uxGppOqtNGelDlPnCpI4Ra/Int2xZ/DYq3YlgXqFox
	 2A55XV4Xry3dEQ86vElY3ap7G0/3j3ko+nuPFPGvGIGQzUuqR2C5bIGNPsNUcedMqCaCe
	 HkSfcdmSuzORbaFXReu1uw4Rplmh6ob7orDDJbVpMI7o/t8PZASIDmjWn2yTQXo/6aJ7o
	 Gy3MhH1x0qwg3poj3oHZwB2hAw+X/YYOu95vaKkJaXsJWmYR7x+hViYVF62wuqmBoiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fup8MF/x";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3E9606A685
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 21:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3E9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fup8MF/x
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so17235665e9.1
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 13:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753629; x=1799358429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vS09aWkGn8JnMz0oteXX4SAF5qPqHQubs6K489IY/dk=;
        b=Fup8MF/xHtTChuW+IgwvB1JD4w6JZqixsEK44cieAsAyXxvd7qiZBsOm4zYdOLDB4Y
         oFv+p1SJpjOY8oeVz3dY/6LG0tXaniS0jDU5nSzDE3yha64txAH6Eg5twAEsFQFlVKbv
         DD6V6WgGS+sgM8RBty+0EOkGYvU4mo89c7RN0i3nwh5BcUI3bb+LhV5fQK83x5uc6ao0
         iX/Sp/07XIHf2VQbOeDIqUZgiEzNaWKbW20jikBDpTjHktzxzHlLUzNuRP7gT9TxN0PP
         nG0pqJJFqAd9gvHIv5ojFXgC1nUndTNoRsETw+j1zOZMV5ULO9VOV7XXgbpEYaP23UYT
         BV9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753629; x=1799358429;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vS09aWkGn8JnMz0oteXX4SAF5qPqHQubs6K489IY/dk=;
        b=0rooCPGDITnU/byN58J2iHYTUnfoiEpIZwZC6voo8euI2oSuAv7PsGtB9baaP8lZ9w
         nZgD2M7O2s1JB/+jDcwIN0cMLU3vPj7wcbYrKGFW46CSIPbhPVKJ5ZOKCvkUb2u9WJsI
         y1pLdCBDOWHShgdsrEksi9w50Oxl8pqP2IB5zXKOsBrJBHs9PTBEUnw9ZEVfwj0+QGMI
         eGoUS4TdqTg14XXNotICpYDeHPp2cS2h3zxn5TlMgKbVWelBawt+jgArcd+s09kHO29P
         EcJ76cBjEo56MSCpanaVhEM6pqGMWd0OGHq0WAkEw10EWcsex8e9ikGDk9/2hl6ZdKJN
         t1mA==
X-Gm-Message-State: AB4q+uFCQcg0ElVcXzc9g6ey1NwmQMPTeve6V7ok4C9uRzqPOWGAtPgZ
	G+6Gfc+dvYy/J6FEn8aMFOnOgtVvYQuhonlDtZB47qUPWaYEZ1Qffnti0MrhTjWh
X-Gm-Gg: AZFdTZckKOjGRfcqs3wbfYQbx7bxxjenH4auvbTtRHunidCPUaojqmLHFn72FnvLXGU
	Tsuo0mZTnzD3vH8STGZFy37QQTok65RkakIt/6eHu0+J0vKnWN2r0EeMK5wdHjSFLwa+l5ZBBhv
	qbQ/yYEvRkarFUhInJHr9aUWse8fu0n1BhO18yvu1umD4pQXSZBVOcHvjXS+6cFWBo3ECvjCBnO
	CrCEZqo5OOjrXjSYQbz7VBS2mTXtsIkGCUJStc9OknLy3C4febr3Jk4/8/bUmf0gXPEfmBclGio
	MdCc70oNe4S5Ynh/ntiljAeXubj/3sLUGm22HI5Wqc2I+4ZJleV6z07tGYi9PM5AhSIRvAUoSiB
	5bH/S7lIk6IUGwI6uB8Xu1J6RLTFklWGaa9WCFHldopQ7ngQp0gWHlo31ElqbQ7Wwo/w3QaaDUe
	x/jR50dwHd2sxO2ZzLmlkPjVCRIIxCGdNEPaq+7P1F46FrDXcne+SoYHk/GeifjpCQK9zCKkaKg
	wV//ll7DngLBl9DOvRshF6Rdg58sC/f9c5u8hTIuacjkjgDJTk7nLsbSxUELeYopN9QiXgumrHu
	3BM5GgF2OWgARtuR1gSY1TLjrfuhdKu0JUitswam6U5Q9TF7LY80k0g4K1cMCSTIn8n2OCL/r7Y
	=
X-Received: by 2002:a05:600c:1d04:b0:4bf:41d3:7491 with SMTP id 5b1f17b1804b1-4bf41d37500mr129255665e9.11.1798753629152;
        Thu, 31 Dec 2026 13:47:09 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1143784795e9.3.2026.12.31.13.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:47:08 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org
Subject: wifi: iwlwifi: mld: beacon protection report reads past the first RB with split RX
Date: Fri,  1 Jan 2027 00:47:05 +0300
Message-ID: <20261231214706.2660641-2-sariorkunemin@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231214706.2660641-1-sariorkunemin@gmail.com>
References: <20261231214706.2660641-1-sariorkunemin@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

From reading the code (no reproducer, I don't know whether the firmware
forwards such frames): with split RX buffers, iwl_mld_rx_mgmt_prot()
treats hdr[0..mpdu_len) as contiguous.

iwl_mld_rx_mpdu() checks mpdu_len against iwl_rx_packet_payload_len(),
which covers all RBs of a split packet, but hdr points into the first
RB only. iwl_mld_build_rx_skb() handles the split case with
iwl_rxb_add_frags(), but iwl_mld_rx_crypto() calls
iwl_mld_rx_mgmt_prot() with the raw hdr and mpdu_len before that. For an
unprotected beacon that fails BIP (unknown key ID, bad MIC or replay)
and is larger than what fits in the first 2K RB (about 1976 bytes):

- the MMIE key_id is read at frame + mpdu_len - icv_len (rx.c:2546-2552);
- cfg80211_rx_unprot_mlme_mgmt(..., hdr, mpdu_len) (rx.c:2573-2576)
  copies mpdu_len bytes from hdr into NL80211_CMD_UNPROT_BEACON on the
  MLME multicast group, i.e. up to a few hundred bytes after the first RB.

Split RBs are enabled by default for mld (fw.c:460, mld.c:379). The
relevant commits seem to be f2275822cb ("build fragmented SKBs for split
RX packets") together with the split/2K RB enablement.

I didn't send a patch because the fix probably needs the length of the
first RB in this path, or the report to be made from the built skb.

Assisted-by: Claude:claude-opus-5-5

Thanks,
Orkun Emin Sarı
