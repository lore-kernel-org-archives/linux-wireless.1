Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518681;
	b=Op5ZKZw06gaOA36vPtpTnbdJKl2khxcTgQeehCV1/PeTt3hxN/t9cs2QEZo9tsWPNrqm
	 SenisDGp0Mi/JJ5OBEeYSPqqdz9oCIrXmUfvItlpE2qa1uDbKGM50QbBrsqIqn07w03wY
	 PFPKQFjvtB35WsPa49XZkG0kjL+oBVUBskLxZfiEs+4rnC8/qsQB6PH/RnzP4Ovk0AUHp
	 I7H+dG14UhrmAWX9R8MD3EiGJzXqEcuM+MCsOxkj5tiz1vorUDVKAWEJdWH5hNq3qX0uL
	 pS4t/BByrNUCbmEk39zWLryscUeQ/IHlxT5t7t3imsnWnBFvmKRuttLqnfE5KAyLHGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518681;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JRtmn2jiMyO6iZKPH/qHiZJK85xExxoO/195W/3b03g=;
	b=2r0D9ub3lLuGclRVTjCYsvSTiO9w+URqPX0EZ2UbUuMrFjhKvyOIhdOBU51Bbh1cA68X
	 jlofsvZ97okrhwB3RLUdwbph3IuHjKPcb2AaRC59jQolCyzMvC5p/P1FNaWXkQGEuMYzl
	 han++twzR0UtpIvDjxE6tobzJeYBKkLIxrdDggDmMN6Zyu8c3yxbK3Whtre0x4IZXh0Ky
	 g+3WuA8+OQiWRzrF9OHsNuB1z0QQQ6hwViZQ0d1qxtxRpXiFD7756+Cud4rBGnXE9Zz5m
	 GTvqGUad98Hbu7lfTGXrH0ti1ici7n+pjYQesD/633+a9pDqXCkLcTYS+YG+Mfj9vPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qgdBOI4J;
	arc=none smtp.remote-ip=95.215.58.167
Received: from mta1.migadu.com (out-167.mta1.migadu.com [95.215.58.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3EA606A329
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 14:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3EA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qgdBOI4J
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lwehs0N9PzVuPKLuT6IJmrNfK6QE/aLl6dcC07xe/3c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518678; v=1; x=1798123478;
 b=qgdBOI4Jq0f6KdaWGVWd/4KEli0nskDMao+kwdpSBhFWYnUuyh6lnXOTqJJ5eQ55ETV42Q2R
 rkHkibJx0jDupKtbFjzW9WW+F6CY/uRB7j9u4lCblhoqY19+4QqNbt6iWuvjbpHgY2QSR2ozEDy
 Q2LJKS4bSspmeoYie7+zwacs=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 77ac6d99e35b7ad9;
	Thu, 17 Dec 2026 14:44:38 +0000
X-Mizu-Trace-ID: 77ac6d99e35b7ad9
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Ping-Ke Shih <pkshih@realtek.com>
Subject: Re: [PATCH rtw-next v2 4/5] wifi: rtw88: 8821a: Add Wowlan stub and related settings
Date: Thu, 17 Dec 2026 15:44:35 +0100
Message-ID: <20261217144435.56521-2-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <01566e07-0658-48c2-994a-de4e181b4f86@gmail.com>
References: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com> <01566e07-0658-48c2-994a-de4e181b4f86@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hi Bitterblue,

Thanks for the new version.

On December 15, 2026 11:03:53 PM GMT+02:00, Bitterblue Smith
<rtl8821cerfe2@gmail.com> wrote:

[ ... ]

> +	.wow_fw_name = "rtw88/rtw8821a_wow_fw.bin",

I said I would send the firmware fix after the series went in.
rtw_core_init() requests the WoWLAN image on USB too, and
rtw88xxa_power_on() fails if it is missing even when the normal image is
present. That stops RTL8821AU and RTL8811AU from starting on a kernel
with power management even with WoWLAN disabled.

I'll send the fix in a reply to this email. It makes the image optional
and only advertises WoWLAN if it loads. Could you put it before patches
4 and 5?

> +	.wowlan_stub = &rtw_wowlan_stub_8821a,

As far as I can see, rtw88 only binds the USB variants of these two chips
in this tree. Patch 1 keeps the stub hidden on USB. Which PCIe patches
were in your test tree? It would help to list them in the cover letter.

Best regards,
Luka Gejak
