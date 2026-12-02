Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796201053;
	b=L4aXocin2JcaSUjzJC70i1qnMJNsac1kYdjmffJXYt9Y9+FqvLmajILRkXVzvkZlCaTt
	 b9OWrm703o/uydNfqlFJCU2yIPEnMgoE70RHp0+lXCOcOrpZfto/zEopeuH5nXMgih2Sr
	 +V8oFIWRlO7uphP5kjEBTr/W9Ot1bXkaB1MCehmOm0xOXIzEVxj1BN8Cs5hpzouMGB7fc
	 DKSE70+m9KJrsrL10tPF/TZsaTZdAaX4jl5Fgb3HNDtPw2grELIZTdHrtl+4eRVN+q6oT
	 RM2cSGq4AT5u0fsDa7QTq9MMIDTLd7lOP+pUZE5/cf+ZgamFo7PlUd0qVmEZdnVNDdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201053;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5iDuFr3g72Bv4xR3UDv1vW3Vgt2BCduz8ZvJPpW3bEs=;
	b=dR4a+AS0D8q0VN7bsMwXjB7ACHTB58wYF/w9eF+m+j28zs0eKdiH6YLzsBS0rHZ6+/nf
	 mSQMltG0VQr+BLaMxcq7jzqa5ZFPy4QoAKLUvdaG6svRcs6dEkiuonK/pQRWL00f/tRhb
	 jPF7gpi6kJX+1AkEY60S3sd4T5Td1c3bx3XAUL8Kh4tGc3c9g+lLUnDH8vyJvfRSlgrk2
	 82iNEe6GFl88hctrzAmNlpjQpdgJNRrBVErRG0XsJFA3iVZOo+AgbpLp4rHyPRv9KMJA2
	 h09xT63iY/deUgdP5dyLmx8S8daK6g7YC+TnFoEdGepTEGq1/rVdHoMjK4hl7wPODvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFc58Qxx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B81606A322;
	Wed,  2 Dec 2026 08:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFc58Qxx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796201052;
	b=B8QByVeNWdGIXhaXSgbu3gfdyOTJ1qB4YNK7Fza0Cn7ehKrxhZpE4KCk5et63pIJuc3m
	 tdRzOpCyFQomE5MaFz+5jwlUBIzmft3w4dd3jwhBtHoGUiJk4as44ZQEeYzlGzXrM4Obd
	 XlPYvD0J/lHuMWInDX4n3dNCIKjgnx28IeJ8yK8Fq8suX6vRsUWSDQMXxJGXCQw5ByLL8
	 iU3sCDmZgJjOSW5GmMxQR1HXyYS6OQYgXcuz0IjKkVCSaRmyo2xQ4b/4mPkScoDlQs4AL
	 nMkAa0sMoGbeJ7aMKs0YvWdt6/yjWfIxb7jEVm7ztDA39VFkEB0ytUVgrAKyfoK+QQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796201052;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5iDuFr3g72Bv4xR3UDv1vW3Vgt2BCduz8ZvJPpW3bEs=;
	b=pnlawePkVuCuGQkdNK1tKMVva1Og2cMxDpFwC7lL0vmx8Tw4iE/tUvVytMAncPNFqKs2
	 GSvICm8fbUKmIn4osOknrnmWZUsHejB763XwdFL1wMcijSjXR3qIMsZSysD25Ba4aE1Ai
	 LC7rsd+/pn+ehh0B5M+zenmieeK8qLNMGhoeZYERv7CvCcM8TYZJxveC1x1hu7NYQT87V
	 mZr5AinVvvAzNdkBMSZCteUUlJLp61JiwRC2U9WpF/ehMqgN7eRm4KqQ5ssD3alQA8zp3
	 5Rqy5n1TqShhQ5Pbwn88G9sv2VZQ0JOPeURP/vzZx2BFQfjC0YrYCI1fqofG94oOVtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A94FC1F00896;
	Wed,  2 Dec 2026 08:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201052;
	bh=5iDuFr3g72Bv4xR3UDv1vW3Vgt2BCduz8ZvJPpW3bEs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dFc58Qxxwayn2/pu7mlLqL6PXIaw00MRIdvzYXwfj23zlmPJ2arUSe8SrwlB49gJi
	 OtUvzRxJz794GQNIYJQhwRBMewuBau0CRHR5sRz5ngpcAFjRXDnWqaVy9ZENuM4pg+
	 EOrUIz+AQtfeaOXc0YHk9X8KREoeaVN6qFWPXsL4DyJLBwXO7jNmA4jHJavTl/iYYM
	 +Ru3XCH6UkXXy+Rb4SDjZS/wKK5tdmMR9XXnFCu2g25nhjDwf3VIXPjFc2uXtfj76q
	 6rJZ8l72Byf4QF3X3qGhkMkyq1S19tE4xkBbKdH5D9gExfjupOs7XVH7Rn8YmIMu5E
	 6Gy/8sO2jYL4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0910B4F323;
	Wed,  2 Dec 2026 08:44:04 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Subject: [PATCH 0/2] bus: mhi: host: Do not abort system suspend when the
 MHI device is busy
Date: Wed, 02 Dec 2026 09:43:55 +0100
Message-Id: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAEvaD2sC/yWMQQqDQBAEvyJzdmDXg0S/EnIwO504ghvZiSEg/
 t1JvDRUQ9VGhqIw6quNCj5q+soOsa4ojUN+glWcqQlNG314HpVttQVZ+KFfHi4BEpGCSEduLQV
 +/4vX28m23iek9y9D+34ApVCA4nMAAAA=
X-Change-ID: 20261202-mhi-suspend-fix-a80ed1ec0dd9
To: Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Len Brown <len.brown@intel.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1713;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=2VVmi4atJdKbt06tYU+GCm9g+0MK8JEjcYGIxW1aUKs=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrD9pRj+Aiu70wXKcGjzuQWIxZWsNX5hF7hcR5+
 ZkOH8z1DA2JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaw/aUQAKCRBVnxHm/pHO
 9W4fB/9zN1Cj4WPe5TVnsev51MVMrotgRXjVXOhzsW42tgiP65yironXCXletBC5A+NkFPFM/4f
 1CUJT4+hSdu4pWquM5uHXwDFAavbNNkHqFU1/XOMprmZa6Mpw99qaRoqWbJ4GdeOqDz9GKMjD4M
 VoLn8iXkZ8Qz83tWLDmOBMjHTYoVBUP9ToszPs+QM867yQErITCKvmbziLDqpKmHRhTSJ8NYLFU
 cwqJxaHqdFhFFbN/LJynSJy/PcltyeFdLRhNQVFGqDkOO0R9q34h4uVkuPVcT8ikUa7uZbS2X+q
 qPhtq7eeU6afzhDYywuIMkCp5nkmuU3Mw6aY9CBDQ09MmHCq
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com

Hi,

This series fixes the system suspend issue reported on both Qcom Glymur based
laptops and Lenovo Thinkpad T16. The MHI driver was preventing the system
suspend by erroring out the suspend callback if the device was busy. But now,
the series tries to drain the in flight uplink transfers and proceeds with the
system suspend upon timeout. During resume, the resume callback will recover
the device if needed.

This series supersedes the series from Len Brown [1], which just ignored the
error returned by the suspend callback. That lets system suspend proceed, but
the failed suspend has already cleared MHI_PCI_DEV_SUSPENDED, so the resume
callback bails out early and never recovers a device that lost power while
suspended.

[1] https://lore.kernel.org/mhi/20261113151940.2922539-1-lenb@kernel.org

Testing
=======

I've tested this series on Glymur CRD. But testing needs to be done on Lenovo
Thinkpad T16. I hope Len can test it on his machine.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
Manivannan Sadhasivam (2):
      bus: mhi: host: Add mhi_pm_suspend_force() API
      bus: mhi: host: pci_generic: Use mhi_pm_suspend_force() for system suspend

 drivers/bus/mhi/host/internal.h    |  3 +++
 drivers/bus/mhi/host/pci_generic.c | 18 +++++++++++++-----
 drivers/bus/mhi/host/pm.c          | 38 ++++++++++++++++++++++++++++++++------
 include/linux/mhi.h                | 14 ++++++++++++++
 4 files changed, 62 insertions(+), 11 deletions(-)
---
base-commit: c1d8ed37bf1b82c83c10a390890609e1165bdca4
change-id: 20261202-mhi-suspend-fix-a80ed1ec0dd9

Best regards,
--  
மணிவண்ணன் சதாசிவம்


