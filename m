Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355640;
	b=CoPcKeZ1Z4EV3jNSbSkn9w96lymBj/KHikUItm5sHn0p5wrsf+qY5uSPAbcqFkTHas+k
	 brf4uUHVnOic4Rd/4GCfadlOFjktjYfHZztIW9wxai2Q0TmSbwWFf5mF0GjzE1lnZlEnP
	 41EgW8sCKKWLCWbANGuApQqrryH7BoFMX0r4LScrixaq4jgjUR+iDtV0FsukXVTEYQ36z
	 SWzyCVlciIPIku1RwXkUqrqzgXMtIqVqVEowEI7pzEa6tEObOoWwvczNQUpFb07NzyY3a
	 ANvRgBDrVHpqyNmEUMyM8XKLGo+Ug2yB8MLQ4w/BUAwMZknVXfl6h2HFeIOX2fI1kiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355640;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lhwlDV9ScSRnzFZJxN1BzMgAcRcIvJkY8bhgcRkeoqE=;
	b=u2fKaChpmncTMSJmPD6gu9GL+913oGJeiNmOczOUKfysIsQrjuObdw605I6Ss/gVL/6p
	 dYspys8e2+AvalIgoW0xUutyRCGjrJCr50dBWx55+1I4wgNQJR1UtK7sUoTzsjdCw9zR9
	 bZCXFS/BXH67/OO9QKrRYKqrXiEQPxyuTchATA0kLfMpXPAOjkFauZ1DHbQidLBbEXOcS
	 NB1R5PuCOaW3/jTmrD3ZCaY2bIXI8F6gKDrEh63e/DU4SJRzXaUl1Wu6hcRsl61WXfya7
	 olBPbDAYCVC34KTVUW/ySlSVHrsurFsnXWkHeQIZkNJcEfUraSgIXV6DA0NIOwMHFbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=16JivnkD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7608606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=16JivnkD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D777A1F00936;
	Tue, 15 Dec 2026 17:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355640;
	bh=lhwlDV9ScSRnzFZJxN1BzMgAcRcIvJkY8bhgcRkeoqE=;
	h=Subject:To:Cc:From:Date;
	b=16JivnkD1Bfq3znH7FB2t3v4N6mtRMhZxUt7ynC8DdPfTRpzcdMxRnJ8E5BQ718sp
	 M+phVouia5f+RnmmOAyQVr1nc5YrF7MXyYfYjvtdk3vOxaAH4n89E1dGWiasARexK3
	 8RBNF+6J/OcuXKg96r8O8ySufQGdZNtX7j3gALMk=
Subject: FAILED: patch "[PATCH] PCI/sysfs: Fix pci_write_legacy_io() lockdown checking" failed to apply to 6.18-stable tree
To: kwilczynski@kernel.org,bhelgaas@google.com,jirislaby@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:17:56 +0100
Message-ID: <2026121556-elude-barbecue-d4a2@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x b788bedeca21f1566725849096fee77164c8db51
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121556-elude-barbecue-d4a2@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b788bedeca21f1566725849096fee77164c8db51 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Date: Wed, 9 Dec 2026 19:07:45 +0000
Subject: [PATCH] PCI/sysfs: Fix pci_write_legacy_io() lockdown checking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing the posting with the commit:

  https://patch.msgid.link/20260720211541.1509744-1-kwilczynski@kernel.org
  https://git.kernel.org/linus/747b9bbbbdfd

it's obvious that the hunks of 747b9bbbbdfd ("PCI/sysfs: Add lockdown
checks to legacy I/O and memory handlers") got applied to the wrong
functions.

This resulted in this warning:

  Attribute legacy_io: Invalid permissions 0157777

and legacy I/O accesses would succeed when they should not.

Move the security_locked_down() check from __pci_legacy_is_visible() to
pci_write_legacy_io() so writes to legacy I/O ports fail while the kernel
is locked down and sysfs creates only the applicable legacy attributes with
mode 0600.

Fixes: 747b9bbbbdfd ("PCI/sysfs: Add lockdown checks to legacy I/O and memory handlers")
Reported-by: Jiri Slaby <jirislaby@kernel.org>
Closes: https://lore.kernel.org/all/8a8fc5b8-cccf-4849-a0f4-b7878f1de511@kernel.org/
Signed-off-by: Krzysztof Wilczyński <kwilczynski@kernel.org>
[bhelgaas: trim commit log]
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261209190745.3877408-1-kwilczynski@kernel.org

diff --git a/drivers/pci/pci-sysfs.c b/drivers/pci/pci-sysfs.c
index 6669e9ad5bd3..d337b9649f87 100644
--- a/drivers/pci/pci-sysfs.c
+++ b/drivers/pci/pci-sysfs.c
@@ -954,6 +954,11 @@ static ssize_t pci_write_legacy_io(struct file *filp, struct kobject *kobj,
 {
 	struct pci_bus *bus = to_pci_bus(kobj_to_dev(kobj));
 	u32 val;
+	int ret;
+
+	ret = security_locked_down(LOCKDOWN_PCI_ACCESS);
+	if (ret)
+		return ret;
 
 	/* Only support 1, 2 or 4 byte accesses. */
 	switch (count) {
@@ -1035,11 +1040,6 @@ static inline umode_t __pci_legacy_is_visible(struct kobject *kobj,
 					      bool sparse)
 {
 	struct pci_bus *bus = to_pci_bus(kobj_to_dev(kobj));
-	int ret;
-
-	ret = security_locked_down(LOCKDOWN_PCI_ACCESS);
-	if (ret)
-		return ret;
 
 	if (pci_legacy_has_sparse(bus, type) != sparse)
 		return 0;

