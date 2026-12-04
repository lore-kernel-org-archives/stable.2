Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353018;
	b=X/Nb3XYSEJrmmmDAx5xwUaLMCTy2wt6DQv0v4KoLNXvwkqO85sauJ1viAgg1BCfclcf5
	 +C6r2Vq9uDwXCvc09Dg6p1SI7FuKaI5wV9N1koU9firM+ICZiFA/u1cidUSXfkcFpYwHp
	 nERvUkZJoxAUExYNP2sLyf5T5mJ4/irZiZ6tj1okXuKHW+gdfKoZosKDeXq99e8+9Fm8q
	 7MyV1zkKk1+dBef1vOPTOFaczuIfjSOD2bg1H2qDDViyEYKr8pJQtjHqN01ptON2RYp8z
	 JAMN5QTRr4OGcfwDNlG+771DACT9UYX2nsc7OzJC4d8H/bJyr/uX1UPm2ntMb8Ta0tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353018;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eiqaGD0CqiJ6GkowJJnPjYfeuRqBEhhya8RH0IeRGEg=;
	b=Bz+i3jav1A4ySuNamLXA0oYfYus2YaEpJmIAwgBWxioWBgpgYJjW76aitdD3mkrCDYyC
	 HQ9oGsitRFIkPx+NZTjmefqQDFaXsA/y7zebh0guOGgkIOpzh7uexNOTPr6EpCm2OyR+7
	 l8Vi6xCswmqITPYl1jeoA4AOpNv3WqC5Xuda1cPdCVUCbuhpLD+IGOdEC6VCUrOIseZmv
	 wsgk/73TT2Q9Pl0+j2/WnftTIwBJlyfgk9S7BFxd7exCY7TGKtoOqCEIqIqY9dlLe3l57
	 7swribX1kNrw+XxPcPT7R8m3Mp9PCPlCJsIFXqX+IQDO6gocQW2P8R0aoBNVWdD8Elg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ilo3M7cG;
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0254606A32D;
	Fri,  4 Dec 2026 02:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0254606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ilo3M7cG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796353006; bh=eiqaGD0CqiJ6GkowJJnPjYfeuRqBEhhya8RH0IeRGEg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ilo3M7cGI454XT71jL9oEChUpdbDi7ns4Uf9JgpJ9lVuszAE1o0ZDzzfmENCoMp+5
	 dHkPXcjkuHBJAFZXXychTeIrJ00Fc2QALU1NeEubRWEMjHN/doVpacR6pyn3N89TK0
	 DMdC1+aK+A1mPHdGAoVqkmGWewBQ3laJRdWktZFA=
Received: from archlinux.localdomain ([2409:892b:6702:9cef:e5db:2bdb:aa25:5a00])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id E2A1AAED; Fri, 04 Dec 2026 10:56:42 +0800
X-QQ-mid: xmsmtpt1796353005tr1pka073
Message-ID: <tencent_20FF1E9282C0868E226A309E50F70F61D908@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJcREJkrvuUFCMTBziL54DlV2zTXQaeJWmoFMjq+DoCY9biot80n
	 Hi8iBaR34Ocy4TyOtUDbhL8Ehs/BUcP0MZ8KVRFJxqvqk6O9cEG9LMUql8s41trTHM9Nf1UGdCP6
	 xSeWP4tiwb8Og01qrXmhOOIdBfOIBgsf/kPwMQ0+PF5eGknWfTBC+FBgu2RxqvWvo43NPlXvLUUu
	 ek5ePOORXeuK5HRlD9aiphpAUixSvIjD52Edj3qGJjAEiidliepVtdVKSrTD0nsR1wYivEgw0/Y0
	 SCpt5YYijSyZowH8t2LgA8XchSUnGa1c2XxpSkqe4s/5vUVOvcc+QFplZddG7rI4Ww+8lZpOrIsR
	 FY/OYI23fLqI9U4eBZ1OTK+V5vJ1R6d3v+1EmWPhgJzMLviFdr5pCFNROTW/CGSqeXdCovEMgLEj
	 7yBkQCimEskMvDpOjpU86aujx6KVv4cjQwgwauVjdilajcaX8xXOby2Pm92ubhxntS/2nshWWavz
	 3xFiKD74UAAbcgOxsr3vbIbkbASZaSJg8V4CfEKpymbgYS1g0sd26CkWJ1pbHvx1TxoZMazdc9Vm
	 MrQj1A8XCCZyc4+/A8a0iLzlB0dc+slDvc8X3xlMZN9G7LjwYsCeZj/35c4Yvm9Sfc5zwrLws5Mk
	 stuMM+1H1bWkQXem7y96dS/N6Iz/notT98o0Ba6fZTrMoPCjTU4tzB2vVkIKzJ7nhj77zJHHNVOO
	 EKT5cHlP94uqaVIfx34o//xWP34Gg+5NfI6s3AQ6tzZIADpcdGWGpQiX9Y09iVh3/ShJNVDt8YPV
	 4tF/oJ58evn5eWVoOi6/bp414WD2ZaAl/9yqQwmIWfpVDAfGuQhsmuy9KkFWdjgzi71AztOYNioE
	 5sRDhgCZrjZ97cL7i+cJwQqC4dlGNdDl7pQsb5zojCpH5iJmgghO/uqPFUZYzpvV3HTr7dy0oX4+
	 Dq/C3prMVxPP+lMue0uC8wywp+BhRZ28HJrKZCUgkbc0o+eKbX6W3lZL6WYhezlnZelMYaJuhFKb
	 tKx8uwO6GxNGOgA9ym2sPjjmRPhC+RA+1uSo0R/T62dKJUYEon
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Miao Tianzhong <3514767322@qq.com>
To: brendan.higgins@linux.dev,
	david@davidgow.net
Cc: raemoar63@gmail.com,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	Miao Tianzhong <3514767322@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] kunit: fix NULL pointer dereference when filtering on module
Date: Fri,  4 Dec 2026 10:57:21 +0800
X-OQ-MSGID: <91e0f3bda6f117ee96ae613582f5e4211e95ac88.1796351229.git.3514767322@qq.com>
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

kunit_filter_attr_tests() evaluates the attribute filter for the test,
suite and default attribute values.  A test case that has no module_name
(or a suite whose first test case has none) produces a NULL attribute
value, and attr_string_filter() passes it to strcmp(), which dereferences
NULL and panics the kernel.

Treat a NULL string attribute as an empty string, which matches the
default value used for the module attribute.

Fixes: 529534e8cba3 ("kunit: Add ability to filter attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 lib/kunit/attributes.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/kunit/attributes.c b/lib/kunit/attributes.c
index 9d368a2844d8..1b26374a018f 100644
--- a/lib/kunit/attributes.c
+++ b/lib/kunit/attributes.c
@@ -158,6 +158,9 @@ static int attr_string_filter(void *attr, const char *input, int *err)
 {
 	char *str = attr;
 
+	if (!str)
+		str = "";
+
 	if (!strncmp(input, "<", 1)) {
 		*err = -EINVAL;
 		pr_err("kunit executor: invalid filter input: %s\n", input);
-- 
2.56.1

