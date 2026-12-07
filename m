Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671165;
	b=25dS7APRffquBzvdzx9nqbm4j/pmxC47fHALE7YNVdPh9s2XqN+mfpGZ/JMBcn8BZ5rw
	 pHTN1Pb/6qJfViukxprZws8AGHeEUdzb90MN+CmKAF/4gG6KwrFgaxEqYT+MWQd2NeZDw
	 bz9YoBW3oo8nCKCa6YyHqsFlbEoBPSxYZK5rvsTGZ6/KThCRuDBMJUgmPnTB1qwMT+uW+
	 X5LQa7m3EsA6wpnIAipRoJQZlSNnRQq+QedLh9BQnddMDfIlQu+MnCuSm2jTVTRYuMysh
	 waiahjsL8ClmgZgyw3wgy5uOXiYgQX0h9BsmOfINSottZJAN1TLl1QbFfy8tWTZz8mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Do9bqlRdFRC0E/XmSIIMKT9qBAujvlhZYioD8seS8VQ=;
	b=3QnAD4XB4HGUHvWX35WdE0It7/2SbNffJtsg4RpJiHwXEtp9HveaSR6wDOTwZL3LRR3P
	 cmpcxwtlgac77ZrBiDo/B+ddBQrFjdN3RtxkatkrAhMuh5AoVqrHLgD5e/43H1MXxwTVf
	 EwVqme+LVgf9KA2HEak5wq3gn/jrlA/WOks0KBBUGWO+sywhoY5P5psUtojiESOBAFH1J
	 4zreayKq4h2lwbor4iFYWQhYvUqZmEoH5BVzVDxYbAremCYrAObbgPIu2uh3HHhvcfcYG
	 OJ4iK8IGcqxLxgdYQV+cv9xht64ILEuO3W+N5CeO4FVZ9BVHtR1vCMOTp01YYu9WtzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfQZIER4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A91606A335;
	Mon,  7 Dec 2026 19:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfQZIER4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05831F0093B;
	Mon,  7 Dec 2026 19:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671165;
	bh=Do9bqlRdFRC0E/XmSIIMKT9qBAujvlhZYioD8seS8VQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dfQZIER4afKwnuwIFMVI7R/BvLbEeJwHhcPddxrES1Mw8/Rs57IjYY+UcK8PX7iK0
	 s3P+OoWKdhLlTvQyORXXHBs5M9pNQz55H/IYBrKAJ9VHjBZAumvLECCT2bYETBGdZG
	 jGO1xvjD1vFjibbZylZl5p53d5ehekvYwzvs/Jw03lnXSdJ74OoAvtPoomj0G0ewp3
	 FCAVMCTuUC0MQ9Q1ct11xCShcNu6kJz4iiwCB2gPFdJ9yz01JbIUz1GqMeCuuM3fti
	 5Z5cSVzP1PtE85TttXd+YO7ItC133fk2CF/BWRzq1ZVbtYQkOLKUkOFNx4cfMYFNd7
	 m7wNmLlucgf5A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	Doug Thompson <norsk5@xmission.com>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/14] EDAC/pci: Free pci->pvt_info on instance release
Date: Mon,  7 Dec 2026 19:17:15 +0000
Message-ID: <20261207191843.1919506-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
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
2.56.1.915.g69d5ec7298-goog

