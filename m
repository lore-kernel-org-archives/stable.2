Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493916;
	b=j+eNzBalwMjWwn44Iwt5+P+4yHt2HrjMxzTtK6UwBL0Z674lIklCn4trzu2lY5ZhVkv8
	 3Ydl4I9F2QfLXaQtj8sNoRq13lZNF1UZYXWpI6W6gm6aElVAwuf98U/OV6rterNkYKNru
	 rM35Zj85dDLdEAyqGl8N5Re8cZyQV6SRUVLkFGDZcUC0xW8PAuX30Z65iDY5hz2084/IY
	 whgFyrwqVbMIRhYk0JRu/9k+f1HIDfEch9kXjH5dlRZwdS+v+UeoRMkvXtL8PBn630LSL
	 Ae8iAjxkVGO0XrNjMwJjIX3pmDFYZobT0p9Xv15YJSA6WPNtrbdCb2qBb0drIdA1oaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=LptYUz+sFGJbI/Q/a8OZMVANF5LeExla0F178c7Wv8A=;
	b=l2NaWOuuth1esR4WnSyjttgpxyTAesdqAmTlJ5kztPbD4ReeCmHSEgf50gRVnIJIkOeF
	 pJTROrgr2wBnXk5fTnp+HO09+7+K0XGNiwP5gHIJ8ydhSdgUVATdSSO2YOnjtv3Z4kr1i
	 eWPCbCoL70jfdW8o+lsa+GHy7cUwlerYDEM7W/oVjhpZIeyFmfBKnOfQ2Ej/x06SWgGeV
	 mA3GTvp6uP9IXYZ7PP1br7I6nCoh07tPg8ff7wpzqOiSXOxD3AIVtGzvxgtO8umkM6jxm
	 2k9wW042Zcw8m2fFotwoH3lNU2IeUfurEog1ouoZFn9OLWLBLGe+nL61qv3ymfgpgHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbNMiFHf;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B4F606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B4F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbNMiFHf
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso345135b3a.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493915; x=1798098715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LptYUz+sFGJbI/Q/a8OZMVANF5LeExla0F178c7Wv8A=;
        b=CbNMiFHfuBGAP5tJ1e++YtlKIu9YCWIpMPQAX+VSDAyGlRu7Rdz3IWZ1EtujJATPzk
         FuWkv9Yy1Lhc1uxfMkrLG37VrWN98XettsTt7EMX3D9sS9hOET+3AMb8C/jTVQk0f3pm
         AFlCOMcSrTK9uIWg1vAVzqd/6EA0XVWHXRd2SFHVvsIgt/UQmV+pjtHrgwRxONu4jh3m
         DtgJIjG6OAih+ptZjR6N4XS/5bKB6LvU0vHKshDbLzUFlWizqF5SecHRr8ty9PkA97ue
         VHP7CpltU33H0pAogFan0XTP50WjwIf/OCWpdsTYG3KGowEa4jBV6D438R1UHagnIgvf
         5h4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493915; x=1798098715;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LptYUz+sFGJbI/Q/a8OZMVANF5LeExla0F178c7Wv8A=;
        b=kXW3Q3/yvPz0nylGHDtAYqLQFpEANoG3iNeKUxedGkww8FXxH5cAiy9P3JFzKE7GtQ
         NTdP9IfNhfL6YqCYctl7TzsyXfuhgk2KuP/V0RlUbISzGXzafHkE8bb4q+dT1k6xGjIl
         aI1Ign2wzym8YoYXONo2d55OYj3YCs6hC7JlHAQnmoDU+zwdghQjkxZTk4XajRd3SM/R
         9Sd/YFlVPA4xhUvfz8ShXSdeTTHwl07QUNGNTN6X+N1n0bsWFCOgBvC4SLcVpp/XZ4ov
         Hm72gE6RxQ0j0FyJGdwmQQXUosCA2lML35JCaccDvM096rWRJF4ZLt5lCfYQCSka3J7j
         PRkQ==
X-Forwarded-Encrypted: i=1; AL+hErE5Oomv8xHG5Fh9WFoAJBqEQdmlTYUqzdu3jvdL1Db9MJQt9P1DDrSIB3AAVbKDqHfWpACaLOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr7VMmQWxSgm+aakrFBKcQLdHT/aQURpRXzbl8m2jIzkX2ux+U
	Uxip0P4MCKj4adJhvBH7/zIckHGsCJK6fD1EmSD8ZGE9ameVeIAn+NT0
X-Gm-Gg: AZFdTZc2dsOOg1b9YDY5qJ/OLCHH0aFgKsvpqNAt/3eUBEj39xsKBGTiyxdwWx/kq5k
	+n0D/DdKIpOOEiqQhcFwWxzgaF8La0Bhsp/RP9JjMGNl+eGgiMOHxRACGqZkyzh3eoBVZEMlCN7
	MKhu94jIqT6U7URK4S95BG8blnG8l1AxIccK/vYt+na+9FxYWTRei3UN76EF0JwRymx9tvH72Jz
	yI1t2I3H+m/MeDFr8L7JMAV1wXQnqtW9A5jpn2hbwUd/raw2ZnbNqQEPN+TILu6T0xLf6+O5RFL
	gIk4xcFUxIsWVgfbApgjOPMSCSHN9ClcwrpiIvLpZnPaJnjxcAVUIXyJ0dgz8UY4U4ffduVoMfy
	+cKXq7RA+WjHy63qfcQIK4TLgda6IOqP/FOWYCXnZBCj74i+Lq63PAFYblasnrpIYUS623an+66
	pEzdaiyQZTGAxUb+pB0+SFjte71RiznzmlxlHuHVUxPiBmU1VX8P9oXeus86lquJH7xbwojRr7l
	QQym//TqHXeNQlM7P3yZ5eVDAtBtenwg7tAWV4eqd/Q8Hh8Zs/MMtfadYUubF4xnAOauNrHpKPe
	7VFkx21CiWTTl03nst3VsAetAiVQckBRhvaHnauoJi4pAB7vLvPyfCeXpXZ+VeyY6DszVSMpOuz
	Yn2JjMO/ckSxJjdBeygauwIWuXXapCUbpxicn/iVsYewjV/JN
X-Received: by 2002:a05:6a00:a257:b0:8e0:5374:19a7 with SMTP id d2e1a72fcca58-8f210f22944mr762130b3a.13.1797493914803;
        Wed, 16 Dec 2026 23:51:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:51:54 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 0/3] drm/tyr: configure DMA segments and synchronize firmware buffers
Date: Thu, 17 Dec 2026 15:51:26 +0800
Message-ID: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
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
X-Change-ID: 20261217-batch4-work-d702039ac7b1
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Configure the DMA segment limit during probe, add scatterlist ownership
synchronization wrappers, and use them while filling firmware sections.
The firmware path transfers ownership to the CPU before writing section
bytes and back to the device before starting the MCU, using the same
bidirectional direction as the shmem DMA mapping.

This series applies to v7.4-rc5. Patch 3 uses the API added by patch 2.
Each intermediate commit was build-tested on x86_64 with COMPILE_TEST,
LLVM=1 and CLIPPY=1 for rust/helpers/helpers.o, rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. Compile checks accepted explicit unsafe calls
and rejected calls from a safe context. The final exported patch emails
pass git am --whitespace=error on a clean base.

---
Shengqiang Zeng (3):
      drm/tyr: declare unlimited DMA max segment size
      rust: scatterlist: add DMA ownership synchronization
      drm/tyr: synchronize firmware sections for device after loading

 drivers/gpu/drm/tyr/driver.rs |  5 +++++
 drivers/gpu/drm/tyr/fw.rs     | 15 ++++++++++++++-
 rust/helpers/dma.c            | 14 ++++++++++++++
 rust/kernel/scatterlist.rs    | 33 +++++++++++++++++++++++++++++++++
 4 files changed, 66 insertions(+), 1 deletion(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-d702039ac7b1

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

