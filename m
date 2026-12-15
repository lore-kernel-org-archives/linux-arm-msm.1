Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329657;
	b=gC/zUctvywJXG670P2hyNa/zXv9uxBc3YkObp/yIO+52ge+VBiCSajRwvqUGaVNk5szV
	 9oaUumD/ETC+jqnyUKjyRgDJMFj20KRVuxFrmE2V9ANNJx5CyWu0+UN5vNHhVGS1xY5It
	 pOJqs1BBS1YrfXh4Wy6aGwkodqFlYc1+5d3WPSmluXAKyLwOXF8TyCw5fUERi7qrAouJz
	 3v04jgdsteDdjpjKN7TViVTslmj7kUtNqoRMp+71bA69d7KVKlaqgWs28Eds9du6cpe4G
	 lEsqXMuS99Wrj4ZJDEenQrWQuIIYFXLOLh9nvlOfEY/6QULb8mrkmAM1MVxgUVMBeDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mNXnUIhwS6TdpIDNf4sXJ0N3y6HrXtl81y64tn1x4kk=;
	b=h6YLUEiiWimwQjt6n2roIT7mIdKNIRn+ABgQbTZ2BYoWrMo4pOG4sHS+SimMvo0vIjEs
	 ROFEaefVGFndYMUAoqz0JGaYxEaW2RaGn4W4Cla6XP8aY+Ssz1WXKA+JtUqgskgbC2o8w
	 RPfkWJfdaLsmFCOPbL5HK3Yi56/F7xMqiAegdJ1NE6tjpxw50dXQcpM6igodcJox87PdO
	 R1x83eoEP1bubIclfyF/Z3ZoB7/bLz9T7OstTnQZU6nrnKR+nfKeUtEaEpxnGePMJCcsY
	 6RdFmaZNmJwBhGmwcgTZ0pNqRM5aCyxdMiPdS8RWAlompLLLGH/3EFrJiDwEW+94ohA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BlsMAU97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OiCk/YoZ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301D4606A339
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301D4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BlsMAU97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OiCk/YoZ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8edZs2932530
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:14:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mNXnUIhwS6TdpIDNf4sXJ0N3y6HrXtl81y64tn1x4kk=; b=BlsMAU978OKLkD2c
	S1uhOpw8W46uyLaVofo+Z7g+/z+OjmWSzrAtFLftB6zEQ7yLTs2EELkv48etKFpD
	c+HeCAO1mfcslXggDh9aFTPprrD39DaTyV1lRUq2GHceFJQAznRf/ZmhIEvQj4/M
	GYlVmr0ElpT7GpEVmMkID1M7NPREHCZBernP+o6GZpW3g9YOxpQ9Rs8l6CMf14sL
	DFXjN+lYUxBE8DHLrrYSF29K+A1Q5QQyiYwCKFXBWplEWvm/bjQW7S6FpXNFTlD4
	nYOvRk6vdCDi4NvVU5D3UhWliyTVBifaEmW2In0jvTjaV1K2JJc8QlxEJ9OW+aXx
	cB39MQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51ngb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:14:11 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so471487b3a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329651; x=1797934451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mNXnUIhwS6TdpIDNf4sXJ0N3y6HrXtl81y64tn1x4kk=;
        b=OiCk/YoZbFOwLV+F0inwbCSmz4l3sQ7IDvhFar0kWAQESymHRpvLLLCXoigyGVKKu0
         zNOeKH6+NsZrPXZZjXYW/74XTglPQDm410yfWJwU7k+xWb1opOyXjwP5XUNs/BFPNCsK
         jYLDBri86wUPZe0SJxnq+ppXZ/dYBbBU+Qgu9cd/zG9P554grx6ct8HaeFgMyknoJsb0
         OhhSgV1Ru7O8mIwL0FBDMlwhmbXk4rTHUP2KOiHHPDouX/P5hAcXYn/6WtuMFMCuYtUu
         o/JQfDuzK4FWZkgNILRa1MBE1CR4XPIsS+J1skQYYaZQJlsc8wcyrmk5i9wE7T9Hrc7V
         NmXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329651; x=1797934451;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mNXnUIhwS6TdpIDNf4sXJ0N3y6HrXtl81y64tn1x4kk=;
        b=IujZuJUMTyuf1h7hzzm3aqseCeIs5hwWfd6bwsGQggSFpABkdY/73s0sDb2da6mXX0
         EW+O4iBsK0R9XM1PlprDQ3ldpS5Srg5+Hs2HXdmoe7OKhydjD7tnUXTBZ2hYm0YZBW7u
         goqQ0M1u4APUb9ZwVqppgFGi9AOeTkbnHD1HjdMi6fdo37BFZgNhoy+b36QIVbMM4MvY
         mHYTcWhqYGL0FXOgMeUtiF8u9j0EZ3V7iDIJTgvYgG8I9Pfff/kiOlOmmUsQwKiZx5HD
         FlO80r9+U6z/mIWx6g4GppsOR6nnU9ilBXYQfTyYg73vk4eJAKBGeE7j4Uu3+p79pTm2
         yBDA==
X-Forwarded-Encrypted: i=1; AL+hErHP7RdRtugTRnjhldW4HMhzh3Rmfh/jXOY7Oa+m5GTGmFwgVfu/6clSDte1jOn8yfnODf3t/IwaId+2JZLA@vger.kernel.org
X-Gm-Message-State: AB4q+uHCWKe6ees2WspoXJk0txshhh8i5cidh+QN0fZ0EnRgggbClKTf
	0EemCs9321o9VM7Yur6Nx3g1VNNTsdqoD2eNA2a9nldaghdcK5lJiCrEbYqcZZBrkuxjIRzEDpl
	PIWPCOitHO40lgWbgULdWCtscdbynsLEzU2/dVtzHjkIAKmctTLRNNmYagyO1sGfwmZXn
X-Gm-Gg: AZFdTZcvo8B4B2jIw5kO2CLKsHQIkkgENUL5QrSUage5sf8OYumayT2HG4YqGJMVxls
	FbZT8hGmxUKlR8qJ9Rdy/3p/yc2FBheS/+Jq3uQAvcPrez/rPDHGCya/IHsjijaWz6BtD6tDzJ9
	1DDybHhhNns4WWhZBJRjK4NqjV6i6NM625jdJFbVyeiGX8OXEH1nQsJVNIiAhRlZTPnCO+D08m2
	/LEI25T1fAB3gS4YkH66xeKQkQurs0/qBJhjCZHZ5vU/AL7jVUbIxPtrBBV4bBWBomugHs2xcA8
	V5gIdtGknWFzEq75AczsYS4X+JgvgiCKJ0YzH4V2lpvHe/7syxZ8x3BMc4fXaRiEBteBdtFF5gO
	LLSKux8hYX49yFVFRqYgibZaZXttlwUEP7UjYwvsQQ7egC6QK6KniQ4OdITs7po1ndcFGE06LX0
	ChpDtfMNyrm7Y=
X-Received: by 2002:a05:6a00:4c19:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8e9ea8c0e7dmr7264172b3a.34.1797329650926;
        Tue, 15 Dec 2026 02:14:10 -0800 (PST)
X-Received: by 2002:a05:6a00:4c19:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8e9ea8c0e7dmr7264147b3a.34.1797329650436;
        Tue, 15 Dec 2026 02:14:10 -0800 (PST)
Received: from [10.218.26.96] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a598d4fsm1546280b3a.47.2026.12.15.02.14.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:14:09 -0800 (PST)
Message-ID: <6c640143-ffd0-4a8b-8414-b1aba7284887@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:44:03 +0530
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
Subject: Re: [PATCH v6 6/7] firmware: qcom: Add support for TEE based EFI-var
 client driver
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Basant Kumar <basantk@qti.qualcomm.com>,
        Apurupa Pattapu <apurupa@qti.qualcomm.com>,
        Arun Kumar Neelakantam <aneelaka@qti.qualcomm.com>,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com>
 <20261105-qcom_uefisecapp_migrate_qcomtee-v6-6-c7d68ce05c51@oss.qualcomm.com>
Content-Language: en-US
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Organization: Qualcomm
In-Reply-To: <20261105-qcom_uefisecapp_migrate_qcomtee-v6-6-c7d68ce05c51@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2112f3 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wuJEmGSlvSTsvW3_EgEA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX5LUJpwxfBR8k
 bpYSNhOfEOifEXvCg9v7P5pqR66HzjT2eSdmgW2mxFXtLDlYTmZg7A1Bt6gWlbqnnqxNcqApWEA
 7g+h6aepD29nqoaTWNGQMHalU9yDYoNZXJA/vLrjysWRFP5zlZaDyOiPbE30bqbBnIDAo2pWmpO
 vi00frZZTtK4t4wiP/X5e/ngDRKnfcmNrDkNrDyndPf7wk/c8Ct6eyGzkANeAHNKXN78h1tlm7I
 Z66yOTlgen9rB8VTKBfQCivZ5dYRfjrF0PYykQnlFzPxmFKjR3qZw3xzXdg/cfrPXf1j/WtoR4v
 shdJvGN4JK9DlU+51TmO2hgvI85A+mqFEaQ+T3uWH0YNXp/Wx3wS+yEo23zcmpL/fwSZISeWvAg
 K9ZxYFlURZ+P2KU9GdH310UVDc+D9P0rWh3kg0c8CKE/LYczZaT2khlTUev8wszKAiabw3hwi+a
 VQJplzFc24pyQcRAQ8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX1NQss9mo2gAw
 ozKqBcs94Cb2jX7baM+el41UoG7OznvVGh4ZeIy8jctNvOnc1RrB74dimzPlENBX6F+sk5Vzw9t
 BVY+8MwCfYcQ7uXyBK4UNoWrkvWKaQ8=
X-Proofpoint-ORIG-GUID: YUHljiX1BR0lVz9uQ3UNtsuYEgGhLFhi
X-Proofpoint-GUID: YUHljiX1BR0lVz9uQ3UNtsuYEgGhLFhi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

Hi Amir and Dmitry,

On 05-11-2026 04:44 pm, Harshal Dev wrote:
> On Qualcomm SoC based platforms, UEFI stores EFI variables within the
> Replay Protected Memory Block (RPMB) located within either the UFS,
> eMMC or SPI-NOR storage. The RPMB key which is one-time programmed into
> the storage controller to allow authentication of the RPMB frames is
> generated by and only available to the Qualcomm Trusted Execution
> Environment (QTEE).
> 
> The legacy QSEECOM protocol used for communicating with the QTEE is
> deprecated and replaced with the use-case agnostic SMCInvoke protocol
> starting with the Qualcomm SM8x50 series. On platforms where the QSEECOM
> driver still probes, it does not support a listener interface with QTEE
> to enable writing of non-volatile EFI variables to the RPMB for UFS and
> eMMC storage.
> Therefore on such platforms, a TEE client driver which communicates with
> QTEE via the SMCInvoke protocol implemented by the QCOMTEE driver (and
> registered with the TEE subsystem) must be used to update such EFI
> variables.
> 
> Add support for a TEE based uefisecapp client driver which installs efivar
> operations after obtaining an object reference to the uefisecapp service.
> This enables the kernel/user-space to access or modify both volatile EFI
> variables stored by the Secure Application (in-memory) and non-volatile
> ones stored within RPMB.
> 
> Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
> ---
>  MAINTAINERS                                 |   6 +
>  drivers/firmware/qcom/Kconfig               |  31 ++
>  drivers/firmware/qcom/Makefile              |   1 +
>  drivers/firmware/qcom/qcom_tee_uefisecapp.c | 654 ++++++++++++++++++++++++++++
>  4 files changed, 692 insertions(+)
> 

[...]

> diff --git a/drivers/firmware/qcom/qcom_tee_uefisecapp.c b/drivers/firmware/qcom/qcom_tee_uefisecapp.c
> new file mode 100644
> index 000000000000..2d04ec44367e
> --- /dev/null
> +++ b/drivers/firmware/qcom/qcom_tee_uefisecapp.c
> @@ -0,0 +1,654 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/efi.h>
> +#include <linux/tee.h>
> +#include <linux/tee_drv.h>
> +#include <linux/ucs2_string.h>
> +

[...]

> +static void qcomtee_uefisecapp_remove(struct tee_client_device *tee_dev)
> +{
> +	efivars_unregister(&uefisec_app.efivars);

As discussed in the preview v5 of this series, I have sent out a suggested fix
to deal with the scenario of efivars_unregister() returning -EINTR causing the
__efivar->ops to become dangling pointers.

https://lore.kernel.org/all/20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com/

For the issue of efivar_lock() not checking if __efivars is NULL, a fix has already
landed as part of v7.4:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/drivers/firmware/efi/vars.c?id=8f8dc0d419fba286722611dae31119c48280c319

Do let me know if you have any further concerns with this patch.

Regards,
Harshal

