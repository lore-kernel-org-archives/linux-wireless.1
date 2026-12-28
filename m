Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481258;
	b=GZ6OeumptHw0MkZuN3Dkooo/+Z2C/m3ihFgxeYBJIoE5Xkw6ioW9V2KnQ9gFs9DecPWl
	 1amxxPDHU+y6jYt5PoqOaTusvSvQlIIu/+MRs4Z2i7MQXEpTXh4qd21vO3mbRekvBf48u
	 SwQZPxJ/mMnBW7KaPsfNt5O9Cwnb5ncm6GT94R7woScFjV9PYi8SYAI4C/8bca9RY/NgG
	 l5xH2VmD2YHQqREvyQ6rmHcojgyMkwsXRvdNOfB8R7U5F2n98oxorH0jw3MArGDIaH0n+
	 ktBHu1RPwNL/ZcXeDkzvNin8EI7blOg7WTvkBtrLLI7xGqjndZd0Vktz1DWoM3AaDgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D12DgUuZeNnVLrb8yVtRsJj2/hMXyI8LGBDWylrNT5I=;
	b=FqOCCto7YPFJWOYJn8OhzhTECRzCVn+Z3keBszVXXClRyalU/jrJdVVgxTzaW2Rfopkd
	 nXfDbSoH1YBT9dy3vZkrErZXLyt/jVaw/Ntlv4AsCJ6fgjNB2pWz1G5sRSwsVrWxDHMQ7
	 D8OoYw6ouem7A3SDdwQbTKN9r0T27rZi5PpNG4SSgU4LweJzFivxK1W/dZNjHGzcKDr+4
	 yHnDIdTetAXD0li40p7pzBQLNt2fGskJk+gbnV8j1S5RVvADFEd3HYj2G7WHbOn6Hdb/o
	 ddsCtEldomrSf69AyWHukhnGkJwB2YjJ7j581YqGVUD540BnalBHOXNSx34BInNl1+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDOoZsgE;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC7D606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 18:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDOoZsgE
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9765025eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 10:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798481257; x=1799086057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D12DgUuZeNnVLrb8yVtRsJj2/hMXyI8LGBDWylrNT5I=;
        b=nDOoZsgEEeWE/WO1MjrlNsp3Wv8S1I8twJNVI55tOmlsPxPhfhT4b9ilmnHu8fDSa7
         YOzUzeBCieFL72u+Mz/Pu+ZgWfjbgVAmfh2bUisx6I5F1WSuaKNaqbpS6NZvihRsmBTg
         KYUtpLZ3NtMda3w9F82LQtFvQvMoAP3l9nMOxbUhLqcG/qgS1fIqpj0cR2+1b3w2VHun
         N5qkQXOR3icEA1iGU/PC+w1XeFcsp5gNbxVGts4+GYvYYtLXf08cVySz8xmeOUPsIJFx
         /wUI/MYHbacVjtDrahNQTn0ukVZTDCrGx7bERgBQgle9P8nD2oGv8ogLWzLBLo/cAPbf
         V21A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798481257; x=1799086057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D12DgUuZeNnVLrb8yVtRsJj2/hMXyI8LGBDWylrNT5I=;
        b=g17vwHjVRwNA2Z9Js3ziKyhIOFWzw2BzjG1hQPk6e7J/MBNfJdr248Hal4/mq2WY40
         Rz7E+EjM2hKVFXdb1HypxdKLI1HZaSV3pw666jlm+JwU1VFUKiGSmdnxXnicADQDpfEr
         ckVRCCoK653OKS1sCO0FyQCcBvF4fllNYERMC73gFzLP+lZTBP6GVjDlDpsZtJgQXmrn
         ZIWUHPOlOXL3vGGuQ2pXhryFZi3aPZPP9langImGezmTGGPojONyPsAiAMExsyxCxvxM
         08d00k3xtuf0YHQVmMFdDH/Ycg8DceqMKv0HMnjNgTCq3Sk04QYDlKjdxxKqdGO/pznu
         SBSA==
X-Gm-Message-State: AB4q+uE6WBj8bRSR8Z/jpKk9+5eCcuQiGU6KMKSfGQ9tgW8BkdA/lgnD
	lP0UxFSoZDqVSyWWPyLuzxcetIV6Euc9ya0QfDhsjj3xR1hTZUJ74Lb1
X-Gm-Gg: AZFdTZfNAD5COcnzXOWOwXvehQTEOramaCHHuuLId/ehisRDhqxYQhp1kP7VC25Ni1X
	0jiwxPZJ6j55agxEUuhNq4y5fBMxQ8fBgA1HRWcuaoxtxsT7PA816UKhWT0UwtQLGXsMkqDh3D3
	P4m6zklqm3G9Sy+LGk8cJbUHrLVDc7RmWlN4vSBgCLEvdWuhOC0k1oGqam41/2jiNGpSMAC+l13
	5TsaVjEXgPmmgHQaVPLiGQ0vUZX7COYdeFjf2ENovzqWZSbgIAYxRZ0YrOJFrkjNERWuJh8vVuT
	615Ao5EY8Zfb/o948RC+owPGxDUkD+QDCk4LyzMPdRp+PKWP39AwEvF5Fy6k9pLHcbe5c4BMiuu
	ttWVQzqp8wZ841uo+ruvOfme/7Qizyy/uDOrdTS5I9gL4YLY1jM4fTfulFtuUgiABD2QBIPil+J
	/5pv+VFM6R8JhRHKTP5FCX1Z3jTZLtJx2uDe3n5IILEmZ66q/31M0NkpZLlJxx8OIp8tngKwKUB
	oJg1QbLctKCEiWFPmMoJlpMHYX6Yflj4iMh/riv9MgIRb6sIkTEB23dQK+o4ZkCnm+6caG3VNFM
	2f86T90fuLGXIPXdzgbX0+3YcbauWUo+FjHTQFgdaPojpnsn5AZIryTfqLlHBYTG0/GjwgYqWbO
	vBWd+ZM6rIAv9O5YXv8L3
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr31815475eec.7.1798481256829;
        Mon, 28 Dec 2026 10:07:36 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm33527650eec.26.2026.12.28.10.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:07:36 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: Re: [PATCH wireless] wifi: mac80211: do not complete association while interface is going down
Date: Tue, 29 Dec 2026 02:07:32 +0800
Message-ID: <20261228180732.2686634-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <4b83e88ca9951c4cebe6d022fbe8ce4973b62001.camel@sipsolutions.net>
References: <20261226002015.3608893-1-zong.carry@gmail.com> <4b83e88ca9951c4cebe6d022fbe8ce4973b62001.camel@sipsolutions.net>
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

On Mon, 2026-12-28 at 18:42 +0100, Johannes Berg wrote:
> This fix doesn't make sense to me, why doesn't the assoc-data check
> already prevent it?

Because assoc_data is still non-NULL in the window between
NETDEV_GOING_DOWN and ndo_stop().  On NETDEV_GOING_DOWN,
cfg80211_leave() -> cfg80211_mlme_down() returns early on
`if (!wdev->connected)`, so mac80211 isn't notified and only clears
ifmgd->assoc_data later in ieee80211_do_stop() -> ieee80211_mgd_stop()
under a separate wiphy_lock section.  In between, ieee80211_iface_work()
can run ieee80211_rx_mgmt_assoc_resp() with assoc_data != NULL and
complete the association, which ieee80211_mgd_stop() then doesn't tear
down.

Checking wdev_running() here was just a minimal way to close that gap,
though nothing else in mac80211 uses it.  Would you prefer clearing
pending auth_data/assoc_data during NETDEV_GOING_DOWN (so the existing
`!assoc_data` check prevents it directly), or disconnecting in
ieee80211_mgd_stop() if ifmgd->associated became true?
