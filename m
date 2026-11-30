Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997872;
	b=fbF1k70HqBJKNvyo62AU91SOGwI2Pl3wtStPrHe1PvI2grxFfIbfdSjtJgf3wEEemYdn
	 yoteUZhxcg+ni5rnofTMJUjYWnzJln+ri0ilBmDPmW3q8mgIZF5kDo8EOMhOUInV+rKDV
	 S7wwZtRZ79snjWHgOSaFMv6ts4V8bkPsjPWBz1C+QPCwbc1mivOeWxSIyLSZfp1faV8HD
	 XVB1oMjXXNyWLJwpaHiZQfQFjWORLzvNqtHQd8mAfB+2p6nAy8qPU2aX5/2bgLyZhxA42
	 0HM5VoQD9keUIFDFFHYACLBJN4qduEM/3ozc/+FN7QNijPTaB0ZQVdMZzmcxx1SjIIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997872;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ubotYAECrPXAW5F7FqTZWNCQ5BbXmOzonr5PfcsmbAI=;
	b=N2jmO4aoX5XQu3MhcIrahZOpquBDzOlwVPzBSUD0M9CKZF2snKuaXV49FHFwtZuvyqmQ
	 fXLq54eOBvD4DSBO5F9jaaNNm0fAvjga2kU0Xxh2mhatd13M85QAb3Q47FmBxyijHyHCL
	 vWWTO4rzGLe8sKN/GOZMyx8NMKllFomh/7NyZVGt1x2h4K25ku488boTpEAZGzKjlKwXj
	 DWp5H8qgqlIsFr/QyH0rjTHw/3GedUiL3YJexTguH6UT96H3skOyNXYy7rvEzvLsHhjJA
	 wRuwQw7V9pJP8ZGA3gQViXST7+BGDwHTWLkIzw/1CeuL0A/OLXXrk7dyhpiBYJPTKKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFbNAVlf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6BC606A32E
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFbNAVlf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997872;
	b=WkZ/HRW6MlByzwJsGLP0fu1K56WZDeSMhTyIt9BJCQPAw0hQo0I+bUo1uA0HZPio9roD
	 ox2aLKjqJe4sdJTgWFZzo+E9lz4RlKv6ARiesg/aNG6K4UqiK2qTVRL68BGi2JPd4sVP5
	 8h5PC2Hrm6k5Szn9WaQzP8fxypdzMwZqdNNW3wLxhd2asYsWXA66IdabYmov2mzv+yzKY
	 lzWBqw3jT1rNNXsh3O/kzrz6ldd4hkzYETv66XA2OjjEftmLLY/JZP/BJ3e2qpUnErZch
	 uzmmTwPMPz1noLPWkZy4mGPMgnCDr8Ns9I99hbKMzieE8Z12+UcS8cauawlCilQiCpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997872;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ubotYAECrPXAW5F7FqTZWNCQ5BbXmOzonr5PfcsmbAI=;
	b=sGkf+jt+Tl30m4+CANmUHMKhhP9emE7P7ulWL/PMA5eherYW+OrFK7wcsdcXX1nrsA+5
	 rFUmE5WnY23O4eEmqov6Q9gpyoiD8JzA2vVbpiqLHX490PnzQH2NXiC5VtzU/akm25Vm0
	 F7jAY2wSiL+4Md0c/hI/TeYcXsn1hXd//vt8H6NAzx4Q6sQvmSCcIpXuS2xyfbNJCnM0z
	 M+emQSm82LGkxv/FPM/HIoGaHoQOnSQsSrQAMQSs1p4OmOqk9vbDe1jQOU2nwGz9GKuN1
	 7bezGlK1HPPO6nfCu1G20r0ANCjHmcfEMBwUanSgMLZxZEzDD3b/zRjh2+33aosYlmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 879FA1F0089F;
	Mon, 30 Nov 2026 00:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997872;
	bh=ubotYAECrPXAW5F7FqTZWNCQ5BbXmOzonr5PfcsmbAI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jFbNAVlfjQ/pu9Mn5JOAXwT5FT9GqrQ+ttnA84Sengk5p1p8jGVIvrU9D2P/aP74q
	 l+ymyRxtM9tykXKW8M+RZ3yg5MqyY/8Pu0qZVAmhqlaQMRX2TW7txNyxxMCgiFbUT3
	 awqbXgAj9ynH7Mq0IzPttl4WfDB78YncP6QSVbVnpHdOYU1l6umIWyQKVn/nev/Oyc
	 218DrdoRbY0Li6TNI6SW/b5J6Q5ng3oD90z1BmcQklnoMh4LCJ2AYu9FtI1qhBEqLf
	 tOL3syDX2iKm+OUxwVOfKupf+xf60FOavAm/g4YZ0wcPb7WtTU4OvT9OH5FYdhqjIe
	 LU3HqngiHw0Ew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D7A84E611;
	Mon, 30 Nov 2026 00:17:46 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Mon, 30 Nov 2026 00:14:01 +0000
Subject: [PATCH 6.1.y v2 1/2] llist: add interface to check if a node is on
 a list.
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
Message-Id: <20261130-nvme-r2t-61v2-v2-1-bcb5d92ced96@certik.com>
References: <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>
In-Reply-To: <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>
To: stable@vger.kernel.org
Cc: Hannes Reinecke <hare@kernel.org>, Sagi Grimberg <sagi@grimberg.me>, 
 Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>, 
 Jens Axboe <axboe@fb.com>, linux-nvme@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795997640; l=3146;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=x7luX9b2eedqZm4De1ueAD72DOiO0GlcftZzS+J8eV4=;
 b=ST3hOs7PER9/4q6cNqxdalmnyNVscVjErpidJWf0wfZ5EM69to2yB26be5xbo54U8I29Qdi6n
 xB0BV4JEX+HDjpeJ2+gOlboaMutvChEvSIrgWL+9SecwDDz0sSGJvIL
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: NeilBrown <neilb@suse.de>

commit d6b3358a2813bb14791259a2227d9af1e7019ca0 upstream.

With list.h lists, it is easy to test if a node is on a list, providing
it was initialised and that it is removed with list_del_init().

This patch provides similar functionality for llist.h lists.

 init_llist_node()
marks a node as being not-on-any-list be setting the ->next pointer to
the node itself.
 llist_on_list()
tests if the node is on any list.
 llist_del_first_init()
remove the first element from a llist, and marks it as being off-list.

Signed-off-by: NeilBrown <neilb@suse.de>
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry-pick of the llist helper the next patch relies on.
6.6.y carries it as 604cf76a6a7e.

Tested on 6.1.193: W=1 build of lib/llist.o on base and patched,
no warnings; the patched kernel boots under KVM.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 include/linux/llist.h | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 85bda2d02d65..dcb91e3bac1c 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -73,6 +73,33 @@ static inline void init_llist_head(struct llist_head *list)
 	list->first = NULL;
 }
 
+/**
+ * init_llist_node - initialize lock-less list node
+ * @node:	the node to be initialised
+ *
+ * In cases where there is a need to test if a node is on
+ * a list or not, this initialises the node to clearly
+ * not be on any list.
+ */
+static inline void init_llist_node(struct llist_node *node)
+{
+	node->next = node;
+}
+
+/**
+ * llist_on_list - test if a lock-list list node is on a list
+ * @node:	the node to test
+ *
+ * When a node is on a list the ->next pointer will be NULL or
+ * some other node.  It can never point to itself.  We use that
+ * in init_llist_node() to record that a node is not on any list,
+ * and here to test whether it is on any list.
+ */
+static inline bool llist_on_list(const struct llist_node *node)
+{
+	return node->next != node;
+}
+
 /**
  * llist_entry - get the struct of this entry
  * @ptr:	the &struct llist_node pointer.
@@ -249,6 +276,21 @@ static inline struct llist_node *__llist_del_all(struct llist_head *head)
 
 extern struct llist_node *llist_del_first(struct llist_head *head);
 
+/**
+ * llist_del_first_init - delete first entry from lock-list and mark is as being off-list
+ * @head:	the head of lock-less list to delete from.
+ *
+ * This behave the same as llist_del_first() except that llist_init_node() is called
+ * on the returned node so that llist_on_list() will report false for the node.
+ */
+static inline struct llist_node *llist_del_first_init(struct llist_head *head)
+{
+	struct llist_node *n = llist_del_first(head);
+
+	if (n)
+		init_llist_node(n);
+	return n;
+}
 struct llist_node *llist_reverse_order(struct llist_node *head);
 
 #endif /* LLIST_H */

-- 
2.43.0


