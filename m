Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420969;
	b=X9h/gZz0d3q22tyg+TiMTurGnT9kHkCZPVsnfMe9T3O8jACuUrohiSbMRKcQfwACQCGl
	 mDwDvyjNYCuz3cbFuFhe9pI7AJ/gGBo3AfgqFSF1LxcZZvUCKUbL+bbf36/ON91UZC/Qg
	 9Q/dcjfhN4IAcnBi/QmytznRUjXFEqzGuTekYqDRCuG86YW6mmmseje82L2YQOCWtUcfV
	 C57KcNNlmSSv/uSYBQ4+bMEWtw7u+GGmzbisKZbV9fve8lCdGIwGGbiOVMuJA5xoz9kTN
	 WvdcFkPYRFEd4ofubsipWU+GN7NjaQTV/BXlmwy43UVWARGR7BSu3KQQkcMTTd30tzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
	b=v5mfuVPrQQHne9kUhccSmBw27tn0w/g9lPi0pSiLj6myI1mmZ/puLo6B39m/gQWCPjlO
	 T/bzjj0Q3ZyK3eMpcqc5PKrmZMXpP/0Bg9i1SLWcZZD91M8AKlLzR1sbCUbgXqF2oCL+q
	 /7kJYMs/o/MCtoGSibYhk/oJugj/Lq7FyrcBxz8reW0YDrbfElWN8aPFj2gnO0L938Zrg
	 BOnf0/86R8om5RAwT7hNJXqYbR14ffxgBk8Lqs+SylD4L+3SGwBs5V+8bLZnbQBzRDGsh
	 919kmgP6GXCZnlMM0GE9N5mXRpXqGgXslIczD9NewwtxczxTKZKy01TZ9wmuipbCwsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CplAadXQ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F3C606A688
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F3C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CplAadXQ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so3886997eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420968; x=1798025768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
        b=CplAadXQmAqG40+jo+O7G2k+QOW1oF8wItEpURazCbGyP0zjnSc/KZ3+e/fdLPFDlX
         6/VdrT6HofZ/Psm13yMdLIcdudda9e/lCE26+PE+jnoHTrf2U4rltToiLjfP7Q2vKCb6
         tynQBN8GYN4ugL3H8o/SkMykRKwRCAUXfbQfHInKQlScx5wI/Z+y2rTjqfOMr6uiys1H
         i0hnFiuiV5nvk0EngDfN48eIkaJFLcTZLBxIpqunsn774S/gmaQ5xkcNc6rozqzGI37m
         cpKeY+azYgV1lkTO6q8HMK0jmAHXEySNJrhb4Y/WTuT85V+tcBVQcXsUu7+YyJaE4MEr
         TNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420968; x=1798025768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
        b=XP7XZ5ZaWQ1z9adzFuu22QDulefqumsnGCIa/RTK8AaG/xVTxMBOSYNWDm0vC1bJXQ
         A6Ipq7WM71PNLprLI2w+3D2hcOkHayCmQ+tHkA5F4Dq1w8z7lwc4wAeQvhFXTSjfRdV+
         +GHpTKRmDcTG9vQmtHuA8CfkCXXVDiyKk9u4/MzHCV9gqOiDIyDh2rDmxr6IxbMqM382
         IWEUX7fE61PwkRChMPJ1V+YKMlIL4iYKkrJoMEYnndEaB05Ntbu5aL5mZMytH/r3PeU9
         yKtDD28OTvqu1s3Bd1rAq2fpg+adHfA/L1lwXiwYneHFte0lK9mi8g9ikXh3xefQX2hs
         WRIg==
X-Forwarded-Encrypted: i=1; AL+hErHGPejbas8K63rvJnp9NVU+Lc8VZ1tpxe8+v+qwvOgSZsnKiOlanXrD9YuXY6uQrZmvNIJqzZ3AQqQoaR02@vger.kernel.org
X-Gm-Message-State: AB4q+uEmRb13YTJSmPOwvkMOc8EmuS+x3S9T8fZHtj9386CUpXbvGIEk
	rKxhJnTgW/AM5vUGdy1H9Ex7hRQV7kx7vEuPc/j/+hgmoX3Tkyjb2gRG
X-Gm-Gg: AZFdTZemKxuU5jyvPyB9d4t2HmTIkmAT5fVF9zboyR2CrB0nwnlkKwOMQ+rhMARPiQs
	Tw/cdPRlqVbxHLzBV1TbMFaSZ2croVC01OgiSfW+w5JYQ0GsICNpy7kXX+GxQKwjCHzeAkuHuOk
	9DKYPp9D8NERorDKP0S6T/zEtrOeHcGf/Syj9JGPx22u72fLyyxoh8DH0cQiYu9EtO40gj0WqZR
	yYAO4N+E3zRt6+BLXjo1L/t3iTBQGV8zGN+KdjfKcnnOpOgCyxiyUdB7p49ly7AAZAjIWRamXKG
	9Oxl8CKoHAc2xAw0xGxeZYOcBKz+6Vkn8hWU0GsDkiEffihTQMm3bLSumUDo3Ve9PXKJ2x3VoZG
	mRtUxffU3iJK1Y13ZspBLA5gsOvFRrOoV/1KPOalDwrsKrW7xAXeAyOs48eu2IWKwGJRyWfgvdf
	1KsYKBCCgssOGLkRGozZa5u+QmaSgjw0FqnVzmW7bWemgtA3C8MfILPyzSXsDFtz44qlZmt/A6K
	JZitkKpqqQFvmivdnan5oJTnYqJ19etlOifceaw+MMm/0LpVkhWxSiVevRuvyER5SUzbiAcJVhR
	XDzV5XrW2+J1mKPsMmm1c9xJodrhJB0p37DErlPvjFgqWpvWDCZRmh8nqm/9DBP4iBAvXgao8vM
	v+zzk0A==
X-Received: by 2002:a05:7301:9c90:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a57804f17mr2534019eec.31.1797420968336;
        Wed, 16 Dec 2026 03:36:08 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:8842:f437:1e12:8a3c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm952961eec.2.2026.12.16.03.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:36:07 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: busanna.reddy@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev,
	bod@kernel.org,
	bryan.odonoghue@linaro.org,
	deepa.madivalara@oss.qualcomm.com,
	dikshita.agarwal@oss.qualcomm.com,
	hverkuil+cisco@kernel.org,
	hverkuil@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	mchehab@kernel.org,
	quic_vnagar@quicinc.com,
	stable@vger.kernel.org,
	stefan.schmidt@linaro.org,
	vikash.garodia@oss.qualcomm.com,
	Shigeaki Asai <asai.6265@gmail.com>
Subject: Re: [PATCH v3 0/3] media: iris: Fix issues exposed during decoder seek
Date: Wed, 16 Dec 2026 20:35:14 +0900
Message-ID: <20261216113514.4095376-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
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

On 11/25/26 11:10, Vishnu Reddy wrote:
> This series fixes the issues observed during decoder seek operations.

Tested on a Radxa Dragon Q6A (QCS6490), kernel 7.4-rc6 + the Radxa Dragon
Q6A DTS series v3, BOOT.MXF.1.0.1-00549-KODIAKWP-1 version boot firmware.
Video firmware: qcom/vpu/vpu20_p1_gen2_s6.mbn (Gen2),
                QC_IMAGE_VERSION_STRING=vfw-3.4:rel0059-6b205d3781e0dbd192a3ba6fb1ef00733bac58a8

- Without patches:
  Seeking in Kodi (using FFmpeg's h264_v4l2m2m or vp9_v4l2m2m) caused
  playback to stop for both H.264 and VP9.
- With patches:
  The following scenarios all worked correctly for H.264, VP9 and HEVC
  10-bit (hevc_v4l2m2m):
  - Seeking 6 times, followed by playback to the end.
  - Seeking 3 times, followed by stopping midway.
- Note:
  V4L2_EVENT_SOURCE_CHANGE no longer occurs after seeking (checked with
  H.264); there are no errors or warnings related to "iris" in dmesg.

I used Claude (AI) to help check my English.

Tested-by: Shigeaki Asai <asai.6265@gmail.com>

Thanks,
Shigeaki
