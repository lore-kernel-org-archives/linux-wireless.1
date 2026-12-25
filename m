Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189525;
	b=34++VqFnXOJdL0sxQsSaN1RvylrPENdFofd4sJGhNY8Ok28ilFm7cZESYbp1u6/6Ki34
	 YjqZRBLF5i6x35T2Iwmn9XE+Vy1Hv5sOk806226ok2l/wXiI2TuBQcT9EO7YtXeeWX5jY
	 UbAsEpuCFFB6yY4we3TkzaYmRF/BrbyzLPsLxoShKc+cyQAasbkCWA9zmJHvPTFGwcmNC
	 TbDhjLqXdKO2Bd2hciyQNxc3n0aD7Y0C2Xc4qNQkTujvLFhcvsGJoUrEtr6kxXDJBKSdg
	 LKAI+uFQrHcx2qvvT1VOEBzuR36qwT/HEo9DR2it2/o+fJetXefIxBev7iCNHtO5YgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cYLcv3CRLVi1Rk91tPuMr9ylDFglHW+O1qOdCoRfULQ=;
	b=jf43CnLPx2twzj/cZNculAGOWuwiMonjIbIM2wg/FiR94NE3brcBHLaWtIfO+QaZ48uj
	 /6faQRHmane7ecfM/CK6QIuo2dtBKF/WkUZEtlNWIXMJoTgmilNZ2uJW/rb/wGNMRKb2C
	 LdG8HoU9ZuzFpoiEssfGfyVFHKJe+fIEUxU/JVgcAf2EGDVUqXNgvuBVT+idnEhP/dW0K
	 6cf7HrqJLqGYVuMDJxqQArYPIPbMLZ2Qy46GGEI3EsoW+BiFZPuj1rgtihIdS9dFquZnr
	 Lcq7oooTboAm70/vDwolTV9oQRcqM3LojncYkW1J+h3RgGJeS9qG70G5re701mVzBgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asMbReT6;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C36606A320
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 09:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C36606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asMbReT6
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso2175299b3a.1
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 01:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189524; x=1798794324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cYLcv3CRLVi1Rk91tPuMr9ylDFglHW+O1qOdCoRfULQ=;
        b=asMbReT6DY76fQGiD5SPWzNyblgOCslmpnjpKlz2s+d4EGR6zfgR/owAToXfLBXG3Z
         xFiv8Zfp5+qbDTOA7Y1gWwJb25V7+IqCEg0L9ZcTl03ahTZYW19mFtMClUyU9F9ak468
         hWS9khHMNRQxYi9pDgOILMoaZ17jeh6aiNH4csr0HGjIYjRWmyuq3D9N0UN/Zf1Hw3z+
         n1O8ew4Is3h13LMXU87tFWCGwKpSjKzQt0fCWteURIz2TdzPViBuqltHcRtmUWCnqk6w
         ZLw+bzGYPO9KhCgUbTyzWhjCeivmNsOoz7ou5HVRfzm+Ev0pFRcoNGTeAupxdM8T8A0h
         yjcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189524; x=1798794324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYLcv3CRLVi1Rk91tPuMr9ylDFglHW+O1qOdCoRfULQ=;
        b=0idN+2fHfinWpJRq7mrOqhXBhJkSuJ6cEOWA1T+csuEldFAWcjxtIxwrtQMOHSsI1S
         cHwLZmcFQc8uyoKicmeqSTKGBIEsO2jRY8TGNmgt2ml6m3nvjjnrB/uWzaDT+lJsc9es
         CbT/Y8DtdV0GSM+ykNMs90BAsIhxpoCmqb+3h655NHRqXZSKzRB/YhtGXFB9+CAhw5P7
         YKtbbD5OHiLyxvB3hqThzzVPti192ZaVZjxlpLqswlxs/NnV0jjhKjv3qnikNG4LNwHh
         ggSqm0xOkfTZtayo5/++v/nRe9Q/Wf7vkfZ3X/KK5LkD41YP9msL3an2++aDPK55RF6b
         NdtA==
X-Gm-Message-State: AB4q+uEBxIBpwEmOfocTGiDlHWQymSnsBXjMI0VeP2WtRfurDjRNhBvA
	qNF4cTNhgPqY8qGwtMyzYVB0IE2/xPbPiRs9H4l67x7d0sV+diWUUtNw
X-Gm-Gg: AZFdTZcOriKx6FjXwQYkG/+Y6BHHaoaWeyFbMA3qWE02IgJD9myKTqLWlpjASg5MB9I
	OVX6GACodOtJH07b+Aln51c8rJOtMQP9QGOna2QLAbnu30XFv717/EV2oGHaKIAxplX0yFggszZ
	Nqlb4ZvR5FBvMtMPLCimfPM5YBH17wNkvita+A9EGmYOD9LKwctIXLXbB2vlJeddN+q4WLjOl3N
	N6E0v5BwrW77Nsnj0EqKMo/mvEFifvU2a77NyNBSW+bdYTq7D7jIKyDGt6PZy7UlrlFnDIt5DAf
	Dpg+T2G4JfaGJD+dlkg2ryLIHgSCqssgX9mZI2ZcyRBV0uDurnTV5eciicxYMVyh+1MVp7LCeyP
	kxSDp/fWddO0t6R5VzmINn/5zTtxRz3pi6rGYZLrgf9WYMdvDlilF7V2ppf55ep0jR9k9aztYSC
	kLuY2Ev+1/5DBIH06OVHN4CR1cs5vO2hBTYpLcjghnFvAhKw7vullQiv+X3L14t+ymBik0rmAqt
	mMVtHRjarVo+O5GI13PmXf7HNYaPCXsMIUM9nQ/ALkjz7Fb8Ny0Hg8bQ4+hsg2aBdogyJrMDcx6
	0qriCFGL5Aa2WFmpjkpHI62+km/FedN4D6TnFU44/UCXKA==
X-Received: by 2002:a05:6a00:950b:b0:8f1:470a:d46e with SMTP id d2e1a72fcca58-8f274e20d64mr6560346b3a.27.1798189524176;
        Fri, 25 Dec 2026 01:05:24 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3d8sm13978550b3a.14.2026.12.25.01.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:05:23 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] wifi: mac80211: per-link TX status_stats in debugfs
Date: Fri, 25 Dec 2026 16:05:18 +0700
Message-Id: <20261225090518.468414-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi Johannes,

net/mac80211/debugfs_sta.c has a TODO about per-link stats, and TX
status_stats in net/mac80211/status.c are currently recorded on deflink
only.

Is converting status_stats to per-link something you want, or is it
intentionally left on deflink? If wanted, I can look into threading the
TX link into the status path and testing it with mac80211_hwsim.

Thanks,
Cong
