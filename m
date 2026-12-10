Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893242;
	b=lhR3dPBGqb5WkDCCDSRP3n/XXnXM6Nub/rLTodQMRolsb2MW+x38XCUcgUvjireAoLIl
	 jIez/ztK59Db3/SxU24rzht1Pu3tlhYwoarLuArOfs7ZGLk6N7NT/L6FtsuV7gVvG+61k
	 caOMPJk8VUT7Biglg934NOUCMez5Ok8Lo+Heuf26awqByG0z5EyWYrPnBAm/KKeBz7mTQ
	 qxKFukqwgl4kpEB94REsF48KQZYlQo2hA2bbcnoYIiQ185IfIEp+s3WiA34j4no7quK5b
	 pQsV2NwAHh1l3y8kbSsy+GfO2bqF0lVciKWHHdcl8kwk20ZCcUykhjckvyGu/Dk4JcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OYiDiaNn8KXLZsQDYtH65YQ045HOXnUSdJDZa9B4EHI=;
	b=eXHViVJQ/rlAGDe8VcH5E/5avZqe7d+oBfwE/FyzwLVO5RTrh9hU07HB7UvzawczBBWm
	 ddGP2RYWtvUBlqxqAQkJ1MTDAQ50kulIfMceNx+c7g1B3lM1U5B9d0X64S7336Qm6P5xC
	 fVJc1Rloc2V4azdhmgGwh6++YalsJac70otGBppI6RESmv2g8G3ncJpbpFvPuOjd44jHj
	 dVKXNRm+PjXTpn1fdKbrJb+UwGUdjtDsbYZ8/KBeUdci21yTahnD+I203MEg+ilEZHcWJ
	 cFfkQkjgNHrR8a6x0T6pO2RPk4zfpuxOwyjEw+JOmmr9FOkOFnoUtgxx04Gw9aCaMnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q298vnbn;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9C7606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 09:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE9C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q298vnbn
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso415688a12.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 01:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796893241; x=1797498041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYiDiaNn8KXLZsQDYtH65YQ045HOXnUSdJDZa9B4EHI=;
        b=q298vnbnrmJUICahR31J+U1GDRqp5z4Un6ZIMQg7NulULmOrZNRCOs8QGHauEvS1z6
         RHwamRwiO2nJ3mCisnoNNfP9Hjd0rFPIUlJ7d9I3DedPFz2oLVIAHiFsQfd5uQS1rtEV
         tJBCH+4HA8jVxWDDX3Pf5uV1aFNuSAOAuJZYs8r0sk/LiYAZ4lio7QfsB57Y2GEaqmGu
         Gdrpt4h/A90WlrC4EdCs1Zc6KBF44gaqZHP6wLJO7JxYo6Q41lWYo7pXYFAuQmcuunta
         rObB9raKtyBZQ5QMJLz203J06AWBqGMnrRfN57BFLh3G+OmyNC3ga9onmFmJ2jcJDtGR
         vp4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893241; x=1797498041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OYiDiaNn8KXLZsQDYtH65YQ045HOXnUSdJDZa9B4EHI=;
        b=u7qidYx1Ca4XmJlJ8/jNbCXdKIgSDIHv+mkAAcpLOIHSYn3GLJ4qIoZRvF7rtoTAF4
         LUOOJ/Q9jJ5eNYwz2EyqUz+zpCjEZtXELrC/1FfMnjBzGCojGSQMaRUTlwUHH6atk8M5
         OvJenLf9qiHoiu5KODkQ/eHrdgkJygOVoC+JtSeusmmrx4qD2sR8nL73+ZsATXx6lx1g
         mVWfQ9QOmqy+pS377ay5KwUhAAYZ3hq3ZxnCamM9ujeKPrJlbI603pCrFU26O3eYXqaF
         l2joSKoLHPkZhhRcIX1JM7+hQ5a3o5J3AWteeTeOBOuyi/LPpjEB7OAcjOxhzIUjpl90
         KFNQ==
X-Gm-Message-State: APuU4Z+j+J+NrDcC67VZDluJ2pUX/kzA/jCIi5/lE3yeeW+fOzCGdPf2
	3k8MKIB5/RUf2vGwif9lXpxUaCI3PIhIk/eBqh2bIl2rIsG7kt38U+QWMwC6WrYJ
X-Gm-Gg: AZFdTZf4qsbKFhPSnkqUukjG9vpt89wus2KbAUYFLMEdlC2kYf3mabfPTRFs81O8Lfm
	z8elXPBeCfRpP7Ha568BG6vv09txbOryQNBQ5NooVxgVbjGtUN9ZdkjVMzBO0iF4/5SO9+oFHeS
	v380nTEQCwQUDuVrWvsXtaGyZGZeHz0ZXlO8qQVkbZrOet4aCFljTJm6d7SVK/LKg48wX79AQvk
	vuv9t0XN7ERyhqDT3lpc3lOeQ5fjTf5oHBtw3dGJFnQ4cqhvYd6mLIOEqNxaZvvpSD6nm/8pjTG
	rGpTJNeQCQhRG2ql/9BinDHIP8HqEuYSx8mcSUkhnI0TCwax+s7nkmq/Nm1PLqR59q74gCjy+Np
	dQL5vWAIhHDOuK20JWe6BFDkx+FIuWypo2sFvh9uUuhJYfLRXboIKNrM1SN2581XLVlsQWQhY/0
	y35Uqqjy0F/E5sQ0oZ3Tc4eleb8gZTMK0itbbEnNaNm4wVg4Ae/OafaAlEKhlD6FOCP7GgfWB0S
	S03995EAAfocTZiPN2wnWA8lMY4oElV46ICIrA7tmnnHHB89mz/h5ICUjf7OP/6WjVZ5VZReqj9
	6QooNUIEXpn8q1ppCXcgUJyzTkGNw1b3wBC0Im59S3MaPX13SuPz
X-Received: by 2002:a05:6a21:3949:b0:3de:71c4:a22b with SMTP id adf61e73a8af0-41dada920d3mr1758005637.1.1796893241188;
        Thu, 10 Dec 2026 01:00:41 -0800 (PST)
Received: from penguine ([157.15.88.34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e7242sm3190168a12.9.2026.12.10.01.00.39
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:00:40 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: linux-wireless@vger.kernel.org
Subject: Re: [PATCH] wifi: rtw88: coex: improve Wi-Fi throughput and A2DP coexistence on RTL8723D
Date: Thu, 10 Dec 2026 14:30:36 +0530
Message-ID: <20261210090036.9497-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <42667082cd4f4d1586b99281dbc23e55@realtek.com>
References: <20261207201514.33435-1-shindeswapnil028@gmail.com> <42667082cd4f4d1586b99281dbc23e55@realtek.com>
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

Hi Ping-Ke, DeanKu,

Thank you for reviewing this and explaining how the beacon-locked cycle
works. I had misread byte 1 (0x08) as Wi-Fi's total airtime rather than
the WL-1 beacon window before an auto-ending BT slot and WL-2.

That makes sense, and I will keep the TDMA slot changes out of tree.

On stock rtw88, I still see two narrower issues on my RTL8723DE
(10ec:d723 / 0bda:b009):

1. With audio paused and Bluetooth connected (conn-idle), stock
   rtw_coex_action_bt_idle() keeps TDMA active rather than falling back
   to PTA-only, which cuts into throughput even while nothing is
   streaming.
2. During active A2DP, stock picks 0x51 (no PS-Null) in
   rtw_coex_action_bt_a2dp(), and on my AP/earbuds that leads to low
   RX rates, stalls, and "failed to get tx report from firmware".

If I collect whatever traces you'd want, would a narrower change on
either of those be worth looking at, or would you rather leave 8723D
coexistence as-is upstream?

Thanks,
Swapnil
