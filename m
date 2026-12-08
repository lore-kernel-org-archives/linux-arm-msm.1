Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688624;
	b=k9SiM1lvy9cAffDGgDbWB1w4rq+Nrevzcg9ZPq/rqHswwQYnH6cfUiJDCHiP0WkM6dq0
	 BcFpuI7NGfYcX6L0hycTBzF9MtGJuWsn+gBGi2l1ObWlv7id1FINM0w4Jp6AfJr41xovD
	 Zggfz9Szn0dgrW5fe/vs1aglXybErbVakLQYXPOAaW0iNONh0jHKtHPV19rg2zc3c4bdE
	 1QoXcTMtL2Tu89rZQLaWkZG2Ch0amFmkpN5mGSC8xEsDCOswWezMtraAiaxjjNPkVEuN8
	 isgi/G31InFdiGoJFwCfhVuDBURVLuMF8KnGayvc5njyq0GwuFbgO125+Vfbr+DjkmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c4iK+0rZjH+ImXyMYR0RCYnVZWBddVdDWp2woUUunFk=;
	b=sv95J6K+NY3pXSfbgNMwd0ZRgCegGyBy5yZ2PnnXeFu9TtsXK/qap6S07YSfTpWy0so7
	 q9pqgcFhnqfx6LWtu11JknCPEgwwEIosMeihW29Mb2l7tLubMVbtYD1Z28onN/cKeSV/N
	 KEI1Q+Ebn5L0rZx6YTiPmCNvd8tks2/9ghwL4Gc1MySAl8h8b70cC52IztHBJdr3LEPFM
	 0bCb3gxB3iGOV8TEIJkTm05WZC5aCkdQS58WU5gcCYoB6jpsY5oXk/ZzPE4j8Hvh3jSRs
	 guAkR8gqT4ecGqK/beGgTzVYwbPcZotxdLJLo6wwHD58tBquPoAZXVAEJfFmVQd7Jvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L4L+y9UB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OkbY4/2u";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07EE9606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 00:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07EE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L4L+y9UB;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OkbY4/2u
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDLTe1299505
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 00:10:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c4iK+0rZjH+ImXyMYR0RCYnVZWBddVdDWp2woUUunFk=; b=L4L+y9UBQQpFOSv8
	Q/UI80upWvccMK/DrKAIfkVYz7xwuZVB3ChaAvkSkX7LHWkMvUZP2pmGyOVdmPGD
	+oFlLV4oriiiJZQ+uAc/Ciob53D0Kx+Rr6cvUOr5eA5UFtDNUFipPg+2Adxfdy3x
	HEacvGY3T45/6B8g3Y1G7RcvZKx7hGpxrPNgQ7MO4FPPx66h5a7MFFj9kdmhEIyA
	8gDzfRE980e0fhhX0NZHd+PJqF5WodmdzTBjxfr40r/hbWSRQloZiWK7y75O0tHO
	g4UjnLd9be1hrDq9mc+5mJADu40YRLuDhfp6CjqjZKzNNWFXS5+lvF5tCZwEqrRB
	bhFW9Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewb5gm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 00:10:23 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30c58d35c0aso538880eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 16:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796688622; x=1797293422; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c4iK+0rZjH+ImXyMYR0RCYnVZWBddVdDWp2woUUunFk=;
        b=OkbY4/2ueCVOFpn1R5tK0zax4EoaRPf8bE3HyN96xIbGSwWlefMVrjYGo+bym8DNDS
         VwNXovhuke0hpoEH38NzDwUepmAhCGoKLYWjJIv1yg2l7H46n9zJDQVFVcG3GdSMUU8z
         SwoTKYJPyJZRxtfeUtRk7yHITtVcKLWAUObwpDCORgMwbuTKNGs5qaY51F0r2yuCaxJq
         knLcHgEqGHxPpy7TgpwhJBuLFv9tul2aPtV2DyXFZnxh8MgaYHIiNKbQZ4iYZ2+T2lA5
         wja/J2go6bZYHAsIRJzfES8z7lg5/CQ/b96UkPNRppt6vyVH3Ogj9diqwzFPn75bofc+
         HXmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688622; x=1797293422;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4iK+0rZjH+ImXyMYR0RCYnVZWBddVdDWp2woUUunFk=;
        b=AkWzQ0bIzBlo5NEWBio7yM5jIXkRbrtS7hNDEkYe+vB8oKhMoXk0rXk20gSTGypxIW
         iZb6egMr9wv+aAP3KwxFjo5mKkWemsj76oom28yp+a6xCDaAAlZDmOKNz/y/cgfphYQ0
         7n8EAskC6AdASNICvPwkLThYn0yTz9iHe85oLpu+sddI4SWd1yYUyS85cL6WpuxxIPYf
         60SnYXMzHamV/2TyWMloqrLWuwS4ihEIhIRjReQ1xAkWniyelTaTxRs9G55RaCNWler8
         MbwuC23obQsvatE/tceK1nOOkZ/DKPzucRDRPCjVz11VbYuAGVfhDWPAwiFGBqZoPHTF
         BKGg==
X-Forwarded-Encrypted: i=1; AL+hErFfLKyfNt+jg+RRq0CYYGR35I05EZP7MfINQwA/yEC8SgG9H194Z22XmZDRgNDJPEtxeEOEzHVMEP2QlZz4@vger.kernel.org
X-Gm-Message-State: APuU4Z8j4n4dUwNDHRZ9yEwqeHWmvno/GiI8yTra+tU7xk838X9z5Wx5
	sJIkvSFE8l9Z/f2gzTOgnLvr6j4fSiERTEL1xCqU/mEHme8G7CfcMTTBCoGC+niVdcJZtMUpt6a
	PjwWmYN7wZG7+6a+gMYCP//tYMAIP6O7APT2ODJeuMJm7+ItZPgFpdZlugkWGdHVIhMzp
X-Gm-Gg: AZFdTZcxwLaMY7xCtpBp2vjG0ShkYEv/XrauD62e9vIUYVo1J8gq7t1ck5JCoEDv+fw
	RWm20cFj6MYajonCsNYCYk9rOndXIh/GLgDrcN7oL8yHpRx1CrZkRRTs+0i7Z2V0CyNmKhlw+Wb
	tYJif28dE0EmGf4FDLThzJjqS0DmWSdvxX9t/WqcO9b8R1SYEOnreIHLymF2eEmwnvwgVtswB6X
	iA81NOeoUk6Tt3poYsFJBsqS0NkQw03pzsR13WOfuDPh2aaroNm+eG06SRyU5zhCsUk+aYBEqQc
	uZXlNr5Md1/XqZt+rD3V/WPiSZ3KiO2OkSvhZB1+e+d7zXToeNxX04vQy551yzq8+cTwxmvPUJg
	D82wdO0zDZm41ZQJlC24TdoyKGd2nSZCI38HARqQAR/0d39hW+kyHZ9lPo71rab4yWd0I0O5ac0
	q1E1N6l1JVkXqrco8DppH7eqvo+UZukpNmYg==
X-Received: by 2002:a05:7022:b147:10b0:1b5:b37f:4934 with SMTP id a92af1059eb24-1b5ddeda317mr14265572c88.0.1796688622248;
        Mon, 07 Dec 2026 16:10:22 -0800 (PST)
X-Received: by 2002:a05:7022:b147:10b0:1b5:b37f:4934 with SMTP id a92af1059eb24-1b5ddeda317mr14265539c88.0.1796688621704;
        Mon, 07 Dec 2026 16:10:21 -0800 (PST)
Received: from [10.110.97.41] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm37282087c88.15.2026.12.07.16.10.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:10:21 -0800 (PST)
Message-ID: <275ec71e-7449-4e56-b1c1-a6b8e86ebccc@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:10:19 -0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] media: iris: Add support for mahua platform
To: Marco Ribeiro <marrbr@gmail.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261204000237.20645-1-marrbr@gmail.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261204000237.20645-1-marrbr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwMCBTYWx0ZWRfX9RGIvvdkgVO5
 YPfAbShC4+IVyNgWEU1t7MimiEe0tzhSVdpGbvx1Jdlv3FZbRcAjqWHrq/RSNsgykrv6jz3omcu
 xSoix7SB4b6wTW3gPps3bwxoekJd7sntTbCpkRxfmkLoKT3ymwdwFOP3vlgrUNpgNC3efzD7LO7
 W/0+eR6pAnZn05kMMKBxoMqbQDKURzyQXSLEkPBnRx0ARRTmnnuLcnxNVs6pOmzwBsnWduoh26h
 pjMeUzuymhvrXeBki+Ihb273nydFtr9Qj61scyGgZ7ljfNAqtpHnVh6oGaWdZ2CE+3iKNovgBMX
 D16ePNA+Ke+Of+oW5RQlK6jXQVx5BryuQovqoEc/F0FnVoKLar/gkb/KGgP6Qqpk7EMcZE9fqiN
 vxTygdTqPyS2ruqkkJQ7oxfdl3AM9bIQnBcltj0kGROvEz4xuocZXfX3+7tDWBJFRtSE7IOtEMh
 WoDDD0BBIEo714wmRJw==
X-Proofpoint-ORIG-GUID: bUD3BUF67Wp0-rigjZvyyQhptYofntr1
X-Proofpoint-GUID: bUD3BUF67Wp0-rigjZvyyQhptYofntr1
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b174aef cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=DGOCiVz8N2cEU1N_BYAA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwMCBTYWx0ZWRfX4Y3CoDo0hYID
 Gy1PwVeq0TG5ScO5PmHa3HaZCXpBcr5suWDMyn56Tmkwpsk5XzRFLnNWGOyT66/pEJVz/kd1U9k
 a0nDX8JcreB7ZmYGm9PXac6BpjjDQY8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080000


On 12/3/2026 4:02 PM, Marco Ribeiro wrote:
> Hi Deepa,
>
> I tried this series on a retail Mahua laptop, a Microsoft Surface Laptop
> 8 13.8" (Linux at EL2). The single-core power-up works, but decoding
> fails with the production firmware the OEMs ship, so I wanted to report
> it before the series lands.
>
> Setup: patches 2/3 and 3/3 backported onto 7.3.6 with the Glymur Iris
> series. The node is qcom,mahua-iris with your clocks, resets, power
> domains and OPPs, plus a video-firmware child (SID 0x19e2) for EL2.

Which version of Glymur patch was used here?
Any reason to choose an older version?

> Firmware: Microsoft's signed qcvss8480.mbn from the Surface Laptop 8
> driver pack:
>    QC_IMAGE_VERSION_STRING=video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d
> The ASUS Zenbook A14/A16, HP OmniBook Ultra 14 and Surface Pro 12 packs
> carry the same build. It is the only production-signed build I could
> find.
>
> Result: the firmware boots and lists formats, but every decode session
> (H.264, HEVC, VP9) fails at stream-on:
>
>    qcom-iris aa00000.video-codec: session error received 0x4000003: fatal error
>
> In an earlier run with the same firmware, a host forced to one core
> (vcodec0 only, HFI_PROP_CORE_ID = 1, as this series does), and
> HFI_PROP_DEBUG_LOG_LEVEL set, the firmware logged:
>
>    vDec_SetProperty_c2(2421): Configured core 1 is not supported, Monitor=88000800.
>    vDec_Start(2951): Configured core 0 is not supported, Monitor=88000800.
>
> WRAPPER_EFUSE_MONITOR (0xb0008) reads 0x88000800 on this part, and
> WRAPPER_CORE_POWER_STATUS (0xb0080) reads 0x2 with only mvs0 powered.
> With HFI_PROP_CORE_ID = 2 the firmware accepts one ETB/FTB and then
> stops responding. Microsoft's Windows driver ships a separate Mahua
> description (qcdxkmbase8480_ma.bin) with HwCoreId = 1 only. My
> unverified reading is that the Codec2 path compares (monitor >> 27) & 3
> against the core mask with the two bits swapped. The DirectX path Windows
> uses doesn't run that check, which would explain why Windows decodes
> fine.
>
> The vpu36_p4_s7.mbn in linux-firmware (vfw-3.6:rel0049) is test-signed,
> so this laptop refuses it (-22 from PAS init) and I can't compare it.
>
> Questions:
> 1. Which firmware build and EFUSE_MONITOR value did you test with?

I have used the vpu36_p4_s7.mbn available upstream. As EFUSE_MONITOR,
is read only, I have not modified anything from driver side for this.

> 2. Is the core check fixed in a newer production build, and is one going
>     to OEMs?

Patch 2 of the series already includes the fix for choosing the right core.
The session error is resolved with it.
I have verified the build on Mahua platform with a yocto build.
I had Glymur V9 as my base for first post and above for latest ones.

> I can test a firmware build or driver changes on this machine.

Can you move to v9 or later for glymur patchset?

> Thanks,
> Marco
> (Investigated with help from Claude, an AI coding assistant; the
> measurements and log lines are from my machine.)
