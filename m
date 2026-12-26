Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310235;
	b=cyNbpIvNNekeK2AuodLe1XFk2duFoxgIXrP6+U12niL7MLsxnbfbs9XyiokIBL2eVDST
	 n5vLsRGyIzxnRQysg1t1bOACj7KEQntyrkjh2o4VVHvMCNtAAU2Nsw4Oba3oYOrVxJn7q
	 Tbq5KB/opdEykcXiQxR+thqnHCVYTxh+DvNqkHkyJ+miSnCPwxVzJ1GzF/yz5/1//wMPx
	 4OiKyp7iGbTDzH45PCJqy673Y2kO30Dh2a6/WTr9t8GLd15qV53xosUp0pLyNcbTtCvv8
	 N4vwH3UaAW+XAHF1/5kY5Y11yHL+fckilyAL9mIsHz9HDfc8y6eFqLWdpA+harKjkow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310235;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XZ2iK83hY/9WZjeMHQPWc8sORjhnYBSJWS2eT7Y17LU=;
	b=Frz9NEOu6/5Je+Dna+JuwnLw3IxkNNixAAOL2Axra5vxxGQNAPuLVKb44MJkEx1V7Mdh
	 thIbjjNFuXxD9lTXobgvW7pwV86h7ZSQT94bwRaQT1uYqYb8PH6uo0UKkoHDlnBXBlG/W
	 ZI/rVsOgjWz4q7c7Sw90UvwqhdYk8MFW3CSJ5lNJF8q2jiNn/ixHb2sOfSOMvVLbuUeCg
	 VfSBs+ZcKoGjzvLj9R8pO/vweaH3cvhbE/qMAMzscKxU3wSTLxT7gOiwpHfx2IKNpV/2m
	 c1pSwp7OGMU1Ettf0LAsRbjyjZn76TIKKxQHdueyO2NtJEXznIUxU30IGXBjM+Nqe0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRmrsula;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D893D606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 18:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRmrsula
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310235;
	b=TEZEIcFgPsywTDQ1gTyKekrwgWaBJGLdBUy9tRGHx5TcyPH2i1dlQMfNygI/dLb9Q40I
	 jc14uPzFyC+8H3OdB1MxDWkThvY+fkxPZ29EYbBJpP3YbEFXxX97I068EMijSVfmiBtbO
	 3hDo6krwM4NQD+Zq1CjFrpbTzXcpMjMjrBHieXMb8pSHI9Vwc+25Esjc0DkdcC1198y6k
	 ihdq2QgCkl9X2RDbkHTfXkfTgM9f+fxHA41E+Dh5sPhSkBNHxWCUZdYB8boU83bUYP2Ky
	 Q64dnPWbgZ/qFFO2FdiNiI0UyN51GU+MgTtqEKY3MWVjfXmdXuxALWkbS/fhkUuAsAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310235;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XZ2iK83hY/9WZjeMHQPWc8sORjhnYBSJWS2eT7Y17LU=;
	b=Qze9qIPv29+AwI8HQIB1QyW0/pYFxkRE5QttGxkM+VsbH62BBJhtEy2cIIq+v8tVBtQo
	 5EIsf4pfY416P6ZKFsBR8ohHP1hSTBmQ41cKnvZbbi/ov3vM9MD80d1rvf0Ye+fGqPuRm
	 /ujVpKO2uZl+p4EXxSsMynKbbqFwlkoPtslhOW8g8/hIeGc+uwnfXKo7F8cqIPBtgt4LO
	 A7LsUo4IA71HzxzS9C8yrALpv8ikzSbtgyPmlacMIKOrMBoAeratUa4Tub3ZsFDXUS/ap
	 LD1z+pWJUlOeMiZZSaF3LPiaJoYhSzHaMiaWyELE4hWxxvVpLQSOZlrBWh/z+JxRpSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 26E431F000D9;
	Sat, 26 Dec 2026 18:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310235;
	bh=XZ2iK83hY/9WZjeMHQPWc8sORjhnYBSJWS2eT7Y17LU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HRmrsulajtcTBUYRTx6FcbAs3AS57Dkj0O/mmu3+zrULwfSBeAGmXI1u0F6dOzd1J
	 NkRkuE7Zp5lM3QHPxGhPHJBC9qNhel0CR6LRJAJ4pfa5141aXwZrjKVruw371uMamF
	 y5NlQAJENIRdGVFGzUPBmss+5CFEc1kP0hXUbO1NxfgAzKvPF3U6dBpLQN3zSQml/R
	 Ka2krl23JDoFYLjB00mfYq7EX2FZgnB9bLlxc+B/xY8oZMWaJvkV8ziwnxWvuUiO9X
	 m+Z8DhwJaCRJdhWGiqP52xo8eyCzI2GPmbHJveViXALTWviXjMvvCvuqP2TMs38462
	 QPR5QD+LxmQQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACBB057DF1;
	Sat, 26 Dec 2026 18:37:14 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:37:12 +0800
Subject: [PATCH v2] drm/msm/mdp4: Enable MDP4 clocks in
 mdp4_irq_postinstall()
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
Message-Id: <20261227-lumia-12-mdp4-irq-postinstall-v2-1-b946caa52b64@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFcJMGsC/42OSw6CMBRFt0I69hn7CQZH7sMwaMsDnmkptoVoC
 HsXcAMOT3Jy7l1YwkiY2K1YWMSZEoVhA3EqmO310CFQszETF1FyIa7gJk8auADfjAoovmAMKdO
 QsnYOLCI3leFKccm2xhixpffRf9Q/TpN5os17dDd6SjnEz3Fg5rv379bMgUMlVaPbUioj1b3zm
 tzZBs/qdV2//R6AltwAAAA=
X-Change-ID: 20261227-lumia-12-mdp4-irq-postinstall-cee1b9b14413
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>, 
 dri-devel@lists.freedesktop.org, Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310233; l=2100;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=c5tudxbyny36zCZfPc/vzNfqf3uthw+CgoC8wSAddd8=;
 b=3p372IQvX87f2IPvpzh+GhKirJ4KCVcnYqEzSk3hrYWiYlRqb+BYa1xCyjNoP9GkplsoNg2I4
 eU8LGF/673sCNOnJgwXDt2UJwX4e0Zs4/i8aJGGGiezw3d5OE5IzNwn
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

mdp4_irq_preinstall() and mdp4_irq_uninstall() bracket their MDP4
interrupt register writes with mdp4_enable() and mdp4_disable(), and
mdp5_irq_postinstall() similarly wraps mdp_irq_register() with runtime
PM. However, mdp4_irq_postinstall() calls mdp_irq_register() without
enabling MDP4 clocks, causing mdp4_set_irqmask() to write
REG_MDP4_INTR_CLEAR and REG_MDP4_INTR_ENABLE while MDP4 clocks are off
during msm_irq_install().

Bracket mdp_irq_register() with mdp4_enable() and mdp4_disable() in
mdp4_irq_postinstall().

Tested on Nokia Lumia 1020 (MSM8960 MDP4).

Fixes: c8afe684c95c ("drm/msm: basic KMS driver for snapdragon")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with auditing MDP4
clocked register accesses during IRQ installation and drafting this
patch; verified on real MSM8960 MDP4 hardware (Nokia Lumia 1020 RM-875)
running Linux 6.12 and rebased onto linux-next (next-20261221).
---
Changes in v2:
- Point Fixes tag to c8afe684c95c ("drm/msm: basic KMS driver for
  snapdragon") instead of aa80a4a5190e ("drm/msm: kexec fixes").
- No code changes.
- Link to v1: https://patch.msgid.link/20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com
---
 drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
index ddcdd5e87..35dcc31d2 100644
--- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
+++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
@@ -51,7 +51,9 @@ int mdp4_irq_postinstall(struct msm_kms *kms)
 	error_handler->irqmask = MDP4_IRQ_PRIMARY_INTF_UDERRUN |
 			MDP4_IRQ_EXTERNAL_INTF_UDERRUN;
 
+	mdp4_enable(mdp4_kms);
 	mdp_irq_register(mdp_kms, error_handler);
+	mdp4_disable(mdp4_kms);
 
 	return 0;
 }

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-12-mdp4-irq-postinstall-cee1b9b14413

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


