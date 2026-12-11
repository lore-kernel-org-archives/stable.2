Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994364;
	b=aktTz9DfTAVTqSZEbSxue7/0O+cnQmnNIjAWTSLWi7+pzKutyQ1Dsdr8ddanxxKcZqYg
	 qmZnpr0PkcRrIoHf5X1qCAKKNCO+q9T19hDYDtA9ZCYqIxDYFwVCNKQGpm3uPD06BYM7q
	 IxMq8sLvLYcqpwKbScPN5X4UNxlHGJbIeKNEuE8XuaUhHPJW+fZ9y1iLcbyym7JWdciUJ
	 VYKeAIQ2KU6ExZe6Dbb8+alnfW3FSqZwTb3j+wbb47+gm6Q0Hxpf1/hFCyYiHccV8cXfX
	 LCWRI2/kyMnqvK09utx7Xd4sjzsmANK77fruY29KcrB3gjtE1CQfaWS3ptcczr+XpVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=txXo6v+mYUljHcay1xm+ajb2yoDEIUPyEk8bur4DdHs=;
	b=IuTxCG0ZtTBn/jo9MJZRElDjsqJpuRzpmO5rJaeX29UqsbU0RA0dO4eWbtXPH4Uur3vC
	 4B4BSO1YfL2ibKEPLSj+1Oom1FLxwkXJZoDNpT6d3uJU9KpM520V6aaW0lNAEuLAsqIt5
	 T8bmJfT6Be2mHtk3Ykugk0EB0DsqPH3ozu3tWNy2ZRyPcdS9L3tCq8NooI+B5mMbyZq/J
	 2T3BYkDdJLFa1/4RUAFZs1iYdGGja35RehhhZkGL3jktfWCbk4hHdbfTpudfUh2ZLU8zS
	 0Uxb8EJaVSoZ4hmNUygwfm95iqinkMGLPwTcoHQO3jyjhQ53y1jTxgWr+kjhCWSZNcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeg305pu;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AC0606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00AC0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeg305pu
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1525052a1so302618a12.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994363; x=1797599163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=txXo6v+mYUljHcay1xm+ajb2yoDEIUPyEk8bur4DdHs=;
        b=jeg305puB6p3pR4/L3eSgOH8t3C0r/CafVHKt3FXBC/iT6JzeHZhQud4rYMTo8KswF
         Qk3oDVh2Xdt0UJMwtb9xreJp+h72FV9Xq+hJyyiamo/OWuIFxoK/vvKuL+dnCGLssANM
         CYGMltWNjliMRVTkV+/JhZDyUU6QvM0ZHeFvp+9FU7iqkVpBUPs2lZH0gAuFHPuFYmWN
         uioKIcs/+DCvYtmrRxQ0MSlmJcQjRfRq8+TzlNOwDcG6nh2Yfun2LKT8P1qXkVg1VP32
         cPIilVVhimbeWczssOHY0LKWyW+BaPfSPYFeMi4RWA2uKRZpxUem585pfWNzsrssaea7
         supg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994363; x=1797599163;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=txXo6v+mYUljHcay1xm+ajb2yoDEIUPyEk8bur4DdHs=;
        b=fu/hfvqbXE4RBa9IZOVmoqqKvL19SN688nm7KF/2abd48zO9wedfJH64je65CfK6mT
         ySxBG6i55IpkKAF6Oa8eoTgbp7GJaZpnBbU1MsXOi7LCL0NNBhYhBL+D6b+cilPL8MiG
         3RmGDEcfhb9zvjypyzRXETuhPaJC5GnINQmmd7Z4sMqINs+M4/rVaN9MimLZf6iD9HgK
         k7g5Yiq8Aem7X4/C0zmTcfrYCwSw+CmwgdWuHdCE0Ra9w0YA1uvAGbl9Zja3ze1lyng0
         L94iAlh7wqbVJcqoRveb4OP1UimEUQBYPdY6jc6vfLd7vJW8gDFJ05Kop3D65NDbclb+
         0pyQ==
X-Forwarded-Encrypted: i=1; AL+hErEf2LBmEl3RR0ZNBZkLjW4FLgbmEk8cdMBz/juUgOkVlhlHBz3SJ35LhceLvzLd9ap01zIgOp4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9S/Z1ysMpDlfk4VnCB5GkHfYBpz4oOQ+RAbo+ynXg0sDvg/6hM
	hGLzPNJ9REJw2cDg7mugbdgZ2CDqNWIl3s139+lTTLXiUJU7PFB6wnmp
X-Gm-Gg: AZFdTZd4VPzy/bg4sKWNFvHBaeRYHv0++gjoP4OjkjtVm4tXfXxSDfX7K8D0LvVy1j7
	aHxIea4ysEIAm9WCPNd6s3VhEfunLpPQTm/d3OitWeMhzDyzApL4dTgUQ3KU00y0AamfpJpHgHW
	ZHbiplGViHx0twba4SOK2VpxRel49Y9lPMoAmqyErUIqOcMeqieBXEXbC5qPiND3SnqOD0rUU/U
	G/GpQvUxr/BPI8AO1qDBhyCOJfpOKh4SkHeyurZAIXNcjIUSPpf4j+I98zIUmrJKeIsP8RrdAup
	7HVWH6qeTC3Yqy/IlwcEZx4yLsjv0HkI2HITNC44SzK9J7FbBQuqC7L12FX4HfyXrgTKEsGM1d/
	gmEh2StaGri6tsGdAINLsy7vv5Caip05DOFtzyPgDrGcgOnh4g/GiBt7RQeKhkNkEzyfqtIF14P
	ai6nsF0Ke8qBcd8zpK3WVY7ugJyrV9TEY6MF5UUb/MN7BQ+dRtxr16Y1Na1oQndsYk7gRI5Wl0p
	1PPyOZaAqqenytA4ZNKqTNK9eYLtGQ1ryL8UJwACFirXHEAWVnZGxevIkfvBm6UdUgMME2ZYnwr
	d5KHn3j/cAKTljdlrljwZ4S/9wz3aJMiuAHuwKZRX3HeSSezcYCuzfNSkGWi2TREqmivFpZ8KYB
	jOKNsnuWNzKIBpFCyeEWWzA7psSWEbpuM2uATnx46Hrik65f9
X-Received: by 2002:a05:6a21:e082:b0:3de:7add:653f with SMTP id adf61e73a8af0-41f31c81992mr2591863637.44.1796994363179;
        Fri, 11 Dec 2026 05:06:03 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1603251a12.27.2026.12.11.05.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:02 -0800 (PST)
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
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] rust_binder: use same_thread_group() for process membership checks
Date: Fri, 11 Dec 2026 21:05:33 +0800
Message-ID: <20261211-binder-review-14-15-v1-2-668df0091827@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
References: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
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

The task saved by a Binder process can cease to be its group leader
after a non-leader thread executes a new program. Pointer comparisons
with the current group leader then reject Binder operations from the
same thread group and skip BINDER_TYPE_FDA descriptor cleanup.

Use Task::same_thread_group() for get_current_thread() and the
close-on-free check, matching the mmap authorization check. A different
thread group still fails both checks.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0015
 drivers/android/binder/allocation.rs | 2 +-
 drivers/android/binder/process.rs    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/allocation.rs b/drivers/android/binder/allocation.rs
index 927bf47d5d20..b1d2bbbc8659 100644
--- a/drivers/android/binder/allocation.rs
+++ b/drivers/android/binder/allocation.rs
@@ -267,7 +267,7 @@ fn drop(&mut self) {
                 }
             }
 
-            if self.process.task == kernel::current!().group_leader() {
+            if self.process.task.same_thread_group(kernel::current!()) {
                 for &fd in &info.file_list.close_on_free {
                     let closer = match DeferredFdCloser::new(GFP_KERNEL) {
                         Ok(closer) => closer,
diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 36d328865954..40860032baeb 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -708,7 +708,7 @@ pub(crate) fn get_work_or_register<'a>(
     fn get_current_thread(self: ArcBorrow<'_, Self>) -> Result<Arc<Thread>> {
         let id = {
             let current = kernel::current!();
-            if self.task != current.group_leader() {
+            if !self.task.same_thread_group(current) {
                 pr_err_ratelimited!("get_current_thread was called from the wrong process.\n");
                 return Err(EINVAL);
             }

-- 
2.43.0

