Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797226084;
	b=dC2oK7FmXznvonHXhXql/o8Dh+6aVtYmh2nS5UKv84Pv2jZmHYzuLG5ytcyPYb4vRG40
	 gHZU/bcRx7U/GK2K0jDzZzxBDTWiY/HGLy8Ra2k9hhmidYg34aAI8h2W+moxtxZFyGZmn
	 n6yPjA4X0q/x9qaMOztFgsJD7+gGtXPyOGPJGDCD4hYpKAyCLocPymM1/kW8nsY2j5xmf
	 6TzbfIMoMFhxPTLrCRh0zRd9rtTeq7dsgFwFVhFSewUMS54nn7wjRD/5k8GbK+/HGbCXm
	 mW4FBmoUP6yuyUQmpSlJwRklzTOALw70gqHrfUrgro+yAXnpfL4x36zLW/ZdYD76TPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
	b=yAeKPatnjOz/FbX4SWijWOT2ZhLaSnqB/WzQW6TBd6I7YKrPpwmcM+goZuvfrCT/cYns
	 ch6Ne1Ps0XY0IBKvNl5a0LbI9tKYo2M/IJ8fIaWtCjsSKORaabsva1TRzB6/xXRyE2KQK
	 HImw4x9ig2/OVGmUI9Vz3oTKL+L9obn5X9d4OQZhJgcIpxi0c1tgtdVuSawuWvN0QD12Z
	 oiv608NBrtfCpAztsch3H8m6eq5q5Kkyd5hEBBZ8p/9HqIBTySYVYYnhnw8taRF/br76H
	 yrpGQgSNF144PJOQTDj2SyituL8b6E9gV9zG2mrmDaUDhonaOL09O50k9ptvjNH3+Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cozIflZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54635606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54635606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cozIflZM
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3617781c88.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:28:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797226083; cv=none;
        d=google.com; s=arc-20260327;
        b=LffqjFJQrnaO3DgNOmtvXNyXLfwVkKhLfpUyXpAiXsSP+t8+/7GNuauYI0eAOTp9TZ
         ajeimyuISL/HhDfviWQkAlzeZa57iK8XotIepmo4sR46I4EUXSjr+msWNva9b4iR8R1Y
         un8ea9YD+3puE6xt9V1ujEFBs6YXsdR554iPTY6ULPjjt2LlezGv58Vbr8Yza2unspJq
         8xL/eFIZHt/7OYesRpI2O9u1pEcx7Ifxvh5kujciXdOfr0pf6xzuUyyp5WcSh3zZFB0E
         B9Jh007c1rIFNyS8fhkWAvPBjRmmlhBU+sgh4lmDU2mjiRp+ttPjj6tQidka8Mgr2cHi
         Qe9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        fh=FklKdODI/qDGt8+c7ahSKiv8iwZXnaMbVtE9OdSc5g8=;
        b=o8I3V1z5oOyJhY2XtNS1eAeEl7Ufhrj98fMJSFUQ97FVASblrnoMK0m45AW5/Ty4V6
         7fMNPOqlzcLsxWkoJEgIrEATK3oBGTfKtYlwMbWa31T2xK8tfvb7pGefgOJzJH3KdQCa
         NxmBNZaVFFloKnBKYusXgS0I+HHAZueVSPSfpLDaDgDfGFD7roJ8n8QNmS8b6t7/MTKa
         At7m+vKTWrguwv+rNgi+yImHmY63Oa5BHcPHWIjzjkPec8gAGj32jinh8Pwlgblr4r/n
         UZ6fqz23z+IY1ycRjbMI7hUb2EjzQpOw9QeZ2pCcKKknIYsQ1KKpNGSCxDSlkI/JNFYb
         TgAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797226083; x=1797830883; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=cozIflZMOAWttKPzjzkC/mrQaI/KgAnjg6H7tp0Pfp504o5D+IlfvtRmpCxoOactod
         c88yePDym4lFIZT2+thk0XalWD+V99LmKTnWrlc0DSt9mAnBixmSp7U9oci8bPeg2oNe
         fg1oLSNgOlSCYjwZ8/CQP2r8+WT05nkXsLIpjBstj75JkkVH+6+b++S7QReWvIYXYdTB
         sS9ZkKJDTHpbTzvsxYa0B7qYuGFt+LRw7vgA5TrtRC5JrJI6lVjf2KvHGadVQiAZnUWz
         JSn/UfSNthvyn5o06WhEdUE9ZgKpBwdnwVcPkLnZl9hxrBxEp+IzoVvQGBjbdhyjbNRB
         LPNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226083; x=1797830883;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=HazNrosX6U0GBtPnEoq+69UR4bvDcJrG82NbtUPKvQsF1gsiPh6XN7eerC5cGvBVQ6
         QjwxKWnWoaRFX4kKtYHWEPRCMLPJWVLHSdG8R/in3E2YKI3YeRmS9ml2px1ymWjbWRI1
         YuoPWv2nPFI/8PNjfH0A2FMr9aeoFbXnAu8qIyhV9K51+5UUy68myVKnsGdW6N54afX3
         6PwvmRcxHDQBVUL7uqPePOAQhBvmKbKtEqeL+wtGg1Wdb7oDHn5i3Q2i4YnmAAn0lNG2
         vxLAcSp2o30MGVO1e3RetbkoM34dqfFXFk0tFy5+IyP8/bdIp783Nn97UUQrpds/Y+Xl
         Xd3A==
X-Forwarded-Encrypted: i=1; AL+hErEz3Lf7+cqBEKGh77G5yF1nrtUhf7/fUP0RuDooV38XfQQaleeM+6M07dR1BooBrMNufl+gsxE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vyHEXINBRhZR/IeJK6XKtn8IIcGdJvpsFErtiWdU5XbSegsxf
	A1ijTeMzZgStOwXstVgACUpdwUV9pXzbaddpkCy6aXyPrByGcDOLjWtA9mNeKkKU2+kBxYIRILd
	eDCWoLLPCDHXefJ0LRhXhYHvPiZWdA6M=
X-Gm-Gg: AZFdTZdO5RaecRris6F1/G46cPuyXJdaqFR9xNri7IuIdjX1SybZdRVQ7X1L61perU3
	a1OGO60DCcH+IQWx7f3toSDC7znwfVgrKw7UWjiP04gcLXpWKu/DuIUpkdUMroY4R+DDStzA7wF
	UbdqNkP288jMJ8W1sd9hiRzgvo3SA+8Vm4t+KuLbuqZB8q/xjZcAZF//2QRxFE7b7LwsEAQVl+H
	X79IwPKTOsLS3S5wUR2CtWcuNw92py99SXYXFrtHWjyfx1bXBdCnADw6L12R6N4lwBeDOLc5IC7
	hu+ts78Ukim2yk6xxe5FIfkvNhYOCn8LQZpg1qbaQtAXnraDFIgMUktE9BzkrfFMeGTHjmFIET8
	rt4wE+/eXksx71rW1fI1I6BPZu3GTzPBt/zB3OgpyJMArFttr0IBBnVCNHz0YLf6hA6Wc2SLyzZ
	V/nbrA
X-Received: by 2002:a05:7022:b1a2:20b0:1b6:2f81:a99f with SMTP id
 a92af1059eb24-1b62f81b010mr2469320c88.12.1797226083262; Sun, 13 Dec 2026
 21:28:03 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 23:28:02 -0600
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:28:02 -0600
X-Gm-Features: Aa3M54r2gzDEJVr0BZ7tNpX1wQ8OfBnPmIK3QSmHC44tx2-kdFKC-ptCnQSopMU
Message-ID: <CA+TLk-6Gx0Wwty2qHvGSmtnmMFZhPev11PCHaqJLVA8rx3jWeg@mail.gmail.com>
Subject: [PATCH net] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

get_rxnfc() collects ETHTOOL_GRXCLSRLALL locations until the
caller-provided array is full.  rule_cnt is the array capacity on
entry, not the number of filters installed in the device.

A caller that asks for more locations than the port has filters can
keep the loop running with RTNL held: cxgb4_ntuple_get_filter()
returns -ERANGE past the filter table, and the loop ignores the error
while the index wraps around.  The command is available to unprivileged
users, so this is a local denial of service on cxgb4 ports.

Walk the filter table once, bounded by nentries, and stop when the
caller's buffer is full.  Return the number of locations found, and
do not dereference a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>

---
Compile-tested cxgb4_ethtool.o with GCC 11.4 on a v5.15 source tree.
The patch applies cleanly to net 3caa9b7e43fc and net-next
a53bed0517b2 as of 2026-12-14.  No cxgb4 hardware is available here,
so the hang was verified by code inspection only; hardware validation
is pending.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,24 @@

 	switch (info->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->rule_cnt =
 		       adap->ethtool_filters->port[pi->port_id].in_use;
 		return 0;
 	case ETHTOOL_GRXCLSRULE:
 		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
 	case ETHTOOL_GRXCLSRLALL:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
