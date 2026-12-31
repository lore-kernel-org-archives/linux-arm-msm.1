Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728092;
	b=tcw+bns8fRZq/QxbbJfJ/aQV/I2pKjinLQhZK/QkZvBF2dtQ6VuMfux63zn7N5kAy62H
	 v5dSsRqAaUQqTjYvemnpPFDNrnQFQ5lnk1phpPH6S8X/jdrnzAHykm9RciFniZzqTSjCn
	 fOz5ZXLDVdfz4q6c0q/zlc+c/Fwpt7UrjgzSqW0VximBmhD5PDx5BWMnR97KwQPXyj7v5
	 SoKmpPIg37heS4Sv5g+QZqeDU5wfiIljYghxz2x/ZGKIGz/h7hyMcU/h4AMbm5Cp/Yw8B
	 t7QAQRG38ewjJ5Jz/RAhD+t7H6HlaZLddKx3pdv0aGjGtBf9GSf1vTi9H3BJCWWVXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uNnTwnvfGGDY7EZWJ6jGmd7Yo8+8GdRztiLyX9f1/cY=;
	b=4qJWLlBQldHR7tUN+N+zKSyiV7JbyBCT/lT68N2lwpPrmV1WCJzqQyjFB7/LsLgk+bqn
	 4yOHmudNZopztbo3Uxzd2Qm+F9hgLDJLKDeD2J1s+F32906cBJ4Tfu1Y9lVnBqbW3OeUx
	 fbfpuOZ7hzG5u1oW06/XBrIZKobq//ZZkA+7l42Hy9YRHjUMJhxfk8xc20Yn/bvyyOYyU
	 EbcDBq84LLeIk1DX6JJBjJmC5meJ32WPBCThXs+l27bTFcD3AT+OXAaWgsaJQ1uwbu7oX
	 qlGBk29uYdv3lTme/Sw4HWXgKrkUySr/jw9sMXiSAhcnwFjhQRBcoY8c4aO1UOnVOPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTyEX7gt;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A01E606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A01E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTyEX7gt
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3117358f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 06:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728091; x=1799332891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uNnTwnvfGGDY7EZWJ6jGmd7Yo8+8GdRztiLyX9f1/cY=;
        b=YTyEX7gtVYi8FUZoXiWmrA08GrwjXMqbqvr+XQJywfb2vbzQIQXpASnmk54fU0m/rF
         OHdlXQoBgA4pjSQ18YzSV/oV879+PJukQvzP5pizxFwyOaiU3et1or68ne4TH+ardl8P
         SY6jKvaSVD/rgEjKV8GF2I5F6iezT4Vo60Iwnb5uLU9BE0Zk9SwPK0LbEkx5EW+pBtGu
         +Sy6PnxEnetLE4RXc4Bf5eBY05RrmUmy3pdvvSPvtw5wMj/x5USls/kS+vpJE5oxKYJv
         6JpziObuJulPAR//vWYzNdFOuArI3lHFgc6hR1ejaV6O9PQJTRkcsnqsNhB/GcOuykFd
         X92A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728091; x=1799332891;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uNnTwnvfGGDY7EZWJ6jGmd7Yo8+8GdRztiLyX9f1/cY=;
        b=PWm+IZgjhkLxNkAU2XpIIZ+m/QsMwx3MxAljJ/fwMMMQsKjrYV2+3/P2ZL8iRQCaPH
         Bsn8M10IU7H0sZ/0livZAXOjlz1lol0Zsc6s3tiqittSkj2a4a8fm02vgwOIPAmB4PR0
         MQ310dsoyz6ZkhOGkynW/e/7WgOAcAFShqN8wg0K/LDiv0u4WKDb65Lsql6UwNmrPgRm
         GXOsVK4/SSIGScxle9vzlm+LVwezCLYng6I35Mm/C7PxQcuQrM/miwsObtCvrVmG4WdX
         Xcdv727dKDeOso4miNgNTMIoTldJw4LhO5vMAaI0IJsy4LNgeO9KgRIQRmjOWap9ivN7
         YZtA==
X-Forwarded-Encrypted: i=1; AL+hErEsfSPlw0zXQz6j2Eq4Nu7d2jwSXfUwQEpUB8nhkVYOeQXBRcszqXijWfTN7LRxX+bq4KXWPNzoUwgEs4Pi@vger.kernel.org
X-Gm-Message-State: AB4q+uGS/SFeS+csjwW5GquFXsz5kjgJieWhzqpMdWDDor3vi0RN2ZVI
	eFPT16Vokj1ayPYo0t7Fq+VefpP2AOKpn9cYYTdJgL1nn/Vy4rQTRs4H
X-Gm-Gg: AZFdTZfQPBoRN20BZ3SLd56zo2aDcSeyjrcQyNNwZLP84Pl9XZtfu/l5fAYjeFvZOCv
	rF+C9oM4qqgZwZ7jMVm/Rwilx9tvqMQLGn3lXpzTkhQcKLe/VKmpYwa6QQ9+xFjXkV/GtfmRTji
	M08b8c+lQFo+DuRJKijXNEfSCXhVaWLY+DRW49gD7fra8huHSmA/YUPj6AeS7t0sS3JzjypgM62
	5xsjmHWkxelem/4GF6QjFQnDwOelj0ZcZvWOFskLuxgNdsLlLUuul+U7XJ3L1eqL+OSb++KY94n
	5H/Jn3npfnXc6IWNgE6Iem2mFPMvz9YXgB3TKxyb4hWU5ORNj7ZurSJW98MvzChGmWDH1auoqCB
	BGkeX7L5XNBWou+0ufJc9OMAHv1Mpyh9j6/EutHE8utuEb1HKsBBy8QYoLpJ1O8HSqXoxdEgUV5
	25dC+X50OB7C6XLSU1eSqi0JbjlTNNHB1DiNlH/R++lxRKCBwXmfRG2rPIhhAZ3W4BMhsyOWdos
	M5qjKNaWcIb48ZH76S/mtzkHeYDgM63FCNyskXFXR4Zhqp25mTYFD8yTNziiJuqLS/fTcHF1JBX
	lL66Ioyo/VGtyw74XzKYyu0hTekTHtAHY6/nis2sei/PnP9ztx4wtOwpiqC5Uh5uKkUggskaLij
	MsAB9HtNY4m2XzYTzPllwUFbHY2PEfSw+og1kJNNat3QNuapv5xxzTQ==
X-Received: by 2002:a5d:5f47:0:b0:4ef:f30f:28ed with SMTP id ffacd0b85a97d-4f00e1e60femr46161494f8f.53.1798728090747;
        Thu, 31 Dec 2026 06:41:30 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm75844127f8f.58.2026.12.31.06.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:41:30 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: amirreza.zarrabi@oss.qualcomm.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rahul@summations.net,
	anup@brainfault.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	marouene.boubakri@oss.nxp.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC v3 4/9] tee: optee: add RPMI shared-memory and parameter support
Date: Thu, 31 Dec 2026 14:41:22 +0000
Message-ID: <T8-RPMI-review-p4-5f932228c0c3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-4-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-4-975b574667e2@oss.qualcomm.com>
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

Hi Amirreza,

> +	rc = ida_alloc_min(&optee->rpmi.nonce_ida, 1, GFP_KERNEL);

An IDA hands out the lowest free ID, and the nonce is freed when the
parcel is reclaimed. So a new parcel can get the nonce that was just
freed. If the firmware reuses the parcel ID too (I don't know its
policy), the old and the new parcel have the same global_id.

The changelog says the reuse is on purpose, but this is the collision in
the spec text Jens quoted on v2, where he asked for a new nonce with each
parcel. Would a counter that skips 0 do? I think ida_destroy() and the
branches that keep the nonce could then go.

I only read the code, I haven't built or run anything.

Thanks,
João
