Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284107;
	b=Ik7mBmBdFNZ6wnQhn5ZlS9vOY73kIJHqNLJiOykPGU9iarT5xId+iE3w4xk27Dtpefgq
	 1DJYgm5GSHoetGPqVz3bCXShp7Eqi2faKQdDpzhCUPLs6He5YUyT6wNamvRUZVp9f6vB7
	 RH4PRHG4W393cwwfcMWCuJ/GJq3fBRHuFqhqWCSjqc9UKZM5PhbCzBwz0b3UhzH5Zn/xc
	 e0xhOu1b6kAbmtuu/Ir5toNfjm4LnfCM/VNn82CY/DRLbtZcWOOUY6dKaxub7wrVZjWKc
	 bGUHiy68wf0r9ZrHmeqDc7Js8Z9Wy1W+vFLpvMhhX+AZ/EoKiNTUSTaysit9JU7xUOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
	b=qv66c1ikGinHp6fsymd3ZfwX/DNyusOWZLPxJdeYqmv//5Ef8Ecyhn+22ydVkdk7KEL1
	 u7bnkwG2llUnlblkxQJBIuv2/eT7jOciqgCAlLHkHrujlC0gkbVdEKbI6xqZ40w2twDzX
	 mx8lFJHVLlJ+sA6nPgU1F4xj75eN1hVL/yZJTvrTpsZYdRbEIHzOwgm1+5hXDt/VBJ10E
	 sYj0gbiqCdBH+JlNpQqPcI8LLSZ4/knHHP2Mac69TYsotCHAVkTzQaRLjeQ2cTjttF8VF
	 K+4WQ4eptp4twVHBVQK0fymuUW7jwKXfzOygjBh21sog4evkScqZo8OgxD4zv029qvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkTc7C6g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AC7606A6A3
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 21:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64AC7606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkTc7C6g
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so5486859e87.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:35:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797284105; cv=none;
        d=google.com; s=arc-20260327;
        b=drBMIaGo1ud13fYgkcdGvX6ndvwKNUs0s1ptK/LeNdb1Cczn0KjjkXKsywt6ZY/m8z
         L/DxqoZVHMN+fSeGAGx/CNZZjVb9s19y+j2ibgmJhWqcyV6CR17nlADBJv7n6q+7s5gC
         RHSAvih56dN7DLSYQlpfow2/m9fshzXYe+VYEgKipnaCoYY0oVQ+wSpDXx/hGBjnXTUI
         MnTSKJvVxBCzhZjqkHZMytvkDM+UIDU+0SfhtYL6acy6SGSnkrCklbJFu5DzeOqfgKHA
         wOVLEMwL5i1frSxWJLSlIsCNIgLP1olwW3Hi8fyJobTFeghsgNDKwxZq+PciFX5LUm3C
         OCjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
        fh=AEmDCGEuG83HgRI5N8kB8xhgUAOMK2WU6gX1pMHLvzM=;
        b=nKICPijsEcE3dsMKz2p0oqxspb5b9SdSRrYyxooGReaZ3uvkkq8FX+4aFPEoP0jJGL
         JoYx7jogAjBzp5K9/gK4qXEGUO54Yxq/wSTYreng31oNR0Ym4HgLfJztbrSRmn2jjPsS
         mcRTyXICKEKv/tXh+HCbx0X3k+xS8TRQAAwsA/iq/AKZ3JzWJLxc2UX/J9BjiNg/PNws
         +Np3oEHol2u21XHSqkUa8NiM+Gxjxr9c19/fy6rtw+5+/MMFVVPzs/g0zqsyNM8fpPfP
         VULb9Km2Dy2SgCbGrkgTep+v3h2CbOcPzE+qzgIc3VwN271g5B5d6T5DeoFOdg+8Mga8
         kYwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284105; x=1797888905; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
        b=IkTc7C6gMWor/Mac224bqRBRArHAhwRyESIacanR0dYXG8GyVf1zqJT0yOBiydQIO+
         w3EMx+hpfnPw047sqpzOnHjAYrYUbv3arkavhgFH9dPQiadhalpbXbYsARPvmBIxO6Ki
         Hw3j3Mtn9zcuLqc9VgvcuX+gV4NFBKRBWZv4cEmaa4CUxbhDr7g9/a9oBkIphc176/2D
         gHCPwC/LXvrQrhukMQauOG0B7fAAsip9E6wjhaU8gW9AgjfiaSksN1x1l3oL9/zfhMSe
         OYXPfrr4kCzGU7ZknKF/QIg3BLlnJfhHwICdSM7+hrJ+Pcgh1xd3j5dkWs3RPng0BVHw
         +NpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284105; x=1797888905;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
        b=Rli0iKLiwidfqYOR1r0VBmDYAfq+EzGANSwOQ9QhSICvzxfavhz/i8aXQtn7NGXWM1
         QFZUupMUrMjCW2mbE5Q2VajqUz/m3I4E1jyqq4wpkCID71uFmZCsQcYv/MOffmnUtd6T
         sghjxVr8Roq8M1jr1gXijjXichNSXpUQMTFrmO8DTARAJMtUIczRuRjnO6B8miuJ4vtq
         v+vHA0hrfHqOeBNDP0kSWp6+uZH8KwXNVKMCg3gMuVYK9asm9K4fO+HRE3rRLFpej82q
         Sh3Ayipx1OtjfRrJDG8/ulanhQ3N8PqQcFxop6O9U0ZrOYt03hEtQw0WT2qSx+bOiZV0
         RGGw==
X-Forwarded-Encrypted: i=1; AL+hErGi9AmpIeWa4hBJlA9R+oDc6Nok9KvFeWUaez3YKK+F0pqSrJPN4LicNu2QiQPIVIJdQsYtORdK4Bs5u5UR@vger.kernel.org
X-Gm-Message-State: AB4q+uHG+UhnFTEF9IgZPa22+9j7iFnP1jJF03rjq+g4JE38CPNgOeHI
	GJottMf0d4R7u8kJWBnl6o5jOGhwf59ffAeBAtiJ2Ots+tL68GI5+4eDklHI2GtY80CtpJL3EUY
	eCPVdT6pAIN3s6nj32Wm6Nsjllq8P1XI=
X-Gm-Gg: AZFdTZeOj9kn4u+ezHWPx56C+bisTv3Mw7fUkzrLlmSiJ8np2rPFj8fQ8FB0SLQBYE3
	C5WrhnhJXU/C8/0IaAKERuJQEzde4AKbvzruBwXY9ohCnoAwr+KVn6mdvPmGLhDpVMyHTGmEUt6
	5N5EJSPVX+B2xEprJJ8qlH0iDw76sqoWQKXehza9HBbCSwMWXn7gpCpjiJrpo3lB6/oauGv4yl9
	lgwZht9AUUBh0kTjy8HF0XlK8eq8VjLIpBW+HdCwf6yBxLIu5fYDj1uOrJlDj0ckxSJfjffN3gq
	cZ2+GfdMXVph2cssQBoNwuY5xopr5VTIsLkruGe8d25onrG5/re4tOt4FvMsCU8/GaG3IIKBVyn
	4nkbkcuZxkqAwqGPjQqKW6nF0AsHgX9wPJsaJgiCBHi7UfsyrsgxgBlN/LSawZ3Zu9169eLI5f0
	/w/mqoDZMfAGV4j+qfD53+/Mxnb/5Imm/kDvV/Fw==
X-Received: by 2002:a05:6512:10c2:b0:5bf:a89f:d46a with SMTP id
 2adb3069b0e04-5c518360518mr1870446e87.7.1797284105305; Mon, 14 Dec 2026
 13:35:05 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 13:35:04 -0800
In-Reply-To: <179681961046.3148.11333336067239410138@kernel.org>
References: <20261206-qcom-ipa-sc8180x-qsb-v1-1-07c845ffa369@gmail.com> <179681961046.3148.11333336067239410138@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 13:35:04 -0800
X-Gm-Features: Aa3M54rxtLF_O_Q1QmXr_YGBfpSIWL5PwiKDtVzAcEC3y7QT_LIlreFIKGFecoQ
Message-ID: <CAPcTEm-kaHo+5pd3Qjacjoe7AfNJqHh7pHhj1rJ-Q61RJF4vVg@mail.gmail.com>
Subject: Re: [PATCH net-next 1/3] net: ipa: set DDR max_reads_beats to 120 for
 IPA v4.1
To: netdev-bot+sashiko@kernel.org, robertijtsma@gmail.com, elder@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:33:30PM +0000, netdev-bot+sashiko@kernel.org wrote:
> In ipa_hardware_config_qsb() in drivers/net/ipa/ipa_main.c, the QMB 0
> fields are encoded into val first. The qsb_count > 1 branch then
> overwrites val with a plain assignment:
> ...
> To fix what the commit message describes, does that assignment in
> ipa_main.c also need to change to |=?

Good catch. In ipa_hardware_config_qsb(), commit 62b9c009a862 ("net: ipa:
define some more IPA register fields") replaced '|=' with '=' when
encoding GEN_QMB_1_MAX_READS, overwriting both GEN_QMB_0_MAX_READS and
GEN_QMB_0_MAX_READS_BEATS to 0 whenever data->qsb_count > 1.

I will send a v2 that fixes ipa_hardware_config_qsb() first and splits
the intentional IPA_RSRC_GROUP_SRC_UNUSED_2 HPS_DMARS change out of
patch 2/3 into its own commit.

pw-bot: cr
