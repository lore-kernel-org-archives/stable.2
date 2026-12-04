Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353018;
	b=HdKp8qYUTqXRRSxs+p2HgM/DK8Wf1IB7hAFUAlhDszIylzdS97pBJOMoz0G0YJNgvsjR
	 feoVi/El7DH5GNeAJM23m7nupIEZDHE13NJphlVH88k03CIQfLE60vj9T+2GQ30yOx6fS
	 QEOkFRfR59XitUPD4vetYac6wYbQEAXm4MOwB26UvToot5eQTDskawmqIdwUTEXStDwdD
	 lO981V+TR8pwTUzMffNuyR5IV0kQoVhXm7rWTvLkGJZU6z0CLiFPlEU6UClBROgOKoRFX
	 JE0udtyGnESsgMRxDCNzSyKWhxX4nWQOWFf91/csuMumVX0UpLqbONXWZQQZ+wLnbgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353018;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=im7oOGT9sElx3xX6XPkCZ+/0BpbFy83KZ9TuDg+eWDM=;
	b=ZEfdWiW21Fe2NE1yQsVlD6tAi4IuWBiyUUCs58AobugqjkUk2J5fdAcFZPToQXdUYYyn
	 LFExDEjsKeuwp+jxKlaXIeMeMXAGFK4OkhqB268UKvwX/6iiaWxcx0M2D+PbxLMhwxyFw
	 hPvY6zfjKnHdRHDmrA1cnvv1eTXLKZqzM/rE58YDYkshEQSHPgdDR2aiRkF9Dt4bdF0ln
	 zzpgYcBTMhQ9OQULns0r8/ytj1IUcVDXmLcsfE8yT0Wrxh2jd7WuvJSUtAN6GwpcvbX1u
	 WT9dZw7iaxEnP3mIF0F7Em7Wl3Y6m2gKFHtPre1p408apbXziIb4VU+eqw0TLlNeJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=I45PVYUG;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0342B606A322;
	Fri,  4 Dec 2026 02:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0342B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=I45PVYUG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796353005; bh=im7oOGT9sElx3xX6XPkCZ+/0BpbFy83KZ9TuDg+eWDM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I45PVYUGTwl3OFOiNhDEXk2Qi/2EEkA7645OdK++YF0WnjqP90HIrcB8inwSAnO2N
	 wmnfcW8C4zR6Tdv5DvKkz1s/ugWMk+1zfuHItOjuvOPJgXk1CPVdS6C+Meewpx75UA
	 fJ9pcvNW6YY6V9GEXQVXN6zT0TaWmTdtOrE5ZoLA=
Received: from archlinux.localdomain ([2409:892b:6702:9cef:e5db:2bdb:aa25:5a00])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id E2A1AAED; Fri, 04 Dec 2026 10:56:42 +0800
X-QQ-mid: xmsmtpt1796353003ty8c4orsx
Message-ID: <tencent_5C7E208CED5F5B5205B8CBB14C4DD113F805@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLgVnKCHPq4TK1XmWIswS/g33WCrNhtMI5K0F7FM9CNso162vg1Q
	 /2k4cb9GdqO1y5XmAsHkFllCo/5rsg5/VUxwUNbgsirUe7lnh/wgvmBGiuyNduAqtaBgR0XoLReI
	 /+DK67KBkqIklO+nGHxcsDKqtBCC6tKQYRTYHxVDI+0e/4QMNs0GRC1i8ptlszNKNTABQvCk/W/p
	 VQVA5KMXWj2stKdQlo24T8SVCORqRLVXU1tXHQcADP0n5hab1Pn31ZiYe6J7GsTCw4dIAcd6qQkZ
	 cxZZ0qXRu3tYjmf+AUQyoxoNQHFCDMervmwLIMz4Sr20WeegRLzo9MTmnE9KueFnx50APGQXskZi
	 mhq04Fj3IKw8E/kXSHE4k8T1jM/TNBltKbDLAHOtjB+5vszafZyAayQLEJZuleKUHHj+UW0UXk9T
	 jkQhE3QrG1NQRGO/Jf1v9CW6nQ71QIKmxI9rnZ/P8j8Hh8SmlzLfIYbOZKORqN+lceX1YRS1qEzf
	 o9r4Ghn33NJNJDZvzF2RkKxqR7dEV7VbQPb6IUcquy+Q6nsJvrIVckTiFdBwF6drzP78r/luWw48
	 w1vqmnQhJvzPlMpj77HSTuBjiDhUpwHx77P6JmQI827kDhnrBQZA08nlhLrovKhE49KzoSQ0qQWk
	 ItjrmnmbL6jdoGfYAMiNPWGWlq82LwHTe65r6Q1Vnqfwfk7GgJJG0hQAqF4oYhmfjp3Zl/qsYV4g
	 3tPmII5/AxuaoLx0r3bh5Gr1gTn23nmgQz+4PXlohZN2ylPjr11HosKDV3o/803ZOKqVb/B686Om
	 7wLTOT15jL/64qmVYXd4twLZK8UpHjL1Swt5KUzW0lSjJogZdL4YzGMFDkfCSCZt9j/CvekzsHy8
	 t0YLPimoixbCpoo605bjeMs4Xe0rZrWVEhbAtZAn1PQLEeXndOA2ShQ0LeNl6+CiXKjsfqQLaSNk
	 6HfQ+dT/HDbZNUBxybZa+TszN8MRrXIMUuSVyhV9ddCd9AxLq9VH1XdpFrEVvVhTKICxHfgtNnKz
	 eBbHMzlfO2pQ7muLPoOXN9yt3VK7W+GfvbzambB/UBkDVxW+Yi
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Miao Tianzhong <3514767322@qq.com>
To: brendan.higgins@linux.dev,
	david@davidgow.net
Cc: raemoar63@gmail.com,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	Miao Tianzhong <3514767322@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] kunit: fix filter attribute list parsing with a trailing comma
Date: Fri,  4 Dec 2026 10:57:20 +0800
X-OQ-MSGID: <de7ac4ca5f5ae975289c753abcf2f834cf1003fc.1796351229.git.3514767322@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796351229.git.3514767322@qq.com>
References: <cover.1796351229.git.3514767322@qq.com>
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

kunit.filter_attr= takes a comma separated list of attribute filters.
When the list ends with a comma (e.g. "kunit.filter_attr=speed=slow,")
kunit_get_filter_count() counts the empty trailing segment as an extra
filter, and kunit_next_attr_filter() then leaves the cursor pointing at
the beginning of the string instead of terminating the list, so the same
filter is parsed and applied twice.

Only count segments that contain a filter, and terminate the list in
kunit_next_attr_filter() when nothing but whitespace follows the last
comma.

Fixes: 529534e8cba3 ("kunit: Add ability to filter attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 lib/kunit/attributes.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/lib/kunit/attributes.c b/lib/kunit/attributes.c
index 6d7a53af94a9..9d368a2844d8 100644
--- a/lib/kunit/attributes.c
+++ b/lib/kunit/attributes.c
@@ -319,17 +319,21 @@ void kunit_print_attr(void *test_or_suite, bool is_test, unsigned int test_level
 
 int kunit_get_filter_count(char *input)
 {
-	int i, comma_index = 0, count = 0;
+	int i, count = 0;
+	bool has_content = false;
 
 	for (i = 0; input[i]; i++) {
 		if (input[i] == ',') {
-			if ((i - comma_index) > 1)
+			if (has_content)
 				count++;
-			comma_index = i;
+			has_content = false;
+		} else if (input[i] != ' ') {
+			has_content = true;
 		}
 	}
-	if ((i - comma_index) > 0)
+	if (has_content)
 		count++;
+
 	return count;
 }
 
@@ -383,7 +387,14 @@ struct kunit_attr_filter kunit_next_attr_filter(char **filters, int *err)
 	if (comma_index > 0) {
 		input[comma_index] = '\0';
 		filter.input = input + op_index;
-		input = input + new_start_index;
+		/*
+		 * Nothing but whitespace after the last comma: the filter
+		 * list ends here.
+		 */
+		if (new_start_index > comma_index)
+			input = input + new_start_index;
+		else
+			input = NULL;
 	} else {
 		filter.input = input + op_index;
 		input = NULL;
-- 
2.56.1

