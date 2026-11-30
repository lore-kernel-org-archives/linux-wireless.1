Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999959;
	b=kYuKY4pHU3/kt7/IJsnYMJ3fAoxOLH0ftDYtl1qVDxZiFQpiIzV30ozaD19F34L0GCjo
	 EltD/kF9To9oRsYOgWVd1e5yd2Dx6xNK/aySXIOASBl1Ej4U2u2kXlZR1WvvAhAGxZ8Id
	 KC+G/9rj2AnY9Y0heHh74ctCSdI8oSHEUCEOo27vEH3pBSU6gK5X731H2kG3vTlS7JZY8
	 cK9IE8rwT7UJEPj7u4f96BZa9uoESPb60PwQy0kylT25/vMOhnphBJV++CBtGrR1erBNb
	 p0FIXkyIuzwCmB9aCie6lxksiIUvAkKP7DLwmpdeYoS79IwukOnAoM7+eCjwK4Ef4FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2eiL26S4EaDJ7/PMXQteEW5zd7IA/siKiMoKoyt5pKc=;
	b=V6eKo39I/uSNNQCxyT3L7p0XTde/K3ND0Oea1MkqDk+MLY2EYWP69mZhHbOvBAQVQs2g
	 1NJBkZDDn+qe7A+np1Be4kFmci1w6tkDn5DXwWesFp9hXNErNVekIqHEl5Zzx4FOn1cjp
	 QarC2H2uUPdyLMR/oUdce1uGRHiAIvTVsdzXgR+p7TLkXaECGpxzy45+7SToKfo5vnMfx
	 YHVEtJ9FaHGJpPfgHPJTko/jhJkxmU+VR373q9xUBfDhuYzyo1a5WM/j9rRevSXHXVDmP
	 BrAbJ8bdR8jqdg5hnQGs+Oet6+wf0Ltg+wI9EL9xLeekF0vd7/u02GWxCMskQbB6KKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LIa8pW1u;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC33606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 00:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC33606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LIa8pW1u
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so8505934f8f.1
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 16:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795999957; x=1796604757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2eiL26S4EaDJ7/PMXQteEW5zd7IA/siKiMoKoyt5pKc=;
        b=LIa8pW1u3pJVfIJgSZT+hrCNl4BKmzdx7qVJeCoivn+9Fp5hwW5c1yxQUYoLBFzo8w
         a/+hasYPA/F/6KMBoMbLO9WsJdmOouuGUkGC6SbhPfJvxgSylhA+ZO3TwzR7Gs1Y1JIF
         0+B77dbEA3qnNWgyDs9ZBCuP4nUmNgxJRw5zC2NcssxCBKj/g0FqS0XSso9QehneqLoG
         Kw/XUZhPkw/RpWmPFVe/ptF166pk5iNe9zqew7UTxZQVeXHBpMWtz/2CdAf2jorkjvR5
         kFG43VTmvqmHsx3rGQodFz3rfmk6jzsAbkmcJtWE+t9WgD9iiKcP4v8oIh4JTtXh2DS8
         BpPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999957; x=1796604757;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2eiL26S4EaDJ7/PMXQteEW5zd7IA/siKiMoKoyt5pKc=;
        b=pHxBCo1j58Wj3RbfOZpaN9Z/H/4gLPExDGEi4/LqCibtIqRrY55aFrs16JfgIwPpED
         NaXGdWF0XgyAZcdIO0xChWcmCU+utjnvZ5zQT0T4UPNZa1i72JZzalmHYINsGQ0p8SWO
         cCXlfUjKXSBh+nJ1fpfKy4SLpsYs1XWQvwDb0R7j4mDb9INUBb64QHlTTXHhfeFaYXup
         TLFIaO4X0+801TDZ/DeNMy/d5SMXI2z9DlSVKpbi5OGct/1qbUq8LCnPnVacu7EbHW1S
         r9MWa+f8e21a4lsxNxoWSAy4nJbyi812UaLsjKgckB4yuVYf144B+5S191QHb2aQCiF8
         Dseg==
X-Gm-Message-State: APuU4Z+Sj2RvN1EMvdHPpF5HYKHPtGNJN025RhWkgwCYNxBlXuzHCD0D
	164Oe/n6hrsXfyrOXcvU8ZWnAMUNuLgJdI0i4FWuRkn5QqKIdOqqX26hxQZ71k3C
X-Gm-Gg: AZFdTZeOADvtTp88sCjCUMCGW72yNPpoLM9eRby9P9ke3cy8Lll2W0YXcNIw7qw20m6
	8zh7mxqL2Yt8HOBaV9sKTlCzhXILM8UjtmK+lUGcFaae702mgvfj7tmiOZpDWJMyvD7iT39Tu4N
	c0+S0Vj0y7qoQqUW738v+JGlNwf9th7kQBFgVGb/rtSimK1DU+3H/kPcxHyQ+vPshYC4hvEo+Wu
	iTtEgf8iXN+lkU2ArqLWPg0slMhV/nf2oRAZYmEj7XnPwhstqfSBI4cnLKacI2mb4OjLr/Klnyf
	TX87e1vt0vQBnP3c7rem30V+y2bRxWRx33pwA/44Qn32AK5COCTxTxgvdIKJm0iAye3gQx3mbqF
	bQNjv1o8Sp6XWzsVAzbn0Kr93hMsDI6wAMM8PnwBod1OB108q7zfjsdLHrNBxCBU7S47LYy7qBZ
	gzHBI6eKcSy0vdjNTdpXiMGcxhzKy3N1GkWNpQXkJeL9ibGwnoH6sWg6Qlbw+YBiBkUDpYWnb7f
	5h2RZ0NpMWdC7DKXbSLXlBD4IuFkuvRUHHhJ3UB8qu6yfVYcYDRQiRPZD6rfBed8q54NncvXWeB
	nwYh6kujK5EJgFM5Cr9ecsQGzFW78VMDd2PH7w4Cf8EIb+hLI2GZJUdZ
X-Received: by 2002:a05:600c:4f50:b0:4a2:1612:637a with SMTP id 5b1f17b1804b1-4bb888063f3mr797253825e9.16.1795999956749;
        Sun, 29 Nov 2026 16:52:36 -0800 (PST)
Received: from localhost.localdomain ([89.36.2.203])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm401797265e9.3.2026.11.29.16.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:52:36 -0800 (PST)
From: =?UTF-8?q?Antonio=20Mart=C3=ADnez=20Ram=C3=ADrez?= <antoniomartinezramirez@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com
Subject: [RFC] wifi: rtlwifi: rtl8192ce: signal validity without PHY status
Date: Mon, 30 Nov 2026 01:52:08 +0100
Message-ID: <20261130005208.3375-1-antoniomartinezramirez@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Hi Ping-Ke and linux-wireless,

Would it be appropriate to extend Ho Jie Feng's RTL8192D change,
d25adca7a8d5 ("wifi: rtlwifi: rtl8192d: report no signal for frames
without PHY status") [1], to RTL8192CE with the two-line change below?

rtl92ce_rx_query_desc() skips the PHY translator when phystatus is
zero, but still assigns stats->recvsignalpower + 10 to
rx_status->signal. The PCI RX loop reuses stats across descriptors
while clearing rx_status for each one. As a result, the no-PHY path
can assign a seemingly valid signal using a zero or stale power value.

On 29 November 2026 I traced the original loaded driver on an RTL8192CE
(PCI 10ec:8178), Debian 13, kernel 7.2.2-antonio. Using an entry kprobe and a kretprobe, I captured one RX descriptor
with matching entry and return records:

  entry:  phystatus=0, recvsignalpower=0
  return: phystatus=0, recvsignalpower=0, signal=+10 dBm,
          RX_FLAG_NO_SIGNAL_VAL=0, return value=true

The capture stopped after 9.1348 seconds. Both probes recorded 65 hits
with zero missed; only one descriptor pair was recorded and analyzed.
Buffer-loss counters were zero. The probes were removed and the
preexisting BPF hook was preserved. Kernel pointers are omitted here.
PAGGR/FAGGR were both set; frame type and PPDU membership were not traced.

This confirms the behaviour observed in rtl92ce_rx_query_desc(),
but it does not establish delivery to mac80211 or an update to station
statistics. The proposed change has not been tested on hardware.
All eight rtl8192ce C files compiled and rtl8192ce.o linked with W=1
and no warnings against rtw-next ae6b9e98b904. This did not include a
final .ko/modpost build or any module installation or loading.

The proposal preserves the historical +10 assignment and marks the
value unavailable when PHY status is missing, following RTL8192D.
Does RTL8192CE have a hardware-specific rule that makes reuse valid,
or should NO_SIGNAL_VAL be set for every missing-PHY descriptor,
including management/control frames? If you think this approach is appropriate, would you recommend
preparing a follow-up patch against rtw or rtw-next?

AI assistance: ChatGPT (GPT-6.2) and OpenAI Codex (GPT-6.1 Sol)
assisted with reviewing the RX path, adapting the RTL8192D precedent,
preparing and analysing the temporary tracing script, and drafting this
RFC. The trace was performed on the original driver; the proposed change
has not been tested on hardware. This is a discussion RFC. I would only
submit a formal patch after my own review and with a Signed-off-by if I
can personally certify the DCO.

[1] https://lore.kernel.org/linux-wireless/20261120113116.153232-3-hjf3108@gmail.com/
    https://github.com/pkshih/rtw/commit/d25adca7a8d556f24816b67e6b8e5aab62e920de

---
Proposed minimal change for discussion:
 drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c
index 99472053ccff..005093cfb8d7 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c
@@ -331,6 +331,8 @@ bool rtl92ce_rx_query_desc(struct ieee80211_hw *hw,
 		_rtl92ce_translate_rx_signal_stuff(hw,
 						   skb, stats, pdesc,
 						   p_drvinfo);
+	} else {
+		rx_status->flag |= RX_FLAG_NO_SIGNAL_VAL;
 	}
 
 	/*rx_status->qual = stats->signal; */

base-commit: ae6b9e98b9045e47f609ec2a8197a3f3109627cb
