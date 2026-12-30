Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635215;
	b=IZcaV97vrxbuOnGBYRvidfDc3CbMv9Gma/rl+TuWis5oC8l/IfZ15StH64aGaTCIKHnY
	 IeEQ8/Qx0Y+uTMNQV1EENfIk3s/6Gv/RZnQH2eVfdi8yz8+7Hu6oqNh1ud+Zqw0RxU0Xy
	 zx32BewWLGOGDHuVWS10xf/fokW4kLef0eDzCqgHz0uEOk0CILBWT8MWEdzdb9VVfKlWm
	 n5Np6WUDlxuBzxhYrZ12pumyrUUCrAImXYMZBMXO5KDLT6XSiLUuFrzuIr2rFStFvgHuK
	 IM3oLhtQ9ti/tHSEXxWW3/1jkbYvWuDsoLRiifKo13FrEYzlOggwnLWwD2KW1LUVi1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=IH7ETFC0FkB+R6lBtiKAtnEHpRCwALRpjze4iEUsS9M=;
	b=jkOGSXWMU73Gq+y+5dE+FSrRzrI2unoQtOxUZODxkZRzFG2SaR9YPmagRimbuXsTJqVc
	 6oR4XKFdUMpQgvtxr06gNxW598e16xP53SNf4jbkAXb59XxsHa1Pw0Hni8RFKrmGgxr4o
	 ZeY1SKjNxH66ilQN7bEbrSVe2DjOKfE8lr6e4sbamHvKRmIwONcodfz3PTtw5ElbdfTtW
	 1SFaF0LDH678LfddvY0qlFQfZNZH2LMvHie7sMW2JhdoM9821x47hB7hReT2plDHa2ccb
	 9VwhQqbVIwTeqp8LutzGYFthQNBhdadrchGZO5Ilcjo6Y8ipt6i1at/baiXuCr9EwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GcHtkr8q;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1649E606A682
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 12:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1649E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GcHtkr8q
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so1496532f8f.2
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 04:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635213; x=1799240013; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IH7ETFC0FkB+R6lBtiKAtnEHpRCwALRpjze4iEUsS9M=;
        b=GcHtkr8qR4C/Ho9RGTKmXOESd3WiReVcDkPpTI+6Af9yeKhhPZTdqrn9MYo/ZWPil4
         pXx9iKD4hKhIMyZ4LS4JIi31yxsVE/fHdzb1szAD0QObeLP8alm/ewc2kGd9xI50Ln61
         ZzYHtAamCDnEYgzbtSpWoqqFmPVkUQLgwwlw+zDC+U022Q0hLvszqHDDjRPKFCz2dXvh
         5wP5mw7svoxQElpyaWc179KND4kvduCHAgGl3SF6Pnl3dnhuh+1OlBsGoopTxyqFzo5p
         JoKRf4OpMw4qdEX1fvX6nNfIFKHe5Q/FMz0vRXCz/+G9k2aSHde8vGYmya5ZhsZpH/5i
         1lKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635213; x=1799240013;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IH7ETFC0FkB+R6lBtiKAtnEHpRCwALRpjze4iEUsS9M=;
        b=QRWMWjtLaLLaQ9Jm0wQWGpvUc9vS9oD5Yd3d/v8DRZSv/x2reESRgZayvTt2RqYlKF
         P6IN5ggNvRhD500yEwmcr8Im4uxdvaiNa07imtEE1O1Hh1UtwarzaihPVG0pmg1PX6x+
         tb5H2A+nawD0Yd9RQIRLILGVoES+1kdvH09VZEetVi4Wt+FhxCjuHW99sfOzQZprjWo2
         IOksPzpoTHUxmI9xUY7OSwLaN1ERMe5ZgtBExr5LC+P/PVJBseFAXGE/MB0l2QP4whxZ
         qtzCmh1of2nKSA2WdBjkaG/fiAiat4BaDCXml3+fmcDaHo1vLkzDK3xEJ0vw6unMajah
         L6BQ==
X-Forwarded-Encrypted: i=1; AL+hErEmkFO/oFAc9BUKfwn/huz5m+H9IeJOrtJYSFu4rknoqOyYk4PMx7MyzBYdbhLIMIoe1s/5+3K4aVh1sR9txA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxgFjzrep2cZ/QQQ/gnAgFnZVhWzwJfWKWDoiWZzxRlI72UCW6
	Hr7tAlOzA75Yctn49wWYTU2uqqxZz6bGTLPvytaznjZo/NyZzS3pXia6pzm95l0IbEzyoviKZ/B
	gs0M5OdY=
X-Gm-Gg: AZFdTZdiAzOqB7V5zBjQoLmycziyrZuS5ugpyTgG5gcjJNeLHX10EF1jjg0bSsU1N5z
	hoWr/hvTHKk6aNvVZ9VFjq+BLzXs9betWDYjrBw4NsPq7WEQGlF+uzLwkLZ4Oh/Bmf39qa/0+Y4
	4nI73AElyQ5YmaL/jhya6ATpQIDhYno9NYCwGVzHyxRGG1ckpQY3q2ovbi4GdJYw4IqV5B6GHRv
	oyvB3TX5mCJXzHSPMhfL98o049Mk8dDua7VXhPLHJThRz6loOVficFMn5/zWv0t560SL6wP/X9C
	6l9h+1RKdnYI2XFlIcPQMshBH4Vzxgz5JcrMM3x885hN8z+vHY4H9xbZVcKHfuPE93tvQxr2cOE
	5OnFVcJLb/xaTbaTvgodnDl9GIEr0Q/8aZS56gItt0L2B6K/9ofDrW+nvS8EA6pQKb3FVeaX4YI
	KIsufk33pf2w2PAmYHkBUtkNQAB1CqSGg0pm48fY9ylN5PElfAJlhP0U0luwVU+BMQtrKghYUty
	xG6wSax+hbIuEmLrZegxc/kpnr+tSI/lMJe38ftc8XekmEQ+BFMxXz2RLsGcgQTd6tj6mnlivuc
	9oaO6L0YUkYAgzW8jykLOCx39Fkx9JR6W9ottKEIWdjHgDhwYYPZyVyoS1c5BQ==
X-Received: by 2002:a05:6000:2281:b0:4ef:129f:c10b with SMTP id ffacd0b85a97d-4effe7bd206mr41116840f8f.39.1798635213326;
        Wed, 30 Dec 2026 04:53:33 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1718a4862sm10376595f8f.46.2026.12.30.04.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:53:32 -0800 (PST)
Date: Wed, 30 Dec 2026 15:53:29 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Sarika Sharma <quic_sarishar@quicinc.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org
Subject: [bug report] wifi: cfg80211: add statistics for providing overview
 for MLO station
Message-ID: <azT-yVJQmx8a5sXY@stanley.mountain>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello Sarika Sharma,

Commit 2d226d41db4b ("wifi: cfg80211: add statistics for providing
overview for MLO station") from May 28, 2025 (linux-next), leads to
the following Smatch static checker warning:

	net/wireless/nl80211.c:8827 cfg80211_sta_set_mld_sinfo()
	error: uninitialized symbol 'link_inactive_time'.

net/wireless/nl80211.c
    8717 static void cfg80211_sta_set_mld_sinfo(struct station_info *sinfo)
    8718 {
    8719 	struct link_station_info *link_sinfo;
    8720 	int link_id, init = 0;
    8721 	u32 link_inactive_time;
    ...
    8819 		}
    8820 
    8821 		/* Update MLO inactive_time, bss_param based on least
    8822 		 * value for corresponding field of link.
    8823 		 */
    8824 		if ((link_sinfo->filled &
    8825 		     BIT_ULL(NL80211_STA_INFO_INACTIVE_TIME)) &&
    8826 		    (!init ||
--> 8827 		     link_inactive_time > link_sinfo->inactive_time)) {

init is incremented at the end of every loop iteration (line 8877),
not only when link_inactive_time is set.  So if the first link doesn't
have NL80211_STA_INFO_INACTIVE_TIME filled, then on the second link
link_inactive_time is used without being initialized.  The same at
lines 8849, 8856, 8864 and 8872.

    8828 			link_inactive_time = link_sinfo->inactive_time;
    8829 			sinfo->inactive_time = link_sinfo->inactive_time;
    8830 			sinfo->filled |= NL80211_STA_INFO_INACTIVE_TIME;

Also this is missing a BIT_ULL().  NL80211_STA_INFO_INACTIVE_TIME is 1,
so this sets the __NL80211_STA_INFO_INVALID bit.

    8831 		}
    8832 
    8833 		if (link_sinfo->filled & BIT_ULL(NL80211_STA_INFO_BSS_PARAM) &&
    8834 		    (!init ||
    8835 		     sinfo->bss_param.dtim_period >
    8836 		      link_sinfo->bss_param.dtim_period)) {
    8837 			sinfo->bss_param.dtim_period =
    8838 				link_sinfo->bss_param.dtim_period;
    8839 			sinfo->filled |= NL80211_STA_BSS_PARAM_DTIM_PERIOD;
    8840 			sinfo->bss_param.beacon_interval =
    8841 				link_sinfo->bss_param.beacon_interval;
    8842 			sinfo->filled |= NL80211_STA_BSS_PARAM_BEACON_INTERVAL;

The NL80211_STA_BSS_PARAM_ values are attribute numbers for the nested
bss_param attribute, not NL80211_STA_INFO_ bits, so these two lines set
unrelated bits in sinfo->filled.  I think the intent was
BIT_ULL(NL80211_STA_INFO_BSS_PARAM).

    8843 		}
    8844 
    8845 		/* Update MLO rates as per last updated link rate */
    8846 		if ((link_sinfo->filled &
    8847 		     BIT_ULL(NL80211_STA_INFO_TX_BITRATE)) &&
    8848 		    (!init ||
    8849 		     link_inactive_time > link_sinfo->inactive_time)) {
    8850 			sinfo->txrate = link_sinfo->txrate;
    8851 			sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_BITRATE);
    8852 		}
    8853 		if ((link_sinfo->filled &

regards,
dan carpenter
