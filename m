Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344729;
	b=EVTdeRaVnY98P6cRvGoFw5JXGgIGgq7M26df/2alSNEsAITfBMDfH8C6ZSXZ6IpTfvN3
	 TS/PXjhk3oamAAcLw1/D2qDCegGWsLnR+HbnYMuT+6K9ST3L0bgS/JeFIRS3FdK8S+XHI
	 o/0VeUUQICQgi+f2c615EY/74/M2tYOU8qYjKq1JcAZxMxWq7EHaz0g6emVlTqzhBWqSW
	 1MSuIO4nGOmFrK9M5eitRy7sCwJlVzKzpsbhPRYN4ENWytCfrjj70bvZkwhJe9X4WTvjd
	 q8iDFwpq2WA+L3p5gWywC6pbalkd+GTgbTwpmUxewAyfkn9yeBKkQdocuU4CgYwyCIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Developer-Key:X-Developer-Signature:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=3nxoR7ORVysdgb3Pj5+Ln5caUSGSHW+atBjuA0BU3+o=;
	b=DgbDLP38w8Rr4/GY1Fk8AcU4hCzq2vVam4K8vGD682Xb5Xy3W4XE6cc3fkP/S89cusB6
	 aIxbSEVYknD1+8/FEbJyOI4E1NShAzog6OgV4WfL3tfcuCuF9gpzOO/6jGXZ3qNeE0hvN
	 idmB/0bNSz1Svvmdc0rvLZyrS9pxcCNKeJm3qzJe2YYEptGkDCvp+0EfNqnv7rQz4uy9R
	 gwZbZbDPfkS9iZMiUSJ2qKolGXn7w0AdwFwep5kldR6S/WyAaF1K2NkCqZcy9chMGJogT
	 FaFEwP+qa9dtwXSPWkWOBCKTiTHF5ciiGTtfxwQKcJNE4RM8+bNyCqyHHLoUiJnhQrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCo9Nvir;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC21606A327
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC21606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCo9Nvir
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc1e510632so7453335e9.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:25:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797344727; x=1797949527; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3nxoR7ORVysdgb3Pj5+Ln5caUSGSHW+atBjuA0BU3+o=;
        b=DCo9Nvirtjokq5rzqMqu8EkgX+WwIcdPJ8pPZ9cHkARwfKa4if7azxbjpd+eLrbCN8
         +sS0sEDGNm08R3HRW7lnqsCuIAY73A1xqw9ElZZn7OPv3GHzealyyl1VBvyxWHGeioOL
         Mtv5isSYrYOormoysA29Wv4JqvLqjIGZdFQZAkmDzeE/io1xM6fmOEQo+YZ00Y+q7HDC
         vR+3fTns0/141xMBuO66GmnHQdwqDr/w0JMp3lZIjIMx8nTdennVl9yNIxDz7mYrk2Lc
         +xtXP2q50tTEgQplfhSCdEOIVaib4Tc0g3Ea1SMEZXSJJPvSlcMnCll2oDL/3qJp5Q/P
         1GYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344727; x=1797949527;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nxoR7ORVysdgb3Pj5+Ln5caUSGSHW+atBjuA0BU3+o=;
        b=Supc24bTmuwcGgpN57fajrcv94mLZZgzspBmpG0s5WwPCjZpVCkSvrVnYm/kLtZbzc
         ghZr2cW4MuGqF1RA6AUfAsndHF0nuGrNAjvUv5CiUq0ePNK7RrzKFEn4vPuRebHTgub0
         bIDZAY9zQrjFPUumbfmqXnB/8TAJhYcK2GdhKUtWOK982Mt1NpvllcUa6nnlsOAZH/O8
         G5aNpViV4c3AZPffu3tbmmrPL/N1RI9oqFE8+6TodKmUu9qkiMBNqoZgNdMdvmBiKBnZ
         raMPhSoE1lefRbSpWL0o4clngiAdO2agwFuyPSmrkFJeeIPaxPXfjXsw7/Yj7I9O89ix
         1NJA==
X-Gm-Message-State: AB4q+uGLxkgCuPhF+3fgz/9Kgd5sSHWcBQ2dj86fxj4V7cPCweTDNFab
	L2D0QWwG1ezmXZagn4yRy/UO0uDv/eJlLIxw1BKG9pVrB5si9GJCAzKLc9hYwErSwdK11FH08y0
	uVUFnLggNS5CmnZkfUZ/ONcMnRPzFDRXuCXE1WCiomqeBh5ewjQKgXmxOoqh8T6kgnrWCFJ+5XF
	/cb/Iy2O+T1xMYgm84wu36ouumTuWK72KfRhPCQGv9nlVaP7ZRcbMt
X-Received: from wmbeb10.prod.google.com ([2002:a05:600c:678a:b0:4bc:3b05:5462])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:11:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bd8c2eeb65mr31893555e9.21.1797344726909;
 Tue, 15 Dec 2026 06:25:26 -0800 (PST)
Date: Tue, 15 Dec 2026 14:25:25 +0000
In-Reply-To: <2026121528-porous-siren-8887@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <2026121528-porous-siren-8887@gregkh>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=3689; i=aliceryhl@google.com;
 h=from:subject; bh=p2Fsj3j00vTSM6jF5zFnUjTIXKiIibDfnjhAHkm2ALs=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrIU164+idLJQ8wEMDp5lNfBZ2poDBeNohXvljE
 kcdO5pBboiJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayFNegAKCRAEWL7uWMY5
 Rpt1EACswfmnCIdc16zQO3NcZRZxjkiCj/Zp0sR/8jSFeQXIouwouGXmIXIGJe1aAH/WmHVVrgc
 GofDefxCZIriF2kJJwk29RMIHNDRZXH2w/aTCYXXoWk/2BHd+eEpTVTa3Pv/4bJkgtyYHzL781E
 8vc5Urbg2Kji56U2+jd9VChnXOOBuxzMlpbUmVjHSXtLPPUCYLn+lNO9h0yCgWOl83r6kXgTby4
 CZKxBMbp6nqlyb116mrvLkiNbe+X0hCOi8nBxTBfZrA8HTnvrCUdej30YhsDNntyuf2Ukvq0dEM
 EH1YLjZ1fJHtcZqjcYa4vtMxXbe1XVZHue3ip1nEQq8O9P54kcTQXinnybTKHyl9mAxBP2QMIta
 gNKLNRAOybTgJT3fFj6fX9TLcZucUTw1gdBIV6V1+2myzmaWKZUK9R3Ej4tiosDsl9m41s14ktW
 VTFTB/O0finIZRo85PQO6cYzPiGcGrCbtgAntdPIwXEgD+w4hdcjTRh/ugSw70uaQMzPAvUaqXI
 mZMiop1YYI2+HxOUABEySlGDQ5kaep320B1R+GTrpFhi1GUAaUG3KP1B3LbzzWbBigFx6RGo0mc
 go3VbuRU029uz6Ht4hOhdR7M4iCYYcrJSKTBvfu/EPCuhfDJB2Jp4Uu/kiMCJXE53/nZ/M23ff2 yVvev8pW0WsxH0Q==
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215142525.3132515-1-aliceryhl@google.com>
Subject: [PATCH 6.18.y] rust_binder: clamp write_read buffer sizes to usize::MAX
From: Alice Ryhl <aliceryhl@google.com>
To: stable@vger.kernel.org
Cc: Alice Ryhl <aliceryhl@google.com>, gregkh@linuxfoundation.org, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

commit fdb387a46ff62d49b7039071cc3749e1eaa62281 upstream.

On 32-bit kernels, casting `BinderWriteRead` buffer sizes to `usize`
silently truncates lengths of 4 GiB or more modulo 2^32. Moreover,
`Thread::read()` subtracts the remaining writer length from the
untruncated 64-bit length, inflating `read_consumed` by multiples of
4 GiB. Thus, clamp these buffer lengths to `usize::MAX` and compute
`read_consumed` from the clamped length.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Link: https://patch.msgid.link/20261126-binder-32bit-fixes-v1-2-22fc21baf6f8@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[aliceryhl: resolve minor conflict in thread.rs due to `as _` vs `as usize`]
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 drivers/android/binder/thread.rs | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 5ae26faaf13b..87d4d73052f0 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1387,9 +1387,10 @@ fn oneway_transaction_inner(self: &Arc<Self>, info: &mut TransactionInfo) -> Bin
 
     fn write(self: &Arc<Self>, req: &mut BinderWriteRead) -> Result {
         let write_start = req.write_buffer.wrapping_add(req.write_consumed);
-        let write_len = req.write_size.saturating_sub(req.write_consumed);
+        let write_len = usize::try_from(req.write_size.saturating_sub(req.write_consumed))
+            .unwrap_or(usize::MAX);
         let mut reader =
-            UserSlice::new(UserPtr::from_addr(write_start as _), write_len as _).reader();
+            UserSlice::new(UserPtr::from_addr(write_start as usize), write_len).reader();
 
         while reader.len() >= size_of::<u32>() && self.inner.lock().return_work.is_unused() {
             let before = reader.len();
@@ -1457,9 +1458,10 @@ fn write(self: &Arc<Self>, req: &mut BinderWriteRead) -> Result {
 
     fn read(self: &Arc<Self>, req: &mut BinderWriteRead, wait: bool) -> Result {
         let read_start = req.read_buffer.wrapping_add(req.read_consumed);
-        let read_len = req.read_size.saturating_sub(req.read_consumed);
+        let read_len =
+            usize::try_from(req.read_size.saturating_sub(req.read_consumed)).unwrap_or(usize::MAX);
         let mut writer = BinderReturnWriter::new(
-            UserSlice::new(UserPtr::from_addr(read_start as _), read_len as _).writer(),
+            UserSlice::new(UserPtr::from_addr(read_start as usize), read_len).writer(),
             self,
         );
         let (in_pool, use_proc_queue) = {
@@ -1512,13 +1514,15 @@ fn read(self: &Arc<Self>, req: &mut BinderWriteRead, wait: bool) -> Result {
             }
         }
 
-        req.read_consumed += read_len - writer.len() as u64;
+        req.read_consumed += (read_len - writer.len()) as u64;
 
         // Write BR_SPAWN_LOOPER if the process needs more threads for its pool.
         if has_noop_placeholder && in_pool && self.process.needs_thread() {
-            let mut writer =
-                UserSlice::new(UserPtr::from_addr(req.read_buffer as _), req.read_size as _)
-                    .writer();
+            let mut writer = UserSlice::new(
+                UserPtr::from_addr(req.read_buffer as usize),
+                usize::try_from(req.read_size).unwrap_or(usize::MAX),
+            )
+            .writer();
             writer.write(&BR_SPAWN_LOOPER)?;
         }
         Ok(())
-- 
2.56.1.987.g2ec0ab4260-goog

