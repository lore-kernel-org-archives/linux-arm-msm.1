Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074092;
	b=vipH8MM0dVRF6NQWVuUpYsyzLazHjyAAV5seByYZEeYEI3Yf6k4ikWm/dpVlWzEoRHA+
	 PmdciKJ0gy9H0EmFcM4RZY6pzcE0EDAvAbsBwp4TaMkw/U8USSTvpM66POECCNo4NsAqC
	 s/Bmtcvlhu8FTBIbzxYFU2BEU/lEEWZuoz/zPCGWJIhC/9OABzXAKcAJw8fozUM5PhKDi
	 wkyjvlNph+8MPgJ1CUVT/5fEP0JnhenPgWmVFwHhJcgJWPktzEp4QPKhNNWLr4prJbcpE
	 pudGHBeNQZPlxu+2pHPkhr+IBzuAjyPh5A5fbZoNV73S+k/pPBQifi15nzMOkH5AdhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZsJU6UYvvGYcXrRSx2rsYwVjT1UTn4NdvENrbP1WdEk=;
	b=Q2DMH9piOk+ScP1yBgKO+3d1FubSmJM/rEi3iluy1TIc67FDHtqRphiK7TRuLiRbYbbd
	 JftT0g2JBdE2B301Q76FHemOTgKSlYbKVNHiVT3qkRC8DoJ1hE75RSZv5r8UTwEarQLlr
	 J67su9VsBaaN9O+UoOdDdmfrmoVYCFVHEN56Ozan9xSNEa0M3nmlYc+hfDpTvnQR2MEPe
	 Nosr5dmUvnZhIPGEf0SxEb/f5FsP+nleOMi6I3z3GP6EQDLn2w9gN7xA3xp/HwsRROnPD
	 DecxIOoq6FWh3Sh/ZAdaVYwy/SnFkbarEkuX4SD1zRvzynzjjVPw9rK4Dx05s0RKhmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+wHZ3tU;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E2F606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 11:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+wHZ3tU
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1935687a91.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 03:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074091; x=1797678891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsJU6UYvvGYcXrRSx2rsYwVjT1UTn4NdvENrbP1WdEk=;
        b=R+wHZ3tUcx30GYA/yITvvTQk9xgfqGPL6uNB7MX1eWuJmpbyEUVu/DCHxwvj9fWidF
         mvDCYYJTeiLMNTsHBKHQMfGRaZOBQdV2/UlOMhZ+C6AEHMeEAk7C/tatIbSBOjxoFeeU
         dNF9UcseoJyKpYLFKX21v13cwJqrD0fgxM3AeQbyPCw2sWRyqjgXlh2MXHy95sM3sy3D
         1kCOCXsgiKfE3MoX7EQ9vTagp8ecPJ77R4wXKkLvED+QMis9+wIX9FKSZK8Ldp6GIvck
         8e3cfMLPRc8rbwp+RmWZtjWZyB33qjIvt7OD8nXgyJqn5JSwe7ooMq+rBpbTtGhnOlHJ
         pSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074091; x=1797678891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsJU6UYvvGYcXrRSx2rsYwVjT1UTn4NdvENrbP1WdEk=;
        b=KkRaMa1YfOIFt11z1iUybzlFOdEMg8JUpxq5+lIO6dqE6fsfGfQfVpgqwsbl+Qvwln
         2CkBvp0HSnvdXbgIEq53lwQ93syx/KJUjfuEDUvwYQ67794x4mpDfUd2QcsPpJVcjatF
         JF2Y0LUisAmkAXeYv0t28o1VOxj7J3saPAvJY7rKTU7MdBLco7QO+ZPoEx50fIsXO/rv
         mDhErapjCBa6P+a1zwUosvXeM5DJw4ef9vRVWjG9lvPxjM8Za3J2a3UqhwsXefMAUjCd
         kvrVfm+04cic8acYEa1hAcK3GACShpOAAP3GA7tByCjvX1uaPfU08pC84GJ44GFcsk7r
         wqZQ==
X-Forwarded-Encrypted: i=1; AL+hErF5Jwf6n+W6jmzoFHVcOlMy1V/kCf1BSKhxGXx9z0JdpqJYMhQ39KwohKWKDPqLKFePhqzEQFfKrVa+mNP1@vger.kernel.org
X-Gm-Message-State: AB4q+uGscl9MxzvNqVXn6O88XOniWNrd8SpIllpvNG7PO/PMsB1hy//q
	HVeUAIgHykBCX7s4yRNLJ3ZS9qYr+RZCDRxT0kQ9zUHyYa5x4AWblqOj5HVEZBFN
X-Gm-Gg: AZFdTZfV1o/Thf1oaPi2kzDQG69paKS008Av1r97mex6R9gh5G61mLhSfw2ZmkuIjcU
	teunqQ50jSIzIoRtmWNTVkgu36j16PzvkpoeNUBLnG56JDlzUTA37x5bKvFccx1nUVciRrHifpJ
	SFOpJqzQ2sjMSESi7CU735N103YMz4VIGwVSBUyT0Ywb5Vs1jIhs1hCFz6Zml1wQSdJ60qVieIa
	lz25lN8L8I9aAiLV4daQYHlvspZK+aL5oA9KtWD5f4ga2Ya2W/X7OxYvQ205m+NEuSFm05bu30M
	beAhkElQzfkXwVy+ApR3Qax2G62OtsT4Ru3CU5WiueT1SiYMw4f+RdtqBXITkmctrx/ckmLuafl
	cbNjmhoYRNDoJuAKQ425an3gC56eaHXgwbgHqMpgQPhYpi4F+qkKTOIcDZcxy/yXYsgK2yce1c8
	i/SHwfZ4CJsK2pSd/aNbtFT2b3GMEggkHUoaMBLfCz8j8W6SOojpAtkl2rnWP1LMeDcH9TZ+Qdq
	PA0qgaXpxorMUtoREdnRVnGFUkuua28c7k+csG0oHNuxh9Y2OzNPYf3sAAoQUw2K7rY06+i5Jlf
	XjHSX3LHJTo32rz6PqE1eptxRymqoU+XYvD3DciWD4k571HyUWH5J4Q7VKdO
X-Received: by 2002:a17:90b:3f8d:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b8dd738941mr907972a91.7.1797074091406;
        Sat, 12 Dec 2026 03:14:51 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:fc86:6903:8c67:e17b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm8122991a91.0.2026.12.12.03.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:14:51 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: kuldeep.singh@oss.qualcomm.com
Cc: neeraj.soni@oss.qualcomm.com,
	andersson@kernel.org,
	konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sophon@radxa.com,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC
Date: Sat, 12 Dec 2026 20:14:36 +0900
Message-ID: <20261212111436.1509928-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260707-ice_emmc_support-v9-1-701c86f3c25b@oss.qualcomm.com>
References: <20260707-ice_emmc_support-v9-1-701c86f3c25b@oss.qualcomm.com>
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

I am running LibreELEC on the Radxa Dragon Q6A (QCS6490). I am reporting
an issue that has arisen on the Q6A following the commit 2cbc3fca923e
("arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC")
that enabled sdhc_ice by default.

Issue:
With the device tree (DT) left as-is (i.e., with sdhc_ice enabled) and
the kernel configured with BLK_INLINE_ENCRYPTION=y and MMC_CRYPTO=y, the 
system resets during the boot process without any output, and then 
enters a continuous reset loop. No eMMC module is inserted.

Observations:
I have confirmed that the ICE probe completes successfully:
  qcom-ice 7c8000.crypto: Found QC Inline Crypto Engine (ICE) v3.2.0
  qcom-ice 7c8000.crypto: QC Hardware Key Manager (HWKM) version v1
  qcom-ice 7c8000.crypto: A supported HWKM is not present. Supporting raw keys only.

Subsequently, the system resets when the deferred probe process resumes
(occurring before the sdhci_msm entry for 7c4000.mmc appears).
This was verified via UART with the keep_bootcon parameter enabled.

Environment:
The kernel 7.4-rc6 with https://lore.kernel.org/all/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com/
patch series; boot firmware is the Radxa WP version
(BOOT.MXF.1.0.1-00549-KODIAKWP-1).

Workaround:
In LibreELEC, the issue was avoided by disabling sdhc_ice in the Q6A
device tree (with MMC_CRYPTO also set to off).

The problem was investigated with the help of Claude (AI).
