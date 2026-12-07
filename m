Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655321;
	b=lzstzF2siL3OJxgT+0tmxVnsGynOucPcCs/KQI5rRrPK+KVJ8SLjvz9GfSYGWsvVmHiF
	 kD/bJgw2nxMcHaYXOpyaYwhiJKgpKbEcFkjOzhI6C8Xf+bmgkVPCRoeIORMMSlf9VK4zn
	 fNBr4/sZhcdkmCHCK7uYv4BOb2IcudspsDfkIEjDXUjxlSLJmRCtXau/ulCEaYqhAy43G
	 pGexxfxekZ8sXwF4JN9NzJelij5rz82C879f1tIGH1LvB/hcJzl4Ht32puLcJAjdZJ6Q/
	 2dE8rHZk4us6vc9QmJjqKaf6vlwiiUy3scGhgSpkRC81Ldmc332tdZ7DcKys+8QSY7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=58mbsX/1o+We9osfXpG6ft5WI8piUL75eY/eUZszXSk=;
	b=ou2S1YUCCWAAEIwa5MWvWlSrRZACuRKfARsDrDTPG3o2AejqXTJNM0o/5iwKjOY++zA9
	 g8v93gLAajL3P3uoWXqY3oZhWwjHx+6HazA0brX2lJz23IR3N40wd/7DQ8y2qQihZ7sGH
	 bkg7Nl1sDlfcBdAZHzOCrmzZ64aofBHxG2lWwkCcnvp6GuMmK7vCTU7E6PmJGZScdjEwz
	 GfA4N77YyxYfIF3f7yOod3b8NnQMTAc+2hFZBsF+vw4Ol8lfkBh8SvyzNFbMkl/Jrg8Nn
	 N6urU14cr00+n8yMaqvVonW1MJbz04JBn+BqrUjRubRy4WSnwceg1DQi0QvpVWQxKxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYzVFuzg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94759606A336;
	Mon,  7 Dec 2026 14:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYzVFuzg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A111F00A11;
	Mon,  7 Dec 2026 14:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655321;
	bh=58mbsX/1o+We9osfXpG6ft5WI8piUL75eY/eUZszXSk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mYzVFuzgmsQ0xCId7Zae7zi4BUe8xxpxrMeuRY2VWHAvT1jwUfjHHBGZ+wF4YikWD
	 1ZM2vSYl6iEIiCgOuAys+QI2rWAvafRYQEcvKuKw1nkp33xWCxLR8u5bJnCG7rPZ6f
	 Pu4JXSRZpgCbp3blIvOISA4c3oYyLmEK9VGMZU9XKW9aFXfp23rbad6cUCm1mGrygX
	 71yKarwpNyD8FCh44dURwzjqrptUTAb9vevoQr5hDT3QyyfAsdxO/nIaKBFQWdFNdw
	 flxmF8UnJhjHX0dys+uKjiEj8Pdhu5GjWGwWyhks2QpfPT652QWsb0l0pDkjE7hPE7
	 r8gyJ3is5yiDA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Matthew Wilcox <willy@infradead.org>,
	Maurizio Lombardi <mlombard@redhat.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] nvme-pci: Free quirk list after unregistering PCI driver
Date: Mon,  7 Dec 2026 14:53:29 +0000
Message-ID: <20261207145416.3697979-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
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

nvme_exit() frees nvme_pci_quirk_list before calling
pci_unregister_driver(&nvme_driver).  An asynchronous or concurrent
probe running detect_dynamic_quirks() can dereference the freed quirk
list before driver unregistration completes.

Free nvme_pci_quirk_list after pci_unregister_driver() and
flush_workqueue().

Fixes: 7bb8c40f5ad8 ("nvme: add support for dynamic quirk configuration via module parameter")
Closes: https://sashiko.dev/#/bug/linux-749ff373-c7da-45c6-a84e-2ec5b7866ff5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/host/pci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index f8088d5aa724..06ee951777e1 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4573,9 +4573,9 @@ static int __init nvme_init(void)
 
 static void __exit nvme_exit(void)
 {
-	kfree(nvme_pci_quirk_list);
 	pci_unregister_driver(&nvme_driver);
 	flush_workqueue(nvme_wq);
+	kfree(nvme_pci_quirk_list);
 }
 
 MODULE_AUTHOR("Matthew Wilcox <willy@linux.intel.com>");
-- 
2.56.1.915.g69d5ec7298-goog

