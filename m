Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372485;
	b=vc1/PJm8aeYPY4zMtFuGo9oltsSVflBadnVPtoXOJtXwvOpxSLcxCRSirJUn4Zo+aA8l
	 YKaeGcWgykEUe2RFrYYp9XxmH6U3qbW5abVzHdwvpdN2j9pvv1aP0dhhbBeNVXBqwpQpV
	 QnqW8UN73PisRfzpDU1/rElJ8yncrW0gVqc/29E9B6rgT6Wt5uKmzu1NqjlqCN4TIAka2
	 j4ipUFjTqCO3v6RfdYrTtdohklC0F0q6xGd/VkFRRy13idD1Ket5eO5rGBBVRs4CU2kmB
	 FoT/MKIJlcEujHjp/lRYC1u5noUxdIRkqnENSir6f+IDyIFuNM0mzL/NtaG4qooaUNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i3o2iTF7pzlejWh/C7+HBYVZtGE/L3cCveCC4oJXOk8=;
	b=Qn4icGhloNpmPVkfflFaKGAk5ngdjYQLxZbHDWRqBEsxQkGJvZe57jBdjSXB1XBVQxWc
	 mkGdK6dJEPeN59Dscium8QLMw1UQeruSWUv41cnhawEbYvfDimvwF257+U+2F5Rr/odUZ
	 B1OEwf2ZkG1OA2dQvYJI0SlN1OoCqgBAVJTO690oxOUXgZ2eODkEaI35wnkX/sJGgM0wi
	 JQO0+3Oa5RpDHzuvBziCW9Zf+b3iQjUbr/kmb/6BXYBVu3nv1x1WKDn9sABthLNHqTMe9
	 WTYp4rjLWN45Zjeu7DvwImjOoJ15xjrlhivvgbBVmOJaB72mbXdQ6wjMSBcr5Ij9HwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSl7Shno;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3853F606A336
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 08:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3853F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSl7Shno
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2f59de176so549322b3a.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372484; x=1796977284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3o2iTF7pzlejWh/C7+HBYVZtGE/L3cCveCC4oJXOk8=;
        b=dSl7ShnoDKO9jPqWVtYll0v7uyMc+0pjxd3ajfu9fqNoRanE9iZtrKLigBo+AWVv+s
         uvOEc3QfdR36t7xKkIi95IJ93Vlq2dWEIBM1A1Fdtmdpskw5CWWsl94QgRJ+JtH+0CWP
         L9Dx7LeV4264eRKPp7JpZSzQP8XcRuiMLUJcyOQ5vErvVg1kcW44fM2EYKaE9mtItCkl
         Du09/mW1lh1qCyDg9f6dLZNfGIkUKLIqjC7Ak3jvYluk8kVwEvdWJ35tbWNPG56zTc1a
         7o8ExNgPemwLwCkZa8NYSCwmXbi4Gzs6kUdZjWjBDQL71Ptaox4W6Pu6A4oNBovyb5tf
         nITQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372484; x=1796977284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3o2iTF7pzlejWh/C7+HBYVZtGE/L3cCveCC4oJXOk8=;
        b=EJoCLeU4/l8VRtN/ahuHGbjed8oxjTjlOSbsgcbNEBigfZpJAG0Enr7QC9CMuJvv3X
         J39hOGzNHS2clryH5oVcqnB9sb94osic7Axd1fGP6Jas9/g3gv/fM1e3VUSIG7CG8w1L
         OGIjab/hvP/uPTbdHcz/F6lzYuJGhLmTq68hXuDha42qDkU0MG+p6QtWAcnjOmGyNw37
         aDtBvXZTfjMEm5MJfHkjv4aShG6p+dYWkxW0hX/rSEC6Muzqxt0jzAhCKmeuB06raYj5
         fI5gBqJRc54HH/gxaNEGmwVXtf/tNKV4rAQDYAMYF3WFJKv1tkPPktJI5KWprhmFQXMT
         Hgew==
X-Forwarded-Encrypted: i=1; AL+hErHqs6dyjcAWVwomGSF8hCI6z1AMQ9WtXM4hKgp4z4gpUTpvftKY8o/eWyGKrIRE8+iNncNncT0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TfKu1emR2VzYbhs+Uh+X23tzliC1rdwU2dLHyQDykD5v0B5o9
	vU9OFde3mZ2GdqOpzGFNfT2ie3x7DJBrKscZ9XakVzKeJcIc7V1NvhPN
X-Gm-Gg: AZFdTZc8YBFtnL1Gg7NboM42BiGRyNJivdbAaJtOBdLJ+94bb+9JUYnSjd9AzkoO7ge
	dH7PchRIeJ+z1BdYev0F5gbbnJEhDVk1aa2JvM/KWa1QeXX7/nXsSO88NrL+TwpSzup2jtalTT3
	IHh/UNDLNwUOOCWbxZBgFhrGbmZPAV7o1uRE0IkWRCPvQFd77iZLQQbZIKgjlphQge2+jIARzPd
	m5LQM9BpfE25HB7uFUF71Fv8EHhJxz5JzlXvNc5JkBiVTdlLHWcMdTfzYmPVeUSqPYlBK3ZSRea
	XDp7iz6gCR+Yd6JuLbAdLa8Knk8IQt3AjKmvjhJD4cQCb58S/VkIVt8RJRA5dfbSO17XJepdSRe
	uL78gR1g9FTc4VtSTzmUqNCnX6kiigHuRnmMZgSpcHCrAaA6WalMdRQgbqU+Ctf/dCXOXvMlq8E
	4jV4V75/GjzwCVnuhVkxd8L2dItsfy6t47uvCrrNPERw/qX24cNb9hA33BF3Ge3j0Y9xSFTtgPz
	YmCcg54I2lRL0spneLKZAx43tmi+YHxeCA5AzvTewJ4T4Jfg22zaAOR+LLwKU27BC2m68AWKASq
	dlUmyYE5GOsofXKLNOL/6Ih5diBYLnHuMVHaMefPIlAZBr8BlsR8iw==
X-Received: by 2002:a17:90b:4b8f:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b5e06aae54mr1133036a91.61.1796372484526;
        Fri, 04 Dec 2026 00:21:24 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd3c477sm1098624a91.4.2026.12.04.00.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:21:24 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Louis Sautier <louis.sautier@ovhcloud.com>,
	linux-i3c@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] i3c: dw: limit the DAT depth to DW_I3C_MAX_DEVS
Date: Fri,  4 Dec 2026 16:21:19 +0800
Message-Id: <20261204082119.2977813-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

dw_i3c_common_probe() takes maxdevs from the upper 16 bits of
DEVICE_ADDR_TABLE_POINTER, so it can be up to 65535. devs[] has
DW_I3C_MAX_DEVS (32) entries. The DAA writes devs[pos].addr for each
free position below maxdevs. dw_i3c_master_restore_addrs() and
dw_i3c_master_get_addr_pos() read devs[pos] up to maxdevs. With a depth
above 32, these accesses go past devs[].

A controller whose registers read as all ones reports a depth of
65535. GENMASK() in probe then shifts out of bounds, as reported on an
AMD server.

Limit maxdevs to DW_I3C_MAX_DEVS.

Found with a CodeQL-based static analysis tool and compile-tested only
with W=1.

Fixes: 1dd728f5d4d4 ("i3c: master: Add driver for Synopsys DesignWare IP")
Reported-by: Louis Sautier <louis.sautier@ovhcloud.com>
Link: https://lore.kernel.org/r/55935d9e-a647-4cd0-86a0-915c4aebc302@ovhcloud.com/
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/i3c/master/dw-i3c-master.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 76875301b5ce..fd0b7be34e7f 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -1772,7 +1772,7 @@ int dw_i3c_common_probe(struct dw_i3c_master *master,
 
 	ret = readl(master->regs + DEVICE_ADDR_TABLE_POINTER);
 	master->datstartaddr = ret;
-	master->maxdevs = ret >> 16;
+	master->maxdevs = min_t(u16, ret >> 16, DW_I3C_MAX_DEVS);
 	master->free_pos = GENMASK(master->maxdevs - 1, 0);
 
 	/*
-- 
2.34.1

