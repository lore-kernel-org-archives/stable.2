Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096179;
	b=Z2fvalNjhdkEr2u1m1s8qouu3IetEPUxEveFDZdvfj65JLXXX2vZo9H0yu01eoQEyWcL
	 u0Vr+2Q4x84L1TgmZnLTvrjLFHaMYorERhJ1f9OLl0ZCROHnJLLwb0nPWLS/LSd4aBooN
	 8LlZ2XXoz1WELd82NeEeq/AbeDS4w7Lyc5KDvOUj/ngHhS/wfy6TuylwBA/UZw8TpF1K3
	 qkI+vHnTQIVlSNnf86XWHln9JIX7Lv1c/x88iiVNBt7i3Tsjv8LIfFP2LcSNMhjopGZTS
	 mzRyAL0k2huZAm550EJTcx6vrBurlXC811y8C/QTgeN80FR16GKAKPZL6F2kynp23eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7exD5od8LDeOy5Rvi9n/24vlN4BIp7YvlpxEvQ0Rxz8=;
	b=caBI2na7skXoopfMgtqFtXF3ja67uZioUdI1YzWOolkGaAPyDdIY3Cqdh4g26OVijKrC
	 di3v++7HgPIYrwuw1Ztv+f2OOSjIDbihKJZv//F4Fn/aU/AjFuJZ0hm98dq5itxpCu+Jn
	 STvQHLAqOlBeeSCEQqGwt7Vb+lJj3N457ue9j/Ll1HHrWe84WlL/NAHYsFsDotCYmeuIs
	 VEpKJjJeugpAHEuhWSSHlFLdFngVK1kjhJT23horqiRXjFj6ZiQYAe2aIzQG1BYtXEbPB
	 g8QZz0V0kB7qXYBrKyvqVyd3fJqamQiH58fPMAAyWsnZMUSLXcADtzttSSPKcGCGYMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xq/YQeYz";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4711B606A338
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4711B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xq/YQeYz
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f738ca2b60so14063275ad.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 23:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798096178; x=1798700978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7exD5od8LDeOy5Rvi9n/24vlN4BIp7YvlpxEvQ0Rxz8=;
        b=xq/YQeYznv+dF8b3SyC6SvN1M6uV66YIYbcP2H86cClBC5+AhqKoLgaG40A0I5NPlF
         KCRYjNAITfbgV2dgQuAAvzPzLz/DHC6+BlyFXH20UlgktVj4tMEXTGWragXG5fP3nlLG
         BkrikSSuou76wZTrjnX7UEQhMWwSOWs1wK7sWNO4lDwOnEeaw3UnhNQAZMyCBc/U8cU4
         hx++enVaKxYEhZHqt1tiQjX+GK0TqkqwTrCb30HyD3X+plmdfQw1Lv6S4REsqKJDGWkK
         gS76Fyk0W+0D2ToJdfgExr/R1CVvsCYqsIFCw/CqtsJQXyQoujs770pubPyxwj7re1ig
         qLTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096178; x=1798700978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7exD5od8LDeOy5Rvi9n/24vlN4BIp7YvlpxEvQ0Rxz8=;
        b=IfVvk5MO+7vJ22LvEQ5T+jUl3upx3JCksQzBR73L8rdLxArUQqyT6ogGngmLm5e7sX
         iDQcDc5ZYaYQ5ef7UESst+IEUILKpEf5bb89AHxM++s1qDun0QyQcBtVJcNUezg1PvOF
         erULOEAqrWYF/WQC6nAeo2iGgPntB79Z6YlL4WJZAGTufHnV769vhosQlrs6vok7xt9Q
         kfLF0drtHLabhYRbRPQ5edhdHem8ygJTWufTaTK5I4hyzYdnjXuywH38zRPjqAaH8WAt
         IitFOSvOt0MDuvIMdyqVuBmhtN1M3ozZzAMKs3FFpG69m05C05ZVYaUywmWzgROqGHRf
         uj1A==
X-Forwarded-Encrypted: i=1; AL+hErG6OqFI2RK1E+8l0+iyzDSD8jceoVz+Pe+sspu0/TePFaeHvMvhEkBtht+NZCVM84vEp9tBfHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbszEIbri1jpjXlV71ipFU+8X83XIBsUzK7Iv26AYrpuPvyabn
	MN4ad4MTGD9GhezNRkKl/dMNYDjc9YOYk9NCUb86mdIdrZtZatp4/kwt
X-Gm-Gg: AZFdTZdrzXAoBnwbI55SoFm9EYXrUwinMa74qjnMS+WBAOcqLAqz+0JfI6QUeggZ6UA
	qMmP8QJhatVlfjdv/8lrhLHeGu0RuZTIH3vi2+GWkhwTDawqcWAJ6Xic4ta24m8gZxKXWrkHKH8
	9BBhFwwar+vvB77WzX3Vevk+34zfC+xZhJ7IrVuIfnrjQTQo0PH82mZR6H93qUDKeW49nLz0Nz1
	IdsHJxt5jPAc8bU53ZK605/qaDIpbwH5CfivvGjBLnJ/V/P6LzqP7vSGi7TmwQhXVFG5Tp+2Uq+
	LA/g5saMcGL3bNzNEzX26NCC5J/ltbWvuasLwgjQV18aPlXUxi5CrXja3hq+vWv2aiBmj7nql1U
	lvFJODfRsnmntmViMG1qPclnVi7QQIERSqsabNLE0JpOozgyLja4Gg5vYp8vwXQnwPXKPK7GOG4
	uyz5uh9acnBJhSfyKR7uTbE6A3TcbVcwYGO7+2BkVjkoA+pNIOKJEWYHtGtNVDT+8yFJKGskuAi
	7/2XKbnY5Tr73r+LZEf+Q/SlQpD5WnSfjkSR2iHcEOMTbB5bYNKfxgaWXRzeW5ULswmDC9q1Avw
	WKW7PaLMmYMO+Qy4zSMufsq6lh0AzSQjgT8WC5zouVs6OAq4qkz1u4Erz8kqBLDEGzanLoKmRZC
	IZ8Hb8MruDYlH
X-Received: by 2002:a17:903:2284:b0:2f7:3736:6c7b with SMTP id d9443c01a7336-2f772110c91mr66803755ad.7.1798096178474;
        Wed, 23 Dec 2026 23:09:38 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm12520087b3a.25.2026.12.23.23.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:09:38 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] most: configfs: fix use-after-free of links to a removed device
Date: Thu, 24 Dec 2026 12:39:22 +0530
Message-ID: <20261224070922.153945-4-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224070922.153945-1-danishkhateeb03@gmail.com>
References: <20261224070922.153945-1-danishkhateeb03@gmail.com>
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

mdev_link_release() only takes the link off mdev_link_list if
most_remove_link() succeeds. That fails when the device is gone, so
removing the configfs directory of a link after unplugging its device
frees the link while it is still on the list. The next device to be
registered walks over it:

  BUG: KASAN: slab-use-after-free in strcmp+0x16/0x40
  Read of size 1 at addr ffff888006bb115c by task insmod/78
   strcmp+0x16/0x40
   most_interface_register_notify+0x37/0x90 [most_core]
   most_register_interface+0x650/0x6c0 [most_core]
  Allocated by task 75:
   most_common_make_item+0x48/0x120 [most_core]
   configfs_mkdir+0x24f/0x440

The opposite happens for a link that was never created. It is not on
the list, but if another link to the same channel is, most_remove_link()
succeeds, disconnects that other link, and list_del() is called on an
entry that was never added.

Initialize the list head of each link, so that list_empty() tells
whether the link is on the list. Only disconnect it if it is, and always
take it off the list before freeing it.

Fixes: f9e6b51a998d ("staging: next: configfs: fix release link")
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in the same way as patch 1, with CONFIG_DEBUG_LIST=y.
    
    Without this patch, removing the directory of a link after its device is
    gone hits the report above when the next device is registered. Removing
    the directory of a link that was never created makes the device node of
    another link to the same channel disappear, and warns about list_del
    corruption. With it, both are clean and the other link keeps working.
    
    An LLM was used to help with this patch.

 drivers/most/configfs.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/most/configfs.c b/drivers/most/configfs.c
index 8f5158d95bc3..fada61e9cf81 100644
--- a/drivers/most/configfs.c
+++ b/drivers/most/configfs.c
@@ -149,8 +149,7 @@ static ssize_t mdev_link_destroy_link_store(struct config_item *item,
 			       mdev_link->comp);
 	if (ret)
 		return ret;
-	if (!list_empty(&mdev_link_list))
-		list_del(&mdev_link->list);
+	list_del_init(&mdev_link->list);
 
 	mdev_link->destroy_link = tmp;
 
@@ -380,23 +379,18 @@ static struct configfs_attribute *mdev_link_attrs[] = {
 static void mdev_link_release(struct config_item *item)
 {
 	struct mdev_link *mdev_link = to_mdev_link(item);
-	int ret;
-
-	if (mdev_link->destroy_link)
-		goto free_item;
 
-	ret = most_remove_link(mdev_link->device, mdev_link->channel,
-			       mdev_link->comp);
-	if (ret) {
+	/*
+	 * Only links on the list are connected. Take them off it even if this
+	 * fails, which it does when the device is gone.
+	 */
+	if (!list_empty(&mdev_link->list) &&
+	    most_remove_link(mdev_link->device, mdev_link->channel,
+			     mdev_link->comp))
 		pr_err("Removing link failed.\n");
-		goto free_item;
-	}
-
-	if (!list_empty(&mdev_link_list))
-		list_del(&mdev_link->list);
 
-free_item:
-	kfree(to_mdev_link(item));
+	list_del_init(&mdev_link->list);
+	kfree(mdev_link);
 }
 
 static struct configfs_item_operations mdev_link_item_ops = {
@@ -434,6 +428,7 @@ static struct config_item *most_common_make_item(struct config_group *group,
 		kfree(mdev_link);
 		return ERR_PTR(-ENOLCK);
 	}
+	INIT_LIST_HEAD(&mdev_link->list);
 	config_item_init_type_name(&mdev_link->item, name,
 				   &mdev_link_type);
 
@@ -530,6 +525,7 @@ static struct config_item *most_snd_grp_make_item(struct config_group *group,
 	if (!mdev_link)
 		return ERR_PTR(-ENOMEM);
 
+	INIT_LIST_HEAD(&mdev_link->list);
 	config_item_init_type_name(&mdev_link->item, name, &mdev_link_type);
 	mdev_link->create_link = false;
 	strcpy(mdev_link->name, name);
-- 
2.98.0

