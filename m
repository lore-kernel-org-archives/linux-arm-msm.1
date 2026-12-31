Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728261;
	b=Qq5HvuBENgaIAqCzYjIPU+KPb3tfsbE4UedNwZj0Ys7DZ7lXVVad1Bja0k4c0tMgduiV
	 N+fyuQiHv6oL7asEkLA+l16RrqTK6VmF1b2Rr5/eYplfx+XN0pLI1i1o06nscLEh6m3I8
	 kbL/3aA+zMQdSD03V+KK0+i+3+N5uLn+KNbMfexnC3HYFX/UcBG2PhQRdn0LbwRccn7lb
	 xy4l0tvjMSfPfjfOyszqQDmeH4uBcdM8Yr9Mszdl+2xIPg3hwVLCNPnpaYRMaOELrHHd/
	 Z9jwohC/OTnDPmCNh5DFpgOQ8CxzF4vS+wwBf7VT0gt9tARr7Ag51Dvo3op53ClcJmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qy/eAm9jT+IINy9Db+UCVAs4G+Td1cN+WUWNrOE/Ejg=;
	b=xs8GxKYjuraRDNa5madiVaLnSVz5pfsg7bbZM4IfGyxn/+PSbhqwarSfUNX1jHCU0xiL
	 6CeM7uv2/fWBKbxdD6PnqUQlNsg6sF+QR6aXZWvbht412cIuMfu2n0ZIEvm4GuurDvN9k
	 M4l8sHDL6bpypOs3CGQMSxn4VclwBR+JH/nFxGZfbwRRaLnqbkpXjXA08RnSdv96T7RdG
	 AyUwjA+xZWYwSosSfnVUij8iI++Tgwv4vzEeON2I304Uwv1zlasWId7q9ScoyfxnFmryV
	 s6FURQCYNM7G4Jqa9jEVX4z+OVaK9J1wemgkFL/V5Q1irtMcSOieX0Ot5yr19Q2+dAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qG2y/GMT";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC49606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG2y/GMT
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so53471675e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 06:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728260; x=1799333060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qy/eAm9jT+IINy9Db+UCVAs4G+Td1cN+WUWNrOE/Ejg=;
        b=qG2y/GMTduQjzhoqsT72lmcIbE1yqobo6Ajghm6lL1hxdv2inzBN3ZAzkgrmh03q0d
         ybZaxlLVZjx6Nk/+cvcM0E91B5kd8FivqCoBJFaqkwV7DLLpDiLcapjAqE8IvktKlIih
         S785TmsWw7n6XE/cHGVxTAWoBr+c3i69YtF85hxEW9os2+j6NV0oxlgrZfC//nTDwv39
         WgxSGOqA/Wyi85vVcI5oGFHHmRIZsWFLUghgIzQddNVl7vomS+bRt8BPR5RZetDaB0BX
         WStCB338ViO/PBu04FEhW62xd/4MsTq8o+QidDgtptyf1R/lMrF9B8h1KA9u/M63bBtI
         R3IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728260; x=1799333060;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qy/eAm9jT+IINy9Db+UCVAs4G+Td1cN+WUWNrOE/Ejg=;
        b=YYbWl8INxTHkCP/yXPkhv71kxHCUBCRTKYGoWr05N7YdpTFpBh44ElPrMw8RO+SJy/
         271PM0FoC8roKFtdXfSHTkNJBJKRV/sp5azkRMh+dTHiOr7rgd4gk/0TRWG4XmsdceX8
         vKJLb8GwmqfcyFDSyD3fRb8lSN+LmjxCPGHWmOTVrzL8n5J3J3aQt/jqbtbqPoXxPbXM
         4V1h/YcEhQPPj7lneBnsV2LS0uruBVA488VgtFkkFXxFCv6kDELgVyKEHePnf6HbRguR
         rd4B/zvKIGrfSQ/B2Ykg4X+prh89YnrmlWZIEUjlB7juo4ybI20AiWoopl8XLGjO3t5W
         JXXA==
X-Forwarded-Encrypted: i=1; AL+hErG7BKpTEDR1sqxB6lfoBfplSiFcAVnac/Yagtoy9kX5+R2GbxPaX+Yq2rrDXBF0m48iBbf4wur1cIRMbUGJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHPKLK90c+qtmBYygulfCGfudGg8J5uf61q28rkFVgQA+whdGlu
	I1k2uc68Ugpt3IGmGntaE033gbJVQiMaukz071QBVduqoplzprO0LCRK
X-Gm-Gg: AZFdTZdxBztBp9s8fd5xHcbllz55RP2reaJ819EOLZSfZE1yFahqTzaos/vglSgoUpe
	U/35hng9UWi1lWHJ8wsgfX0r9f0KML1HMezwoECej6R8384rknsnzD2aGwZ4Q2HnNypY5VRjgnG
	nxg/cC8Zny5JQAQyA+8wW6QR6atqX0KxvleLjlFrVywdBbOMFRSLfAvub+0jHs08xKuyhtiZGnF
	Os+bHQhDKEBGIUXBgpIUwWVDObaWHm4yIFE6G5on0r3GGnnTHiltyBAZH5rtgrxQDk9NYv4LGS8
	FmX8A6B+2vHe5LJMgiazUuTgtZzlF045vqeEo3r3TtgZXpB+1NITpZIyHJ7EXjoEFL9UztANMdQ
	1qOLvxCOljYGnJ20gTzhsPl8Es8byEtgUKlhgoFQigW++FZM1KHSjFp0JVBS9d2C9qqBBWilnUO
	PGevY3mDA8A3LJ6wfvZzDIBgB8EzxG2OyuXnFEUCtlEKqeOH/lLN5Yro3IL5VfGvLlvRNMmPnBO
	Fvt9jLhdjHuZyQz8M2cxOScNMFICR9svAFQrWo8hzYibCxoyK1u8xGL9UHhg5rmsM1TYTr0fvQs
	thsAskmuLTgucEvoTnrGY0p3pCv4CoXVdS7DoXl9xDsHdaR1YS1r/3coyDIB4ovQ5S2JFCHNFdj
	EvaHANI0povfP3tsEt+3Cfuq5yJB+8xOcMAXqaSnBkkWeN/ZcB4Mo3A==
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcf85b852mr462694885e9.2.1798728259676;
        Thu, 31 Dec 2026 06:44:19 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm688759985e9.5.2026.12.31.06.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:44:19 -0800 (PST)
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
Subject: Re: [PATCH RFC v3 8/9] tee: optee: bind RPMI services and negotiate backend capabilities
Date: Thu, 31 Dec 2026 14:44:10 +0000
Message-ID: <T8-RPMI-review-p8-3c0f0da2458f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-8-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-8-975b574667e2@oss.qualcomm.com>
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

> +	rpmi_tee_dev_set_drvdata(rdev, optee);

I can't find rpmi_tee_dev_set_drvdata() or rpmi_tee_dev_get_drvdata() in
this series, in transport v2 (the one the cover letter links) or in
mainline f69035c81d74. Do they come with a newer transport version?

> +static struct rpmi_tee_driver optee_rpmi_driver = {
> +	.name = DRIVER_NAME "-rpmi",
> +	.probe = optee_rpmi_probe,
> +	.remove = optee_rpmi_remove,

There is no .shutdown here, in struct rpmi_tee_driver, in
rpmi_tee_bus_type or in the transport's platform driver, and 9/9 doesn't
add one. What should stop the async notifications and the signal bus
before a kexec?

I only read the code and haven't built it.

Thanks,
João
