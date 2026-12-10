Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896492;
	b=F9NH3R2Lt5vUCAdHPiL7Fk+H+Jxy8i0RpcabOEvVVoYP9PPFxhFn46tBIhpytedfPP30
	 A6rpP4f4mfGzB9uQeVr/la6ayZ+KjJXWlR9kKY/tWvIjGf/0ifwdKU3ZUtma6c26l1jMs
	 wnF87xW7es+O8gi5e9bYBtCfonP85COlyjFb+pOy+ftCMZ/kZvHiURuOTEeCCjejFH43S
	 DmSiQg2iR6hVJGdcDC7NHVw9HQRiJZncQN7N/Lm3zhFD6k/XrsLqqoWsjrJAZuVMCEerM
	 QtERLHA+KW74bUi2oq5Og4obsENtF93z0lzy7mMZXnWFW4VOlyhybUvGjmkEOruNY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896492;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3blUImH+UaOClZlCt5W8nFpr52zgs8hpeJEf0Z8uu/s=;
	b=sznc+/dRHCeVeGgXCp7PIMlkBWgMllkcIBbXFNDLJ+Uq01BDDUr5QzDyD6f6F8UGIbtK
	 AZQt3Wl9EFeKRRsWs997IVDMyNQb4eFjO37Ehg902YjtnWKSkdLuEdgh6/i/j0UrUJ7yn
	 mBgUgo8oXjYJ6rnSSLATYS70Ka+G/JWIcZcOYaXFGX2jN/OwO91Qvz0pFaW8gxp/f01qu
	 P3rwxKbLGcBT161TcGAftMGoOk3eyjXBbQ0IOHyIS8qlWT0bhbJ615BRpofOja0mcYmpz
	 OARxhG6UBhHRuqI5oxgLwWSKN6SxQmZWuy2o4vc/bTTzFBY6PvkoMaZoXdyelhTIpFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eOmTb1t3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AE7606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eOmTb1t3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D49D91F0092B;
	Thu, 10 Dec 2026 09:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896492;
	bh=3blUImH+UaOClZlCt5W8nFpr52zgs8hpeJEf0Z8uu/s=;
	h=Subject:To:Cc:From:Date;
	b=eOmTb1t3AyjN/BmJePzN6YI0CjmOUaGOV4cSJ2qbxkqGZLxZHEltFDuAYeXm9fCif
	 yb1bHsuPzN6LdlUlv3Sa6tAKmye5fzJ3B5ux6+8HfhfPmGrObo7zUYbp+6IRsuaDL5
	 r52aEjt54m6x5B4nlYCiBbzUIBQXlXHKJf9wxcNI=
Subject: FAILED: patch "[PATCH] xfrm: fix selector matching for IPv6 atomic fragments" failed to apply to 6.6-stable tree
To: Jeremy.Jean@oss.cyber.gouv.fr,steffen.klassert@secunet.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:54:49 +0100
Message-ID: <2026121049-headband-duplex-3817@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x f0c21f107b22100840b176b244a54b21bdba8aa9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121049-headband-duplex-3817@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From f0c21f107b22100840b176b244a54b21bdba8aa9 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>
Date: Wed, 11 Nov 2026 23:18:53 +0000
Subject: [PATCH] xfrm: fix selector matching for IPv6 atomic fragments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IPv6 atomic fragments contain a complete packet, but XFRM leaves the
port, ICMPv6 and GRE selector fields unset. Plaintext can then miss a
matching policy.

Have ipv6_find_hdr() mark non-atomic Fragment headers. Restore the fields
only when every Fragment header is atomic. Use its offset when the
transport header is before skb->data. Read with skb_header_pointer() so
decoding does not pull or reallocate the skb.

Fixes: 7e3a42a12c4b ("xfrm6: handling fragment")
Cc: stable@vger.kernel.org
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>

diff --git a/include/net/ipv6.h b/include/net/ipv6.h
index 3de07e738538..10785721b013 100644
--- a/include/net/ipv6.h
+++ b/include/net/ipv6.h
@@ -1110,6 +1110,7 @@ enum {
 	IP6_FH_F_FRAG		= (1 << 0),
 	IP6_FH_F_AUTH		= (1 << 1),
 	IP6_FH_F_SKIP_RH	= (1 << 2),
+	IP6_FH_F_NON_ATOMIC	= (1 << 3),
 };
 
 /* find specified header and get offset to it */
diff --git a/net/ipv6/exthdrs_core.c b/net/ipv6/exthdrs_core.c
index 4a9748338cf4..f00c28ce2f1e 100644
--- a/net/ipv6/exthdrs_core.c
+++ b/net/ipv6/exthdrs_core.c
@@ -183,7 +183,8 @@ EXPORT_SYMBOL_GPL(ipv6_find_tlv);
  * isn't NULL.
  *
  * if flags is not NULL and it's a fragment, then the frag flag
- * IP6_FH_F_FRAG will be set. If it's an AH header, the
+ * IP6_FH_F_FRAG will be set. IP6_FH_F_NON_ATOMIC will be set for a
+ * non-atomic Fragment header. If it's an AH header, the
  * IP6_FH_F_AUTH flag is set and target < 0, then this function will
  * stop at the AH header. If IP6_FH_F_SKIP_RH flag was passed, then this
  * function will skip all those routing headers, where segements_left was 0.
@@ -191,23 +192,20 @@ EXPORT_SYMBOL_GPL(ipv6_find_tlv);
 int ipv6_find_hdr(const struct sk_buff *skb, unsigned int *offset,
 		  int target, unsigned short *fragoff, int *flags)
 {
-	unsigned int start = skb_network_offset(skb) + sizeof(struct ipv6hdr);
-	u8 nexthdr = ipv6_hdr(skb)->nexthdr;
+	unsigned int start = *offset ?: skb_network_offset(skb);
+	struct ipv6hdr _ip6, *ip6;
 	int exthdr_cnt = 0;
+	u8 nexthdr;
 	bool found;
 
 	if (fragoff)
 		*fragoff = 0;
 
-	if (*offset) {
-		struct ipv6hdr _ip6, *ip6;
-
-		ip6 = skb_header_pointer(skb, *offset, sizeof(_ip6), &_ip6);
-		if (!ip6 || (ip6->version != 6))
-			return -EBADMSG;
-		start = *offset + sizeof(struct ipv6hdr);
-		nexthdr = ip6->nexthdr;
-	}
+	ip6 = skb_header_pointer(skb, start, sizeof(_ip6), &_ip6);
+	if (!ip6 || (*offset && ip6->version != 6))
+		return -EBADMSG;
+	nexthdr = ip6->nexthdr;
+	start += sizeof(struct ipv6hdr);
 
 	do {
 		struct ipv6_opt_hdr _hdr, *hp;
@@ -254,6 +252,9 @@ int ipv6_find_hdr(const struct sk_buff *skb, unsigned int *offset,
 			if (!fp)
 				return -EBADMSG;
 
+			if (flags && (*fp & htons(IP6_OFFSET | IP6_MF)))
+				*flags |= IP6_FH_F_NON_ATOMIC;
+
 			_frag_off = ntohs(*fp) & ~0x7;
 			if (_frag_off) {
 				if (target < 0 &&
diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index 6baff3f797f8..d2e938d4db9a 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -3530,9 +3530,26 @@ int __xfrm_decode_session(struct net *net, struct sk_buff *skb, struct flowi *fl
 		decode_session4(&flkeys, fl, reverse);
 		break;
 #if IS_ENABLED(CONFIG_IPV6)
-	case AF_INET6:
+	case AF_INET6: {
+		unsigned int offset = 0;
+		int thoff = flkeys.control.thoff;
+		int fh_flags = 0;
+
+		if ((flkeys.control.flags & FLOW_DIS_IS_FRAGMENT) &&
+		    ipv6_find_hdr(skb, &offset, -1, NULL, &fh_flags) >= 0 &&
+		    (fh_flags & IP6_FH_F_FRAG) &&
+		    !(fh_flags & IP6_FH_F_NON_ATOMIC)) {
+			if (offset > U16_MAX)
+				thoff = (int)offset;
+			flkeys.control.flags &= ~FLOW_DIS_IS_FRAGMENT;
+			flkeys.ports.ports = skb_flow_get_ports(skb,
+								thoff,
+								flkeys.basic.ip_proto,
+								NULL, 0);
+		}
 		decode_session6(&flkeys, fl, reverse);
 		break;
+	}
 #endif
 	default:
 		return -EAFNOSUPPORT;

