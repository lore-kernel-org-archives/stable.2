Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798178242;
	b=Hj8kZSSWDatCy8RnqyUaVBTFUD2DI9N02W24cyYClFt7YRQFILqbpNqkiVEwxQDUmlNs
	 LZ/lPhb+Te1I5Zexo/k4yJDr7mBzfo60nhIg13BSDMbg1p6yfCApEcvlRuAXDHH9YtCwN
	 JIb+qugvlKYZoFdeYZ6d5wLxRY8zvQT8JgU82yIidQWVQmBWu+d297/ehihf8i5QPkq2X
	 TW2Ry4DhBWEN0njNS4YRe3LHZPaUMEAkRgCOeEH6dgCDgua3NpMMExsgqO57QDWOM5xuv
	 YDV679st8PtdzRbKyYXWWCu5iVo4d2HT3FKmWxyT4b9mpTq0FCeWQmetlXRUlZKmo5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
	b=q1MFoRXnbyJuHjRas4VkpoV+unyOSRhEi68vZqnTDkqjB2D8nj0tMQOCnlNLPDBYMLQu
	 mjOU3bcnjCeqt+LH+3xdHlX62uLI74viuIISvvu2NCnJ8csfvw4ktEcGz3pZ1hfxllr4q
	 Zol/2a9OCFB3Hc2gaX/Opt696h9X1IK7qLLolA0GkjvCVsP0Dj+VRjm+5xma0xc0wA6I4
	 kIduxYMNyivmWNy27t4iKAqpN76PGbFjcTlD2E5ZibfQ9ILGHqYhYf4FacS5yi4KRaumI
	 8HAr9/Wv7Itc7MrJM4IvUpny7od4cG7IHyt4jJ8hOMqoWT79puw+0q8Esr5c5Y46p2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXQXCyiu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF420606A683
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF420606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXQXCyiu
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b6202bd026so1111681c88.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798178241; cv=none;
        d=google.com; s=arc-20260327;
        b=P7wAjG5n+aTBA4BjyNzuu/aBuJ7boxSiUX3/XEZLPnifE3XoqxGz4JMQc+q3G9AlSt
         gx62KgHL7NKBHfhWUrqmuNjq/Lr7llpUGgoyAl7Tj43D6dZqs/FU0FQb4/41jq+js9CV
         Gu714La5hf45rHuLVwQtvEUOMd88EkxT2XF2CcBOm8qUyh1S1sKs+Zx5Dr57kVEcxUhz
         PAns0l5Ud8KeIiYrknBmP81YtspSCqXQrDx7955S6wuWMq3eGuMVAv1IVWLQSwXDoaDQ
         fdwQfjL7QUZUXdJNqHTWWSbLaF5LQtcuY1gC6/3frKfTY1eDlxcnOKGBv61QYpgaRob9
         1QgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
        fh=5hUR9jNBRkPH+382YdiPu2yfaP0BN3g/z9YYmGxRGzQ=;
        b=QUVfxHkEfxLoqObnGzCYNzcaZd87N7wciyxy5RfAj4qB5rcCq4wzm5DEZRP71h5vr/
         9e3SYuJzbOqKfJoPdHr6g5vNWUpshKzWM3D9v9qdHSU2XmS2PvfoEBLBkTGCYOebx0DH
         Loe4ZCBPy4bgJDfXK6pCqmp7ta1QnUPUmgRvOH7yS/F0Dv3TIARR3cZPlzxG4ylcPQbI
         TKkb5OFigFJRqTNqX/VE7w/eEmBFMKofQoGluZ5gJytDRd0Y9DP7T7NHVJAF45Gl9Hae
         bo9iH9/Gm3n4dqHxWJOUtb0hDltGxIcyzWHGdBESpOo+jJXWRZdqWuv5dau6K7atSz79
         WUUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798178241; x=1798783041; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
        b=OXQXCyiu0uaqXWD9EAMBr1YhBRTyCR1socWC+u/eALJphlFh1XQir39f/4Ufl5s559
         efVvq++zgdb4jqakMp7JE2XuciD2b5SIVVUXWBflhSxSzCqC6DBify4/Ui9lqJGnzf+7
         3EYNIsY/Qhs8AaHR83MZAKQ4emNzet+UWcM83rw57Qo6kCdGQo2xNeEjBKGt/1PinUcV
         yhjfqii9gx02TuBxGFeNBuVl7wj9Mu1LQt6ghcV1K1I3sQziFnBYRBylCEOC6Hk7bv9b
         q4BVaczdDQxR4KLG+c8kn5q17VWEZu5dVBe1fZIwGY71tK/0ZjuLKeWXLKylMo922QXl
         FA/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178241; x=1798783041;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
        b=TXCpHFwE0WDGm1Xq5k8sIjYshJOifn0320xFyQ1jqKLCQXF7fJqH0dJPcjlCY2DOZM
         2lOSBh016tbC4G+w9ZPnA8jywSjPiHoqzWUh8p6fpHb9J7XTU4FfNKT1SnVrz9aKj5As
         6hkxPSC++75bb7XBOzGtjR29vvVWGnNP/De9k5hOXrsB+EgcTyWMJ2Bl3gfWeuaAbN3u
         EFQ2A6EOkuwn+1Ohh/edYwwem2l1zBO8yieXhZPRvztNiFI7+LiLexnTuUmd0P+pqrjM
         fTqsQTITeXW9ksSqlJLgfdsJyCYoF8RPK3vMBdmZjX4Q+mytTQu6f/XU7S0n8hyBNG5/
         LPsw==
X-Forwarded-Encrypted: i=1; AL+hErH4qPPHVPsFMogI5rpjJdfWc80BBEwEreJ1YBKSbyDiilzYTVYicDay+q7LBTdfLtEKaW1o2Z4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEexLyUnshpFAOlAdLjkD7/TO3/1dZ/OhHCnUpPTzEIwV4aEd6z
	V40IL6MYh/tBiI1yNPlbcvHHrk3KjTmQ+oZH5uwa69yio0yWGN01cyX1+lAnqEJwH4l1nlCgpuV
	cSOhWgXmxuzurAY8eV34B7ex0jtahF3dl7SikFzdEPg==
X-Gm-Gg: AZFdTZcX055NMrfKzSRcLUNYz0T9sfRNFipesCruL7YVLMf32RxbmJwcJlz+TXB5UqV
	J1ap1Os/5vlUs4c7ExlejEZkcRo1gKyTGgJChiLvAJnsMQAcN+YllrOQcQuS4oyDXVH5cKeGBXd
	e57i8vNWi3HCnEGMksZZ9s2J4P3DU9MaZel6u86+onLSjAv3ZocKWBWpdCY1/bomN7iczc0DsGw
	dpOOkNh1Dfx9GK13b9aeKd7abbkKbCDlcnXCh5TO+LY0S6l/+a6WXVJEJZMxOchT6KVSzXSzRUK
	JMqWB4a8aUTsga3xLZaGn+ROw6yTE5VoJf3ECT4p6YC8eI6Ty9ZjO36LAdGQMZ7tWoAHaTy1t0I
	tbjxp5kbGxAytXIGb2bJKhdTSMlCI6fkJxQE1S/cPEaoCSvH5jqfE65O11b0QXkbH62mL+tktYx
	XZ3Tn2
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id
 a92af1059eb24-1c8b5f01f37mr11838593c88.6.1798178240869; Thu, 24 Dec 2026
 21:57:20 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 23:57:19 -0600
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
Date: Thu, 24 Dec 2026 23:57:19 -0600
X-Gm-Features: Aa3M54qFEnanqtO8xUPOUas5BLMDZAOWkH3ymf9qy3eFxgMxq3OyWlbTr3QPVkk
Message-ID: <CA+TLk-52J_AFt32wh+11eDmSn3_e4vkfCW=4mAuWiD3OfXF-9g@mail.gmail.com>
Subject: [PATCH net v5] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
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
v5:
 - resend; no code change.  The v4 copy was line-wrapped at 80 columns
   on the way to the list, the same way as the mv88e6xxx v3 patch, so
   the diff did not apply.  This revision is base64-encoded; I verified
   a self round trip and git apply against the current net-next
   cxgb4_ethtool.c.  Sorry for the noise.

v4:
 - resend; no code change.  v3 could not be parsed because one
   changelog line started with the word "diff", which a patch splitter
   took for the beginning of the patch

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
ceec168d03db (ETHTOOL_GRXRINGS moved to get_rx_ring_count()), so the
change does not apply to v5.15; stable backports will need a rebased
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
