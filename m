Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906347;
	b=GhWcak5KIYi4PCJkz/v4KHbt+XxBaGrnOiTRgSJFOwzjmZqA+msMqQbG/p8Fni8EfpXN
	 bf2CNu0pP76DrwKwLGN49FTLAEFG0/oYM78+47bfUe3sgp5drFSoB+yWiP0dBDZS8DGTg
	 hMk3qploNfAmU7XT/FEFZSXy/6P1faFBJ4lwlXjlwTlcplt7mDyODdhf2fsEsZQ1cPKJk
	 zYwgphL59KDx4MHOFUD+MpEBfU4nGjMKyeEAqZpB8k52i/+M+S4ad/x1tlEsQjWTBHCQV
	 gybXuk65DY7HkZ1N4cnvIsq237+jLz3Ee7VkqVmPM/4taSG2RvfzFbNSRbg2w0zEIZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0Nuiq7/DihK0dGzpDe3rOc07ilb0ymZWl7+KandCxTE=;
	b=k+reTpoHgc0DentYhjChtqI8ww3ux9gd7c5Z2wbh79u92u8fx8h65KnEYUOjb1menlJq
	 l0GieXgicvVJfsAGtrra8Ur6bsLAOKDr3pvVSSXwEEbd+iozaee2KDEcFf43rNcGLrLFN
	 BhGg8NJtkgzgeaU31WDrp10ak0w0YQEwiYOuBQuehohvEbh2xBHW7spigCxRPQLmSqX5O
	 KoJO5pR7ZLxjPlVVgayNg5wL1VRFP9N2YavSpwrXF6Buaee1bpfmo4FGC2vnz3tJzWWrw
	 GB5ko0nOvicP1lB4KUJegmu+yRfR3aUQxg6jov3XGmskag28w0SxEJfbyEuNkh1quuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHsm0dc9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110A5606A327;
	Thu, 10 Dec 2026 12:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHsm0dc9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7638C1F00936;
	Thu, 10 Dec 2026 12:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906346;
	bh=0Nuiq7/DihK0dGzpDe3rOc07ilb0ymZWl7+KandCxTE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SHsm0dc94MiE1U69HI76e3GHMJ/8leQbgkmDE7hjwbJpm/ahrXo7cl42Z6BAU4seG
	 kKSynumZpu6sXvSco9LepZ3e6TSQM+KcYdzFiY65cZJnbtLE9Mzdy13whlDM4eUqbn
	 V1XV4/Xw1w1vqzY1I28Rul2zj6crMtQNE/bVki+fHpDDxfakt2iitIIreWFUlgHK2v
	 /AElfSmyrrQI+wY4dj8rGKjtIbtV2IGQPy38Lli3mneWEUej+4KEYqt8xES0pFyPIF
	 P5VBWKiLcBOPx+e7MCs6HuSc1XqUSBZx6Y4y8FEW5aDEZwLLdfOga/PZ/CxatpDFUc
	 bBdVt7vrV1OmQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	Doug Thompson <norsk5@xmission.com>,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org,
	Qiuxu Zhuo <qzhuo@nvidia.com>
Subject: [PATCH v2 3/5] EDAC/pci: Free pci->pvt_info on instance release
Date: Thu, 10 Dec 2026 12:37:48 +0000
Message-ID: <20261210123827.2271330-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210123827.2271330-1-lee@kernel.org>
References: <20261210123827.2271330-1-lee@kernel.org>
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

edac_pci_alloc_ctl_info() allocates pci->pvt_info separately from pci
when sz_pvt is non-zero, but edac_pci_instance_release() only frees pci,
leaking pci->pvt_info on every PCI EDAC control teardown.

Free pci->pvt_info in edac_pci_instance_release() before freeing pci.

Fixes: fb8cd45ca39b ("EDAC/pci: Get rid of the silly one-shot memory allocation in edac_pci_alloc_ctl_info()")
Cc: stable@vger.kernel.org
Reviewed-by: Qiuxu Zhuo <qzhuo@nvidia.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Qiuxu Zhuo
 drivers/edac/edac_pci_sysfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/edac/edac_pci_sysfs.c b/drivers/edac/edac_pci_sysfs.c
index 3329a48ebcc0..a0ae2430333c 100644
--- a/drivers/edac/edac_pci_sysfs.c
+++ b/drivers/edac/edac_pci_sysfs.c
@@ -84,6 +84,7 @@ static void edac_pci_instance_release(struct kobject *kobj)
 	if (pci->sysfs_created)
 		kobject_put(edac_pci_top_main_kobj);
 
+	kfree(pci->pvt_info);
 	kfree(pci);	/* Free the control struct */
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

