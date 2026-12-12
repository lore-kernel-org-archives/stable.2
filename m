Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099564;
	b=RV0RHqz2GLRHxEUbiGz6k5MAGB0nZkU6X3l6DBdrHsAvmKynsYf8mZZCX1QpnjF/NDGz
	 g5txXyk4WblFcjnDNMlKexP3GmzouiJqmy3iiEKbUXebHmzeKir3Nl/3hZar3qkTC1LJk
	 KQVMw+UVkBiGqnBaBzbN/wy/prmguhUP4DNmidBIdxZ8wOiuY2IGw8vMcJlsJ22Tz3K5h
	 KHA2OTGeLoEJZSVElNo5T2pknh7yq/fFVdHEO4adVdea1xVzSkFnNWc+TUu30lLd/p+6N
	 92hU6eknxs4mM5uQ5TW+PefMPWFAaS57zhewdiXaiBCKAuHOrP0dWimmP0TOCyD4cmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YJbO1gM5A57d6Wx/IHuY3f3giENLTSMiP9wMPRKOlqI=;
	b=QiVd2R7PO9GcT/dK+GIu2PN676XTsqJNrcrDo/se9cMxxUZiV+B9jri752S/apuN4Vmp
	 Y8vXPjzosDOkdxzNMOGUuyTfjGLy/dBy/rQAYWEJL5oOJpgEKhqCYyVt72kn8L/A0SfCC
	 eKc3M997yUJ5pZT/67I4FlFjJaR+1Xidl5DiKYrDRjj0DQxu1cl/aeCYPam7opNUPSX6+
	 GUNxyAwS9gcQvY9rFBOB8HDlXpEvaAmsNqRkbX91bK0DuPg+XJMomsR5CPsfEkq3ox3gh
	 ZUB8N5uRUbHbWoVUyqWsSkqrDZUMfGwE2UiaFl2+7ktedOrXNqt4I9q3wTqEvYPq/dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PS2NwdD9;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD49C606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD49C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PS2NwdD9
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04e3bf46dso16754085ad.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099563; x=1797704363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJbO1gM5A57d6Wx/IHuY3f3giENLTSMiP9wMPRKOlqI=;
        b=PS2NwdD9umOZrQdn6Z0I9Pgtax0UunrhqxhimO458Sq5yCxETcgn+eZWvH7O/EJHas
         5JZxZZXceY04V/awlzXknFB1LdMFh6FdTn0IVT/xnEoraeGXHzEBUX19+0VaaoHBGz2H
         p4M3MU1+FaPVMzUSP2Y7jM0jXMe/hzwGEBRdSkG+Xgh6dQXaZvdb7iVS2AUDsfGt0hkR
         jYe6eG9Mf4IsKTMnXNojeLTw8PdKj8x/6jgQXiWH3Bc0yiRYBwiAh7DGDJhX/Z0DFime
         6kmXQEZCD0cbTBnBmDTO4KwL6dZ3vyzbera/sv0iuD5xRrVqwfd0K7xiOJgPKtFMrt7w
         AfMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099563; x=1797704363;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJbO1gM5A57d6Wx/IHuY3f3giENLTSMiP9wMPRKOlqI=;
        b=LxwWsZDYUkY41BN6BQru8+5yw/FUD1NrAljU2hkgwYoe43dG0d/4+fbqQJEzNRkSHl
         aWopfgC4U3uEyUmlbvm+ccIe27ba5X+8oFOdLBRfQjUc6poSANgMDoEsKbbSBjA1Y2pB
         yIAx1onzuIftu6EOu2FXcCaBUFWElZlua4wNVliCk0Z5eBweOyKeYw7lOb4yOcAPvWrf
         y2T/i3NZuSg1yWFyWO0dpezQ3h6bv8B/I27HjWHb0bYSxeBB/QsKR3R6tCBZwQWAV1h5
         SRxdW/KSUtd2hc8hbYAa7cG6YhOFlhWFWwt7GkJS2zVfypFPgMNg0cfb0GAsHgOFX/PU
         Nvew==
X-Gm-Message-State: AB4q+uHBIiHDPq90VvQk7CYhGgqgb+KT8dOxNaiuSRZ25L+CUZkhHVO7
	DtjdqLGGYz41lJMfvAWG+0KZu+L2d+QYyTV2w4CcyZcouYxxhoeYbbmKJsvxQZUF
X-Gm-Gg: AZFdTZc0hsqB2nXF8xDGc2JCME+bFUTAyTHclx9y4uEi1e28Zils8P8FI/oyMCv3pHf
	kOwaZXQkMW0196YzH3qNvp5GTKF2ix7/+zF3BhHtwCqrFjq5NbEt52eCIrt+mRlmubrKDNAtbkm
	k6yHT1Be+tITibUnZ2fbOcGXG+tAO1J0iPVdEU2pYLvjO3Q57wYT5HlU6nPNQ5bMrJfK0c1O1tE
	V5yG9pU0YhZ3GLDe9Un3pkrZyCoGd1ws4/W3F/+VIo5L/KSE2V2xuaB0c+04styvNUYPhgqHm60
	sQk5/qgWTGoCTH84ZAK62UfPpg4mYAbQYKFv5gg/0HXBCR0KJ/aLl++GsmZhJj5lhgU/fS251xi
	a2AQfg01yEYy0tppHpn8R2C65GnOLAm7Qr0CPWp/Xszi3fL6mFpcLgDdLwtj3Z8Ni1rdP5xHv/O
	I1nHaGgSmMtAoNByv4UUeqM2iJGFZ6ysXSUxxKwkIi+L3SlcOKRLDGe4UYUodwXiu+BoVetFZJL
	V2cDBvy7i6wTlL1MuO9udr2ZSWHX/qSR2ug7YVF9VpnKRSboll+cv+NkhdS+pyGJKwRJpKJPgd8
	fKGg5Fqw9nT9Uy/f9YfY9Zy8IVzX/Oj5owucxP8KMKGfr02FjFBY+wc9/wDDqAZqPEDCLaDFXpZ
	Ap4LtK4BF4beilGirhXoGpi6sv2xK/1VePZx3m11KMhydDSOJXzMzn5B9ONWj6rc5q8GJMxbZ9C
	rv
X-Received: by 2002:a17:903:2443:b0:2e9:cb4:b345 with SMTP id d9443c01a7336-2f4a978bc88mr12208045ad.55.1797099562953;
        Sat, 12 Dec 2026 10:19:22 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61401sm6758415ad.3.2026.12.12.10.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:19:21 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	Damiano Melotti <melotti@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.12.y] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Sun, 13 Dec 2026 01:19:07 +0700
Message-ID: <20261212181907.59414-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Eric Dumazet <edumazet@google.com>

commit 7aaa8f5e45a92678256c1e17f1fa2c2f45c61dd1 upstream.

ip6_forward_proxy_check() calls pskb_may_pull() which might re-allocate
skb->head.

Reload ipv6_hdr() after the pskb_may_pull() call to avoid using
the freed memory.

Fixes: e21e0b5f19ac ("[IPV6] NDISC: Handle NDP messages to proxied addresses.")
Reported-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: David Ahern <dsahern@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260505130056.2927197-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Build-tested only: make W=1 net/ipv6/ip6_output.o (x86_64 defconfig + MAC80211/IPV6=y), no warnings. Not runtime tested; no reproducer was run.

 net/ipv6/ip6_output.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 65a5f7c2952..5c7a5a2b99c 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -463,6 +463,7 @@ static int ip6_forward_proxy_check(struct sk_buff *skb)
 		default:
 			break;
 		}
+		hdr = ipv6_hdr(skb);
 	}
 
 	/*
@@ -576,6 +577,8 @@ int ip6_forward(struct sk_buff *skb)
 	if (READ_ONCE(net->ipv6.devconf_all->proxy_ndp) &&
 	    pneigh_lookup(&nd_tbl, net, &hdr->daddr, skb->dev, 0)) {
 		int proxied = ip6_forward_proxy_check(skb);
+
+		hdr = ipv6_hdr(skb);
 		if (proxied > 0) {
 			/* It's tempting to decrease the hop limit
 			 * here by 1, as we do at the end of the
-- 
2.53.0

