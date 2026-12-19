Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709336;
	b=W/ABxezHW2Vq/ZYaUQiIwAhrbpmgmAwx6tYTEVjDc0KhygZgx22scLkipPd8xKBVmSnQ
	 vTkjcQtjyo6QN9EY/JjnUbFPNukEDppkKivvgzD6ODOB49vWjMq+jgWdCbjyInMzwKCof
	 GE83MGurATb2mMcLez4NLmMX7ntAtnvJrnmhEVc+9v9zW2DPMR87A3H5C5dBubFU2jxDa
	 oE2wA4sG9CkfBva8I69xAOvgnZ4q4j6FopYDI32WdjjF+UhWFZRtrld/hMEQbsc4jW36/
	 ikvAoS7xhvfwzByCq1ryV37MaJHaYyNJTSvfswUbzskjEzz6qbWy2bZDMQo7sU2vmqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3FKCu+JjTjvZFcKGZizVRUwNa7DuL2zCvnRaamupR2I=;
	b=lsouk+hLR2dcBLWk2bVdm1/4wQUDunMiyYhjvyr9hXcM8igYDQLuXyJaASivBcm8ci+4
	 1kZflHU7MqcodJTIPZMMIjbwadHx7AR5pura4hh1Oe48D5Pv4o8K9ubMmAPEJJiZJjiKj
	 qGoxVNhPvZ/8ta1QaJ5a4DcF7m2T4Bycgp/SVTWH1KVlM8XVclEsVsu50ck/gwKfypGUW
	 6AFbGzPAW8sisM/P/uDfeku21Kaw4k1cwEi/9aujGwj6jqN/4p2wcqfC1AUtlfaLd/cHM
	 STI0YuWRqBQXq5VYnGV6XEFRjt7kF+6ktGKsNQyyTznbrVRRX3pqxXrN6ge2v4uK8mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3uwP7Gv;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF69606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF69606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3uwP7Gv
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952863b7614so50640285a.2
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 11:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797709335; x=1798314135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3FKCu+JjTjvZFcKGZizVRUwNa7DuL2zCvnRaamupR2I=;
        b=g3uwP7GvQGK9VOsxJhYtt5ZAQzeo7ZLIKfSngtEW1B+XGxPRk16eByYhIKChKdNcmC
         SPMPVIjCj1OTnzKc21UEBnDcwWS/kSdSX8hwiXy305WumnR9reYB2jgZSBK6pgOnoPFc
         k7gTcUqqYCjz2uhy+/P5E3SXd3EHSWR+OCB9kYrOMY521N+ENs/mtyPebr9vouFUqwae
         mVRYY2V31I/g9by9p+5h9t81lJfp4vEdeuvG8NRqkBC56DK+5oOeEnkMBToEwKNDVaXF
         la37sMDQgCklxLSY5CAb+7OQt9AkqQ1IL2YBHizVaAxzdcePPVav6YSR60NPipu411KD
         we9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709335; x=1798314135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FKCu+JjTjvZFcKGZizVRUwNa7DuL2zCvnRaamupR2I=;
        b=x/HhRNabrxrrgWwsPZYGvXUELdL2zIcIcrdLa4wn5SallpKa49Bg95CQcGbGNOZZuE
         HQ0/xZpfgN0mavae1e9KDAhFfhkOv90sjuLZOv6GHG6fi2t/xls6jVm6HqMRldvJGRvM
         9v7nnWHv5SEbgb9UCLMSYuf3voapnFNODwT1XWmRxUFXY5KbzLqifQn6K+vDeMSxG/aB
         M6XLK7Ji3bHjhbQiyJE6ect/krJUSt5xtUUXCSE+RIoYsr0vgt/eNYVX0KMqYZn+vNI4
         GnfszI05UTv6DEBWsNStI1Y7danYzoBTXMgggSwVA1qEQIF0rHB2y736t70l4RdgH6pa
         EquA==
X-Forwarded-Encrypted: i=1; AL+hErGHDDEPxey7o3qp/hpmtLKEmaFYT3jOr97ccNG/AefVRhPrCUzFOZPJvfYVqRY2xHrHkhEiHDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB/FdVgA/TNuYZNXEriCe+MEFGqwJRK/Zs3omrKYOQrw094ERJ
	I5pBmU0lJA85tTchRkZI/hmkiEkkYZXrw5oVLBBz9xHeH0f36AlugLk8
X-Gm-Gg: AZFdTZfThfUWTkySQacMOVHKwGtYsacaLqLhRsMNNwHDL69Om5waHUcCl50/N3L8JSj
	cKr0SQVil0e2YYmG79NO033qHTghLMLfkp8BXZKWwfFN4h9UzH4Vln5XlGLfbq8NHWFV5DFZ3Vc
	FuPUvFmTKWF6uIUmA3bK6ySdzmuYKLwN99TD7nYysRWarSLBWkBE8BvNhiAi6zOBsm5cwWXIfwW
	rkdDvY6JGuGDo+HB6/du01iT0oT9HGWXW9z2gYOqeCds80Dz38WuGnutEBRqCg7emeBkEplqXyQ
	BW5W1AT2UlemfqfdO+1LDIFsShDdNyxbleOaSmf6RHRVQo8ozZGggz4U7blSN0lGlCBlUCYy+HW
	30f6odBQVBXDJyJkN0G5ejQgQau2ragROERu7/zeM6wYWqDqsK8+tO0CqeL4CGrOGC9ZTMt7ESr
	G476yeAcLiphdGDaSlSSwbMDzqj4ViOJRNyw6XqQ+q7LMksyRY1a9i8Qr391o+YDNUkcovKyrOX
	A/2aeYBIs3n/zkmnBNA+Ql6ohXtBc2mW4rxZdRlKqALw720lBYYmvnN3MxLod0zfK47lGgB6NdB
	1/I8i9exAgQB0bxqy0Z8QbJDDjE4t1blydzo3/SBcsCrTWMU9KcXYy+omN8C5Q/zzmE70dKymbA
	0ebns+JuTszNL8D3B
X-Received: by 2002:a05:620a:4546:b0:94c:9c7b:901 with SMTP id af79cd13be357-9520ba1db32mr388826585a.55.1797709334827;
        Sat, 19 Dec 2026 11:42:14 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm6611446d6.28.2026.12.19.11.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:42:13 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org
Cc: rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lyude Paul <lyude.paul@maintainer.cc>
Subject: [PATCH] rust: scatterlist: reject DataDirection::None
Date: Sat, 19 Dec 2026 14:41:37 -0500
Message-ID: <20261219194138.1281692-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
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

DMA_NONE is intended for debugging purposes and is not a valid
direction for DMA mapping. Passing DataDirection::None to
SGTable::new() triggers a BUG_ON() in __dma_map_sg_attrs().

Reject DataDirection::None with EINVAL before calling
dma_map_sgtable().

Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
Cc: stable@vger.kernel.org
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/scatterlist.rs | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/rust/kernel/scatterlist.rs b/rust/kernel/scatterlist.rs
index 3a5250f85000..8d670952ebf0 100644
--- a/rust/kernel/scatterlist.rs
+++ b/rust/kernel/scatterlist.rs
@@ -204,6 +204,11 @@ unsafe fn new(
         dev: &Device<Bound>,
         dir: dma::DataDirection,
     ) -> Result<Self> {
+        // DMA_NONE is intended for debugging purposes only.
+        if dir == dma::DataDirection::None {
+            return Err(EINVAL);
+        }
+
         // SAFETY:
         // - `dev.as_raw()` is a valid pointer to a `struct device`, which is guaranteed to be
         //   bound to a driver for the duration of this call.
@@ -412,6 +417,10 @@ impl<P> SGTable<Owned<P>>
     /// * `dir`: The [`dma::DataDirection`] of the DMA transfer.
     /// * `flags`: Allocation flags for internal allocations (e.g., [`GFP_KERNEL`]).
     ///
+    /// # Errors
+    ///
+    /// `EINVAL` if `dir` is [`dma::DataDirection::None`].
+    ///
     /// # Examples
     ///
     /// ```
-- 
2.47.3

