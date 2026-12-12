Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040841;
	b=z9nS7/Ec2l8OV2dE1//WGxlUxQ0l1CooaaoGQ5kPyz3yMPclZX3eykE/b+d09oVSjJrD
	 xLQeAyniXz3WS2xkGGJdqlHWinNBzJS1Kgee3rnAEEXBHPXSr4HLcxo45aucwFb/u+Gaa
	 XzKbk+8vy3vI+S1uJQsZLyNa/RzTqPiLsrFMTociVASLRUHNWBqf/JagLzfdC36uK3DNp
	 +usZS+/oTuJkUZVlHK1Budcssy+JhlpCoRBEpGE6xxbbEvTU/8UthsOosusZh/Yf1QsUT
	 90dVPuInynl6UxlwXtwLlx04bHdchTc7Pvj/7zybSc47nFWqF8Vl8xqA8W5/EKEPKsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
	b=I0WF+9/7ud3dLPnivmeJp+CyhdLdG/uUA1hUnhLu1FI0jlySq4KfX4k3e2tB+k2qEb9S
	 eo2Ph/y/yD9G3eMbyP9Mb1DogXCnOSSMFX0yxbjSbgw7zNJrRgPiAhj+/4x1AyC6bI2aj
	 Kq/KJArY9GUq+F8UKiVrdJ5fgR3U2SAJ/nqABIlhJ4JJ4hjwHbjVZZEv+WwNpI/cO9iiR
	 paZ85ik1qyz2D0qXLDpuhO/D5iDvPyp2yK6LGmxLhhWJoHvrDBImNb1CP2AP4QMOme/pa
	 nUbwWvpm8hmcZY2slC1zlT74I6PERdd3M2nEBmCox0uiJY4bLcz2bph1CLGHhkbyTyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWrgc3r5;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5ACF606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 02:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5ACF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWrgc3r5
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0b8a221acso2818085ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 18:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797040840; x=1797645640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
        b=HWrgc3r59Et95hM3VxkOgvCm935Zed9RxI3k9nu3lFGvOPK00c4BhaN0Nfr9N7qWsI
         5Ae88J0sA5oGFmzn3COzr1OjiWh+toqUFBoTRWBP6OQqu7ZJ1qLy47Y4wyAyTfeYwlNs
         40vuGqE/hX0C1vAXbwXVPIzdiXlp0G64qa0OFgmDhU2rh+sK2dl+srqo92V4wRrPM1XT
         6MDxWEtybp5t4WDX3hg54i49lqbmAWhrDs7xIUfhYLGLsQeVrZYX/TmdCvF3D7oSZfkZ
         XQ4Tuh479B5/RuZXFd2UYWMY1DU4n45SGY5stE36tR3J+DLPe8HAJtx8YhLL5FmbGTxG
         yo3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797040840; x=1797645640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
        b=CXzgQzl78I0h8bp15buPplBXlw4BfL8NVs6zOWNw5aQBg1jmYAydholqzbNGxMxlwK
         mPfcsN1bPXv5qO3PJX1xrf0dQx7GsGuGl1U4NTwh3Uv18CAvfYRvIg77bl8lgqO4vJEx
         sImbPnstazHfxGbUSsBZeltdYpmgZ0SDQjSCIxbkhqKvfE5YT3Nf03IlBm1B3RIAoc7w
         qNscxWQXDEcSp8YWQVeDOTor8HbiYNHzum61FnIJEHJaMK52/lzSgtWsnM3ZEW+9hRgC
         D+A9wvXECcIvb0MNl+IvTBjxw1gCpc97vKvciSdbB/ZwcFyrsiTxS4RlbhzI/pd3yWfZ
         mzWQ==
X-Forwarded-Encrypted: i=1; AL+hErFKEK7IYzJXPsmyiCAKABPINEBo9fTEvfDFjS0dkoc7xNhmHFRMDHwhpwqfYPGweFFZGBGJXDX88MmKe8SK@vger.kernel.org
X-Gm-Message-State: AB4q+uFWNS7jdhRYl0L8VNSIVx0F9TyWdVpkyzjJe92tfNDvcPVr6oFz
	UJ+K8M2eS+aeCc1qgzXyZlQEMpNUV3sRq0uqBquEwOTusA3veJzNCtNW
X-Gm-Gg: AZFdTZeTar84Cu66s4VGYmrYLW1o1j3hkZzlNm2dsuNRTFC+HeV/67VHJQVOFwyo1C3
	Kcm4Y74CUIQLaJmYaUKwLs2sgAeZ7naMUVwlpYXEICdg0eleDHd9E2mtRSdtpyod1gYMjaIJVwq
	CvAx+lV7XmuuHnW3Ro98+qAK70IMNDm2mmviMNLeU4ZmLQyvR47fR4Qfb0fo2y3kRvszDOKjdgr
	s2xO/yRGLB83JJzR0p1oBxyKrl+/oQRWZSr4krEP9njLLogSg7rmVxW0/EjI+ghbQmKp0ahJXj+
	DBWNPtdYhPzO51Oo58t59YhBKZNAtJj51QxJQwwWkiY0UASPFlkhjLHJzcGR9sm+bnzcrIl4vbI
	iju11TbNTNpCwLSOQB9Yy4kE0mGLqhpZzkCKEv94AhaT13s0G+weD/U49LLZkwLnYWYL/4eO0ix
	x40gRKNvfuoog30madszv/q10cuO/wlvuQJxKUTCT0JgCmqF5RijGXtBYcTgWXggHLifnNx79Vu
	e6KvKSd56ltAkW0sY05qoW44oq1JizJimLN8jlIk+g0NfIlB5QxdNkOQzYARJZZZiazYGqhnVK8
	UNFoIA9XFbTx1fYsTvDp0EJgz0DPVRNW
X-Received: by 2002:a17:90b:3e8d:b0:3b8:adaf:a9cf with SMTP id 98e67ed59e1d1-3b8c955dfa7mr4950035a91.3.1797040838503;
        Fri, 11 Dec 2026 18:00:38 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm3770084a91.1.2026.12.11.18.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:00:37 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: fshao@chromium.org
Cc: alchark@flipper.net,
	chaoyi.chen@rock-chips.com,
	clamor95@gmail.com,
	devicetree@vger.kernel.org,
	dmitry.baryshkov@oss.qualcomm.com,
	gregkh@linuxfoundation.org,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	liujianfeng1994@gmail.com,
	lujianhua000@gmail.com,
	mka@chromium.org,
	rudi@heitbaum.com
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support
Date: Sat, 12 Dec 2026 10:00:31 +0800
Message-ID: <20261212020031.798079-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
References: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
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

Hi Fei,

On Thu, 10 Dec 2026 11:20:02 +0800, Fei Shao wrote:
>> +#define VENDOR_ID_XIAOMI_PAD   0x3206
>
>Use VENDOR_ID_XIAOMI instead.

There is already USB_VENDOR_ID_XIAOMI defined in hid-ids.h, and the value
0x2717 is used by Xiaomi[1]. The keyboard MCU is Nanosic WN8031F, and the
vendor id 0x3206 is registered as:
Hongkong Nano IC Technologies Co., Limited[2]. So shall we define the
vendor as VENDOR_ID_NANOSIC?

[1] https://the-sz.com/products/usbid/index.php?v=0x2717
[2] https://the-sz.com/products/usbid/index.php?v=0x3206

Best regards,
Jianfeng
