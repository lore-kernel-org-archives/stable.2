Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797205581;
	b=RBbnYbkiNDkjrlKJiIxMpcBF3e4WJzTAH6DywmXirTQOxVNt2bxEJcbISxWz4Gk1e4QY
	 1HQonLqC6Q1gWtfz1dCiWMwJtPYFduo7cW08/0j4ie5NOVw2V1qTyLvqbukCFhmKKRYb7
	 EmSShvmTkNpr5Ehowf5Yn1/6RLRttZ+qS3Lw4GpP7voG/zxCXLPMJPVrU1a5yElNHTJRb
	 SvdBRf1cNdcjj4t7Gi0MRDVhOjErB6DH5JWNYSXwUcCfvYwQPd2DasVGluSCKz6rOKnum
	 FrhiNY894nNvwD78HUOs7eQvu4Rs2ARt76wwutZe9d8wnlb9DfOV2SZnw/9vHGbJqfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205581;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=CwQVsLjTHOOUIw3KBdjtw6MGOCJW9uBOsw261igunnQ=;
	b=4dq7wgQigEHulilZUNHSfQkfv8Pbt9c13BIcBP2zB5PIRv162fC7Gr2lIHYBagAfkMX8
	 hzchO2wuOUukSkPD4daYt8/WBo+JxWQsw1ApdjSxCtRzJR7ibAQ1Y8/OrvhOShQJ3TGP8
	 kd9uWw6mx0MjAwF3gvi8vV55RSmHF6r6qyvIflI5fBNcpnZp1ft02qGxeq+QNBH4NSfM5
	 qPbryacS6n6PCbXtBr/xtW5Wv3n9ikkonTOMI1zV+WtaoHAiDdjcYkm/FqMNyqnnaSCGZ
	 KUOoKvRe+o1GDwHlbpjjhCd8iGSYlnGja1s8rgkYBUQXyJOfajAz56stcy9dflGoSyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnIboFJh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FEF606A31D;
	Sun, 13 Dec 2026 23:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnIboFJh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797205581;
	b=LC2/A2jiT7ZI9AElSQjmnb+brT9DI02h8S3u3VsfANRZ94FQ1ZGfqqwNqhhrrvd32nKu
	 IQfS1SxQ17+ysdEuw+vCjgoFf+zbmhJ1RZ1MDU4q9Rl/uClRqClKVnBo5uZpJW1eUoPUK
	 gCz1Buppiq6gG8zELxVB3ofbReV8vI437u7haxBFgoCs9VeDvOot6BPFZKZeC040Qsiwo
	 hwhiG1stpjTa01Xsg4WKBiHOK7SVlv6bjUMlf177nOUaHwG3Fk6hy7n44vA8+FP+DsNKL
	 +j+ShimLfRb6DflUulqwM+10RJzXrSX77/0L50zbX2yx1NEJgzi/dMO3wBbJMoL2Rrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797205581;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CwQVsLjTHOOUIw3KBdjtw6MGOCJW9uBOsw261igunnQ=;
	b=2KZfbZNIzQYQitCG3Xpe1D7JX1AJDSbLzUDwboS3o+U4ouH8PMMT1VZr9hrbLRkKdtzL
	 v+oeEDxN9d1eIiURfHsjLmJhWYmgzbjhJVxuAv85wz9M7nTfa5vokJxAtdMR7J640bdPq
	 Xb78EbupiWczxpSaS6/SgjmXaIwgIbkOcxawM0YawldTAT3qsWM0wmYnJuKJkMKcY4J0A
	 68V91CpoFzz8gXqE8lP1Ip1ZFhkPgDozzI5pjLlvfWGSLHX3R1ROvE11aknSzvziNUYbq
	 im8zACJPMYpzIA8XIsd1lU0XxIQrFPUzCQ9lKQi6jFTvp7yE2ArmWrQuudlbnlUr/9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 89B7A1F00936;
	Sun, 13 Dec 2026 23:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205581;
	bh=CwQVsLjTHOOUIw3KBdjtw6MGOCJW9uBOsw261igunnQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PnIboFJhSjbgARPNuYTBofA7XEgQYY1Y088QgThOzWM38TPcoPeLmbzt/iz/VmRFK
	 7WWoW3fmxQaPCF/+LQaZ6SNd9Hq1scE5qijc0vB/xxedDkrMeGAWERf8of7JS7Wby0
	 iyPHp1qVfilSL/GwO0L64/Gs+ess+cCK19u+ih8ZE9557Aa8YK6R1XfzmAT1M1CMcu
	 g2pqY60KhIpD083qgT99mDueQB8DQbIo2htVPREognOUNvo43mzHE69E9mYo0796A6
	 lKoDLNuWQmpSQsZLh66JzL3gaVTmdxZLWo16C1MYiay0usK6pClrAq3/925vL/1A2n
	 qU5PZiMuBn/uA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1938853785;
	Sun, 13 Dec 2026 23:46:20 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 13 Dec 2026 23:44:24 +0000
Subject: [PATCH 6.1.y] net/mlx5e: Avoid WARN_ON when configuring MQPRIO
 with HTB offload enabled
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-mlx5mqprio-61-v1-1-935496393079@certik.com>
X-B4-Tracking: v=1; b=H4sIANctH2sC/1WNzQ7CIBCEX6XZs1uFBmJ8FeOBn9ViWqhsNTVN3
 13Qk8f5MvPNCkw5EMOpWSHTK3BIsQSxa8D1Jt4Igy8Z5EFqIUWH47Co8THlkFALVE51Xkl7VKS
 hbKZM17B8fWfQrWjfcPlhfto7ubm6atEaJrTZRNdXxBT9nNKAle//PmDbPhi6JL+mAAAA
X-Change-ID: 20261213-mlx5mqprio-61-5c53d52b85e6
To: stable@vger.kernel.org
Cc: cjubran@nvidia.com, tariqt@nvidia.com, pabeni@redhat.com, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797205463; l=3682;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=RNQ/sTUcEWPDc/1VMWDQCdPLG6IdG2DA+iRVjLXXgnA=;
 b=qqGCjjQNorjZPu9CtgZPlqB0WzwEU8r/u2ctobdK2KANyS9jGm9JnCbbpZRagfKo7quaBeWDB
 4meaBdGwFG1D8EZbjWBLpNVtbGoZCev0bJaeuI01EwQOsF5stO9fhey
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Carolina Jubran <cjubran@nvidia.com>

commit 689805dcc474c2accb5cffbbcea1c06ee4a54570 upstream.

When attempting to enable MQPRIO while HTB offload is already
configured, the driver currently returns `-EINVAL` and triggers a
`WARN_ON`, leading to an unnecessary call trace.

Update the code to handle this case more gracefully by returning
`-EOPNOTSUPP` instead, while also providing a helpful user message.

Signed-off-by: Carolina Jubran <cjubran@nvidia.com>
Reviewed-by: Yael Chemla <ychemla@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Kalesh AP <kalesh-anakkur.purayil@broadcom.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ adapted to 6.1.y: pass extack from mqprio_init through the offload ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1.y has no extack in struct tc_mqprio_qopt_offload, so this carries
the mqprio half of c54876cd5961 ("net/sched: pass netlink extack to
mqprio and taprio offload"): the new field and its init in
mqprio_init(). The mlx5 hunk is the upstream diff. 6.6.y took the fix
as 090c0ba179ea.

Tested on v6.1.194: allmodconfig W=1 builds of en_main.o and
sch_mqprio.o, base vs patched, no new warnings. x86 QEMU/KVM guests on
both kernels passed 17 software mqprio and htb qdisc cases. There was
no mlx5 hardware, so the HTB conflict path itself was not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 7 +++++--
 include/net/pkt_cls.h                             | 1 +
 net/sched/sch_mqprio.c                            | 5 ++++-
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index fb126c7e40c56..9bedad2cf4900 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -3539,8 +3539,11 @@ static int mlx5e_setup_tc_mqprio(struct mlx5e_priv *priv,
 	/* MQPRIO is another toplevel qdisc that can't be attached
 	 * simultaneously with the offloaded HTB.
 	 */
-	if (WARN_ON(mlx5e_selq_is_htb_enabled(&priv->selq)))
-		return -EINVAL;
+	if (mlx5e_selq_is_htb_enabled(&priv->selq)) {
+		NL_SET_ERR_MSG_MOD(mqprio->extack,
+				   "MQPRIO cannot be configured when HTB offload is enabled.");
+		return -EOPNOTSUPP;
+	}
 
 	switch (mqprio->mode) {
 	case TC_MQPRIO_MODE_DCB:
diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
index 7ab833b41d05f..cda1cb775e2a5 100644
--- a/include/net/pkt_cls.h
+++ b/include/net/pkt_cls.h
@@ -834,6 +834,7 @@ struct tc_cls_bpf_offload {
 struct tc_mqprio_qopt_offload {
 	/* struct tc_mqprio_qopt must always be the first element */
 	struct tc_mqprio_qopt qopt;
+	struct netlink_ext_ack *extack;
 	u16 mode;
 	u16 shaper;
 	u32 flags;
diff --git a/net/sched/sch_mqprio.c b/net/sched/sch_mqprio.c
index b99e0fe0229cf..97be58109027b 100644
--- a/net/sched/sch_mqprio.c
+++ b/net/sched/sch_mqprio.c
@@ -283,7 +283,10 @@ static int mqprio_init(struct Qdisc *sch, struct nlattr *opt,
 	 * supplied and verified mapping
 	 */
 	if (qopt->hw) {
-		struct tc_mqprio_qopt_offload mqprio = {.qopt = *qopt};
+		struct tc_mqprio_qopt_offload mqprio = {
+			.qopt = *qopt,
+			.extack = extack,
+		};
 
 		switch (priv->mode) {
 		case TC_MQPRIO_MODE_DCB:

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261213-mlx5mqprio-61-5c53d52b85e6

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


