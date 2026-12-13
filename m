Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196150;
	b=t+0dtvF+0ijKwBGs1W772fG2ScgDIVkfr8VffuXHGEO80Vz4YJhlXN+MwEUJjmdZ9cqX
	 d8Ypnby2WOwm9ysfzvPl9mYlGzZVAWs7CW85VyngPVB0JPOgBiY70OGKXB6q1oA5PQf6I
	 audaehw2VdLh9ZZ1cOH9HGylVBmShexmgmYQbfYvjRVn5UXSDLtW65aoCdQX3MjhreUCI
	 GlBzr5JVs8ShT3rvhXlu5U1szYxPfcM03Pk7sNfu5W8Wo0ABhLDPeP6DrE8Q/KH/mdH0Q
	 YSHYnv9G+gZZaVpJiTQXg19/qpSxOv8n5qe9uaBrMRkbo9P4JOcaPWKTUXOD2wsm2oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i4xeCIn06112KA/mjrBEHZj+Ae/sjwtUqjsgelyBvpE=;
	b=PeMGTKJRltc64I09FDqZr/NxkD0KqDAXzsrTkMM7Tu7irxC1dimaRa1hK+Ndq2mhvA5O
	 LayqbIOdXaLQ2KqkH6Uf/6gAWo94inixd5Yb1whcVTel+6dUnaYzgF1Wnl3Uq/dMyocxC
	 p4juNywkW/HXgsaiIdy4I+acSKdLZeR6P4QeSJdnMX+DSJln2dg/uzzrObRryjqP+glLj
	 BnZXhC48upCb0pSjzy+y0iitmOM/LeUZKpYgJJAXGZT9MggaVJCqbtlcEuGArEmc6kg7Z
	 Z/aGpGPHJhNFXuntuJZq/U0MFjN4vaWu1P1mIHfxkFuBzRra1Zp7sBMPO7YZpgq66VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/PBlUBg";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E9F606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 21:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E9F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/PBlUBg
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55435ba668so416097666b.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 13:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196148; x=1797800948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i4xeCIn06112KA/mjrBEHZj+Ae/sjwtUqjsgelyBvpE=;
        b=f/PBlUBgHtWMowBKhnsp5TxFRYputuua9jZ8/dLcMZ+u4u1+CGEZPFIANFGvIxMJgW
         rIfW/ZPzr4sgpocH1xWyjds0mshMH4wxZTBvHKuZkl/p940bkKwxiLe77KAc6gBL9Mz/
         9Qakf0KlGBL673SC32GjA/TFSLPuPiQl0nC15OA/jxf8+8fCGzPXJ50KN17ZqTRkH1qb
         9NYpTZELuwk0aNA79AB87YKtG3p1QzekXcUVeblvCfkm3yA4cRP+30+wNSa708yX+apU
         xnvCSSc1pxfQvob6WM0KvlrhyeKinYRdNAm14VsI36E0VOWfGmnRuS2iWbFyA07I4BNb
         GwbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196148; x=1797800948;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4xeCIn06112KA/mjrBEHZj+Ae/sjwtUqjsgelyBvpE=;
        b=MvlJv/AVc1nMiNHrmwGweMvkR+hETHX2wtSE/L3/dqIfFCTCOSUOUMf67TVGT7gWJT
         sDdSIBhwrhWwpRGi+SpuoYUsWAcK3dC4HHKvV1FjK4fiGsn3OA/uo2zALYQ5kVgvAJk6
         /CWhFJVkL15/mXlZxNfi4ym5aDfzuOXTBX/fQN2DsNZTftgSV3ABHg3bin5LiYd23s3n
         e4CXQsYkxgbuS+T7QUYXa1I8xhtD0hHQ9cPcvF3It67USZrzdRe9T+YGBvVeoxqZxir7
         14o2R+8B7cYtnDzITD3+lub7VE3yvupFNI0MYpQ2NBLtm/VR5tw2soCOMBo9AAmgweGj
         pDfA==
X-Forwarded-Encrypted: i=1; AL+hErGRxFY+aidoMtX/yKZvg73xKRyev4dDnQ03oKgVrTTq1c35KNL7OtDEh+L2hFbOinEn67WOH5wdMrUx4MNA@vger.kernel.org
X-Gm-Message-State: APuU4Z93bqGKsfiKH/qpFAtHAiLzxa2NfzXRTRhHQcRBHaVFzXxeEDh5
	ms8LL0vFT3Pqk0WQa7ds9v00vya5snjPFdWwgIZJId+KGF24x9CcC/k=
X-Gm-Gg: AZFdTZfjIVDjIo5tDqA8Z5qg7yge83OmnGZZPt842zhqoMa66d16zbu0evakJ5WZzC4
	BeMrx0+jNCIomjUIANKmE2qsynabeg2oVq7evR6/8ldDTStrPwXKfuh2afgKBHLuyugTc9j6keR
	ehnko0MH86zYEuJMChxANoiEelck6EC2nnXQhz/1p5ZhRVAiZ6XnvidFRSgHWHjwCnZu0kSD6KJ
	Hpl3oYjff4Ee5JqFhsvfJWCKPzM9W+FuDOHAaMSkkkzq3Z0azWsR53p+xWkGKu2Qh5QvO51OoZ7
	AA4Bcio//Lacl3kF8BXDWlQvRGlnHvU2WyMDYlNZdG1JYhvYzLBoNL+cTpSWfJFb4Q5BDm6A0/Q
	j7XJkgXfxRkiKyjMtYB7bTmDKZ9E+ovVROmhw9zylA1a6tANfibaEHR+azM+S/dMzzpZHOddhcf
	dZj3Oye3XCZ9wwNgWRzRhjnhgF4hwT7E3vA6tAS5NSk3pyp8AFnGbJvtx9Dn4gDUjai3UEyDSDQ
	KywopnGMDIHNg0FnOAiLlbEFt0VjHfUWBK29qo18WNfuexqjn82Vl2K0Cz+O4y5Fu7I59GWFV6e
	7ZZeK5LaxEHs19A3GM5EDJV/pS0H4L5WCF4rYDdAf56t9mQyIHvkl/RfJaneOssOQ78+feq/FEH
	LvKbFVqQgqsmyM2ZIIK2ldNmByNO5eRKO6R30m9+qphlkcstA9DxgrkWhHsX3HngX3Q23uY6yCo
	CfktI=
X-Received: by 2002:a17:907:d8f:b0:c54:cfb7:892d with SMTP id a640c23a62f3a-c55eddc15eemr331815366b.32.1797196148341;
        Sun, 13 Dec 2026 13:09:08 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788ea1sm97762366b.25.2026.12.13.13.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:09:07 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: =?UTF-8?q?Timo=20K=C3=B6nnecke?= <mo@mowerk.net>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
	linux-bluetooth@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event
Date: Sun, 13 Dec 2026 22:09:05 +0100
Message-ID: <20261213210905.71686-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212220803.571116-1-mo@mowerk.net>
References: <20261212220803.571116-1-mo@mowerk.net>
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

Hi Timo,

On Sat, 12 Dec 2026 23:08:03 +0100, Timo Könnecke wrote:
> On a WCN3950 (F(x)tec Pro1-X, SM6115) the firmware download after the
> baudrate change fails now and then:
>
>   Bluetooth: hci0: QCA TLV response size mismatch
>   Bluetooth: hci0: QCA Failed to request file: qca/cmbtfw12.tlv (-84)

Reproduced and tested on a Xiaomi Mi A3 (SM6125, WCN3950 product 0x0f /
ROM 0x0102 / SoC 0x40070120, 3.2 Mbaud, qca/cmbtfw12.tlv + cmnv12.bin)
on a 7.3.3-based kernel by power-cycling Bluetooth via btmgmt (2 s apart):

- Unpatched (33 setups): 20 first-try, 7 needed 1-3 retries, 5 failed all
  4 attempts with TLV size mismatch (one left HCI_Reset timing out with
  -110 until hci_uart reload).
- Patched (100 setups): 0 size mismatches, 94 first-try, 6 succeeded on
  1 retry, 0 failures.

The 6 retries each logged "Frame reassembly failed (-84)" 11-15 ms after
the version read (when the baudrate event normally arrives, ~11 ms median),
followed by the 100 ms baudrate-change timeout -- so the event arrived
corrupted and the retry recovered cleanly.

Tested-by: Majid Hajiheidari <majidhhdri@gmail.com> # sm6125-xiaomi-laurel-sprout

Thanks,
Majid
