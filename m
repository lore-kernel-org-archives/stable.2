Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671159;
	b=harkoOvP2aRUPKc8/EQCLCuBG3F6ZfC4s1nxdUCRK6unsR17g/ggH+W4uuceCDFwTxuM
	 KLLn04o7IWRb16gOqeuizWVO2YY8qYq/h/xfeSyjC+soMBN9lV51H3tU3MoYWjyR59seQ
	 PcaIEL2xunStrdPfjHEVzIbT2vv2e6AbNZ/n7QQCDEZMnNUlMA014YNG5Tsl6bODKglvH
	 GEnx45JIlY8EpLg5b5tSouyN8tfty2hrrGXHietlooRr/BKYp3TGbqiJaiAglklT3wQkZ
	 wR4GS7il/nHicF/Y498VCarORjG0QpZyahKFlqD7GgA9vF3qXYkxrJ+6wNndkkhje6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671159;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WjaSrvV5S+brD+wksiEUKY14Bki20mGSIrupdBQOpQ8=;
	b=aMwr0Nd5NQ2U8+Fik5WDhDTOYYT7TZHhm3KBjUkp3wJJeQj7mKob8zDz9uk7y2ToJ9c3
	 4H8rcohbL9Mh+duFr/gphxjv9PcQt0eFo/8ncPlNq7m1xChl7KCv6y3vTdN/SX+BXaeL7
	 6NvHhPN9+N1hWlzNqxkMIuTYAjj6PYFpZtRd5HTyWVIG17JK6yB/vqnSzMRkrE1OkZzil
	 hsOpBcJ/ufy3YOL3HrTQjX2kms2YMTZt5Dgl1z6jWP5embjmIsDwwxO9pdNeQl7YF+16L
	 ItSr0dfml3XNEupCalHdxG3yKx81UXNRFFjs3aOLfcDFyBBV2Xf5fBtKnMdhPi28fyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gcoj61G/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86781606A330;
	Mon,  7 Dec 2026 19:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcoj61G/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 615F31F00A12;
	Mon,  7 Dec 2026 19:19:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671159;
	bh=WjaSrvV5S+brD+wksiEUKY14Bki20mGSIrupdBQOpQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gcoj61G/XlkYAin3Xkl8NK54DIpj+OsYR6CEXn35x5KPgL3amBe8PG5QX0EkvTkL6
	 8DsMBc4Mgisn6OFUWZWR5dNnJPmYmg4N8pt+qrYgkcAdn7yT7i7jqDQB2TWwuiQyJN
	 SnpiQDplzxOCQ4Tu+fPI3gVCPniZiBS+zGQYF00qbIEBa7JKjYY4v83q8ctLrtvxU0
	 8wh+y3jGDdIBaBl+WWz7RoxxfnDo1LvLWZG3b/Ry07XHKqw1L0XeoM5dWQETdPTusG
	 06AyUlF/T7Prty6Z2q+pOvzTF/8aB8Uh6hNJnvhRT4OKpZGzqUW4WXplx3SQ40LI+I
	 PXAhyh54uqWow==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	Dave Jiang <djiang@mvista.com>,
	Dave Peterson <dsp@llnl.gov>,
	dave_peterson@pobox.com,
	Doug Thompson <norsk5@xmission.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/14] EDAC/pci: Fix kobject lifecycle and cleanup on sysfs creation failure
Date: Mon,  7 Dec 2026 19:17:14 +0000
Message-ID: <20261207191843.1919506-3-lee@kernel.org>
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

edac_pci_free_ctl_info() unconditionally calls edac_pci_remove_sysfs(),
which removes sysfs links, calls kobject_put(&pci->kobj), and decrements
edac_pci_sysfs_refcount even when edac_pci_create_sysfs() was never
called or failed.  In addition, on sysfs_create_link() failure
edac_pci_create_sysfs() called kobject_put(&pci->kobj), freeing pci
before the caller's error path invokes edac_pci_free_ctl_info(pci),
causing a use-after-free and double free.

Initialise pci->kobj in edac_pci_alloc_ctl_info() via
edac_pci_init_kobj(), add a sysfs_created flag set only once sysfs
registration succeeds, unwind sysfs_create_link() failure with
kobject_del() rather than kobject_put(), and guard sysfs teardown and
edac_pci_top_main_kobj puts on sysfs_created.

Fixes: d4c1465b7de9 ("drivers/edac: fix edac_pci sysfs")
Closes: https://sashiko.dev/#/bug/linux-a8cbed8e-d6a3-4bb1-b536-b90fb288a1a5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/edac_pci.c       |  1 +
 drivers/edac/edac_pci.h       |  3 +++
 drivers/edac/edac_pci_sysfs.c | 51 ++++++++++++++++++++---------------
 3 files changed, 34 insertions(+), 21 deletions(-)

diff --git a/drivers/edac/edac_pci.c b/drivers/edac/edac_pci.c
index 327994a95073..dbe5d4deece7 100644
--- a/drivers/edac/edac_pci.c
+++ b/drivers/edac/edac_pci.c
@@ -43,6 +43,7 @@ struct edac_pci_ctl_info *edac_pci_alloc_ctl_info(unsigned int sz_pvt,
 	}
 
 	pci->op_state = OP_ALLOC;
+	edac_pci_init_kobj(pci);
 
 	snprintf(pci->name, strlen(edac_pci_name) + 1, "%s", edac_pci_name);
 
diff --git a/drivers/edac/edac_pci.h b/drivers/edac/edac_pci.h
index 3f47cd9b2b03..8cf0087bc934 100644
--- a/drivers/edac/edac_pci.h
+++ b/drivers/edac/edac_pci.h
@@ -85,6 +85,7 @@ struct edac_pci_ctl_info {
 	 * device this structure controls
 	 */
 	struct kobject kobj;
+	bool sysfs_created;
 };
 
 #define to_edac_pci_ctl_work(w) \
@@ -247,6 +248,8 @@ extern struct edac_pci_ctl_info *edac_pci_create_generic_ctl(
  */
 extern void edac_pci_release_generic_ctl(struct edac_pci_ctl_info *pci);
 
+void edac_pci_init_kobj(struct edac_pci_ctl_info *pci);
+
 /**
  * edac_pci_create_sysfs
  *	Create the controls/attributes for the specified EDAC PCI device
diff --git a/drivers/edac/edac_pci_sysfs.c b/drivers/edac/edac_pci_sysfs.c
index 9f437f648e4e..3329a48ebcc0 100644
--- a/drivers/edac/edac_pci_sysfs.c
+++ b/drivers/edac/edac_pci_sysfs.c
@@ -81,7 +81,8 @@ static void edac_pci_instance_release(struct kobject *kobj)
 	pci = to_instance(kobj);
 
 	/* decrement reference count on top main kobj */
-	kobject_put(edac_pci_top_main_kobj);
+	if (pci->sysfs_created)
+		kobject_put(edac_pci_top_main_kobj);
 
 	kfree(pci);	/* Free the control struct */
 }
@@ -149,6 +150,11 @@ static struct kobj_type ktype_pci_instance = {
 	.default_groups = pci_instance_groups,
 };
 
+void edac_pci_init_kobj(struct edac_pci_ctl_info *pci)
+{
+	kobject_init(&pci->kobj, &ktype_pci_instance);
+}
+
 /*
  * edac_pci_create_instance_kobj
  *
@@ -166,28 +172,21 @@ static int edac_pci_create_instance_kobj(struct edac_pci_ctl_info *pci, int idx)
 	 * properly on keeping the module loaded
 	 */
 	main_kobj = kobject_get(edac_pci_top_main_kobj);
-	if (!main_kobj) {
-		err = -ENODEV;
-		goto error_out;
-	}
+	if (!main_kobj)
+		return -ENODEV;
 
 	/* And now register this new kobject under the main kobj */
-	err = kobject_init_and_add(&pci->kobj, &ktype_pci_instance,
-				   edac_pci_top_main_kobj, "pci%d", idx);
+	err = kobject_add(&pci->kobj, edac_pci_top_main_kobj, "pci%d", idx);
 	if (err != 0) {
 		edac_dbg(2, "failed to register instance pci%d\n", idx);
 		kobject_put(edac_pci_top_main_kobj);
-		goto error_out;
+		return err;
 	}
 
 	kobject_uevent(&pci->kobj, KOBJ_ADD);
 	edac_dbg(1, "Register instance 'pci%d' kobject\n", idx);
 
 	return 0;
-
-	/* Error unwind statck */
-error_out:
-	return err;
 }
 
 /*
@@ -447,11 +446,14 @@ int edac_pci_create_sysfs(struct edac_pci_ctl_info *pci)
 		goto symlink_fail;
 	}
 
+	pci->sysfs_created = true;
+
 	return 0;
 
 	/* Error unwind stack */
 symlink_fail:
-	edac_pci_unregister_sysfs_instance_kobj(pci);
+	kobject_del(&pci->kobj);
+	kobject_put(edac_pci_top_main_kobj);
 
 unregister_cleanup:
 	edac_pci_main_kobj_teardown();
@@ -461,20 +463,27 @@ int edac_pci_create_sysfs(struct edac_pci_ctl_info *pci)
 
 void edac_pci_remove_sysfs(struct edac_pci_ctl_info *pci)
 {
+	bool sysfs_created = pci->sysfs_created;
+
 	edac_dbg(0, "index=%d\n", pci->pci_idx);
 
-	/* Remove the symlink */
-	sysfs_remove_link(&pci->kobj, EDAC_PCI_SYMLINK);
+	if (sysfs_created) {
+		/* Remove the symlink */
+		sysfs_remove_link(&pci->kobj, EDAC_PCI_SYMLINK);
+		kobject_del(&pci->kobj);
+	}
 
 	/* remove this PCI instance's sysfs entries */
 	edac_pci_unregister_sysfs_instance_kobj(pci);
 
-	/* Call the main unregister function, which will determine
-	 * if this 'pci' is the last instance.
-	 * If it is, the main kobject will be unregistered as a result
-	 */
-	edac_dbg(0, "calling edac_pci_main_kobj_teardown()\n");
-	edac_pci_main_kobj_teardown();
+	if (sysfs_created) {
+		/* Call the main unregister function, which will determine
+		 * if this 'pci' is the last instance.
+		 * If it is, the main kobject will be unregistered as a result
+		 */
+		edac_dbg(0, "calling edac_pci_main_kobj_teardown()\n");
+		edac_pci_main_kobj_teardown();
+	}
 }
 
 /************************ PCI error handling *************************/
-- 
2.56.1.915.g69d5ec7298-goog

