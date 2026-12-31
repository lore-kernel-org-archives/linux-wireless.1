Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748983;
	b=PSCXTo74WDU2JYhgXa9kUbkczeKNp6u89XEH4phajcbbG23ihhoP4uBAMMFGH2YgsRL2
	 cq6rpvDvQd0bo31IWMY+DDayGUtqfAAfCtGs45Epkbo5KI/ioNPYZQXk5/6fVAO3TbUhO
	 xjYjyy4Yk/gN3AWxp10dNmXGyj/+vOayQzalAiBy7u8eNg8lXzpJdEhkNpekr/X8hmR/X
	 JPO05odjJfnIOkjv8qwxVpoOvCspyGxYBRAIw64/69sbmZ4E1ZFhBJQ1HWHWeR6PAEeLl
	 VFb5jBNaFdHkB2d8LHl3HTtyjXxtK+BPBS9xkQiGs+h9KCjMyUeQECvrCbr4nttIqsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=koFHsz4mhBau9LcCeJ8kI1VgV1bXYYkiGWaP9dgv3dc=;
	b=SheCO2Sz2uY3Fg7SY9KL6O5VoQhtnQzhV4agTxpL6hnDbaWsKiAvqGQqP/j3kX1UjEuj
	 7K9Zj2Ibkc3DGOMH/BCeJtg25FQ/Q+B89uN6UVLCMiu+wxJ5FP1L1j4C61SOyds1kLVvY
	 KIkvaUmXRADk8vN4daA2WYQUj2MRu5QNZCYZsriOU4eva4O64AKGVAl67D2SLmLeGIlHP
	 t9dJGq7g/00X/c37vcNg9v3DdjlUXj9NKCtERpH/sdkV7R9YWjGk4CcUtDbKCIpL1SEne
	 eYTQFmDnAkjrlRi7BYgz8lArJ/PzsMVLdPjMC0fqu/M19J2sl3S954lPNUg/9y65+Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EPtKpe/Q";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E49C606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 20:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E49C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPtKpe/Q
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf1681so11186677c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 12:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748983; x=1799353783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=koFHsz4mhBau9LcCeJ8kI1VgV1bXYYkiGWaP9dgv3dc=;
        b=EPtKpe/Qrs0Z/tKe//rNmkSwP9S8G2e/xV4RI1lsd6vu/ADuiKkk+fazN+DxAtgbvn
         r7HYgxg2HAMosASQD+uuXcvEyIWp85tM4yz0UD0wREDKoOvlZvrTpofUR9m83rkLYTRn
         YfnSPMKxndd85bW0LzuvY9JjtVv7J8MHojilQ0ArAe5R0x0bFo0ATWb460nkDPoq9Evl
         6NHB2IaOlPG2aYLYlTfo05mqjFLlfvIeqSGoF5ha0+C4l65F0ZSPAa8qVKDs+11VJHjW
         2Oy7ZzFJ5s7SDiFNDe/c+likzmZ2+6mQt3e14RhPwck8gY1rFAo9BmCJi60mccRZMPJD
         lpGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748983; x=1799353783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=koFHsz4mhBau9LcCeJ8kI1VgV1bXYYkiGWaP9dgv3dc=;
        b=FQx4J1LTFEBaQSSVSFT+VTgDE4nvP30Of85ATcULgBuWeI1aBPRJ0F4IRjzKJACidm
         ODKnPRiS8mAs9Xg6YCldHJIzxqZjhGQ/yOVnSP/o2M8ZVQR8CVE2Cb7KjqEmWXq37ELo
         pnOZnaXU1bdTmExZaIdFomZGkqIHrKTyzwi9bU4ptwNMUXCrhbU5nVzw7BfdWxK2uFgN
         aaDwpRj5Xh7pbctb1Pxabk7avC4w2Uzkzby8exAu1VZf0h3MKZRWZC4pFATqeoVHejGn
         zQLw0hh/KznYfN6DOtAcgMuCX9dCfT+8kVXMm4dALNtW5eu9aMniMxzBqPxWmIlmKeMI
         A+rQ==
X-Gm-Message-State: AB4q+uGQroIhnzOhnxfZkMvyktGMTu1nVDX7WAHkbcyKqF/T1SVJ0Xxp
	tmBPBS8hr6v68OKn48n7K+8qNiaiIoaa8nO+aJ5LgOsU73qLxXgPQxt2
X-Gm-Gg: AZFdTZeU3OgkGoRiisiHrY75ZFMznqIIGDWbmlNvQexxkWOmikdspwSG1yGVb0FvwZp
	GMo2vH+Y3afOBGwal+JXuvBPKJ/EZAFu1zQaa74VvjqofX2b+E2Z541RyBZMU5SAiuHD9Plr/Io
	DrmC7oozLC3l0DKfOUd/2vvOgzw+hoJg4D/hbJW2hhH03+3poNIFV0qT9YMtUM5v4RQQdRgpIuZ
	7YCJsTdFJdFkv79/8BSvnfMo1uvgMl3Ellp1DGF5CgojzTpos0L18iicP/mTmrRrfWq+CTCdUEt
	oIV7Zymm+hNDL+ryOWcGICIFY4jGdAt2y+GuoH7+CvtMYgKk+hlfDt2hz2jcVUZh3/S9YKa78QJ
	963vvBywvCPM2KPbbvBNCiWDkX31uH+4CVV0sanics7cjjdjZ7mXQAeTgiPZGtzomfbnS/SPws1
	w8x22cOMzl00ZOeHBYYxI/rOgW/NRwms/Yn5DTPMQhb6vjNTOFWTvTbIe3arZpwoXml4UGEOjCt
	bGKT3KuqYKX2OnCdVWk7SVYGwHyNp7N5X9LfMbXLfPwPuyhQBPevymMSLAf7hASQ9JgCrbCGa2p
	27MTQo5EziDtxM63ugHmyISvI/XS5mahHmo=
X-Received: by 2002:a05:7022:e887:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1c9b98bdc98mr37841345c88.25.1798748982615;
        Thu, 31 Dec 2026 12:29:42 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm106315995c88.3.2026.12.31.12.29.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:42 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: iwlwifi: mei: unregister debugfs before mutex
Date: Fri,  1 Jan 2027 04:29:38 +0800
Message-ID: <20261231202938.3226286-1-0xbeac@gmail.com>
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
Content-Transfer-Encoding: 8bit

iwl_mei_remove() calls iwl_mei_dbgfs_unregister() while holding
iwl_mei_mutex.  debugfs_remove_recursive() waits for active debugfs file
references, while the req_ownership debugfs write callback takes
iwl_mei_mutex in iwl_mei_get_ownership(), producing an AB-BA deadlock
between removal and an active debugfs writer.

Unregister the debugfs files before taking iwl_mei_mutex in
iwl_mei_remove(), so any active writer can finish and drop its debugfs
reference before the removal path acquires the mutex.

Fixes: 4ea7da5fad43 ("iwlwifi: mei: add debugfs hooks")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wireless/intel/iwlwifi/mei/main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mei/main.c b/drivers/net/wireless/intel/iwlwifi/mei/main.c
index b01c51b..caeb96a 100644
--- a/drivers/net/wireless/intel/iwlwifi/mei/main.c
+++ b/drivers/net/wireless/intel/iwlwifi/mei/main.c
@@ -2065,6 +2065,12 @@ static void iwl_mei_remove(struct mei_cl_device *cldev)
 	struct iwl_mei *mei = mei_cldev_get_drvdata(cldev);
 	int i;
 
+	/* Remove debugfs files without holding iwl_mei_mutex: an active
+	 * debugfs writer may take iwl_mei_mutex inside its callback, so
+	 * removing the files under the mutex can deadlock with that writer.
+	 */
+	iwl_mei_dbgfs_unregister(mei);
+
 	/*
 	 * We are being removed while the bus is active, it means we are
 	 * going to suspend/ shutdown, so the NIC will disappear.
@@ -2187,8 +2193,6 @@ static void iwl_mei_remove(struct mei_cl_device *cldev)
 
 	iwl_mei_free_shared_mem(cldev);
 
-	iwl_mei_dbgfs_unregister(mei);
-
 	mei_cldev_set_drvdata(cldev, NULL);
 
 	kfree(mei->nvm);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

