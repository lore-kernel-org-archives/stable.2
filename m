Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663171;
	b=x7/JrrIBMMvTEK8nttciThRpA6CgNHI5fZN8VRu5CngZiKEQjd4nCqqc8lYWKoRaHCrG
	 jDv5HQ2kTvIJtNiMXdAIdh6NPw1xnGYU8dCsuOKZRU8SfDe5hzsduqhUVcfs4V30YCXPE
	 +3Btv5sClTN/CwYpjBjzLLBsKH4bsBDoSYWRKW2hsYzdcUJdRW3HNXgmfgzfTazgs13i0
	 wh5ZJRNWDOhqlfi4+Q1uojkBSPUkYhZmLUj4CWL60O0PYppTfaBuj8zY2UOJXfFtHjvmD
	 xTjJedQaEM88EQEohp8Q44qfCWoaozXlND26jyQyX5cQ/FrXCRT6L3JwtYpKWyosNWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8ukMIt39J3S/Q37gQ2o8ckeWjJXprHL/TZygd3JWwJc=;
	b=gJ+TUvpuTU/EumGcyARRQDSRKKQl3vraKQijr1lOb0DhLC7al3vM6sA8H0mOxKC58vAp
	 9V3FAKkrFHQOp1PrlSqoaCSiz9qKow7QjYgHwKfmwupeCOpTXZgnIoswwBqPv71XPMOlG
	 FrwmihFdfWlFY68BpUuL/UnA1FsOidTtKn0wgb44ME43/k4l8A2xbaxC3NDu5+9953wU7
	 1kbIrHtslyTZ9YByy6dSzLSBnuLcXjqt08/Q6XZCzTX9077ZrUOy46VTEVZzf7D1fNAhm
	 mjB2YmPqYjgb8kL5NqYfx6mCTGKTG217DLDs8odTx+dm8BP8J+E2ptFaoAG5YeMlU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edera.dev;
	spf=pass smtp.mailfrom=edera.dev;
	dkim=pass header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=ViFRK6GY;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95388606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95388606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=edera.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edera.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=ViFRK6GY
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55f5dd35dd8so75115851cf.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798663169; x=1799267969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8ukMIt39J3S/Q37gQ2o8ckeWjJXprHL/TZygd3JWwJc=;
        b=ViFRK6GYi5vFIYhrLZYmtwS6cJY5Di7U2QNdt45rQpV3O7CXxq/qW5YbqdqJDbaXTv
         qaR1YAGHzA8c9i7cmijenklMhhxzqTO70VRlKzOR+8gBWM6+lB+V8YY8ckbjSaIHufmx
         AHRbm65uWb47K+Mw2oyWRjRefKVaHz2RsL8rxgFuLCO+SBaaxZv82NtGry6XYqkBkSVK
         XlEaukFfdvwErytuXmm70MpA0CE9hjrKXc2IbBsC9feT2/URxC0+BlAV/AGMVXnhi5t9
         iYsHuV2h5KsfederW7gPNvPizzaQ34hK9WJqEBE2HNcLuin7tp3LRbI+o+jTaSejEPl9
         jIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798663169; x=1799267969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ukMIt39J3S/Q37gQ2o8ckeWjJXprHL/TZygd3JWwJc=;
        b=j+lNJMsf73PNdmxe7FfjkBISrzezFJ9YidnL0St85Xt/G0rOH5zhGCWfV3XhlneyiH
         hUBCmGK+EfffXWJz3RssLkpGvsCINELqyUNY1UC3v7Fl1Y/f0fl/bh+vqEVPV1Usz7Ea
         Ts56KxJXKJaWCw0CvFHQe3wUK4NVnVBhWOyoCIMdZLcYh0kp5iV22hWm9x7O9ZSNqy54
         v60L9DSnw/1yXxjbqVv6githEIrT9mSjJvv0FZwXsk+PRL0FQ5XRquQrDrcs9z24GQyk
         0ezIhiUKiCdHe2BlL4mffLAbtgKK0o7DaU56OufrP1FK0AS46viZwi4qPyzvesG9xIeH
         lkZA==
X-Forwarded-Encrypted: i=1; AL+hErHYqAHKysjbv/pHUrRKPHPSo2+6FhGBkVB0JaD8jbQj0f/v9KBk2Al0low746KfGbaZAK7tnyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz49EVMcCk6a2laeBQpwhJhVqTR7tVmCy9BbvfXGdM2wQDFHJa
	mgT4qG0CngN+870iOH5S46FnIniChaR00t4unSdbeMiERM3MgMjWKKJDDDSOJYIaE/M=
X-Gm-Gg: AZFdTZeZ/3l4IswPMIcFe1+T4y5L2HfjCJXC0qHmug3W77D8MvQ4BpSZj3D9Wtn4Xa9
	H5kPR8IWeKZlAUr9vCyhGYh16VdtlBcDPIplgI/al5lPi0/eU4Wf7o5y9wU18jsQp6Dpfn62BVS
	6srqD53ucLs8s+JGa8IAGFEKaS6ZdyDZVKkJ/RaMjb/7jX1znatFAvZga4yHlhEV0HQwgnBXcfK
	l49i6Oh/JZs7CTUhCrXq+AzVA9sZAfELj/AecVN6MpE7ZmFW0pBfebaMVtTeCC6NJYLp5aJNRlX
	80Z3S0qizov31/sHl7jlmdk4SlDcVnbepBUtP/StRF0MGDs8lV2DQAvSupA5eMHRCyTXfcbQkLl
	0htTSyf3ppyMVllvO8rieOBeYFgQclyKQkG37bWFI9rVghyp/qCZcqq6yGKX9U7e+kOp+UtkeCZ
	+cJe6Ut9t4va3rxZ67Kw9bkUJPHEd7/ISYRPzHWKTkNq1dOTg+EE3ilwPQyrQM+Ss/2a1YYT1Js
	y01XIH6wNj2x9GE26mrRTeFuT3GYi+A4TkMKm1wGNmxpJ63V66tNnTShYsxYQyikxSPUaw6Uq/1
	mucA8KSL0D/qCGgdXM5Z/Dte5fhcP5di3KJRXoXQszSDAD3gv5J28f2wMolKV4YaHGQSaJwdYhH
	70YXL+rDAeNxm
X-Received: by 2002:ac8:5e52:0:b0:55e:299d:411b with SMTP id d75a77b69052e-5608f47e2b8mr535768501cf.43.1798663169443;
        Wed, 30 Dec 2026 12:39:29 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm288337016d6.5.2026.12.30.12.39.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 12:39:29 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] xen/pciback: fix memory leak when a device is released
Date: Wed, 30 Dec 2026 15:39:22 -0500
Message-ID: <20261230203922.50076-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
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

pcistub_device_release() frees dev_data and clears the device's drvdata
before it calls xen_pcibk_config_free_dyn_fields() and
xen_pcibk_config_free_dev(). Both find the config space fields through
drvdata, so they return without freeing anything, and the fields and
their data are leaked each time a device is released from pciback.

For an e1000e NIC, that is 32 small allocations per release:

  unreferenced object 0xffff888102c24240 (size 64):
    backtrace:
      __kmalloc_cache_noprof+0x304/0x370
      xen_pcibk_config_add_field_offset+0x31/0xd0 [xen_pciback]
      xen_pcibk_config_header_add_fields+0x3f/0x110 [xen_pciback]
      xen_pcibk_config_init_dev+0x1b/0x40 [xen_pciback]
      pcistub_init_device+0xc0/0x270 [xen_pciback]
      pcistub_probe+0x1ff/0x2e0 [xen_pciback]

Free the fields before dev_data, as was done before the commit below.

Fixes: cd9db80e5257 ("xen/pciback: Support pci_reset_function, aka FLR or D3 support.")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 as a PV dom0 under Edera's Xen 4.22 tree (in
    QEMU), binding an emulated e1000e NIC to pciback and releasing it 50
    times. Without this patch, the number of live small slab objects grows by
    about 1590 and kmemleak reports the fields. With it, the number stays the
    same apart from background noise, and kmemleak reports nothing.

 drivers/xen/xen-pciback/pci_stub.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/xen/xen-pciback/pci_stub.c b/drivers/xen/xen-pciback/pci_stub.c
index 9eba7a982..f8f0d141d 100644
--- a/drivers/xen/xen-pciback/pci_stub.c
+++ b/drivers/xen/xen-pciback/pci_stub.c
@@ -150,13 +150,13 @@ static void pcistub_device_release(struct kref *kref)
 	/* Disable the device */
 	xen_pcibk_reset_device(dev);
 
-	kfree(dev_data);
-	pci_set_drvdata(dev, NULL);
-
-	/* Clean-up the device */
+	/* Clean-up the device. Both functions need drvdata. */
 	xen_pcibk_config_free_dyn_fields(dev);
 	xen_pcibk_config_free_dev(dev);
 
+	kfree(dev_data);
+	pci_set_drvdata(dev, NULL);
+
 	pci_clear_dev_assigned(dev);
 	pci_dev_put(dev);
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)

