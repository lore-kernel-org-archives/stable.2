Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798641902;
	b=x1/z+AJEMM2cy1FpJeZhp/sEdo1W326OULgMqcFAlxZgVF7hHlZ3mjBiK7XMYGoXtFl5
	 VWc9LXycubDd56k+fd5Ij1VqXEhVoZInLdzMLeroODXDgkoM0EG2TdwNP7VppEhzNFPI1
	 GXsr9WUGmVUV2tj9NK953TrICKy1Aie7Nn7Nv36d83n7ShfVF3El8oM/Usd4hVUD9rvvs
	 X3sInOUQs/2piFjQkTuOPE4K54iyuimMtRYfBRSDRmFkuGoo2nlZ69P6BjNINLIybG3ce
	 CLqUuQkwDgGYS8X4yEG0XwNQL5O6QJlTG4opw794XLvCbF6WQ8nPviQwFSqjR7pnwWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641902;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1JYuaYQXxEtez0sa0AhxxggT12Vtn+ORy6eOfql7S74=;
	b=16RsmfEUW48A6gmrJjX0Q6i8C011DRH0WFqg/QXlkJmXsi+Wfej2E+h/PZv5kOS5lTy9
	 yXynRkUyUMyY+W0tf2UbFbvyfwGxvdhW1VJbyYz1rDqBThi92/AqHE3t4bqIsqfpIhxXP
	 P7HlzuV+3TMYh9yOxaRinK4UFv2NpnpkUaMjoFYp13Z/VxkEvHSnx+WAx1TwOYblj5ced
	 TC90QFlXRiUSBAd0HMwUl8aNIWgIkIy1QUh99pFuPy8POHKteGZ3G7lmdAB/zz/+eHn+i
	 768MtH0sSozGsEF0kI6s71f/obnvo4RWghI+7TQyeyb2C5yb2yP8qXFPF9GdbxhKqyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+qzuWsl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB26C606A31F;
	Wed, 30 Dec 2026 14:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+qzuWsl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798641902;
	b=gsJ3iJcttL/go+w7o5AA3m+/kXP7OGlzYAF1HOL+casTIGNPIjSZW6cW7XszWRDVPSRw
	 KlttGQkDe1AbDut/R6fhIS0XprCE/SPbwXqmRGHkQ0fvs+NklLdN01wJFJwccCC3h+OEh
	 hiXWj6DpkiO19Af8mQgut8B/baHzTKwjGhPM26D+mTAm25xbNi/pem4Drv8eRXkJSSggY
	 OX5aT1rvJWyNR+r2KloliaPopcoME6pNk1zp5bGM21AIar1Myx4ZyU6Y+F1tbpGdJjKAd
	 FoRtLF8XAxV6Luy4uwfhNnhaw6YpjpnjB4moHtfCu4PtYeV1//OBkF3LjpnPgMdv8nA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798641902;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1JYuaYQXxEtez0sa0AhxxggT12Vtn+ORy6eOfql7S74=;
	b=BwKENnKTtYAjJMG39BwJzqtkAh1XspJg8WC/SdQik9TOxEThcyHHsigRsEpl9sYqIE0I
	 DPIyyLDiS+n1dpzkiz8u4H6m7chgezMIGvFYLDVbso1C6QLxNzvkGGUHcTtA5LEHAMTMp
	 IjKEWb4PwwlmwQYQtlOioyylKfruBB1KuNQBX2pbFKE+mVucl5qvqe5ny6VT8eU3gecVP
	 f3rJS/kEO9Q2u+I+YiDmy2Hm7V1/rGHlMB2WxVTA367LPPwZQh7xBPAKRB1dhlVO3LGTH
	 209hw3DjibB3ltd6IPSUfjNZmMo9gR03oAg2Z+ValjF7Y5kWTsjybwM9aYhGaAG6b1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CFCE41F000D9;
	Wed, 30 Dec 2026 14:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641902;
	bh=1JYuaYQXxEtez0sa0AhxxggT12Vtn+ORy6eOfql7S74=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=R+qzuWsldZMeuWJzpKcP3g57KE3Fo1HjcFSjYTuLyx5y81BimKxrC7hefJLO9j9VC
	 YFfM2QGzdwK6T/vl4GSR9aEMRq4DgIAsSDIAtbVfo3WiCXcxiy879JhDIytgG3MRzI
	 +kuvfAa6rPqOnu9AhIdSztA5XNE3Zdv/GHmI2Nzm+rcM6l23qoRYfRJVMJuRQmxHr2
	 chK49N3Y/K4yoYyKfnItzzNNw3LJhNGdxmoItsk4T6UcFbLQt3nyDsF6PJ/4xWrhKL
	 /w8XCY+oAkCN/k1S7btb2G1sA9OTz9T6jxVDMLUbWbdB+CmKJc9bl/LEtQrXZwZMzr
	 qZi5LiW8jxU6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5BDCE58B5D;
	Wed, 30 Dec 2026 14:45:01 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Wed, 30 Dec 2026 16:44:58 +0200
Subject: [PATCH net v2] ppp: check privileges for PPPIOCBRIDGECHAN across
 network namespaces
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-p-22-v2-1-176339ba109c@akamai.com>
X-B4-Tracking: v=1; b=H4sIAOkYNWsC/y2NQQ6CMBBFr0JmbQ0dUMCV9zAspnWQ0VBIi0RDu
 LsFXL6fl/dnCOyFA1ySGTxPEqR3EfCQgG3JPVjJPTJgimeNWKpBISrm0jQmqzLSBqI6eG7ks2V
 u4HiEeh/D2zzZjmtg1VoJY++/29mkN/nfrfbupJVWRUFkT3lW5Jhe6UUdydH2HdTLsvwArqc0u
 bAAAAA=
X-Change-ID: 20261228-p-22-ee8bfb393a1b
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Tom Parkin <tparkin@katalix.com>, Willem de Bruijn <willemb@google.com>
Cc: linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
 Arad Cohen <arcohen@akamai.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798641898; l=4670;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=7RPKApC/nIr+4XF8AbenX8VS2B+IxnIJuUKCmYBBDmY=;
 b=P/RRoUIh/BozQSA4Oqns3OwqmznWAU3Do68wDdTgCFcpNfLUoktJEz9ljAd6Uf3PJue2EwEtD
 z6W7Q5WBF2lCQutw/qtWSanm1htZmG/5eILkzQ5Gf+cqjQLm3wC1a+k
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

PPPIOCBRIDGECHAN is issued on a /dev/ppp file that is already attached
to a channel, so it never reaches the CAP_NET_ADMIN check that
ppp_unattached_ioctl() does for the target namespace. It still looks
up the target channel in current->nsproxy->net_ns.

A user with no privileges in the initial namespaces, but with access to
/dev/ppp (only root has it by default), can attach a channel in its own
user and network namespace, pass the file to a process in the initial
namespace and bridge it to a host PPP channel that is not yet
connected. It can then read and inject traffic on that session, and the
owner can no longer connect the channel.

Require CAP_NET_ADMIN in the namespace of the target channel if it is
not the namespace of the channel the file is attached to. Bridging
between two namespaces stays possible for a privileged caller, and
nothing changes for bridging inside one namespace.

Found with an AI-assisted code review and reproduced on an unmodified
kernel, without error injection, with PPPoE over veth and /dev/ppp made
accessible to uid 1000: the user read and injected frames on a host
session, and PPPIOCCONNECT on the host channel failed with -EINVAL.
With this patch the same reproducer gets -EPERM and the host session is
not affected. The ppp selftests were not run; none of them uses
PPPIOCBRIDGECHAN.

The fix and this message were written with AI assistance.

Fixes: 4cf476ced45d ("ppp: add PPPIOCBRIDGECHAN and PPPIOCUNBRIDGECHAN ioctls")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Tested on net at commit a522a9955927 (x86_64, KASAN, lockdep, QEMU/KVM).
Bridging still works for root between two namespaces and inside one, and
for an unprivileged user inside its own namespace. Not tested with pppd
or L2TP daemons.
A reproducer is available to the maintainers on request.

Changes in v2:
- keep bridging between namespaces working for privileged callers: v1
  changed the lookup and broke it, v2 checks CAP_NET_ADMIN instead
- document the new error
- say who can reach this and how it was reproduced and tested
- new subject and description
- Link to v1: https://patch.msgid.link/20261229-p-22-v1-1-77aac5437420@akamai.com
---
 Documentation/networking/ppp_generic.rst |  4 +++-
 drivers/net/ppp/ppp_generic.c            | 12 +++++++++++-
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/Documentation/networking/ppp_generic.rst b/Documentation/networking/ppp_generic.rst
index 66a235f7d448..8257ee9e5433 100644
--- a/Documentation/networking/ppp_generic.rst
+++ b/Documentation/networking/ppp_generic.rst
@@ -323,7 +323,9 @@ channel are:
   not be part of a bridge at the same time as being part of a unit.
   This ioctl will return an EALREADY error if the channel is already
   part of a bridge or unit, or ENXIO if the requested channel does not
-  exist.
+  exist.  It will return an EPERM error if the file belongs to a channel
+  in another network namespace and the caller does not have CAP_NET_ADMIN
+  in its own network namespace.
 
 * PPPIOCUNBRIDGECHAN performs the inverse of PPPIOCBRIDGECHAN, unbridging
   a channel pair.  This ioctl will return an EINVAL error if the channel
diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index 040f7f216037..2ece7c613320 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -747,6 +747,7 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		struct channel *pch, *pchb;
 		struct ppp_channel *chan;
 		struct ppp_net *pn;
+		struct net *net;
 
 		pch = PF_TO_CHANNEL(pf);
 
@@ -764,8 +765,17 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		case PPPIOCBRIDGECHAN:
 			if (get_user(unit, p))
 				break;
+			net = current->nsproxy->net_ns;
+			/* The file can come from another network namespace.
+			 * Reaching a channel of the caller's namespace with
+			 * it takes privileges in that namespace.
+			 */
+			err = -EPERM;
+			if (!net_eq(net, pch->chan_net) &&
+			    !ns_capable(net->user_ns, CAP_NET_ADMIN))
+				break;
 			err = -ENXIO;
-			pn = ppp_pernet(current->nsproxy->net_ns);
+			pn = ppp_pernet(net);
 			spin_lock_bh(&pn->all_channels_lock);
 			pchb = ppp_find_channel(pn, unit);
 			/* Hold a reference to prevent pchb being freed while

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-22-ee8bfb393a1b

Best regards,
--  
Shahak Morag <smorag@akamai.com>


