Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640148;
	b=XzXVqtFIPf9u0XZi+HrY14EbZhrvf4bYMmbQHdajk+y/Swu+aiSVTQx42m3uWpeYGvuo
	 ZfulH+sRimgPd9Bks6JDGRpXX14w3eNJmNJMbjpJ1YjZpk8AZknTv/OjJWADG7DXB5gpu
	 SZ4oqroUPnoHcyNmTBMuOtfsvJusY+saJaU8/OKNcxjXiXQngiXKt6HgzwABg2d/eeaAi
	 87w9LhR2YA3Fam3F6n7YTkpt/m2I95kb0ScXt3186gfmLL3Rofb0bmwElnKWxcsbQFDEQ
	 /VB1XpaDxJbUqs/v/ooKTdvODfwRNFlQhd32ey70wx/Oq2oupYhVrW5fLWZxhy/2Gkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=dKMfmaftOoyedpNms6aeidcOrdXIstCZrI0fwCPrwao=;
	b=xZFc/mr0PjVMzz6kt7Whj+gPSG/fWNzKNQvR7+GBE6Of349BAhQy/ZAyFREo3w1VqMCB
	 RPHk49J32U16d9OigNyLatIbzI+sLqpEXt6g9emMTYl2Qt3wd9keYH44Crn6F7b5Wx3MP
	 4fPxrgRsqSfiblWj0fIqf8Ak/IiunIEs/rGHIESN/UOcJrwy1nR1mw+HbjaA/zWSfLjsb
	 tXX7fs8Odkxdh5pyz8uplRG0N6SckXFQ4G6OQTkkC21eXp1FbH0LjnAf5kFncO00NrXfI
	 5cWO1+cMG3fAIWahd41lj1Fsz8bMmp5G5NZlMHuezWlevcPhC5Ws0EbH2AeIsaj+viw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsNk2gsa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FC2606A335
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 14:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FC2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsNk2gsa
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56074c14164so84501811cf.0
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 06:15:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798640147; cv=none;
        d=google.com; s=arc-20260327;
        b=smwwriZOHTHk18BIhh8buIoB+t3tBzygBJSmkR09dEQCTkyP5oroDn43z+Dg9N9ixs
         KHPzCbzim9lwx9FB+NaXPVzC/46AOHLEmYbW6HxdQvb64n4kp5+DVsA4ujULd6lmPaj8
         De15Gkx9osPyjoa5ATrdpoFO5gQMjktnD8n21JxbwmSAQnC3LuiHJCNWCpwbEdsZUEey
         auAeSBVPmKuh+nAjIiMHfWIM1znIFRSAg+vPZMyMaxzhVFn82uJU71eiC6z9xv+m5c2l
         B8iEMRIG+VQiuRDDtotATMBKtazOVVUZr+La3ockw+SlqzrVvL0gMBwjDEze6pCB2C2l
         leTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=dKMfmaftOoyedpNms6aeidcOrdXIstCZrI0fwCPrwao=;
        fh=g4qIvl6/31HtnerxyVK37f4FNVcorEF6JuBH5wiMpis=;
        b=KUHKJnVQNsXGV4wz0jHv6AXu2BPRXhrm4XROSiMrnVFriaEB0JlRWJLAVJL+i6cg62
         GpitfztMvTZBFzw78xohbcNW2VVd663GiC8FCrX8xgny7gPM++Ak3GBRvi+Q3kUxp3DR
         Icqm+UvoL0GrTTtMeQPBOHbaWW5OQqEYD8HlJGlD0c8x6PIbqwMhTsVZLeVQFuhdEr2J
         F7Gh1LgjpAGxDI4PMaP+ojT0tIzDxx+XgoyCWlvdGlzY3MDul5OBak98bqprIDQb1XWi
         C/IblO0Npmzq2fCeXW3FZyt5iFyPQOWA5sN6pZa9d6vwgiwg+JkVPa7cQDNgvrWlcbVX
         c25A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640147; x=1799244947; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dKMfmaftOoyedpNms6aeidcOrdXIstCZrI0fwCPrwao=;
        b=EsNk2gsa9P3yZs3bvqrM2FKSsMxHiVjge6UeKx1ocMTE8wUvteXbUHUd+xXszxdS+6
         SQW9ljIlsvXvTSKW9j8V4G1QQfsh5iTLxoW0tTnZPCcxZ3BM4IphcjDdjaXriAMtWpGA
         c9il+BBBHLsgGEBhFp1mQ2UWxu2BEZavSEcJDj/3O7DLHNPym61BbKQo0yE87l4P0AJ+
         LNtD/YMw6ybJcNjLJfz8eFF3UwpykECooeMyGqm5OUcIo2bFz77rRhy3jZmpdENcWky9
         VTZ2ETzcT5FcqGbbqA8ejrShWoOWiUk8hmgJFiKY3WYvvKpiq1yZz6q6r4FVLgWbKoJA
         BDSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640147; x=1799244947;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dKMfmaftOoyedpNms6aeidcOrdXIstCZrI0fwCPrwao=;
        b=SlQXSgCP6yevQVe/igEsHfyeylBI761Uk3eeaCdoXcQNbtKd27d0w5u5j4eRmPVzWH
         9UiWUhEBrBkzTAstpOO1a4bdr0Nyf6hto8Ow4u4zolP9N6ygZUnJbeIvhJImOBXO8Vwj
         O9YA3c4w27qKVclmw7RwNId8XxGdGu8S/DCKuqAy8Qpweec/7TOxW0atoTmZF9pfCnIZ
         9XK6eiuMQ98XSSY7gC9GW+RJQEStf7+ziMpNd0Ml2W5daZqDxC6VBGRoy2dyAt28ojkP
         Y3aWzVmGOidhETWSS+G5c56aPUN/rMlqd/7zwmjNyA5Tv5347FxAO9Oh2O0fnFfhFWmj
         Ip/g==
X-Gm-Message-State: AB4q+uHao4lV0s9rVg7pmYjfJim9tu2LvGwItiIuYPtSSTQBa7pUU4db
	82e+Yfo8UBFmO9POJJPAM4lv3Blqh2v1pjux4M14yRhoIn9rwjP2W6S4QVAfiROPJPmhNUhSMDF
	df/IfvCq/+OQpwpkriw0fCmBI5L7nI/9xtu2n
X-Gm-Gg: AZFdTZcdNIF8cq2EDj+ZfK/P8GxaAYhAnPqr/C13SNA7diMAodzOHdJrXfacDJoRbl1
	oUQRr0s5mlJUoUL+rLM1foEK+TSWJMVKspwf45rs671RzwNlHIp/1yKzplLETKeEptOL7x/fjah
	JVdD938go7Jm1bb2IJZD3zRdTVj6nsPbyB6h4qneOATdBONiuyQU5k9+7qE3xMTpvKJ17MJg5PR
	LVx6MLh5J7wZSrIrbqwYW1B0pBkc8F/qgR6QphjM/IIASxTqInsHhL9rTAirMflZyU00Oo/95Ze
	JPVEL08dXZ30UTrlMsudyFJAegke+PeQ8nq7egatM2ovCm3Zaomtyj/XRDNMrXVdxWmiU6D+VEx
	Uf2s2pbKlunAH2KiVen2LJMo/SGurCmqop+voegOpOACpC4vrJaP5xJ30+6nScI4ZD9cVw9A48Z
	aWOERAiT92OTQ=
X-Received: by 2002:ac8:5a0d:0:b0:55e:d4f2:33fb with SMTP id
 d75a77b69052e-5608f4aa54amr445780121cf.75.1798640147156; Wed, 30 Dec 2026
 06:15:47 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Meindert Krook <meindertkrook@gmail.com>
Date: Wed, 30 Dec 2026 15:15:36 +0100
X-Gm-Features: Aa3M54oF-p0kUdpC4MvT06ngUAy64684VSYBbxONjFDssg0ep700IvpxJg0FV_c
Message-ID: <CALXJf4KM83xKcZ7TmXxS-SGDx2qEZf=2Crinq1N-oOM-70bmdA@mail.gmail.com>
Subject: [BUG] wifi: rtw89: 8852ce: RX data dropped during hw scan, wrong
 channel index on return to operating channel
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000000d4a530663da8b3c"

--0000000000000d4a530663da8b3c
Content-Type: text/plain; charset="UTF-8"

Hi,

On my Lenovo laptop with an RTL8852CE, all received traffic stops for about
4 seconds during every scan while connected. On my 80 MHz network this made
the wifi freeze every 5 minutes, because of background scans.

When the scan returns to the operating channel, B_CH_IDX_SEG0 in
R_MAC_PIN_SEL holds the index of the center channel (106) instead of the
primary channel (100). RX PPDU status copies it, so rx_status->freq becomes
5530 instead of 5500, and mac80211 drops the frames as RX_DROP_U_SPURIOUS.

Rewriting that index on return to the operating channel fixes it for me in
4 of 4 test scans. The change I tested is attached as fix.patch, and
bug-report.md has the versions, steps to reproduce and measurements.

To reproduce: ping the gateway every 20 ms on a link wider than 20 MHz and
run "nmcli dev wifi rescan". Replies stop until the scan ends.

Kernel: 7.4.0-6-cachyos (not tested on a mainline build)
Firmware: 0.27.138.3 (890306a3), also seen with 0.27.138.1 (3e6fe838)

I am not a kernel developer. The analysis and the patch were made with an AI
assistant (Claude), and I ran the tests on my own laptop. Please treat the
patch as a suggestion and not as a formal submission. I can't judge whether
this belongs in the driver or the firmware, but I am happy to test patches.

Thanks,
Meindert Krook

--0000000000000d4a530663da8b3c
Content-Type: text/x-patch; charset="US-ASCII"; name="fix.patch"
Content-Disposition: attachment; filename="fix.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mya7w3o30>
X-Attachment-Id: f_mya7w3o30

LS0tIGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS9tYWMuYworKysgYi9kcml2
ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L21hYy5jCkBAIC01Mzc4LDYgKzUzNzgsMTYg
QEAKIAkJaWYgKG9wX2NoYW4pIHsKIAkJCXJ0dzg5X2Fzc2lnbl9lbnRpdHlfY2hhbihydHdkZXYs
IHJ0d3ZpZl9saW5rLT5jaGFuY3R4X2lkeCwgb3BfY2hhbik7CiAJCQlydHc4OV9tYWNfZW5hYmxl
X2Fwc19iY25fYnlfY2hhbihydHdkZXYsIG9wX2NoYW4sIHRydWUpOworCQkJLyogT24gcmV0dXJu
IHRvIHRoZSBvcGVyYXRpbmcgY2hhbm5lbCwgUlRMODg1MkMgZmlybXdhcmUgc2V0cworCQkJICog
dGhlIGluZGV4IG9mIHRoZSBjZW50ZXIgY2hhbm5lbCwgbm90IHRoZSBwcmltYXJ5IG9uZS4gUlgg
UFBEVQorCQkJICogc3RhdHVzIGNvcGllcyBpdCwgYW5kIG1hYzgwMjExIGRyb3BzIGZyYW1lcyB3
aXRoIHRoYXQgZnJlcS4KKwkJCSAqLworCQkJaWYgKHJ0d2Rldi0+Y2hpcC0+Y2hpcF9pZCA9PSBS
VEw4ODUyQykKKwkJCQlydHc4OV9waHlfd3JpdGUzMl9pZHgocnR3ZGV2LCBSX01BQ19QSU5fU0VM
LCBCX0NIX0lEWF9TRUcwLAorCQkJCQkJICAgICAgcnR3ODlfZW5jb2RlX2NoYW5faWR4KHJ0d2Rl
diwKKwkJCQkJCQkJCSAgICBvcF9jaGFuLT5wcmltYXJ5X2NoYW5uZWwsCisJCQkJCQkJCQkgICAg
b3BfY2hhbi0+YmFuZF90eXBlKSwKKwkJCQkJCSAgICAgIHJ0d3ZpZl9saW5rLT5waHlfaWR4KTsK
IAkJCWllZWU4MDIxMV93YWtlX3F1ZXVlcyhydHdkZXYtPmh3KTsKIAkJfSBlbHNlIHsKIAkJCXJ0
dzg5X2NoYW5fY3JlYXRlKCZuZXcsIGNoYW4sIGNoYW4sIGJhbmQsCg==
--0000000000000d4a530663da8b3c--
