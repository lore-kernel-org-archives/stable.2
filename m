Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742625;
	b=3EZYIyqWiSYkHn0AGYbf7/dJwyc/QoYhANVMD/P13XvHVma3nQ1adr/2IMjQ6AZZcd2Q
	 wEsju+pLcC3tTtVbO+am93PgR8+cMmB6lwicxMs1+Jl2R4sSebF80klUus1ky0Xc7sODD
	 6h73RV3TS1bZiBGN1X2VwqW6oHw5TWoKb1bcymyAu8S+mC5j5F7S+mHD/zBaETwS4XTK0
	 /IQGjrpqIyTLX2B9yXwnopKvthBF19NU+WCs0jkNdX73aTzzwyY5pOBN2sKtYbfRig9sm
	 qwG4g6hZvX6FyYh/5r6TRoM2FCHgMtkge4Mu2SM7auh1VEmuw/pImzr1ptioj3RLh7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wPezw126E3Hvr6q02iS8uPMs9+B9dTMfJ/vJRUOrBUs=;
	b=inn++Jkr5pqnUPn+4YAAPto8UHsKwfFcnFWjVLgebJXjcPqxZstzeFvb8JdQw1xovF1f
	 KVhAojD8inxemeL3RLy0HZf41E6oUJP+8svoAYcEW5d64IRq90yZZKjEkzntwYsGvp3Ol
	 MuVUCjHUSuk9j7lFkRidAIOkd9pdqJ0jk6sIC9ID2F1rjoyACzsYnN2+uBcUu/jTBAnj0
	 asqXMwzB4QwnTwbSCsRFYPhsYCMMGcLjopCeEYgScpcm+9tp0HII09dW7TtGf2FTaPAWo
	 vvsE8H+uAgEObmzb+zScbKzzCf6pUBgg1Wvf0jpJTG4WUcYDQI7bsnN0eKWMrFvij/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIWTiqqO;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B31606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 18:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B31606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIWTiqqO
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso79148505e9.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 10:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742623; x=1799347423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPezw126E3Hvr6q02iS8uPMs9+B9dTMfJ/vJRUOrBUs=;
        b=SIWTiqqOEYdET2PMzp+P9R9zpcF8k8UqnNB4N9BXLsexcYgELmG18wyPo+1HMORvs7
         er8NpCYzoZzSu1PRi+Z4SLSxbfzqjOfLzIr1XGoOdBziGEs9BLN7HILD+5tcOawuWc8j
         z1ArdwWVdkvFcYCJoPITwBrEHccX+/eIXPGTlCPgT/LCyaqAwTbLl8xuCyBx3dbLSeE0
         jUWg9ZjcVncJhvf08GG/lV3ua8i3brdT4gQXo7avIXtfJlE/jAzOmGJ+yvD+/0Qa9tCG
         4btaJYNlmOGgWfSTXoEtuNLbO+PXBo2s7Oa63P/d7q7aazlFabq/ct8PC09hIA1yvgAM
         ISCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742623; x=1799347423;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPezw126E3Hvr6q02iS8uPMs9+B9dTMfJ/vJRUOrBUs=;
        b=rz0Vnv+Rq0NXwVDmcQiFEbFT8chtdgEF9Exw3bkJTKAYq6GD0o16ISTgyToQLxzdUq
         +cFLVsnu/54NHMJrpO/miPdyftd53thfrPy7tE45Gxy8kpnWgndF4HFgj7MQvmq3Mc/R
         QZuptmPlzwhD+V586li4dGws2sxRQCGT3HEIG6FGjfLn8po4xpbQjgchd104DdALSgVa
         XQ+qRpmHRIGZYPuHdTjNxPMzyD/N6hLz1xuZVIwuB25EgeTFRqatalrgUYZ1n6A7VSHx
         zqQ1xYGYTEi9PbQtD+nE/34fhvJiuEirKpJqo7uu1bGhRdxCC1QWnIR9kM5rzOBdsYE+
         SSPA==
X-Forwarded-Encrypted: i=1; AL+hErF/oFmgmpBa8JgxH74cQ7CwhFlZeLrBST5m3EohO8zyFBgyfQsyS+G6KevjclWTkbuGUrw1wP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSQe6cYGTNEFZG7CsEvofQlokrIXRD8uKLdMD8X3yrUMzezuDk
	gxMfODglq2vUjoxAYv1H9N9GwzDRuaORDgnbGH5lWjN9bAb2NlfCshI=
X-Gm-Gg: AZFdTZfJ4wg9eXKNdzByl2Z+qun34uSHtF5iqnJDYRDSVkxgHxcAkejxdBZiYpP1P4L
	99CLKku9CO2bt7XiPZBSS7/H1eVjud4aZmdSf2+/NCI9yEnFV5J/IwnNJctxeGCcbc0YfCYRQcJ
	hVc/S1y9QmGYG5X0a84zge+3sowmC0Sh/R8oZ1pDreTDQufmwyK5rpbLtBL0ydlOms3Fsdhf+Hx
	jtVdoymBdcseagjj0Idr+txXDlvoQ3pjEdWboM3eIHNtpMbw2UZkF2fWQncEtQc21xFsF/caBVg
	rKUMg7kgKvt5S+yI3hei8uD6Rk7OzOF684afE0t8Fly2wXeh4LhUzxbqvfbYWeJEFgx0t5+vx9b
	vcY1d7098BNdGjuNRvF+m1jbUbaOAk5SzBW+76ZHsYl1eJqhBQvu01mxBnZKalADfHS0tqmfDxd
	Bb835HGQWr0AreQo3nLjNXI1+p3EsdRtkA4qzhIbYJg/1lRnTjCBuax0vIi+2kArnFF1Es/vYHD
	j712QVk+i6Wq7CNSDCOscISzoY6pyoJiqltF9l7aqRh+Ygld7/yVjGsyRSl+ig7N9gA2NF+YsmF
	23WcJLfShmHjye7YGsTs4FWQNM6D5xh7hp1t
X-Received: by 2002:a05:600c:a00f:b0:4bf:3937:ab7 with SMTP id 5b1f17b1804b1-4bf39370c9cmr202015575e9.1.1798742623116;
        Thu, 31 Dec 2026 10:43:43 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm52434866f8f.29.2026.12.31.10.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:43:42 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: "K . Y . Srinivasan" <kys@microsoft.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hyperv@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] Drivers: hv: hv_balloon: add validation for unballoon requests
Date: Thu, 31 Dec 2026 18:43:34 +0000
Message-ID: <20261231184334.4043747-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Tristan Madani <tristan@talencesecurity.com>

free_balloon_pages() passes PFN values from DM_UNBALLOON_REQUEST
messages directly to pfn_to_page() without checking whether the
PFN is valid or whether the corresponding page was actually
ballooned. Add pfn_valid() and PageOffline() checks to reject
stale or out-of-range entries.

balloon_down() uses the range_count field as a loop bound without
verifying it against the receive buffer capacity. A range_count
larger than 510 (the maximum that fits in the 4096-byte static
recv_buffer) causes reads past the buffer. Cap range_count at
the receive buffer limit.

Fixes: 9aa8b50b2b3d ("Drivers: hv: Add Hyper-V balloon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/hv/hv_balloon.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 39c1b793a8934..45aee7a9ad29a 100644
--- a/drivers/hv/hv_balloon.c
+++ b/drivers/hv/hv_balloon.c
@@ -1190,7 +1190,17 @@ static void free_balloon_pages(struct hv_dynmem_device *dm,
 	int i;
 
 	for (i = 0; i < num_pages; i++) {
+		if (!pfn_valid(i + start_frame)) {
+			pr_warn_once("Unballoon request contains invalid PFN: %llu\n",
+				     (unsigned long long)(i + start_frame));
+			continue;
+		}
 		pg = pfn_to_page(i + start_frame);
+		if (!PageOffline(pg)) {
+			pr_warn_once("Unballoon request for non-ballooned PFN: %llu\n",
+				     (unsigned long long)(i + start_frame));
+			continue;
+		}
 		__ClearPageOffline(pg);
 		__free_page(pg);
 		dm->num_pages_ballooned--;
@@ -1344,10 +1354,21 @@ static void balloon_down(struct hv_dynmem_device *dm,
 {
 	union dm_mem_page_range *range_array = req->range_array;
 	int range_count = req->range_count;
+	int max_ranges;
 	struct dm_unballoon_response resp;
 	int i;
 	unsigned int prev_pages_ballooned = dm->num_pages_ballooned;
 
+	max_ranges = (sizeof(recv_buffer) -
+		      sizeof(struct dm_unballoon_request)) /
+		     sizeof(union dm_mem_page_range);
+
+	if (range_count < 0 || range_count > max_ranges) {
+		pr_warn("Invalid unballoon range_count: %d (max %d)\n",
+			range_count, max_ranges);
+		range_count = 0;
+	}
+
 	for (i = 0; i < range_count; i++) {
 		free_balloon_pages(dm, &range_array[i]);
 		complete(&dm_device.config_event);
-- 
2.47.3

