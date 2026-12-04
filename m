Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410116;
	b=tYUfd2/GHD1iZ9ABizXWNjDzi+SuPtfW/ZULCWDBJtZZV5tw02tsHw9TExokyVOrDmLf
	 0QyggyT0pOnWU2OdyGqKUT/3elvsFcWU5TN3S4py5Ryl1HeBgv1/idrWZalY8E+alRJzc
	 FKZlv8ltWgYGFtjD+0MM75coJTmzIFGBvnkmGwp0KZd2Vdf1US5Zd/UI3acJx5+CUBgIL
	 pFbUNlHgd4gnjzkSrUTc2M/PIQW/2MGsYqToTJ+zVHTJZFySU0Pq3ttiJbRBfTnVM71pn
	 YdYqF3SH0ZDjbx3NFTzQwuxiOK4WGA80UQCaMspn8Qig09gOB2QXpn9uTvEZEsA9/OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+nHUqN1mKsxEjRxg9p0xZBPBEXPTFPoca6qT8Uuh/UY=;
	b=FxtxEvl4Qtg5b2h/OPZUzXxLV51Rgtl9mxnaJ7Tnei1SY+bJJ2AvXVFqesdDrJFEAwRn
	 NGFnjnXH1cnxl5WmxJZpIafFYrAKASz2MilF/zSLlIhIwQvGqbs6glYquHxaLoiCgt+Tm
	 AdYJ2BFzPD23mKvVQAHaRRNhPRYzqfPyXbFzQf8krhMcOJnotKqcwpKXshj+0zuIz9K/m
	 E6SiHX9wsFBGSqtIZRsgDW9QopQn1lphoP0hvdz3QVNrqemAgpgFEVlv4YbQwfHA8gIK2
	 0JGJIZoEGJT1s+fyOSSfic0FGl4KZpBZ15C9kShoS8R2Giez/CNJr1dCea6jM/8SPwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5sKbry8;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305CF606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 18:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305CF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5sKbry8
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so1688601c88.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 10:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410115; x=1797014915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+nHUqN1mKsxEjRxg9p0xZBPBEXPTFPoca6qT8Uuh/UY=;
        b=J5sKbry8CjYTot3xCvSCB2mhJkMAYUrFMuWW4US6ZIhaYDxYhx0R5eIYB7WaebjYvI
         iBH0NgkYJrImbpp/Lx9IO6tWCGAN4bzlwveNoGX+PhrMnrC/D4Q1d61G43ylzf7+t6Hi
         srCjYvHlAtGdcF/PCXuuF7xC4VpzyFQFmneR2Z+BTtMiahlN3FUFFkfTJM8LB+JYE6mM
         MLFFdece/kpNrbwRZzb50a/NaAtEJJlNvOcE6lf43nw8Co2jn0TjMs+lNzFZvRaHV/my
         kH250rng5oby66g2gEysgNQueftkveqrlRvOVhUXRG2q8N2E/ibiH+o5VfhpO4gFfbdB
         F2TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410115; x=1797014915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+nHUqN1mKsxEjRxg9p0xZBPBEXPTFPoca6qT8Uuh/UY=;
        b=QFksPQuDSGg9lVkIamJfvc/7VsP3GIXjU1ECXPlSBnnzjbo0irRK+JjfLfWEIoboLp
         0OQfQp9UwKiNc3tE6Q5hrZDaDUjjNLTePN7gdlXSqyOIEhAiQ7720kGbH/R53a48CB7n
         gtW9ZJr+i8n39VSWTUuFT+cYQrHmTUhIQUckThOnZT5JqwMVL2X7G9eRmc6sghCXGlKo
         8X6FoOI1Wll00tB04tPBK0eOQnYkmv2sOtSBZ3uKfp1ecRrrGO86KRRv9JPgODvJyLpi
         We6VkrR5Ii99n5H1H/JeXz4abLtVzRuzXAH7h7OgMexZWOx9BKLoL3yEb98ErrBm4gNz
         ltrA==
X-Forwarded-Encrypted: i=1; AL+hErERuyAIlVJGPluNJdyxOJATBCspquG/lQHMtVj3DjzKEz0Jy8kYmi1h/ZPPQgf9hkgLCLF71JI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b6FZger0ZBKA5T+voKSA89fS+OOW/o3GFBHFWrTIo+nTDL2up
	Zo3NoQuhNDKNFWHdPDUovwKP9xd2E7XJs0QaEsCLehImrtdmhyyxtbC6
X-Gm-Gg: AZFdTZdItN8hi1KD8/SJ+KM1A8h/psttMnT3mBbGnG8O74SuoeX4xjweXrFTP70nhEE
	XXt1F5gTQ5gDi87rAgREG8fm04IESv4syHlUHhmUGAx1Gujk35vg8G5/j5TpFhB+1scYsV9ElbB
	9rn9CPiWVnSz8Et3XC7tfHqJvTagJRrrfivN/o0sriUnTQnSExkuTNbMxqvsvqu5vBPds440/aI
	5eI+7l3kyt4CYyXJ8c7gJAv02wKpTBvM9/DzmsStprUJPN468ykZ8A7ciU6uIYeXkxnkmHgZ5fm
	VhYHsKKXbh25cEMgDggv/Smk6Qtp+TSOUfDNZbbSzZPtcsWAY7U73VC17IR4HIczftDpYHeUAgJ
	owegeDkI3xmNyEswiev/7nPmTh56XI1Uqz+YTueuviVW/hNaqw89Q9AvqXeodXfNySroq387+kV
	Sy/OF4wRBOLSLbmdAxqHtQcNYbZCOUHWmudfaqG8aPSjspPeL9vEziXe1PyDECCgQnGcGWLTdxd
	Gu2eD/HEgxeohQDOrMJYhU7CL29mnGLoKDktpRjC0o0U4ZA0UwWnnOzaerX5AbDtBPZwaaNSX1r
	/VHvYIWlrCH7/QxWbDhQcqOpq073vp1QP1vRzb3TTDBnmnWSfP8nhDVeevLQ9HNeMP4=
X-Received: by 2002:a05:7022:b191:10b0:19a:20d3:a3d6 with SMTP id a92af1059eb24-1b5d70640fbmr2321429c88.1.1796410115117;
        Fri, 04 Dec 2026 10:48:35 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm9090811c88.1.2026.12.04.10.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:48:34 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Frank Seidel <frank@f-seidel.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: hdaps: Hold hdaps_mtx when changing the axis inversion
Date: Fri,  4 Dec 2026 10:48:25 -0800
Message-Id: <20261204184825.1686301-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

hdaps_invert_store() sets hdaps_invert and calls hdaps_calibrate()
without hdaps_mtx. The comment above hdaps_calibrate() says that callers
must hold the mutex, and hdaps_calibrate_store() and
hdaps_mousedev_poll() do. hdaps_calibrate() reads the axes with
__hdaps_read_pair(), which runs a refresh/read/complete sequence on the
embedded controller's I/O ports and then applies hdaps_invert.

A write to the invert attribute can therefore interleave its port
accesses with those of the input poller. The poller can also use
rest_x/rest_y while they are being recalibrated, or together with an
hdaps_invert value they were not measured with. Both lead to wrong
position reports.

Take hdaps_mtx around the update, as hdaps_calibrate_store() does.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers.

Fixes: 860e1d6b46bd ("[PATCH] updated hdaps driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested; I do not have this hardware, and I
    have not observed the race myself.

 drivers/platform/x86/hdaps.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/hdaps.c b/drivers/platform/x86/hdaps.c
index f11f726d2062..993d9889fbf9 100644
--- a/drivers/platform/x86/hdaps.c
+++ b/drivers/platform/x86/hdaps.c
@@ -435,8 +435,10 @@ static ssize_t hdaps_invert_store(struct device *dev,
 	    invert < 0 || invert > HDAPS_BOTH_AXES)
 		return -EINVAL;
 
+	mutex_lock(&hdaps_mtx);
 	hdaps_invert = invert;
 	hdaps_calibrate();
+	mutex_unlock(&hdaps_mtx);
 
 	return count;
 }
-- 
2.25.1

