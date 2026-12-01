Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137270;
	b=nAADfBrqLtct/QS3+gmELeLgbcJF7q2CWf0OMNapfu9OYwm+8N3WpyN5M49k9HEIGLpT
	 U/3SSNxxoxjF1Of50/nkXknQeL2nWdR9LiRBevQWJ61feTFacFxJH+NzKqKMUcLPTyFHx
	 yDwWKqPWRUYotRBVcdVzfN0ULbcRvO85sgVWQv8+MuP2QR+gFhocDqvOcl4GefNLPDozQ
	 3jJpW4f/VBpxrb28UDEBnCYfcO2geGx3LgWLvLRcJoL8AZdXmyparUcwImAN3vVwp8WE1
	 yTonOQCHXsD/c14PjH+LN15OjyHtRT62UGEiWGtrgIReieh3B7xHX1aQ7j0/PUMnC5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qnGYTZ2rI4DPUcsS/o22Ks69353RI5bOyNETQUEm1MA=;
	b=bP5CPL2ccGB5kELei+/bm3QZYI0ol16yQMBH1VnsIXoMGGRdS7ll5j/usH1a8dxWLFur
	 mk8FYczufQDK3b0aeHmnphK1E151LDaSTV8mVTI5AjUb67rpRh9hzCCd8+AEz1Uxy7MAu
	 yLDLdVfpSePzjUmcMNmTmXWDRObW6Y0uQLOKYi392V3SF2c80rlSo+/J+e9LgFQeRS9ge
	 hPqFVPIO2YzCngjsLTvz/LDrmWjK2RRVKVRFoTtMFwmXGSMPzUQCH0S6DNvsa75kK/Jlz
	 J+ctecIsHgZonuqqdJ0rvzBf1hq9J6l2PxQeka42OEfWUyIaCJYvFUZ056nQknjQllA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLkOuGtr;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8B0606A322
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 15:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B8B0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLkOuGtr
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so122778755e9.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 07:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796137269; x=1796742069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qnGYTZ2rI4DPUcsS/o22Ks69353RI5bOyNETQUEm1MA=;
        b=yLkOuGtr7xsBcXN0MPoeLNaZmBhecJM2jqzguqfpuegMAeiDl9JioaarwO6/XBLlkH
         PecZqtV71W+PNU9gJuFU8JU7i7isSmsrZzfmZpOqVRV8ZaLGZi/fOnl6rjtMUrpwukmT
         MGgD3y7gw2pSoE1sxO77b6kUchSK2s7MwgKP5Hui3tbi1OmDcb/5JpCkBF//TNMIeG4C
         WGVefCGfOr44r2ZIQH9gsjUp+3879+YSgBpVgzA1n4VbFjFfFZr84RWm/JoV98K16IrV
         Ka8vuZBQsE0mYuX/l6ZJUP59pBetSIjuOKsNTBdjVK6ltfSHYjzUwBAM5lpDqtX9NLXK
         gvbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137269; x=1796742069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qnGYTZ2rI4DPUcsS/o22Ks69353RI5bOyNETQUEm1MA=;
        b=0psX1ZswyCjOnuiS0017HJ7UURn5ZkgX/Cr3Y30zyukHrVr2kac5GojWLzDN+/Iivh
         aRs1T8TufhWNiOilyBsE5RCfWnoUEdNP1W6vI/wSwKVFOBmVI3zQmnvgjrtqRT+a6XR2
         4KqvW0imXBWoFDRdsRpvWyQQiiEL6E+uV2bT225POBQuVT/nOvffChqbswhi4PRwLtab
         AuqBE698LDcVY6PAWkMVNnaDiEddBdkKNe7C/4mHFWy1DpMn0FSqgRYjUjM0nQWacf47
         jga8mN1vEIBwNcQ33Utmu7pU6/vLGthTTXOzHWx/b6L2prVS11KlKepPeML781oX+fV/
         2ZPA==
X-Gm-Message-State: APuU4Z/kH3frAojdJeKIZQAB5RgYZ18paB0pOhhnrG7FFfJfuzXWgsiQ
	UCjUn/1PE3dl/wt9OMkXt6cmcYhI2S66a+8+ADjlA9nWpP3Th0CLaU5Xw173AXcq
X-Gm-Gg: AZFdTZdYXP4iAS8LR5v3XscZvGe0sMID1vW0E27W5jwgEoEW/vXonYdbpUbLuKTbOEg
	zOMQYF0y5NSqMZxwnsVTjoCBX0eojl2QV2y6YCcwcClgXj4q6OU2cgWYMK8YLFrT5lw7cM7Q3y+
	GpWf2wx2qOhV4AqvucyUhqhyOZlkFp6v3AFBYcnSPVzLcF6OTnKPt4sMt7nAcDv6Dtwz6h/XpAC
	8prD8I8FrRoxvwAeEIE3EEy6StOcE7a01CzcIk0Ep75KFR06vjZdYrMIWzzm4npRfdDkkgnAEky
	Nkjn4yH3RifTHnYoSlBD2fwIH5JjWSKfEhAFpfw5GCDG1TlmrnS+M9OXvOmOEiN5YJFmviKohXE
	9dVIUq2LN0UYw6qGWYqOl7sOOdMgauOPUA5KE3v0lRKI0SWkzK2Pl61OdizOD+bqYZTlBZyVERF
	ysv/ajJ1eSIi6hUoTCyOxC5vIufFmVi3A9sVQCCGJZX14EzVuXB9T90K6u4brJwvnx73cypENKr
	iWEXz0+ZUo+fGCrxwZ+id6ZH1MR1AnasDjZAPyMGVCGYE1IjUbWtVzNmLUr3VmXvj34uIiAdKEz
	7ElP2yMYHF78rBu1kyoYikIz8RXdFJohHbkFYXA=
X-Received: by 2002:a05:600c:1c28:b0:4bb:867b:f0f0 with SMTP id 5b1f17b1804b1-4bb88810708mr809181075e9.15.1796137268310;
        Tue, 01 Dec 2026 07:01:08 -0800 (PST)
Received: from grower.termidesk.ru ([185.32.132.89])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm954355915e9.6.2026.12.01.07.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:01:07 -0800 (PST)
From: Alexander Martyniuk <alexevgmart@gmail.com>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alexander Martyniuk <alexevgmart@gmail.com>,
	lvc-project@linuxtesting.org,
	Mike Marciniszyn <mike.marciniszyn@cornelisnetworks.com>,
	Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>,
	Doug Ledford <dledford@redhat.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	"Michael N. Henry" <michael.n.henry@intel.com>,
	"Michael J. Ruhl" <michael.j.ruhl@intel.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyan Xu <getshell@seu.edu.cn>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH 5.10] RDMA/hfi1: shut down the trap timer before unregistering
Date: Tue,  1 Dec 2026 18:00:53 +0300
Message-ID: <20261201150054.510414-1-alexevgmart@gmail.com>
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
Content-Transfer-Encoding: 8bit

From: Hongyan Xu <getshell@seu.edu.cn>

commit a1c9d476c2316685f85fffb6450ad88d01836357 upstream.

MAD processing arms a trap timer embedded in each hfi1_ibport. Device
unregistration does not stop the timer, so its callback can run after
the port and its containing hfi1_devdata have been released.

Shut down every port timer before unregistering the IB device. The
shutdown form also prevents a concurrent path from rearming the timer.

Fixes: bf90aadd630c ("IB/hfi1: Send MAD traps until repressed")
Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
Link: https://patch.msgid.link/20260928134151.1213-1-getshell@seu.edu.cn
Signed-off-by: Leon Romanovsky <leon@kernel.org>
[Alexander: del_timer_sync() used instead of the timer_shutdown_sync()]
Signed-off-by: Alexander Martyniuk <alexevgmart@gmail.com>
---
Backport fix for CVE-2026-139571
 drivers/infiniband/hw/hfi1/verbs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/infiniband/hw/hfi1/verbs.c b/drivers/infiniband/hw/hfi1/verbs.c
index 693922df3543..06cb57da73b2 100644
--- a/drivers/infiniband/hw/hfi1/verbs.c
+++ b/drivers/infiniband/hw/hfi1/verbs.c
@@ -1950,6 +1950,10 @@ int hfi1_register_ib_device(struct hfi1_devdata *dd)
 void hfi1_unregister_ib_device(struct hfi1_devdata *dd)
 {
 	struct hfi1_ibdev *dev = &dd->verbs_dev;
+	int i;
+
+	for (i = 0; i < dd->num_pports; i++)
+		del_timer_sync(&dd->pport[i].ibport_data.rvp.trap_timer);
 
 	hfi1_verbs_unregister_sysfs(dd);
 
-- 
2.43.0
