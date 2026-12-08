Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716371;
	b=A4y7OvhmJt4gEFKgJjaPVtJLk78fia6uyRpMlSRH5b7V/0cAHBLyCwi21q+5DwXCbkfg
	 XglRF8Xzppkbhg7PRzsoQdeWZXGIclpwlfMtjtzuE/OtCPZ0MLcMNkZ2iq4yJD05sRKzy
	 yK3+5CVjTgJRhdyGJ3q3zCP4/unH7Ee+lgsRFu/AI9icTjlQTplVLaOUtQ/2OK0ms4LH6
	 9kdwbDLL34Wcyb/SHn/MsL6rZAqkn7eZcZ04zS5j/6YdqeO8Z10BnStwvExdQ+2h8fYmf
	 hpfmAj79E1CU9VvKBXxscvW57aM5YgZ+Dq8wAAVAzi53gXxCl5bGNUXBaEAnaYwIJRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mUmedrkDnplD4mRDWF4StwODeYlPRqS9hqXDcpdpF80=;
	b=zXmPX3ZrADXVzE6zLJrlrD8wSKokeymTFmG30e1Fc9MsSAOcyfZeNd3ms1i5R1UwYEQV
	 oiOoYGOmKkxo/5MERaxEy4BWkY+0J/CfYZ8lw75D6SZhLag6fp3eYY6etUK/eqgkq30g6
	 u4SpGTuYAY8KQzcrsN+tev73D8jSj0Ys2ab0G2NHAxbEWs2jx0iGQBNAtYqoiFAfGsndl
	 1ylasT3WQGpjdJeQo080uFXzjHrHyoxtj+t0TwG32iJTkvhupoHst45+nHZkTM30SSnCJ
	 mFIaPfQD6W0LKvxT+GvAUfX+HNrTl/E8TbYXmIxqEYlhyJcnrpVdlO6WM3r+NDkYJ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecAKCVS2;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81F1606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 07:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecAKCVS2
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so745095a12.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 23:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716370; x=1797321170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUmedrkDnplD4mRDWF4StwODeYlPRqS9hqXDcpdpF80=;
        b=ecAKCVS2FPlyU3R3q2inBDfQapguy6B8zeWcrDbGn4WQbohALE2o2BQHGaRwSCQ+Ak
         W83zCmT4jHx3zYC4EttG3nmMxrsJ1A3HRkTmRSe+KaWIrj9Rv78HcJtqZoIvmWqwSkq7
         10aIOc5nAuskY5lfsRh+cu84Akfa/WVXo0CnUz/+srdJdyOz1f1+Bfoz2Pu6f8jGEib4
         AWpUu/Ghk4JIh6o3xoxfj6SWIaIIla9Vr1/UHy8XvcwHY03KlDKo2mWYV3znua6ZTFZR
         7BOQaCoLJgndpXdcxr2QXJo4Vj5gOJKHcJIkLByKWbMuWHCtI7fGyICRFV8uIcRgLDEe
         kwwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716370; x=1797321170;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mUmedrkDnplD4mRDWF4StwODeYlPRqS9hqXDcpdpF80=;
        b=1HPCjZiJZyxIHRIsQNv1VNtNrH1elEzzFLmjxCGw3PyxbISusUvjZjvQRzenwBYToN
         vatDIakY5L3LOSAUzjySKzEO3CTpQ94PoXB1s7igbBEZuktqSdpbYDF4B8xXbq0NeQqG
         4sHtRX57CB8nyHHoOxpi6yzUUVOjZfB4tgEw6Hd9/Ao1H20vSaYrJ9fpxt9WxawLTgW8
         NmUQW8KUisSFAzfqUqTxIEhXzk0eYMoOz3Sm2ijzsI+hfEsn2dhndsl3KgDnLDfc5ewA
         WH6vEQyR6OYICg6F19ZN1MjDM98ybBPIn182+yz2iELYsuJljz3xFtfbWrIn6Eej1RB4
         I1BQ==
X-Forwarded-Encrypted: i=1; AL+hErGwCVpOq87qgvOz1bLxKNGG0RYNzZEMIN3JX6if/V0kZgs7RZ1VScwgX4Kld/oEoW/o1lv2V3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT5Rgm+xALW1glD8Q0T8kE4SBVfNx1zF+/SqRmE3JEjN5O0chy
	NbVmRtWn/kDXqo1Ea34LDzYp3COhvx8dRfGKnJRDwF1vgSKPRhdxm3jfYJkVaP/6
X-Gm-Gg: AZFdTZcec5GfJjHrS4cCUh5oIGclevKQ4VSw/vOALFxCuQTqeWB4Z+jtOGtIuPQG1ZV
	/vozaZa1I3c6ZbyB1NseJzt4Wa7fAfmQ/PxX6C/WB0l+geN++f1zyP8+HlQcCpWI7u8cSsBG/uU
	WpB+dRatWjzQdXQpPrQw9jHzF7JtOc2z4kELaQBQyE999U3xXjIns56Jhfv7N211w0v+yPhwluD
	8BpYSEvIoAqz2XnYZyWV/+Z0qUjVEBgZso8hARh5sszrFyvJE7XAb65gHwWsrlXf2qfT4bRYHLK
	2+FleQOschYTjQKR4Clxc2J6fYdEjA7+Kd9Z1QWsiMIfb4YLSHwvg0Or7/3uFcaSIJdqTnJ5uE2
	Dy7KSFy3fO284CB+qqTXUj9y+vSK1rjOycn5XGffZSRgxi5HrEHtRkFAXq1fnGK0sDFF3qmm1Eb
	jKobaLGQwjTG1cl8DWHhbro6GR+BLZ5TT0npnrSKB+52Ztw74Ly2GKxjU3u38DtwSWUO2i3pcAH
	BG4Rm9qfoWiRUvA+SgkeQk56lxcLZnnzY4NsFs2wT9v+9L2Bn9ZLUA5bYcWEu9K3kXyC8ru1NN7
	xD7oNedtAhTokV9XG2WwEmhbK0TvZde8Xk1xMw==
X-Received: by 2002:a17:90b:4d8c:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b5e064c9b5mr10806406a91.27.1796716370052;
        Mon, 07 Dec 2026 23:52:50 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm2972456a91.11.2026.12.07.23.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:52:49 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	rust-for-linux@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	stable@vger.kernel.org,
	Shuoqi Yu <yusq77@gmail.com>
Subject: [PATCH v5 0/2] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Tue,  8 Dec 2026 15:52:25 +0800
Message-ID: <20261208075225.10280-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Andreas, Miguel, Tomonori,

This is v5 of the Instant + Delta invariant series.

v4: https://lore.kernel.org/rust-for-linux/20261204083408.229840-1-yusq77@gmail.com/
v3: https://lore.kernel.org/rust-for-linux/20261203092101.63850-1-yusq77@gmail.com/

Changes in v5:
- Rewrite Instant±Delta with checked_add/checked_sub and a shared
  from_checked() helper (Tomonori / sashiko on v4 1/2).
- Do not restore Instant::from_ktime() for the tests; build fixtures in
  the KUnit module with an assert that ns is in 0..=KTIME_MAX (Tomonori
  and the 0day dead_code warning on v4 2/2 under CONFIG_KUNIT=m).
- From / Signed-off-by now use my real name Shuoqi Yu (Franklin-Qi was a
  GitHub nickname).

Tested:
- LLVM=1 rust/kernel.o with CONFIG_RUST_OVERFLOW_CHECKS=n and =y.

Shuoqi Yu

Shuoqi Yu (2):
  rust: time: keep Instant invariant when adding/subtracting Delta
  rust: time: add KUnit tests for Instant Delta clamping

 rust/kernel/time.rs | 130 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 106 insertions(+), 24 deletions(-)

-- 
2.55.0

