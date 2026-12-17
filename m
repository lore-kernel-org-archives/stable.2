Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474092;
	b=TdHKScyckeew+mPlIndk1Sbfw/3rJby7z52vt/PtNuAeYrKWvxZ1c2rF+Mtg3dcNkwNO
	 3KvOKX7WJHNl3UvGP3YPRoASZfCOk16VhyvBqT7+caZM+wYDT4tINuyYaP4DSF7wE7I2E
	 4JKOQeXiWDnYfPUGBhEfUB/zaQxUjGzyC1GYNERZrczhRIG3/h/MM/mgV7jUxNP3k8vC0
	 AwM+l/uhT9R9RoEDu5C7/gD4Ag4tMSdXy7nfjIT6a6869sdiycC9QP5lSCMeiQxfR3Fia
	 OE3UpgvHYYkUxJ5hpNE9emc/SnZnj9gpj/gjJ7lz4iWTewlJ6nqPtaXeYI658GlBNlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=wJ/2H4MKJ1VkCgbCKkDX8Cy/jTJzNyI/rsdM3sM+yz8=;
	b=ETkKkM3UIjXEazlB/QFPtDa953CYX+kzAQiEWy0/RdShGS2YGVSiQjgMMcuBmoK96JtF
	 pv1leOrwx19VkZcWVLHaLcY7J5pWcD9RdjQRZu+5OAYL1xuUAO9cZDy1z9pAKMHM6cpn6
	 /+7FTBymyUWx/Ez2N7e7Mday51DiD2o0D+CaJcdrLHTIfLv2aGqanAaJIICJsWNjnwqnp
	 vXuo0VK2CERmWmIuYa1mBd8s5XyTJF2s2xPWSrFacpEL+reNh3ekzYr+xUXxRDbQ/3pw+
	 hNxpEsQScqb9LmxxVbrQhDDmuA2cc6MHx81a5VKBVzXe99M7hUhzcOdy0ncy4OfEZFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FC2eoFUC;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97761606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97761606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FC2eoFUC
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso173680a12.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474091; x=1798078891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wJ/2H4MKJ1VkCgbCKkDX8Cy/jTJzNyI/rsdM3sM+yz8=;
        b=FC2eoFUCrHWTJx5/p5MaXejkDOga6/HMXLdAWaKnrKJXEIFBOG67TplmkE9HiOORO0
         srmHQFARPVPd51lrVm4+DbHTzs+krlKfH63JT1zE/3NY1nrR4UHGL0WQ7u1yYQQwNiQD
         JdCyzpEMBWeaU7JGsgT9zMg7cc5vlCLchyIS206BYzw95qv4IzCgc8ifekhob7tGBF7z
         OyuJ6obr8DvBgCKAXcEypXoCEmB0PNcFRexrfSbHgkTz3FTrgCLfK8wURaj3nIDnW0I1
         Qct7qwhj9hUy6z3lR6PuN7uVZhf9vwVdUHvLT4eWzD1cV+3BBAPBmA3xHVG0KvHuzHxw
         jzvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474091; x=1798078891;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wJ/2H4MKJ1VkCgbCKkDX8Cy/jTJzNyI/rsdM3sM+yz8=;
        b=1hs1q5VxXzJ9P88AtZ9TBFyCU3a1OJkURPVAaHC9IdSECA8kkWN911j6OHX0trYUPx
         jdrzr0hD0m4HerMmFVw01qEuOG8oe/ocDbo7aQqpH2jgNRZDGOLpD3KsbPT7BHBPrAbN
         9Y6Ystjj4Kd7qnjWyGo7Qi+iUPANJ2K88iKCaH6d5Gl+UHtxu09zLR8xX3YXy7tnmkHw
         ghW/UYhtof4sT++HgzRBwQxy6ZOufTWfETMw0pG+omS2Yl4VcC6jScnfkxkjWqB5omW5
         kKf5pRFEqgzLD1eaRBACyp9AHlCi7k6f1ZvUJi4Hal0p6cuvtPXqYc1G/MAQ5i/YBfay
         D7fQ==
X-Forwarded-Encrypted: i=1; AL+hErF5eCvlpjnv8fSPzDXuv6qPE10d5Ssi+XNMQWDh0qDWA8hyMiy5lxGN8x65Jc18NX/oh06kXbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7YNCRg1INIJhmNVWd6S4/qgU0HBxMWizsOb/5aMsZH+9TvZV/
	rKR5zYiUsh/pYwvRBrgCHgSGX1ddyyAIL1phUX4zSK5GVnofa+ZhXqlZ
X-Gm-Gg: AZFdTZc362AAm0TzStwaVZxeCBVKUn4Kox0Sk3tyfwJvkjox2+JsR9fNrowqPyccgf1
	LTIqILesqudK8g+nTyVq/CRb9lGUsgJ149tym5NlEL9sBCz6AnlBQz25KO05+HJzjJsYnn3PdWc
	EH1MwyXPUoxdJtnACUXuEiWLRFxk0fkvAdbIUn6vDhn8lHERKCt/YXkF/1p6OsFZYUXiZ+BgNQ4
	6S8qyS0UTiGbR2RAU6jgHuB6pK6cQ7yZxRUJV7p0efAC8jYFSAhVST4L5Z93PH+X7vwfv3ry2CN
	5bnbNWp4gRWmwWe6idTVVmqGFM4Y5KwOiLmRZec1+tmeXZGlsWpz1JJq09M5A0gT3B0AdLRyuLO
	Ux1gfnELgP4X3sAzTfNsrBORhwYh7MihBXkCGaKyJfNxjcrS//OkuaUrC+AOKajykeJdHcMfuYo
	RLr20kZ0uasuel7metLsNVTRKbCItVUKJxipM/WPJYYwIXPNgSGZGRtQ412sW81zGS/2xaWJpxq
	xYZGtfjpSIxr1g73OfNbZl0RnrIbHXWZyYWDbk0S6xEpNALIXF25DpofYdt1YLUmNf95Jfzl45m
	f4/024ezYySIWTz+SpEQQGpNxFJUImSEmt29dwHAPjdlImzEGdoG2rqI1wmDDFBNbfHlUw8OYlL
	p7EGByobkadcWZeFG2Y1MegfTIA4UhW+AgirN3rDEzkhkmE27oaVOibWuqmPt6BnMBZWM
X-Received: by 2002:a05:6a20:3ca6:b0:3e9:2bce:4e93 with SMTP id adf61e73a8af0-429e927bbadmr494282637.38.1797474090723;
        Wed, 16 Dec 2026 18:21:30 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:21:30 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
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
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] rust_binder: return EINVAL for failed ioctl argument copies
Date: Thu, 17 Dec 2026 10:20:14 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-2-3508f53cb975@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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

The C Binder ioctl handlers return EINVAL when the BINDER_VERSION copy
to userspace fails, or when the BINDER_SET_MAX_THREADS and
BINDER_SET_CONTEXT_MGR_EXT argument copies fail. Rust Binder propagates
EFAULT from the user access helpers for these cases.

Map copy errors to EINVAL at those three call sites to preserve the
existing ioctl behaviour. Errors from set_as_manager() continue to
propagate directly. set_max_threads() only updates the thread limit and
cannot fail.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/process.rs | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..13bf93c8da57 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1185,7 +1185,9 @@ fn create_mapping(&self, vma: &mm::virt::VmaNew) -> Result {
     }
 
     fn version(&self, data: UserSlice) -> Result {
-        data.writer().write(&BinderVersion::current())
+        data.writer()
+            .write(&BinderVersion::current())
+            .map_err(|_| EINVAL)
     }
 
     pub(crate) fn register_thread(&self) -> bool {
@@ -1671,11 +1673,13 @@ fn ioctl_write_only(
 
         let thread = this.get_current_thread()?;
         match cmd {
-            uapi::BINDER_SET_MAX_THREADS => this.set_max_threads(reader.read()?),
+            uapi::BINDER_SET_MAX_THREADS => {
+                this.set_max_threads(reader.read().map_err(|_| EINVAL)?)
+            }
             uapi::BINDER_THREAD_EXIT => this.remove_thread(thread),
             uapi::BINDER_SET_CONTEXT_MGR => this.set_as_manager(None, &thread)?,
             uapi::BINDER_SET_CONTEXT_MGR_EXT => {
-                this.set_as_manager(Some(reader.read()?), &thread)?
+                this.set_as_manager(Some(reader.read().map_err(|_| EINVAL)?), &thread)?
             }
             uapi::BINDER_ENABLE_ONEWAY_SPAM_DETECTION => {
                 this.set_oneway_spam_detection_enabled(reader.read()?)

-- 
2.43.0

