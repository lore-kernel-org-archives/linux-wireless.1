Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623430;
	b=3FGkPIlrhOseSfjVTfMebl6KaczQ43auom7i+dEYwWwO6nazdI3eMCIyoBc72KUOh5Jl
	 kkWUcLMlUjTZrgUox9iv2KkznXXel2Wm7124J0dKBNBCk4k2wrCz8xsxB9sX+cRiuah9f
	 CsP+omwlxNSyXhTLyy9ZC3c31Sr6uk0DmgWqFeVFLjP4UFdaZJvwpxGNW9KDeVn64WTE9
	 eBy2ZgqLwX4NQRwGx6sdvrgsWfvrWhDPRDweABYeQtXxeXJeCdjqQoSAJsKKoIHt/jc4M
	 7mi4H2xTZ1aQhnuX1VR1Si79C72ACYxv2C6Qmnly+b7Qb0zFjQPBUZ5rudlcBH0tC4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623430;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=FxfQz2v7uR2HE3Ibl9w8Use6cy2P89wT+ugSfajKWTA=;
	b=BDw30yTRspnjkl6L6h0vlaJT8/Yu1cnN8eClPR7M/ydmqTzkCNGgc8L15rklh/7ofh0j
	 OU5QMMIDc+NN4QNx8AJRwa1O8GaZcxaElVZuL2OAnWa0w9DDFMMhcGKRBBaCx17use1i0
	 0s2jmTwI6g6z3mNUDU8l2qjafTQuRtLqOvgpw9GP5GS/mTqf0tQeQnAAKKkBLUGLxc1e0
	 zR+teRddc1yKXInx5bY7+VU08yAFURFk9hbjKNO+8U2B4+bDSl8BF9VFZ2FfZuLVkIp8J
	 oI107x7R/j9bqEiJLOdo5H2nM89aFJXBIPrMDx9cbOx+nczeFY+KHH8wKIrj2sRZSIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZbK1bYJZ;
	arc=none smtp.remote-ip=74.125.82.100
Received: from mail-dl1-f100.google.com (mail-dl1-f100.google.com [74.125.82.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D49606A32F
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 19:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D49606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZbK1bYJZ
Received: by mail-dl1-f100.google.com with SMTP id a92af1059eb24-1b589050416so3035039c88.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:50:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623429; x=1798228229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FxfQz2v7uR2HE3Ibl9w8Use6cy2P89wT+ugSfajKWTA=;
        b=rXSWUFD8P347D/PchSWjEmnLa+SWzUXngoPS6r6tzTRXNtyGOAQ0xDwgy80yHQ5BEm
         oOvMXSmworsxk8mfboqNjGNKe1YYsdZhy0Pa2QPwL6tlajeI0Nj7l1WTO4q9geCUQdWS
         ezRYlwxCcdvAuGoZZF5JPouqQho/weIuu2XklNM9GNQa6RC+nmEyXYP+kxvdeHhpedCT
         itVNzVhJmFY945jnVGrvnnuDaMDvYnxOy4FkFh6U5P8V0gNU54hwL4aKLIIw2egmfTc6
         OnX5Mit9X0RWo+OSTqUfb26iqH9jXSzqQ1+1CHEyaGm6HzJ+Dt2o5cTOQ0ktLqhDNnnn
         J8rw==
X-Forwarded-Encrypted: i=1; AL+hErE4QwPQ1VLXDbMyb41f2Zki/Khq3H3ksVqlXdsolmPGUM6CVru/cWYyAtyP+Y/68hVsVPl8o/ntYa6y28C0ag==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhswbd1VjneXb/xlxIKD+xcGWAFVB1ny30pRnq1kuIwCFPqbI9
	1Hkshd1zKw0PK6tc9PptECgSlD6aBRsSXsrbu2lywquLV8nOvXhJjwjIq50EVKEsX8/p4YJJDcr
	UbEwSjCfoiMgYo62bO4+7MwnoeZi8Q1OXHU9iNcQpmsDzpRl8Bng3WIllpCfjG38qUqviHQte12
	pKFfqCMbg7vdvtWtsWaJ/0i6nuuwYsV3LUxK+cgShkGeOaqfLjryEJ6WL6CPNz7UO33Kn5+fYNr
	AQey/zL1rGX7CSs0p6zFUjFLU7+
X-Gm-Gg: AZFdTZeBdiIbQVdgEWLCTNG80bh+GA46o0xGOTsU5+ItZ1+qw6FxtL0okzZgMNW/iF+
	u9/4VQt1PXMxqAmBeVmUsANqrHDECd8Co6Grgl/U9lE7CGfXArLpy/MtawZtMYCmTAtx2qom1o0
	3xbUoc99yfBYR3Ylpi+nYrXG9MNXiQshyekiTfYiO3g0ZthGIaP9P1kIrj/+3cQMTiWuVo/Jc7s
	q+R1utm5LMNFf/OeHVaHtf81encErkC5uAfpmIgSvP7PjFLoV0lwb3uZGQdoi6Xw1rsL5vTr8n5
	VkPktmxvf9JBPBGaj+HWtR9Gx5J78NvKTmwtrSjLDnq/VtzJhxq0VJJduQ9TSGFz1FGGRGlGK0s
	u5OYTw+sdN1NpNy2TrUSvE3tMYl0vOdzpFZoqY72hPwkB4U6m/DsaQ9XzDeJjj0gw/Po4dF4kaX
	T4lntL1m6rmlWTBQ72Fe/8ox5c9HS1frD+05tuV3Na7lfLoWDudA==
X-Received: by 2002:a05:701a:cb97:10b0:1b5:10cf:c402 with SMTP id a92af1059eb24-1bc09e4245amr5393932c88.10.1797623429088;
        Fri, 18 Dec 2026 11:50:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id a92af1059eb24-1b784234c75sm205197c88.8.2026.12.18.11.50.28
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 11:50:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so2651313eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797623427; x=1798228227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxfQz2v7uR2HE3Ibl9w8Use6cy2P89wT+ugSfajKWTA=;
        b=ZbK1bYJZoKjvqN+K8ePuTJgbQuwMuICOKSWsqrJHmZ0oPPCa7vJ7zNJ2ArsU6iVnqs
         0y0O5wMU/+eMs/8SqkEt+kg6pqKAfBI6SnlanvMFzDx6l2Yy4rx4aZMiAMr3TQEjey9/
         rln4+k8igpqMAN6aCVEZYD/EAT7ESXBYX5L44=
X-Forwarded-Encrypted: i=1; AL+hErEniqef9aCUIcqJtYYP4RXUGu+qNDmnfV6dRXKAuH/xnl/vrK2z67JgTRVhI6K0U4fmQZpmAcfnu4a3kn4FuA==@vger.kernel.org
X-Received: by 2002:a05:7023:e46:10b0:1b6:15a2:1af4 with SMTP id a92af1059eb24-1bc0b0ae653mr5696760c88.22.1797623426991;
        Fri, 18 Dec 2026 11:50:26 -0800 (PST)
X-Received: by 2002:a05:7023:e46:10b0:1b6:15a2:1af4 with SMTP id a92af1059eb24-1bc0b0ae653mr5696710c88.22.1797623426142;
        Fri, 18 Dec 2026 11:50:26 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm29342670c88.7.2026.12.18.11.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:50:25 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Yogesh Gaur <yogeshgaur.83@gmail.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in wlc_phy_compute_dB()
Date: Fri, 18 Dec 2026 20:50:20 +0100
Message-ID: <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
References: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 08 Dec 2026 18:29:30 +0530, Yogesh Gaur wrote:
> Decrement msb first and read the second bit only when there is one. The
> dB result is unchanged.
>
> Fixes: 5b435de0d786 ("net: wireless: add brcm80211 drivers")
> Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175538
> Assisted-by: LLM
> Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c    | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

The code change is correct. The Assisted-by tag is no longer part of the
kernel submission process. It would still be appreciated if you identify the
tool, briefly describe how it was used, and state how the fix was tested in a
reply or cover letter; this does not need to be part of the commit message.

This long-standing issue should target wireless-next rather than wireless.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
