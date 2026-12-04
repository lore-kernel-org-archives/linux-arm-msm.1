Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342564;
	b=s6iRxI1jLj/Z2x9lRbmkE/1CN6ne9UOfBAYWnXWwKCSHQ7pqimvY3yybef64zrbQPV1E
	 ZylcR4NyDoLXr3Spj7RecuWhaZOxgO3fztIjXmfJdpQ5zt1VURjv0mmoUAyUP+M/tAvHS
	 kZAc/bpQ4gdSN6eQX1GfHUrbzf7nk8CgAl/G8i6a/0Q2ExD9Dl6sZUCpL7MrV0MywNWYn
	 xtCXwy7MBz4B47MYSajTRBTARUhz8zo9pcldn8f4M4ik8FkBvxAvtaSIvi0nxYU1StVU1
	 mthFUnPlSLLfAfmoQmlpGjqhs+O0C/KR9OEnOUKGCzllLOggfkFwZ09vTegUHChOvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=kIyAvsspfBK1JZI/c3g8g1v4T85t+9eLKb1ntpzmg7s=;
	b=u10p2XCkgWGYOIUXz5l60AiEW/Gj+gEScOKdqZgx1LpY0fX1zSdu3BMRaFYH+pTsShiq
	 GYBLi+JS7nhF54TcFKKbaR1o2+pffRg2eimd4tqkKaCq4ZzGPT0H+yWkfPbG4FJwGFns9
	 hmODOzdYbL81/tAEcqFx8G/2tf0LoKEaRg3iPH5GOJ/cACWq6WcS5hb3S2JBYFCHufjnm
	 ng8qDvpuWp+PAQb+KBDt7kmu8nI3+DnJ5nY77L4GodMFrQqTv/odiSfgk7ZIZnZzblH9X
	 PgTh0SQaTt12+6FwzixIXkXv8UdkGbfPcLgjmfhipzDHAOl7XGXOfzAPN70dorSneDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwMgX5FI;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251AC606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 00:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251AC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwMgX5FI
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so666814eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342563; x=1796947363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIyAvsspfBK1JZI/c3g8g1v4T85t+9eLKb1ntpzmg7s=;
        b=OwMgX5FIq4jkWAZt/nuCr/SYSlTp2Je5JPK0G0ZpNH1ALmH3BOjmYisJMVU5X/nzWt
         rgYXQ0x4haxoHXJ8jIGSXZTSU3RHkOyCoqQ9UDFf9xzC3ESCJyl2b0e0KcKobLSkrO5s
         zW7GfQktMbOfQC1/yRjtkxpcxQc+udVcBtuMV1sEXdJ7oE7SBl+nRx8U8UtEg97nCugJ
         dbT9zjzet6zNxmt7MqwqdwcgUA5bfI9uIUdUmqK2MnIrrO6oqgC0ZdN6nLv30ERecmTM
         Jp4g40S+g3nyiFyCGwBuEnz6aMdSH9q6tJLuI8Pz0VsBdqDVKv6U0lBFgv9utfhcO2Mw
         gflw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342563; x=1796947363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kIyAvsspfBK1JZI/c3g8g1v4T85t+9eLKb1ntpzmg7s=;
        b=zu60m3C4aPhgXoNdUys2ftJgPQGKFsH8/zljExl7RDGxN4cO9oggpeoPc+ZUpg1svs
         KJD8hxZAHEB2yaScd+FVSCa5/qwittQHSj1Y6lpFZ0XaMngUCK6MbjvL6m3oVb6tmnk9
         jjiG/uZKi1SZI5n/r83Lvb9aPqEN2Z9NQ1Frm7Y+aEPCCJg4/FcBKO5HsUmreDSQ+W2O
         puvd2VhvpGcmdDhELicTFxT2yZUepe+6zaIi8hlOGBzytheK4YaUfbu7kVB+rScDTmGA
         peyiFt7kGF38OtnkKymxMo92JU+wd8/dgbhsktIH/78ctFN8YDyHh4EK5jgq/WobZGYL
         WJhQ==
X-Forwarded-Encrypted: i=1; AL+hErEfrF3aHpVsX4gpRTgkmMq6eL4JxraqhmbU8fI8tVILuC+PLFzXx04eSK2l8vw253nMVdPig5U5xqspFSYH@vger.kernel.org
X-Gm-Message-State: APuU4Z+DYGSpBB7r7XYqbUGYUuH4v+qrIznbF0VhLfwAWAHQ9aI30mNb
	uguOnyCS5oGc5z8CFiUBIMgPhGEThS1aCVrcBvFafRZawMg/ui+WjT/7
X-Gm-Gg: AZFdTZclNXzFkIpUTRVcs9/9ITWD+J57oOPBlU3/4iesjyZGhbx9Vjtrexxj+KpDvXu
	cP9AxwpF219ina9AonpbQMbTbaiER7Uw/DuxFDXJi4yXMEYiusj1DIi/OhNX0lrtzD4oIjO5+n4
	cMLxuTUZvYRFM6Vca958LQ5bgyP2K76gi+T1bgdCjWphWmnxM67YnlFB0CD7ndthAfGchr7491a
	9vPQ84MDLlxeuXYc9ZCAguq9Di1Lf8Desvut6ofrv9AA/0oJ3G8vGMDti8DjqHl/xgHEAOQuZEu
	AjlpnD5J4FXU1+lZUP5yhpjePblTgmyywBpyFwVIYgRz/hTjJkSPQ471TJWGUqGODk/Z96EvtLE
	eGkfYSyiqA5m3oYxNXncGqKkj+B84UdiF6Ny/PwkdbXpZAGfVkt4N8vj838Lq5TrK+25UN/CtSs
	ZmCZLENRmLUxO8Vh+qoad38QSyj87+e4b59qUSjRKu7X007eXf2plW0XkVFUBuwZfF3u8wtAm1Y
	PM1rmU9l/DcUn+1Dx+SfeTNiJXqlJcWQGnxdZapK3viXdhqVYC/VuTkrH2NsMPXRAlN/Sa0sFMp
	77+xH2PSN25shvfHMBStKAi8i3z6fQ==
X-Received: by 2002:a05:7301:d188:b0:368:2548:c08b with SMTP id 5a478bee46e88-3875213aaa9mr348852eec.21.1796342563005;
        Thu, 03 Dec 2026 16:02:43 -0800 (PST)
Received: from surface.lan ([179.235.160.73])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm1259550eec.0.2026.12.03.16.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:02:42 -0800 (PST)
Sender: Marco Ribeiro <salsichad2@gmail.com>
From: Marco Ribeiro <marrbr@gmail.com>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 0/3] media: iris: Add support for mahua platform
Date: Thu,  3 Dec 2026 21:02:37 -0300
Message-ID: <20261204000237.20645-1-marrbr@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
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

Hi Deepa,

I tried this series on a retail Mahua laptop, a Microsoft Surface Laptop
8 13.8" (Linux at EL2). The single-core power-up works, but decoding
fails with the production firmware the OEMs ship, so I wanted to report
it before the series lands.

Setup: patches 2/3 and 3/3 backported onto 7.3.6 with the Glymur Iris
series. The node is qcom,mahua-iris with your clocks, resets, power
domains and OPPs, plus a video-firmware child (SID 0x19e2) for EL2.

Firmware: Microsoft's signed qcvss8480.mbn from the Surface Laptop 8
driver pack:
  QC_IMAGE_VERSION_STRING=video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d
The ASUS Zenbook A14/A16, HP OmniBook Ultra 14 and Surface Pro 12 packs
carry the same build. It is the only production-signed build I could
find.

Result: the firmware boots and lists formats, but every decode session
(H.264, HEVC, VP9) fails at stream-on:

  qcom-iris aa00000.video-codec: session error received 0x4000003: fatal error

In an earlier run with the same firmware, a host forced to one core
(vcodec0 only, HFI_PROP_CORE_ID = 1, as this series does), and
HFI_PROP_DEBUG_LOG_LEVEL set, the firmware logged:

  vDec_SetProperty_c2(2421): Configured core 1 is not supported, Monitor=88000800.
  vDec_Start(2951): Configured core 0 is not supported, Monitor=88000800.

WRAPPER_EFUSE_MONITOR (0xb0008) reads 0x88000800 on this part, and
WRAPPER_CORE_POWER_STATUS (0xb0080) reads 0x2 with only mvs0 powered.
With HFI_PROP_CORE_ID = 2 the firmware accepts one ETB/FTB and then
stops responding. Microsoft's Windows driver ships a separate Mahua
description (qcdxkmbase8480_ma.bin) with HwCoreId = 1 only. My
unverified reading is that the Codec2 path compares (monitor >> 27) & 3
against the core mask with the two bits swapped. The DirectX path Windows
uses doesn't run that check, which would explain why Windows decodes
fine.

The vpu36_p4_s7.mbn in linux-firmware (vfw-3.6:rel0049) is test-signed,
so this laptop refuses it (-22 from PAS init) and I can't compare it.

Questions:
1. Which firmware build and EFUSE_MONITOR value did you test with?
2. Is the core check fixed in a newer production build, and is one going
   to OEMs?

I can test a firmware build or driver changes on this machine.

Thanks,
Marco

(Investigated with help from Claude, an AI coding assistant; the
measurements and log lines are from my machine.)
