Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289316;
	b=0qLwalJXKExbRGP4W5njwx70xKOkQusRh7pD3Ub1RVrNJVN733VV2NTNRGXa98XBxLeF
	 vSwx28SbT+ZdwKBLNw8ni4Li6FTs/TXGAygRKrGFUTm8DV8/QBecYwEsZGomZ7XfD67xx
	 /ZMh17rfoSUVOYBzSWL3lVU2rOdHvw1gn5Lk+EotQcKWh4dLyvcsDt6/Jf5mAjFMp7IdA
	 HSHPvFz+/efIkFno1hnbtgu4xkic8cHiLMHJkgxhkIlhbqlmu4pi06RERHwPGxEQe3XE0
	 ndmH/o9KiYLEnE2tXoobD5StsNd2+MOzZVw3Td4ebbPUgc9kGIoi5rC2//6aKEkteJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289316;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=9SwawU2POOrBv3Vb2rRZIUSLQfJQdncU79uKVLFEDYk=;
	b=pl8n0lcwwBZWoicniy1VWyMgbWjy5N5zPT9HpyS4f6CYCv5PvFzZnivhhTWurkyZz/14
	 UTFY8KdA/edxWRi/Wr0wNv4wPcL4l0Kz8pH+0FXfXgQG9qPyNJfOLgeyvzaq8AdPaqq4i
	 rS4ljtoLot5qMKnbl7QlMuchjlupo2n1JVWbNHQiZxokTnqPQKmpLdbg66pgwdQ78itGf
	 iV2v4LdtEfKF4W3UJlz2gKIMveZizKGRAodg95ITWfgEW1ggSvpTXXTaYhmiAIIBspAUO
	 ma4sItIUX56yP9VOj5Jo7h6pZ+BaCovk051XIoB1GvDTckwH+C6UzGMc9Os8N34+BSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="SlUGP/nh";
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C3560A2620
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C3560A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SlUGP/nh
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-386c71feeeaso12181028eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289315; x=1796894115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9SwawU2POOrBv3Vb2rRZIUSLQfJQdncU79uKVLFEDYk=;
        b=Kn+o3kQw1i3vIuMSna7vGSZDai0CmPnkmNeLLRff1si4NiyJ8KJjK7AsUEf9jMxRlf
         Tq4nBxiAojmOYtv2HYGJ1XkpX1IarvZUj1u38i0O39b31fjpjMww/3UQlPU3Y+nIr4ZI
         tkvM5/MMiefBDVDEua8fyoMRkTX47dYG+VUAOYG/VlPTFSsV0f4fatHobz1KzhiZVv2m
         qyMXYYchq591dg6Rfej/IKX8CWGK4y2wTV8rrJGwy7qMvtVOol501+hLrsIOPt+IamhZ
         nxz753ZkpqNn/0jAazm+NMl1ivp3o3ixtjbPWKYy2tAmL2SGTgt2yErGGlmWM2kyxSHS
         jqaQ==
X-Gm-Message-State: APuU4Z/wL3AEIIAM0xYn8u5HbrtJgzcw1/HdYNDOs7286ntyuLuqObXW
	P6bCt27NkETkTVoX6APHJZsLRpJOeaJpPX9u9Tyhlk4dv7M4ry+FfKhwnT84B3gl/f5pHUW1EqM
	kDn25GdphfxcZ+hNB9cVJUuiXGQmI/UtUyO4ApepLJt++r9GBeMtOPCFxuRmLzqtQU3xUbyQvdV
	t4MRH+GEsKHRaTxDGXUcmoK9rTwjrUarMFbhuUcR3eqFxsd/uciDAlzGU/5LPN/qHadlSPWsgN1
	1xtTibrwD1AmlY5fUNKo3d2OY0y
X-Gm-Gg: AZFdTZcNTBLzmPBCfEDI2XifXlNZMeL0FG6KCObHZCyfIIJAQDSwiLV2Y/SDZ/fujfl
	+fk4bPznPuCwJyjRT5AGk6/HHenwRJg3y1d1nspuo//VvlY9SqhMHeRbd7fLjd52xa/Pg5mO+Qx
	LRzLAQlCINF1bfOruQqlqx+2n4sz8Myr378HnaAZOfQjv+h/2+mz4XgxW+03RNKuCE4y8MSHfxt
	AEn7c6AAit99iVlwUyaCrl1SW7Hk3MxC9Jta/4MW9QalpwPYKcUxo9cuAXfSgY+qpC4IjL2b9xR
	e31l7vHf2BYygGuXFWV3nD7fZNeTS/1K8Sc12FDW9t/36v4D5wgTPdikbMt6oJF7M0yTunlEiad
	dJUWm4uqp1HIrGtRSyAv03jzoz+kz6PgSYrhUV1UkgBdp58JV9Nn4ZBVHc1oCNHNBUAQevmscYk
	lM33w9Tk9xEEDiVLFeaZjlRn2Z16InJ4H60SnqivasbQ==
X-Received: by 2002:a05:693c:87d8:b0:386:b896:319c with SMTP id 5a478bee46e88-386b8963d3amr31927983eec.35.1796289314550;
        Thu, 03 Dec 2026 01:15:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-386b1965be3sm5836193eec.2.2026.12.03.01.15.13
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-542fc61841eso267828341cf.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289313; x=1796894113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9SwawU2POOrBv3Vb2rRZIUSLQfJQdncU79uKVLFEDYk=;
        b=SlUGP/nh5h5HgL2D7kWHJydDY2YhDYajUI8fwd+16lIKaCSeUHJizCTBg/dplH4f4i
         eUs6/QlXeN4751e1E02yAB40rSjNcoFaECvx1oBlz/gTuMkh8nYxUvAiz9mHhMLXf8zg
         DHBeX/bm2J0Md6FCrOe78n4S7Ylk/jCCHdzFg=
X-Received: by 2002:a05:622a:a05:b0:555:50da:f038 with SMTP id d75a77b69052e-55d768a3faemr821606811cf.1.1796289313082;
        Thu, 03 Dec 2026 01:15:13 -0800 (PST)
X-Received: by 2002:a05:622a:a05:b0:555:50da:f038 with SMTP id d75a77b69052e-55d768a3faemr821606291cf.1.1796289312507;
        Thu, 03 Dec 2026 01:15:12 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:12 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 10/11] wifi: brcm80211: move the channel and rate tables of brcmsmac to brcmutil
Date: Thu,  3 Dec 2026 10:14:45 +0100
Message-ID: <20261203091446.3360602-11-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-11-ragulbaby@gmail.com>
References: <20261127061147.506129-11-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:40 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the 2.4 and 5 GHz channel tables and the legacy rate table to
> brcmutil as constant tables, so that other drivers of the d11 core can
> register the same channels and rates.
>
> Also fixes a bug where multiple instances of brcmsmac share the same
> channel tables.

The per-instance copies fix shared-table mutation and are a functional
change unrelated to moving the tables into brcmutil. Please split this
into a standalone patch before the move, add a Fixes tag if it should
be backported, and state how it was tested although I suspect it has
not been tested with brcmsmac devices.

> Put a copy of the channel tables in struct brcms_info so that changes
> to one do not affect the rest of the instances.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/mac80211_if.c | 151 ++----------------
>  .../broadcom/brcm80211/brcmsmac/mac80211_if.h |   9 +-
>  .../broadcom/brcm80211/brcmutil/Makefile      |   2 +-
>  .../broadcom/brcm80211/brcmutil/band.c        | 140 ++++++++++++++++
>  .../broadcom/brcm80211/include/brcmu_band.h   |  26 +++
>  5 files changed, 185 insertions(+), 143 deletions(-)
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmutil/band.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/include/brcmu_band.h

Regards,
Arend
