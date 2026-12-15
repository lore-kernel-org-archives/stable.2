Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363473;
	b=iqHsAHmFug/joA3nOvODFpWlFXpX8YXu5zbSXwGTUyS/ImIaV4yE8v9j6YD+9a5MwX+j
	 oQK9I8eEFyqpdiaU7Isa23UXlQz5Bceu0Z30/rLZS6ZnJUENC69JuWv0zAYHzOj7CIk2M
	 JRFf+mzbI5Ku/6KIszd113TFtxD66bBiL/XnUhixAJoJmNfN2gofgEbsrjlcdiHLOO2Zc
	 Fg31lc0OqHkAt+2Ob84xrEWrugkmGO6WGQPgW5xwSOfutXzdLNdea5GUGuK4Jb44D6YqD
	 wfvoiDfvqBvamwREMqUuM58XgnECwyyxOlEJNM3ybD0Lm64lGO+nhOIPyunDs0jOTQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Content-Type;
	bh=8VF+1HDbaTv7gtlDBt2XlmCzMzg/tEZfNXU/MdirmR4=;
	b=A17Uc5M4nMoltVy/lMhxZNNODmZtZIHljs/kVnvbqfcUw6e2DWMcDvESQa9bpsdNY3e0
	 PnAAbsbfd1dPd683H0sxs1grndnzL/Jyk0Rh+c6env2lvawqjx8jxupzkV75oFclH5dsg
	 5aLCiiPpe5YiJrloabe31H601b2mzX4xwtjoGsA5pRFKv5eCRj+8EA1Inv83n3rT7u1vV
	 mQAZW3M1avc75Plbd5To1DV105eWJXqObU2vjknDMrnrHIYhu/F7pk8JRVb6Xx8jTRZgx
	 KsQ/3CTRShcIxEQ/aMcW3ulkcS0TxeU/YESwE7glBvUt/Ckx0Kr9t6k8IIMufWqvzjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rkolchmeyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ua2zbzYL;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCBA606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rkolchmeyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ua2zbzYL
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso2843920eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797363472; x=1797968272; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:mime-version:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8VF+1HDbaTv7gtlDBt2XlmCzMzg/tEZfNXU/MdirmR4=;
        b=Ua2zbzYLpxCIYgsK/XQOAwtJS7SkxZeRYOvAi1JWslki4JGjP6pa03yh0I3rAXfB6U
         fAE3gXatGmlHR2c0cN15EcHftHVFbNt9l3f3kxY34096Hd8e8oVgdFCp5Bx2+ZBCdkPy
         m749/apXcplsL5zAFvtBhqt0RRXruJ9MTBwR78pUUJaCzZaSb+eeLJKKbNeypePjcPqm
         tdzjvulhKECV9W19i/Iyxh8/eJrJ6JUj0wxbGebVS6oKupsT+BkKcLxIz9sSqsuBec61
         LLRwgA3EYG3Xv9vdf1fNWqqIxOlw3GieIPjgIwwJyTEmjWBxx9qFOHv/bcRLUNUhcQq8
         t6gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363472; x=1797968272;
        h=content-type:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VF+1HDbaTv7gtlDBt2XlmCzMzg/tEZfNXU/MdirmR4=;
        b=HGNpqKbDXxz5cvYnZgubynhgcd5R3wadqwZGoUIBYnUs9OKIuCXnEwh20GBDX/L0yH
         A6U7i1U+O7lz1mxweV2o0iU5QOdkiRIBjB3x1dM7ZBFwBshVzKcRN7LUCq0Z7I6DKy4X
         bMF6+ENQSESiP1JwP/MpX8Tm4k1Yg8k7x5INUZOI7T5DvW/G0VFjTE6QKEurkjuoUgE5
         TEeNS2/TzsqApi8TQVUcqkw4nsPlJhSniR7KA6EJI7gkQjtkq8OaOvsDtaTp9uqt5j0Y
         REMyEFeOhxvAFZblpP71CS4Wg3NV1OlcUZI1nHNNLqCghzY/nBl2/C3XVcwibN9S54vX
         0QCg==
X-Forwarded-Encrypted: i=1; AL+hErFMvYR38YwHhFSq8ugTmv8mrEZbdEIKjrW1WP/cE0bqE7Dif+xTF7F0e27gf/tMzv7aNWZrkTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5crrG5pKCWovW7K8dDbACjiGxEmRY5VjucoXOmKGYNj0vZ/fe
	wf4uWQONmGCsvLkSNjVt+kYsx39fQAtDKXMq9bCIMz+1UZp0PxxDd8auxvdqRxM6WIkqy9CPbzw
	eKWCBw9vpipByXDV2iaik1n+1
X-Received: from dyay26.prod.google.com ([2002:a05:693c:62da:b0:386:e30f:2e14])
 (user=rkolchmeyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:4352:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38a546f0b49mr395160eec.28.1797363471970;
 Tue, 15 Dec 2026 11:37:51 -0800 (PST)
Date: Tue, 15 Dec 2026 11:37:51 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215193751.1607768-1-rkolchmeyer@google.com>
Subject: [PATCH 6.12 6.18] idpf: avoid double-free of rx_ptype_lkup on vport dealloc
From: Robert Kolchmeyer <rkolchmeyer@google.com>
To: rkolchmeyer@google.com, stable@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Commit f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()") added
kfree(vport->rx_ptype_lkup) to idpf_vport_rel() to fix a memory leak
during reset, but left the earlier kfree(vport->rx_ptype_lkup) in
idpf_decfg_netdev() before unregister_netdev().

Because idpf_decfg_netdev() runs without holding rtnl_lock(), it can
race with a concurrent idpf_initiate_soft_reset() holding rtnl_lock():

  CPU A (soft reset, rtnl_lock held)       CPU B (PCI unbind / remove)
  ----------------------------------       ---------------------------
  idpf_initiate_soft_reset():
    memcpy(new_vport, vport, ...)
      // snapshots vport->rx_ptype_lkup
    idpf_send_add_queues_msg() // sleeps
                                           idpf_vport_dealloc():
                                             idpf_decfg_netdev():
                                               kfree(vport->rx_ptype_lkup)
                                               vport->rx_ptype_lkup = NULL
                                               unregister_netdev() // blocks on rtnl_lock
    memcpy(vport, new_vport, ...)
      // restores stale freed rx_ptype_lkup
    rtnl_unlock()
                                             unregister_netdev() returns
                                             idpf_vport_rel():
                                               kfree(vport->rx_ptype_lkup) // double-free!

This causes either an immediate SLUB freelist double-free BUG_ON in
idpf_vport_dealloc() or silent kmalloc-4k freelist corruption leading to
delayed GPFs in unrelated callers.

Remove the premature kfree(vport->rx_ptype_lkup) from
idpf_decfg_netdev(). idpf_decfg_netdev() is only called from
idpf_vport_dealloc(), which unconditionally calls idpf_vport_rel() after
unregister_netdev() has serialized and drained all netdev operations.

Mainline is not affected because commit 822cd0923344 ("idpf: avoid
calling get_rx_ptypes for each vport") moved rx_ptype_lkup out of
struct idpf_vport to the adapter level and removed both kfree() sites.

Fixes: f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()")
Signed-off-by: Robert Kolchmeyer <rkolchmeyer@google.com>
---
Note for stable maintainers:
Applies cleanly to both linux-6.12.y and linux-6.18.y. Mainline fixed
this incidentally via the larger refactor in 822cd0923344 ("idpf: avoid
calling get_rx_ptypes for each vport"), which is not appropriate for
stable backporting.

 drivers/net/ethernet/intel/idpf/idpf_lib.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index fd41d4bba8e7..ba9fa3c17752 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1050,9 +1050,6 @@ static void idpf_decfg_netdev(struct idpf_vport *vport)
 	struct idpf_adapter *adapter = vport->adapter;
 	u16 idx = vport->idx;
 
-	kfree(vport->rx_ptype_lkup);
-	vport->rx_ptype_lkup = NULL;
-
 	if (test_and_clear_bit(IDPF_VPORT_REG_NETDEV,
 			       adapter->vport_config[idx]->flags)) {
 		unregister_netdev(vport->netdev);
-- 
