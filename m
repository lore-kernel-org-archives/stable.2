Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784738;
	b=zFQl5T6ZeLq1sHfcS5ptWsuxUOU7a70EM0Te+8+bkRBcg0Q3QDBOx+OoeO13EG0H0bKx
	 lPL1TGkm6zSg+2bx5KTiDXvuwPqQP5T4ShNVXgWSjlNbJWgkPAPxkpdVVLKoPYSbHZGxS
	 lG/yyg1vU2DEyhbU5lzxd6nK9a1Eh6F73KXkE3NXPs2f6LZ/R1EkOmF8bpUnPie3VmBW3
	 V53klJq8UW/a3jWLUcRVZZp3HpcXtoq4Zlzd145KDt92IpjdjC+3LpaeF+hOkysq3y+0+
	 /eqlV5rgOpNwEw9VglD5Tqe1LC37S3jJTGzp3jnGJnFdQfANc/719YxF5yWcl+eAlVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784738;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vvORsERdkmHBSpLZcoHYa2k/xeBXYxzeYwqlZ31njOY=;
	b=TWHbKx8BW8CwI7+8hTFG+bD6RWZ/4nkkOHF20NAN6BzUXVoF9CK5QBS+3mPr+sUtjdbk
	 dzyIlrGtlxVuWoXcTBlxKofi5uS1nfGSuU/v2jgHrbACOHTerKow8A9i+RDKsuxihbFDc
	 nWTdTtbiXVKtiKF4t+MZUsr75Rd0ntkV4C7vptlVPWhDidYeDAQctHGu56V1bE7QZaf9u
	 aQTBeYN9LHGYqfi38Byux2vRRettXmTWdWGMHa8h7R2mq13XJQtxUDsiO4X+hAb8mLegN
	 9Tp2T5jQacZZQcf/Y6g726MlpsuNCVfBF1V69yUhDFRDzBEJNINsnC1TkySFib80ZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IR6ZYg0J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74A3606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IR6ZYg0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27EAA1F000DA;
	Sun, 20 Dec 2026 16:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797784738;
	bh=vvORsERdkmHBSpLZcoHYa2k/xeBXYxzeYwqlZ31njOY=;
	h=Subject:To:Cc:From:Date;
	b=IR6ZYg0JjnSUuf8XHRzp1dJg6pIXDDSL2LNKPG3KpZDW0SEWSOZoOm1Hk4Phj8owO
	 BpuJyz3C2Myl/42jpEt+NAowUsZPe1vlN4aGR0EKIzDeo9/zHRMtjpVDPVNdaKtop2
	 hA3afyiHQRKlSIsCbPMqyBseYfnmlZb2g8t1kXGI=
Subject: FAILED: patch "[PATCH] s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey" failed to apply to 6.18-stable tree
To: svens@linux.ibm.com,agordeev@linux.ibm.com,hca@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:35:38 +0100
Message-ID: <2026122038-vacate-squatted-14ee@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 5489d503c8931565a39d28daaf55e0227722a7c4
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122038-vacate-squatted-14ee@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5489d503c8931565a39d28daaf55e0227722a7c4 Mon Sep 17 00:00:00 2001
From: Sven Schnelle <svens@linux.ibm.com>
Date: Wed, 9 Dec 2026 11:38:31 +0100
Subject: [PATCH] s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey

These instructions can modify the PER bit and confuse kprobe
handling. Therefore forbid to place probes at these instructions. A
user can simply probe before the instruction.

Fixes: 4ba069b802c2 ("[S390] add kprobes support.")
Cc: stable@vger.kernel.org
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>

diff --git a/arch/s390/include/asm/kprobes.h b/arch/s390/include/asm/kprobes.h
index 01f1682a73b7..048a7d52d6a8 100644
--- a/arch/s390/include/asm/kprobes.h
+++ b/arch/s390/include/asm/kprobes.h
@@ -20,10 +20,9 @@
 
 #define BREAKPOINT_INSTRUCTION	0x0002
 
-#define FIXUP_PSW_NORMAL	0x08
-#define FIXUP_BRANCH_NOT_TAKEN	0x04
-#define FIXUP_RETURN_REGISTER	0x02
-#define FIXUP_NOT_REQUIRED	0x01
+#define FIXUP_PSW_NORMAL	0x04
+#define FIXUP_BRANCH_NOT_TAKEN	0x02
+#define FIXUP_RETURN_REGISTER	0x01
 
 int probe_is_prohibited_opcode(u16 *insn);
 int probe_get_fixup_type(u16 *insn);
diff --git a/arch/s390/lib/probes.c b/arch/s390/lib/probes.c
index 66221ec16822..b637326e22c5 100644
--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -16,8 +16,10 @@ int probe_is_prohibited_opcode(u16 *insn)
 	switch (insn[0] >> 8) {
 	case 0x0c:	/* bassm */
 	case 0x0b:	/* bsm	 */
-	case 0x83:	/* diag  */
 	case 0x44:	/* ex	 */
+	case 0x80:	/* ssm   */
+	case 0x82:	/* lpsw  */
+	case 0x83:	/* diag  */
 	case 0xac:	/* stnsm */
 	case 0xad:	/* stosm */
 		return -EINVAL;
@@ -26,10 +28,18 @@ int probe_is_prohibited_opcode(u16 *insn)
 		case 0x00: /* exrl   */
 			return -EINVAL;
 		}
+		break;
+	case 0xeb:
+		switch (insn[2] & 0xff) {
+		case 0x71: /* lpswey */
+			return -EINVAL;
+		}
+		break;
 	}
 	switch (insn[0]) {
 	case 0x0101:	/* pr	 */
 	case 0xb25a:	/* bsa	 */
+	case 0xb2b2:	/* lpswe */
 	case 0xb240:	/* bakr  */
 	case 0xb258:	/* bsg	 */
 	case 0xb218:	/* pc	 */
@@ -70,13 +80,6 @@ int probe_get_fixup_type(u16 *insn)
 	case 0x87:	/* bxle	*/
 		fixup = FIXUP_BRANCH_NOT_TAKEN;
 		break;
-	case 0x82:	/* lpsw	*/
-		fixup = FIXUP_NOT_REQUIRED;
-		break;
-	case 0xb2:	/* lpswe */
-		if ((insn[0] & 0xff) == 0xb2)
-			fixup = FIXUP_NOT_REQUIRED;
-		break;
 	case 0xb9:	/* bctgr */
 		if ((insn[0] & 0xff) == 0x46)
 			fixup = FIXUP_BRANCH_NOT_TAKEN;

