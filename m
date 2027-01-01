Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835508;
	b=eFWm8fRE1XNZ0VjPSoDq4Ynz7BYxnYxFF1jAEoXvkPzewFmiEJzxFfgYPKIY+glM1ZAK
	 KRUlNlXvjnrhnhBZs3PBA/BVh4BajE74OIRqeF7N5P52a+CxS9AZrT5Rq7RVlQrbYIIC9
	 3v3brbNUQFaD/viG4+HtAMCreUjxE7lFupB801sz4Gr6cGwdFee5ugj7uUg2rPvBmllwG
	 liEFK/BGOJj9lhBxsS0gkpe7mKLjRIk5ON95UKorU9031O4/WcBfYV4nH3bkrCf7gl5Vf
	 YMOaW109UrmRAc4OTiZDNHZcfbQJ7AdHFG9cxJhWifI9rUO5qKcfCp3ph9ZRBIujuoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=be6wz/kblydEqi4pyrY9V9orlx1ya50j/L1OQemfQKQ=;
	b=uAi4cbqpuQQMIfdUP/IZo4H0Qr3oNl8+WNKTigsnJf8uVFm8pvLuaaWus5X74AdHULC8
	 S6J7IdmVDVoi1BB94EoX/kv+yf0w1dY7ufsvbxjMwIoD8hvFY+ZGYNVPKJWNRC5RNQ1ul
	 19CgIYrCNeteg5DBEjaV1EOqG2H2Ar0bUgjF1cfHt+yy8eTre//U2Kkgh5anVMxGRpeSw
	 hU4VGnOCgRH2T6vAAzsnV+lsLoXU+Pop7JLIcyOJLm7KhEfXKuzoVHJt2Cwqac/doBXNY
	 AzMsl4eOz52ns9MwckXdIcfrUwhd8ZQ8NBD1R7oLh/sun1dTB1G6ppG4wsfRDFlOFNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJ0f43Eu;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DFC606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 20:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01DFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJ0f43Eu
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3630375f8f.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 12:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798835506; x=1799440306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=be6wz/kblydEqi4pyrY9V9orlx1ya50j/L1OQemfQKQ=;
        b=aJ0f43Euat/Y3nvTtK1E7mEKXhz4n2YXuyul3MvClKDL3ztijcteiRnY+D5OWOMDca
         ow1G1TbrtfxykTazU0NPDg8dZLQ6x1XQ9TLFAvt7euDZxa5Q7Uqryh7BmApxECap8Yqo
         brVzyhis3USQI1SasHFSu44mQHcannA27EQcYF0Gvz1jbPYvLUM1bBbrCFBtBYcfETRF
         Nda6Ki67T47q2EUWvs3iUbe1E5bnCaEjp3dTxNCdnOWUqjFEEbwZnS3Z9kQLLvc3Q8wu
         rTYAX0bhk1+1NeXUuVsYDiMPDHOi7cisZssqRiVmlMQu866iaUcb5K1cLdbq04EnylOD
         bgMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835506; x=1799440306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=be6wz/kblydEqi4pyrY9V9orlx1ya50j/L1OQemfQKQ=;
        b=kiXXwIJve53T37E/CAqfHs6LPlDsFOXQ1NY6E0BdNM9L/kabM461eoDNoHRnxlE1FV
         Q0dd5tE2X9O3WTUaThzcb0fah110Pv26FvLwB6bh72nzwxtuZ4BHfCsKNWtDaGxuEGs1
         EMmTt27wkmuXqRyZCidarDkLGcixOrWBGJesJOdlI1vvw+DDoUp8vNYHf22olYbsvuUw
         0LSYXxlIWXxKnMPpX+kFhDU8Kdoc9b7MPdf5mGGDP9Cdivt6YFl6zBN5jZF0B9tsi/bF
         GMiPToyvtR3+kbx4k1GcArE4jVE80AOeLO1eep+3ENZ7/DRRlwwOy1ntffQ4lr/ljT1o
         54yg==
X-Forwarded-Encrypted: i=1; AL+hErFp2oIuNdp4pWzAUIrHdfylKoAHnKxNZsUAImwTuGqiNwcp6hzmYC+uLPf0pJtuSqsfx9iBFWc1hiBIxnuh@vger.kernel.org
X-Gm-Message-State: AB4q+uFmg5AkHnsIXXsZPx+Fva2Jhb7YtumMuNKD7dR4D9rD/uKBAeGH
	Juzm84xLNjliBv37qBNeNg1uMZcs9iaF95K3YOT5/oLXXaPQsjAsNsoh
X-Gm-Gg: AZFdTZejWpLL8WWRyouWbaF5Dmtd78ypRaNY7sXkRCu7qdqXkUBnQhR0RpIlMLx0g1I
	Lb5TWtQkWg239TtW3vP6z5q0pc7mftQyfvsd/VOpYDdH8Gv5QDGRPSh01LIXpUuqjSxBYdRA0QF
	ABQMC8V75C6d1KaWyBv/bMOR6bC+N3px1Sdtq8Dby++0KJUmdy8r6z1HZTTSgx4b/AwwBBHzKU5
	uX/CY/3bRcSx796bqefmKD0VUkOkCdQ/PupICJp7qSUT/UXRBEmUxPzwdweAKKBS60ZxCvXNr1/
	DDjzrTNMDn39MVBwRi9hkVmoEqJn2HtAiyogb6wqKalcAjbwi7vml1eox1j9PwX44AGCbD+1xEH
	b1lYLv7qnaiWMnEsi8fMZdp1e3IBjK9TisTar28QWfMvyzLXMWvJ4wFz/Fcpatf9ya4Dg1mOkY+
	iANAtD5BCHeOg2XKIZtK0OP4AAU2rw3mmlDwGyXUdsKCsO/E3rOkHsz2kvPgNyRVULnt56cjQBD
	Vt4OpkQ6Tb+hjYDSlByIv8Sswy1fV9IJWnee5lvducCanUiVoc4QtW9LDLCJVmqQaie+EvhrM4x
	mNcoYzdgxb7ptM//ma7RsayUiudmdeQpmVpjNYHNyUfWEWXxgxP0IEeMCMYtURomNe7iUnWoeHX
	2A3gvsyx4bfEC4JAEyD4nAOOxuW+8SLvqsj5ngQqknjoew4AdWF4ToRwdSP6P6Xk24nKXzvv2nk
	SCkrP27TEQ3Pum0z3w
X-Received: by 2002:a05:6000:184b:b0:4ef:df90:e8a0 with SMTP id ffacd0b85a97d-4f00dee902emr48531180f8f.26.1798835506401;
        Fri, 01 Jan 2027 12:31:46 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm75876479f8f.6.2027.01.01.12.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:31:46 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: tyler.baker@oss.qualcomm.com,
	srini@kernel.org
Cc: ekansh.gupta@oss.qualcomm.com,
	shengchao.guo@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	arnd@arndb.de,
	gregkh@linuxfoundation.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH] misc: fastrpc: do not use the DMA API after the channel is removed
Date: Fri,  1 Jan 2027 21:31:30 +0100
Message-ID: <20270101203130.632944-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179880782715.805945.1762672129112989336@oss.qualcomm.com>
References: <20261224220647.289033-1-ramonjesusmiranda@gmail.com> <179880782715.805945.1762672129112989336@oss.qualcomm.com>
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

On Fri, Jan 01, 2027 at 07:50:27AM -0500, Tyler Baker wrote:
> I tried this on a Maili MTP. Crashing the CDSP while fastrpc still holds
> buffers used to oops in fastrpc_buf_free every time, and with your patch
> the kernel survives it.

Thank you for testing it, Tyler.

Shawn had already posted a series that fixes the same problem:

  https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/

I think it is the better fix. It keeps the compute-cb devices, so buffers
and maps can still be released properly after the channel is removed. My
patch leaks the buffers, skips the unmap, and still passes the removed
device to dma_buf_detach(), as the Sashiko review points out.

Srinivas, please ignore my patch and take Shawn's series instead. I have
not tested that series on my Surface Pro 11.

I checked the review comments with the help of an AI assistant (Claude).
