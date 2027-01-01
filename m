Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823619;
	b=tovwebRAzNmQvITA9UQSfjXPg9aTdWRidU5Ezb8XnpLKV33LH6DlkAXEBhPz8uD4F5ZN
	 hpLcuEygr33d16Ypiuxfg9JCNoumWBomQ62l+XhjBQQ17buaH/LcWRiZH+EgEusj/SvZd
	 zm/7w1LJoYwmwEaLAGVDnmcdUPcQeJCrZxXH+UYvOtsokg3hJw/MzcwJ44GtiWaWbua5V
	 gD5opDi9dKcbY2q6kLDzOfbXOnqo6ejYH4v2zDMkD8U6qlKAfIekCAHPsqerthfRAS/9n
	 4RQ0fBYYCOijXvH4fH3gf3XiGxfuc8yNS5RwnnsZPVcY6HT/gwh90d40wz6E9yTYHoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
	b=JB+Iq6xSAbkZBv/0HJFLAXDctZLFguSqGQBh4nxkoqacDL6Crsa9tXGIKtfd1DJ+RgYN
	 pqWkTSnOStymskMdp86dadqLJRWCreAzDxCqrb+liA6oqvZO4f4cMpn+H0SuUtbRcDnWo
	 igMg31MspenjvAzcEFZeG3MGlJ5iayMk6v0GAT09XBr+CMDfPo2QyqVl0IZUa/AIgqVVS
	 fqPitmygK7XtZkUPjq+pi+dVyIUGGDMLelG775r/1fHUBQYnW7N09MWK2hlmeSXbCi2rb
	 oSc16MyG2zG4KeAUdpX6PGjNd3gE5manlkugt2FmkAIz3dq2JREaTqGK+OM4EQ/xziA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKudZ122;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FE3606A683
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 17:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FE3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKudZ122
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c91e29ebaso1211288685a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 09:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823618; x=1799428418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
        b=sKudZ122bFkxybz4fFiY1W/glfs3UVOkumUvGdUCjC9WGGTPPbnv9DfFs0VtNTDOhF
         GR124pf+6i1q124Yxw2SEiL8Qi9frAiAf/4WjTQRuKqywIwm09jtkHPy4szfgSaWInOm
         Dsjd2jsaOVLJRrS7f67gj8Q11mhUHb9w9vm5OFskaGeABXSjp0qM8xZsjKkXSUM8nUPm
         1y9UG9lbfuJ2ako6btVhVpschzWq1aRQ8F/wQkTNyi+hVKeLnWFvOK0lbcOs0CVwbH4D
         0QQgMAT7Q6nkmt8YTDnfkQkx08M+6fHuuGWmsHQ0k3NfadXzYi4IbIxxzpwQPpDQ2zIz
         FOKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823618; x=1799428418;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
        b=i7aX/0Wdb5arn6MULwYKyCAQ6f3V4VFyaDI0me/pqODlD8+foaBE84FoS7LCYr8QcY
         7ZQ9JkhZbwLkFTU6QOxdAxY1ojTAMpjdMaiWbILC9sZc3VJkFY6mP9fRi2CcJ6x7Gyjw
         oTvN1zvnLVChi6stUWbsOAmBZqegHI6VcAA/5tu0gXsKvs3gJqPEMqU5KjmXGEqOqAWU
         4AMxQ2n4yTgXLgqP4HaP930JRq1xHm1pM+Z9u/gmTvNzg8dXychCLLfb/z/Gg9CPIfMQ
         kdDsH25WpEs7DbuL5W+KcEPnDD3ntp4dwIy7Xj9vzdn5htNwJd7AnSPPI2BCrV6F3O7l
         gHWw==
X-Forwarded-Encrypted: i=1; AL+hErGBLoDVvR2h1m5vLGs4yrR1wknbHBa41XLEyzJm0Z2zhUa33ekMM7htOGayE9pJsrJk6fDmljdWtGQlV3ZV@vger.kernel.org
X-Gm-Message-State: AB4q+uEKVHCA43FLJZecDi1xPX+jDUZxRdm6x8L8olUsaahZlfc72X5u
	Hni4+JIla226SAeKokhsqcZAhAK4BDewk4vEykJ6NzrDnV1OTSoijbOf
X-Gm-Gg: AZFdTZdCX/BVkkNDjd4AfGqRUqD2x6m+RcLKcvEMksMOi9JUJ07l/+DyHVoo1XKiAA0
	+oCetpK0ScXM0mK2yC/30SSevack/WAUY0P9jhbnz+o4a5SAcz6cTZLB+fIiYX8SDfo96JEVLdE
	ay00Rr1tWe7ZS7DxBm9VnSkRdzY/MC/tGw1seTui/CsNrnZzg5yIaYtU/6CkSuPzUOmmDnPU9Sb
	zoxRRQ0D0FFGPyyw+RbeB3/Ye+kha4PX5lpD5XJd8Z4MojZT5iMnbDNn7S/r5BGsXCtzJBOwKHC
	/CvZhLYYogcq5Ev4hWf9yJeN1sS2XDFBOIoW5SL50lDif32klHB4PyAdOkuLT8UVvg531DwGbjB
	VI5RSjd2qpAtiLGdQMhVNjaI9LmSkyI2p/O1gq9z4HZxgJifLljTwaKWbvqxGP9On8RUF0sxSwC
	tAN+ANiXVxyXls1U76wYwNSNxTbOV5VS0xuNmJ4Tc3AspsK/qfXOQZxdsb28dFXJYh98P06AyQV
	K1rqSQ6MS6j5Wvlnnq6wtBhWt7MViS35yxV3fdeVfRQA6H3iflnFQYQaefdexTd6gvPZsYMPnUe
	YwUmtxVa3Oct4BZP54M/BCph89fZ6Hxg9yNqv3BmbfP8fXB4Iu2+8avvzQARDBqFTn/In++ti9p
	9cQ==
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr6007732985a.15.1798823618317;
        Fri, 01 Jan 2027 09:13:38 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9659dc0e2d7sm1066851885a.42.2027.01.01.09.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:37 -0800 (PST)
Message-ID: <af62689f06ab32d1b21c8b429a7ef6e9.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 17:10:02 +0000
Subject: [PATCH v2 0/2] leds: qcom-wled: add support for PM7325B
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

v2 of "leds: qcom-wled: add support for PM7325B" (first posted 2026-12-27,
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/)

Changes since v1:
- Split the DT binding change into its own patch (dt-bindings: prefix)
  ahead of the driver patch, per Documentation/devicetree/bindings/
  submitting-patches.rst.
- Rebased on latest mainline (4282ca8931bb).
- Ran scripts/checkpatch.pl and scripts/checkpatch.pl --strict on both
  patches: 0 errors, 0 warnings, 0 checks.
- Recipients regenerated with scripts/get_maintainer.pl on current
  mainline; devicetree list and DT binding maintainers added.
- Patch 1 explains in the commit message why qcom,pm7325b-wled is not
  a fallback of qcom,pm8150l-wled (different peripheral offsets and
  interrupt; the pm8150l compatible could not match and operate the
  block correctly).

The PM7325B/PM8350B PMIC (Motorola Edge 2021, "berlna") integrates a
WLED backlight controller sharing the PM8150L WLED5 programming
interface. Patch 1 documents the qcom,pm7325b-wled compatible, patch 2
binds it in the driver. Tested on Motorola Edge 2021 with a downstream
v7.2.9-based kernel carrying the same driver change.

Leonardo Brstilo (2):
  dt-bindings: backlight: qcom-wled: add qcom,pm7325b-wled compatible
  leds: qcom-wled: add support for PM7325B

 Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml | 2 ++
 drivers/video/backlight/qcom-wled.c                             | 1 +
 2 files changed, 3 insertions(+)

-- 
2.47.3

