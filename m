Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987061;
	b=e1KNzVstB91u8mto+555KYkDVPA2UF8r7Viv1QqgPAws3qe0hvW2QLFuYWOlImLXOo67
	 f6mG5vVyQgTUQ+bC1d2p18Qs6KZQ9MVRlRRbeokqgV71EpTMbvipadkofmRdzT7aCDc8s
	 xFGDI8z7XZ9ZfKwqYqQd9Vp0AQraDFyPTXZ7fsmMJLMNQuAA8vjhs/Xay3ZyCv2s0U31Z
	 tOFCkiu9drkBK/H/eKwsPuRFawt361OPalaIMKJu+QHsadLuvFMtOr6vienrZwE/cbj1C
	 Ym8aE4kv9Uqw3KKVuEBdci4lP3ZN49GAGeYNauY3qXcAT33ZqSrJq2sWRW7A3BUU4BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
	b=5OdAnX1tl+tm3lwKqAaMXU8OYZaRGEi0FcJRwkUy6fJfgAn8PTyyxzJiEcKQnPp6Skx0
	 LtnpabfIIxe2KE1uyi83Yq6DWsptMQZLRKk15sxwSo3XBg5/XPIKpwbc2jr3Mz9ecGYBL
	 zOqTMbRubu6vHfS30azQ9Hbv4tzmQNurdfrliBWpf8lLg8E2OHxpdBR8fUPO3PpcH/e/C
	 7QFiRWiHlQ94XnGqlG244te3XZIy7qogdahNSwWAS9gUV88WCPX1d+kbHnuW1JkzUxYFH
	 /iqPWNhbIXv1GL2R93ZIs6EHc+Qi1rGpx5GHphNUqJnhR9OAjoa/z03X7EC0RNzruhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QI9jeM5v;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804CC606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 21:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804CC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QI9jeM5v
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1492032066b.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 13:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795987060; x=1796591860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=QI9jeM5v9Xx4YGUkESmjsv2K7oJaQPHH451DOH/TZu/XYgLzFfMw+LN5/FeozUIcPE
         h/8EnAOO2j6sJxFEKW9CamKk3+MYWKMKa3dgyyb+iCJBJ2/lefT8wA4AiQwebSn3gGiU
         napaX7czDKhIMjtP4xdfZp6ifFe3zuu5D4xq+7JIgSBcmyab+Oo+NKWPCKutc+hDMzzR
         3UCjY0cLyIthquu1LPQ9lM9JNtr1k8/yRRAcgqg2yTAKYzfm5yBQOnyQaFU9RYD41f6q
         PSK2MgfoZVEa9hIMgKrFWwjkMbDifGp3nV4s10Z1u78GhcC8nLHWBIxOlmbMl7ROxStU
         GOww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987060; x=1796591860;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=0HjitIl9f382HJP1YAqp14m8YZxzDRbMy6YKvLFf1LJHLKJQQVFs5jt3LaXf4iBftX
         PGutxXuuKp0J3qpCQvAlZv23S96HPRd+RHvYGuZ03lrei9fKWRkWsShIDAyUOrDhOmXC
         5g7vb/kFX+VPJeYe98Zk4tnW5eUDeQOXBMaymNOvUm4/c9YOnAc9W88SqnecCDVdxYaW
         WhvQ9o7U34D1X7OnfiDsfjtBU4vqcNQVhDVflwjqePo8J5q2eqi5K9ij8Tn7UXgBaiKq
         M4OmCcfEYGgVDQ3COzyItU/99w4/mor2CrcnVxANDLxD2+b5aCkYC7j3nDp3YXzcLCFk
         JU6w==
X-Forwarded-Encrypted: i=1; AL+hErEeSGqrtQap+aJgVLza9Otx5zH8tGqxU4zIcG3E9HNUVjy53DwClkTj9mxNOvCP5SINoFb7+LssI9f1haBJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+pGhF2CAwbXYs1w2wH0tGeb7zt7BQJoTxro00yEVhS2eUwjOC2
	v9pDJ4acmPmdrtJMPZ2Po8PoMp6VG+JIrYpTnGxYBw05RL/FW8HW/mqz5I6n+4bXLbjPXCncZeb
	HhcuJe9ws
X-Gm-Gg: AZFdTZemcXwPCFABn00FN9ko1n5wuhyTsPnS5Cq9WDBoxX9fU102ELPBv1d+ThPUtDL
	ZJ/svMaz8twUZL1p+N3XmGUu/NeEzH2dnlevquq0tWDysMTjmjQBt9dV3us/G4VU9RgwgvM5ehL
	/oeO7aUHpbjdI1+g3VMF+rnNlsFt1Y09KMZYFEd8YwKH13mRj81AOvGxEund40+v9O8J4juo7hP
	Cl2ZRMX9cdfl6Zld2s1ZZRx+HBYRlpQYFT95fQWzQuIX3HoVXRw89sDbLeqSceTp7Tss1xLjocc
	RcEgBRlr2+CVPRVXfmAbDuFX/Af5K40jDUs25jLmOyHTClILxz6ym+5i4cBJT5wFvYrYUwfyV/l
	NzzWrxJfD4l1W9LIA2Bxixzw4Vfj2ceTntK8uHEY+8QlFNphV/piBgt7jlxVd+osb2dHVeyaRtF
	rKzhhgRTkOT5luKzCguuYgCDyofIi9L+IhBiv2oCY4ecX3oej7d+z/QhfOK1+FYp4BPC6Uy+/R8
	CcHwOFlg4eov/HWiWvcTPuXtSCWGyRh+Qh/v0+D8L6fDdFM0lU/nKSZF/9uQo2+akdIQaQN2LNz
	qAT7mSGRzr0I+aoULd0QYZ+6vntWbXBUiaU2nCBhX8P5oCrF+JXtM5Lh3oPjxtX0cx0B+x+WwH5
	eNJZMVlVFdVvsFcazCrveggvDNOngKl5UauwY+jJUDwhWshfOC+2/eIup8qYc8V5oSx/T8WOE/c
	a9hkBSpJu/1VoAUKa5GOjYw92lDqiEmnjgBWCT/VcCvOvugnZm3NR6jdFLz/xoZ5n5TOzpQkhke
	X4KtWxZcyVlhoY1IzQWJhsdSRBztzARt2FWVC1UwpHUFW+pfvR1KsVN9kLn0ZacRPKgCWiOUpyX
	CU9WQzjZAxuf
X-Received: by 2002:a17:907:ea94:b0:c29:f5d8:9c73 with SMTP id a640c23a62f3a-c513a9aa815mr2571198466b.34.1795987059515;
        Sun, 29 Nov 2026 13:17:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1070869266b.81.2026.11.29.13.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:17:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: george.moussalem@outlook.com
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jjohnson@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	varadarajan.narayanan@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH ath-next 15/16] wifi: ath11k: define userPDs for QCN6122
Date: Sun, 29 Nov 2026 22:17:37 +0100
Message-ID: <20261129211737.3072047-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
References: <20260923-ipq5018-qcn6122-mpd-v1-0-86729521a75c@outlook.com> <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Sep 23, 2026 at 04:05:21PM +0400, George Moussalem wrote:
> On IPQ5018/QCN6122 boards, the default mapping is as follows:
[ ... ]
> Root PD +---> User PD 2 ----> QCN6122 5G/6G Radio on PCIe rail 1
[ ... ]
>           +-> User PD 3 ----> QCN6122 5G/6G Radio on PCIe rail 0

This is only the firmware's fallback, with reset GPIO 18 for userPD 2
and GPIO 15 for userPD 3, used when the host writes no userPD boot info
(SMEM item 507) before the rootPD starts. Nothing in this series writes
it, so a QCN6122 wired differently cannot be described by any userPD
choice. In OpenWrt's qualcommax DTS, CMCC RAX3000Q, Mercusys MR80X v2
and TP-Link RE700X have it on PCIe rail 1 with reset GPIO 27, and the
RE700X DTS notes that without the record its QCN6122 userPD stalls in
the firmware watchdog.

> +	case ATH11K_HW_QCN6122_HW10:
> +		if (userpd_id != ATH11K_AHB_USERPD_ID_2 &&
> +		    userpd_id != ATH11K_AHB_USERPD_ID_3)
> +			return -EINVAL;

OpenWrt writes the version 1 record from qcom_q6v5_mpd's ->load() op
out of a boot-args array (your "remoteproc: qcom_q6v5_mpd: add support
for passing v1 bootargs"). Here the rootPD is booted on the first wifi
probe (ath11k_ahb_configure_rproc(), patch 3) and the record covers all
userPDs, so a fix needs each QCN6122's PCIe rail and reset GPIO in the
binding and one writer of the record before that rproc_boot().

Julius
