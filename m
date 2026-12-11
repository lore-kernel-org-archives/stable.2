Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994474;
	b=tgPEFAUfaVPRDZ9RteWZKKKCFRZt8GoWNj5tbgSKPCb8PAm0Z+7oC2zQ0xYNGRAFdZ/q
	 az+wTXrLK0xb3owjklH+AGF0oiePlvUyLRsvDEWGIXS19dKZLG/XGWh3DDCnMnzjUJ2dT
	 wsA28r/3Hid1Iwa2xn8hpq4snYVY0KtgAI+gjavluKGhH60kh9YLFU2fLgIj1r6/LnCQ9
	 6sjv2QHeY0/K3MUL/3P8XCwZN8QgapDu/SmUjGg2dfbUN25zRoxORSnx+MpwFo7w5ItC/
	 3u5VK/xnZEkNoUqthXQhnoJ5r6iLwG0vr8vR3aISpwM8KBUTZMkm3lWAMAoa/hhUGCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
	b=0Pao+Jwv+/5R6/zkV6ZuI5tO7ecRPAay5L04rdbhQgqtkc9N9+Uxz3vlaGgSNa8w9jiJ
	 8PPs7REF5WcabHrZs3yFfQWCzGf9CBPhICvhQFeeTZniL286V3QS+eVMQYHjcb0ACEr6G
	 7hcCJPDYU2Hn9mFr7eFuAIvszdxYy6ATKH6NupFZp0hb5oqIGsnvA1zd9h6zIKjVRXgmF
	 X7qudSTkPMRtEX0f4Fwsp8znDfiF7CzeKy52oruY5BkHwl/gmoFrsHGVaAJDczo9aYCpL
	 pUzOf3+YKSX4JadtJ/9RWaVk3AJ7voUF7EC94qVyj4H/pPeKvHaPMZfw0zfNpY57grA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsKbfncX;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C1E606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C1E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsKbfncX
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso548803b3a.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994474; x=1797599274; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
        b=VsKbfncXKZ7/lRcNBi4xS9raMcCvPove4GOplNlSD+4IHDxqy4rosbfYz0CcEDuM4Q
         sNLaFKQX2c8HF9jWDlcWJUH9gnrh4tcEvUU+nwJJpwt1tf42+NOL+KBtKedXoL1iZyXA
         uUUsV+23c49cvTHgHQ2QOVtMN+XTYOC4BRMqX26Ht1pIoVP/9W2ogil72Qu1UXAng/T3
         tvSDVAHjGLDE+WAuDdPXfE9r5qM6fy1/cFY2E0nBqpArrbAi2ACO74xyawpb4JBKg06c
         9ADI6tiqshF6Ia7eI9wp2IFz1aVVEaPC4A1xJrNyDIN4y05hTo0veSv2hZJOpZ/0AsEQ
         6Whg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994474; x=1797599274;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
        b=dNPYW5uDfbxp9JVHWREoG7BUMkJB0/Uz1Epyi8ikbgUnYmsUzYd0H4i7Ecx+MyywUe
         mJrQ0zsYVxYBEa/c7CAbD+1L8hwfOFTJO53TYtLTDLYxaG5+NmRN51sL5T3H32Ca0Irz
         n0Ts6p42g+rlxU66H4VlO8K6zgQMjVwETsve/W2AMPtSRNwqDWeyA/gcznLj/C9cBZZJ
         gS3N0kcjW6yPs3ndyElUdnLADZ2vSsdod20hY8IraNBDHEEHXJQNaznnSdhziu7+JZkF
         g/5DpGV39bHrEU7iFpyLPuphPMcqIt4BtZ+sPKV505I2rjIvB1SB8Bl1uS0EPM6rZoUN
         ksAg==
X-Forwarded-Encrypted: i=1; AL+hErFIFro4RobNGBkH1e4qoAE+QChVXSWl4j1ZznT7MltmK5zuSMzWD15dYo8SiwL2RnDge9FRXhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8EIiNxiSmrD7NuqFDM7jf1gYyGK/fjW/fxCgQKWZbqS3h7jaA
	EQBFXg/LYg1WCNTzMdReTsyTwAYYOpdTcZTKsYGus7UVDgCTalYYU3hY
X-Gm-Gg: AZFdTZdCl2EWgjJ25ENCjsrUds10QaLarl/97Htz+sTJ3ZBx+5SeghYEow72F45UObB
	B8hDB7tJ5p1WonyzxlmSOK9w7+156uH3tv/empA/uD0xvj724cxl/xQnwvwMXr8bo1YCcM7FQrA
	K7jOs5PzuYLsHT6yVJewqfO2prB86C1ZUdEl9d+zfU3QeyaBq5wpngxmGZFe//YlDigh36qjIsd
	LmZtdRNB/qtsz1XUfKSyqMX/SeMX8lEscjf91O54iuluMazKLInBg1AKj5a9zZh5y1tXgXhKlj0
	aRlrEHbC3y0zo225pWVKtOv45aIJGWaKSXeBTqINR2mpXrh9ITbkZnk3h1IxkOlGUKUFzglUdvJ
	4D4Km536YE69pnrV7z6p6gYp9Lk9NMKu5bmAeNc1uZgUHkRwenikMMfzk1NmxkMzQ4vmaaWO44Y
	fc5FvfXMtS5Rj5Yk0BDWEiy80NCUEsobqn6ncvGrItscqrkCZ8JGY6t/MzgK1xKAUYcYEJWWPRn
	fgGdWbYhw2h/L2GB3UAoNlKcEMw0zKkHVjhqnhWOPC6n+0Fk5k5kRTwegbkRLr/bVVW/KlCBSAo
	AziSTjiw1oyMtbkBL4ciiNx5nK1TUHUOHyudt9UF7BN6aNUIxBkPrNRjKEbrL8JD5vBZw7zNvig
	+DXJrAqLBoauZTK3AmRfK6lmK2Q==
X-Received: by 2002:a05:6a00:10d2:b0:8e1:1016:4835 with SMTP id d2e1a72fcca58-8e7c8c4c363mr2968600b3a.37.1796994473660;
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2550957sm1767001b3a.43.2026.12.11.05.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: report BR_FAILED_REPLY when reply fd fixups fail
Date: Fri, 11 Dec 2026 21:07:42 +0800
Message-ID: <20261211-binder-review-24-v1-1-e6503ff49167@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261211-binder-review-24-80f854d97bc7
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

If prepare_file_list() fails while delivering a reply, Transaction's
scope guard cannot notify the waiting thread because reply transactions
have no target node. The reply is discarded and the thread can remain
blocked waiting for a response that will never arrive.

Write BR_FAILED_REPLY to the recipient's read buffer and end the read
when the failed transaction is a reply, matching C Binder. Retain the
existing scope guard handling for incoming synchronous transactions
and the existing cleanup for oneway transactions.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0024
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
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
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-24-80f854d97bc7

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

