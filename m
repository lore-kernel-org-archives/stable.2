Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473991;
	b=HKz/hp0lyWTABfD4zM20SZq4kut3HA/rpYdp5NAaJwNaUjqdApUBGkM7DafwpiBhFsXH
	 r66DhRnsN6clI1tAnBrZnbIQi0uU3+ooZH1OIfzUCbkyOrWhhkrTKpGS0Q0Ij+NsAbbQj
	 Yd/McnrT1XFkbhYufKnffoj7Q1kDXqjc+zUGvO9+H1d1u8WnhpWt2H3KpXaVbD5CgEVE9
	 IKsV6YJcBQygoOx0+k8spp2I9IcNnKXz8VmW0pPEXwtCGyRCwbLORoWwa7nw0Je6/rK2+
	 2RkEVjW3dIaXoR/IbgQsgx3CSL9Go3D6DmbwCdpHIlPgqCX+2nb2rV/INBliqQFnNgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=lh1KeQaAABa0f0iM+lGEcyG1JKij+cccaL5Gjm/Hf2k=;
	b=jHHhGYjMAX4nghQa2CbJZWUVjr2Z7mDyNqQTzemVo4yvsR1uDxNCRieETlfXRQn+GdM5
	 znru8/1AFbFv4HIyauqI6BJd7U4RnO+tMKBuw99Mm3oHMZ9z4XbY+SB3F74mmJ4m4jHby
	 eWM/dHO7Ee5CNXAeBOMl0zs/Q1Lp2J36WbWKD722JThQO/uI7tUZwz2XejAux35+xYC2H
	 MPByAb99L7KPQEg4OVB9PDvVp40xbV6OCDhWlPCh5pN2MuOsNd/HPMHSMx8EKOBQJX5Tc
	 xdv0ISC7L/XdL1x5WszYVt0jBqHC4TQs5FCwqF2h7fEJ24AE8R2Z/qdNbEPQKdobRNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqGC9Nvj;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C16606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C16606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqGC9Nvj
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f1a4443407so1249495ad.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473991; x=1798078791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lh1KeQaAABa0f0iM+lGEcyG1JKij+cccaL5Gjm/Hf2k=;
        b=nqGC9Nvj4IZ7qvyMK7UzXZY8R/RS1sR/bGF/xK0KuXNwBj39LIn/kcW1W40lNbfWTb
         vD1ahVqNfk1YM2fSUtJ0ZBlF9NFu37YCFBkpfBrJB44Wv3rEfzDg4DLBqhz3cKntFOvw
         EWwvzlsAiJGzZy5EJoSmh2kT5mlcdhfQcVlZKvjCaSuuA/s9VATUnk/eNj0YM0T2Ag0+
         fwcC6yRtI/bPHlZ/VgOdRURU7kFa/mQlN9uW9GxY/o2qCT1OUy6WhlxW0CpRSdcTkpe7
         GYph80lqehMWsBp7d0rWNyyupKgB467wzuuCG900Q0tvZ6LUlNbYEd5D2jPbOHGDAXVS
         Mbaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473991; x=1798078791;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh1KeQaAABa0f0iM+lGEcyG1JKij+cccaL5Gjm/Hf2k=;
        b=mCMtpeb2bSwwVGAiz9Kc05gdj3K0GrlxB1sYnyWYNE8tRa0VxvuucW5jwcOJQEBE0H
         dO1kXWakruidVMsYVpQPbargNbZJvOulhtI+IKAv0tfcBH4pr8wpZVhibsK4kcBH5Cju
         Hq2ViT73dDaFp9jGUmuwXLK/74+iQSlc+0LoIBZc3DMZKcNB9j8n3joADd03GbtOnX8D
         NuMAPFO2RWID2zhSDpXGZC/9Q3nO6mfzx5bDnGlh0/wFIJE+AsF6n+2SyGf0v4yNh2vw
         xpOa75CzxCL5UglfOaaW2f7lSNeTMN3s1aJgjIQHaQSLCGR+Ke7D9V6bsKAngRbbpo7R
         pZAw==
X-Forwarded-Encrypted: i=1; AL+hErFlnt/74Qn7k6+wnMRiw/NgVtKs5STwXbqPLk4ftTO653991F55xdQcLmIfGDxTmTngjzShwGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyTJA21NiDKOHNPmfsVa2u+MDCc6Ge7s/WeuX+nQD8zA5/GDf6
	FX6Lkn5Ns0WnJUC7bH03mtFtV33PwssNmCY6JeIrun23qc9zuEuzjcce
X-Gm-Gg: AZFdTZcjYByRDIsuEZV1R+Ah+9lkd16nUihBxqG6ZfM7v2CuhQDcM8C3YBatUzK0bX8
	x+SUJFZsfXwkB3T25mUBtHeqo04p+5CpnMGPLqdsfFq6VfbInVZJxGVSK8u9JmjIcqz0HqJRgZa
	F913FTwCGvf7Y3+q5jzyc4xp+9Z8r+y2Xw/xuirbxG3hZQ0TMvKLZtLTo1NZYOztLgLh9m88+VS
	6fNlu1/KHPpGRYBl/9ArZCgB+JJV8Ibw5kHmret9XAyGbMWQUl81fTSpjpQKHiKyd/OM/CkdCqv
	MbWjXgEjNejnwkQQWwgz8elpNi7KqNV/LMucMSkTO6AfZ2pHGbY/49/JN5CzOb5CaA83o+539bU
	dS5RpynzapupOvB5b9/EMMklm4KtoAIsL8zudjQIJZE/DVO5ZFkenBzspXqrjRumqOZyDaiQR1T
	CxOcNFVWAH/EFdk66CvvIrAd0TVaqcH/ap6l4FDEPX0XykaIV+50g1g/VDC8im/9D5zQt3hOiKI
	I61e5p/lVhL2zyOXAkAS5RJcBIQGK9zyyWkQk+CDiqHYZXgyTzBg19FGxxfvTIxkYr59Slkycku
	twakH0kXi+JasRfWNUQmETLl0e8xaAaItmdwxtaveidk5tkJzlEfXVa7zTmDkFao9SW/jsLtZcb
	tAr/SwJotnwCXpPBpDbAzFRqlsRuNWq3sBKNidUzw1QrY4LM=
X-Received: by 2002:a17:902:ea0e:b0:2f4:7b18:baf1 with SMTP id d9443c01a7336-2f548feefa0mr3914085ad.58.1797473990422;
        Wed, 16 Dec 2026 18:19:50 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm65400405ad.31.2026.12.16.18.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:19:48 -0800 (PST)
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
Subject: [PATCH v2 1/3] rust_binder: report death notification allocation failure via BR_ERROR
Date: Thu, 17 Dec 2026 10:19:23 +0800
Message-ID: <20261217-binder-batch3-1-functional-v1-20261212-v2-1-c3e885630874@gmail.com>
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
Acked-by: Carlos Llamas <cmllamas@google.com>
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

