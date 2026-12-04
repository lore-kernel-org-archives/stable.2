Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407080;
	b=emN3cmoKwo2afxvei6Y6BxXNaMYeUzTolEtKXLmYEeUPP95b3PUYnZu7JWqq+dOrCEO8
	 TwWt6LHX94+TKp3815/rL/0dm4sKThYx2tztr3XgGzZwTpp3GyO9kzgy+Pi8t//PuVRga
	 pTcCaw1T1HntXS7/SHQCx0kk2JUGSiOxfps3RcapmYO3+OPG8OGo03/4IR5OGqKfTE01J
	 JOB/c6VFWq3nj0WXRW2JqpLjBTiFRbD0HdVmMNc6HtC7pZ0DOwDXd5lMiqKXrFANB0Lz7
	 iaRSRLrAAG1MCApYCfrNDaKyy5vg6FJ2dyRnM/rg4NsusrIGk6Bb94AOfiz/CGWkAsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407080;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=18Yf1SUpFg0kumF1G0j4agFxxBXr6DJ8rxBC7P3Soto=;
	b=2NGakdKo8owNyrdj9dCDTJjf4UXY12rMqhKPQPwdp1fUjTKfecPTKZP0ZfioC9kQNohv
	 Ssg/bJUq8dDUE/mwmtcJYGa2i6B5GnkpXVyowywp2QZyjIrT/GOGITU4ctApHR9gwmVvw
	 gFwvUYYRMaEgdvv0vedPmqo3RH908uAFW6rFTqRz4S4VpUw6UCDlhLF8HqsV0t2KXspmH
	 c4wPkIw/eHvrYwIJhjbM5muNnidqm/zH79Cj5REU0VLUpI7Ml8T1XFwPg65RRpid4t2WR
	 ohv0KvirGp/ilLeMpc92bmh3Qj2d/t/o3JI6Ac9bAdzyJDla9XDM/DC0bMXjYVws8DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AvdK7pdf;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B82F606A337
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 17:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B82F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AvdK7pdf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407079;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=18Yf1SUpFg0kumF1G0j4agFxxBXr6DJ8rxBC7P3Soto=;
	b=AvdK7pdfeDc+t7+sPJr8PloUFxyyt4A3Ph8cNJh1BrSZ4lOmatR4sUSuFVz/RMSA+20n45
	KIfTSRSEqOMEJGx6lzqpVNwOuwfUrrtcy1Ny8Ew6pSE/qRq0yPO3o8SPbHXh+O2+/Dk1qL
	UTzuHBwmESnCmxMzNPlKP6M//z0ToCU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-501-zvmDJuZbOFKa69v4FPJ4tw-1; Fri,
 4 Dec 2026 17:57:52 +0000
X-MC-Unique: zvmDJuZbOFKa69v4FPJ4tw-1
X-Mimecast-MFC-AGG-ID: zvmDJuZbOFKa69v4FPJ4tw_1796407071
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 30C9F1939013;
	Fri,  4 Dec 2026 17:57:51 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D8AAA18019CE;
	Fri,  4 Dec 2026 17:57:48 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: maz@kernel.org,
	oupton@kernel.org,
	kvmarm@lists.linux.dev,
	Raghavendra Rao Ananta <rananta@google.com>,
	Stefan Teodorescu <fane@google.com>,
	stable@vger.kernel.org,
	Damiano Melotti <melotti@google.com>
Subject: [PATCH 3/4] KVM: arm64: vgic-its: Add signal checks in scan_its_table()
Date: Fri,  4 Dec 2026 18:57:39 +0100
Message-ID: <20261204175740.2153746-4-pbonzini@redhat.com>
In-Reply-To: <20261204175740.2153746-1-pbonzini@redhat.com>
References: <20261204175740.2153746-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

From: Raghavendra Rao Ananta <rananta@google.com>

During ITS table restore (KVM_DEV_ARM_ITS_RESTORE_TABLES), scan_its_table()
walks guest RAM to restore Device Table Entries (DTEs) and Interrupt
Translation Tables (ITTs) while holding kvm->lock, all vCPU mutexes,
kvm->arch.config_lock, and its->its_lock.

Because a guest can plant valid DTEs with num_eventid_bits = 16 (size = 15,
or 65,536 EventIDs per device) pointing to zeroed/sparse ITT memory
(!lpi_id), vgic_its_restore_ite() returns +1 for each unmapped entry. This
forces scan_its_table() to scan up to 65,536 entries per device (up to
4.30B reads for a 1-level flat table or 21.48B reads for a 2-level indirect
table).

Because scan_its_table() lacks signal checks, executing
KVM_DEV_ARM_ITS_RESTORE_TABLES monopolizes the host CPU in kernel
space for tens to hundreds of seconds.

Fix this by checking signal_pending(current) at the start of the
scan_its_table() loop to allow immediate cancellation (-EINTR) if a VMM
timeout or termination signal arrives.

Fixes: 920a7a8fa92a ("KVM: arm64: vgic-its: Add infrastructure for table lookup")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Raghavendra Rao Ananta <rananta@google.com>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index 82f7d052efcb..9c81a8656e94 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2171,6 +2171,9 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		int next_offset;
 		size_t byte_offset;
 
+		if (signal_pending(current))
+			return -EINTR;
+
 		ret = kvm_read_guest_lock(kvm, gpa, entry, esz);
 		if (ret)
 			return ret;
-- 
2.56.1


