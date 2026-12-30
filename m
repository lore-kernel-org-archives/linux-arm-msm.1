Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643969;
	b=m0BWGuqsWFJ82vJ+gx5NoB+G6vzX2CXQYDObSPYoK4RgOPTSMT7czAEgNmizHYc5ZJN/
	 Z3v9tYsMUr5veRq+t7oZNkz6zmp3HjXn7+1GZrmY+twtM68K51Xuyd4jnKvDFFwOmun5s
	 7uA+3IrryMdhPKCuTWVl16TJMRvXXXD9Na5G3Lu2zH2ERjBagye3aHyzGSmTZ/YO3E4km
	 fgvxBbqSgeO7ZtWWhd3dtukDkhmbGV2KGOT8PTR6OCK0Y7K0Vc/XoEm962WMuiYjw8Ath
	 /vCzkLK3YIxUHF9B5K5fmHcQ5/aErR17jgttN/q4jLy7NbwybztJE8vCJiX2hw1wF+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PMh5XTs1AH6pEFUK8ABx4TGtUOKb4qKsgVObHRmR1Cg=;
	b=dkAcySWzP2cdVL1DTA44+yo2LVLIaqjcFnb7mmmXlnOgihg1dAQstf17S1fgcdNrqgNo
	 Dlkqt834nPbdIZ4wPk8LuI6Xm2xfouC6kqicxoPwLx8Bk32v53PEWZeO0Gw335bFzfamO
	 kLJS/RG+gdV4cbuowmJoKRZbyczjbH+yNOewPRJ4LAx7Vse/5L5eADDFOJ0dcAzLZho57
	 rRbeAU1iyjPJsLLGxyxe6F7Q2r3mn7JNlr+zhy/LLV0nhG8E25sPblRbpdwxvgZxTFy23
	 JR5I2xXdyFjFGsR6+Q0gwjUBZyBaPKbasQtrPsWZkE2HLK7c+5px/wemiJdiQOwWxgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyp912yN;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83B1606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 15:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyp912yN
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so65488535e9.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 07:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643967; x=1799248767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PMh5XTs1AH6pEFUK8ABx4TGtUOKb4qKsgVObHRmR1Cg=;
        b=cyp912yN7NtUaopICx6zsmxhvqZO4vNGbj1oDcPGs42JyI/0snpb4/bgoxDdvOO8sT
         vhu2Z/hLBEZunbKzSQUJPbjelQu9DHoxUAYZSCfRYS1MDG1R8tZrtrvOpA9GQDoZvNEB
         pTkNNgeM47enN4dwggNmMZBs0upcwES/OwzpjklEluEV4MkQsqQbmjRmmTS31SDzv8xb
         Y67n5Zq23uRNLVBCGyVYdwyOEWXn31iq8++KS1Z0Y6kx/f8ORRjSzElbRXNSpdxr8s0T
         L3/k9I6IjJiE8DbijnF95Awe6FcYQfGj4KxvDLWt/5Rac+aD/0cKw2V2isoQxg/ALIJs
         KkeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643967; x=1799248767;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PMh5XTs1AH6pEFUK8ABx4TGtUOKb4qKsgVObHRmR1Cg=;
        b=ahyTPAEfjwXoTQUgl0NHDqCjT4OdkGPQ9x46BfIJWG34xncpWDIud+CgxF6Zdty7XR
         PDDTE2emXeGuYRzuRYRndY3wI03EH5iSBNUze/YG/Hk7tYx0zPk7kz8LXRK958Q3UU+R
         ap05XVaYMI6tIb+0NeHNCoAVIV67b4O3Gb3g4FG8fjk5OiPyOJsRajrAzSGKdRAC/ucp
         k0UIVIeSga4gF1JcjCeDFh7Vu6SGVju4XxvlzsxF+GUpZBsHVrYa99/3q9OkyjH6CUpw
         5zqP1cXbWfd8+r6UmZRyiZmSKlHMlkdfyXiNxjrpznuekGLwkV1USA8UiFBvqzGIlFv7
         i5Dg==
X-Forwarded-Encrypted: i=1; AL+hErGxfSG0KKzY0wQxGzYI/Muq+M+IiT734kYRy0uXI15cVHYrzbDx9iolAkhYt9i0eb9mvEpHlohxzBVJ8szL@vger.kernel.org
X-Gm-Message-State: AB4q+uGgZ2BjX+nshoEWQnvreITq9ttnBkogpx+VtGiR6/THJs4DXchv
	fQQTFSO7CjlXXnQ6sgzTT/B3XdteAHvivm8IwduYdoQaUkAGZpUqYpsl
X-Gm-Gg: AZFdTZcF75tneaBUiYfrXsF4e8IoQRGwDkL+YEgdKHfXMAV+uCxKL/zB3aRnV572i6j
	JF1J1Ro9ebxuu2LHq3HUkFgpCwu2jzOXCn8l+gYNrnw6DZzBF9ZV1JxgXKdgWlqRBTalpswoKN4
	f1rla5mPK9ujAl4KsZzsV4bzaJ3Vm7OxauY8QW+Xwwd/IBQQtPwhorF4+iuYQA3S8KpJqEgjtNA
	KfEhd1vuvnxCO2WHKJKkGuw0Wy16dBOiXa86Zt9p3l9hym0/DsRX3/4ZgF75TCGNoS79Wq85sLD
	aQFyOTxZ8qVsoEY3XPLXeJ79ocR9c0F/Pmr8w6OXkDCNzyOwlxQMJjlzBUdGsbUG277+enuUtJz
	MM8w84M7DwNlkyOfzR+nI1zBVMT7d622xYsil6SPpNQzjRe1MBQ7Bsl2ZlELh6d4qBeeU1VXm+O
	WBz7N73q+OzbkmnxyzZvWgNjiEQjM9QUZneqe95GbkSub2bl4UTaC6mGrF9Cmzzk21k3Q2atx59
	bnwhA61jAfnqcdU2JJTqOaPVD816k1nV6XLeFkkWshbPb0JJ2PJ71dEA/hCHz6OxNxe3/xbHHoO
	xAk5RH7BepOAvZCZotTBynSfjiRdbgmm7n+nOId/5Vm2n75PA/jb0kY5qsaD/9AZK8oaPJb5pZA
	YnZeHII8DNqfxiJczQdli6hDjAnGlwsW9S92b
X-Received: by 2002:a05:600c:870e:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bdcf8ce606mr397703175e9.20.1798643967101;
        Wed, 30 Dec 2026 07:19:27 -0800 (PST)
Received: from JakeStone ([72.251.215.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm727553375e9.1.2026.12.30.07.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:19:26 -0800 (PST)
From: Amit Bashan <bsnmyt594@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Philipp Weber <kernel@phwe.de>,
	Amit Bashan <bsnmyt594@gmail.com>
Subject: [PATCH 0/2] samples: qmi: Fix two sizes in the sample client
Date: Wed, 30 Dec 2026 17:19:01 +0200
Message-ID: <20261230151903.464729-1-bsnmyt594@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Two sizes in the QMI sample client are too small. Both have been there
since the sample was added.

Patch 1: the handler entry for the ping response gives the size of the
request structure as its decoded size. A response with a service name
of more than 252 bytes is decoded up to three bytes past the 268 bytes
that were allocated for it.

Patch 2: the receive buffer has the size of the longest data request.
The longest data response is 7 bytes longer, and the decoder reads up
to 7 bytes past the buffer for it.

In both cases the bytes stay inside the memory that the allocator set
aside for that allocation, and no other object is touched; the reason
is in each patch.

Patch 2 matters more once the decoder checks its reads [1]: a response
that the buffer has cut inside the service name is then refused, and
the sample gets an error for it. The description of [1] names this
buffer.

The two patches do not depend on each other, and neither depends on
[1].

The tests are not posted, because the problems were found with AI
assistance (Documentation/process/security-bugs.rst); the maintainers
can have them.

[1] https://lore.kernel.org/r/20261230125328.142311-1-bsnmyt594@gmail.com/

Amit Bashan (2):
  samples: qmi: Fix the decoded size of the ping response
  samples: qmi: Make room for the longest data response

 samples/qmi/qmi_sample_client.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.53.0

