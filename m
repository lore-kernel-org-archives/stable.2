Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086595;
	b=4TLssLGhQhtgKM2VWRMZEvSeYFvGKhhoxqY9kQAX5Ei5I6jgbXsen1ytvTVNLBFnIaG2
	 /kcl7wVMA+8P7VQWQsdudM0Eu9pZtkC8p3wy7LDZ3dXgVn7KAod+1jMzk9ta3pQo1Bx58
	 l4BWw4/FTP0D8Y7jIg/dP3TqrDh0xu/FN+Ghi6hMBUCDR69DHoHW0z8N6MjDeXEIpMbUV
	 2W3Ji/znfJR+3JSbm8AhirtRy1FL580jex6sERbdw2RU3//1GqVxddrXWYFttbdWjRWRa
	 IJNXtq2QOixTJa7cJlhzaLcNpScXbBRshhpbU+zUuytLCMlnZH9quErKv5HwG9TR08g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=qjw579lkuVmrdI7VuecWCiV0+4SR5xnTksiMLjcFTEY=;
	b=dRfVyy7/s1JVByF5ksLbxHK1dVYhUNWqIdoStdT3FE4FSA86MEJcjqYIeTD53EGzCk/x
	 h1RQH8GwGeRI1dbRzjFXeWQJfnj6OW2itMwDYNLuiIrIpuhSFokp+hgZl89Sc19uxPFLS
	 lUJti/3WzXPRljBNM9iu2Pu1xvSg5k0hKZwo8YDZBXJwEJA/KbjTOGa98IkE//rIAPNxc
	 AR+ba18av3iYR+YkzWL0JeECcsL60QqlSTiWGcyDnoZnsp3s75CnJUnKkDUfhXEhLjYYB
	 XDXK0y5Q82zNFriDa4aVrTk1AIp4q8E7YBwwPRnHIFAZ/XN/Yplyfew+5nCnbTCOryA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDudsw3l;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2CC606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F2CC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDudsw3l
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0213202fdso11241165ad.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086594; x=1797691394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qjw579lkuVmrdI7VuecWCiV0+4SR5xnTksiMLjcFTEY=;
        b=FDudsw3lviq+0rVkYYojqHZRPTw38rIVxqSSBm3aCeDJTqLkuT+6hAH38wy7sBlYVN
         nvZ2Q4yBdxmrEFLxt2kG791tN3GFaSp+Gzg/cefCkJhxNpRnuak8y+Wwfvm459mQ2ciI
         rIlRtDc10YnqEAX4IUQoTZ2Q/9wFfN0ZrDb4tuvUCBX/xE93rtz92qtOzSrY4LpGCsuO
         ef502iV/YZQd/QrNTSyzGFqXPrGG3kQ2I/bsBulUM6h18NdXXqKlV+uT3PeOs039ib1j
         Pab9qFn3vz/2639UG+5zLWGejnGwEhiFBFRnkgRowKjD4zHG0opPNTPG/1jdpPy4Lfxb
         k7OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086594; x=1797691394;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjw579lkuVmrdI7VuecWCiV0+4SR5xnTksiMLjcFTEY=;
        b=zCJQnoG1sWbxYdPlDnkmEBpjSp9LkzBaCqq1n00RS8lQnYhMEV///aE3zKvXL0UZF8
         1sOU1eMVgwyRhqltWO/rrjuNPVBGA5RpxXg7YaWoPf5+tZeK3iyuCfqHccTVQL/Ya8rR
         91rFfO6/lKbhXt8OJlXhUgsbPW8jofc6RDVKoAGGCgP8uPaCcdfQMqSDdI6N13R67A97
         uny8D+rrCePSGeCt467Z7q700k1h9bFjBQr82sUVm5ETpvOniyDruVJz+EPantwr7dmb
         Z27ulD+DZFwKsKqplwm2BWgTJWaTBIsxmodMkviezMAWHSs4sL7isaduMxUv0W/2Pn9I
         cW6g==
X-Forwarded-Encrypted: i=1; AL+hErHuk4r8ohgfr4tMPaNlZPg/yL0h7tkdN34nTENgSWkU7VcjaKprwHwyZgTAfVt5re7EnJZvzfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb8+Ep5Rvtjt+ypFY5xhrlxnPgvHkD6nX0RceZkLkhwBD7mp+2
	qxiTFzgtKyXZbZm32lNc3ZqGPvb4nsN45Y5oiD96Jz6rif2HJbUj6mCf
X-Gm-Gg: AZFdTZd2nZnzkJZLfX5y/p2r8jkLHGnls2/7MbfYC0nfS5UWT+ueFASTvSvyVvO1vtn
	bvxTz4jIChGfdcwpLXecIJLbFK0pkozPAp5jk2SYDfsnU+lL5/xjCgWm/bXQTFrPpeO5wYqRl7M
	NBCeRRknZcIyrLkNx8HE4ww1f1FqnGcC6ysrBewLNhJuxJ2q2W+4TC9SgQkZtxPn604s+C4e9BN
	wXRrXp243mzwfjeC/Pa+VE6wAz0thXzOu58AZ4s6DcM9dD4hXorcepjpg2SLGg6ObQe/YmMHgoR
	ub+E1MAnhExkD3MVXOBreSEuvU9qcmdl3/zYPiQvNMBzUWhUZ9I1BGfdwoFkcBz+K0ZzAxDNAsR
	Um19N/Mi/7FG2/uvs8kD6Bma2jFq7HOiU+ZFx9nYsD5Px2aRPwWtGt2oKL1/6D2p5USPsgTKFc9
	hOVK4lKFjIxiYlL9II26hwDZ3R4R84e/GMi13u5L/EVxsB99Spyl8+EHkxnxh1Vz0OWtaD+d3S+
	xthArsgpCLbBtbL8FkERupcmxbYyCqIYCp2+Xvatc6uycIyTo/m2mgGm6PY3oT517UggdmV1mwE
	yTDdgvc1UVQoJ498OaMSsR86h/ODOYRDGc9+n/DXBuYm0cVAhdezyKDooha06McHtrobbW2g7hT
	94H2WIzhQS2GhCjmSHcIPSlIv9efJsAqOjIyBddSbfNmGEw==
X-Received: by 2002:a17:903:22ce:b0:2ed:b7bc:d2a4 with SMTP id d9443c01a7336-2f49f5fd2d6mr16000705ad.62.1797086593877;
        Sat, 12 Dec 2026 06:43:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:8143:e8f2:f13c:47a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm4177375ad.51.2026.12.12.06.43.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:43:13 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>
Cc: Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/3] rust_binder: report BR_FAILED_REPLY when reply fd fixups fail
Date: Sat, 12 Dec 2026 22:42:47 +0800
Message-ID: <20261212-binder-batch3-1-functional-v1-20261212-v1-3-4b0c320f9aec@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

If prepare_file_list() fails while delivering a reply, Transaction's
scope guard cannot notify the waiting thread because reply transactions
have no target node. The reply is discarded and the thread can remain
blocked waiting for a response that will never arrive.

Write BR_FAILED_REPLY to the recipient's read buffer and end the read
when the failed transaction is a reply, matching C Binder. Retain the
existing scope guard handling for incoming synchronous transactions and
the existing cleanup for oneway transactions.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/transaction.rs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/android/binder/transaction.rs b/drivers/android/binder/transaction.rs
index 48ac942bb75a..bd93a1393c60 100644
--- a/drivers/android/binder/transaction.rs
+++ b/drivers/android/binder/transaction.rs
@@ -670,6 +670,12 @@ fn do_work(
                 self.data_size,
                 self.offsets_size
             );
+            // Reply transactions have no target node, so the scope guard cannot report
+            // this failure to the waiting thread.
+            if self.target_node.is_none() {
+                writer.write_code(BR_FAILED_REPLY)?;
+                return Ok(false);
+            }
             return Ok(true);
         };
 

-- 
2.43.0

