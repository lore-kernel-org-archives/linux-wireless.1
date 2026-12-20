Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756769;
	b=dk3t4/5g5NsZCAflAyh3Gx8Ys2xDWLot/0jB41KEXzY6cn2fZZ7BRysOFryDm+vYGVVV
	 AQB1R1ozWgSrlDQ2OXxKvSK+R/uZ7JtY90mzu1BkkBFs8l2ZoXLMHLqiSm5u1nqG9hJvo
	 bTI6zkDw2V78LC50UDaalcsXWQHD+JnBtIcQufso6YIHKB0wuPgu6X+ryQGd7jGj+RG9b
	 s/sIAjh4JSnSMGsXzRQJYgg+ebU2G3CwQQO2BJemq///YkUKIBK03qB85bvXs1a2svdoS
	 vKri7KeubOy8aW/EVxhBWB0qqm3NTG5tc2mbKxJ/uM73ffoJU158RDuVKg7tPrZUUkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+B/blQ3axJED9TliIdNB7PGbTSItqF6tTfo35ecxHb0=;
	b=eWbAAIeb8idyoAb/vViq+EGpJfqEGB6iIw2YgV+ng5vwbct+fzojtwuHbRqmUX0/yPNM
	 WBF5WuvIXAxGMHBLN7y1QqZlxpR8+ymlcbUnjIytIpsnDuadeyccgEc7X83cKY8j5f7t/
	 frTFKvX95J+UCUkXz4Fxh+L3rLxCZJcKlmVQELsAfLNo4xK5tzxeA/NvyLgZC4r3ildjs
	 9iEGjX/pZZ27kVrO/QWuup7010jEULTpBCflBk8Y0xxWbvyyFcrs7rjNFDkno6fajZuem
	 jS5rPYvojbtHnx70fGtkQ3f8e+xXRb+ha1uXijC36l0NN5OaQBfsbY+lqXV+0kw+YNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6CNfS8I;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CD9606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 08:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6CNfS8I
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so19204315e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 00:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756767; x=1798361567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+B/blQ3axJED9TliIdNB7PGbTSItqF6tTfo35ecxHb0=;
        b=A6CNfS8IcJAXjfBYsZgH/lakuH0LbSm12gRPeQcHuH6XnUkR1Bw8qViwb4oQ08JhtG
         lz5BSTL3cUkiXXIMdfApZjb6qfgxSTFIToc9oMGWyQY6fOYulshoI7UFoRKaLBxonsko
         +h8Uc8dd7Ro7ZXPIdxBR7KmqIWPwLLRwALNmCbvxUvHwmtFcyh8WcAyNZ9N4jRZC6dlD
         MB/SLKYFwJ6omC0eJ6fD49Hl2xqFVjWoupWf2xOfICTo3uDrkDFI72aX8Ck6vWj/ebo5
         ZYAUGolmopS5MIh11saqmaPI/PkGfYAbEZZewlLLUCJPyzLa5bHzX8V5GVMeiwfZcd1T
         FMDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756767; x=1798361567;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+B/blQ3axJED9TliIdNB7PGbTSItqF6tTfo35ecxHb0=;
        b=H0F45HdMs+mM+BDsuq1pS6B7UmNwnr9SOzRWE7olG2izLkdQ5rk3CqX7XrdP18DODf
         WcQjQ8BAMXHHJCtfxqlnWnBUImeAb7BuLeg5QozgJgtPNQxvBPXAGEbQauTKF9pjylCC
         NmdzSav3VOWaZuCuTc8VnBbARxB85H/yAL3Gx/LKPg7S/Dd/7dFcjNJiKboS3dWecFm+
         pEydltfYoiBgIyz7Awu99zQENNW4W2OqrGiifvsnj3AQ+iXOOtC7z3VlvvRPUht2HUAv
         kkWAGsmmtSUSgvHGSWymJ6jLpp0bX+rFhBjw5fc9R6F1UnXQlR2rG/oIZ7dNnldsQ2fd
         zHzg==
X-Gm-Message-State: AB4q+uEuyV4K306fbpsw2NYYv795xiJukNNOAkYwb0QZ2zR8N6CwzVy/
	1Y/K0rXP0LkBWyLHPOLgxxFIJhixzOyXnOqq7/CwjGDcyOa63TG2NFqMYaYIGw==
X-Gm-Gg: AZFdTZepGqk9d+cJmVtV7G8Am+qnRllljQHzVAQOtfPYeq7j/PDlAohUKU15ZkkE/xB
	eiao6MjBPT7ef7U7r8YbsWeF7Gc3BCygbJalFba7hKFQl4a8mD5Y6VPFBq868MNUGwycSNERI2+
	t+ris/8JeiwRfQWJFIZYjUTiq3S52QJ3ZUOgOFHtN6/WmE7XRAITGBlR5fIBWbg0kYY96sfFQct
	LI/wXYTn+dudvJT+xSXQY3Oq31xo87oWAjF0soIClpXriP/w3enfrFHuUAJUQIiCxTNW6zXZK1A
	5wEngY3sz9Eq3SH+JSk17092eQNXP+XzL7TwE7l8p6p17YFsPJZcuttKzTceP19LkrViGzoI+QD
	bfIFQsF71kC3edUe5e1nFZidIx3OVhHEJ3Js0DgUYHAZbUY80kBExWP/4a7LP7bXgfpttVPmDxC
	nbWVfaZaDNyjh8+qumGAAnvZWmX1aB4JlWjOGhM8QldVNHfiPIy45DT6Wk0wrylquvrUzNByq+C
	4iUPzr440ke5HrZ8BWL2CbLn7D4hiR/hQSiCHvYBMXS8iUtULAxJuHLi3WzL+sLTRgEEhc6ClLr
	EONSev9aPN9iBMhCgAM4XV7XRSz+2u8/5KTDVAVKSR+L6RQvl7RqaVvhytpeN68XBzfCEFPkJhW
	9Utf15wJwJKQtbkg341WKaBBe0rcIrYW/iTeHueP0/JDJU9jal5dVBSzgDGosx6nwVBPZtnpyu/
	XmO7pGPXiTQ5lO5KfndBYwiORshrVtyet5XSalXhULAjOhJhKHkJcXkd9WaZS5Xv2+D6/5nprLD
	hT7pT8dR7RHzUOTPFcJKqKq
X-Received: by 2002:a05:600c:83c7:b0:4bd:95ad:c44a with SMTP id 5b1f17b1804b1-4bdb256bc7amr69369235e9.5.1797756766817;
        Sun, 20 Dec 2026 00:52:46 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-dd42-3097-e84e-c465.ipv6.o2.cz. [2a00:1028:8388:a84e:dd42:3097:e84e:c465])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm7866729f8f.20.2026.12.20.00.52.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 00:52:46 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: rtw88: what do the AP_REQ_TXRPT counters count on 8822B?
Date: Sun, 20 Dec 2026 09:52:45 +0100
Message-ID: <20261220085245.4489-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hi Ping-Ke,

I am trying to report TX retries and failures in rtw88 from the
firmware counters that H2C 0x43 (AP_REQ_TXRPT) reads. It is for AP mode
on an RTL8812BU. Every 2 seconds the driver sends the request twice back
to back for two stations, first without and then with the retry flag,
like your vendor driver does for one station. C2H 0x04 answers the
first and C2H 0x0d the second. The current version is here, its commit
message was written before the measurements below:

https://github.com/BKPepe/linux/commit/24fcf395d8d1b0121575352a76524f52fe473634

Before I send it, I would like to ask about the counters.

What do they count? Your vendor driver prints ok + fail as
data_sent_cnt. On a test board with one or two busy clients, ok + fail
was 83 to 99 percent of the frames mac80211 sent. At home with five
clients and sparse pings it was only 22 to 67 percent of the pings the
clients answered, also for clients that answered each ping within about
2 ms. In the rounds where few frames were counted, the retries were
close to zero too. Does anything else in the firmware read or clear
these counters between two requests?

Does the firmware always answer 0x04 first and 0x0d right after it?
The patch relies on that, because 0x0d does not name the stations. Your
vendor driver also takes the station of 0x0d from the pending request.
In about 3000 answers I saw nothing else. Once the total in 0x0d was
one frame off from ok + fail in 0x04, and the next answer made up for
it.

The retry count is often higher than the total. Is it the number of
retransmissions?

Firmware 27.2 and 30.20 behaved the same way.

Thanks,
Josef
