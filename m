Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966710;
	b=sKxx98RwAZEO65u5fUldpIvBiTxo3NN/8VSeNIL7It8G1s02GdTt3fdknMQgkhsPx85a
	 K4+CHQrUDlBpzdzJCZ8WeLsho5Bvk9z0HUfzBRGajkON89KxMmsF9qXbTOwrlMcPWQNAv
	 liAcLAZmbVuLlrMsxeMXjSY8lNH7oDpWAUOD8vIUmCf3v4IgfqmctvRvfTrvoT4ri95Ey
	 4ZeikRI+iuAnffbSSPARVViV8bWCIuPDHwYxnByJp6JldDXY7r3RsNkXLnhkj9mB12vPv
	 DBrE5KSc4MHL92ac4iwj8O2612GxU/ZEZcj2Ty2G3e2ZuMpzR9UaV8Oa327OMfiq5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966710;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=TjnVagC0ob2+AyHObwUjsYBsAE9deDQehUZumaZ8qiY=;
	b=H2LrijkBIeoxG25JlstTKzebkfQ87K3wK93bf5Mlkhcyp6V6WJYTkk9XEBzEq+/1ntHn
	 q6nFRoRANVL2iv4uBRPC/yz13XyaIT/I6bxhdW6TZEsgpXQkoPYmFLZYGU8dLtsMM3Xq9
	 kiacnKO0IWjtF9TspDPeE6zFDi0x2/Wp6EfzMqIfhbqE+/6KXbvF4ro+CFOXFheSw4sNW
	 B8P50kMoChbG5s2Mk9uF4rh6sXexQu5FopR0DrOZee9JNhPbxjAs/j1tmLQk/LlDu1w7u
	 ubQAtuQJ8y2+Fe2y3hDsOUGdCDm7h9QdqK/dA2zfWTl3RGSb0Sg5jRGmz4OLPwsNSqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ru6LFcks;
	arc=none smtp.remote-ip=209.85.222.227
Received: from mail-qk1-f227.google.com (mail-qk1-f227.google.com [209.85.222.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75103606A682
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 15:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75103606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ru6LFcks
Received: by mail-qk1-f227.google.com with SMTP id af79cd13be357-93f20c3aaa5so805750085a.2
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 07:38:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966707; x=1796571507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TjnVagC0ob2+AyHObwUjsYBsAE9deDQehUZumaZ8qiY=;
        b=VxX2yH9YBdgAzfWQtF1/Id78TD6nlzKXfJKlqcCqLeAjvdHuDlevvVoXqBsg7IWrbB
         OF/xY9hJ3attjY7SnhqDosxvRHG7bki3eVGdOCl5N/hfktOVb4ClDxZRUgoddCeBnnSt
         H+3mQn7l6KstAV0jnIhbh1eeZrwHnmFqb5DeFRzmETn0iMRMk0vEn1oXUfRmYt7GNuro
         4+97kWSd+k0TbFr3WZ4n+IEEOA7NPrxDQJ8uL/mE/A+4e1ZkjQeiU8cNTBBFSl/HD6oe
         yhDFHrlu6NqvOVQ94PjQ9YPIR2mbhhDp1dyrRKGrWtJldzB66fnIGfy+xnGdvnxEcBMw
         HDPg==
X-Forwarded-Encrypted: i=1; AL+hErGyRwtq5UQgzsyvJSCWPWfoOj1jRmbICsa17vzRZWBwfkUmMPJuVtHqJ/debbeOOxBm3BKLLlTAgBSBK1gUpQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+5PsIknFR3AVtNgk7iFCfGij15B8NXLTI+WAMYpe769D0WKCle
	egnJIqhrXnFa1ZcUmegBhNmAMpxlKVO7sGQBKs/H5rd+VQZmqIorNcbib2nn48IIoYZYnUDczFU
	LSLecnyIlFZUrWvqSaKlxqguRPkPiVV2gYU59GKmEesf1awbgcrG7rnZXlnxHN7DCl7+JlRwvkO
	xvyEkZM7t+nfZZV8r+SxmgCdxDGvVjwUYFciImeC7FtgAC2OdFlby/DlOMFncdQzIR0hzzBGn6D
	1O3CHs8GJd/7bYzm9vSP0YaHuST
X-Gm-Gg: AZFdTZcUg724xd9k5BALc4C7BobozxXdBDyM1Jr4wt6hZu1b184qxJJt6g6SYHcVJG4
	ScNvjJSscGpppjwn9SWwlfDysTZp4eOw2cpn+Evo8NsMVeLkMktolShl4zjQtnmESQG59W+uh/6
	/ADo6IQWVyAcfC7JmaidpE7bkOl6LfUN+3fCBEUMuYP+fPlXtz2HyjNyjGvqLqONxRLMfYjtOqd
	hHbTbzgDuDdjg96xUbpaSE0NAl1UYfTy8zN71hTfRFw+ADwHPPPTxRxfSey0DCR/hzesQoN/wiY
	AsWU2V114yjRDj8gcHS/ub1N3iBJD6/qZx+CliLO2E11b1RYjU/27vdZPZgO26pxyn5vyAcvmtc
	OHDHv+RpV4BELJyaQTMKB0sPnf8fPDoiKlbd6Gt3YwKL3dPIgUCgQiTXbVHLa+Dxb/lNJhW51wT
	+G9UG4uP12lygiT15gVKQ4NDbZ/ZFMJM1RDUfXjs8=
X-Received: by 2002:a05:620a:450e:b0:947:b201:fadb with SMTP id af79cd13be357-949ba9b7434mr5974512285a.29.1795966707373;
        Sun, 29 Nov 2026 07:38:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94a350b6b4esm28255785a.13.2026.11.29.07.38.27
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 07:38:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210ec7cb34so98666686d6.0
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 07:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795966707; x=1796571507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjnVagC0ob2+AyHObwUjsYBsAE9deDQehUZumaZ8qiY=;
        b=Ru6LFckshLT98TmlNcl5NaBPyrZsiQd6ASC8/GXmrGzNIfastsHKyHoCoCndpGwRJo
         QJ1dsxyAgUBKH0YkKwNPywOdyAuRlIX6rtPZxXUkhHUNUHr9n/mPMgzTbq5drzgN/iG2
         GJMhAFhxMkH8ceNfwtMSqKQXY8FA32cwwzdek=
X-Forwarded-Encrypted: i=1; AL+hErGdApiv9vkU1I/9zegNogd8YfXYw7HhQ+G6XIyMj8IE2htZnAhD+FSedZVc95WWCkox6dPbs+VPwQQWSYa61g==@vger.kernel.org
X-Received: by 2002:a05:6214:3d85:b0:921:3dda:a7a7 with SMTP id 6a1803df08f44-9213ddaa812mr539833466d6.5.1795966706708;
        Sun, 29 Nov 2026 07:38:26 -0800 (PST)
X-Received: by 2002:a05:6214:3d85:b0:921:3dda:a7a7 with SMTP id 6a1803df08f44-9213ddaa812mr539833146d6.5.1795966706352;
        Sun, 29 Nov 2026 07:38:26 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm268054636d6.0.2026.11.29.07.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:38:25 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 5/6] wifi: brcmfmac: add vendor commands for AWDL
Date: Sun, 29 Nov 2026 16:38:19 +0100
Message-ID: <20261129153819.1017394-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127124104.233236-6-dev@deq.rocks>
References: <20261127124104.233236-6-dev@deq.rocks>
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

On Fri, 27 Nov 2026 13:41:03 +0100, Andre Eikmeyer <dev@deq.rocks> wrote:
> AWDL election, peer discovery and services run in user space, the
> firmware carries the AWDL frames and data. Add vendor commands of the
> Broadcom OUI on the primary interface, described in vendor.h:

[...]

> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Tested-by: Aditya Garg <aditya.garg@linux.dev>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/awdl.c        | 726 +++++++++++++++++-
>  .../broadcom/brcm80211/brcmfmac/awdl.h        |  64 +-
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |   5 +-
>  .../broadcom/brcm80211/brcmfmac/feature.c     |   6 +
>  .../broadcom/brcm80211/brcmfmac/feature.h     |   5 +-
>  .../broadcom/brcm80211/brcmfmac/vendor.c      |  82 ++
>  .../broadcom/brcm80211/brcmfmac/vendor.h      |  97 +++
>  7 files changed, 959 insertions(+), 26 deletions(-)

[...]

> +static void brcmf_awdl_remove_work(struct work_struct *work)
> +{
> +	struct brcmf_awdl *awdl = container_of(work, struct brcmf_awdl,
> +					       remove_work);
> +	struct brcmf_pub *drvr = container_of(awdl, struct brcmf_pub, awdl);
> +	bool gone;
> +
> +	rtnl_lock();
> +	wiphy_lock(drvr->wiphy);
> +	/* After a STOP, a suspend or the detach there is nothing left */
> +	spin_lock(&awdl->lock);
> +	gone = awdl->ifp && awdl->fw_removed;
> +	spin_unlock(&awdl->lock);
> +	if (gone && !brcmf_awdl_del(drvr))
> +		brcmf_awdl_send_result(drvr, BRCMF_VNDR_EVTS_AWDL_STOPPED,
> +				       -ENOLINK, NULL);
> +	wiphy_unlock(drvr->wiphy);
> +	rtnl_unlock();
> +}

[...]

> +	if (awdl->op != BRCMF_AWDL_OP_NONE)
> +		return -EBUSY;
> +	if (!awdl->ifp)
> +		return -ENOENT;
> +
> +	spin_lock(&awdl->lock);
> +	awdl->op = BRCMF_AWDL_OP_STOP;
> +	spin_unlock(&awdl->lock);
> +	schedule_work(&awdl->ctrl_work);
> +	return 0;
> +}

After an unsolicited removal sets fw_removed and queues remove_work,
AWDL_STOP can still see ifp and queue ctrl_work. If remove_work gets the
locks first, it sends AWDL_STOPPED(-ENOLINK), then ctrl_work consumes the
accepted STOP and sends a second AWDL_STOPPED(-ENOENT).

The driver state remains safe here, and the two events can be viewed as the
unsolicited removal followed by the result of the accepted STOP. I leave it
to you as I do not know whether user space can handle duplicate STOPPED
events, or whether the pending STOP should be coalesced with the
unsolicited-removal work (have remove_work consume pending STOP).

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
