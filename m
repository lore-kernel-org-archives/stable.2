Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467747;
	b=pJ3rxctYCZhVKdnq+cQcW0VcFQwH34RQiYCt2tWfyJGaine7538CHfPtKfNIKAZHGFPh
	 x7nE+PyuAfcl5k8RzLgR1m+WYFmc81c7nJ3fJ2LV2NURLBIoomOPl+SYJSD7Oxsnn1Nwz
	 7VrUS+AKkBG4XUel2I7maR0Os5N2WaqVHFlSbZICz7zeNxTZFuBlurn3CNModLzuuhq0L
	 iZk2FoKJLLGSekHJTFCbIHi55K5j8+/EYGLSpe/EauyXQPXFDCmeLGhFHS/Lwc45RmVws
	 6Fgduj1jUjpJPHqlmt7e57ulxiBKDGK6ZkL8vyI7kJYUhXtmDXgm/GUNfeGtjCBLgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Q8MCCH9X/Vz+e9pi7yIIRGt3yEdh4YV2k7Y/eHT3iM=;
	b=ULl8n6JVHMowX9sm6tm0QzEIB8j2XyE7H5IAzNqkblkz36hKlZdZyLO7GWcaEJgqjGSx
	 DJEIeiJ0zwLlDRKzNSXup76Gan57AwDuxgfZ17Kb3wCRaftJ3HtXbXQv8KTObvAp8F4xF
	 5jkBuuojiVnsh0Bx8xf3N1zlA05vBcZkSCkfcr9s8yX5SPNpXOudB191s6vqUttMtrPQm
	 yJtKtOYq++bL0iIHXg5NmFhYp0l7L7JQdxkZ5/tlw0TnIiz1IK+p2MOQWpWHm2VjIun6W
	 FixuiDMt/Q+utFDKPJulZPveK6956JWX2Ujihly00Gy7z8+Gffsl/yXHk0xuy22lvJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4cXvRra;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BAB606A33C
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 10:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9BAB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4cXvRra
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso2443898eec.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 02:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467746; x=1797072546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Q8MCCH9X/Vz+e9pi7yIIRGt3yEdh4YV2k7Y/eHT3iM=;
        b=P4cXvRra9hmhtiGqbZZCNiRQ6kSX/eFXYYGq2vVglhBN3zb0s91M0J9JNSQBXvsDLI
         xjh6P0Imf42dx800a29+hZg3GWZSPyWlEYEocFdzQZ21WkuoK0IjtTf9Mq5mnPs5B+3f
         yExZNSADs3wj+nD1HNaKoEbtQtAQ4VR9uMndzG93SDWU1FjfV/QJjtTBGK/qEvo70BwZ
         qFi7H2OaWIR0grgL995HDR6IYOPjY+NY3vEcdT9JVjxUgQzQqj+UxPZL9ySOBci3cKQJ
         FKa+RqKf6/vEsWVnS1vM8l6QBarbp13hShhcyEhbblogamciYCV5aJtL3dSX3qxWlLn/
         bXjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467746; x=1797072546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Q8MCCH9X/Vz+e9pi7yIIRGt3yEdh4YV2k7Y/eHT3iM=;
        b=ushA7QFKhz2tUUAgQ5hIFwy9GmJ7zQoNa5bYULWeHeNytx9kOLXDonORobB8et4+Ey
         N9Gv6WxzhD72ffhSHSr4tGGmvkvlovpqcd4gpzmy922sfS8yQscngvaFdFNXoxAE4rUI
         llenGlkTpLMqfXBSva3wXxiOK1RkCnOiUQkw9Cwnt+cOHhogLTPRmFZB1ZwqxnS0598/
         CsGhOF0DtEreG13+TJuJXufZjM51rLytXyYeQ4LbKHfqSb+8tgGFi5eavRc5EcHnOMvv
         x0tQ5Y3RJknSvlkQWVQF1eYPRDR/n9J0DRPkR90WGCLTQJPVoKFQOQGftBt4z+EKwH4Z
         csVA==
X-Forwarded-Encrypted: i=1; AL+hErEUJk913fkTP9Ir+PJdzO4ktLQVfK2/LHKOUpi5jV21w+6MT/UtTTHFQCYnQtaQVNYczWk+YP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyE3INRnPtbWhqEUbmvZjMfu9jZ0Hx0oBP7phRs2sJUXio4Efa
	oLzkcQ5bubNYT52KQXjj0i7y71/Is7uNNfzxiAAu+rDzZi1Ih0mzzE7F
X-Gm-Gg: AZFdTZcTxKsuzAe346yyXSH3FQ1oYmzDbiOwHOeHiPpHKoEJB225HxEFnfblve3Fl7J
	OyoJnGAK/Wk+3QBbu5h3sR0blN2KKFTKPgffSxiMdQXEQb60SM+1IrYrUXRTjixeyC0kbmR+g9o
	QLNgkm0AdUrHuwslxJOn+9n6ZSBytS/GPtBGZDzBsz1W6uNC/UmrnMRQGEb7M90PqBDkfvsGkQ0
	rTNJCfOa2dP5weKWRZ0wVIz2PBtz5CjpmJitjLN4+PGeHZSYMezL2yXMYWNojwYOdiqtkxPh+8O
	SGef4VOoG+mcSQ520nbDexbrV0GJIqraD9Z8Qnd/UzqtFwi82kpgNxU/CObfiPqtJ5eZiyYMrt9
	4lTKy4R9IyBBVdaFf8lkLlkAk377dC4hUK+25sSlkHX/PFpqF/0TuxddlV+V2m0ZgZbfhZgqvuM
	A3SyzD6BviinvWMRiAjCcwsHONXnglT0NB4yGx3FU3WViQ3GUbIGVqcioucJZOUySOfCXUGtsIN
	wZ/wpH/AT+E9+hlPcixGrF2Y/GhLSjqIPS1G62yNRybVy+xPjqmiWSBS1w1hcd94oOM46y//eGx
	pH71aN5NA1vRRwFHS+sDWo5tOdobBAkem+bl9mrWAdDPP0iLG++UZCS+GoyZI60Q3Q==
X-Received: by 2002:a05:7301:da01:b0:36e:800a:71fe with SMTP id 5a478bee46e88-38751fe5000mr4662141eec.1.1796467745867;
        Sat, 05 Dec 2026 02:49:05 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm16908941eec.9.2026.12.05.02.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:49:05 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Nicholas Carlini <nicholas@carlini.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] io_uring/fdinfo: don't skip the SQE after a 128-byte one
Date: Sat,  5 Dec 2026 10:48:54 +0000
Message-ID: <20261205104854.1207958-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
References: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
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

For a 128-byte SQE on an IORING_SETUP_SQE_MIXED ring, the SQ dump in
fdinfo increments both i and sq_head, so it moves on three slots instead
of two. It then skips the next SQE, and the dump goes past the SQ tail.

The i++ was added to stop the dump at the tail, but the sq_head++ that
skipped the second half was kept. Drop it.

Fixes: 101e596e7404 ("io_uring/fdinfo: cap SQ iteration at max SQ entries")
Fixes: b59efde9e6c1 ("io_uring/fdinfo: fix SQE_MIXED SQE displaying")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 io_uring/fdinfo.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/io_uring/fdinfo.c b/io_uring/fdinfo.c
index 46e64b041360..bd7f80474144 100644
--- a/io_uring/fdinfo.c
+++ b/io_uring/fdinfo.c
@@ -125,7 +125,6 @@ static void __io_uring_show_fdinfo(struct io_ring_ctx *ctx, struct seq_file *m)
 					sq_idx);
 				break;
 			}
-			sq_head++;
 			i++;
 			sqe128 = true;
 		}
-- 
2.53.0

