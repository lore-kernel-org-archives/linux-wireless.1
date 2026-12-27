Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411530;
	b=bPYtg9+V3+655wV/BT1PkHNsmg6Od7IF0lZMCZQFAGc6eoHQc0OlGwKzuxtCJzIwTAoz
	 hNlkvJILPswZbTdJPo48u54vBuu6jJKEehv6mVRRx41o/LGIRgR40vmef5En9gwm5bzmu
	 mzYC1sf2CJRNlqQUperwq+W3W36IDn3sfwSnGtjlGNmsI2QuNtAAGY+9dzd1jyqf76xzu
	 wXF1HuuFsrPGmbi0hKVOLbvN6ANg8NBfC3Ut0q7/YQaH77ibcUUYzsC07pKnpLl9JMJDF
	 Va4qm+DcXq8AK0O1ZLk19CzuRs0lXLb0mhHxRGsEBrDNUwOKwRxwCkWaxGrmUsByeTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Im/k47MdCBWgCKAl9XKGMdxSg6vVqiDuEZ/UgdXD8hI=;
	b=5nBIIATO2Wxj9aOUS0t67p2izN/i4PZtMDTobcCy3qgyBQ4mLCrrniOgbvBs/mTUhIOD
	 erXmrXOATmImZelzibo7YrDBfCKW1iIQmHdnJHSKbOcRkjSZnxJFLxbzlzGCeE5iiDsnQ
	 LqKqqyV0V8KlZLVYAaDW56tgrWU3LWuaXLbNTVRu2RtRvLzTlLN6auYLt2aoper++yRTw
	 NRidhf/pHRITe99C6Ik/urkK6as6JjM1sys5Iz396ySIv+W94FxAhlOhoaVx0YmqsyXDM
	 Ot6UVkut+sjZX7Tl1lUpqMSekRQfHdEvidCEJtEERZ32Ni1ZxLK8BXJRSfKkmiSxh5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU458Mf8;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEABD606A32A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 22:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEABD606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU458Mf8
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so32768535e9.3
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 14:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411528; x=1799016328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Im/k47MdCBWgCKAl9XKGMdxSg6vVqiDuEZ/UgdXD8hI=;
        b=BU458Mf8rTz1bSc0gQRMOQYLn5BedGCs0OXR8i+qXuZGeWB5TBr8LdBQixIyBHOcHH
         tuCdpZ46UytzhpbzkFesQIpLX8XT0zBH84BdPe0Pkdl9VAnpIw+KAIl1B6SP4bsz8vr/
         tQCt3+LD78sJMfoQxI6MTIRD4tweah8XXU0HjE4r290QJmvONnyA4K4F4kOzYOv1l0ff
         3PmsZbrme4gpf3zrzucZ2uc1uJmppEHBnI7B3jABH5hLqZk5B/B5BMroVv8k9Ypq7FDZ
         vRFTu7+1KJoctbOkB7xNSDtP+0PCe95vrmvetbSb9Ee8iOQf2DHVFy/7fhU5xlnOMZH0
         YhHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411528; x=1799016328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Im/k47MdCBWgCKAl9XKGMdxSg6vVqiDuEZ/UgdXD8hI=;
        b=VVNuYiEy03qv0nZ/hHbnCgnkPYWN3E8FOhrzs43ynptQ2kXhcj2Ho8GzZitzgoF+vo
         mbjAv6mpvLtnuUogbTyK9nCTN7M3hik/ueXnafM60YnMXsbGd4bUVX+3MTyquOnTCrmG
         6TNQ0Z0aeUCe+nZh8jsWue0EvkthbNaWDe2wx1XoXq3f+9KhIDAwpDsVEc+Ao2VM4jPb
         w3/pPjyUHZFf8+/iwKS7FPylVM/TgLt92DnMtDfj3RFPRjRnVULKY66hTjGiJmYT8PgE
         116GRy+mxEZ+FsOvNpHeZZ0uK9CYCCB9TTaksliqpR9z/s0/cXOUtoVxEDQ4vXnNG2bC
         +E7w==
X-Gm-Message-State: AB4q+uF4eQEdrGH5/AX9DeWa1AXIGFXLeKmfbBYsKkHqlduYG7R4aV0k
	bsxjvcX6LHAV0FiQ3MTmG93qcVl1TPAhAA0/bU2C+AaQG602TYbKxdOCc8yAraz+M2Y=
X-Gm-Gg: AZFdTZfIFEqZRbfpFSj3f7zRylMWjACbMB7digiJ4zrNcrLhQe6k82eJoXb0w6NJs3e
	wO1+bX26iKs3rLHWQIl7Oq4wJcGc5quIB26eDOEzYBCtuZGQXtFeAb1MTSCRNXX/zitmUI9kPqa
	otwOITOnm12iwslklE4MegopvgK3fSB4W8/8h4YZqzya7RvuJO69uawsriR/Y3Tj/1RjkrPfuVy
	yzqqQl/A4fEUws4mcQBY0RiPqER2em8SfdPeHFoEJczYeRmmJdLiAMvc+ZE19EQoKg100VjXIQQ
	9G/7+JfQbs6sA9L4FVjj+usCYARfSROZ0QoaoNfXdcA7z7060l+yaf7/+Cn4FxX3iEN1ZIr/xZl
	djSHB6Szrc9HLXXEStsRoIYDQv3kYdNHifhjqoFvwAQsHtXaMZwszGZ5+P3OvDKmzqvNN3h+nYh
	i99OZvETz7kJNnsjC0vfTk22FggnFXvPnLd9O44bjPnuMxd0LRA7mnii24Sdv8hjnL6pVlCHJVy
	DvJcg1J+N5wDlo5djsPdVFbhCK5DiFP6E9ynUEAEwdxkg/JRmasYL8lA+OcWE58JuojtyOG/1XO
	Q5F91zOmxyg82SZMeCN6ynzIBOvxiAqfiXvI7d8+KkhyH+VN9AukTu2BSkzmF+kgeUZtobYexWe
	wFhqzzI8huF7WOFfqnse4CyTJDFqMuyZYjSbAALSDMUnFH/qoxuRv5qsMaS+zvBRueTDAa5jPCE
	SjybBtCe82vObX9LLJI5P20sj8+kYSR0vy9wV/AyWvLMATBL+jSkDBAkxOof8hOBUUhS3nZLpYO
	daqlJEsG1s=
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr270425205e9.15.1798411527989;
        Sun, 27 Dec 2026 14:45:27 -0800 (PST)
Received: from localhost (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm221564765e9.0.2026.12.27.14.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:45:27 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: miriam.rachel.korenblit@intel.com,
	johannes@sipsolutions.net
Subject: [PATCH 2/6] wifi: iwlwifi: fw: fix INI dump region size overflows
Date: Sun, 27 Dec 2026 23:45:19 +0100
Message-ID: <20261227224523.63753-3-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224523.63753-1-divittorioluis@gmail.com>
References: <20261227224523.63753-1-divittorioluis@gmail.com>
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

The error table, special device memory and internal buffer region
get_size() handlers add their fixed dump headers to a TLV-controlled u32
size without overflow checks. A size close to U32_MAX wraps the computed
region size, so iwl_dump_ini_mem_prep() allocates a small buffer and the
range iterator writes and copies past it.

Add check_add_overflow() to the three handlers. In
iwl_dump_ini_mem_prep(), overflow-check the TLV length addition and use
size_add() for the allocation so 32-bit size_t builds cannot wrap
either.

A post-snapshot 2026-12-25 posting by Daniel Owens, "wifi: iwlwifi: dbg:
fix integer overflow in iwl_dump_ini_mon_smem_get_size()" (see Link),
covers the internal buffer handler and the size_add() allocation; those
parts are included here for completeness. The err_table and special_mem
guards and the checked entry_size/entry->size guard are additional.

Link: https://lore.kernel.org/all/PH1P110MB1363AE393E20066800578D18DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM/

The issue was found and this fix was developed with AI coding assistant
assistance.

Fixes: 593fae3e5e90 ("iwlwifi: dbg_ini: add monitor dumping support")
Fixes: a77e3d2829e2 ("iwlwifi: dbg_ini: add error tables dumping support")
Fixes: ba8f6f4ae254 ("iwlwifi: dbg: add dumping special device memory")
Fixes: 8d534e96b500 ("iwlwifi: dbg_ini: create new dump flow and implement prph dump")
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/dbg.c | 53 ++++++++++++++-------
 1 file changed, 37 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
index 513ad2a..9d46b64 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
@@ -1137,14 +1137,15 @@ iwl_dump_ini_mon_smem_get_size(struct iwl_fw_runtime *fwrt,
 			       struct iwl_dump_ini_region_data *reg_data)
 {
 	struct iwl_fw_ini_region_tlv *reg = (void *)reg_data->reg_tlv->data;
-	u32 size;
-
-	size = le32_to_cpu(reg->internal_buffer.size);
-	if (!size)
-		return 0;
+	u32 size = le32_to_cpu(reg->internal_buffer.size);
 
-	size += sizeof(struct iwl_fw_ini_monitor_dump) +
-		sizeof(struct iwl_fw_ini_error_dump_range);
+	if (size) {
+		if (check_add_overflow(size,
+				       (u32)(sizeof(struct iwl_fw_ini_monitor_dump) +
+					     sizeof(struct iwl_fw_ini_error_dump_range)),
+				       &size))
+			return 0;
+	}
 
 	return size;
 }
@@ -1220,9 +1221,13 @@ iwl_dump_ini_err_table_get_size(struct iwl_fw_runtime *fwrt,
 	struct iwl_fw_ini_region_tlv *reg = (void *)reg_data->reg_tlv->data;
 	u32 size = le32_to_cpu(reg->err_table.size);
 
-	if (size)
-		size += sizeof(struct iwl_fw_ini_err_table_dump) +
-			sizeof(struct iwl_fw_ini_error_dump_range);
+	if (size) {
+		if (check_add_overflow(size,
+				       (u32)(sizeof(struct iwl_fw_ini_err_table_dump) +
+					     sizeof(struct iwl_fw_ini_error_dump_range)),
+				       &size))
+			return 0;
+	}
 
 	return size;
 }
@@ -1234,9 +1239,13 @@ iwl_dump_ini_special_mem_get_size(struct iwl_fw_runtime *fwrt,
 	struct iwl_fw_ini_region_tlv *reg = (void *)reg_data->reg_tlv->data;
 	u32 size = le32_to_cpu(reg->special_mem.size);
 
-	if (size)
-		size += sizeof(struct iwl_fw_ini_special_device_memory) +
-			sizeof(struct iwl_fw_ini_error_dump_range);
+	if (size) {
+		if (check_add_overflow(size,
+				       (u32)(sizeof(struct iwl_fw_ini_special_device_memory) +
+					     sizeof(struct iwl_fw_ini_error_dump_range)),
+				       &size))
+			return 0;
+	}
 
 	return size;
 }
@@ -1327,7 +1336,8 @@ static void iwl_dump_ini_mem_prep(struct iwl_fw_runtime *fwrt,
 	struct iwl_fw_ini_error_dump_header *header;
 	u32 type = reg->type;
 	u32 id = le32_get_bits(reg->id, IWL_FW_INI_REGION_ID_MASK);
-	u32 num_of_ranges, size;
+	u32 num_of_ranges, size, entry_size;
+	size_t alloc_size;
 	u32 dump_policy = IWL_FW_INI_DUMP_VERBOSE;
 	u32 dp;
 
@@ -1373,11 +1383,22 @@ static void iwl_dump_ini_mem_prep(struct iwl_fw_runtime *fwrt,
 		return;
 	}
 
-	entry = vzalloc(sizeof(*entry) + sizeof(*tlv) + size);
+	if (check_add_overflow(size, (u32)sizeof(*tlv), &entry_size)) {
+		IWL_DEBUG_FW(fwrt, "WRT: size overflow\n");
+		return;
+	}
+
+	alloc_size = size_add(sizeof(*entry), entry_size);
+	if (alloc_size == SIZE_MAX) {
+		IWL_DEBUG_FW(fwrt, "WRT: allocation size overflow\n");
+		return;
+	}
+
+	entry = vzalloc(alloc_size);
 	if (!entry)
 		return;
 
-	entry->size = sizeof(*tlv) + size;
+	entry->size = entry_size;
 	entry->reg_data = *reg_data;
 	entry->region_dump_policy = dp;
 
-- 
2.56.1

