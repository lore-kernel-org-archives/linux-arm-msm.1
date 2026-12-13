Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157560;
	b=tdfXQKinrI+YTUiPSD6cxyVlxnDCbqJ1a3433OVjv2P2FMtfbmFC7Fwpmm7ZQgh361KH
	 TeJrIWcTHeDvdskvmX+SOYLf4xUm0EEgI8XOhqqBs2nky1V+w4Pk/D3uM552OhYudxaI9
	 s4dtWELdMfIl/mVh6Xhk42FvKbX0YgE8GCKw7lvJpXgx5O2o6gD6Dgl+d3OPKu6XofFYX
	 bRDCUYFmJpvh6wOKEyQrMSMMdTz9FHcuZXk35VXtgLW5fNEsVfOPGTuPry6fdpSDltPH6
	 AA2JBzaCMN3NaMISunQ6Ot5ST4RHPGvxqYpMoHaR223ZPd3OREC0XmLDSdS1gLjZHoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IauKeMc/zu+SOczeApH+XHMR3mSEtsGzawhHqLJrSHI=;
	b=HNI7ZB53LBY+mk/0h3wno1zVdWzzNLS/diCNQChZBRNSUJjUD149KtSMS1WGcfyVHt3P
	 tWjmMC9Xi01/QniUIm66su381tN1jRItD2VjBpyjPpbTFm86Yd+wffoGRAJMt33Wp1B4Z
	 zlvQejjEOgdHv7070JFrKmdSbel2ypoM+c08LB0w/pLjuLGCnA/HYGc9LidlnIca2HzND
	 AGgkyba3gSCDUE8zFUjrU8h71LM1d8W1Lg+9Iu0278JgmUMNaJLd6ac5twRwLMxvFV56u
	 tKm9RMIny+fSsvkywpK86i+OuV34fkczADHkPUXYGkECfq/T+AjJROEgsG8vQWrjVNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6CD606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 10:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6CD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso219639966b.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 02:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157558; x=1797762358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IauKeMc/zu+SOczeApH+XHMR3mSEtsGzawhHqLJrSHI=;
        b=tfzwcPsY4uJoT8WCRUoQgkKh9aYdoHcOhHXKrB4oRC/UbdEvH8pxU//AJhssTqo6Je
         iFLNI9G9RdIvrmsy3fgEtaJ3LTYtkCJq3+aRsj1niHn1650emanUN6gB5qI9S0akb496
         yoL3BXWsOQwgOV2qrKz5N1iitChRHRW/l8uH6zQ52cqFv7dIJlVNdUnzqKdY5hVHc59R
         qDqR7By4Ohjz8dlGJiu33MQBzORZpqscfgIj3ucFjZ0Njkcu+38hiUBFvPW/gh1eugIo
         1MhPDLAoMGbypisgBfBXpkzTUovRZVWknvGAspU1PVCEDaWRUpisZtY5qCRCkjlYnGs/
         gv8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157558; x=1797762358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IauKeMc/zu+SOczeApH+XHMR3mSEtsGzawhHqLJrSHI=;
        b=l/dFEX0yUKx/Smi+75KqoZhhcHh9KOiQCSwDU8pLbjolPguD1Mx99GJv9cYnmU34fM
         ayxQnwZLhCzwOzSc6pJEqpg+h4CClnSc/B5fNO38UfDF7mlxVuq1KBSkE3IQBRZMAJd6
         BcZdFObYTpEiqjj/AUPjh6xkJOsqlQg+dgPGS0wmgZa1q/Wo5jLeptNl6/JsBB2RfgcW
         gidka2a33WNv/kHL8rtKSA3tlvJnpOA2BhjGGOh7C9myUunWikBsLvCi2gi95NccxmEr
         4O0uYYvJvixqa+evDCLnzV3/T2Puu4UMiHFZvWGDX+UTzCKAqP0x7nRlLWcKP0zFEsAQ
         uxkg==
X-Forwarded-Encrypted: i=1; AL+hErFcjX8uW4r469rklwrswq6gSLfjY32hCH4sGdbyMxpowNnWp58GDhogf5T9E0YpT2Lm7/8dVV/o+ArHWsBK@vger.kernel.org
X-Gm-Message-State: AB4q+uGjdbSo88+8muIk6sO9+ssNXGDQGpZFIo7xoNjQz0B+T48h7EiL
	2Iik9b7ofNOF+AJSJ22gWrpt9oTkcJNErgWvYhwt3A0A9Mr9v7GciXoQPpBFYvjnx6Y=
X-Gm-Gg: AZFdTZezxG+CAwCMqsVC7zdpyZ/rikfKckyH9iTlg4EOU09PrxSWARd+UuA4NmhCRiq
	YRBoUFYXPxWQSVsNnGikfANqtCEw7gLNgZTv7meuCUZBRFkawtcBACpr4m621rENL9lFTbDHyRp
	UnXLKRoFBBms0ZdtJ1YTPZdU4XncX9fPGXj9YyVj8Xr1le0NHVTFbiq7HlGAfR9FMnuPqREbsr9
	+uKIXPfvYI4uSaKvAF9w+DXuH8Jy8dikgMa0eDgpBvL9aGUENJ+hMRYg1acBkic0qnvx5AhD5WI
	VT3jBcJPFYR1CPQVMHgOGlXWmbwGdAqJSOZnBAxN7UedN1ErZ1Es9CuBV+hpjy2qw6zA1r7w9jv
	coZA1YaOVV1rdwPDdvkUxDRTzi4mDpbxIDrG4PEtwzJFNExj8XLQYhYoqwLwtnzj0DAvBnkx6cF
	ELVpZU+F4JPgSJE1ZjxEpMqUkc7PsaNyXS81oK6sZwxB5+PSoQtaUVHftWWif8231fYwglCzNpv
	QXTgk8zpWIANKNo6cWh/e4yyPlZX3CMHSHGPRJJTMJge6VaWt3HT/NB11RseWU/509i5SaKqlqJ
	5Ja6yd+NNjKCFc+PlbqebUCE
X-Received: by 2002:a17:906:730f:b0:c55:78a0:cf5 with SMTP id a640c23a62f3a-c55f39aef10mr195321666b.36.1797157557909;
        Sun, 13 Dec 2026 02:25:57 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:25:57 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	jonathan@marek.ca,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH 0/2] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Sun, 13 Dec 2026 13:25:47 +0300
Message-ID: <20261213102549.870390-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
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

On the Huawei MateBook E Go 2022 LTE, both DSI hosts bound but the
panel displayed noise. Selecting the v4.0 PHY configuration restored
readable 1600x2560 scanout at 60 Hz. A probe-time PLL warning remained.

The generic PHY binding already covers this configuration, but the
SC8180X MDSS binding restricts both PHYs to the v4.1 compatible.
Patch 1 updates that binding and its example while keeping the old
value as deprecated. Patch 2 switches both PHY nodes to v4.0 without
enabling them. Can both patches go through the Qualcomm tree after
DT and display review?

The visual comparison used local overlays on Ubuntu mainline v7.4-rc3.
A separate RAM boot on linux-qclaptops b46f2b89ca3d used patch 2
unchanged, with both board PHY overrides removed. The live DT showed
the v4.0 compatible on both PHYs. DRM reported DSI-1 connected and
enabled with an active 1600x2560 mode at 60 Hz. This second run had
no independent visual check.

Host checks covered the binding and the Primus and Flex 5G DTBs.
Neither board enables these DSI paths.

An OpenAI coding assistant compared the sources and hardware records,
prepared these changes and messages, and ran the host checks and
the automated RAM boot.

base-commit: 90a44fb36062b767370792952417b1bf5ba729dd
