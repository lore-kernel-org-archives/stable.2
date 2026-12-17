Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474000;
	b=uAeQJJjdXgsAPPafG4+HTWe8UQmOFxjItHGSNy142J7pwOizpHUFfPcJTylpOYixUrRH
	 KEr1yBK//ATmZ2tnnhOVC5AcGEuOr66+3/onhYG3tl6k6HWjKUcHYZduPJ5OKmKLuyeUB
	 1UYXGjCnikL51yYA9wyxHb1ZZp6ScbGOrQOYPLSgC53eKiftR67wAwQnQpYbFk/RPLArT
	 8W0kBvXQwU8g1vS7aqczOE1VdZEw3vil2/Pj5RdQTTyOHtHCK9iE77Hdcggt5p851kt9W
	 i56+5TMAZVnS3mTIV0e63Di7ZEsnWv6UzqZdRN3OrBA/KM8gGfx5HNBL/DCi97eZT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=aJV61CnLe/PnyknNzf3oMU0+fUBgcR0WVyklT4ntJh0=;
	b=2chcSYkBf+1+E7iX3Q9kGjt6POfu3mJqcaR5tLgQUmFWrpCCdFcoTU0w4plzExqO9fO8
	 lcqN/gOIyzyXQj0a1HX5z+ycGVQrz5BMw6cr+Jhjl2o1YCPRuj/ec3JjsWQ2ejD/0FiEb
	 ACUR8CnYpsiyjxCbIhTbDRMSfNrNjLiCmqlVKjZBaN+mW7i5eEEEvYmcycfEOpF6jllHH
	 DH7aZ1YMmlejHX8he8xQdQx2tMjiXjjeJcJrQ2FP+68o/uv+iTCERJxZYodsIvdaPxI3v
	 VuRZbCI48iQ2DJi9Ln75Q/fgeMIkzvAzYYRcgjb5iBpsp4Z5f2pSODLVrFgms/9os8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYZ4xm2Z;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BD1606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4BD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYZ4xm2Z
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f1d18fbb98so2004005ad.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473999; x=1798078799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aJV61CnLe/PnyknNzf3oMU0+fUBgcR0WVyklT4ntJh0=;
        b=dYZ4xm2ZXO8CmFA8MtAXLP/JMsWgXgL0gBy5zjbwJLHeiXrib98sdtPIxU29cFoU8s
         OgliUeE06+stPjyDNGDAWFXh1USyvm0UaMRuopSPZnwd8j963+Cv0y4YB87fDUBan8fU
         OppFuA6DC3ywuxq5qNn6T/sKyDvoqyI/7YcTs7U3KuES+5D/49zGUFj91kvjXfR6Mwm7
         NM1VOPfxnyyTygry58hoJKRNJmLg088cJA4ZM8p4vInR/JolLZw5ERvTvPmR3Vhuyidg
         zNh/F3D1kpM8kARDXRlhEWoShYXJAtO1lEoXmTxR/dPc4V/tTbH4Gt2HN79S9pql9NaU
         CGog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473999; x=1798078799;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJV61CnLe/PnyknNzf3oMU0+fUBgcR0WVyklT4ntJh0=;
        b=nCTvyTZBtGoAWMVNRvibxDJtFYkVryekWNUBsfe8k5+iY4LhYrkbMVX/MmkOcC0KdH
         xnipwM8cGq/6YAOCyJIrw9fA1TriZ8pSPy0QwN2vybZYFqKG9LTLdY18yrE4BL7dTW+v
         IRWRMxw/dUrBjXfFr7AjAqlnQEFoH9w4zn0IVMlUIlM5q6LIdkg3eiigofG9WwwO1/Ih
         FWmoWZKy7sklKgbHnaPNZ9AaLvlKIfwiH05rP8wf5wcpmx7dV6C4VEivktREI5+aycab
         J8zJHnPysEglmrOalyLshpn/es4BU3qFOxR0G4ZkETI57eLO7DgiFUv7Gr7J8bpoJUMB
         BZ9Q==
X-Forwarded-Encrypted: i=1; AL+hErFiVU/RLQZB5Ohrh6Y7AJxyPvXKrux6psoZWKRk52Hv6r/qxwQLUWxBr071s9nHhqx66LyIF4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBa15/5kACUdJ/M8cIN9hLaUcDNwdkbid1vuq0YkfQ5DGkE2QL
	zI821DS1C43Q9A5HqwVcUuAEU5a92fVrNds1zBQabkGC1HX8c097qKmI
X-Gm-Gg: AZFdTZdXeQz+1zadVZb/U3RP9qStd9dKLMEr2DHZR2HdzUuT54x7RNqj43ae1qw1YvU
	mETR9IlsA8PQtwe/COs/HseqhF8U1bT0gmOCsoHltP2zQKZs46b0vm8HUfB3hFbbqW1IQVK9QNW
	80s4PHvpyg6IRio0rl7He4UbnSbA/0Rw8EH5n/FtdYieZ69a+xjFEuXlIJPmW/20zDmL8N84CZ6
	+vVwF0YQDU2rfBz3D+ZKziIruiEi0RVS8dscpEWZT/1Erl70Pv3k+Q1gFg0nixZHD1mEcD6s7n2
	eFSumUPJy1i6zSef31HMwGIJqURqFW3BrTlXcjRk1VzwFjbPLVaBwZBO7BgZB63WKasz5Gzs6JM
	G2W5/mkbe/1FMDyCVXEcDGy010lmjiAcGbUL0QmJAjYMsOnhjMocOOYMFqDhNaG3lEH37aqoOCI
	lJeuo0l+zXlnOu+g5vlGZJpnckxLD6QqttQtfm2+B+LCTg8bMLW538vAIHFpMjcbfCaaLW7Hg1a
	9vcDGqP0+Puu0fn6RrT+MqQYJthiOcPFmiD372lSK+D1mydTLHTATCbulRIKXL+BLiqdIX5LkLV
	vHHbYasSEcJ4cfAl1aGJ6TpyoAfnKa98YXUnjYcsDhiYpXT9am4ZefEhbUSjZ6D4Ol3QBLMyep6
	17NTf2pWBSJDk3SFTc1e3enPUJBEisDhT/nEvo4m4FMZnI1A=
X-Received: by 2002:a17:902:db0d:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f54902556cmr4336925ad.50.1797473999003;
        Wed, 16 Dec 2026 18:19:59 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm65400405ad.31.2026.12.16.18.19.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:19:57 -0800 (PST)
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
Subject: [PATCH v2 2/3] rust_binder: record extended error for failures without errno
Date: Thu, 17 Dec 2026 10:19:24 +0800
Message-ID: <20261217-binder-batch3-1-functional-v1-20261212-v2-2-c3e885630874@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-1-functional-v1-20261212-v2-0-c3e885630874@gmail.com>
References: <20261217-binder-batch3-1-functional-v1-20261212-v2-0-c3e885630874@gmail.com>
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

Thread::transaction() updates extended_error only when BinderError has
an errno source. BR_DEAD_REPLY and BR_FROZEN_REPLY have no source, so
BINDER_GET_EXTENDED_ERROR reports the BR_OK value installed before the
transaction despite returning a failure to the caller.

Record these failures with param set to zero, matching C Binder and the
existing reply error handling. Leave the extended error at BR_OK for
BR_TRANSACTION_PENDING_FROZEN because that transaction was queued.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/thread.rs | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..5f60bbaff681 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1337,11 +1337,15 @@ fn transaction(self: &Arc<Self>, cmd: u32, reader: &mut UserSliceReader) -> Resu
             self.push_return_work(err.reply);
             info.reply = err.reply;
             info.error_line = Some(err.line);
+            let param = err.source.as_ref().map_or(0, |e| e.to_errno());
             if let Some(source) = err.source {
                 info.errno = Some(source);
+            }
 
+            // A queued frozen oneway transaction leaves the extended error at BR_OK.
+            if err.reply != BR_TRANSACTION_PENDING_FROZEN {
                 self.inner.lock().extended_error =
-                    ExtendedError::new(info.debug_id as u32, err.reply, source.to_errno());
+                    ExtendedError::new(info.debug_id as u32, err.reply, param);
             }
         }
 

-- 
2.43.0

