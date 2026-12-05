Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434612;
	b=RNPSjXLUxIMF4FCFEpKVPMuEiJn3GVMsdR83MM2qrJGzBSewOahotQm4TsZpyn2RmBNw
	 zdiSrMvq0D/GcECmE0CLElRqwDuPH6hoJBjKsKvfKoNNAe9ND+4U5FXPalV1iHpaontJ4
	 CDMGQxsmOcZ1BmUzCQvvNcXlO+etErm9B8D54kugD2EPX6/MLwcUQh8g7dh3Wvkhkn9SA
	 0bpUL4HAs+w2WgcYJkXKXtBSTqXv2KW/0p/g6ag8pscy0VuC/gSHohun0r4JFtTa4EQAL
	 /RQIsXQJerKn7n+EWyDC86vSVrAkgMLIGbJ8mLHw/qAh7XmkvXa6vFZ+xRpEzkeAtqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0iHXNd36C3Ua2f2bNZN8FnGjvNVcJ20OLQn8c5kp4p8=;
	b=bQAcEsOJYldjWMUawr60hyaTvwmQjUz/OMGd3u939GoV2/eFuEqO38y+oefnz/wUeH8f
	 MgdlT1KlBkyjaNRJMw7GNgWyMH0T/knGxDkAVtVcuBfBgd9XawBDKQIj37dXSsHzPtZvx
	 ifb0IGOlTmJSKfhgcq5xxyASHc48d+KH7Yo/jyGBE3b73y0s7mMW/tDNaFa6P4OX5flZr
	 UnUiPZH8OnvfIacoqZfzsFzA4lGMaHb6Q3zBo6I/9VcYlWmnV8bGO0EuZOmLWzkcAX0Gy
	 EJePj4b/O2gV/r3TvaShi7mNDYFYL12Obp1olxFGbDLaZvYDePDKyT3iJuGTKzyx9tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9y3G+8v;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57728606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 01:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57728606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9y3G+8v
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f1a4443407so9804565ad.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 17:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796434611; x=1797039411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0iHXNd36C3Ua2f2bNZN8FnGjvNVcJ20OLQn8c5kp4p8=;
        b=p9y3G+8vV2PG8ptnYROl+ynvt+JhZVblWEAJpCFAiY4yCBf7iyFN4ZN3yuki5tGDY7
         bzbpaWuUdCFMBWM+eLF+1UxP/b1uzEDdVIiUs+rcxaDg6E9Mbnv2d1xpHFNTaFTURXCA
         tiEZzhTU4J5vvtjkVS7w52ylvkSLBBEoNAMUTD6rDOD0rdbkqrCAnvb4Xbmxj82IBRCR
         if6wUTsggop48okXRaBF82LYolO3jWoPrFr6uXX/vHKh4xlLEWCSWD8XxhBppdZHEtQo
         1GvF6GkiqsYBAnPJmrSX13KbxFFVD2UNUdq+FYM4IBGp9f+ye55iBJ2DEj3DDZRch+/x
         Gn+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434611; x=1797039411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0iHXNd36C3Ua2f2bNZN8FnGjvNVcJ20OLQn8c5kp4p8=;
        b=QxTIXrf8hxjf0/OEC5ddeP5HvX1hCAG37dKztOh8gE8JoZ+q8Z53MGE+QlcBkDeB6M
         2w+zDa9FUsSo6HvxvmAYJlge1hA/qnk8WmI1IC0xNHwZttFjTzHnFqi6Vm3UkRh6Fujy
         Mit89qIHU8IWlSSeP3T3WA5zf2rqqg8l0b5o7503qS4nYv/Ea2/kVDR6M5qWId8VmAtX
         5mSn7fmtlNXIYuk049RpBq0hKDVgTf3mI5YqBOrgHWUtplInXfI7cc/qdfvBqEBYcH9F
         F/T4bv+s7wWcDt+adCN48LmXskeKNyWeNbQ8awdVxSUo7PajY/KeJIszFQ9xBVFFB3tZ
         939A==
X-Forwarded-Encrypted: i=1; AL+hErFNWNoLSTSJlGN/H6cMOtb1ZCb0qkZg5jgq+zJdqosGdwbRnVi5XiJ0RmYeyX2OtdXIIiskl6k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iS4HW+WcDfkfAjmj0p9rdQApQt/P9wHGjctLeI6pR7pu+isS5
	TK0OQ0UygiMmq6lrhyf6QmRyV2lHk1TSxSMNAHn8NEM1757UTSsxeGs8
X-Gm-Gg: AZFdTZetoZAAkhkTsJ9WG4zQDNNSuf+S3ur/RjbN/h0KFsMQX0ZGH4ZKZW6YQV4pkP8
	MB6yvV5EY9VH5g7Lfl+oHEemPRUPjozgLbN6exLLMefYxfDDXmvlxmjjq1yTht2wA1QsdtFDwXg
	hcnoY/BQhQoqCqgZNOylA9vn6HH84N9rEefUoRVWXVUO/kPTH4V+7uaxH0TMg3OfMfJE6NUy4Qo
	x35/5v6jvJQMfYmT1bGdQLLz//4+jJnbMVXPCvq1FYsXFo7uLwdAs3o3ZJLXVb6N7Q6PfSUJ4CJ
	rlmofOq5pnGQqXZC2/R22EI3z8sXHJIu57J3dQ3vuZqz8emFqtoJFLO986+R0ARZuF3Bcc21HIA
	hzuk/mXYjmqg4l+qtuyFYC3hLT7P/FlrTATtfFEnsztpivsMi1biXBs/f/NAUpLHq9x/P17Yg0m
	a7T7wt222uKGXVvku4iJPzMIHtq0yp3QloWNVkk/B1maKnJ607OBd8nkJ1m1WWaq9gBg3mo3sp8
	pKWjlH+PGXrydUFkhfvbRDFmnRT4nmoodeFPUJHh2VAThr0AFL4DygHOoWqJsm85joLihDbpkgf
	q2jcVT7g9ZOId6AHQxrCSHR6quo+Hy35vrNUGuuBUB4/GO+fCILt2WUs3GJ3MIBmfYYmt3MmONI
	hgkamIynRkFP8awercPhYLxVmwQXq0CWIC7Q=
X-Received: by 2002:a17:902:d504:b0:2df:4dc5:e12e with SMTP id d9443c01a7336-2f1ba173275mr32966085ad.27.1796434610555;
        Fri, 04 Dec 2026 17:36:50 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791ccd3sm20347595ad.36.2026.12.04.17.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:36:50 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	platform-driver-x86@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 0/3] usb: typec: ucsi: gaokun: Validate and defer port updates
Date: Sat,  5 Dec 2026 09:29:20 +0900
Message-ID: <20261205002923.1370-1-getfeus@gmail.com>
X-Mailer: git-send-email 2.49.1.windows.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64

SGksCgpPbiB0aGUgSHVhd2VpIE1hdGVCb29rIEUgR28sIHRoZSBFQyBkZWxpdmVycyBjb25uZWN0
b3IgY2hhbmdlcyAoMHgyMSkKYW5kIFVTQiBwb3J0IHVwZGF0ZXMgKDB4MjIpIG9uIHRoZSBzYW1l
IHRocmVhZGVkIElSUS4gV2FpdGluZyBmb3IgdGhlClVTQiBldmVudCBpbnNpZGUgdGhlIGNvbm5l
Y3RvciBjYWxsYmFjayBob2xkcyB1cCBpdHMgZGVsaXZlcnkuIEEgZmFpbGVkCnJlYWQgb2YgdGhl
IEVDIHBvcnQgc3RhdHVzIChVQ1NJX1JFR19SRUFELCAweGQzKSBjYW4gYWxzbyB0cmlnZ2VyIGEg
UEFOCmFja25vd2xlZGdtZW50IGZvciBhbiB1cGRhdGUgdGhlIGRyaXZlciBuZXZlciByZWFkLgoK
VGhlIGZpcnN0IHBhdGNoIGdpdmVzIGdhb2t1bl91Y3NpX3JlZnJlc2goKSBkaXN0aW5jdCByZXN1
bHRzIGZvciBhbgp1cGRhdGVkIGNvbm5lY3RvciwgYW4gZW1wdHkgbWFzayBhbmQgYSByZWFkIGVy
cm9yLiBUaGUgc2Vjb25kIGNoZWNrcwp0aGUgcG9ydCBhZ2FpbnN0IHRoZSBhbGxvY2F0ZWQgYXJy
YXkgYW5kIHBhc3NlcyBhbiBleHBsaWNpdCBtYXNrIHRvCnRoZSBFQyBmb3IgYWNrbm93bGVkZ21l
bnQuIFRoZSB0aGlyZCBtb3ZlcyB0aGUgdHdvLXNlY29uZCBmYWxsYmFjayB0bwpwZXItY29ubmVj
dG9yIGRlbGF5ZWQgd29yayBzbyB0aGUgSVJRIHRocmVhZCBjYW4gaGFuZGxlIHRoZSBVU0IgZXZl
bnQuCgpDaGFuZ2VzIHNpbmNlIHY0IFsxXToKLSBTcGxpdCB0aGUgcmVmcmVzaCByZXR1cm4tdmFs
dWUgY29udmVyc2lvbiBhbmQgaXRzIGNhbGxlciBpbnRvIHBhdGNoIDEuCi0gSW5jbHVkZSA8bGlu
dXgvY29tcGlsZXIuaD4gZGlyZWN0bHkgZm9yIFJFQURfT05DRSgpIGluIHBhdGNoIDMuCi0gUmVn
ZW5lcmF0ZSB0aGUgc2VyaWVzIHdpdGggZ2l0IGZvcm1hdC1wYXRjaCBhbmQgcHJlcGFyZSB0aGUg
bWVzc2FnZXMKICB3aXRoIGdpdCBzZW5kLWVtYWlsLiBUaGUgdjQgbWVzc2FnZXMgb24gbGludXgt
dXNiIGhhZCBsaW5lIGJyZWFrcyBpbgogIHRoZWlyIGRpZmYgaGVhZGVycy4KClBhdGNoIDIgc3Vw
ZXJzZWRlcyB0aGUgUEFOIEFDSyBwYXRjaCAoMi8yKSBpbiB0aGUgZWFybGllciBwbGF0Zm9ybQpz
ZXJpZXMgWzJdLiBUaGUgc2hvcnQgSTJDIHRyYW5zZmVyIGZpeCAoMS8yKSBhcHBsaWVzIGluZGVw
ZW5kZW50bHkuCgpFYWNoIGNvbW1pdCBjcm9zcy1idWlsdCBhcyBhbiBhcm02NCBJbWFnZSBhbmQg
bW9kdWxlcy4gSG9zdCB0ZXN0cyB3aXRoCm1vY2sgSTJDIGV4ZXJjaXNlZCBFQyByZWFkIGVycm9y
cywgZW1wdHkgYW5kIG1hdGNoaW5nIHVwZGF0ZXMsIFBBTiBBQ0sKYnl0ZXMgYW5kIHBlci1jb25u
ZWN0b3IgZmFsbGJhY2tzLiBUaGUgZmluYWwgc2VyaWVzIGFsc28gcGFzc2VkIHdpdGgKdGhlIHNo
b3J0IEkyQyB0cmFuc2ZlciBmaXggYXBwbGllZC4gSGFyZHdhcmUgdGVzdGluZyBpcyBwZW5kaW5n
IGZvciB2NS4KCk9wZW5BSSBDb2RleCBhc3Npc3RlZCB3aXRoIHRoZSBjaGFuZ2VzLCB0ZXN0aW5n
IGFuZCBkcmFmdGluZy4KClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yL0NBK200S3JEPT1G
aHJtdFp0dStVOWJqUlgyeVN4Q1Z1M0M0M2VSYkhRMmE9NVJDMHZUZ0BtYWlsLmdtYWlsLmNvbS8K
WzJdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvQ0ErbTRLckM0LW9Fa2cyXytfQj1rbjVPYnFB
ZDFaQitmK2hwZTUzQ21xeDQ3TEhuR0RRQG1haWwuZ21haWwuY29tLwoKVGhhbmtzLApMZWUgWW91
bmdqb29uCgpMZWUgWW91bmdqb29uICgzKToKICB1c2I6IHR5cGVjOiB1Y3NpOiBnYW9rdW46IFJl
dHVybiBjb25uZWN0b3IgbnVtYmVycyBmcm9tIHJlZnJlc2gKICB1c2I6IHR5cGVjOiB1Y3NpOiBn
YW9rdW46IFZhbGlkYXRlIHBvcnQgdXBkYXRlcyBiZWZvcmUgYWNrbm93bGVkZ2luZwogICAgdGhl
bQogIHVzYjogdHlwZWM6IHVjc2k6IGdhb2t1bjogRGVmZXIgbWlzc2luZyBVU0IgZXZlbnRzIHBl
ciBjb25uZWN0b3IKCiBkcml2ZXJzL3BsYXRmb3JtL2FybTY0L2h1YXdlaS1nYW9rdW4tZWMuYyAg
ICAgfCAgMTYgKy0tCiBkcml2ZXJzL3VzYi90eXBlYy91Y3NpL3Vjc2lfaHVhd2VpX2dhb2t1bi5j
ICAgfCAxMzYgKysrKysrKysrKystLS0tLS0tCiAuLi4vbGludXgvcGxhdGZvcm1fZGF0YS9odWF3
ZWktZ2Fva3VuLWVjLmggICAgfCAgIDQgKy0KIDMgZmlsZXMgY2hhbmdlZCwgOTAgaW5zZXJ0aW9u
cygrKSwgNjYgZGVsZXRpb25zKC0pCgoKYmFzZS1jb21taXQ6IDkzNTc4MjlhYzYwNGMyODUxMGI3
MWIxNTRjYjY2MzBhZjgxMjI2ZmYKLS0gCjIuNTMuMAoK
