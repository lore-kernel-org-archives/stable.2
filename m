Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706660;
	b=zik9KXq7P1+sfFFbQ+c6vWKgK2SelPcJvFZw5Xe81jQhRGnu6ExTyj8SEfCHXYvYfzCp
	 h2J/fRE/rJJo0Dy3LnCCuVU4rHii7ZWOA3/0gebAhhGkBQPNgiF8CUQdPHr7SZDW1xLXE
	 Y071YfY1Voi0aHwwspu+MnZFXUdCob256z7bfU+W3QlH0HpbG/2HakDUyu8+B+Clf8pDo
	 373mwtGg32jFDgVRjS9GybOpGmWIsL4QMtFIVwPxiQ54VGYFAUrfNc1yZ/6ogkRDyHTdA
	 Gvip0KRz53IQABnAl8lEIg/14boLvFaWsMYlr1wDclU/zQIjsyIy3BGUOHqlJwq/WRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=STnALbWCAdys8HSdHbZsiaPOiQNAqmwgLRev5ZcTOD4=;
	b=DfgXjzAzqTWaQFm4UVVVIPacIOafpv/e+Lwbsb4fPuq2bZjpQF6rwGt3Gs6DzjeJ1EUp
	 OinzMRXJataLo/ps8j/xa1jvZxMBynRsxSA7BBDqL5M9R6cCLAXVtypjc543t5jJN6hH7
	 p9KdOfDDiH7eEaKDHHZCd0HvTixLgThEISOgu0kyt8akKFkim6hZpMWfWD3kl1gQ/sjHH
	 vdvUm66HqBBCSEcrGEj+2eyiRPETVZ2ygnK05LdnCL0DdjVyylJuRPjhQ5o+5/OoUW6S1
	 i+Nz8YLVn0eAdN/XwpyUrLZlsYmSexfYbJauJaDVTaDeTOAHOd3J0nFwo1ZywlLCoUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIOzZ0nL;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8D1606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C8D1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIOzZ0nL
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0481b35c9so28320585ad.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 21:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706659; x=1797311459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=STnALbWCAdys8HSdHbZsiaPOiQNAqmwgLRev5ZcTOD4=;
        b=rIOzZ0nLDE4G2l3Xn1uLTLVY7CShXqD9XVlfD7TrFXWDAaUZHrEnmjcvCBILjA79bF
         3Nu36eNJOQ9OEQ6C/u9wgYOigIwGBcJj/3Oo5wL4lg2qa/k8Az8HY4feADzryjeE0nv3
         WVPJ5bLnfPQCDn8ldhgxwoIg9ymK+n3HIqbgk/ID619q/D630U2+l7pGpMhj0IuPNqiP
         CZmJbpyOM9f70oFOLNmEnIkAEESQEJeWYEK0brSCHTpkMD1nxuA7aG4VNdJkhQmAsm4C
         fI7QURW6GDoc2YMN2sPHALxlN9L02wfqiOJip/q+B2U3I0V9iqtWg5XUyBq6q/cmHkVV
         UgDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706659; x=1797311459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STnALbWCAdys8HSdHbZsiaPOiQNAqmwgLRev5ZcTOD4=;
        b=PEQ+JDBO2wt4Axyh8elGsN07YJaXzeOC9PJ+rDgSWXuQFhaOgFheSpyidILPx99t6R
         D7UA/rva7RK6NAcFjqVISt+3u/wp1P/hWNtnFw8e2UfMwfn+e0UtmX9Gom/qGEaK9GJY
         RjjK+mjYT6/v/NespncU6hMTokyR25WL8Kv5V4dUAy3PCrXL0gOinP/FkYZioo0FsRrd
         SrSqYiiOOCwUpyLgjD858+ANM3NqXbj/eA6wjnDrj0KeT3SFzCWY3HgD/k7KGhAHzl9w
         jTBU5YQqv7zR3/M9PDEQ+M+Ir8dk2DxNbFKlGSax1GD/3xAg/RAcfDcOWOCW8cV13dCC
         N32g==
X-Forwarded-Encrypted: i=1; AL+hErH1Y/LvpZKLtfHBt8ZlgB6iQX9xuvNUA1JmUn0E6/PSQj2LRXITz6LC8udLKSi0N5LErqD9nDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh9MqRbBJFznUlDUM4bfaoFBI+O2ryCFOtVKEJG6Z6irrSxOS8
	h66R6U3STgSCUpg2/8WZoNXj9RdlnL4yp2SB5CuW8mf4AjffJy/mONc=
X-Gm-Gg: AZFdTZdq174qtjwgvsr/8xWf0Y/ZuAchxEm9ZwDVbz/ktNWf4LI71mBh/UAX4zajc/x
	wp7d2SRC+0fWRBAPMyPmXQ23NYTQ3hANxryvE7rE1Ocr2yrOOGU5ul2pEfBgU1ngyB3hgv6clXR
	Ce96YnWSnxp8QP0HKm/Ofk5o8XdMSF9Qpd5bDTZ1SlbJ20X31p45++23Pn9oFRoBFXxtSaUyoIK
	F+mtBdaJnhJlo/FjRCBGqvGdjyrZejkytiP2Hft1IHJ3OC0EjLUOgqmRI/h8vdnXIEOjVzWIydR
	mAVU9m9BHfgH53JdBox5VRlrm0PVAQDH/pURwNnQoVLj3KXRGxbULmLYUR3+KqgUW/Tp3I3QQTX
	/NEFaOC24xnwfqu3ingR2quMB2hAj4K4yXAhlw6ctSOfSlvSSSA1RfGG8GvoklU04TDycogxMMz
	9Wvh0O3vV+rNzhkZlwkIPDcib2czvBlLF0vdHNNfOAvGOJsd4sNkm8qnccoHlcDHjeTUsDwtxJ5
	9fTmVnPthhY+EZAIDOeeoSVWC3OkXlPIPO/ikRORL4UzgL/baFFkO2bwN6t3InD3xTzRC/qAZ9X
	h0f8sSAXLTifYZaCqDZjQMdsb6+NJdbpZT1IxBvSNUgEMWt2are9as9ZB1OlQEb6gtV7
X-Received: by 2002:a17:902:c94f:b0:2ef:e5a3:e5b9 with SMTP id d9443c01a7336-2f1b9beee5fmr117670255ad.0.1796706659439;
        Mon, 07 Dec 2026 21:10:59 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm58129705ad.35.2026.12.07.21.10.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:10:58 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] misc: fastrpc: fix map leak when copying the MEM_MAP result fails
Date: Tue,  8 Dec 2026 13:10:52 +0800
Message-ID: <20261208051052.18332-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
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

When copy_to_user() fails at the end of fastrpc_req_mem_map(), the
mapping just created on the DSP is meant to be undone with
fastrpc_req_mem_unmap_impl(). req_unmap is zero-initialised and only its
vaddr and length are filled in, but fastrpc_req_mem_unmap_impl() looks
the map up by fd and remote address, so it searches for fd 0, logs "map
not in list" and returns. The DSP mapping is left in place, and the
fastrpc_map, with its dma-buf reference, stays on the list until the
device file is closed.

Set req_unmap.fd to the fd of the mapping being undone.

This was found by an LLM-assisted static analysis tool under
development. It was not reproduced, as no hardware with a FastRPC DSP
was available; the change was only compile-tested.

Fixes: 5c1b97c7d7b7 ("misc: fastrpc: add support for FASTRPC_IOCTL_MEM_MAP/UNMAP")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed them.
    
    Testing: compile-tested on arm64 against v7.4-rc6 (292ac9b693fa) with
    W=1, no new warnings. Not run on hardware.

 drivers/misc/fastrpc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cdc2627bdaf2..7922025ef85b 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2260,6 +2260,7 @@ static int fastrpc_req_mem_map(struct fastrpc_user *fl, char __user *argp)
 
 	if (copy_to_user((void __user *)argp, &req, sizeof(req))) {
 		/* unmap the memory and release the buffer */
+		req_unmap.fd = req.fd;
 		req_unmap.vaddr = (uintptr_t) rsp_msg.vaddr;
 		req_unmap.length = map->len;
 		fastrpc_req_mem_unmap_impl(fl, &req_unmap);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

