Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797905295;
	b=Jy+lyRJP8Pb6eBbaO9BB/yJVhdnYl3yawHsbiX4DI+9LpEKDQdCg5l0ZxdMTfcwh9PSS
	 BH5Y40o2zz88q7gBy7EORYzPwJ+OL6LYjJeqdcWOQRiq52pJ3YYPuSHrXxGWChjdqyzZk
	 JV6hGt5E0ybSFcxwu9oTkX1lPL4e27MnDLKFr4C3WImvcHfA/CkuVTJtJiKvNuyHuxCmZ
	 BfTkWEtdg+dh+UmKJrXVoWuAjFFHg01JP0zsitzUi+eLJ6ZSBqJBLZJuyYl5Wz4UHw1LO
	 sCUjznRwLF//C496mXC5D1UH06T3TkLrUshlgOvD32RRbX9iI2EeeXZyDPwNoylrD9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
	b=uVEduyGqRyTzNm2oclfiA2PILdZ+eZU8BSVZJ/EN7YEpnDdeaIr5Sm6DmP7YZpgcIIer
	 v13Z/KQ2a/EVe30pZLWC443KA8vqEabsf/26aGj2+cqIaDP6Z2+Hlmco9OIzpTN2pWz8f
	 z39DYkV4O3kBqoP2xnzIwLVqlTtBgG/DItpsK+hs4/cMxSY5Ny5iQcFSq1LIk1rX9xTNv
	 6MGawynNn8ycfFx0cNtoJeTgVP8LLbxjx2h0JsssmOl4aO0TfPTPAr8yzyOJ4OcpM/mj6
	 vBn4kfg4/xESGrvKA/3VXI/u7d0nOVlFnCQGY35up9Dqs7AKXLkOXs5M6MMlrVE2pmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xb1Oj9Kj;
	arc=fail smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AD6606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05AD6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xb1Oj9Kj
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d60183f9so288886c88.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 18:08:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797905294; cv=none;
        d=google.com; s=arc-20260327;
        b=PFXCVRhJHyPcKQrbIlDspu7J0Kb7J8LMBC1m7czM/ePJanA9icoGuVD9my+SzwdUAE
         +XSfyLnk+DYkFzd9rYpUAQuQ1pw3nkcdIwfcInLHynx7rK4g3qMrK1xSQ7Cm5Ft+Lbvk
         HRfAdFNq9wJPUkKigdiAFXsyUFT8fCNxtbynOxDdoE0vvK0jc0ycNFEolid3k+tLAd7Q
         QC8i2f65ACcoQZMTuIerbiaBFFJQPe5ohoLAzHnthB7dibZkKn15cBt3nMC4Z4YOIPmm
         0qwiAkdrZnnjIAomz/Nrp0Wqx6A2yRGJvBU6EmKZphitgErmcdiZV1NQhuYC6kBs5EK7
         FQ9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
        fh=TMKlpJbGmEMoL91kRNcP8wAjWWjHuHxakmtuHkCYepo=;
        b=nOv/MjN9P7aexa5FCJQXBu9rqT+jSWGimLy9wwImRYbWRpSS+kFejIdusqvmc0yeMd
         1Y4Jg9DDuoCgRXBCnW/G3ZMHVoHdkhg5gbKAuoaylueqsfrN6U6uOaC2QGOuIbLUSk+t
         f9dWph7W9vzLhWF8kPyRJyh2iz+o0GJdZ2J7VBFwyqHCbYu070v5t7pFrX2zK7aSEU5A
         mBaP/DRxz8aRgt1uO+EYdynZ4oCt78bpS4+V6D2q+P+QIC8PcXQbj5IyH4+RBS/N0Q+S
         kqSk0DGEtRIoDsUHE6ppB3iR7V/8NCzM0ovjPJuR9vVS4GqMlsrqnSep6i/WtbiGZeYp
         XcMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797905294; x=1798510094; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
        b=xb1Oj9Kjk6KFuO06REnXhoC2wNbV7ksDHtVimf+mkpLei0B51ytMQOKLwVqN2B737G
         XK9SRH4zAY1Aqaj6Uy2o1M4+7SgZ2G4NXtdNGUypW8w9X5Q4qpA9anFN2W8LTprb8uNR
         JkOfjvLlPPVE4sDOBtWYkCHjYzWQhTAhgjG4AmorA9Ru8pvw6SxxiNxeTSTemviWfo6o
         MRbbCvcAYWaqgCW8fhYO0/GebU9nocS04hSTI8t1RqbJB7nvsDTf/tkwSbvgRPrW+lLi
         nlWfkNav76c8eu4EdHGZmtSBIX0j9TOYW5p3fzeUg6k311ybNkG4EKmQWSbsJ5DGkqOr
         BkYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905294; x=1798510094;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
        b=haAKLGVnY+i3mLbP0uEGyH0TVt3mrQYZx0wUdBl6DbvwHoVaCBxfCBPAzK0w0d2Ztb
         IvZkb35TPwzuW4M4Q4YCvShFZMvbII0B/vH8cr3dQ6j1WHRl4Pds5oWO17D1+6TiwiLf
         3GbPgalo9CrMsTF5IBiapwxHlV/OhKuIvXFpIr4sSQ6HfUUjxY57XYGXOkIellzaUkFI
         l502Lkcc1fxb6bQjklSZvLHFXiRfSezhcFg3nnNbPV6TllynDQbbzInvePJT3lK2CP1p
         b65jCYvei2DIBv90BC84NDlsPVWAJovTmvyLKvAEAu6GgxSbCBpOk3ATAd2nleRcajzI
         Dp2w==
X-Forwarded-Encrypted: i=1; AL+hErH3oPIxIXwNi0n22rIcMo7Sy34j/Zbwj23k71ixLBw7TTGTY474VyYsjorU5CSphuA9X90AD9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp3j5wFn+GvjjVBL4Vg9KaIEguxI8mMYTwa50NA3S8OUNcrjU6
	anr4WwlPfrAEXIMRMn/6e0Gl/qz9EHZcVuhC+tJYRbx+z5rq3tAw9R3Ue38jxNvktoTYcafzq5B
	9+vkH2G/lOGlkUQcI1+LFI/wVWNDW1gU30GvPeZI=
X-Gm-Gg: AZFdTZcYhbWviMH0dtWgeFtyt/xWLeaPbR6dSaBumRhEcjUUnmXR2g2L9C7JbWgDeNL
	9JS530rBnaAVMM1/ItPFhXueZjwUharj1BTbHsrJVE6lCihrrEFAsNb/C+MpfPRRc+L5Kx8+jA6
	dTUknmDK3jJWG3smiihBcy1ZJweS++R8RWZJqrfrkLsg7wu0eyFiojwHhHv4SAOQUwUC0RJocGk
	UwoBtRtykM7HfGqQ2LW6Xn4biU8ncUl8DSFSNo8lgNZS/vcKw9L6x27GN+x0GRMoqSNsaJtUKsW
	FfUmTTnYA6eAadQEzbXwjJPv5lkA0rtMLILUgPp+2XYOd5AHhEMsc407WhGInQF6gTBPi5zYzLY
	HE/OtP/Fln4p6Yy/Cf0mb6nuNisd82tSCtqRp3luj5eWxurw/m9oZOm2IuXzre84FIZZvfOosof
	32hUh6iryHKf4=
X-Received: by 2002:a05:7022:b186:10b0:1a4:4194:fc04 with SMTP id
 a92af1059eb24-1c9b96c9116mr499774c88.28.1797905293932; Mon, 21 Dec 2026
 18:08:13 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 18:08:13 -0800
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 18:08:13 -0800
X-Gm-Features: Aa3M54pOgisKo6zkZNZA8v62sRLVSARrlQthDtUGByD_KnIY-sY8SR0hGkzgG-w
Message-ID: <CA+TLk-6xLtn=O2+pTAEgXi4sgYFfnamd0YNdZ4sfHpjO_CgZ6w@mail.gmail.com>
Subject: [PATCH net v3] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref

get_rxnfc() implements ETHTOOL_GRXCLSRLALL by collecting filter
locations until the caller's array is full.  rule_cnt is the array
capacity on entry, not the number of filters installed on the port.

The old loop incremented index unconditionally and ignored every error
from cxgb4_ntuple_get_filter().  Past the end of the filter table the
helper returns -ERANGE, count never grows, and the loop keeps running
with RTNL held.  The command is available to unprivileged users, so a
caller that passes a rule_cnt larger than the port's filter count can
stall the kernel on a cxgb4 port.

adap->ethtool_filters is also dereferenced without a check.  It stays
NULL when init_one() takes the fw_attach_fail path, when tid_init()
fails, or when cxgb4_init_ethtool_filters() fails, while the port
netdevs remain registered.  A plain "ethtool -n ethX" from an
unprivileged user then oopses on ETHTOOL_GRXCLSRLCNT or
ETHTOOL_GRXCLSRLALL.

Walk the filter table once, bounded by nentries.  Skip empty slots
(-ENOENT) and propagate any other error.  Return -EAGAIN up front while
CXGB4_FULL_INIT_DONE is clear, as the set and delete paths already do,
so a device that is going down does not report an empty list as
complete.  Return -EMSGSIZE when the caller's buffer is too small, so a
truncated list is not reported as complete either.  Do not dereference
a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>

---
v3:
 - return -EAGAIN up front while CXGB4_FULL_INIT_DONE is clear, so a
   device that is going down cannot report an empty list as complete
 - describe the unprivileged NULL pointer dereference in the message
 - correct the testing note; the subject now covers both fixes

v2:
 - propagate errors other than -ENOENT instead of ignoring them
 - return -EMSGSIZE when the caller's buffer is too small
 - align From and Signed-off-by on the sending identity

Correction to the v1 note: the hunk context only exists after
8d90593fd539 (ETHTOOL_GRXFH moved to cxgb4_get_rxfh_fields()) and
ceec168d03db (ETHTOOL_GRXRINGS moved to get_rx_ring_count()), so this
diff does not apply to v5.15; stable backports will need a rebased
version.  v3 was checked with patch --dry-run against the
cxgb4_ethtool.c from net at 3caa9b7e43fc (2026-12-14), and was not
built here.  No cxgb4 hardware is available, so the hang and the oops
are verified by code inspection only.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
index c72c0bcd45c80..320f791292534 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,31 @@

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
+		if (!(adap->flags & CXGB4_FULL_INIT_DONE))
+			return -EAGAIN;
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		if (adap->ethtool_filters->port[pi->port_id].in_use >
+		    info->rule_cnt)
+			return -EMSGSIZE;
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
+			else if (ret != -ENOENT)
+				return ret;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
