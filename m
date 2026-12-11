Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005843;
	b=geJlNQiJaDs0Ft8ZMSccIOXNDf8R200Piamrzak7G6h0mGJuwpXELjqXXqPUud21o40X
	 BXCq7dlfUA0SKjnUtnsKluR4Yssi7nKgepMEOa7AF2jwwgsitS6rcwwBMkCyOlU5X41T4
	 mxoypIhWqXDiXMQ8QN92PxZjntCTEfOR646CCYFRN7nW3Fa2iEnXm7d4kvYAIQrF0zYWL
	 lyX7OT9zlEGgst2OqP6KxBVWfVNoH5BsjqJC1Uy1GPu9TyhyT9vkkOPRe8DFTvxr1dg3l
	 OUua9YVMkBW4N0MuFDudqYSze639S68Ql0cQDlAHsc/HJS7cryGL3zyxDxXPrW4H2vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
	b=RAdSSlO+4MCdtua9064n+bwrJ6jrAA0SgTZl/g71ZtQEFtzOYkNm5A1onQ2n5ZMWrBBY
	 x2+Ef5P5zvDIMYK38JAed2IDc9wu9cuhcT8oXucL+8C06O8gaAlmwCsXasMJf55eLAodN
	 w0EmT99RZ2kKI9T/z7L7Rjbv4rbKf0wkttwZwAhA34fT6qJRrFL2GOK4F1MjfePcMZbak
	 HgbuEuXieJg1ujbDye5KEsjRsjH/vJxvro4ssx6Ym5CbRVbCBID//PLyPFY5QmJSmt+GR
	 uK2r3WKfb1g+z+0u/ie2W2daduVyfiUJc8EO68Ku3K/Nz709JnMsGQcFZIPWKQ5QQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDhUC52y;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E904606A685
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E904606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDhUC52y
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so8108515e9.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005842; x=1797610642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
        b=rDhUC52y6ADuTVCcYz22vVA22wb6xPpwLw6X3zQhQ0N4CqqUVvg0zo7aD8zq9/m+oY
         0JfYD3DBLTF76mrgtazqj4csdDgj58xK6jYphDJFaqhLH+giks4WhSydEA20kmh2AecG
         DWME+3d0ySyo5zl67D3ScsXEflaP/znZplkMjwdTodyvYpueNvLULnHbEqbOLmT72xm3
         YQ1ACIm3x7hG9fFgWoyRkuBoRBxxFUb/3KCWYFhJWl97ubYqiDe1G84eP/GiXwZLAIGf
         kOWg4UnMzet4ISSVrLZw93P2+ohY+YIi7oRDIbfANAgoxXgIzIs6Dm+wFw3kbtlTIRIZ
         fVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005842; x=1797610642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
        b=16EZt62bitIHs0QLIJv5vcKEK6lo7RVrJm8oHXDHZLgkWbFzsJqVhpGUKznCo9WHfO
         NLkCN6m7AOuDAm57ELNvbfMw8V6lpC6FcPhk8uO8CNtdJn+1zc6C3/rV9mNm6b8tDLjv
         CMq58FjgBSeZvID150EGAmYO/aQ9E2uLtgj4+jSYDgrzpT81Ge4HOdRVCsYRQ5iut1Jd
         avlKjH3DjruLWer7ubeHQBs/o7KtwXLLsBEcBzRtb0dd1ANP4yMLSS+WG1OJUEJkzPWf
         ScqKduvXfiE31wkCtFlUlOBTMoYWcq8Ezu0Lub9b+3qqBgqyW9k3WIm6au2GkIrVN1WW
         DpjQ==
X-Forwarded-Encrypted: i=1; AL+hErHWxh1x8BYFytfPixOJjuBr2ZeB21SUzdZPwKk8vTkJmlKOAD0FCNB61ZRmQC5jMzKVTlOVpP7hguUG2l67@vger.kernel.org
X-Gm-Message-State: APuU4Z8HcpENUMo/fkj6Y6IhpTA4U+I2NK8FIOMKF5IHYXRilc703J5s
	jiMdk5R+CDVVwbmNHh4niLhvWsIykYKaLFW70UzAfG8GiiRBAwuYmovl
X-Gm-Gg: AZFdTZeVdYYh75BILjHM1p16yjTuqFr5GyiYVLj/LG8sIqPmCksSnfQ/fKsW7URhIVM
	FqFKJo0fZQ3wUqMmdH/2r4ae2bvQSBxtr4FxSuZsk4qbBi6nrI6hGPdUExv7cH+Nt6J0S5yEoZn
	HS7CQ6S8R6RGH+Zwe/8PFHH8DESKWSh6lcrSVHPy4cFKSEhVEJ/8DAOlDRYgo7tTLHAIFQEGPF+
	zhOnfV/l/mcAlubBAb8YnXyfZ2tDQbh44/Wqf6w0a89igdH3m+/+aQH9OYM88dK9A9jKJxwsK2m
	+dPVCJDZX2AwbR5RjQqXtC+zL0Rlh524PMPa+ZfJxn8weu91FHJ4BsqWyg+D3cDcAko5Ji3KcRL
	fLFpRyqmFM+KjLgGHepOvL3SLeKRtxVXpC9VXo4J0kSRrSRrGFx9dytsA7prdXiwlFd7IQDptTn
	kgWXCgzT0uT5YCTM+JaSz4AuBYBc8pK/GEt4GDsX+VALDSAfrgHWI8VfjnwLnET6nOV8fzzLSQv
	hbT05kYF0mwMPl4L2EOgw1poMHyioGBeYDn1T/czk1/YpE1WuXRF/dsXFaUn1zEcNj9nB4BHumS
	5s6AcjB/wx1meBNT9OIRj2rlgqxa5724hs8eE6NSRmN5UWVNAz5I4vUVPAVqJbxaR4eGWWl9iQ=
	=
X-Received: by 2002:a05:600c:4e51:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bc27be15b2mr56793295e9.30.1797005841711;
        Fri, 11 Dec 2026 08:17:21 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm48067555e9.11.2026.12.11.08.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:21 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Fri, 11 Dec 2026 18:16:03 +0200
Message-ID: <20261211161608.1773-3-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ucsi_unregister() disables notifications while connector work or a
partner task may be waiting for its command to complete. The command then
times out, and canceling the work or unregistering the connector waits
for it.

Connector changes are ignored once ucsi->ntfy is cleared, so disable
notifications after tearing down the connectors.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ea8a8972317d..e1f11f7482f1 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2442,20 +2442,18 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	ucsi_debugfs_unregister(ucsi);
 
-	/* Disable notifications */
 	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
 		ucsi->ntfy = 0;
-	ucsi->ops->async_control(ucsi, cmd);
-
-	if (!ucsi->connector)
-		return;
 
-	for (i = 0; i < ucsi->cap.num_connectors; i++) {
+	for (i = 0; ucsi->connector && i < ucsi->cap.num_connectors; i++) {
 		cancel_work_sync(&ucsi->connector[i].work);
 		ucsi_unregister_port(&ucsi->connector[i]);
 		lockdep_unregister_key(&ucsi->connector[i].lock_key);
 	}
 
+	/* Disable notifications, no command waits for one any more */
+	ucsi->ops->async_control(ucsi, cmd);
+
 	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock) {
 		connector = ucsi->connector;
 		ucsi->connector = NULL;
-- 
2.43.0

