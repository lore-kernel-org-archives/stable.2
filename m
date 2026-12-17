Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474016;
	b=CYUGbtJZlSa884xBtGHzLtT4GD3vUGXs4yypt09+6uAQvh/2XGqF/WduTRyehWeVCMsg
	 UJHkl94zntfRUCqdiRlIopMwAGF2oW42yvTbH1ed/ARENouIlT+Sj6goDEH3RHzQsPfOa
	 ozrDToi7zxLX6lIVdWb3K+TTvLoqr1aI/IIf1SiYiZQwZH7NTqxp+2E+HCUxXTXtTqB4t
	 NU1MJzk0aj0YOdRQmJXlLSUyxXPIO+8w6W9B2hIQDsfQt5SXgKUoL86zhBQrkugjwpVfg
	 xMpoP+QsseQt1iuo+DMAvHku/6N6BgReJPhUZMK3PDK8Hd0ZyXQfE9iNU3DGWTHW1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=TSHX73GW/T0y4sBWJR3XgE1CE1xdJlTDogIA5gH+wWs=;
	b=V59mWGOrPTOECd32db8DuPrRGsnWTf7arR8A+cX36Om9lJVDZ0yJ0Q/gu9+GKXHXUBXM
	 z55d850p3hqHAbe5SpByV9NrZdu2tnY9473y46C7vG3HSoHnvuw+PPvYgvYTIJHfBP6L/
	 hPUI+vKD2Y+2AfNXY57ZQXf5G/MuBqfmHlpeQKaNFCQLXadcjr7GXEC6wwvqjL0J226Nw
	 7RMIRJTZbYZM5QZcdv44oSe+HZ3yZxHLuKdqUzgVWsJHPVKW33YXqlh2mziZ/N24OJf5n
	 48tXVXvFetVtaGYsh/B5bsRY61rYlKuCwo6AMqJU+sTrffRaB4bDmNfMYFQ6VKlaE6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8oSk6lx;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37ED4606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37ED4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8oSk6lx
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f066274caeso1403975ad.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474016; x=1798078816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TSHX73GW/T0y4sBWJR3XgE1CE1xdJlTDogIA5gH+wWs=;
        b=r8oSk6lxQVQ6AKuQufjmDLrIw9Vef9HKIkqfYNnHoc0SU7r8cSzuigcKrODvLlke5/
         iLklHy2n1UTrWwpIpIzG4M7ITkctwnWfmD0pxOj3KL++v3EvkIzPSgXn3k+vU71MeswH
         qh2c3ZAaLP75c7wey3KZsIhHZw/PNSbtSlfG4rEl7Z1Kc/p4IBBwnZST78fhKLfKmVGK
         O48DPqGbTjT1uH+9iMWeqHSs9cYnkiH7j4+w9GsPipl42EbKRRMBNtNywfJ2o/FxpLzd
         R2l+sExJNktjlbtb2y9wMoSzwxviIQFOMAJrqyWkreE3PNzl6gzUI8ujEOO3BydjtiKF
         a5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474016; x=1798078816;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSHX73GW/T0y4sBWJR3XgE1CE1xdJlTDogIA5gH+wWs=;
        b=Gu/6Zy81vT9UHIyWiXbonrdXBPun565KwulBxTPD/7J5gYw6FR+pvSqkn9uj/w+vth
         qPScQeBoT/ydjbulI0OsrUEB278+6wqx9GCMPOz1COtQRdctq6d0dZh6PAqVJIuUR6mO
         VTULBHW3uCYogLzstj9Rs/lp3QjzpcL4IblUxlB+ELF572HqAUE/fO+5+NAGp9+XysLm
         lRjPA1M2n6sOqFeXm84UTd/VCD+IFCeTgfwskay034D4LT4BVwM4HN//wUGCiFb7pmLw
         ODlTCExwv+sAT/jsjjpRjw7j8SHtC9qHxXyZD7K3kNeWKncE2vkFRs+AlrSu9vkeURqq
         MzUA==
X-Forwarded-Encrypted: i=1; AL+hErHjQa1Qc0ukfTi+oMjZLQycWUHBh2XOiiCOYJbkoszXgVUUTLGNYycVg59wcgC1QKBoPapfy2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1stCcc8GldeBU//kfuK1m3PHzuQ6UF94ei83YNlxxnucOuLz3
	5NMEEgBUn/X3uJZcq7wf49neHeS8yzSeL3xb5n2tOsG2qxmkznR/7gDA
X-Gm-Gg: AZFdTZfJT/hsIrEibF879x13REa800wdmlubmMkuF7Fz+BPIW1re+PwZNMxvytEaM00
	CB8STOk29lY8/BP5m/YJwndJhRVlGGKdjh0qplS6qGPy3+84sKgDK8yWUp+ZFGC8WCn0GZ7n9i0
	4YnmOhf0/C40I6sDtK15CNS0NoSAhIrho9GwX0TVkx6fSAW11/FR/5mBhULEKqem4OUKDsV5dG2
	0kWcFnlgWe0ySS4DiXMtVX4nn9YSnCH/dbX/v7/YjgVGpEp9gn2kBmJWMyhDz5fLFaL6Ov+AoKm
	WI/DIaNvPhfOndFILGeKSiBGyTAE1V8YDSFvbzZ63O+h9sFx1bJMlPcXelGw1FjWkJ0UT4CmMyQ
	cI8ZSJ/V0b4bt2Edc4o5syR+9E5pW3blk/e4qddsc6kN8+QB1OCwTnHtkluAvtshxv1DxGVxNjM
	5oFYm+HdEu5YPkW7E4Z6NmPhFsvlJSzDekIWOJ9moxa/Qp10KRI9brDOKERlkbojOSwjG7EwaIB
	3ymls2eKkTzoByCgWHFvn5byOPTgpalnH7MiIOZmq5KjOGx6XyIaQAfIBEzWcgojNAmvjQ9Y3Xk
	ocBpoiUgBIUIiD2/Ukw2ax5mdeawTwYespzTy6kJ6u7Kst2apLRE6CDpK85LsKCFbWlLjvOvpwX
	t67FuzQXjorQdFD59xtrDeGInleWu6a5Vs2kW7KBwqbpsQtM=
X-Received: by 2002:a17:902:e851:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f548b6c25amr4052215ad.13.1797474015553;
        Wed, 16 Dec 2026 18:20:15 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm65400405ad.31.2026.12.16.18.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:20:14 -0800 (PST)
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
Subject: [PATCH v2 3/3] rust_binder: report BR_FAILED_REPLY when reply fd fixups fail
Date: Thu, 17 Dec 2026 10:19:25 +0800
Message-ID: <20261217-binder-batch3-1-functional-v1-20261212-v2-3-c3e885630874@gmail.com>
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
Acked-by: Carlos Llamas <cmllamas@google.com>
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

