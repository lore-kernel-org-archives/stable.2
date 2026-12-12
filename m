Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086586;
	b=aSvJEgooLj+YalSvwmfyxM1emD3oBevijA8+HH9lwuA5OeOM2IUJK4j3eUw+P+fFN+0k
	 0OFeKDZcX/hg2zdXJBl2r9eOjjSHcPMvV3S3pJSVk34kBUQ/UoRBGluZvx7dRrBSn9kQl
	 diZCD9wMMSI8P6YdkPBUxcRbNlxUSzCZVKSFAEWCMgfzhZvV8xQWeSj8Od6igpbLg5I//
	 U6qOh+ooWt1rkeauRzrB1Q5xxI28Kb1pdVyUBl1J3XROfS0zaSD6B1U2/VSPB5hNptjaO
	 DA5D29jSsVGY1uPTysVbaQcEOj0qBrwa0B4osb4fOT3Of4M9vPHAQIN91fQIePGQDJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=fx7+djfNMSUkA5oJxStEyKt6h+RqLMWclZyVISKYsok=;
	b=ey2X3oAwggNeAiSgAkEaWVeTj4gaNcf6AYHX8UrU19Z/5p8lgy/6QMmpPDAqgLz0XN7u
	 Q9f8TeYSodzW6+vNExeI2C+TDEOt+Ian7n8KnxUIcmvLHDJILB4ls7dzOcWdxb4oKnxE/
	 oS3nhqBqvgescpMOAzYtJwwN5AWw8ht4PZh/e3BQ0+owXg3SWGsukwuBiXI0RBf8Uy11Q
	 h/8fTEn5O0NTj1BtjvbBfVWxh//0oSvbNHU3BSMrhzEkjAGwX6Aljgh9U6kzXgs6NJYbB
	 J078llAoKAGFJBOGsfFeaL2GIY9Cn/07Sl0A4ZvrG3c/KG4iLYkxfXNYRMUzLHDRFbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzxdvA7b;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5939F606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5939F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzxdvA7b
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1265402a91.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086585; x=1797691385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fx7+djfNMSUkA5oJxStEyKt6h+RqLMWclZyVISKYsok=;
        b=qzxdvA7bOHqbKvLflO78m0HMv1pw7m7N82TXGJEnHIsHpqhm8Mc8EHG3nicYAUZzqW
         9FaImYcdK4EcvFhnQ21XVJXMScQI6jRUBkRMbxKFoCAslOJtX837AgYEtNuVP1j6JoJO
         GDqkayns8fM77oIZqjckgsLlADI8sIO4TbWXOofc4vo0XQgAlRcxzlT6VRHbKqsqA5QM
         yPwAHjYqLVvlIiLo1cKMRj1XLDWTBtO4FeF8tYcsCotz+vHXtSgs6n07ErakuXQClzam
         wOjS9B/xLGFk9LcKbucr9W0M+LHdUjvGsaXDUGM6HOJXG4LLQhoI4CQnWM21sZp9Z17o
         EpAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086585; x=1797691385;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fx7+djfNMSUkA5oJxStEyKt6h+RqLMWclZyVISKYsok=;
        b=NzxaHACwMhwb4XuPmHwGEerhg73fWF7cYwKPMzn2w0m1pD3UwtllFYQVGPyG0YzYQ8
         +2ZY54F4J5sy7Fbd7rSoBZuKaFDzeAFCFEv6OwLG8NvJJSllAJ4697N7C2xurrO5kssb
         d1rVhv98byYWXYeDdSwMb5p8C6xRiN22/XExCIbCGxBPKDV38uGvbtFWK/iLBZFmZuZL
         5eWWjoS+uVEbd+aUQ760ZLuP9th++O+s4hJNu3ZULzI23Ppk0O5rCQFaXT1wsOgdJ0Nb
         2S9Q0EmoyaGsHAYCn1GV05CxDUo0Xk7zjvSYBWcYzeIPac3ZeHRMebxcE5WnNf+INPGx
         /Kfw==
X-Forwarded-Encrypted: i=1; AL+hErEhvlqTebuqh2JwpsIn+bttGJtLlZNWuMqb3Y0VG0LfODMPaU+gdPMiSTwY5VO/h8XQFSUZEWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB6KF8OUbDMCy0zjBCTN0RRL8noGrBzdifPxXVJlCrhT9xMTep
	gDgcwhybzjP7OHlEV47Fnr3Tbz4z9B7iK3bcmdWkjPDDArZfncSJwI7u
X-Gm-Gg: AZFdTZfhgulwmrrQxVD4MRtcIINptnRnuyVJA1xFHSDAFmikAlKyaBYkD1JxX3X8Zbx
	FNKRum1M51JTynyAT0I43+3SV/bej3+oHLjq31AAMfxrjOmimhcpmRS71H+uhyjWOaL2FSFpwpI
	ryDdq7CJOI4LiCOx/F5adNandEoi8k1p4VEShkvQe7NS0c0r/FBy2iMZPXxBxin1uyRcKBAZamS
	LtdTvJfoHRnE+sSGuaS8vNx8VUsyp0EcKmo/QBltceUI3T8B7oTcbtkxMJVPB5MRxTxsJB8zCgK
	DgSNbb3WnXCNRs2UQDbrLCeVeRbQqy7HYcd3Ijw7ezDzx9VdgWCAt++rL2TiKg3IOgm6hoSBSty
	1benJa9GBlODiHYAOg9ff4qXSIZLbFjtyW1ogpeIT3NnoD3dTQlJdLT4v5NLphiLFrX2Z8VLLcd
	7VxXAtIJMvmfJc5BVlYyAlOjcUGU/hh2P5EsNofK1ZMpKlGMt976mgkm46HCXwErigEJUS65tBP
	whzhF+Jhq1m6jVIiRvE0wI7Qos1VzFrLvPmmRpH96/G1bGkDZ2cfTJtWsS4Ptn5P29j1zg4neVy
	cBMnvqRqs2ImrBlhspZKMb82z2N+3wbkp1Z64Ol4qmSvdmjbzSowKBTT/bUji5KN2CLN1YdhIBR
	mjDU+UGHUbOQzqGTFPqqV10A4
X-Received: by 2002:a17:90b:3f8f:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b8ea0198a7mr882950a91.41.1797086584687;
        Sat, 12 Dec 2026 06:43:04 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:8143:e8f2:f13c:47a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm4177375ad.51.2026.12.12.06.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:43:04 -0800 (PST)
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
Subject: [PATCH 1/3] rust_binder: report death notification allocation failure via BR_ERROR
Date: Sat, 12 Dec 2026 22:42:45 +0800
Message-ID: <20261212-binder-batch3-1-functional-v1-20261212-v1-1-4b0c320f9aec@gmail.com>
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

request_death() queues BR_ERROR if allocating the death notification
fails, then propagates the allocation error to BINDER_WRITE_READ. This
reports the same failure through both the Binder protocol and the ioctl
return value, and prevents the read phase from delivering the queued
error in that call.

Return success after queuing BR_ERROR so the error is delivered through
the Binder protocol, matching the C driver's command handling. Failures
to read the command arguments still return their user access error.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/process.rs | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..15f829d4ddb6 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1278,13 +1278,15 @@ pub(crate) fn request_death(
         let cookie: u64 = reader.read()?;
 
         // Queue BR_ERROR if we can't allocate memory for the death notification.
-        let death = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
+        let Ok(death) = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
             thread.push_return_work(BR_ERROR);
             binder_debug!(
                 DeathNotification,
                 "BC_REQUEST_DEATH_NOTIFICATION failed due to memory allocation failure"
             );
-        })?;
+        }) else {
+            return Ok(());
+        };
         let mut refs = self.node_refs.lock();
         let Some(info) = refs.by_handle.get_mut(&handle) else {
             binder_debug!(

-- 
2.43.0

