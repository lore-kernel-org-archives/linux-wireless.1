Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.94
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798188355;
	b=zpw96okmo3HYHMDmd/k8U/0kodIgWpuVt5HTdb/x5WxFM+Fwfg1RloJzzI7PKeYkFtmn
	 2kssnoYqaK5Y13XPlGIzSUaLePSm6QNa21vwfwUNXrEsefr/thnSAVtgLJFvo/dgOU4tN
	 KpvdSpFBdTwM2+ZoOamILM59T0aKpVj5+FEURNG2Lu/eOYfcbp7tNrTke6uv5W135FiNo
	 i8ALmj9ZLAbPvHXZIXF8GfeleOaHCtAymhibyBqhweq7XtBn7Ci+YKFO0skFN0noLRn6F
	 ooJZToVmnhfwy0AJd/gFI2rR+u+7n+JOwwKzqAQvnivGcIgzI7OLT+OgeKR8FV7XqvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188355;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Feedback-ID:X-Zoho-CM-AccountID:
	 X-ZohoMailClient;
	bh=/3SXd/dnjDik4/Ui6lvLzG7vEYT8hAG5oHEB7b12wLo=;
	b=sSUTYGhwLKl2sp4xp8bnJtpUlztGPGHsn4r2BgvnYBb1LpfTnVuHDb3UYOKzaXFb6UkG
	 ayGJTieBRxz6da5zzPmbx1QOGJlrtX4qXfz639FsEBJFn7/OPuixITG0NsV6xpOmeerLw
	 3WZXUBtCeSV2dPTqrUMruA+UMD4gHtCXoVE0lOlOht8/Bzf8XThc0EuW6Q7c3f8p3OLLm
	 /dTHIKeRFvRKjGhV4lEyGR8wvW3qmswfzQv6QSXzirxv0jXhkIytowqBzXxqGIXsBTDwX
	 6VgHcVUhXvKy8rrt5gk5wl0ErOttSCtogCCmDFOokWcCGp4AJ+LTz+VCbErFiSv6cjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=I+7N60Ae;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.94
Received: from sender5-pp-o94.zoho.com (sender5-pp-o94.zoho.com [165.173.182.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82469606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 08:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82469606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=I+7N60Ae
ARC-Seal: i=1; a=rsa-sha256; t=1798188352; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GCldQhmQ2STwI3FHQp1J0sJkX/1vn8wk6VRZMUFRZC1yaZx2ctGU9iud40DmsIYSivJvbu0ERveeSVI++KLH3NBS+Ud/vhL72pUpzY0M0hWP0jDtAI8RvJVmmy1M9apLaJRKYO3+800F7kHekw/AlbVExjEULb675gugIuZ8Ftg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798188352; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/3SXd/dnjDik4/Ui6lvLzG7vEYT8hAG5oHEB7b12wLo=; 
	b=ahGDPkQ2147oSct4a0eTAQDbTmJfIUfHsyb1Rk61wEYEIVtwLpJYm7GsifEfLskOzBYZ3QM8WPhdHqbNyCQzhg2dPr379umlQactg9ZNsgEufsX4lk7aXmIYUeVvLZFdD2GOW9Boy0xmBK581LEPpa0C5AwedG2HpiwNKcPspxw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=polarours@zohomail.com;
	dmarc=pass header.from=<polarours@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=I+7N60AeWHDJ0ZR/x0LqXCK1p0rmWaefn33rxrawjICruWggBDoiRErm7qmZNpsacEP7eu2Xr07JUVWMM1nGIKV0rFJjf60BWCJ4vF8yOcTf6Nv3EwbZW6CbD38KbWO3CPkLxut/DzcDfPF/ZevBO0T6oeHQZJOjt40vjMi2+rg=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=/3SXd/dnjDik4/Ui6lvLzG7vEYT8hAG5oHEB7b12wLo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798188349722278.29227993720144;
	Fri, 25 Dec 2026 00:45:49 -0800 (PST)
From: Howie Zhang <polarours@zohomail.com>
To: linux-wireless@vger.kernel.org
Cc: Ping-Ke Shih <pkshih@realtek.com>
Subject: Re: [BUG] rtw89: 8852ce: firmware 0.27.138.1 crashes (SER 0x4000, failed to leave lps state), 0.27.129.4 works
Date: Fri, 25 Dec 2026 16:45:26 +0800
Message-ID: <20261225084533.98240-1-polarours@zohomail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <a486632f3f3a4c489d8ea9f48445f3f2@realtek.com>
References: <CA+qHB0qP9Bm2noNr2Z0M2mCE0YwGOL5tjFFCkjOGT8EsLxF9hw@mail.gmail.com> <a486632f3f3a4c489d8ea9f48445f3f2@realtek.com>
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
Feedback-ID: zu08011227fc257d73b670c67df2a6c50a0000db5c0785e2df30ed1c05f94adc186f0077c86462a5a451813b:ZohoMail
X-Zoho-CM-AccountID: 508a2c9208095b740a217030366b93a1d2958dfa3c3fa7168d6c35e77dcb9b53
X-ZohoMailClient: External

Hi,

I hit the same SER 0x4000 / power-save failure storm on RTL8852CE
(10ec:c852, subsystem 17aa:5852) and tested firmware 0.27.138.3.

Before (firmware 0.27.138.1 (3e6fe838), linux-firmware 20261124,
kernel 7.3.9-arch1-1): four consecutive boots logged 28651 / 25535 / 6110 /
7502 "SER catches error: 0x4000" lines, together with "firmware failed to
ack for leaving ps mode", "rtw89: failed to leave lps state",
"c2h reg timeout" and "ieee80211 phy0: Hardware restart was requested".
On the last boot, 5670 SER lines accumulated in the 50 minutes before the
firmware change.

After: installed rtw8852c_fw-2.bin 0.27.138.3 (890306a3) from
linux-firmware commit ac919d5 (md5 f44d11cb2301340d7b8bdcd15d675199) into
/lib/firmware/updates/rtw89/ and reloaded the driver on the same kernel.
The firmware now reports 0.27.138.3 (890306a3); after ~50 minutes with
power save at default settings there are zero SER errors, zero c2h
timeouts, no hardware restarts, and the interface re-associated normally.

Tested-by: Howie Zhang <polarours@zohomail.com>


Thanks,
Howie Zhang
