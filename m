Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287384;
	b=YempCcFZue3m3yQkYoGcyySTwCiwp15DLEyfFjOEmeVrQ8Pi9lThp/rdslWSfjUQpZBY
	 xfNAfmizoHYuiHJonShT8y9O1U+As0x0xglj/XZ207htryicjKsS/nKX4IPmCWHdInu8L
	 Vpnqx1Nr/LpQk02OFtDDj4heohcymLGYztSsZQazU35iOgQeSNWCZR8REmu19xt8qNB5D
	 m1MC5H4seoHDt29Xd/bzm+QfM6JuDm5qTLXE+7JEvQMno0TXmDqBazl/uHNMwAwLDAF2N
	 +xSDy2ME9AQaQYLmTazilzijYqxWBD/IdLxs0kxNnSyEZW/yDLKkF/+Fa+1PWK4FjoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C0dvlxNdtXBQc7L5aEOHvVD/SdJJUebj7mvIl9PTGvQ=;
	b=FRqHbbPMggmA6aeWNOs2dlUBSc8nTeh9084Fx5ezAwKZbMDCI9QZnNQEOQvsB8lsTGuf
	 slpnDj+HggB4PL8yGjNGChfiWfZHyILtj6vvSP5rsglY8W+4TaWsZ9sSv/eOc/gYr+UX4
	 F1EL0u9O19MljixU4e+u3dINxZgrBJNj3ox/trAaiXFwD4Wv+t8WsBJ49dzneIybyNgdd
	 8xDlpEUmcrvgi5Av4l9WduYMEOIsRU4Jgam7vLFV29InXC7Vl8yeP5NM1cA9MAKLqTjm9
	 BmrG7p3yy5BNLNGU2GQHgowi81yYaPIJrj5FF229PsLuGooZTXvSedb3DshHDMy7y6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHlNbhAD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E3g8glBt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED99606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 08:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED99606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHlNbhAD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E3g8glBt
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jv6l2205463
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 08:43:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C0dvlxNdtXBQc7L5aEOHvVD/SdJJUebj7mvIl9PTGvQ=; b=KHlNbhADYGmbB0sa
	XNXSCAHDUOwlayWIUG5uagIla1a7r8C1VwK03unH6C4bU41yuBSUU9tYHWf8xJmv
	5m/cInjusUKw9ab3iI7olpnQ/jr7F+NbWhHU1UNWTLCubV0VkTp0HyUhX1ujdGFk
	ItJtCitYHGuri43SOuliPO42qPJdXFdifp8+nkJ0MIWqO1f8lztVnonY1+JOymgb
	8NpL5vtXiawzyYNZtITdHGKG/yoakOndF3Ln/BmR6x5bSGlw0bEXKVuUNHGjCkcC
	rCrnSTi8VukyfWQOvnG3/0T1Pnbr3eoQTqGiMW2TGf35n5j8IYQS3XxO5DvOaXJZ
	Jaue4Q==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g8snn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:43:03 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b587df8d13so337229c88.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 00:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796287382; x=1796892182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0dvlxNdtXBQc7L5aEOHvVD/SdJJUebj7mvIl9PTGvQ=;
        b=E3g8glBtjGL6ewQFtcItRsLdOVv+5xzzs/0hzHI8WFB4gc3CnOIvG/TA+fMgsqJmFN
         7ONO1P74FWzbapMbpRgKBZQylDgBKVDKDcAdDQFXFSUgkEPvylS20jVQrFXu17btcDCg
         UmQ9a6H15QjtK8meBXCYqWpLFR0aLzV7bpZYwLZXBoQOx1pAeLR49rt3+9Nqfg474bkx
         VCUQ7I4u/PlWXrYbt5qStJjKNG4WCXTwT8s/weYsvyoq4JkBHAYZ3QBRi5L4nUghcSDk
         nOQOuAR6OGxG5h+EYkP8Uh44A+xv6WLoxTAtRws0wK8KGFd4hZEr8aIDInlY9v9ohmJ4
         jDrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287382; x=1796892182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0dvlxNdtXBQc7L5aEOHvVD/SdJJUebj7mvIl9PTGvQ=;
        b=j1wA2lCFbYC6wGT+lTZ8k5Rc8kf9Ht3qdy+hDLAR1bP1pGDCZwpYq5doPAEtJzUSsY
         HxUJWmSLbK1MGsXyU44uIYmZiQdigCykGdT7+uspyt/FCnCvnANTCM91+6MrDskzkAFG
         0bhWUBlRLg0bWDWoSfrRPnYnACZ0lCx7NEdCzZoM3ugvD//8b3XpQzzl4EaY+N0Mj5CP
         n4vqJCARrQwtL3pTlKYbrqs8HCYxN3S8AGAc3+Z7Fr3VhSwoQhpZbMLG6/yYhUuTZs6s
         9LxeCCj9gY4fYkqBi/PS6wbn3i4lGMP5A2CKfeDnun7eMZWESXos1kXzJuBCghmySeeX
         ZlXQ==
X-Forwarded-Encrypted: i=1; AL+hErHb6HxdE65W8ihP4/CDL5xfQ+t7IswLLwlRWwMQbIniDZcprN0CVN/LBmPGooD3W95uNcTXIbmQQHRru6NI@vger.kernel.org
X-Gm-Message-State: APuU4Z/Xm/IB2MjrmjOSHwJb01oRx8Gjglc6XgmGrPc+x4c0ZGlHQlpV
	+4fkjK7VyXgcJhwBrBG08zDQw72ABfYQ+d49uCureMaq+eNE2YkdtUpX9e6mGbz/skC4bprFK+a
	WVsbTCHzE5MAS5HT2INkmeR142mEP4ZqArJMH2L6upjUygR+UVQNVUZvtA+byiWrwts5A
X-Gm-Gg: AZFdTZd3n2kkhFGdi4qDhXbvKhFyFOJtBf5uekLgKspoPGRA1FxhV/afgTHFMDCaNMT
	jauW/BL62jogxOBc0vz5TZEZKwwgCJSGLdJdlbeuHIGUkVj60UfR3PqzEsII5NtXaHHwxBfUXGE
	5Lc9IJCgJTNTzXnbmQgLOjMuAEMU6ZkGFL8//102qamUWqARI5xmOxfihtOrQ5J+sm9qByKYbcW
	vqjqJ2tmyiu40I9xKacUYMlBdrUEOsCBiRuKnOxHl8pZrVZzXRuZSCEu/g5+TLscA27iODsDnum
	rcG6hFYP2e7vc0tES3l0gqoIdJrCoidC8xmwHiNSIjeYpb0JHzne7E1hcSB2rErCfK7x+kBqLHo
	O2cSEOuXw1AKIjBNP+KG2o9vmmW+SOibgShyLidUgBDA0MDEqo1PbVIO+r5r/Y7AX6GrTuys335
	7qtJ8YqA==
X-Received: by 2002:a05:7023:a8a:b0:1b4:4284:8258 with SMTP id a92af1059eb24-1b5ceda9ffbmr1534916c88.15.1796287382412;
        Thu, 03 Dec 2026 00:43:02 -0800 (PST)
X-Received: by 2002:a05:7023:a8a:b0:1b4:4284:8258 with SMTP id a92af1059eb24-1b5ceda9ffbmr1534886c88.15.1796287381889;
        Thu, 03 Dec 2026 00:43:01 -0800 (PST)
Received: from [192.168.0.172] ([183.83.136.190])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm163692376c88.9.2026.12.03.00.42.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:43:01 -0800 (PST)
Message-ID: <8dd555e5-2d71-4420-9739-49fef65238a8@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:12:55 +0530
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
Subject: Re: [PATCH v11 4/5] media: iris: Add HFI metadata buffer delivery
 support for Gen2 encoders
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-enc_roi_enable-v11-0-c00b95ea1b81@oss.qualcomm.com>
 <20261120-enc_roi_enable-v11-4-c00b95ea1b81@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-enc_roi_enable-v11-4-c00b95ea1b81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Gj0RXDXJzDLbc1v4PEADXEvNE7VjlBEH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX2qazaeKmS2A2
 /1v/fHjSZuWw7x7vu3VKbBMlarMXKigRJuMlGiUeB+LK2zgh/QlGPL7ZJwOWslLblLZiwCJvcF8
 4Z3xUXPTIqh37+jjavGjZFBm3HcVEc8G30qZW2bcOfITaYyKts9YK1PnfWUi5xBK/0O+COy3WIj
 7SU140QUtWH1SwTKOIaS0pbpkVdRlnCpnLjZH9FHeamvH1VawskkvHL+5VusfyHLx+giM95ZWC1
 hUp7E1AEppltO/iVSg6xUv3Py+DL6Rak34L4ccvAtwM7SnSBlwJVWiY/7OJZ725WcHTLhpg0Uh3
 BcJji5ZuxxlkmlhRxjiyKlrW4TGRnWqGlXZaD6KO0lm06d9n6HBQ/cbXYnxxMClBvhAl1QbYuo/
 lYbBQ2I7D8fQP0i5xtL+KWOntGiE0ilPCPUdCGiktSu6dlvkgYHNbldmkTZ6bBcQILqiqA8BqrK
 GIZHRtvItRB5BA92jzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX25geOmhbcH18
 eaKEWADgnAD2+i9IeJBd7SXTrThz3hvHaK+d+DvJwmSxCj1a4J9pAbupHLYytt20+Dy4SmjnhTc
 hLrJVuNM6xCTujCDPhM9vwDpVOjjNLY=
X-Proofpoint-GUID: Gj0RXDXJzDLbc1v4PEADXEvNE7VjlBEH
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b112b97 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=fjV5My6G2CU5Xc20peYewQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=6-UqXytDwC4VkIDxTWQA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030034


On 11/21/2026 5:15 AM, Deepa Guthyappa Madivalara wrote:
> Add the infrastructure to deliver metadata buffers to the HFI firmware
> on HFI Gen2 based encoders, used to carry per-frame ROI delta QP data.
> 
> Metadata buffer structures (iris_buffer.h):
> - Add metabuf_header and metapayload_header structs describing the
>    metadata buffer layout as expected by the firmware.
>    HFI defines (iris_hfi_gen2_defines.h):
> - Add HFI_CMD_DELIVERY_MODE (0x0100000A).
> - Add HFI_MODE_METADATA (0x00000004) to hfi_property_mode_type.
>    HFI command side (iris_hfi_gen2_command.c):
> - In iris_hfi_gen2_session_queue_buffer(), after queuing a RAW
>    (input) buffer, check for an available BUF_ROIMB_DELTAQP metadata
>    buffer and, if found, append a second HFI_CMD_BUFFER packet for
>    the metadata buffer in the same command, tagged with the same
>    buffer index.
> - Add iris_hfi_gen2_subscribe_metadata_delivery(): sends
>    HFI_CMD_DELIVERY_MODE with HFI_MODE_METADATA and HFI_PROP_ROI_INFO
>    to instruct the firmware to expect metadata on the input port.
>    HFI response side (iris_hfi_gen2_response.c):
> - Add iris_hfi_gen2_handle_output_metadata_buffer(): locate the
>    metadata buffer by device address and transition it from
>    QUEUED to DEQUEUED so it can be reused.
> 
> Reviewed-by: Vishnu Reddy<busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Deepa Guthyappa Madivalara<deepa.madivalara@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_buffer.h     | 18 ++++++++++
>   drivers/media/platform/qcom/iris/iris_ctrls.c      | 16 +++++++++
>   drivers/media/platform/qcom/iris/iris_ctrls.h      |  1 +
>   drivers/media/platform/qcom/iris/iris_hfi_common.h |  1 +
>   .../platform/qcom/iris/iris_hfi_gen2_command.c     | 39 ++++++++++++++++++++++
>   .../platform/qcom/iris/iris_hfi_gen2_defines.h     |  2 ++
>   .../platform/qcom/iris/iris_hfi_gen2_packet.c      |  6 ++--
>   .../platform/qcom/iris/iris_hfi_gen2_packet.h      |  3 ++
>   .../platform/qcom/iris/iris_hfi_gen2_response.c    | 27 +++++++++++++++
>   drivers/media/platform/qcom/iris/iris_venc.c       |  4 +++
>   10 files changed, 114 insertions(+), 3 deletions(-)

Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
