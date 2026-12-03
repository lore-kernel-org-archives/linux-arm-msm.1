Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302501;
	b=JCEyK9ZVw+9CHRLdPRqFG1gtfAiHLuAeuDqzphBH9fAVPKznJWB9efY4S/DjcAiIG23m
	 YL7UEscjH7BopFsVyiYpL9IguAe46ZAUE1hhGgGJXv7OxQAKbDQF8D7rzaBwUNk744UdZ
	 FTZfwfsn4Vo7MGeNZPsu5eOBoUShZPtaLC6wiVuTHceMW/cZs7AKXwyzQWmyNBU+fCqqY
	 1r/efARBiLUr4AgNrzYOfeSxzXZ0eyKKWvoNWRoLyhRe5dd6Bq8DKh2e13ghysuAU38j4
	 oKSi0p7gqwE6htzy2ypsvLnHTNkyGIZUbw+Z6KNfhIFVMhyZ54EYytykvEU6+aFkq8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N3ZSP68w4u6DkoUJ3zzELhbGBCprQNhDWUeCjHzJXM0=;
	b=q25KGqbdN5rwj8J1VBrNn9vK19YLwUTjDoM71P/VhqFyxacrsyhSqpGPmbeX8u9xT9jV
	 EpL+KS/2pmYQk8wAqGHaenYPxCdt4i3sa9rlMqkMytvBavh4cKKJVTdRxe7nvElCB6mAG
	 czx78yo8lAX3TCmDh/McDEtk83f1qnZ/AYKKt9sNk+iA9w0BwgfqLbg7FwrMc4NihkbxG
	 AUXQIsF9NIZx6BZk6Ue+EkhYX2cgNbELRyaLMRRgaAs4103/+f+NdS6VMkAGyxAN45wM0
	 LCBZXcuYgxfg9qwwgQk5sB+90flrkJDHxnA5iV8zF+RUuPmgryoeUyqXG0BhDaTfrlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kv2Iuug2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG3rks3Y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340D8606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340D8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kv2Iuug2;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG3rks3Y
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVgh192081
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:55:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N3ZSP68w4u6DkoUJ3zzELhbGBCprQNhDWUeCjHzJXM0=; b=Kv2Iuug2dxglEsn+
	p41Qs5wzGHhhjmNdbfe9X8d6EZSIhbnprkRt5N29XYuRDTGE94ugE6fxYpmTYmFP
	GMz6+vYFNvuO62/Bq0UxU5YVZihWtloJnMUcadfaf7wT6f+J5O+seRgoB4dvXILL
	AkjqHr+XyS2tCBLBNxkVY1caZY3Y5AilqMDcxfBQnevBpEanbCaUsloqDOxlGQYg
	JtrPilZ9IARgFFt/NPNrw+BAxjkNtkjlrUqcawxoaSnEy0wl1cWom3MNe3blkUvn
	2ezavt6S55aqlaOEs3iRxceyMcdlD9pxjJVUELIlFr5FPjzFFJEYfJkbBl3ucmLk
	tyhPQQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrnqv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:54:59 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so29846901cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302499; x=1796907299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3ZSP68w4u6DkoUJ3zzELhbGBCprQNhDWUeCjHzJXM0=;
        b=MG3rks3YyYZYtzf7zX91bgn2f4EFF/bUt2o3pCsfwDBPmypwcknCWk5XqWkSbls/8x
         XNsVT7ZLH0B64xDi6oU1Dv5ARluBWza8LYu3PB3/JVCBEEYE81lVOPhjFUhCj55q7Nur
         L7DDYz1pxhKNkfnYMJhGYoH9EKXazedZyw0Xz5XV4uSJQND+mR3qRzhVyn6pbOiTX2bf
         k4uCNP+Tf73+VC5eBvhtwshyzjsHgLqhZ/iJPR8useFykd8H3la2poQx2r28OXkpRLt5
         NrLB5PDTq91n2zri+1apTIIX1KCWy0OZb6GVlfjYgAp14aPQrBn/iEY4/vzwMRRELazQ
         ixCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302499; x=1796907299;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3ZSP68w4u6DkoUJ3zzELhbGBCprQNhDWUeCjHzJXM0=;
        b=NouwJy8lWfIfHiBwHQ6P28+rowNn4TxxKa1b8VEKwwJG+MIvoUguRkuQqytfMeo0v/
         Qy7a8hqr6CJ3DC9grjuFU9O7eGovCs2IeS2MTIVcZB+X0dZBmG3KphnSLgUZTLZnuSQk
         M9JqeGpPY8FA6J7q/aDTZ5y1g58E3koMDqWznGD6/Y4AXlKKpn4u5N5MQ//gzNw62O8x
         biijiiu1f7pdpO+1n0r/Qpxdc0RcqvKaigP4LxMYtzCu5A6bZYqMUcj9oW3kbrtYDuEL
         PFqMH0lQkWx6eofk5RiFXIZ4QOkVzGQD55E8bj+YAYgIyGGPU4/akJ9AhABomvusnsOe
         vtCg==
X-Forwarded-Encrypted: i=1; AL+hErF0u2ckaGsfJkUIvyS+vKaR9MoIlEzXhWUj3BbAdcqr/zR+YLejL9jckVqhae65ICPQqpnxRf/D+0Hrfxrh@vger.kernel.org
X-Gm-Message-State: APuU4Z82HHPRGUjQ1YQ8Wb4+YxJrZG/AsSlJLHMFDXdinA4r80njXN92
	h6NQNdERGBadTRKe1czZ7rw/SRPBwEQo6+423KBgGm8Ia+Qz0d4bBwU4GzDOBoBms5c2E1TLecD
	OltUX4Tmh8Ckr7+SaEXN8LmNORJgWHm1kId8mUO/WatmX7jqJjFTXDKN13XZKodXSMCfl
X-Gm-Gg: AZFdTZecd2pOyOIiSM67qPejr3n7jogHmTOg77sYp0PuHyuOu5r9OnwpyzmCQL4NM7t
	3UsaV5mT2EBLqcXyYIzohZaJwiqGLV+tXi+m1tqxVIdaLotCAKrKz9QlmLCqNbaoDEk2yD28qcV
	hAuX1Qu8iaSGMsN6M3F6VeepFs2c6A0mWQB4WIj9JHXOs5yaXmou0vC41OZfFTqKaOg2/zt6qgr
	zE2ib9cGwnwQx7hRc70FlOd7HmuGlIv8bZO1QEG0m2/1gizdxvYACdSPIooCiiIgCvNEmxln0Cn
	hg/0b/BjPX7kBhbcW61fBDt6wNAzr6XG2fnqzHo121T5Wur/57sZ3TMNa/xmSO3Jsf7ajR3zH6h
	DG23L2+QhVIVeCKnel74DtD/UtQscyMClmRlZmhnYCafKnrgG/1wsZwZSpQ+vkRpSD+NzkQ==
X-Received: by 2002:a05:622a:a6c9:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e2a9d28f9mr25883201cf.5.1796302499080;
        Thu, 03 Dec 2026 04:54:59 -0800 (PST)
X-Received: by 2002:a05:622a:a6c9:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e2a9d28f9mr25882601cf.5.1796302498396;
        Thu, 03 Dec 2026 04:54:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc2d97sm1441909166b.59.2026.12.03.04.54.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:54:57 -0800 (PST)
Message-ID: <33925458-dca5-4bd8-bd2d-0663cd18b11d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:54:54 +0100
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
Subject: Re: [PATCH v3 1/3] soc: qcom: Add pmic-gio GIO framework driver
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 9JAzZYBShbqkfmwXtZ2MbzoaOZgZ8qYz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXyRA6mpacGEOh
 /n6bejq4gRtxIjk33HwHClscYl3Xbyy9aQmrjuPwPxrYjk5TYgY3OiJnB0VUOQMScbYQvtwMwaV
 +O7pSI4dKOtaMqxbZNkZ4Vhh8kSL3HI=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b1166a3 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=YKf3b3oSeGsKM-ocnpoA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX0ESD2DrLehUW
 UEhHzp7IAjYwuuf32S78D8ZEBj0jqahUjmaCsLFG51jCXgnQpxflRIwnQuOt0EwCcI13gWoZr1J
 TIjQ4NBTQ9LIpZ7UpAvv6dVljlDWH4asEkdTmiLPMBQ9InkAiJ3dooEc4C92LITp+Z0h9vcs5Rh
 UJaBjfAh3ZkwsvDBC3ih+4plJtZdZJRsZuXxr5A+/jLVutxFf/IBjM+WpTjStl9Ieiqv58uPCXg
 jjMCcpLJRtlWGu87Kp+UCOlqSyOST7QnmE3Oh5Y8T4hk23VptLyf+UzC4i4AN7p5nvEkdpUuG08
 Bc//pPU6o3T7+UXF6XmgfMbUutjlHIGRNZDfGYibsJxt+iopYp5T/I6DGmSu17KWh7kZ7frptts
 GvfigGo07Q7QhxbfnFEMpOnRq07LIwSMZTM/AdxPB61ozjSFnKV542lstUGLeES4iGKLH1FCpDo
 zOmxm+11e2uQuYSAGpQ==
X-Proofpoint-GUID: 9JAzZYBShbqkfmwXtZ2MbzoaOZgZ8qYz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030051

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> Qualcomm SoCCP battery-management firmware on Glymur platform
> introduces a new interface which is called General I/O (GIO).
> It exposes functions through fixed-size register blocks grouped
> into virtual peripherals such as core, battery, USB-C, service,
> settings, debug, and OEM, etc. The data blocks must be accessed
> using block-aligned transactions. It also generates alert
> notifications which could be identified by a pair of peripheral
> and alert ID.
> 
> Add a transport-agnostic PMIC GIO framework that validates register
> accesses against the common GIO register definitions, and exposes the
> firmware register space through regmap using transport-provided read
> and write operations. The framework tracks transport availability
> and notify consumers when its state changes, and route alerts through
> a virtual IRQ domain while retaining their payload data. It also
> provides a group of managed helpers for registering GIO transports,
> state notifiers, IRQ mappings, and auxiliary consumer devices required
> by the transport and the consumer drivers.
> 
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

[...]

> +#include <linux/auxiliary_bus.h>
> +#include <linux/device.h>

Also need cleanup.h

[...]

> +static const struct pmic_gio_reg_block *pmic_gio_validate_access(unsigned int reg,
> +								 size_t len)
> +{
> +	const struct pmic_gio_reg_block *block = pmic_gio_find_reg_block(reg);
> +
> +	if (!block || !len)
> +		return NULL;
> +
> +	if (reg != block->base || len != block->size)
> +		return NULL;

The reg != block->base check will never hit since _reg_block()
returning non-null already guarantees that

> +
> +	return block;
> +}
> +
> +static bool pmic_gio_readable_reg(struct device *dev, unsigned int reg)
> +{
> +	const struct pmic_gio_reg_block *block = pmic_gio_find_reg_block(reg);
> +
> +	return block ? true : false;
> +}

This could be just `return !!pmic_gio_find_reg_block(reg);`

[...]


> +++ b/include/linux/soc/qcom/pmic_gio.h
> @@ -0,0 +1,153 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +#ifndef __SOC_QCOM_PMIC_GIO_H__
> +#define __SOC_QCOM_PMIC_GIO_H__
> +
> +#include <linux/auxiliary_bus.h>
> +#include <linux/err.h>
> +#include <linux/kconfig.h>
> +#include <linux/notifier.h>
> +#include <linux/types.h>
> +
> +/* Native access granularity of the GIO regmap: bytes per register. */
> +#define PMIC_GIO_REG_GRANULARITY	4
> +#define PMIC_GIO_ALERT_PAYLOAD_SIZE	16
> +
> +/* GIO peripherals id */
> +#define GIO_CORE_PERIPHERAL_ID	0x00
> +#define GIO_BATT_PERIPHERAL_ID	0x01
> +#define GIO_USBC_PERIPHERAL_ID	0x02
> +#define GIO_SVC_PERIPHERAL_ID	0x03
> +#define GIO_OEM_PERIPHERAL_ID	0x0C

nit: lowercase hex is preferred


> +
> +/* GIO Alert IDs in each peripherals */
> +#define GIO_ALERT_BATT_STATUS_CHANGE			0x80
> +#define GIO_ALERT_BATT_INFO_CHANGE			0x81
> +#define GIO_ALERT_BATT_MAINTENANCE_STATUS_CHANGE	0x82
> +#define GIO_ALERT_BATT_POWER_STATE_CHANGE		0x83
> +#define GIO_ALERT_BATT_POWER_SOURCE_INFO_CHANGE		0x90
> +
> +#define GIO_ALERT_USBC_UCSI_CCI				0x80
> +#define GIO_ALERT_USBC_PAN				0x40
> +
> +#define GIO_ALERT_SVC_POWER_OK_CHANGED			0x01
> +#define GIO_ALERT_SVC_SHUTDOWN				0x02
> +#define GIO_ALERT_SVC_RESET				0x03
> +
> +#define GIO_ALERT_OEM_OP_NOTIFY				0x80
> +
> +struct device;
> +struct regmap;
> +
> +struct pmic_gio_device;

Don't need these, we only have pointers to these, and the sizes of
pointers are always known, regardless of type

[...]

> +/* USBC */
> +#define GIO_USBC_IF_VERSION_ADDR		0x20000
> +#define GIO_USBC_IF_VERSION_SIZE		4
> +#define GIO_USBC_ALERT_STATUS_ADDR		0x20010
> +#define GIO_USBC_ALERT_STATUS_SIZE		4
> +#define GIO_USBC_LAST_ALERT_ADDR		0x20014
> +#define GIO_USBC_LAST_ALERT_SIZE		20
> +#define GIO_USBC_UCSI_VERSION_REG		0x20100
> +#define GIO_USBC_UCSI_VERSION_SIZE		4
> +#define GIO_USBC_UCSI_CCI_REG			0x20104
> +#define GIO_USBC_UCSI_CCI_SIZE			4
> +#define GIO_USBC_UCSI_CONTROL_REG		0x20108
> +#define GIO_USBC_UCSI_CONTROL_SIZE		8
> +#define GIO_USBC_UCSI_MESSAGE_IN_REG		0x20200
> +#define GIO_USBC_UCSI_MESSAGE_IN_SIZE		64
> +#define GIO_USBC_UCSI_MSGINX_REG		0x20240
> +#define GIO_USBC_UCSI_MSGINX_SIZE		192
> +#define GIO_USBC_UCSI_MESSAGE_OUT_REG		0x20300
> +#define GIO_USBC_UCSI_MESSAGE_OUT_SIZE		64
> +#define GIO_USBC_UCSI_MSGOUTX_ADDR		0x20340
> +#define GIO_USBC_UCSI_MSGOUTX_SIZE		192
> +#define GIO_USBC_UCSI_PAN_ADDR			0x20400
> +#define GIO_USBC_UCSI_PAN_SIZE			64
> +#define GIO_USBC_PAN_CMD_ADDR			0x20440
> +#define GIO_USBC_PAN_CMD_SIZE			0x08

Sizes should be dec

Konrad
