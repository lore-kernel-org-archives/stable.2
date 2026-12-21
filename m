Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869429;
	b=a8ipD1h+31jmIVkGQOnAfLniM4o83sp8JqgmqsqUwJM2laJ/ay2laOMtWcbq+EuGTOZs
	 h7FChn0kosTMa/r1tsN3U0C5QDajmbZH0pKTljjGzu750TAsFB9zN+/GYbbONAQT6oFbn
	 JI1mv7ba5qU6DMCUpnssTs5yd4qYIsGWizsK5OB02B3WtxzhARHgBQ+l6UxS1a74+u+Rv
	 z7tY0oAxaBiE/UTGkL07g8M16divoybbUvq0vd8okt6CzUj1E0ARWBIydkLXBDdVmSc4B
	 tKxrYS5dlycqAQm76NJvdkBOJFc0MKJaLFTkT/l0YH6hy47tyjSHYv/7cwGcDaLyZ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VlxePShxo+1xXRU94XTpEZimJE8k0APA1Sg1Kko+QXc=;
	b=z7OlHCvMv21OMz/rJHbmVC6KrWnCJFMNlMaSWgQfxoyQAdnYpW+tvJcVcycPkHoMwjeq
	 rmn9KYYA+dBMaPiTL2FmncTK87swSS1JQDVk/mjmupdRKv1Sa3ExXjKGpz7DptQuB9FZ1
	 tm9AFfx8UHRwc5SR1k5L7oiWQ9TosJpSATy+5dvBD+p7xHTlDYFz7EXu8r31ihZEXT5/t
	 SGQfTdEha4uqE/hjb2Gmgl4omXTTucYSRT+WG0ntmaWWSTC5oH5gniSsH0wCQaDb5FXMq
	 EhP2Pz5GBRqfq29K7KlOvncDaqy9UdR+6Ysc8kdAO0pB6vgKsXVPsL8VPkr2LioolDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0feTH00;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F60F606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F60F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0feTH00
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1b324c772so2432943a12.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869428; x=1798474228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VlxePShxo+1xXRU94XTpEZimJE8k0APA1Sg1Kko+QXc=;
        b=v0feTH00ARzTyespHcrnlymsIFHV6L2rDCO/E32sGFez0W3o0LH+6reuCZgOQMDgUz
         fAja5xx3Jsx0sLp6tgg/unGPcOBkB9SqYsoC05pCav05fga2Ia5+gZktImgrwrxmpmyO
         LMDgEC4TlFO8YjDESE5fVbF7OldgsZsujh/aLwunNZQgFiNjxeojxwaSJfb2R3izyDqS
         1mYZzZiT7DLIS14uIyLTyCL9vA2BkwWHkJcYwq4ZP1rR5gMNXVEVToZrT5zYqKhEVQKh
         voLhzAeehkSmkTOWUPSq1aWQiungPvN7wS/MwyLlCrqa6+9ZqA+ivBSdIt7q7R08YKmx
         AVIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869428; x=1798474228;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VlxePShxo+1xXRU94XTpEZimJE8k0APA1Sg1Kko+QXc=;
        b=nVNVKERTK+gStZA/NMgSElUvTJ45rSYnmJBbxq/TxdX0qfdfoJ5w/tIdaNkTbBNHmw
         iI7IKWF69ZaXqO07Zsg1OLtVP6KNqDqAUZfXfwfv4xYzo/xqGrVKBam7hA3rxERIiEMD
         qoWM/kIeReJso2SKW0QH21qIeWuLmBfXlTLreIzI1xzIMCdytr6VuGp068J+i3MUcauX
         gGhJeYDmlZUdygH19/B5ACqexLm93g/5aL3bFgbTqF+/FIcUIO9ykE3UNG3YhlqqNzfJ
         egXgB6cUQnM9y4TS4IboqAyKSN4GTGrY2EaGUme2LR+ZxT0GIY4bJD4iVBJR57C6KyDr
         ZysQ==
X-Forwarded-Encrypted: i=1; AL+hErHbKU4cBFKtmQIlbAL6DgukmvvBwWMyOH3K/B0GEcuEwGPlrOunQTGn8ytR6Bo5Ys0czndf5/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5uAeVOGsgONZ5aO8p754VjakiR0iYbSeVEGwchmONrVLi/bNT
	qZJaOtg8RcmM1QTX0A41ZDpecCjdmMEaQdqJwXdYXK+KkYUc/M3XMIZU
X-Gm-Gg: AZFdTZeffTtpmXsUoOwZ6WxJCIBUT99HzyrzfU+i5oxJFEOYmaPkqcVvLbSjUfOBa0i
	2P895qs9pC7rZhEi0Gt3MHTTMHPaZ6zuGylM4PleWwIP5VliForbZG1dTsU+0jVQVncIV7VTjcj
	KrDLPPTOtQDCrT8ysGbyoHcMabS1nzEFn8kKoG/DMq5zw2VytnUfshtaUzHrmApfWqdjR/0MKiI
	aNpCY3O7vZACNicsoQP03A2vJIenTXqsI3vgBxtCj3Cs5MlnZfCMX0hagmtCbfC8IJG3WcxzSzz
	khEqwGII2+249NlJDEqpwem5qhEpf1JAa/3Dfgl7CCvRF1kSnd5zTb86wgKwjk+GNn3oK68nley
	kASTiU/nK+3+CR+DO0ykNxvVk6JLJAJ4OAbuq3GtzK2Qr20gp0wnsoqZ1w9+dpqqfAH2bcfIaO8
	ldZXGl+Z/eym8KJ3o8hjcn0yy4IBOwaDx0MDJ4YpF7yHj2cCDTYJlAi/6kfRYkXQk8RHtVit9py
	rd5eVa3rJjZQAxvlF2PtqaJzQOTl4wr9i5YM/+k9qUr4pc+J1dfTw+tgmGJ8wnhCHjS9XjPtRDZ
	gF80xeSEsjfuYQFzFtND9kxLZYOGgmgEixkL6BGugnOmZMZbeCBgqc/AtPYaB2uErGvKuRM8SSV
	4fN9crhjwok4l5aw=
X-Received: by 2002:a17:90b:4c4b:b0:3b1:8300:f48e with SMTP id 98e67ed59e1d1-3b9b3c2c428mr6302058a91.49.1797869428192;
        Mon, 21 Dec 2026 08:10:28 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n220246052065.netvigator.com. [220.246.52.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm4403362a91.3.2026.12.21.08.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:10:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: think-lmi: free signature buffers in kobj release
Date: Tue, 22 Dec 2026 00:10:22 +0800
Message-ID: <20261221161022.557060-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

tlmi_release_attr() frees signature and save_signature for pwd_admin
and pwd_system before dropping the kobject references held in
authentication_kset. A concurrent sysfs write to signature or
save_signature that already holds a kernfs reference races with
tlmi_release_attr() and frees the buffer a second time:

  BUG: KASAN: double-free in signature_store
  kfree
  signature_store
  kobj_attr_store
  sysfs_kf_write

Free setting->signature and setting->save_signature inside
tlmi_pwd_setting_release() instead, matching
commit 23dcd7497c22 ("platform/x86: think-lmi: Move kfree(setting->possible_values) to tlmi_attr_setting_release()").

Fixes: 36560efeab32 ("platform/x86: think-lmi: certificate support clean ups")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/platform/x86/lenovo/think-lmi.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/x86/lenovo/think-lmi.c
--- a/drivers/platform/x86/lenovo/think-lmi.c
+++ b/drivers/platform/x86/lenovo/think-lmi.c
@@ -1263,6 +1263,8 @@ static void tlmi_pwd_setting_release(str
 {
 	struct tlmi_pwd_setting *setting = to_tlmi_pwd_setting(kobj);
 
+	kfree(setting->signature);
+	kfree(setting->save_signature);
 	kfree(setting);
 }
 
@@ -1458,14 +1460,6 @@ static void tlmi_release_attr(void)
 
 	kset_unregister(tlmi_priv.attribute_kset);
 
-	/* Free up any saved signatures */
-	kfree(tlmi_priv.pwd_admin->signature);
-	kfree(tlmi_priv.pwd_admin->save_signature);
-	if (tlmi_priv.pwd_system) {
-		kfree(tlmi_priv.pwd_system->signature);
-		kfree(tlmi_priv.pwd_system->save_signature);
-	}
-
 	/* Authentication structures */
 	list_for_each_entry_safe(pos, n, &tlmi_priv.authentication_kset->list, entry)
 		kobject_put(pos);
-- 
2.47.3
