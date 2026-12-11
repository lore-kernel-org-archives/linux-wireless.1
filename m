Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993547;
	b=t71ro0dwpkraVunJhgIeMdLpEJKvTap5FHNztqRMqJn8N0ZMsqWZbM3BizlzhZHZZuiY
	 hxAnjvReq1en4od7MvdwwfVnAd3MsL4eh2J/MX+mfATLAMxzQjb2uWH+RNzE+88e/eHRm
	 6NCQkwh6AkuDmdP9/XuHcVe4T31UuMMOqlo+MvarUuMMKZ7nznwBh11TyEkiwGk63oHSV
	 ND/NjsHnwwbB1oPTKPZKLWn2HHufUp1IKIS6NNIyBTAlwWbr969/H9luypDPZag3mFQty
	 1ddLcfAoADM352R9fksJaoy+JoXbqG3B5mkMaswfo7fX8xrjmhPxYOgQT/F+sYgcPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6ZSelyW/QrGgWCP656XkJkY9ZZTQdwxMriylLASoqYY=;
	b=sWAf1LeM6r9h077DpZO1e6YLOkkZqPltqFjul9xyIV1+IzyF2hwJ+ir0txBwFDrI7i4v
	 dhuAywSFf9s5ZYTPGD+Ax0JICRUhZbeginWxieOamgAM1PRJm+ZWToovUz/rdUeXIAtjV
	 GUTeToorKFcOqvaJrWHQ3fQtwggmVKJJ516hmLpOs68Ut7S2GiX3i5CY6t0u4q+Hts1aK
	 csCvCl/WKHbnYrhYKVDQ24AtGgqLI7NIgI0XV/j51hQyMaZ0pPn9XzUJni5PGmBxfqCoS
	 4rAnNVHq9cnMJhO0j2RKN24pAwJNHtXNlF/z6Mw5NAor04zp/7Nqld5CI1AWwWP+XVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nln8OgU+;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A251606A327
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 12:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A251606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nln8OgU+
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so1823578eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 04:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993546; x=1797598346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ZSelyW/QrGgWCP656XkJkY9ZZTQdwxMriylLASoqYY=;
        b=Nln8OgU+A04oFQVKpXP4qlqClrWtxO2M/EDFWxxKFaLIwNUWH+9uDsf+mTgeQrC8Cr
         ac720NncE0visQuIzS6meRhZe9sgN1nPB3B11iF8p9bjC5tXgxfBmw63LGvyyQvYdRUQ
         FRQNBDTnNs5Z+KXacdrBfRtCjWy+F8HCIU+F2Yeu68H2YR8YzEHR2ho4ieHoLLvRxIHQ
         4hnE+HwpKlUusQpOlacvWZXBILNZAVlPNNgJ0ua36v72cLNLbdDAuAOAiVLtTJnhyIea
         Cg7aLM3YaWkGKoOSXpTuNhXZ2Pw6kjPEZa6/3snIBfugX0M3lTHW3IatyYUGku3Q+sqJ
         JpUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993546; x=1797598346;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ZSelyW/QrGgWCP656XkJkY9ZZTQdwxMriylLASoqYY=;
        b=tZwOxs4OuNaV70wM6Y7XCDOp9yOfBkgEPI3AoW18lSP9oUmZG2rX88zUqTJOwvAvq4
         DasddmeX55/pLgUu/tDXCd98IROZX7Ld/b0Xnr+Av34uBQGEUnR6TTXk+GHjMh7Z9v+r
         IbUEL6LEbxxZ6gecitnD3/phD9KiiXj1+nx0ijfI+eVs9PXtYVGFOGoiSn9H/Ax9Ef04
         4OStUu1JN4JNFKBvDKM03h4sUU0xybhgv6cDlT8UsEKsA4tJZUiWClQ2zF3gIeQQmRlq
         iwLzQOlDeZSmH5Ppn/tGSYYPQMLDbFIbJD/1jqFRO+H7SCXv9A10v3OX9MJ0jy7FE1dQ
         QOMw==
X-Gm-Message-State: AB4q+uEEejvTuonjcWqLf2ySAJKcqpaearZfrWv26/cdJ9ZLmbgpy2mP
	cd29JL0jmQv8TPvFozAz712FzVkw8IO44rRi5rBxhePntxUHKhu+nsHIuCZwXC6MQzc=
X-Gm-Gg: AZFdTZcfhvipnHKKb+pCOJQzfVV6SyxH4YKZ48PJ+sMpR0GnJGyoAmo020lDX9vbB5r
	A54ESRZ8IBjRM25R3A5QSMv8rDkX/8dpUNnPeR/PC1KEzm/soBhS0VrjKOqaxvwaCH1XeRl839x
	WpPXsbNmFrvtuoAobtz+786cxKhgOzfzNgdXOS7jZ5ndeYIHRJd8XL12OW7RClkhpEu43jFeBA0
	/kOA2YRW+QA+oYh2l0t5Xb+wDrBYzWjlHuTa0VvREgv64/TvoOZ24gQMdZPCGZqcExKfzotn6ws
	wI0AV2q6AE/Q5aaZPd4/92WXNaBLVi1SbyzL0fd/3tIZRJZefbNUFz4dYYIYWf58RU4JN1cRUvi
	07AhyakvC8eRC7gC1CuVCRTreElsWyw9HNn6pgPbrmD96Lm9HVr1zCmg/heM6F75A9dAUIIqyZG
	KKvdRUEpUlo4MFLL2MhX49My+AnqDizGvCJa7ECSPQqAyK5Xv4aLSUeQPQjlU2CE61nboSHTwKS
	D5iVnbxG9/vbzgkbH7oQphIysHiH6K3sK6juTg5Lj/uxR1KwNqDI9m4a+q8Yspxk7sUDgQKr8xW
	lDipVjrbIhz9s4Nm/46KKtRs9w9P2UuDug6sK2RNJb30in9cPxuJmEZGq/am0oYEmh6mGLFlrDH
	kklvtn/PnADCO+J4r/txWDvc=
X-Received: by 2002:a05:7301:580b:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389e368c136mr2724362eec.41.1796993545411;
        Fri, 11 Dec 2026 04:52:25 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f760asm5460095eec.29.2026.12.11.04.52.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 04:52:24 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: jjohnson@kernel.org,
	Joas Antonio dos Santos <joasantonio108@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: wil6210: validate TID from extended CID/TID events
Date: Fri, 11 Dec 2026 09:52:21 -0300
Message-Id: <20261211125221.14077-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Since firmware with more than 8 stations is supported, ADDBA request and
DELBA events may carry the CID and TID in separate u8 fields
(CIDXTID_EXTENDED_CID_TID) instead of the packed 4+4 bit cidxtid. The CID
is checked against max_assoc_sta, but the TID is used as is to index
sta->tid_rx[WIL_STA_TID_NUM]:

  wmi_evt_delba():
	r = sta->tid_rx[tid];
	sta->tid_rx[tid] = NULL;
	wil_tid_ampdu_rx_free(wil, r);

  wil_addba_rx_request():
	wil_tid_ampdu_rx_free(wil, sta->tid_rx[tid]);
	sta->tid_rx[tid] = r;

A TID of 16 or more makes these read a pointer from past the array (into
the following wil_sta_info fields or the next station), free it, and
then store NULL or a newly allocated reorder buffer there. A malfunctioning
or malicious firmware can thus corrupt memory and free an arbitrary
pointer.

Reject TIDs outside the tid_rx array in both paths.

Fixes: bf0353a67491 ("wil6210: support up to 20 stations in AP mode")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---
 drivers/net/wireless/ath/wil6210/rx_reorder.c | 6 ++++++
 drivers/net/wireless/ath/wil6210/wmi.c        | 5 +++++
 2 files changed, 11 insertions(+)

diff --git a/drivers/net/wireless/ath/wil6210/rx_reorder.c b/drivers/net/wireless/ath/wil6210/rx_reorder.c
index 5841098ff8f98..963aeb14c975c 100644
--- a/drivers/net/wireless/ath/wil6210/rx_reorder.c
+++ b/drivers/net/wireless/ath/wil6210/rx_reorder.c
@@ -329,6 +329,12 @@ __acquires(&sta->tid_rx_lock) __releases(&sta->tid_rx_lock)
 		goto out;
 	}
 
+	if (tid >= WIL_STA_TID_NUM) {
+		wil_err(wil, "BACK: invalid TID %d\n", tid);
+		rc = -EINVAL;
+		goto out;
+	}
+
 	sta = &wil->sta[cid];
 	if (sta->status != wil_sta_connected) {
 		wil_err(wil, "BACK: CID %d not connected\n", cid);
diff --git a/drivers/net/wireless/ath/wil6210/wmi.c b/drivers/net/wireless/ath/wil6210/wmi.c
index 479b2418ca340..43c3970787dc1 100644
--- a/drivers/net/wireless/ath/wil6210/wmi.c
+++ b/drivers/net/wireless/ath/wil6210/wmi.c
@@ -1335,6 +1335,11 @@ __acquires(&sta->tid_rx_lock) __releases(&sta->tid_rx_lock)
 		return;
 	}
 
+	if (tid >= WIL_STA_TID_NUM) {
+		wil_err(wil, "DELBA: Invalid TID %d\n", tid);
+		return;
+	}
+
 	wil_dbg_wmi(wil, "DELBA MID %d CID %d TID %d from %s reason %d\n",
 		    vif->mid, cid, tid,
 		    evt->from_initiator ? "originator" : "recipient",
-- 
2.39.5 (Apple Git-154)

