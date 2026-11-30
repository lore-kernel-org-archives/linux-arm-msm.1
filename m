Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058562;
	b=L6NMxxltBfg73sAMYOpyYJz6asVteLmXl/0G6poRH58M1Ic6i2qlQl6iY9ssNGnGIeVG
	 9nfFjrlFBpQV9NI2Je63OS2VlSRdyIbYXoO4JWPW2UsyCWGIGbp729L0gKXOrKk5PyKQS
	 D7kq0H2xc5WcSfM1C/QERPwfL6kwy1ZzCC3Mwz4E/ewnIcaynhg0Z5sy2KekW5ri9TnQm
	 kxdOrE0hA+FPnKrtEHeB2Ifw/6X/eNCCT+ZpA9ekAE90avdKkdigS1A51ulG5ud7Y1L5R
	 dpZ7oESMjoh2ufZxtPVENZ9Iv2KxuGSFeIOSjBUD7u5U03RIpsxaQuwPnjUri9luTeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+On2Dly6EFiJXqTYJO8yGE1lRBTzL5N1H6wGagbdGY=;
	b=Jj6Q8JLEwRBdZKcLpwzbiH3EnRLNEWwjhEq4CDDkUpeDlU6Y8wC1GCG1NgJFXd3NBZ4W
	 9BfKHfxuRSA/a+7g6G33bQcek2NBucXb4hxtmDEtXK69/qIzfdQcj7i8m1mLBlFDuM32Z
	 GnKpf3Z3MByovi3E90YuD2iaw2UviCLUnUJzHiXiOt1g/IBFNcqCnGly1yw7nrdi6AOi8
	 wU2Lxxoms1hPiI/1i3xHLBebsKG9NfSr+BCPV+jZvkJvalLW3oZY2yeXQ/4IZT6gAW82Y
	 HMo9J9BCUEOGZQg1GbaUFP13YEj9bWYSehD9+ktYHdvLUTMLN0/Tn3//XkPsHPsqEEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7tkZ0GK;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D591606A330
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D591606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7tkZ0GK
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so89595215e9.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058559; x=1796663359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+On2Dly6EFiJXqTYJO8yGE1lRBTzL5N1H6wGagbdGY=;
        b=a7tkZ0GKWroHYGs030VEDd7PdK3RvN6r6oJ7Tnfz4V6jf10W51ePKxNMhfjroaphxf
         NRLivnnwxtnmAf98uhx3PhuxQEQp2Nd6NklAx0JTj8IFCL7/j9/eyysw5Z850Q2pm1kG
         QEKq2dvSpshs3Kh9kR9uZUejzKpCbOrXiHY3624rQKtLYNSUM5n+0gas8BFlZ2g1xlF2
         IVykhcSnZz/JgFfSt93tBfNZi/8GIRBSjBxcr9sLGv6BNMcCpMjJiL4f2VfeifgHLtSJ
         KM/dCtS5lzMWW60sc1iGscFs+MbMBaB64//qIMop44X2yqhZynM9MmWk+c409VbEGiTz
         mBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058559; x=1796663359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+On2Dly6EFiJXqTYJO8yGE1lRBTzL5N1H6wGagbdGY=;
        b=xtXxZAW8YTdl0e3a+W3zB4MTw5nz//NoCiAxBFY8l41ehnjfB9s7+6cbHeVl3edyBH
         Htijnj6NBq+7EvxxvOqIggWGYnAhl5esKRu2bVjHQuQzCpUWsZaz7/XYqO83gVwjc+lL
         oJZigVyX8j0X9DcdHWQ5O7c3eP7yG7Jo35wYlUG2IBGwoMtFfUBXCi5oRZxSGJMsr5wM
         5o3Qg3u6zw3cJ45dXf514iQNDlLSqR+sN1P68bo82pulZU8X6WiyMhqTsYCLaYQZv2cj
         +bKhl8yJ30RhhnqV1cgkmyYXLq3gMIXmXy7INKU+v2RTD0ffy3RXGZfmqNRw2NcPJfAR
         uczg==
X-Forwarded-Encrypted: i=1; AL+hErFEI+8rrK/37YEcIPOY3+nYlZp+JDu7ip7wTavvCnpIkqdpL4KUYUnaHPpxh5VNPL5b8306vd0pjqJ+LCSc@vger.kernel.org
X-Gm-Message-State: APuU4Z+tUBVrPk0VeNtEhj6M6yLaa30KV41szz5RnbCnfmP4aCLDzMG8
	BF4mmzBvU4pligCoJ3DhYxsTPY3fyCaQeKvwm4JE3AlJ8ozWzn9Ipl8avyxazcNPLNA=
X-Gm-Gg: AZFdTZeMOBKkQMP2m5jd1WMTgVCncF11qnbJ0Pgxdc178hz6S4Cnl1uf3krrE2HAWON
	u/BwgdtKilIA1FRHEqpJOIlvbZK2uDxUvpnuCyCl0qH1FupdxDEZ6bqT20Xsru0Gidy4kiT9Dhk
	X/zxfnNERTkUt/VNxHnwh1LMUjfmBhf4/iyuy2rwTPLV+29Yr+wRqS3OTKVTKA2Zx0zpR+6yF3W
	GBuC8wSxpAYmGt7zK+E0jrCXgfT+0f9dIeJj4MLM5iOGwLLoUAXcuYzZXFEHHPrDUhviadhKpL8
	LthKa4XaFmqFx17FovXW8e5vjz7+BSGOEwERCfY7xNOe3WCXILpXE7uV/bS9CcRk7tAzrGV233U
	its83XacWVNe9S+bW+w8pgKiIThBLkxOIiwl11ISIKlAiOJc+BRUGhilnTa5FCFh1fgcq4Cf2dE
	+07NkFR6wlziRrI6jR5HSqUuM5LSRsTWwFzmNUXXwVK1Qb00Mb/nH8FNAxH028V8qxfaLf4Uu14
	q3k7s8mC5dpmduz+ALz0jLTpiAjPcsd98nl5g6j1uHmUZ0zrW2P3A+LKoG/7ELDsaYust9g1dqf
	jG3R5b6V/dmRLEL6cQGyZKy7oLnISaaOXrbUDxcp5knP0zKY6F4bs44LT2uLdKgt8137mEadmlg
	U/UZdwOgpLbDaBraUtL/yWDFY
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr721174105e9.12.1796058559544;
        Mon, 30 Nov 2026 09:09:19 -0800 (PST)
Received: from grig.fritz.box (2001-4dd7-b726-0-868b-9925-e1cb-3b72.ipv6dyn.netcologne.de. [2001:4dd7:b726:0:868b:9925:e1cb:3b72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009436075e9.12.2026.11.30.09.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:09:19 -0800 (PST)
From: Vladimir Kanishchev <grenudi@gmail.com>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: Vladimir Kanishchev <grenudi@gmail.com>,
	Georgi Djakov <djakov@kernel.org>,
	Evan Green <evgreen@chromium.org>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Adam Skladowski <a39.skl@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] Assorted fixes for icc-rpm
Date: Mon, 30 Nov 2026 18:08:52 +0100
Message-ID: <20261130170855.3784416-3-grenudi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260909-topic-icc_rpm_smd_qol-v1-0-6dc5b5e97626@oss.qualcomm.com>
References: <20260909-topic-icc_rpm_smd_qol-v1-0-6dc5b5e97626@oss.qualcomm.com>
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

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)

Tested on a Google Pixel 2 (walleye, MSM8998) with all 6 patches applied
on v7.3 (b4 shazam --merge-base v7.3 of this thread), as the prerequisite
of Dmitry's MSM8998 interconnect series, whose driver sets
.qos.aux_qos_port, added by patch 4.

Booted from RAM with that series on top: the MSM8998 interconnect
providers probed with no error in dmesg and no oops, and the display and
USB consumers resolved their interconnect paths. This exercises the
series only through that one platform's providers.
