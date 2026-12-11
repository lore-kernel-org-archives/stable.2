Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994346;
	b=lhgNLdkCiqkUv/+aTi6ibptNLDjzdsxwmdwL9UQQe3CAz4k0zCbbfzm82Df9sxsq/+z2
	 c9j6tgd1k0xsCIEFs5DzMf8pQFzELnJCOje9AEyKumPX6CPuoJ8bZRojPM/phJZwp/S9I
	 XTuCyNHt42w1MeRis8jT0xxtOlApoVmzFH47J443nprJhAbvic5gMPFjADz/30cgeUJ++
	 nsm+tLRWJBFd5LIqXhqpayFA4+Sq0T4cGdNJpS6Ugmv/riSTosgxIXLowAhA7FGCx3kr8
	 DKpuEyzq3c3ULJbQiNg6yA40zqlyWtTlgf9ooAl1u0huMxsgu2oLBSdSAHhbKMgZcjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=ohua2FsunKv6TZfu8pCmZRXwuCvLkHNgzQs4MSSUhPo=;
	b=Z9uuTlj7w5GKWCIkOp9barczinUvZaKe2LV7vIHfRSrj/4Pd3e66MBrV+HRwcjwgqx1t
	 pFWfJCeyWNQCCEg+9q9BM7cXltVLwbZEHkovSom2h23f+qb3dMka4NmzAfP+tjm9TyG3S
	 cTOtI2JKSc4XHoScuaSXGbFwqfV+Rvj4eDrhRCsni+0zRmaa0+PvmYkGXEtezr24TK2NC
	 IdAKd+m2chZM7RgHgnop9GG1tdXrauZZ5nXONbev51UiiKKYeefQ+yd+CW+reD2KbDEDI
	 xjy3PAH+vfvl/mNtWKv9uJPBqC1+mF/jkzqeCKbCnZrk7p4Pmp7xwMSPnWMbiD5yRTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGslucbs;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6ADD606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6ADD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGslucbs
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde84cb8803so364020a12.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994345; x=1797599145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ohua2FsunKv6TZfu8pCmZRXwuCvLkHNgzQs4MSSUhPo=;
        b=VGslucbsO9eyaS7/HySXD+8eImGmJhSPYibtYS7BDAED/nwTHoPOjMg1UnrY3G3POt
         SPLQUkCwFG/dGsZ5N5LpUomCIssOs9/dXlxW4HU5zAsuOhSCslNQKJwT5aLwjbMqQXGu
         A4wqGEoHujNHe9MIik0aauIuUEFt+51TBgkfA48PtoMKDOAi0kxizsxbrCIMVUgzIUyg
         xi45q5bY/i6kXjl700b/wKjpXUE0LzMH2vJWE3rB/xA9QmcKrRorYQV50A/0f5AIVy9U
         4AUvo/qTwWT1OIV1mxoTYV3JZ3QGsq9w9wCoxdUfdsviWu0Aq4oh4e58+AdUW0/Tscgd
         bhBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994345; x=1797599145;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ohua2FsunKv6TZfu8pCmZRXwuCvLkHNgzQs4MSSUhPo=;
        b=cIWAJoNI9dA5hV1dKoq4A6UZMQyRw58hd5NCmy/B76SZW48Uor5TjLCjORJFOaQW6n
         lmaXhSK1XWsmMgYbfda0+w6s2l/CV4qDfeDOdoOEvwtFTlyFXNGh0LXZ+Eur3TETOODj
         FM5qVaAtdKX5ggO7lLEFxlOdnoBB8JRfYjU/dfohIlIzq1ToIMVR2P+O1ydoUllXSyxu
         YmDcwzRcNng8wIzuSJkEcJaFokphMF4OjDkbXCzmSxTxvKVT9DhVBSwlgeB9sC/NZx8i
         LInPqlOxn0j8zd8qdNE3ZCAkOmt/1h4ale8EpU5wCJ6UX2KaLrlyw1js8I2r3bpNBfq0
         /Y5A==
X-Forwarded-Encrypted: i=1; AL+hErGQa8MNMxGafAQdETBBEMRW1szTev9spttbfknkazsqqHYu8imYkBf3gRANH5weXETmsOkvETw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8q7Mdn3aw5N4rNfOhlOZuJvWcgv3iZOGLinLY5ptQchMUGczdK
	WKesv7WYRH7jYwqOFqpakm5I8BBKlr7bEyh90wF0NnW1vG8JMCFJx7qD
X-Gm-Gg: AZFdTZfGu5EtbrqWG4QpLOr3eEawVSm3Rz/4oCKTqWdstRWg3eKwqKg3o3h5C6BYrLu
	Gyp6HD7pFtILUSkj49qOlo5kSdBHx9VkdENOGOtDTEJtbWcT9bLEwfAVsfaB4HzV+9+Y3WkTZrv
	1jb2z6pONBUCK22smqp23OengZvCu/hzqrSCP6GLEhxng5woV/8VVZQo72DYVZ77lEKfarrLUNU
	bbjBt44FbWTn7kSvlTUrV/3fujTX9jHi3fyfBUFVvdTCB0QckGiGGZPPp275lWUdsfDwJi06L3C
	/3ILHiWVvaC79fCf0c0yS07F/DBMD7l90tka2ZES0xIc7DZC6XWTJZBzSL/GxBWUOLPdmTZJGg6
	y2W4VXeNiJL0RhhRlftwHG87D20C5sT1OoTQHap5vrhayocv/icnt1kl8Fwy73ZX+SSsxsgTDc1
	h3UyX9AUBUuVAJk68VXEJ9uIYG0Bu6ha2xf6ywpd1mr5H4hs0ejK/c2/CUIhYATtVhs0N3j2SDq
	3LiwXI96YlNbJHOzMQzM35b707672jimjGNcnFZCyc2NsGX3KtLtri8RvW8kB45feqiYT3RR6Iy
	7XPSXmaIHtY8D+J3XDaebP+Shpt4QCZnh/wNGIiNj/QXHKuXxv4X8uoue8Ii1IPJ0/DdhNX6BDA
	zccFyPavtObzuDTl3tKSS3aA/srNLiBjLPLE7YpQxItNxgus=
X-Received: by 2002:a05:6a21:610b:b0:3f9:da1e:970b with SMTP id adf61e73a8af0-41f333bdf37mr2692662637.52.1796994345103;
        Fri, 11 Dec 2026 05:05:45 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1603251a12.27.2026.12.11.05.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:44 -0800 (PST)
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
Subject: [PATCH 0/2] rust_binder: use stable thread-group membership checks
Date: Fri, 11 Dec 2026 21:05:31 +0800
Message-ID: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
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
X-Change-ID: 20261211-binder-review-14-15-01fca8f588e0
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.

Cc: stable@vger.kernel.org

The second patch uses Task::same_thread_group() added by the first.

---
Shengqiang Zeng (2):
      rust_binder: use same_thread_group() in mmap authorization
      rust_binder: use same_thread_group() for process membership checks

 drivers/android/binder/allocation.rs | 2 +-
 drivers/android/binder/process.rs    | 4 ++--
 rust/kernel/task.rs                  | 8 ++++++++
 3 files changed, 11 insertions(+), 3 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-14-15-01fca8f588e0

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

