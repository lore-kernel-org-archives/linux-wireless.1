Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774081;
	b=B44sh14/z10XMdU2ojKpqD9Equ4Yj8Tw1Chegc2PtQwCRLvVVlea9emZiXXRArL85RXW
	 xdHjOWftLtZFUrKbctkrlr9ssIZAALLTbmxxUsfZzZk0XowWQyKNF+ugEEQH/H8aOl4tr
	 dK0ttq0wK36HA3z1QVfZ292qqh+GoZZFJ9ZNGt1Xt9uGYrEA1bMNXRbiJjDjgrucT+eK5
	 pdylgE5sFLqKFQ/y38Dq7tGTQxflwXfDVcTkKacrmMUGBpwOZEvK4BsY2gjFfZA73OKBF
	 RWdwg52CxxwKjEU9HXk16jCjDHtqU/VUYFE6uJBWP3F6my4nf+su07aUoNjtPFVx1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774081;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=e09QNpTFihu9q9yVrmiiqckXR9PYRLp1ZmhPrB6CJ1k=;
	b=SFnk82N72rwIY8nDD9fT7a2P43zlL6rlkGKebd6bbhijz21YhRyX+jXauaeY5ixZ3PgT
	 TE79gqTsQFhRXJ3Ccjt27s+wh5OXQ/P7zOnRDnNs3z30T+85S+iwacXbeUfSUNH0GNYgk
	 6uNCCnyRLxRYh6gnhB54EkwrvBwRl63efjhc1dBcoVVKqCaA0NIIV8gskqdtTjcm9KrjL
	 5eeFo1EAW/ssZ2CfBQFWo6zd2k4VIRAAmslUWeWvrD9hyVB7nW/yIbS1gkCo2tWvYFslR
	 sHbT6whV8zPvFsfTGuqG2ImujSAfnRBYmuYP9xAQ/V6Ec0T1xQTXDXRSvWhaZ+f1Qww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WvhejpSS;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E56606A32F
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 13:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E56606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WvhejpSS
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so2190410a91.0
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 05:41:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774081; x=1798378881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e09QNpTFihu9q9yVrmiiqckXR9PYRLp1ZmhPrB6CJ1k=;
        b=E/1zOK+ZI3PulxEjSjZp+XpR4RnruEnNL/3Fp8l6NssZsNK3E2+qehnAjX93dtqqLM
         vPd7OxPyBc5C/dI084GoLJzA4hlCy83u+tm6vndvd6qHLG/h+YSkJrQxgIA6J1pv+jSx
         gNybewVoXb6hC2XIfeHwuZJTbeGokfrcIjb6maCUk+4tnDRMSZY6TxIOyyFN8UZySvmb
         dHcYPeGaAixUXkxge+xqD7ZxtRLMn/teEqnYRlffBL0YfbXZDi4DDZPOA2Iz8yAitqf3
         h76GkBmrbpdtTBWiANchX+Q8qrhINX6XKfkh+7vOeGEOnb2RCdoflCsUhcmnFqqgXv/Y
         XxjQ==
X-Forwarded-Encrypted: i=1; AL+hErHxQATbpwVZR8krUSxkXWJMDPZFbgmlu2R+zyRTiCW6VKJUc4yMWz0iUF/U45iz4pkqQI1poS1GkXp6pE3pfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQdyFa4hu1hFnAtFfxOimUZlAHjcltzkplRskV4FH137dmGOgN
	cv/TllKInzhB2HK9WnmzixriCmryXLuqJhnFd3l7u9Ir6iLKDyUAaOiL22iGV4DP7k+zARst6kk
	cg2OOAEcuLxKXbqh6/tMdFdaeATa2G5Hzx1ix/U/7mC8o0fOEyNxh76ZNalPXH9SVvq2xDwSlot
	vPF/EMN4RG7GCUBY0jYycU/wT9Dr69vI9T2vRf8aLmE6bmULx+GPus6I8zMw/6ZaX8pGCPpDWYC
	J2p6WiYXEcIyy4FBT22JOIFOg==
X-Gm-Gg: AZFdTZdO/gYydncIYY8olvoCSK0avq9vcTaXSD0L2MiXPF1rXNeyh9IOF+8ysRoG4wI
	kwMyyxQhlT8Kl1wjgGSmSSH69D9LGkwtrGim3KY99q/xeFJMV9IEN5kkfVEyvdNDm9C5qc7ULYl
	oLMsgMslARu4MlWZjC0/oUUmB6RlEJcIFwaV71/37D7q+zYutyBCFcDEeuiwKnGHnYc+XHWOrxo
	FgBHgOt4zOvHYR844ILn/EuyAg8bkXXDi0imJfMC11WIQb8GoRP7iKF710QGjzAEvrVt2vYGTTo
	2FdpkWh2FQP0VNRWM/KfAtDth2Co0wTpruiYLqA5GaffLiVaAHs3osvdikwrJ63ToRR+9B/4Bas
	T3dmh8JKPrgNDYVuspgpcsZyzSo4NI5CDC9FS/QnHIdEnQUk3eskLHk2JFYz2pkJOPMpNgUMGAC
	PKrsi9E9+e3E9ZgZroOS+ZddzoSp1Kp0ICy61ZRerOEbVaLsI=
X-Received: by 2002:a17:90b:33c3:b0:3b9:91be:463 with SMTP id 98e67ed59e1d1-3b9b4498bffmr3556201a91.65.1797774080780;
        Sun, 20 Dec 2026 05:41:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b090ce67sm2879958a91.1.2026.12.20.05.41.20
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aad61c18cso2429907eec.0
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 05:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774079; x=1798378879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e09QNpTFihu9q9yVrmiiqckXR9PYRLp1ZmhPrB6CJ1k=;
        b=WvhejpSSb7KLmy8uVVPbqL2ys0LXGy2RefPOschfV02KmPMSLE5xHqo2tvbmvYwZxq
         dkzHCvsZuVkZUSkMdMNqt5ixe9EX/uPoCgEiMupUhWeviFFrf6u8AIGVAVOGCRu/GUbb
         1yN5ATm3qqD1N/c3bXMT8ftp812fYIAuQ2c0s=
X-Forwarded-Encrypted: i=1; AL+hErF3Wa+msTIGPm1Mm7cVxVNpGx0h71LCwsAzOa8ldZri9MkF/9zk0x2T4ZVsoNi+tF7qjib9rycibdYJhVg2RQ==@vger.kernel.org
X-Received: by 2002:a05:7300:6c9f:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38a9a3a7380mr6407676eec.25.1797774078809;
        Sun, 20 Dec 2026 05:41:18 -0800 (PST)
X-Received: by 2002:a05:7300:6c9f:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38a9a3a7380mr6407643eec.25.1797774078208;
        Sun, 20 Dec 2026 05:41:18 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:17 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Daniel Berlin <dberlin@dberlin.org>,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Neal Gompa <neal@gompa.dev>
Subject: Re: [PATCH wireless-next v2 1/4] wifi: brcmfmac: Add support for 6 GHz chanspecs
Date: Sun, 20 Dec 2026 14:41:09 +0100
Message-ID: <20261220134112.1913270-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-1-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-1-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:17 +0000, Michael Reeves wrote:
> Although the AC chanspec format defines a band value for 6 GHz, the
> driver currently neither encodes nor decodes it.
>
> Extend the chanspec encoder and decoder to support the 6 GHz band,
> replacing the obsolete and unused 3 GHz definition.

The 0x4000 value matches the current WCC and BCA firmware-interface headers,
where 0x8000 is reserved for an extended 6 GHz channel format. However, the
Infineon/CYW brcmfmac tree uses a different interface: it retains 0x4000 for
3 GHz and uses 0x8000 for ordinary 6 GHz chanspecs.

This patch defines 0x4000 as the global D11AC 6 GHz value, so it is correct
for the tested BCM4388 interface but would encode the wrong band for CYW 6 GHz
firmware. Please select the chanspec format per firmware/chip interface, or
restrict this support to devices known to use the 0x4000 format.

Regards,
Arend
