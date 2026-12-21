Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856714;
	b=XvnRo2KErjUqak5oO/BsY7/ZdZoqhYHqciwWEKxadDidAQprg/LrpInDnZVcfDCAL95B
	 6fvaAgd3YVfQBeApVgtgfxXhvjK9/peh1CbFp5c+yPtF43jPvX4FMetMUp4ygmNGq92S4
	 9h3SeL5bR1E0pEqwGfH30McjjXbzi+FbbxD4hJLC7oxEM95P7GLf9ZcT/lgleqRAmEzOx
	 MQCBE9m1jmYgxPd7QY/zNG7m9fktqPAaCa57gOZEpLqFL36Idm3kkXRNe4IY196LlHU61
	 kbM3GBHY5OAsgKLhDeux7nqZU+nNpwkmjb+H2Ev5nxjXmVsJ3yu9h+OgLJ8RTV4PXnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1sdDuaxNW5U4MQQc3dj0sSnbXyKjbS4Hsc9yd28BhoA=;
	b=kVDtai6SRQgzpbeoRNCsmxK04D5RgnsD7jzGFqqqZawvP8Ck7ipb/HspScukuo+ragwu
	 kPYMfSchjAQkyaBzs9Nswl2SgpNoD9+hQmCWtCAaPwLXZwzPuOW2GpHs+AV8WwpeJgP8S
	 qt4B/PSgg2MIlIgH3DAFDr2ENfdZ+EzAuJK4gCrAUoyGx+ACXx9ut9+WRY0bHxMq7LiKz
	 T1r6Jy0TMFPmlPxOxuFVeCNHNItW282zuBk9Q2rto1ciE30/rjccJZlJLIkNJlkUjJMWX
	 vksDWH8TQdt+9L/BZyYC5Yo/d9JFSsy24XBt8a2+/pH6aN70pK24SPc8a9wLRrIYOqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/4OfCXc";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF0D606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF0D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/4OfCXc
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1941517a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856714; x=1798461514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sdDuaxNW5U4MQQc3dj0sSnbXyKjbS4Hsc9yd28BhoA=;
        b=v/4OfCXcmw1C2le6AbgtZHXIlySE5cEag43QxZO09Y2MQiy7z7SKWAPwz4wmu6WidG
         XXNpX/CwyXNjhBY2SojuuzwJ/RrEiQgv+dojwkYhdS6kvWHkITsWXbZUjYBvKI26huyt
         resgom8cXQnkgRqo4Ybn7rMlyksqjeQ5WeCmzI8lHsf0BUHXhJxn23qiZPyYzLB2L4bZ
         LKXnCfu8LL4+x+u0HP7RJPv0ChKfDboVbr6HS1teX/itM279QjKi78n/yneaXN7Hq7jc
         Rc27ffHmhgEeUthY783wecPUJEjgy0JXuz/4QjxLls7iYrWpUPjxqzXLQ9XyvfFqMpp7
         uf0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856714; x=1798461514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1sdDuaxNW5U4MQQc3dj0sSnbXyKjbS4Hsc9yd28BhoA=;
        b=tY6eQ+TfVLHJ98gpVRII+k3I4zVBahG9CND/xg0SWqvTPNToZGaUPLSdyAw8r+E6ax
         lgLDSCkqyeMYV5ZU3wfc/0dCFZ4CDU2tmv7UxaI1vtGoWEbVXesiMH29HMrykCQQNqJh
         bHKP0QHsDnn5jJRyhYEk2BnkBo8Rtt3EKHKerXUkQy+05zqU+FMHJH0mi1jreL+WPgmy
         AUtYw04S8OeDdjbhfCohsdGpQ2Oq9P4ykR/Zmp2YQMvDzhJ7crDqK8ByZ6U+/jRu2rgD
         Ts+Uuknr8uIxo7aT0kaRrfigqwYAjERm8rDCdZyajTTXofd/2bPjk2/fFXKV+nYZ2eud
         hKDw==
X-Forwarded-Encrypted: i=1; AL+hErFyX81JcCT1l2DLsEDkzaJ5zlWLJNg1CSf09+iU4PzS6qORkijGUuNl6WIdQdwTAnd6b6BctIFvIuX2hHeF@vger.kernel.org
X-Gm-Message-State: AB4q+uGn88VnVr8QDppmceSyAYlbgHqGHDJdDOAC0/5YhnIK/xb+OfYn
	9SUlx+LsFNa/enENPg+C82RaYldK9DJno+BQURDBB6HV2HmtperKY4bZeS0ANg==
X-Gm-Gg: AZFdTZdf98LNgta6rPfqX8lOouxw75wE2dHH6qpuauejUDpKp7xYbtsKf5dbcSbceI2
	O6NCzREc6STnSEqxwFtZ3kpHRy7aDTH+TIFXK01A49ZrNyYeZA1Thvcb43KTkKQJBCmxWbkrQ/y
	17SUp+9SwfOUEXkZqhCnWE7ntMEURg75lscsmxIGvaIVGwX0Gptg5GTItsYhCGIn5IdRdWmL4jS
	pWkWtHSDt1OxptqL3B+AgO8Pt9XlA4tevtYTsJZbbq11nsjjdBUHLNbK2zibfBDQs6OFNvjEaaw
	D8ZvEMA5WMcOQC/2+UYi8W2PKvDDhGMgVZ6YPs2EEW37JMkb1EyVezpInq3RcbmC1gw5mSrc2oH
	5ag7cffr9NcdOe/NOOXuMFLTqCjLQmBAXS03zgphmyikcKH0qVB33wi9dAqOH5Q7pk3l/cGw4Rr
	yMLfz6vEMzbodFoZQxxenrgSLHdtByzp6TkbqGlInrdRZshjmmIInfAE4H+XAlwJ/O+JoWjkf5v
	LxMRdWPE0ZEicabYPn5N/dWfxBpiWybTYU++/0lrnBYrWdCQ69vB7J+hBGSyToSwIhIzRySXOBP
	aZjmu7YWJ/BmDdQ3obFBd/jNbQafgfcC2qUMa7YMMqVqBs6sJzTxTAPXU825+qSvx0zKZroM7ht
	xnKm2nUs=
X-Received: by 2002:a17:90b:53cb:b0:3b9:58e1:d521 with SMTP id 98e67ed59e1d1-3b9b69312famr4804199a91.32.1797856713370;
        Mon, 21 Dec 2026 04:38:33 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:58e4:e0cb:40b2:55a1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm3744392a91.0.2026.12.21.04.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:38:32 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: kuldeep.singh@oss.qualcomm.com,
	wenjia.zhang@oss.qualcomm.com
Cc: andersson@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neeraj.soni@oss.qualcomm.com,
	robh@kernel.org,
	sophon@radxa.com
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC
Date: Mon, 21 Dec 2026 21:38:19 +0900
Message-ID: <20261221123819.304339-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <dcedd3f7-5095-44ff-bad9-b18b3921971c@oss.qualcomm.com>
References: <dcedd3f7-5095-44ff-bad9-b18b3921971c@oss.qualcomm.com>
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

On 18-12-2026 12:22, Kuldeep Singh wrote:
> I don't think I have a setup with spi-nor booting combination and having
> sdhc_1 also enabled. Will it be possible to repro the issue so that we
> can fix in firmware also if needed?

The issue is reproducible every time; it also occurs on 7.4-rc7 with the
same test build as before (your v13 1/6-4/6, sdhc_ice enabled,
BLK_INLINE_ENCRYPTION=y and MMC_CRYPTO=y).

Setup: booting from SPI NOR, OS on a microSD card, sdhc_1 enabled in
the DT, no eMMC module installed.

> Also, can you please share TZ.XF version for your TZ bins?
> strings tz.mbn | grep TZ.XF

TZ version: TZ.XF.5.11-00751-2.

> If yours device is non-secure, then we can have engineering tz.mbn also
> for more details.

The XBL log shows "Secure Boot: Off" and
"OEM ID @ 0x00786138 = 0x00000000", so I think I can test an
engineering tz.mbn if you can share one.

The Radxa UEFI has an "ICE" setting (default: Disabled).
Enabling it does not change anything here: the test build still resets,
and with the LibreELEC DTB the crypto nodes in /proc/device-tree stay
disabled.

Note: these TZ SMC failures appear on every boot in this log:
  tz_armv8_smc_call failed, TzStatus = 0xFFFFFFFE,  SmcId = 0x32000403
  Scm command failed to get RPMB provisioning State, Status: 0x00000007
  tz_armv8_smc_call failed, TzStatus = 0xFFFFFFFE,  SmcId = 0x32000109
  ActivateTzEmbeddedSecureImage Failed
(the last two lines appear twice)

Full serial log (UEFI ICE setting Enabled):
https://gist.github.com/ShigeakiAsai/95579791d0c88bfefe7cca9756ef4987

> For fetching TZ logs on device, I recently posted RFC series[1] which is
> not complete but I am going to post v2 very soon(by today or coming
> monday) and that can be used to dump the logs.

I will test the RFC v2 once it is posted and provide the TZ logs.

The problem was investigated with the help of Claude (AI).

Thanks
Shigeaki
