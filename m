Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461163;
	b=ijkvUNjpCFOf0HuXyXBZ8qUvJsnqbZ53W6mzP4atbMSvPflY6KB2SVZR0ECMNJ7V++dL
	 2KAe2F0FJMsasVrTSsrW/aimLFx4P/x73iJ3Si3HUZKE1qkRfHWzxhB09m46bunIpnM99
	 Fz2tuG7/rDPOOrW+sE8lf1ES43pMG0S4xIUwgV8NXVbuSvsQpe3TbNst1EInd8ehVGz79
	 TS4Bs38KopMxAcU8jU2uCJw2WA2XaU8kXsBl40HootZd1Q2ZKOvhkt76GrV8dYfSHrZTs
	 qhacSSaTdM53Twl0UpvHtBulaA3+9EESsvLvwy1L5yWOxg3mvfcFk/fyGWEoCzy24WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461163;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=pv348pw85Lty5Ge63DXvEehduXPs9TKDYZMbzvCJMy0=;
	b=usChdAbGkezahTBeQrLlq4vK3O23N9Heb8wALHPRV8UsvlEVFJdgmqwb2wIkRe+a2X37
	 x74OwU37PBpgQ66BxPPrO3xZV+lwLDQArQTXfghPHGlV3NIhyvvoZzt/hr3/iMUVS+sPD
	 rDRaBfvNCFdhu455uaWR4atGvQ5viXj8A0zKVuLgTbCzltjfTJmJoZgMjhbCbnR4Rvr9l
	 CBP3D6HFrSxE9jEijbGJd6Ehtojp3RXojozja4l41KBNHuwQPBTggQpDpaxYZ8ytSQFNU
	 W/i2uiTtp3YBXDa5cnC9QBZld+c+CrvaVRp9YgqKbxrBss2MV7f88wV1DFCpQfNZiDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J8aSeHfh;
	arc=none smtp.remote-ip=209.85.160.226
Received: from mail-qt1-f226.google.com (mail-qt1-f226.google.com [209.85.160.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5234F606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 22:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5234F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J8aSeHfh
Received: by mail-qt1-f226.google.com with SMTP id d75a77b69052e-5604f82e240so16741cf.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 14:46:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461162; x=1798065962;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:dkim-signature:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pv348pw85Lty5Ge63DXvEehduXPs9TKDYZMbzvCJMy0=;
        b=gaTAK/IOsMRdbiUXsgifNxstWyinFdRvdj46ee/NPbgF+A2yGmoUq/pG6oUSP77Y3C
         1aigKVAhBCKCFEVFDVrRDXKcAR/kcsys03Ub1EKXqKH1sMrikvaCESJcx+hfFsFU+cGz
         r/trT59Yso3nyhqF7SC3a8DnH9xn8gWHtFBkvsakg2OCSFxIvEI0+e+zsUUdB9slJrRe
         +F6z+vhBo+SOfdZkpaEwfDjSqEYfWw4WkhEsPcZ8WWIpmkoueEOol4nQ7kCjLGRiK5pc
         Iw8Vmi1xi/U7vzUOanqcum68zVJht9a5KGb+JeGoM6RawsPVJ/WjZFvPgNDGJiBZDIDz
         uk8Q==
X-Gm-Message-State: AB4q+uEq1In0ub4+zToZ7cQLK1iCEoyhdtVdJYGo+FJmYBXIDTx2kzHW
	e28K+pND59Adba9Y3/MS66TLTXHYla9EdMSr59YvDEkwt6jXei/tTFkr3y0qGXHyeRsYk3gwN7i
	EutFj8tMwGiiV46TvFt+btgPzkTI2XM0vAXlGZQkvOpbBK7B/rZeuF1Mhu0BRE4H0n4KoKT++Do
	svFZEZPNBXPXjyMqNJoDTjDUn/4+oHyg0oDtVXgUgl5yylVDlPVNkdXIgGjBsfAT+ePpDW+u40N
	z1N+Ia7NF1aeK19CEJH5IiGagU=
X-Gm-Gg: AZFdTZcHWPqLY9+YZdbTW+1tBJ4RZHmbnyKMg9ExkD4SMkCAX6YVtt7Uhew4WtmwUNw
	16K1YjsmzBrmVJrTnyv36fXr0wNNM11B+9d1J/jAv4pm3Uzo7f/z8uUIFsQ5pdTyNIOApSy29ha
	yy/F2IMiQyQQZC/2W5o1MKyhUzfvvZigTbtEPWxvn+358pH5kPyrmuYU7k4F3fFFGVun7QHghc/
	MgA2v2YGeN9dhIwpLTLXCx1R7cqK2BUuZ2CSMtxN8+By3DDsetzT1MhjaCNw7rYNOnhZBn5tyiV
	NRHiyypv5UZxiIWwEbkOVILvugrjyoIN5/JaljYYuV+So7CiJs4yR+I194UJXtESWWkpYj9SJmT
	EM6PUg+2j+7HoL/vaUTbwUKyGxyuuwbno2+26zsMuWxItwSUx5tBnSHCj1dT+2Ml7+x5BZ8s+ak
	VgsYVBM0NnKHVUigQ6YqY1gFKkCJvh/A2p1IocTZEmDF2fimBYcAg=
X-Received: by 2002:a05:622a:1aa6:b0:560:26b2:8719 with SMTP id d75a77b69052e-5603ddef0e6mr83247581cf.45.1797461162057;
        Wed, 16 Dec 2026 14:46:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-5603e068b02sm279371cf.44.2026.12.16.14.46.01
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 14:46:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b77be1cc6dso99794c88.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 14:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797461160; x=1798065960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pv348pw85Lty5Ge63DXvEehduXPs9TKDYZMbzvCJMy0=;
        b=J8aSeHfh0JDgcCmZ1CyAOX8pJm9r5nM6+eUpFJV1TinAtjh8UuW1ImNvPDxCCXKfLg
         T6DoN7nLk8z71yxwMiLFE4lftMpwGLVw3JQIBab1NwiQx1hDJkkJOYvXzJfDr1dZz0iS
         EfUQUqaAnJsHuLPP5XtsQACwYXdU6L3ACihYY=
X-Received: by 2002:a05:701a:cc9b:20b0:1b2:3b5b:b80b with SMTP id a92af1059eb24-1b85744c026mr4068968c88.8.1797461160148;
        Wed, 16 Dec 2026 14:46:00 -0800 (PST)
X-Received: by 2002:a05:701a:cc9b:20b0:1b2:3b5b:b80b with SMTP id a92af1059eb24-1b85744c026mr4068941c88.8.1797461159339;
        Wed, 16 Dec 2026 14:45:59 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm13464440c88.8.2026.12.16.14.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:45:58 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-wireless@vger.kernel.org
Cc: zajec5@gmail.com,
	arend.vanspriel@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	wafgo01@gmail.com,
	hjf3108@gmail.com,
	negrusti@gmail.com,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Alessio Ferri <alessio.ferri@mythread.it>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] MAINTAINERS: Take on the BCMA subsystem maintenance
Date: Wed, 16 Dec 2026 14:45:53 -0800
Message-ID: <20261216224554.1984110-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

There has been a surge of contributions to BCMA in order to support both
newer and older devices. Make sure these patches land in the Broadcom
SoC tree where all of the development activity happens.

Suggested-by: Alessio Ferri <alessio.ferri@mythread.it>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index adb803905dee..8bab8e46c929 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5714,7 +5714,10 @@ F:	drivers/pmdomain/bcm/bcm-pmb.c
 F:	include/dt-bindings/soc/bcm-pmb.h
 
 BROADCOM SPECIFIC AMBA DRIVER (BCMA)
+M:	Florian Fainelli <florian.fainelli@broadcom.com>
 M:	Rafał Miłecki <zajec5@gmail.com>
+R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
+T:	git https://github.com/broadcom/stblinux.git
 L:	linux-wireless@vger.kernel.org
 S:	Maintained
 F:	drivers/bcma/
-- 
2.53.0

