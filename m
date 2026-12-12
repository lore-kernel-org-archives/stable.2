Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086590;
	b=TLSPlzUZxjL6NksCkRQFVzxc76UCOyg1XQFgplkV14zpJigNsLHNFux0LojMunNaJIq6
	 g/SZOrW/c9Gf91X0RstgQ5K+blDVU5ExyBpUia7a3xVmIb328z+ck2Ua/R+qJdhnFPiq+
	 UwpgnXhe5+1E3JPs/t77+hpz+8LIat/RFRulne/llo8pzO+Zn2CKfWaQKV1RcBiwp5jRd
	 Ea5TEWQ+nuyXZWW5UAk5c+kypUnXiuka4aGooMDNYD/SXiYGgNtH0yi7azWRAawzgxx2x
	 mQQLHoJrK5OBzo2VX40nzQ0cWLWYo5k/0Y6njRANH5gBi0YKheEQEmcwVbig9QVP/cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=Tjm3lzLZ2TTdzCxxS0ANdFk+V4Ao7Fcb/CaH7d2baRs=;
	b=EguBAYbN319FI8RX/EEXCDcb45M2FzUZ8Objct0ntl1wF/iNuoj5373GoqU9OxninUvi
	 TUsnHmcLIuDWa8YBl86eFI4eSoGY7rSlFJl5dk825N5Uum6oLCc2mjVL4A2CdluFpTYM5
	 WOYHCytjrQCw9Pnl5XAc/rzgGnUdD3goUaaU/oI+PCtQFEIqYuNGNV/5wVJnRHBB1ejka
	 pZeQoo06YIJyKN1/vktguh8HwU/paXWSIcGf7kclDwkvhUkc8hXC0oUOBapEKB6kBJJby
	 6hK7T8qOvNNaSBmcLz9ZsHK4TAjAdBm3U23Fwoby6gj6uKFfBSp/6L8rVkGpP9KetlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQrEaL+I;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9B1606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQrEaL+I
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0464dd6b6so10358525ad.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086590; x=1797691390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tjm3lzLZ2TTdzCxxS0ANdFk+V4Ao7Fcb/CaH7d2baRs=;
        b=eQrEaL+IPJ3KsVv6NY/tVPlPBlEVhqn+mjSbcVyesfrSfxQ4kKnXmOSWU1/CH36VA8
         bF3prdf4rIULw+Cs0/RK8k9ddrTogufcQArf0D92tIPevMfktjVhwfTfCl1OGIiloZD7
         12pNKYHjY84P8lygmLOTsWwDQ6NIOzqwiJURBkoH27j9Cfk9rTie5luKIXGb8o4cjWUG
         BHkc0ZLqpiGxI9FnsCUtsfaK5Popd7ENzhqOiWZVMjH/kM0ie8QL3TQymKJvUqLhlm0e
         OQqMHH2TW8cjowg78lOaHlKEd2UdverYLWtIa2HWVZrVMo2jDW3MDc6rfqhrJplc/lv4
         K35A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086590; x=1797691390;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tjm3lzLZ2TTdzCxxS0ANdFk+V4Ao7Fcb/CaH7d2baRs=;
        b=rzI0f5TX1Vhr3dxf8uVVqjC86QpsEvC5mwehQQ2CkMaVbFSgLLCA/n9jZ+8LX7qtU+
         z4nF3JW3Z87/omuelXsKB6w9fw6SMe3VzoA5mC3MJA6vrxdyEFVboTN5wzt40MXG80J2
         UOvfBGXP7E/itQy138aFU/ecRQNxKJ/iL/KIPrLNMQYpikWnmXbl6ru0TScKm+zBIS8V
         3YtAj2devYtjfk+V7lqyo03LZReDUw5Hp0XMbC6Uq1TxAssLJifiA72yDReTuEhj70F6
         CUrHzWyjyzah+xzlJIiFzlQZNWnT/wJ+Ef9dI8oRVJ4jyAld6htuHMRx1zPzvX2S68bO
         cO1Q==
X-Forwarded-Encrypted: i=1; AL+hErFTfNUmVXRWNMRjqhMJqHadVIfHcq6v4iCyae9TINgcBdQ6JJ7WikDy2NwbOf3EcXvNEcSX5Lk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ3EuUc3wo1LGPEViHkSf7zjcq5xftpWHm6ksWxo7djq4VacIM
	m5DyGF28uGG9gPYnqC51ocMCql2DzX851qRza2ClPXEna738ZZQIjXtK
X-Gm-Gg: AZFdTZe1Xho7jNw+q6W6V2z8zDY/3jMqj/f541xgfOZWbPYDS+q8fyKXSxQ+qpqDspM
	dkJyMasI5Wl90BQN6448Dtf2jHPz6RCEs8ZFUhkmWFBc201i2D4dNZk/miF/dJx/q8f2N8Ge9Cj
	1LuwdXkzXduGYqFvKZc9WhxcaH0f6RAoL2zkqrZeRZAhG17xOepsjru87yGc47oWRFeBnu4o2jI
	9+/AM2FA/TpuTU/GnLfcqAGge3ZOLcbVfbjb2eHYl/FQreB6fl0QrGXd2sIHXPY+7wZn8OeZtWi
	v7RhXPIZ0xbK2V5tEmhmiSKnXzwU27FR35eUOgjSddW+7k0sB+23G3OSmDfvJpyXGWpOx7xc7RO
	saRslCTf5LpySxVabKbnV2tqZaBwDVhXbmRmqkevtoFAEdj0xijXS0mu49ZzbAYIaXxm2ePNnpo
	wmqJtsSJn4+n8FNmIoqooTBxWvljo4VMYvkqeF9qv6LROj5oI70NFNza/lZizq0Yq5cUqF1svf4
	DG/ty/VjdF8pyiT0fe4edti95+tnCrT8LjwYow5992uels8PxfdB3FAWpAZD8lzN/BkPjnVbSRB
	j8XoB2Xq/lu5pHJMSJtJyhf3/M3yZVxWmgsZBbLD0WrPSUAl/OLc8HSEawRAgNv6CyNuUNfq4xC
	rhCOocrrm4Fxpkq3K8inXbL4G
X-Received: by 2002:a17:903:4688:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f4a92b78e8mr10362305ad.29.1797086589625;
        Sat, 12 Dec 2026 06:43:09 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:8143:e8f2:f13c:47a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm4177375ad.51.2026.12.12.06.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:43:08 -0800 (PST)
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
Subject: [PATCH 2/3] rust_binder: record extended error for failures without errno
Date: Sat, 12 Dec 2026 22:42:46 +0800
Message-ID: <20261212-binder-batch3-1-functional-v1-20261212-v1-2-4b0c320f9aec@gmail.com>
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

Thread::transaction() updates extended_error only when BinderError has
an errno source. BR_DEAD_REPLY and BR_FROZEN_REPLY have no source, so
BINDER_GET_EXTENDED_ERROR reports the BR_OK value installed before the
transaction despite returning a failure to the caller.

Record these failures with param set to zero, matching C Binder and the
existing reply error handling. Leave the extended error at BR_OK for
BR_TRANSACTION_PENDING_FROZEN because that transaction was queued.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Cc: stable@vger.kernel.org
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

