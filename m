Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313075;
	b=b3yL7ch+gFqZTK+K6840W9bI8gSrExEZQgYIyMY0E+n4XzGK121N444Q0AhkZ9OmubUt
	 8KluBriaXXTL6vAHmJXqeu5NR6QH1gxJPEJ+62lWBAfs9CLUgeW8/fDOnJg6ktHcSt3EL
	 IDcSCUra9PORh5kQRCKAmbgVf1Cxp+ozOZah2LRGBuHgqQ2XFc8wxn8fkbdX9f5wqP7Pi
	 VSs3XBAnpyviygORIIVYWgy+Z/1Fn+gOiGMuJmnQJsKabu3km/o2LuRIOv7mvQxpJ1HL9
	 sXNInC92T5yVaFuj68ZeU5o54aXgvmOcqd4W1ZXnRVfQqejCtQbz3q0SO1F/fO4OzNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313075;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=qaYc3C9QGwcTd7LCceNvf2jJ2ytyrSrkheuMnjnVFbE=;
	b=100TOF491ZKzWammYF1EKM/g5kzG8TkUF7uAZjTJlEMSkgXM4ZB0IuQNc8RkGwCDtHn+
	 /lxB7uhiBvcOl+f2ZSL9b9VeM8zAaBlalE+6memvCfuneLG7AVBawZI2a1ndw5dEhEG1r
	 bzAs4OzTFITGZwBO3vrcLMeOY6daFMjjnKjZL5k31WoZ4D4zfc+1FPYQBA8gDhAPfflHK
	 i8DQVRO7Aj1LP02rjdSg8qppP8ce7aSCOLZzkmvhnyxEj0p25URJDziQi3WWCOrD2bqMH
	 4gPpE7OfmQ9xzK2+cViN/OdqADrNqcJd9rqtmfb+HRm67kEyoPn+awPjd7CfLUIweQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=dT0VRZbK;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47328606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 15:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47328606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=dT0VRZbK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796313034;
	bh=qaYc3C9QGwcTd7LCceNvf2jJ2ytyrSrkheuMnjnVFbE=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=dT0VRZbKckSyzGGFLBV46ZdKVbmP+PCHbWKG3l0yeBN4oRLSWIK5HsWqSKecgwrzs
	 9I02dclFKpztYj2QhXfbS5I4v/s5rncWI33QmEc7pDXjwTinmP45LuGterafrG84RY
	 tmy0FF8G5XtGeN31HAbSZF2ymoTrLECMCpj9/2KY=
X-QQ-mid: esmtpgz14t1796313010t9a1e610f
X-QQ-Originating-IP: OH6nFnEfcnlSf/cStLAfDaC5hKqmdbqKTGuqk9feM7s=
Received: from localhost.localdomain ( [61.183.83.60])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 03 Dec 2026 23:49:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 6997028507078087627
EX-QQ-RecipientCnt: 9
From: Wentao Guan <guanwentao@uniontech.com>
To: sashal@kernel.org
Cc: gregkh@linuxfoundation.org,
	stable@vger.kernel.org,
	davydov-max@yandex-team.ru,
	wutengda2@huawei.com,
	Jiri Olsa <jolsa@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Wentao Guan <guanwentao@uniontech.com>
Subject: [PATCH 6.6.y 1/2] bpf: Add link_info support for uprobe multi link
Date: Thu,  3 Dec 2026 23:49:46 +0800
Message-ID: <BE8759F583DA1441+20261203154947.2425177-2-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: Nr5N425iK0yrJsPTpCt+FUMixKMyFbn5fP7XDuiXKPgAbcSvwduAWTx1
	P/KScO9Z5QjQ4sypyByIZCufcVeY+PV+uKRgyRdqAEe9vg57IWyTr7yLoNtldPJ7JYNEDJX
	HEEBMOmWq4R338Mudrk3KI77OmdFitMbblNfNQPFwyzRCljRIo+bebZ6q4kTtEhOYvPYAwc
	W7GnGhkddJsC3vwbrWu+Luimjfog09ukkp0tzjRjo/xOZMNATJr+WDNZ77W+JWH1pL2iqNR
	avqYQ/CqLZgcWXD8cu4IDejAKMsuXJFVEYibCo2SIvrGCU37uf3+3Z+hFTyrTkQeajqV3qA
	1Kzfg1sYOsyn2bLayOtl4sbLxPlstTks74pbAXZPC0CJPVn6IQ5ONmAH9xRb5LLEHGUXjvu
	iE6AivEnZhAh2EUsXBlxXWncZBHgCS9/lAlbj0ipMgzNzZc7KlldMHBaOdGZ1g2YeCpHbDN
	bhED0KlTleKZ7NfPezCY1ZRlCzj6hQMNN8rYo3U9o8Im4Q2lNJYVbRF3t9fneNFbNw7ejTG
	B4EUpXmXXqX30parU/yQ1Qm7LG0HJrCSeCNGPXLn4fF4fEVvyO52wUu2w4iVi5iP6KVdI07
	3RPGbS8nUAj00BNKEYbKUAFo860OcNjNR4pYwm0UPdC07WJWOLRAZa/Z9jpLfu+9o0Y33HX
	Kuxo1kAfgyoSEs6eGrj9DJPZ5AeINiANcBNxtS1ZJtuI2YFK58py0ZnUKkCZdlcw9BMa998
	ey5qAO9a0p3sJV03yz7XIHU5eoqMfPzMsJsdkKtT2pgpYadROABuLLHBoQzYFDVuw9dTa+/
	htPA1ELF2ZVKtGMv1J+B1yqiBFmLA9E7UKs4tJdrcLKxiyrod/P5rXHEgsRJSk1UEOo6x8j
	hPhkXuwdYxQE6hYxYc7YkUgCHjEF4di/dHq9ONBb7O1vAg8+eirGlOnpC1iOLv2YQ3nwXvT
	itDTRBfsK1gyKiY6U5qE/7jhQ94m/9sZpvAXhQedQq8dlZ7ZLBbi62Ie9oiC1TUlrJJy6q9
	fHo0mr14zL0U7Gfb+/HZYngfEp0p4SYmVh/mmjUjEC3kBeLAYoQOUnD6ki1O1fANj63JZ+r
	mhuOt+UefM+
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

From: Jiri Olsa <jolsa@kernel.org>

Adding support to get uprobe_link details through bpf_link_info
interface.

Adding new struct uprobe_multi to struct bpf_link_info to carry
the uprobe_multi link details.

The uprobe_multi.count is passed from user space to denote size
of array fields (offsets/ref_ctr_offsets/cookies). The actual
array size is stored back to uprobe_multi.count (allowing user
to find out the actual array size) and array fields are populated
up to the user passed size.

All the non-array fields (path/count/flags/pid) are always set.

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Acked-by: Yonghong Song <yonghong.song@linux.dev>
Link: https://lore.kernel.org/bpf/20231125193130.834322-4-jolsa@kernel.org
Conflicts:
	kernel/trace/bpf_trace.c
	include/uapi/linux/bpf.h
	tools/include/uapi/linux/bpf.h
Closes: https://lore.kernel.org/all/1e035d4c-3eb0-402c-afaf-ff0affb9a5e6@yandex-team.ru/
[6.6.y uses .dealloc_deferred for bpf_uprobe_multi_link_lops
instead of the .dealloc callback used by the original mainline
patch. 6.6.y also lacks the upstream __u64 missed field in
struct bpf_link_info.kprobe_multi, so the uprobe_multi member is
added after the 6.6 kprobe_multi layout.]
(cherry picked from commit e56fdbfb06e26a7066b070967badef4148528df2)
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
---
 include/uapi/linux/bpf.h       | 10 +++++
 kernel/trace/bpf_trace.c       | 72 ++++++++++++++++++++++++++++++++++
 tools/include/uapi/linux/bpf.h | 10 +++++
 3 files changed, 92 insertions(+)

diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 7f630da218b67..c62b9a342cd97 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -6554,6 +6554,16 @@ struct bpf_link_info {
 			__u32 count; /* in/out: kprobe_multi function count */
 			__u32 flags;
 		} kprobe_multi;
+		struct {
+			__aligned_u64 path;
+			__aligned_u64 offsets;
+			__aligned_u64 ref_ctr_offsets;
+			__aligned_u64 cookies;
+			__u32 path_size; /* in/out: real path size on success, including zero byte */
+			__u32 count; /* in/out: uprobe_multi offsets/ref_ctr_offsets/cookies count */
+			__u32 flags;
+			__u32 pid;
+		} uprobe_multi;
 		struct {
 			__u32 type; /* enum bpf_perf_event_type */
 			__u32 :32;
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 25476caab954f..7f2a67698c95b 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3076,6 +3076,7 @@ struct bpf_uprobe_multi_link {
 	struct path path;
 	struct bpf_link link;
 	u32 cnt;
+	u32 flags;
 	struct bpf_uprobe *uprobes;
 	struct task_struct *task;
 };
@@ -3117,9 +3118,79 @@ static void bpf_uprobe_multi_link_dealloc(struct bpf_link *link)
 	kfree(umulti_link);
 }
 
+static int bpf_uprobe_multi_link_fill_link_info(const struct bpf_link *link,
+						struct bpf_link_info *info)
+{
+	u64 __user *uref_ctr_offsets = u64_to_user_ptr(info->uprobe_multi.ref_ctr_offsets);
+	u64 __user *ucookies = u64_to_user_ptr(info->uprobe_multi.cookies);
+	u64 __user *uoffsets = u64_to_user_ptr(info->uprobe_multi.offsets);
+	u64 __user *upath = u64_to_user_ptr(info->uprobe_multi.path);
+	u32 upath_size = info->uprobe_multi.path_size;
+	struct bpf_uprobe_multi_link *umulti_link;
+	u32 ucount = info->uprobe_multi.count;
+	int err = 0, i;
+	long left;
+
+	if (!upath ^ !upath_size)
+		return -EINVAL;
+
+	if ((uoffsets || uref_ctr_offsets || ucookies) && !ucount)
+		return -EINVAL;
+
+	umulti_link = container_of(link, struct bpf_uprobe_multi_link, link);
+	info->uprobe_multi.count = umulti_link->cnt;
+	info->uprobe_multi.flags = umulti_link->flags;
+	info->uprobe_multi.pid = umulti_link->task ?
+				 task_pid_nr_ns(umulti_link->task, task_active_pid_ns(current)) : 0;
+
+	if (upath) {
+		char *p, *buf;
+
+		upath_size = min_t(u32, upath_size, PATH_MAX);
+
+		buf = kmalloc(upath_size, GFP_KERNEL);
+		if (!buf)
+			return -ENOMEM;
+		p = d_path(&umulti_link->path, buf, upath_size);
+		if (IS_ERR(p)) {
+			kfree(buf);
+			return PTR_ERR(p);
+		}
+		upath_size = buf + upath_size - p;
+		left = copy_to_user(upath, p, upath_size);
+		kfree(buf);
+		if (left)
+			return -EFAULT;
+		info->uprobe_multi.path_size = upath_size;
+	}
+
+	if (!uoffsets && !ucookies && !uref_ctr_offsets)
+		return 0;
+
+	if (ucount < umulti_link->cnt)
+		err = -ENOSPC;
+	else
+		ucount = umulti_link->cnt;
+
+	for (i = 0; i < ucount; i++) {
+		if (uoffsets &&
+		    put_user(umulti_link->uprobes[i].offset, uoffsets + i))
+			return -EFAULT;
+		if (uref_ctr_offsets &&
+		    put_user(umulti_link->uprobes[i].ref_ctr_offset, uref_ctr_offsets + i))
+			return -EFAULT;
+		if (ucookies &&
+		    put_user(umulti_link->uprobes[i].cookie, ucookies + i))
+			return -EFAULT;
+	}
+
+	return err;
+}
+
 static const struct bpf_link_ops bpf_uprobe_multi_link_lops = {
 	.release = bpf_uprobe_multi_link_release,
 	.dealloc_deferred = bpf_uprobe_multi_link_dealloc,
+	.fill_link_info = bpf_uprobe_multi_link_fill_link_info,
 };
 
 static int uprobe_prog_run(struct bpf_uprobe *uprobe,
@@ -3320,6 +3391,7 @@ int bpf_uprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *pr
 	link->uprobes = uprobes;
 	link->path = path;
 	link->task = task;
+	link->flags = flags;
 
 	bpf_link_init(&link->link, BPF_LINK_TYPE_UPROBE_MULTI,
 		      &bpf_uprobe_multi_link_lops, prog);
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index afb6aeaa8e855..0b70d5a76857e 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -6557,6 +6557,16 @@ struct bpf_link_info {
 			__u32 count; /* in/out: kprobe_multi function count */
 			__u32 flags;
 		} kprobe_multi;
+		struct {
+			__aligned_u64 path;
+			__aligned_u64 offsets;
+			__aligned_u64 ref_ctr_offsets;
+			__aligned_u64 cookies;
+			__u32 path_size; /* in/out: real path size on success, including zero byte */
+			__u32 count; /* in/out: uprobe_multi offsets/ref_ctr_offsets/cookies count */
+			__u32 flags;
+			__u32 pid;
+		} uprobe_multi;
 		struct {
 			__u32 type; /* enum bpf_perf_event_type */
 			__u32 :32;
-- 
2.47.3

