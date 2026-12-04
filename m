Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405994;
	b=XHN4hhl2U+GYCNAU1dayKq17V0bMwet1ty8Y5nzYVJRJ24SYpiJd6xR/ceBprvfSDHYr
	 jxWkJJzcmM409A5xihRkboVI+3q70GGJovCEro4/LW+iRnw0cDLktl+cAzBBeGLb6tp6W
	 s6aRX03ZlkGpn1AACVxrIRzQnf5EFFuCA+mzPMg8QoUfdQFliYXgWE5Rhnccs5qvFYkju
	 gC6AWyrrqYOj9aX+iSwSCDyfYpF8R9vr3NjrXxYNi7C/z7QqKtS74zA4A/maBWFGEgId8
	 rSakZPQoej6LuBDwaKh0QaVUw6PYJKo74UL2AAVR9JoijlbLL5DByEd0ybXQGiEbMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S18Gz7HD8RmKwgw5iunQo7uc/Gkfrq0mUEXQJgBlrXM=;
	b=VwSALTj21/7G3eB+3BSlP/pQ2xhcqsHXZLyruys4CTx6B68a5WZyYyh46GwTgqoHryp6
	 KVXch9dzAUP9G23Lo/flB2aQ5P6y7wq699vlvUlQYYIFKapHW/I7LCEbO/N4Vx0fMZgkq
	 pETtkWy5T8DSfO8Ui+XePcttqusbn0AJCmLlr9aee1d2aEvdWN05gnaXbM/jix1TJWQrO
	 X98Uz4DwAcA9JEpHkIge46aXtHyZZe11PiQmkgG0n7rsm0QxiYCW77PjUCC0lePOxPb1k
	 jvr0hQZlRA7xEyj240SLglAZ6NkhYVM51c9bAr0cVKZQSQ0zVXgxSXxHDzuAAe65ugQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J394kleT;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D67606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 17:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D67606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J394kleT
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5365d725440so10291051cf.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 09:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405992; x=1797010792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S18Gz7HD8RmKwgw5iunQo7uc/Gkfrq0mUEXQJgBlrXM=;
        b=J394kleTkORK2EBxR5iAe5mDpllDIKTYybC0ccTaknWIkWrAVOYb2dNISIQYjJG4i7
         pv9cvJ9sVotKplRARcuI9PRHwphPpQojTsLZ5kj8Q3kBL8Rm5HKihyDD9jXRO7URwBcN
         KAhwaNNoarGJenrB6E05EfOwXtpqWfU2bf4WLCIiDw0oak+cxjBXbli+IruGbgA7mFLY
         WIK68iThkt5sHI1LdoXU1Izyx+ipA78G9HXQozKuZqnaTfuedGJ1ocBJxyU5r5uKq0AE
         cWimgMZ/RtvYZDWHRaV05BVkRM5yjJtHtPZGps8/dHqVhZolyZxM1LgsEoPxUUGKJP2R
         d9DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405992; x=1797010792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S18Gz7HD8RmKwgw5iunQo7uc/Gkfrq0mUEXQJgBlrXM=;
        b=zFL7vIjOcxNnkjtvPd8Yc3xcz8Yn+hLC1jWFdWnvkBsC5JNnXzdkueavmrfQolxacu
         Gs0EXOInB0HlZDibWD72pgo0y24mKi9CT+1Ymg9Dg2dTzkut1Ywpr0LwRgbymFO8JjfQ
         oo8PXWQegMugy2z+8F3ioTdBAqQcK3wDASpk6oeDo8qhmdYsRqKRl6ydRkw9qokUUpuD
         I5bNbLc0gPkNtmK1ZTtQzVg64dog62pHoAcmzFrTnF46C2U67uOqtB9wjdIGnRUosJYl
         4V9e5Rqe7Hv4fR62qRK5J0pY5AAJMhyJb03KxZKxPzTfUvrAL1oN24CkvwDIxDQD0bue
         EFTw==
X-Forwarded-Encrypted: i=1; AL+hErHHUJDaSJGXtfx2SjKkPh3Q/uo2psf/UDkGOAKHyVVRlTYwx6rs5LFoguF7MxjivM/q1YpIB0avLuygO0Fu@vger.kernel.org
X-Gm-Message-State: APuU4Z+aHkpw5r389fTZQHGvZBf+vKRNr0tPseCQi9iQgsisym8ZfuFT
	+/wWOytSFjc5rC5mf7lxOXNBJpdfveEJd/x9UpstmMuYrOsXErquYoev+S7n0XA3aNHrp8W2
X-Gm-Gg: AZFdTZdcJx0K0w8JThBoecbgWbcBMU8+nAeev3/tVjMq+NztjdCsqohHtJhOTHn6kwn
	xHKgGuNQBbxxgViuiXV01rxitawALPQkk8GPhcV7H255TEMVc3pTAiitnGqi2iow76A1sTDZewh
	Q9DUYin7q7FZ8TkTNs/y9VCPbubkY3JYM+9CL7qNHnlRdyckrYD/3eEC/Wa1QLAXiVNljw3VgPE
	eZGk1ryD+zMUIW6e3+nhoLerfKhim+SDpTQLlBfc5xY1We4izrfv/Wr+uFI0JcgqNu9iAmhRZWg
	32s06qyQcYtFsItmAr3QpC7IP0T4sv/gl7WVrnxrcIVpMuQ3z5vj6Xw9AsJ6+AjWi4+1GvNxolW
	HYGvgrBKFxha72lcSVdjA4K/VCYoDbz6kaFPu2OifgheLWhjIiR6nwZt1N1zIlwXRm55OlrtzLY
	k6g+MIIdUWYIcByr3g62sL2+cnmIzkcytdalVMbfNSMHxFb3un5eOnv0FtwR9QQb0yzNioNPrUK
	xNEuKFudR1hEwfbmZrdne/xaADdZXKlYwI9PN7lLSaNMyXVCkBioKDBkchMR9kkxvKqA4ny0hz5
	v15mCLNKV/PxeQ9Gp8Xcj8cTClQ10W16JLlRvP1/2ENs40JCguprLKZyPKv6xwdOw3nwTFCFtIW
	vA+zN/6c1emnaqU6ZQYzycm8sMLYZnW31KnF5U6PcMHaYiKRtyA/z/41A1AYECISOqQt5sM2ceT
	431KpmePI0f8gJ8NMZGcQaNMV+PTATaZX1p3lEWdLpKYo7EE5D5sOqMa9jERmCbkWw7S5O+qVVM
	LVuYmB95hArr6cfYuAC1OYUbKxMQQRch0/d/daGa/0iJaWkHD7S9XZKSQRDA20riQ==
X-Received: by 2002:a05:622a:4806:b0:545:31d0:a4ef with SMTP id d75a77b69052e-55e38d6396emr42348211cf.55.1796405992469;
        Fri, 04 Dec 2026 09:39:52 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:a8d2:f87e:174:7c95])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e8d35af6sm12317496d6.16.2026.12.04.09.39.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 09:39:52 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Jesse Casco <jesse.casco@gmail.com>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: defconfig: Build the Qualcomm CPUCP mailbox driver in
Date: Fri,  4 Dec 2026 12:39:50 -0500
Message-ID: <20261204173950.21188-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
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

On the ASUS Zenbook A16 (UX3607OA), scmi-cpufreq and scmi-perf-domain
time out when QCOM_CPUCP_MBOX=m. The first SCMI Performance request is
then sent after PSCI cpuidle has started, and no Performance reply
raises a completion interrupt after that. BASE replies still interrupt,
and cpuidle.off=1 avoids the failure.

Built in, the first request goes out before cpuidle starts and cpufreq
works with cpuidle enabled. Build the driver in to work around this
timing dependency.

Link: https://lore.kernel.org/all/20261110200511.71673-1-jesse.casco@gmail.com/
Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
Boot-tested only on the Zenbook A16 (7.4-rc1 based). Build-tested arm64
defconfig on qcom/for-next, where .config differs only in this symbol.

 arch/arm64/configs/defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 5e14fad..374f7a7 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1516,7 +1516,7 @@ CONFIG_BCM2835_MBOX=y
 CONFIG_QCOM_APCS_IPC=y
 CONFIG_TEGRA_HSP_MBOX=y
 CONFIG_MTK_ADSP_MBOX=m
-CONFIG_QCOM_CPUCP_MBOX=m
+CONFIG_QCOM_CPUCP_MBOX=y
 CONFIG_QCOM_IPCC=y
 CONFIG_CIX_MBOX=y
 CONFIG_ARM_SMMU=y

base-commit: 57b1238da520b03793b7705b79a8eb233b7f1ad2
-- 
2.56.0

